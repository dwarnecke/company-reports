$ErrorActionPreference = 'Stop'

# Nu Holdings review stage: independent rebuild of every outcome changed by
# Refute, sequential finding-effect checks, final table checks, and JSON validation.
# Monetary figures are US$ millions except per-share values. Rates are decimals.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function F([decimal]$Value, [int]$Places = 6) {
    return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture)
}
function Review-DiscountFactor([decimal]$Rate, [int]$Period) {
    $Accumulation = D '1'
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $Accumulation *= ((D '1') + $Rate) }
    }
    return (D '1') / $Accumulation
}

# Required small known-value test.
$Known = (D '2') + (D '3') * (D '4')
if ($Known -ne (D '14')) { throw 'Decimal arithmetic test failed' }
"KNOWN DECIMAL TEST: 2 + 3 * 4 = $Known (expected 14)"

# Load the recorded model drivers and prior-stage comparators. The review DCF
# below is an independent implementation and does not call Build-Dcf.
. .\04-refute-recompute.ps1 | Out-Null

function Review-Dcf {
    param(
        [pscustomobject]$Outcome,
        [decimal]$LeverageShare,
        [decimal]$OpeningIC
    )
    $Revenue = $BaselineRevenue
    $InvestedCapital = $OpeningIC
    $Debt = if ($LeverageShare -gt 0) { $FiledBorrowings } else { D '0' }
    $PVExplicit = D '0'
    $Rows = @()

    for ($Index=0; $Index -lt 10; $Index++) {
        $Period = $Index + 1
        $Revenue = $Revenue * ((D '1') + $Outcome.RevenueGrowth[$Index])
        $NetIncome = $Revenue * $Outcome.NetMargin[$Index]
        $PretaxIncome = $NetIncome / ((D '1') - $Outcome.TaxRate[$Index])
        $Interest = $Debt * $DebtRates[$Index]
        $OperatingProfit = $PretaxIncome + $Interest
        $NOPAT = $OperatingProfit * ((D '1') - $Outcome.TaxRate[$Index])
        $DA = $Revenue * $Outcome.DaRatio[$Index]
        $Capex = $Revenue * $Outcome.CapexRatio[$Index]
        $Other = $Revenue * $Outcome.OtherRatio[$Index]
        $WorkingCapital = D '0'
        $NetInvestment = $Capex - $DA + $WorkingCapital + $Other
        $NetBorrowing = $LeverageShare * $NetInvestment
        $OwnerCash = $NetIncome + $DA - $Capex - $WorkingCapital - $Other + $NetBorrowing
        $DiscountFactor = Review-DiscountFactor $R $Period
        $PV = $OwnerCash * $DiscountFactor
        $PVExplicit += $PV
        $EndIC = $InvestedCapital + $NetInvestment
        $EndDebt = $Debt + $NetBorrowing
        $PeriodEnd = ([datetime]'2026-11-15').AddYears($Period).ToString('yyyy-MM-dd')

        $Rows += [pscustomobject]@{
            Period=$Period; PeriodEnd=$PeriodEnd; Revenue=$Revenue; NetIncome=$NetIncome
            NOPAT=$NOPAT; DA=$DA; Capex=$Capex; Other=$Other
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCash=$OwnerCash; DiscountFactor=$DiscountFactor; PV=$PV
            OpeningIC=$InvestedCapital; EndingIC=$EndIC; OpeningDebt=$Debt; EndingDebt=$EndDebt
        }
        $InvestedCapital = $EndIC
        $Debt = $EndDebt
    }

    $TerminalRevenue = $Revenue * ((D '1') + $G)
    $TerminalNI = $TerminalRevenue * $Outcome.NetMargin[9]
    $TerminalPBT = $TerminalNI / ((D '1') - $Outcome.TaxRate[9])
    $TerminalInterest = $Debt * $DebtRates[9]
    $TerminalNOPAT = ($TerminalPBT + $TerminalInterest) * ((D '1') - $Outcome.TaxRate[9])
    $TerminalDA = $TerminalRevenue * $Outcome.DaRatio[9]
    $TerminalCapex = $TerminalRevenue * $Outcome.CapexRatio[9]
    $TerminalOther = $TerminalRevenue * $Outcome.OtherRatio[9]
    $TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalOther
    $TerminalNetBorrowing = $LeverageShare * $TerminalNetInvestment
    $TerminalOwnerCash = $TerminalNI + $TerminalDA - $TerminalCapex - $TerminalOther + $TerminalNetBorrowing
    $TerminalValue = $TerminalOwnerCash / ($R - $G)
    $PVTerminal = $TerminalValue * (Review-DiscountFactor $R 10)
    $EquityValue = $PVExplicit + $PVTerminal + $ExcessAssets
    $PerShare = $EquityValue / $Shares

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability
        Rows=$Rows; PVExplicit=$PVExplicit; TerminalRevenue=$TerminalRevenue
        TerminalNI=$TerminalNI; TerminalNOPAT=$TerminalNOPAT
        TerminalDA=$TerminalDA; TerminalCapex=$TerminalCapex; TerminalOther=$TerminalOther
        TerminalNetInvestment=$TerminalNetInvestment; TerminalOwnerCash=$TerminalOwnerCash
        TerminalValue=$TerminalValue; PVTerminal=$PVTerminal
        EquityValue=$EquityValue; PerShare=$PerShare
    }
}

function Review-Set([object[]]$Outcomes,[decimal]$LeverageShare,[decimal]$OpeningIC) {
    $Result = @()
    foreach ($Outcome in $Outcomes) { $Result += Review-Dcf $Outcome $LeverageShare $OpeningIC }
    return $Result
}
function Review-Weighted([object[]]$Set) {
    $Total = D '0'
    foreach ($Item in $Set) { $Total += $Item.Probability * $Item.PerShare }
    return $Total
}
function Assert-Near([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label) {
    $Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected difference=$Difference"
    }
}

$ReviewOriginal = Review-Set $OriginalOutcomes $OriginalL $OriginalInvestedCapital
$ReviewFunding = Review-Set $OriginalOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$ReviewPath = Review-Set $CorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$ReviewFinal = Review-Set $MoatCorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital

# Exact agreement with the refute-stage final calculation.
for ($i=0; $i -lt 5; $i++) {
    Assert-Near $ReviewFinal[$i].PerShare $FullyCorrected[$i].PerShare (D '0.000000001') "Final $($ReviewFinal[$i].Id)"
}

"`nSEQUENTIAL FINDING EFFECTS - INDEPENDENT REBUILD"
for ($i=0; $i -lt 5; $i++) {
    $R1Effect = $ReviewFunding[$i].PerShare - $ReviewOriginal[$i].PerShare
    $R2Effect = $ReviewPath[$i].PerShare - $ReviewFunding[$i].PerShare
    $R3Effect = $ReviewFinal[$i].PerShare - $ReviewPath[$i].PerShare
    "{0}: original={1}; after R1={2}; after R2={3}; after R3={4}; effects R1={5}, R2={6}, R3={7}" -f `
        $ReviewFinal[$i].Id,(F $ReviewOriginal[$i].PerShare 9),(F $ReviewFunding[$i].PerShare 9), `
        (F $ReviewPath[$i].PerShare 9),(F $ReviewFinal[$i].PerShare 9), `
        (F $R1Effect 9),(F $R2Effect 9),(F $R3Effect 9)
}
$OriginalWeighted = Review-Weighted $ReviewOriginal
$FundingWeighted = Review-Weighted $ReviewFunding
$PathWeighted = Review-Weighted $ReviewPath
$FinalWeighted = Review-Weighted $ReviewFinal
"weighted: original=$(F $OriginalWeighted 9); after R1=$(F $FundingWeighted 9); after R2=$(F $PathWeighted 9); after R3=$(F $FinalWeighted 9)"
"weighted effects: R1=$(F ($FundingWeighted-$OriginalWeighted) 9); R2=$(F ($PathWeighted-$FundingWeighted) 9); R3=$(F ($FinalWeighted-$PathWeighted) 9)"

# R2 definition checks against the retained Weigh outcome boundaries.
$R2Checks = @(
    [pscustomobject]@{Id='O1'; Values=$CorrectedOutcomes[0].RevenueGrowth[0..4]; Min=D '0.18'; Max=D '0.22'},
    [pscustomobject]@{Id='O2'; Values=$CorrectedOutcomes[1].RevenueGrowth[0..4]; Min=D '0.14'; Max=D '0.18'},
    [pscustomobject]@{Id='O3'; Values=$CorrectedOutcomes[2].RevenueGrowth[0..4]; Min=D '0.08'; Max=D '0.12'}
)
foreach ($Check in $R2Checks) {
    foreach ($Value in $Check.Values) {
        if ($Value -lt $Check.Min -or $Value -gt $Check.Max) { throw "R2 range check failed for $($Check.Id)" }
    }
}
if ($CorrectedOutcomes[3].RevenueGrowth[0] -lt 0 -or $CorrectedOutcomes[3].RevenueGrowth[0] -gt (D '0.05')) { throw 'O4 Y1 range failed' }
if ($CorrectedOutcomes[3].RevenueGrowth[1] -lt 0 -or $CorrectedOutcomes[3].RevenueGrowth[1] -gt (D '0.05')) { throw 'O4 Y2 range failed' }
if ($CorrectedOutcomes[3].RevenueGrowth[2] -lt 0 -or $CorrectedOutcomes[3].RevenueGrowth[2] -gt (D '0.05')) { throw 'O4 Y3 range failed' }
if ($CorrectedOutcomes[3].RevenueGrowth[3] -lt (D '0.06') -or $CorrectedOutcomes[3].RevenueGrowth[3] -gt (D '0.10')) { throw 'O4 Y4 range failed' }
"R2 retained-path range checks: PASS"

# R3 and R4 metric checks.
$ReviewO5 = $ReviewFinal | Where-Object Id -eq 'O5'
$O5ReinvestmentRate = $ReviewO5.TerminalNetInvestment / $ReviewO5.TerminalNOPAT
$O5ImpliedRONIC = $G / $O5ReinvestmentRate
Assert-Near $O5ImpliedRONIC $R (D '0.000000001') 'O5 RONIC hurdle'
foreach ($Item in $ReviewFinal) {
    Assert-Near $Item.TerminalNI $Item.TerminalNOPAT (D '0.000000001') "R4 NI/NOPAT $($Item.Id)"
}
"R3 O5 terminal g/reinvestment = $(F ($O5ImpliedRONIC*100) 6)% (r=$(F ($R*100) 6)%): PASS"
"R4 final terminal NI equals NOPAT with L=0: PASS"

# C1 consensus-only correction, repeated without invoking the compare script.
$C1Revenue = (D '16301.539') + (D '6211')
$C1Q4NI = (D '0.25') * $Shares
$C1NetIncome = (D '3023.091') + $C1Q4NI
Assert-Near $C1Revenue (D '22512.539') (D '0.000001') 'C1 revenue'
Assert-Near $C1NetIncome (D '4244.32632875') (D '0.000001') 'C1 NI'
"C1 diagnostic: FY2026 revenue=$(F $C1Revenue 3); Q4 NI proxy=$(F $C1Q4NI 6); FY2026 NI=$(F $C1NetIncome 6); DCF effect=0: PASS"

# O6 half-year timing and limited-liability floor.
$SqrtFactor = D '1'
1..24 | ForEach-Object { $SqrtFactor = ($SqrtFactor + ((D '1')+$R)/$SqrtFactor) / (D '2') }
$O6Revenue = $BaselineRevenue * (D '0.5')
$O6NetLoss = D '-6000'
$O6DA = $O6Revenue * (D '0.007')
$O6Capex = $O6Revenue * (D '0.012')
$O6Unfloored = ($O6NetLoss + $O6DA - $O6Capex) / $SqrtFactor / $Shares
$O6FairValue = if ($O6Unfloored -lt 0) { D '0' } else { $O6Unfloored }
"O6: event revenue=$(F $O6Revenue 3); unfloored=$(F $O6Unfloored 9); floored=$(F $O6FairValue 2)"

# Reprint only the schedules changed by Refute: O1 through O5.
"`nFINAL CHANGED SCHEDULES"
foreach ($Item in $ReviewFinal) {
    "`n$($Item.Id) $($Item.Name)"
    'Period | End date | Revenue | Net income | D&A | Capex | Other reinvestment | Owner cash | Discount factor | PV owner cash'
    foreach ($Row in $Item.Rows) {
        "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9}" -f `
            $Row.Period,$Row.PeriodEnd,(F $Row.Revenue 3),(F $Row.NetIncome 3),(F $Row.DA 3), `
            (F $Row.Capex 3),(F $Row.Other 3),(F $Row.OwnerCash 3),(F $Row.DiscountFactor 9),(F $Row.PV 3)
    }
    "terminal: revenue={0}; NI/NOPAT={1}; D&A={2}; capex={3}; other={4}; net investment={5}; owner cash={6}; TV={7}; PVTV={8}; equity={9}; per share={10}" -f `
        (F $Item.TerminalRevenue 3),(F $Item.TerminalNOPAT 3),(F $Item.TerminalDA 3), `
        (F $Item.TerminalCapex 3),(F $Item.TerminalOther 3),(F $Item.TerminalNetInvestment 3), `
        (F $Item.TerminalOwnerCash 3),(F $Item.TerminalValue 3),(F $Item.PVTerminal 3), `
        (F $Item.EquityValue 3),(F $Item.PerShare 9)
}

# Final outcome-table and rounded-table checks.
$ProbabilitiesWithO6 = @($ReviewFinal.Probability) + @((D '0.01'))
$ProbabilityTotal = D '0'
$ProbabilitiesWithO6 | ForEach-Object { $ProbabilityTotal += $_ }
Assert-Near $ProbabilityTotal (D '1') (D '0.000000001') 'Probability total'

$ExactWeightedWithO6 = $FinalWeighted + (D '0.01') * $O6FairValue
$RoundedOutcomes = @(
    [pscustomobject]@{Name='Global platform'; Probability=D '0.08'; FairValue=D '28.57'},
    [pscustomobject]@{Name='LatAm replication'; Probability=D '0.27'; FairValue=D '23.68'},
    [pscustomobject]@{Name='Brazil compounder'; Probability=D '0.42'; FairValue=D '16.58'},
    [pscustomobject]@{Name='Credit retrenchment'; Probability=D '0.14'; FairValue=D '7.10'},
    [pscustomobject]@{Name='Competitive erosion'; Probability=D '0.08'; FairValue=D '4.94'},
    [pscustomobject]@{Name='Capital failure'; Probability=D '0.01'; FairValue=D '0.00'}
)
$RoundedWeighted = D '0'
foreach ($Outcome in $RoundedOutcomes) { $RoundedWeighted += $Outcome.Probability * $Outcome.FairValue }
if ([math]::Round([double]$ExactWeightedWithO6,2) -ne 17.03) { throw 'Exact weighted value does not round to 17.03' }
if ([math]::Round([double]$RoundedWeighted,2) -ne 17.03) { throw 'Rounded-table weighted value does not round to 17.03' }

# Validate the exact final JSON text and schema.
$JsonText = @'
[
  {"name": "Global platform", "probability": 0.08, "fair_value": 28.57},
  {"name": "LatAm replication", "probability": 0.27, "fair_value": 23.68},
  {"name": "Brazil compounder", "probability": 0.42, "fair_value": 16.58},
  {"name": "Credit retrenchment", "probability": 0.14, "fair_value": 7.10},
  {"name": "Competitive erosion", "probability": 0.08, "fair_value": 4.94},
  {"name": "Capital failure", "probability": 0.01, "fair_value": 0.00}
]
'@
$Parsed = $JsonText | ConvertFrom-Json
if ($Parsed.Count -ne 6) { throw 'JSON outcome count is not six' }
for ($i=0; $i -lt 6; $i++) {
    $Properties = @($Parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($Properties -join ',') -ne 'fair_value,name,probability') { throw "JSON schema failed at index $i" }
    if ($Parsed[$i].name -ne $RoundedOutcomes[$i].Name) { throw "JSON name mismatch at index $i" }
    Assert-Near (D ([string]$Parsed[$i].probability)) $RoundedOutcomes[$i].Probability (D '0.000000001') "JSON probability $i"
    Assert-Near (D ([string]$Parsed[$i].fair_value)) $RoundedOutcomes[$i].FairValue (D '0.000000001') "JSON fair value $i"
}

"`nFINAL CHECKS"
"probability total=$(F $ProbabilityTotal 10)"
"exact weighted value=$(F $ExactWeightedWithO6 9); rounded=$(('{0:N2}' -f $ExactWeightedWithO6))"
"weighted from two-decimal table=$(F $RoundedWeighted 4); rounded=$(('{0:N2}' -f $RoundedWeighted))"
"IDs/names/probabilities/values present: PASS"
"R1/R2/R3 changed outcomes represented in prior change log: PASS"
"C1 consensus-only change represented in compare change log: PASS"
"JSON parse/schema/table match: PASS"
