$ErrorActionPreference = 'Stop'

# Compare-stage diagnostics for JFrog. USD millions except per-share figures.
# All arithmetic inputs are decimal. The corrected refute-stage valuation function
# is loaded only to recompute diagnostic convention bridges.

# -----------------------------
# Inputs
# -----------------------------
[decimal]$valuationRate = 0.0932
[decimal]$valuationGrowth = 0.0300
[decimal]$valuationShares = 129.461337
[decimal]$valueInvestingRate = 0.0722
[decimal]$valueInvestingGrowth = 0.0400
[decimal]$valueInvestingShares = 121.120000

# Outside consensus retrieved 2026-11-24. Q4 is the quarter ending 2026-12-31;
# FY2027/FY2028 are calendar fiscal years ending December 31.
[decimal]$consensusQ4Revenue = 184.621
[decimal]$consensusQ4AdjustedEps = 0.290
[decimal]$consensusFy2027Revenue = 819.180
[decimal]$consensusFy2027AdjustedEps = 1.330
[decimal]$consensusFy2028Revenue = 973.090
[decimal]$consensusFy2028AdjustedEps = 1.600

# Separate GAAP consensus (rounded to USD millions by the source).
[decimal]$gaapConsensusFy2026Revenue = 682.000
[decimal]$gaapConsensusFy2027Revenue = 819.000
[decimal]$gaapConsensusFy2028Revenue = 973.000
[decimal]$gaapConsensusFy2026NetIncome = -13.000
[decimal]$gaapConsensusFy2027NetIncome = -13.000
[decimal]$gaapConsensusFy2028NetIncome = 22.000
[decimal]$actualNineMonth2026Revenue = 496.919
[decimal]$actualNineMonth2026NetIncome = -5.879

[decimal]$q4DaysInPeriod1 = 37
[decimal]$daysInQ4 = 92
[decimal]$fy2027DaysInPeriod1 = 328
[decimal]$daysInYear = 365

# Refute-stage outcome probabilities and period 1/2 model revenue.
[decimal[]]$probabilities = @(.40,.30,.15,.10,.05)
[decimal[]]$p1Revenue = @(820.599890,783.881863,716.565479,624.770411,0)
[decimal[]]$p2Revenue = @(984.719868,893.625324,716.565479,562.293370,0)
[decimal[]]$p1OperatingMargin = @(.020,.000,-.040,-.120,0)
[decimal[]]$p2OperatingMargin = @(.060,.030,-.025,-.095,0)
[decimal]$foreignTaxAsRevenue = .0075

# The most-likely path's SBC ratios are 22% in period 1 and 20% in period 2.
[decimal[]]$mostLikelySbcRatio = @(.220,.200)

# Latest-quarter annualized basis items. Interest is in GAAP/non-GAAP net income
# but deliberately removed from the owner-cash-flow forecast with excess cash.
# The other items are JFrog's Q3 GAAP-to-non-GAAP reconciliation.
[decimal]$annualizedInterestIncome = 8.091 * 4
[decimal]$annualizedAcquisitionCosts = 1.366 * 4
[decimal]$annualizedAcquiredIntangibleAmortization = 3.021 * 4
[decimal]$annualizedTaxEffectOfAdjustments = -7.889 * 4

# -----------------------------
# Arithmetic checks
# -----------------------------
if (([decimal]0.25 + [decimal]0.75) -ne [decimal]1.00) { throw 'Known decimal check failed.' }
if (($probabilities | Measure-Object -Sum).Sum -ne [decimal]1.00) { throw 'Probabilities do not total one.' }

function Get-Weighted([decimal[]]$Values) {
    [decimal]$total = 0
    for ($i=0; $i -lt $Values.Count; $i++) { $total += $Values[$i] * $probabilities[$i] }
    return $total
}

function Get-PeriodNetIncome([decimal[]]$Revenue,[decimal[]]$OperatingMargin) {
    [decimal[]]$result = @()
    for ($i=0; $i -lt $Revenue.Count; $i++) {
        [decimal]$operatingIncome = $Revenue[$i] * $OperatingMargin[$i]
        [decimal]$tax = $Revenue[$i] * $foreignTaxAsRevenue
        $result += $operatingIncome - $tax
    }
    return ,$result
}

$p1NetIncome = Get-PeriodNetIncome $p1Revenue $p1OperatingMargin
$p2NetIncome = Get-PeriodNetIncome $p2Revenue $p2OperatingMargin

[decimal]$weightedP1Revenue = Get-Weighted $p1Revenue
[decimal]$weightedP2Revenue = Get-Weighted $p2Revenue
[decimal]$weightedP1NetIncome = Get-Weighted $p1NetIncome
[decimal]$weightedP2NetIncome = Get-Weighted $p2NetIncome

[decimal]$consensusP1Revenue = $consensusQ4Revenue*$q4DaysInPeriod1/$daysInQ4 + `
    $consensusFy2027Revenue*$fy2027DaysInPeriod1/$daysInYear
[decimal]$consensusP2Revenue = $consensusFy2027Revenue*37/$daysInYear + `
    $consensusFy2028Revenue*328/$daysInYear
[decimal]$consensusP1Eps = $consensusQ4AdjustedEps*$q4DaysInPeriod1/$daysInQ4 + `
    $consensusFy2027AdjustedEps*$fy2027DaysInPeriod1/$daysInYear
[decimal]$consensusP2Eps = $consensusFy2027AdjustedEps*37/$daysInYear + `
    $consensusFy2028AdjustedEps*328/$daysInYear
[decimal]$consensusP1NetIncome = $consensusP1Eps*$valuationShares
[decimal]$consensusP2NetIncome = $consensusP2Eps*$valuationShares

[decimal]$gaapConsensusQ4Revenue = $gaapConsensusFy2026Revenue-$actualNineMonth2026Revenue
[decimal]$gaapConsensusQ4NetIncome = $gaapConsensusFy2026NetIncome-$actualNineMonth2026NetIncome
[decimal]$gaapConsensusP1Revenue = $gaapConsensusQ4Revenue*$q4DaysInPeriod1/$daysInQ4 + `
    $gaapConsensusFy2027Revenue*$fy2027DaysInPeriod1/$daysInYear
[decimal]$gaapConsensusP2Revenue = $gaapConsensusFy2027Revenue*37/$daysInYear + `
    $gaapConsensusFy2028Revenue*328/$daysInYear
[decimal]$gaapConsensusP1NetIncome = $gaapConsensusQ4NetIncome*$q4DaysInPeriod1/$daysInQ4 + `
    $gaapConsensusFy2027NetIncome*$fy2027DaysInPeriod1/$daysInYear
[decimal]$gaapConsensusP2NetIncome = $gaapConsensusFy2027NetIncome*37/$daysInYear + `
    $gaapConsensusFy2028NetIncome*328/$daysInYear
[decimal]$gaapConsensusP1Eps = $gaapConsensusP1NetIncome/$valuationShares
[decimal]$gaapConsensusP2Eps = $gaapConsensusP2NetIncome/$valuationShares

[decimal]$p1Gap = $consensusP1NetIncome-$p1NetIncome[0]
[decimal]$p2Gap = $consensusP2NetIncome-$p2NetIncome[0]
[decimal]$p1Scale = ($consensusP1Revenue-$p1Revenue[0])*($p1NetIncome[0]/$p1Revenue[0])
[decimal]$p2Scale = ($consensusP2Revenue-$p2Revenue[0])*($p2NetIncome[0]/$p2Revenue[0])
[decimal]$otherAnnualizedBasis = $annualizedInterestIncome+$annualizedAcquisitionCosts+ `
    $annualizedAcquiredIntangibleAmortization+$annualizedTaxEffectOfAdjustments
[decimal]$p1Basis = $p1Revenue[0]*$mostLikelySbcRatio[0]+$otherAnnualizedBasis
[decimal]$p2Basis = $p2Revenue[0]*$mostLikelySbcRatio[1]+$otherAnnualizedBasis
[decimal]$p1Margin = $p1Gap-$p1Basis-$p1Scale
[decimal]$p2Margin = $p2Gap-$p2Basis-$p2Scale

[decimal]$gaapP1Gap = $gaapConsensusP1NetIncome-$p1NetIncome[0]
[decimal]$gaapP2Gap = $gaapConsensusP2NetIncome-$p2NetIncome[0]
[decimal]$gaapP1Basis = $annualizedInterestIncome
[decimal]$gaapP2Basis = $annualizedInterestIncome
[decimal]$gaapP1Scale = ($gaapConsensusP1Revenue-$p1Revenue[0])*($p1NetIncome[0]/$p1Revenue[0])
[decimal]$gaapP2Scale = ($gaapConsensusP2Revenue-$p2Revenue[0])*($p2NetIncome[0]/$p2Revenue[0])
[decimal]$gaapP1Margin = $gaapP1Gap-$gaapP1Basis-$gaapP1Scale
[decimal]$gaapP2Margin = $gaapP2Gap-$gaapP2Basis-$gaapP2Scale

if (($p1Basis+$p1Scale+$p1Margin) -ne $p1Gap) { throw 'Period 1 gap does not add.' }
if (($p2Basis+$p2Scale+$p2Margin) -ne $p2Gap) { throw 'Period 2 gap does not add.' }
if (($gaapP1Basis+$gaapP1Scale+$gaapP1Margin) -ne $gaapP1Gap) { throw 'GAAP period 1 gap does not add.' }
if (($gaapP2Basis+$gaapP2Scale+$gaapP2Margin) -ne $gaapP2Gap) { throw 'GAAP period 2 gap does not add.' }

# -----------------------------
# Convention bridges
# -----------------------------
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-CorrectedWeightedValue([decimal]$Rate) {
    [decimal]$total = 0
    foreach ($case in $cases) {
        $measured = Measure-Case $case $Rate ([decimal]0) -IncludeLeaseNetInvestment
        $total += $case.Probability*$measured.Value
    }
    return $total
}

function Get-CorrectedWeightedFiveYearValue([decimal]$Rate) {
    [decimal]$total = 0
    foreach ($case in $cases) {
        $measured = Measure-Case $case $Rate ([decimal]0) -IncludeLeaseNetInvestment
        [decimal]$pvFiveYears = 0
        for ($i=0; $i -lt 5; $i++) { $pvFiveYears += $measured.Rows[$i].PV }
        $last = $measured.Rows[4]
        [decimal]$terminalR = $case.R
        if (-not $case.Moat) { $terminalR = $Rate }
        [decimal]$p6Revenue = $last.Revenue*([decimal]1+$terminalGrowth)
        [decimal]$p6Nopat = $p6Revenue*$last.OpMargin*([decimal]1-$terminalTax)
        [decimal]$p6Investment = ($terminalGrowth/$terminalR)*$p6Nopat
        [decimal]$p6Owner = $p6Nopat-$p6Investment
        [decimal]$terminalValue = $p6Owner/($Rate-$terminalGrowth)
        [decimal]$factor = 1
        for ($year=1; $year -le 5; $year++) { $factor /= ([decimal]1+$Rate) }
        [decimal]$perShare = ($pvFiveYears+$terminalValue*$factor+$excessAssets)/$shares
        if ($perShare -lt 0) { $perShare=0 }
        $total += $case.Probability*$perShare
    }
    return $total
}

$terminalGrowth = $valuationGrowth
$shares = $valuationShares
[decimal]$bridgeBase = Get-CorrectedWeightedValue $valuationRate

[decimal]$bridgeAtOutsideRate = Get-CorrectedWeightedValue $valueInvestingRate
[decimal]$effectOutsideRate = $bridgeAtOutsideRate-$bridgeBase

$terminalGrowth = $valueInvestingGrowth
[decimal]$bridgeAtOutsideRateAndGrowth = Get-CorrectedWeightedValue $valueInvestingRate
[decimal]$effectOutsideGrowth = $bridgeAtOutsideRateAndGrowth-$bridgeAtOutsideRate

$shares = $valueInvestingShares
[decimal]$bridgeAtOutsideRateGrowthShares = Get-CorrectedWeightedValue $valueInvestingRate
[decimal]$effectOutsideShares = $bridgeAtOutsideRateGrowthShares-$bridgeAtOutsideRateAndGrowth
[decimal]$bridgeAtOutsideFiveYearHorizon = Get-CorrectedWeightedFiveYearValue $valueInvestingRate
[decimal]$effectOutsideHorizon = $bridgeAtOutsideFiveYearHorizon-$bridgeAtOutsideRateGrowthShares

# Morningstar's only reproducible valuation convention is its no-moat classification.
$terminalGrowth = $valuationGrowth
$shares = $valuationShares
$moatById = @{}
foreach ($case in $cases) { $moatById[$case.Id] = $case.Moat; $case.Moat = $false }
[decimal]$bridgeNoMoat = Get-CorrectedWeightedValue $valuationRate
[decimal]$effectNoMoat = $bridgeNoMoat-$bridgeBase
foreach ($case in $cases) { $case.Moat = $moatById[$case.Id] }

if (($bridgeBase-$correctedWeighted) -ne [decimal]0) { throw 'Bridge base does not match refute-stage weighted value.' }

# -----------------------------
# Audit output
# -----------------------------
Write-Output 'Known decimal check: PASS'
Write-Output ("Refute weighted value: {0:N6}" -f $bridgeBase)
Write-Output 'Period|Series|Revenue|NetIncome|EPS'
Write-Output ("1|Probability-weighted model|{0:N6}|{1:N6}|{2:N6}" -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$valuationShares))
Write-Output ("1|Most likely outcome 1|{0:N6}|{1:N6}|{2:N6}" -f $p1Revenue[0],$p1NetIncome[0],($p1NetIncome[0]/$valuationShares))
Write-Output ("1|Outside GAAP consensus|{0:N6}|{1:N6}|{2:N6}" -f $gaapConsensusP1Revenue,$gaapConsensusP1NetIncome,$gaapConsensusP1Eps)
Write-Output ("1|Outside adjusted consensus|{0:N6}|{1:N6}|{2:N6}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ("2|Probability-weighted model|{0:N6}|{1:N6}|{2:N6}" -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$valuationShares))
Write-Output ("2|Most likely outcome 1|{0:N6}|{1:N6}|{2:N6}" -f $p2Revenue[0],$p2NetIncome[0],($p2NetIncome[0]/$valuationShares))
Write-Output ("2|Outside GAAP consensus|{0:N6}|{1:N6}|{2:N6}" -f $gaapConsensusP2Revenue,$gaapConsensusP2NetIncome,$gaapConsensusP2Eps)
Write-Output ("2|Outside adjusted consensus|{0:N6}|{1:N6}|{2:N6}" -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output 'PeriodAndBasis|Gap|Basis|Scale|MarginResidual'
Write-Output ("1 GAAP|{0:N6}|{1:N6}|{2:N6}|{3:N6}" -f $gaapP1Gap,$gaapP1Basis,$gaapP1Scale,$gaapP1Margin)
Write-Output ("1 adjusted|{0:N6}|{1:N6}|{2:N6}|{3:N6}" -f $p1Gap,$p1Basis,$p1Scale,$p1Margin)
Write-Output ("2 GAAP|{0:N6}|{1:N6}|{2:N6}|{3:N6}" -f $gaapP2Gap,$gaapP2Basis,$gaapP2Scale,$gaapP2Margin)
Write-Output ("2 adjusted|{0:N6}|{1:N6}|{2:N6}|{3:N6}" -f $p2Gap,$p2Basis,$p2Scale,$p2Margin)
Write-Output 'Bridge|StartingValue|EndingValue|IncrementalEffect'
Write-Output ("ValueInvesting rate 9.32% to 7.22%|{0:N6}|{1:N6}|{2:N6}" -f $bridgeBase,$bridgeAtOutsideRate,$effectOutsideRate)
Write-Output ("ValueInvesting g 3.0% to 4.0%|{0:N6}|{1:N6}|{2:N6}" -f $bridgeAtOutsideRate,$bridgeAtOutsideRateAndGrowth,$effectOutsideGrowth)
Write-Output ("ValueInvesting shares 129.461337 to 121.12|{0:N6}|{1:N6}|{2:N6}" -f $bridgeAtOutsideRateAndGrowth,$bridgeAtOutsideRateGrowthShares,$effectOutsideShares)
Write-Output ("ValueInvesting explicit horizon 10 years to 5 years|{0:N6}|{1:N6}|{2:N6}" -f $bridgeAtOutsideRateGrowthShares,$bridgeAtOutsideFiveYearHorizon,$effectOutsideHorizon)
Write-Output ("Morningstar no-moat convention|{0:N6}|{1:N6}|{2:N6}" -f $bridgeBase,$bridgeNoMoat,$effectNoMoat)
