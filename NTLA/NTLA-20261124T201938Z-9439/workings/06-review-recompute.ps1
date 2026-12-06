# Intellia Therapeutics (NTLA) final review recomputation
# Valuation date: 2026-11-24
# Units: USD millions except rates, probabilities, units and per-share values

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- inputs re-entered from the corrected model --------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$LongRunGrowth = (1 + [decimal]0.02) * (1 + [decimal]0.02) - 1
[decimal]$Shares = 146.656668
[decimal]$ExcessAssets = 614.807 - 63.300 + 7.982 - 100.000
[decimal]$OpeningDebt = 75.000
[decimal]$OpeningEquity = 613.089
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $OpeningEquity)
[decimal]$DebtRate = 0.111
[decimal]$FederalTaxRate = 0.21
[decimal]$StateTaxRate = 0.04
[decimal]$SustainableTaxRate = 0.25
[decimal]$OpeningFederalNol = 1671.300
[decimal]$OpeningFederalCredits = 175.500
[decimal]$Pre2018Nol = 36.900
[decimal]$OpeningNwc = -27.087
[decimal]$OpeningPpe = 13.919
[decimal]$MoatReturn = 0.1695
[decimal]$PriceGrowth = 0.02
[decimal]$WcAssetRatio = 0.15
[decimal]$WcLiabilityRatio = 0.07
[decimal]$MinimumOperatingCash = 100.000

[decimal[]]$LeaseAssets = @(198,184,170,156,142,128,114,100,86,72)
[decimal[]]$LeaseLiabilities = @(148,139,130,121,112,103,94,85,76,67)
[decimal[]]$CapexRatios = @(0.030,0.030,0.030,0.030,0.030,0.030,0.028,0.026,0.023,0.020)
[decimal[]]$DaRatios = @(0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020)

# Reported FY2025, nine months 2026 and nine months 2025; TTM = FY25 + 9M26 - 9M25.
$ReportedBaseline = [ordered]@{
    Revenue = @(67.671,29.870,44.654)
    OperatingIncome = @(-440.990,-335.617,-342.280)
    NetIncome = @(-412.694,-330.350,-316.908)
    DandA = @(9.767,6.207,7.387)
    Capex = @(1.129,2.776,1.003)
    SBC = @(80.219,45.950,63.480)
    CashFromOperations = @(-394.736,-285.889,-325.451)
    WorkingCapitalInvestment = @(51.887,28.275,48.723)
}

# Final printed table and change-log state to audit.
$FinalTable = @(
    [pscustomobject]@{ Id='O1'; Name='Dual franchise'; Probability=[decimal]0.20; FairValue=[decimal]50.72 },
    [pscustomobject]@{ Id='O2'; Name='HAE franchise'; Probability=[decimal]0.35; FairValue=[decimal]9.07 },
    [pscustomobject]@{ Id='O3'; Name='Unprotected niche'; Probability=[decimal]0.20; FairValue=[decimal]0.00 },
    [pscustomobject]@{ Id='O4'; Name='ATTR pivot'; Probability=[decimal]0.15; FairValue=[decimal]24.66 },
    [pscustomobject]@{ Id='O5'; Name='Restructuring exit'; Probability=[decimal]0.10; FairValue=[decimal]0.00 }
)
$ChangedValueOrProbabilityIds = @('O1','O2','O4')
$RecordedChangeLog = @(
    [pscustomobject]@{ Finding='R1'; Id='O1'; ProbabilityBefore=[decimal]0.20; ProbabilityAfter=[decimal]0.20; ValueBefore=[decimal]50.46; ValueAfter=[decimal]50.72 },
    [pscustomobject]@{ Finding='R1'; Id='O2'; ProbabilityBefore=[decimal]0.35; ProbabilityAfter=[decimal]0.35; ValueBefore=[decimal]8.42; ValueAfter=[decimal]8.58 },
    [pscustomobject]@{ Finding='R1'; Id='O4'; ProbabilityBefore=[decimal]0.15; ProbabilityAfter=[decimal]0.15; ValueBefore=[decimal]23.54; ValueAfter=[decimal]23.54 },
    [pscustomobject]@{ Finding='R2'; Id='O2'; ProbabilityBefore=[decimal]0.35; ProbabilityAfter=[decimal]0.35; ValueBefore=[decimal]8.58; ValueAfter=[decimal]9.07 },
    [pscustomobject]@{ Finding='R2'; Id='O4'; ProbabilityBefore=[decimal]0.15; ProbabilityAfter=[decimal]0.15; ValueBefore=[decimal]23.54; ValueAfter=[decimal]24.66 }
)

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$accumulator = 1
    for ($i = 1; $i -le $Period; $i++) { $accumulator *= (1 + $Rate) }
    return 1 / $accumulator
}

function Get-Minimum {
    param([decimal]$A, [decimal]$B)
    if ($A -lt $B) { return $A }
    return $B
}

function Get-Maximum {
    param([decimal]$A, [decimal]$B)
    if ($A -gt $B) { return $A }
    return $B
}

function Get-Absolute {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Get-RoundedCents {
    param([decimal]$Value)
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

# Required known decimal check: 100 discounted one year at 10%.
[decimal]$Known = 100 * (Get-DiscountFactor -Rate 0.10 -Period 1)
[decimal]$KnownExpected = [decimal]::Parse('90.90909090909090909090909091', [Globalization.CultureInfo]::InvariantCulture)
if ((Get-Absolute ($Known - $KnownExpected)) -gt [decimal]0.00000000000000000001) {
    throw "Known decimal check failed: $Known"
}

function New-ReviewCase {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$LonvoUnits, [decimal]$LonvoPrice,
        [decimal[]]$NexUnits, [int]$NexStart, [decimal]$NexPrice,
        [decimal[]]$Collaboration, [decimal]$CogsRate,
        [decimal[]]$Research, [decimal[]]$Admin,
        [bool]$TerminalMoat, [int]$BorrowStart, [decimal]$DebtCap, [int]$PreFadePeriod
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        LonvoUnits=$LonvoUnits; LonvoPrice=$LonvoPrice
        NexUnits=$NexUnits; NexStart=$NexStart; NexPrice=$NexPrice
        Collaboration=$Collaboration; CogsRate=$CogsRate
        Research=$Research; Admin=$Admin; TerminalMoat=$TerminalMoat
        BorrowStart=$BorrowStart; DebtCap=$DebtCap; PreFadePeriod=$PreFadePeriod
    }
}

$Cases = @(
    (New-ReviewCase -Id 'O1' -Name 'Dual franchise' -Probability 0.20 `
        -LonvoUnits @(40,220,450,650,650,580,500,430,380,388) -LonvoPrice 1.50 `
        -NexUnits @(0,0,0,100,550,1300,2300,3300,3850,3925) -NexStart 4 -NexPrice 0.75 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.15 `
        -Research @(325,350,380,420,500,620,780,900,1000,1040) `
        -Admin @(190,230,280,360,460,650,850,1020,1120,1170) `
        -TerminalMoat $true -BorrowStart 1 -DebtCap 270 -PreFadePeriod 7),
    (New-ReviewCase -Id 'O2' -Name 'HAE franchise' -Probability 0.35 `
        -LonvoUnits @(40,200,400,550,560,500,440,390,350,357) -LonvoPrice 1.50 `
        -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexStart 10 -NexPrice 0 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.15 `
        -Research @(325,300,260,220,180,160,150,145,140,140) `
        -Admin @(190,220,260,310,350,330,300,280,260,255) `
        -TerminalMoat $true -BorrowStart 1 -DebtCap 270 -PreFadePeriod 7),
    (New-ReviewCase -Id 'O3' -Name 'Unprotected niche' -Probability 0.20 `
        -LonvoUnits @(15,50,90,120,125,120,110,105,100,102) -LonvoPrice 1.00 `
        -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexStart 10 -NexPrice 0 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.25 `
        -Research @(300,220,150,100,70,50,40,32,27,25) `
        -Admin @(170,135,110,90,78,72,68,66,65,65) `
        -TerminalMoat $false -BorrowStart 1 -DebtCap 150 -PreFadePeriod 7),
    (New-ReviewCase -Id 'O4' -Name 'ATTR pivot' -Probability 0.15 `
        -LonvoUnits @(0,0,0,0,0,0,0,0,0,0) -LonvoPrice 0 `
        -NexUnits @(0,0,0,0,200,750,1600,2600,3300,3365) -NexStart 5 -NexPrice 0.75 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.17 `
        -Research @(340,320,300,300,330,420,520,650,720,750) `
        -Admin @(180,120,100,110,180,300,480,650,720,730) `
        -TerminalMoat $true -BorrowStart 5 -DebtCap 150 -PreFadePeriod 8)
)

function Get-Price {
    param([decimal]$InitialPrice, [int]$StartPeriod, [int]$Period)
    if ($InitialPrice -eq 0 -or $Period -lt $StartPeriod) { return [decimal]0 }
    [decimal]$price = $InitialPrice
    for ($i = $StartPeriod; $i -lt $Period; $i++) { $price *= (1 + $PriceGrowth) }
    return $price
}

function Get-ResidualNolValue {
    param([decimal]$Nol, [decimal]$Pretax11, [decimal]$Rate)
    [decimal]$presentValue = 0
    [decimal]$pretax = $Pretax11
    [int]$lastUsePeriod = 10
    for ($period = 11; $period -le 250 -and $Nol -gt 0; $period++) {
        if ($pretax -gt 0) {
            [decimal]$use = Get-Minimum $Nol ($pretax * [decimal]0.80)
            $presentValue += ($use * $FederalTaxRate) * (Get-DiscountFactor -Rate $Rate -Period $period)
            $Nol -= $use
            if ($use -gt 0) { $lastUsePeriod = $period }
        }
        $pretax *= (1 + $LongRunGrowth)
    }
    return [pscustomobject]@{ PresentValue=$presentValue; LastUsePeriod=$lastUsePeriod; EndingNol=$Nol }
}

function Invoke-ReviewCase {
    param(
        [pscustomobject]$Case,
        [decimal]$Rate,
        [bool]$UseCredits = $true,
        [bool]$UseResidualNol = $true,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldRatios = $false
    )

    [decimal[]]$revenueForecast = @()
    [decimal[]]$ebitForecast = @()
    [decimal[]]$capexForecast = @()
    [decimal[]]$daForecast = @()
    for ($period = 1; $period -le 10; $period++) {
        [decimal]$lonvo = $Case.LonvoUnits[$period-1] * (Get-Price $Case.LonvoPrice 1 $period)
        [decimal]$nex = $Case.NexUnits[$period-1] * (Get-Price $Case.NexPrice $Case.NexStart $period)
        [decimal]$product = $lonvo + $nex
        [decimal]$revenue = $product + $Case.Collaboration[$period-1]
        [decimal]$ebit = $revenue - ($product * $Case.CogsRate) - $Case.Research[$period-1] - $Case.Admin[$period-1]
        [decimal]$capex = Get-Maximum 3 ($revenue * $CapexRatios[$period-1])
        [decimal]$da = Get-Maximum 8 ($revenue * $DaRatios[$period-1])
        $revenueForecast += $revenue
        $ebitForecast += $ebit
        $capexForecast += $capex
        $daForecast += $da
    }

    [int]$anchor = $Case.PreFadePeriod - 1
    [decimal]$heldMargin = $ebitForecast[$anchor] / $revenueForecast[$anchor]
    [decimal]$heldCapexRatio = $capexForecast[$anchor] / $revenueForecast[$anchor]
    [decimal]$heldDaRatio = $daForecast[$anchor] / $revenueForecast[$anchor]

    [decimal]$debt = $OpeningDebt
    [decimal]$nol = $OpeningFederalNol
    [decimal]$credits = $OpeningFederalCredits
    [decimal]$priorNwc = $OpeningNwc
    [decimal]$ppe = $OpeningPpe
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    [decimal]$totalCreditUse = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [decimal]$revenue = $revenueForecast[$period-1]
        [decimal]$ebit = $ebitForecast[$period-1]
        [decimal]$capex = $capexForecast[$period-1]
        [decimal]$da = $daForecast[$period-1]
        if ($HoldRatios -and $period -gt $Case.PreFadePeriod) {
            $ebit = $revenue * $heldMargin
            $capex = $revenue * $heldCapexRatio
            $da = $revenue * $heldDaRatio
        }

        [decimal]$interest = $debt * $DebtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        [decimal]$creditUse = 0
        if ($pretax -gt 0) {
            [decimal]$nolUse = Get-Minimum $nol ($pretax * [decimal]0.80)
            [decimal]$taxableAfterNol = $pretax - $nolUse
            if ($UseCredits -and $period -le 7) {
                $creditUse = Get-Minimum $credits ($taxableAfterNol * $FederalTaxRate)
                $credits -= $creditUse
                $totalCreditUse += $creditUse
            }
            $tax = ($taxableAfterNol * $FederalTaxRate) - $creditUse + ($taxableAfterNol * $StateTaxRate)
            $nol -= $nolUse
        } else {
            $nol += -$pretax
        }
        if ($period -eq 8) { $credits = 0 }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$wcAssets = $revenue * $WcAssetRatio
        [decimal]$wcLiabilities = $revenue * $WcLiabilityRatio
        [decimal]$nwc = $wcAssets - $wcLiabilities
        [decimal]$wcInvestment = $nwc - $priorNwc
        [decimal]$netInvestment = $capex - $da + $wcInvestment
        [decimal]$borrowing = 0
        if ($AllowBorrowing -and $period -ge $Case.BorrowStart) {
            [decimal]$target = $DebtShare * $netInvestment
            if ($target -gt 0) {
                [decimal]$capacity = Get-Maximum 0 ($Case.DebtCap - $debt)
                $borrowing = Get-Minimum $target $capacity
            } elseif ($target -lt 0) {
                $borrowing = Get-Maximum $target (-$debt)
            }
        }
        $debt += $borrowing

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment + $borrowing
        $pvExplicit += $ownerCashFlow * (Get-DiscountFactor -Rate $Rate -Period $period)

        $ppe = Get-Maximum 0 ($ppe + $capex - $da)
        [decimal]$assets = $MinimumOperatingCash + $wcAssets + $ppe + $LeaseAssets[$period-1]
        [decimal]$operatingLiabilities = $wcLiabilities + $LeaseLiabilities[$period-1]
        [decimal]$ownerCapital = $assets - $operatingLiabilities - $debt
        [decimal]$balanceError = $assets - ($operatingLiabilities + $debt + $ownerCapital)
        [decimal]$absoluteError = Get-Absolute $balanceError
        if ($absoluteError -gt $maxBalanceError) { $maxBalanceError = $absoluteError }

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; EBIT=$ebit; Pretax=$pretax; Tax=$tax
            NetIncome=$netIncome; DandA=$da; Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow; Debt=$debt; NOL=$nol
            TaxCredits=$credits; BalanceError=$balanceError
        }
        $priorNwc = $nwc
    }

    $last = $rows[-1]
    [decimal]$margin = if ($HoldRatios) { $heldMargin } else { $last.EBIT / $last.Revenue }
    [decimal]$returnOnNewCapital = if ($Case.TerminalMoat) { $MoatReturn } else { $Rate }
    [decimal]$revenue11 = $last.Revenue * (1 + $LongRunGrowth)
    [decimal]$ebit11 = $revenue11 * $margin
    [decimal]$nopat11 = $ebit11 * (1 - $SustainableTaxRate)
    [decimal]$netInvestment11 = ($LongRunGrowth / $returnOnNewCapital) * $nopat11
    [decimal]$pretax11 = $ebit11 - ($last.Debt * $DebtRate)
    [decimal]$netIncome11 = if ($pretax11 -gt 0) { $pretax11 * (1 - $SustainableTaxRate) } else { $pretax11 }
    [decimal]$borrowing11 = if ($AllowBorrowing) { $DebtShare * $netInvestment11 } else { 0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $borrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $LongRunGrowth)
    [decimal]$pvTerminal = $terminalValue * (Get-DiscountFactor -Rate $Rate -Period 10)

    [decimal]$residualNol = $last.NOL
    if ($Case.Id -eq 'O3') { $residualNol = Get-Maximum 0 ($residualNol - $Pre2018Nol) }
    $nolValue = if ($UseResidualNol) {
        Get-ResidualNolValue -Nol $residualNol -Pretax11 $pretax11 -Rate $Rate
    } else {
        [pscustomobject]@{ PresentValue=[decimal]0; LastUsePeriod=10; EndingNol=$residualNol }
    }

    [decimal]$equity = $pvExplicit + $pvTerminal + $ExcessAssets + $nolValue.PresentValue
    [decimal]$unfloored = $equity / $Shares
    [decimal]$fairValue = Get-Maximum 0 $unfloored
    return [pscustomobject]@{
        Id=$Case.Id; Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        ResidualNol=$residualNol; NolShieldPV=$nolValue.PresentValue; NolLastUsePeriod=$nolValue.LastUsePeriod
        CreditUse=$totalCreditUse; Unfloored=$unfloored; FairValue=$fairValue
        Revenue11=$revenue11; Ebit11=$ebit11; Nopat11=$nopat11
        NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11
        Margin=$margin; ReturnOnNewCapital=$returnOnNewCapital; MaxBalanceError=$maxBalanceError
    }
}

$Review = @{}
foreach ($case in $Cases) {
    $Review[$case.Id] = [pscustomobject]@{
        BeforeFindings = Invoke-ReviewCase -Case $case -Rate $DiscountRate -UseCredits $false -UseResidualNol $false
        AfterCredits = Invoke-ReviewCase -Case $case -Rate $DiscountRate -UseCredits $true -UseResidualNol $false
        Final = Invoke-ReviewCase -Case $case -Rate $DiscountRate
        Minus100 = Invoke-ReviewCase -Case $case -Rate ($DiscountRate - [decimal]0.01)
        Plus100 = Invoke-ReviewCase -Case $case -Rate ($DiscountRate + [decimal]0.01)
        NoBorrow = Invoke-ReviewCase -Case $case -Rate $DiscountRate -AllowBorrowing $false
        HoldRatios = Invoke-ReviewCase -Case $case -Rate $DiscountRate -HoldRatios $true
    }
}

# O5 is unchanged, but its zero recovery is re-entered for table completeness.
[decimal]$O5Recovery = (50 + 2 + 2.8 + 100) - (75 + 3.563 + 12.553 + 46.774 + 78.207 + 75)
[decimal]$O5Pv = $O5Recovery * (Get-DiscountFactor -Rate $DiscountRate -Period 2)
[decimal]$O5Unfloored = $O5Pv / $Shares
[decimal]$O5FairValue = Get-Maximum 0 $O5Unfloored

# -------------------- final-table, change-log, weighted-value and JSON checks --------------------
[decimal]$ProbabilitySum = 0
[decimal]$WeightedFromPrinted = 0
foreach ($row in $FinalTable) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) {
        throw 'An outcome lacks an ID or name.'
    }
    $ProbabilitySum += $row.Probability
    $WeightedFromPrinted += $row.Probability * $row.FairValue
    [decimal]$stepCount = $row.Probability / [decimal]0.05
    if ($stepCount -ne [decimal]::Truncate($stepCount)) { throw "Probability step failed for $($row.Id)" }
}
if ((Get-Absolute ($ProbabilitySum - 1)) -gt [decimal]0.000000001) { throw "Probability sum failed: $ProbabilitySum" }

foreach ($id in $ChangedValueOrProbabilityIds) {
    if (@($RecordedChangeLog | Where-Object Id -eq $id).Count -eq 0) { throw "Changed outcome $id is absent from the change log." }
}

foreach ($entry in $RecordedChangeLog) {
    $case = @($Cases | Where-Object Id -eq $entry.Id)[0]
    if ($entry.Finding -eq 'R1') {
        [decimal]$before = $Review[$entry.Id].BeforeFindings.FairValue
        [decimal]$after = $Review[$entry.Id].AfterCredits.FairValue
    } elseif ($entry.Finding -eq 'R2') {
        [decimal]$before = $Review[$entry.Id].AfterCredits.FairValue
        [decimal]$after = $Review[$entry.Id].Final.FairValue
    } else {
        throw "Unexpected applied finding in recorded change log: $($entry.Finding)"
    }
    if ((Get-RoundedCents $before) -ne $entry.ValueBefore -or (Get-RoundedCents $after) -ne $entry.ValueAfter) {
        throw "Change-log value mismatch for $($entry.Finding)/$($entry.Id)"
    }
    if ($case.Probability -ne $entry.ProbabilityBefore -or $case.Probability -ne $entry.ProbabilityAfter) {
        throw "Change-log probability mismatch for $($entry.Finding)/$($entry.Id)"
    }
}

$RecomputedValues = @{
    O1=$Review.O1.Final.FairValue
    O2=$Review.O2.Final.FairValue
    O3=$Review.O3.Final.FairValue
    O4=$Review.O4.Final.FairValue
    O5=$O5FairValue
}
foreach ($row in $FinalTable) {
    [decimal]$recomputedRounded = Get-RoundedCents $RecomputedValues[$row.Id]
    if ($recomputedRounded -ne $row.FairValue) {
        throw "Printed-value mismatch $($row.Id): printed=$($row.FairValue), recomputed=$recomputedRounded"
    }
}

[decimal]$WeightedBeforeFindings = 0.10 * $O5FairValue
[decimal]$WeightedAfterCredits = 0.10 * $O5FairValue
[decimal]$WeightedAfterNol = 0.10 * $O5FairValue
foreach ($case in $Cases) {
    $WeightedBeforeFindings += $case.Probability * $Review[$case.Id].BeforeFindings.FairValue
    $WeightedAfterCredits += $case.Probability * $Review[$case.Id].AfterCredits.FairValue
    $WeightedAfterNol += $case.Probability * $Review[$case.Id].Final.FairValue
}

$JsonText = @'
[
  {"name": "Dual franchise", "probability": 0.20, "fair_value": 50.72},
  {"name": "HAE franchise", "probability": 0.35, "fair_value": 9.07},
  {"name": "Unprotected niche", "probability": 0.20, "fair_value": 0.00},
  {"name": "ATTR pivot", "probability": 0.15, "fair_value": 24.66},
  {"name": "Restructuring exit", "probability": 0.10, "fair_value": 0.00}
]
'@
$ParsedJson = $JsonText | ConvertFrom-Json
if ($ParsedJson.Count -ne $FinalTable.Count) { throw "JSON outcome count failed: parsed=$($ParsedJson.Count), table=$($FinalTable.Count)" }
for ($i = 0; $i -lt $FinalTable.Count; $i++) {
    $properties = @($ParsedJson[$i].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties -notcontains 'name' -or $properties -notcontains 'probability' -or $properties -notcontains 'fair_value') {
        throw "JSON shape failed at index $i"
    }
    if ($ParsedJson[$i].name -ne $FinalTable[$i].Name -or
        [decimal]$ParsedJson[$i].probability -ne $FinalTable[$i].Probability -or
        [decimal]$ParsedJson[$i].fair_value -ne $FinalTable[$i].FairValue) {
        throw "JSON/table mismatch at index $i"
    }
}

# TTM bridge check where opening tax balances were touched by R1/R2.
$Baseline = [ordered]@{}
foreach ($line in $ReportedBaseline.Keys) {
    $values = $ReportedBaseline[$line]
    $Baseline[$line] = [decimal]$values[0] + [decimal]$values[1] - [decimal]$values[2]
}

"KNOWN_TEST=$($Known.ToString('0.0000000000'))"
"BASELINE revenue=$($Baseline.Revenue.ToString('0.000')); op_income=$($Baseline.OperatingIncome.ToString('0.000')); net_income=$($Baseline.NetIncome.ToString('0.000')); da=$($Baseline.DandA.ToString('0.000')); capex=$($Baseline.Capex.ToString('0.000')); sbc=$($Baseline.SBC.ToString('0.000')); cfo=$($Baseline.CashFromOperations.ToString('0.000')); wc_investment=$($Baseline.WorkingCapitalInvestment.ToString('0.000'))"
foreach ($case in $Cases) {
    $set = $Review[$case.Id]
    $b = $set.Final
    "RECOMPUTE $($case.Id): before_ps=$($set.BeforeFindings.FairValue.ToString('0.0000')); credit_ps=$($set.AfterCredits.FairValue.ToString('0.0000')); final_unfloored=$($b.Unfloored.ToString('0.0000')); final_ps=$($b.FairValue.ToString('0.0000')); pv10=$($b.PVExplicit.ToString('0.000')); pvtv=$($b.PVTerminal.ToString('0.000')); credits_used=$($b.CreditUse.ToString('0.000')); residual_nol=$($b.ResidualNol.ToString('0.0')); nol_pv=$($b.NolShieldPV.ToString('0.000')); nol_last_p=$($b.NolLastUsePeriod); bs_error=$($b.MaxBalanceError.ToString('0.0000000000'))"
    "TERMINAL $($case.Id): revenue11=$($b.Revenue11.ToString('0.000')); ebit11=$($b.Ebit11.ToString('0.000')); nopat11=$($b.Nopat11.ToString('0.000')); net_investment11=$($b.NetInvestment11.ToString('0.000')); ocf11=$($b.OwnerCashFlow11.ToString('0.000')); margin=$($b.Margin.ToString('0.0000')); R=$($b.ReturnOnNewCapital.ToString('0.0000'))"
    "SENSITIVITY $($case.Id): minus100=$($set.Minus100.FairValue.ToString('0.00')); plus100=$($set.Plus100.FairValue.ToString('0.00')); no_borrow=$($set.NoBorrow.FairValue.ToString('0.00')); hold_ratios=$($set.HoldRatios.FairValue.ToString('0.00'))"
}
"O5 recovery=$($O5Recovery.ToString('0.000')); pv=$($O5Pv.ToString('0.000')); unfloored=$($O5Unfloored.ToString('0.0000')); final=$($O5FairValue.ToString('0.00'))"
"EFFECTS weighted_before=$($WeightedBeforeFindings.ToString('0.0000')); R1=$((($WeightedAfterCredits-$WeightedBeforeFindings)).ToString('+0.0000;-0.0000;0.0000')); R2=$((($WeightedAfterNol-$WeightedAfterCredits)).ToString('+0.0000;-0.0000;0.0000')); weighted_after=$($WeightedAfterNol.ToString('0.0000'))"
"CHECK probability_sum=$($ProbabilitySum.ToString('0.0000000000')); weighted_from_printed=$($WeightedFromPrinted.ToString('0.0000')); weighted_rounded=$((Get-RoundedCents $WeightedFromPrinted).ToString('0.00')); change_log=PASS; json=PASS"
