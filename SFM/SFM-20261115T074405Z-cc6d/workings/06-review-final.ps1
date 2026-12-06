# SFM stage 06 final review, 2026-11-15
# USD millions except shares and per-share amounts.
# Independently rebuilds the corrected schedules from the recorded drivers.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Known = ([decimal]2 + [decimal]3) * [decimal]4
"DECIMAL_TEST=$Known (expected 20)"

# Load the recorded drivers and prior outputs, but rebuild revenue, statements,
# discounting and terminal value below with separate review functions.
$PriorOutput = . .\04-refute-dcf.ps1
if (($PriorOutput | Select-Object -Last 1) -ne 'ALL_CONTROLS=PASS') { throw 'Stage-04 controls did not pass' }

function Review-Index([int]$i) { return $i }

function Review-PerStoreRevenue {
    param([decimal]$FirstYear,[decimal]$CumulativeGrowth,[int]$OpenFY,[int]$FY,$Outcome)
    [int]$Age = $FY - $OpenFY
    if ($Age -eq 0) { return $FirstYear / 2 }
    if ($Age -le 5) { return $FirstYear * (1 + $CumulativeGrowth * ($Age - 1) / 4) }
    [decimal]$AUV = $FirstYear * (1 + $CumulativeGrowth)
    for ($year = $OpenFY + 6; $year -le $FY; $year++) {
        [int]$idx = $year - 2027
        if ($idx -ge 0) { $AUV *= (1 + $Outcome.Comp[$idx]) }
    }
    return $AUV
}

function Review-CohortRevenue {
    param($Outcome)
    $Cohorts = [System.Collections.Generic.List[object]]::new()
    foreach ($h in @(
        [pscustomobject]@{FY=2022;Count=[decimal]16},
        [pscustomobject]@{FY=2023;Count=[decimal]30},
        [pscustomobject]@{FY=2024;Count=[decimal]33},
        [pscustomobject]@{FY=2025;Count=[decimal]37},
        [pscustomobject]@{FY=2026;Count=[decimal]43}
    )) { $Cohorts.Add([pscustomobject]@{FY=$h.FY;Count=$h.Count;First=[decimal]13;Maturity=[decimal]0.225}) }

    [decimal]$HistoricalRevenue = 0
    foreach ($c in $Cohorts) {
        $HistoricalRevenue += $c.Count * (Review-PerStoreRevenue $c.First $c.Maturity $c.FY 2026 $Outcome)
    }
    [decimal]$CoreStores = 360
    [decimal]$CoreAUV = ($FY26NormalizedRevenue - $HistoricalRevenue) / $CoreStores
    [decimal]$TotalStores = 519
    [decimal[]]$FiscalRevenue = [decimal[]]::new(10)

    for ($i=0; $i -lt 10; $i++) {
        [int]$FY = 2027 + $i
        [decimal]$DeltaStores = $TotalStores * $Outcome.Unit[$i]
        [decimal]$CoreEnd = $CoreStores
        if ($DeltaStores -gt 0) {
            $Cohorts.Add([pscustomobject]@{FY=$FY;Count=$DeltaStores;First=$Outcome.FutureFirstYear;Maturity=$Outcome.FutureMaturity})
        } elseif ($DeltaStores -lt 0) {
            $CoreEnd = $CoreStores + $DeltaStores
        }
        $CoreAUV *= (1 + $Outcome.Comp[$i])
        [decimal]$Rev = (($CoreStores + $CoreEnd) / 2) * $CoreAUV
        foreach ($c in $Cohorts) {
            $Rev += $c.Count * (Review-PerStoreRevenue $c.First $c.Maturity $c.FY $FY $Outcome)
        }
        $FiscalRevenue[$i] = $Rev
        $CoreStores = $CoreEnd
        $TotalStores *= (1 + $Outcome.Unit[$i])
    }

    [decimal[]]$Periods = [decimal[]]::new(10)
    $Periods[0] = $SevenWeekRevenue + [decimal]45/[decimal]52 * $FiscalRevenue[0]
    for ($i=1; $i -lt 10; $i++) {
        $Periods[$i] = [decimal]7/[decimal]52 * $FiscalRevenue[$i-1] + [decimal]45/[decimal]52 * $FiscalRevenue[$i]
    }
    return $Periods
}

function Review-AggregateRevenue {
    param($Outcome)
    [decimal[]]$Revenue = [decimal[]]::new(10)
    [decimal]$BeginStores = 519
    [decimal]$AUV = $FY26NormalizedRevenue / (([decimal]477 + [decimal]519) / 2)
    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            [decimal]$EndStores = $BeginStores * (1 + $Outcome.Unit[$i] * [decimal]45/[decimal]52)
            $AUV *= (1 + $Outcome.Comp[$i])
            $Revenue[$i] = $SevenWeekRevenue + [decimal]45/[decimal]52 * (($BeginStores + $EndStores) / 2) * $AUV
        } else {
            [decimal]$EndStores = $BeginStores * (1 + $Outcome.Unit[$i])
            $AUV *= (1 + $Outcome.Comp[$i])
            $Revenue[$i] = (($BeginStores + $EndStores) / 2) * $AUV
        }
        $BeginStores = $EndStores
    }
    return $Revenue
}

function Review-DCF {
    param($Outcome,[decimal[]]$Revenue,[decimal]$StartingRevenue,[decimal]$ExcessAssets,[bool]$UseNOL)
    $Rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$PriorRevenue = $StartingRevenue
    [decimal]$OpeningDebt = $Debt
    [decimal]$NOL = 0

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$Rev = $Revenue[$i]
        if ($i -eq 0) {
            [decimal]$Future = $Rev - $SevenWeekRevenue
            [decimal]$EBIT = $SevenWeekEBIT + $Future * $Outcome.Margin[$i]
            [decimal]$DA = $SevenWeekDA + $Future * $Outcome.DA[$i]
            [decimal]$Capex = $SevenWeekCapex + $Future * $Outcome.Capex[$i]
        } else {
            [decimal]$EBIT = $Rev * $Outcome.Margin[$i]
            [decimal]$DA = $Rev * $Outcome.DA[$i]
            [decimal]$Capex = $Rev * $Outcome.Capex[$i]
        }
        [decimal]$Interest = $OpeningDebt * $DebtRates[$i]
        [decimal]$Pretax = $EBIT - $Interest
        [decimal]$CashTax = 0
        if ($Pretax -lt 0) {
            if ($UseNOL) { $NOL += -$Pretax }
        } else {
            [decimal]$Taxable = $Pretax
            if ($UseNOL -and $NOL -gt 0) {
                [decimal]$NOLLimit = $Taxable * [decimal]0.80
                [decimal]$Use = $NOL
                if ($Use -gt $NOLLimit) { $Use = $NOLLimit }
                $Taxable -= $Use
                $NOL -= $Use
            }
            $CashTax = $Taxable * $TaxRate
        }
        [decimal]$NI = $Pretax - $CashTax
        [decimal]$WC = ($Rev - $PriorRevenue) * $Outcome.WCF
        [decimal]$NetInvestment = $Capex - $DA + $WC
        [decimal]$Borrow = $L * $NetInvestment
        [decimal]$OwnerCash = $NI + $DA - $Capex - $WC + $Borrow
        [decimal]$EndDebt = $OpeningDebt + $Borrow
        $Rows.Add([pscustomobject]@{Period=$i+1;Revenue=$Rev;EBIT=$EBIT;Interest=$Interest;CashTax=$CashTax;NetIncome=$NI;DA=$DA;Capex=$Capex;WC=$WC;NetInvestment=$NetInvestment;Borrow=$Borrow;OwnerCash=$OwnerCash;Debt=$EndDebt})
        $PriorRevenue = $Rev
        $OpeningDebt = $EndDebt
    }

    $Last = $Rows[9]
    [decimal]$TRevenue = $Last.Revenue * (1 + $G)
    [decimal]$TEBIT = $TRevenue * ($Last.EBIT / $Last.Revenue)
    [decimal]$TInterest = $Last.Debt * $DebtRates[9]
    [decimal]$TPretax = $TEBIT - $TInterest
    [decimal]$TTaxable = $TPretax
    if ($UseNOL -and $NOL -gt 0) {
        [decimal]$TLimit = $TTaxable * [decimal]0.80
        [decimal]$TUse = $NOL
        if ($TUse -gt $TLimit) { $TUse = $TLimit }
        $TTaxable -= $TUse
    }
    [decimal]$TCashTax = if ($TTaxable -gt 0) { $TTaxable * $TaxRate } else { 0 }
    [decimal]$TNI = $TPretax - $TCashTax
    [decimal]$TDA = $TRevenue * ($Last.DA / $Last.Revenue)
    [decimal]$TWC = ($TRevenue - $Last.Revenue) * $Outcome.WCF
    [decimal]$OwnerReinvestment = $TNI * ($G / $R)
    [decimal]$TotalNetInvestment = $OwnerReinvestment / (1 - $L)
    [decimal]$TCapex = $TDA + $TotalNetInvestment - $TWC
    [decimal]$TBorrow = $L * $TotalNetInvestment
    [decimal]$TOwnerCash = $TNI + $TDA - $TCapex - $TWC + $TBorrow
    [decimal]$TNOPAT = $TEBIT * (1 - $TaxRate)
    [decimal]$LastNOPAT = $Last.EBIT * (1 - $TaxRate)
    [decimal]$RONIC = ($TNOPAT - $LastNOPAT) / $TotalNetInvestment

    [decimal]$Factor = 1
    [decimal]$PVFlows = 0
    foreach ($row in $Rows) {
        $Factor *= (1 + $R)
        $PVFlows += $row.OwnerCash / $Factor
    }
    [decimal]$TV = $TOwnerCash / ($R - $G)
    [decimal]$PVTV = $TV / $Factor
    [decimal]$Equity = $PVFlows + $PVTV + $ExcessAssets
    [decimal]$Value = $Equity / $Shares
    return [pscustomobject]@{Rows=$Rows;Terminal=[pscustomobject]@{Revenue=$TRevenue;EBIT=$TEBIT;NetIncome=$TNI;DA=$TDA;Capex=$TCapex;WC=$TWC;NetInvestment=$TotalNetInvestment;Borrow=$TBorrow;OwnerCash=$TOwnerCash;NOPATRONIC=$RONIC};PVFlows=$PVFlows;TV=$TV;PVTV=$PVTV;Equity=$Equity;Value=$Value}
}

# Recompute the touched TTM baseline independently.
[decimal]$ReviewTTMNI = [decimal]523.670 + [decimal]406.340 - [decimal]433.845
[decimal]$ReviewTTMDA = [decimal]157.722 + [decimal]137.671 - [decimal]116.003
[decimal]$ReviewTTMCapex = [decimal]248.267 + [decimal]284.210 - [decimal]176.081
[decimal]$ReviewTTMWC = [decimal]-14.591 + [decimal]39.365 - ([decimal]-23.242)
[decimal]$ReviewFinancePrincipal = [decimal]1.017 + [decimal]0.598 - [decimal]0.793
[decimal]$ReviewLease = ([decimal]146.599 + [decimal]121.171 - [decimal]107.866) + ([decimal]-166.206 + [decimal]-102.885 - ([decimal]-123.680))
[decimal]$ReviewOther = ([decimal]-5.433 + [decimal]-3.647 - ([decimal]-3.928) + [decimal]1.810 + [decimal]6.607 - [decimal]0.923)
[decimal]$ReviewOwnerCash = $ReviewTTMNI + $ReviewTTMDA - $ReviewTTMCapex - $ReviewTTMWC - $ReviewFinancePrincipal + $ReviewLease + $ReviewOther
"BASELINE|owner_cash=$ReviewOwnerCash|lease=$ReviewLease|other=$ReviewOther"
if ($ReviewOwnerCash -ne [decimal]287.156) { throw 'Touched baseline did not reproduce' }

$ReviewResults = [System.Collections.Generic.List[object]]::new()
[decimal]$Weighted = 0
[decimal]$Probability = 0
foreach ($Outcome in $Outcomes) {
    [decimal[]]$AggregateRevenue = Review-AggregateRevenue $Outcome
    [decimal[]]$CohortRevenue = Review-CohortRevenue $Outcome
    $Original = Review-DCF $Outcome $AggregateRevenue $TTM.Revenue $ExcessAssetsReportedDate $false
    $Cohort = Review-DCF $Outcome $CohortRevenue $TTM.Revenue $ExcessAssetsReportedDate $false
    $Timing = Review-DCF $Outcome $CohortRevenue $ValuationDateTTMRevenue $ExcessAssetsReportedDate $false
    $Cash = Review-DCF $Outcome $CohortRevenue $ValuationDateTTMRevenue $ExcessAssetsCorrectedDateConvention $false
    $Final = Review-DCF $Outcome $CohortRevenue $ValuationDateTTMRevenue $ExcessAssetsCorrectedDateConvention ($Outcome.ID -eq 'O4')
    $Earlier = ($Results | Where-Object {$_.Outcome.ID -eq $Outcome.ID}).Final.Value
    [decimal]$Difference = $Final.Value - $Earlier
    if ([math]::Abs([double]$Difference) -gt 0.000000001) { throw "$($Outcome.ID) independent value mismatch: $Difference" }
    $ReviewResults.Add([pscustomobject]@{Outcome=$Outcome;Original=$Original;Cohort=$Cohort;Timing=$Timing;Cash=$Cash;Final=$Final;Earlier=$Earlier})
    $Weighted += $Outcome.P * $Final.Value
    $Probability += $Outcome.P
    "VALUE|$($Outcome.ID)|earlier=$Earlier|review=$($Final.Value)|difference=$Difference|PV_flows=$($Final.PVFlows)|TV=$($Final.TV)|PV_TV=$($Final.PVTV)|equity=$($Final.Equity)|RONIC=$($Final.Terminal.NOPATRONIC)"
    "EFFECTS|$($Outcome.ID)|R1=$($Cohort.Value-$Original.Value)|R2=$($Timing.Value-$Cohort.Value)|R3=$($Cash.Value-$Timing.Value)|R4=$($Final.Value-$Cash.Value)"
}

"FINAL_CHECK|probability=$Probability|weighted=$Weighted|rounded=$([math]::Round($Weighted,2,[System.MidpointRounding]::AwayFromZero))"
if ([math]::Abs([double]($Probability-1)) -gt 0.000000001) { throw 'Probability sum failed' }
if ([math]::Abs([double]($Weighted-[decimal]50.522244438218071276779365867)) -gt 0.000000001) { throw 'Weighted value failed' }

# Parse and verify the exact final deliverable form. PowerShell numbers are parsed
# as decimal here so the two-decimal fair values can be compared exactly.
$Json = @'
[
  {"name": "Engagement Flywheel", "probability": 0.20, "fair_value": 68.12},
  {"name": "Store Resilience", "probability": 0.40, "fair_value": 53.57},
  {"name": "Margin Repair", "probability": 0.30, "fair_value": 42.58},
  {"name": "Format Retrenchment", "probability": 0.10, "fair_value": 26.95}
]
'@
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne 4) { throw 'JSON outcome count failed' }
for ($i=0; $i -lt 4; $i++) {
    $Names = @('Engagement Flywheel','Store Resilience','Margin Repair','Format Retrenchment')
    [decimal[]]$Probs = @([decimal]0.20,[decimal]0.40,[decimal]0.30,[decimal]0.10)
    [decimal[]]$Values = @([decimal]68.12,[decimal]53.57,[decimal]42.58,[decimal]26.95)
    $PropertyNames = @($Parsed[$i].PSObject.Properties.Name)
    if (($PropertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON fields failed at index $i" }
    if ($Parsed[$i].name -ne $Names[$i] -or [decimal]$Parsed[$i].probability -ne $Probs[$i] -or [decimal]$Parsed[$i].fair_value -ne $Values[$i]) { throw "JSON/table mismatch at index $i" }
}
[decimal]$JsonProbability = ($Parsed | ForEach-Object {[decimal]$_.probability} | Measure-Object -Sum).Sum
[decimal]$JsonWeighted = 0
foreach ($x in $Parsed) { $JsonWeighted += [decimal]$x.probability * [decimal]$x.fair_value }
"JSON_CHECK|count=$($Parsed.Count)|probability=$JsonProbability|weighted_from_rounded_values=$JsonWeighted|fields=name,probability,fair_value"
if ($JsonProbability -ne 1) { throw 'JSON probability sum failed' }

"ALL_CONTROLS=PASS"
