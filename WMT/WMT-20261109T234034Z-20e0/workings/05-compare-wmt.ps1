# Walmart Inc. (WMT) compare-stage calculations
# Valuation date: 2026-11-09. Monetary amounts are USD millions unless noted.
# Consensus is seasonally re-based to the model's rolling dates and to the
# model's constant diluted share count. Outside fair values and market quotes
# never enter the corrected DCF.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Compare-Abs([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function Compare-DiscountFactors([decimal]$rate) {
    $answer = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor *= ([decimal]1 + $rate)
        $answer += ([decimal]1 / $factor)
    }
    return ,$answer
}

# Required decimal test.
[decimal]$known = [decimal]1.50 + [decimal]2.25
if ($known -ne [decimal]3.75) { throw 'Decimal arithmetic test failed.' }

# Import the refute-corrected schedules. Capturing output leaves only this
# script's audit trail on stdout.
$refuteOutput = . (Join-Path $PSScriptRoot '04-refute-audit.ps1')

# Consensus inputs available on 2026-11-09.
# Annual FY2027/FY2028: S&P Global Market Intelligence via StockAnalysis.
# Annual FY2029: QDD Research consensus aggregation.
# Quarterly Q4 FY2027/Q1 FY2028: Backpack Securities consensus aggregation.
[decimal]$consFy27Revenue = 752860
[decimal]$consFy28Revenue = 785530
[decimal]$consFy29Revenue = 822646
[decimal]$consFy27Eps = 2.89
[decimal]$consFy28Eps = 3.23
[decimal]$consFy29Eps = 3.62
[decimal]$consQ4Fy27Revenue = 200360
[decimal]$consQ1Fy28Revenue = 185350
[decimal]$consQ4Fy27Eps = 0.78
[decimal]$consQ1Fy28Eps = 0.74

# The inaccessible FY2028 quarterly consensus is derived from the annual
# residual. Revenue seasonality uses FY2027 Q2 actual plus Q3/Q4 consensus;
# adjusted-EPS seasonality uses Q2 actual adjusted EPS plus Q3/Q4 consensus.
[decimal]$fy27Q2Revenue = 187937
[decimal]$consQ3Fy27Revenue = 187240
[decimal]$fy27Q2AdjustedEps = 0.81
[decimal]$consQ3Fy27Eps = 0.64

[decimal]$fy28RevenueResidual = $consFy28Revenue - $consQ1Fy28Revenue
[decimal]$revenueSeasonalityDenominator = $fy27Q2Revenue + $consQ3Fy27Revenue + $consQ4Fy27Revenue
[decimal]$consQ2Fy28Revenue = $fy28RevenueResidual * $fy27Q2Revenue / $revenueSeasonalityDenominator
[decimal]$consQ3Fy28Revenue = $fy28RevenueResidual * $consQ3Fy27Revenue / $revenueSeasonalityDenominator
[decimal]$consQ4Fy28Revenue = $fy28RevenueResidual * $consQ4Fy27Revenue / $revenueSeasonalityDenominator

[decimal]$fy28EpsResidual = $consFy28Eps - $consQ1Fy28Eps
[decimal]$epsSeasonalityDenominator = $fy27Q2AdjustedEps + $consQ3Fy27Eps + $consQ4Fy27Eps
[decimal]$consQ2Fy28Eps = $fy28EpsResidual * $fy27Q2AdjustedEps / $epsSeasonalityDenominator
[decimal]$consQ3Fy28Eps = $fy28EpsResidual * $consQ3Fy27Eps / $epsSeasonalityDenominator
[decimal]$consQ4Fy28Eps = $fy28EpsResidual * $consQ4Fy27Eps / $epsSeasonalityDenominator

# FY2029 quarters use the derived FY2028 seasonal shares because no public
# quarter-by-quarter FY2029 consensus was accessible.
$fy28QuarterRevenue = @($consQ1Fy28Revenue,$consQ2Fy28Revenue,$consQ3Fy28Revenue,$consQ4Fy28Revenue)
$fy28QuarterEps = @($consQ1Fy28Eps,$consQ2Fy28Eps,$consQ3Fy28Eps,$consQ4Fy28Eps)
$fy29QuarterRevenue = @()
$fy29QuarterEps = @()
for ($i = 0; $i -lt 4; $i++) {
    $fy29QuarterRevenue += $consFy29Revenue * $fy28QuarterRevenue[$i] / $consFy28Revenue
    $fy29QuarterEps += $consFy29Eps * $fy28QuarterEps[$i] / $consFy28Eps
}

[decimal]$q4CurrentFutureFraction = [decimal]83 / [decimal]92
[decimal]$q4NextStubFraction = [decimal]9 / [decimal]92

# P1: 83 days of FY2027 Q4, FY2028 Q1-Q3, and nine days of FY2028 Q4.
[decimal]$consP1Revenue = ($consQ4Fy27Revenue * $q4CurrentFutureFraction) +
    $consQ1Fy28Revenue + $consQ2Fy28Revenue + $consQ3Fy28Revenue +
    ($consQ4Fy28Revenue * $q4NextStubFraction)
[decimal]$consP1Eps = ($consQ4Fy27Eps * $q4CurrentFutureFraction) +
    $consQ1Fy28Eps + $consQ2Fy28Eps + $consQ3Fy28Eps +
    ($consQ4Fy28Eps * $q4NextStubFraction)
[decimal]$consP1NetIncomeEquivalent = $consP1Eps * $shares

# P2: 83 days of FY2028 Q4, FY2029 Q1-Q3, and nine days of FY2029 Q4.
[decimal]$consP2Revenue = ($consQ4Fy28Revenue * $q4CurrentFutureFraction) +
    $fy29QuarterRevenue[0] + $fy29QuarterRevenue[1] + $fy29QuarterRevenue[2] +
    ($fy29QuarterRevenue[3] * $q4NextStubFraction)
[decimal]$consP2Eps = ($consQ4Fy28Eps * $q4CurrentFutureFraction) +
    $fy29QuarterEps[0] + $fy29QuarterEps[1] + $fy29QuarterEps[2] +
    ($fy29QuarterEps[3] * $q4NextStubFraction)
[decimal]$consP2NetIncomeEquivalent = $consP2Eps * $shares

# Probability-weighted operating statements are conditional on no O5 funding
# failure. O5 is an event/recovery path and has no stable income statements.
[decimal]$operatingProbability = 0
foreach ($a in $operatingOutcomes) { $operatingProbability += $a.Probability }
if ($operatingProbability -ne [decimal]0.995) { throw 'Operating probability changed.' }

$weightedOperating = @()
for ($p = 0; $p -lt 2; $p++) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($a in $operatingOutcomes) {
        $row = $fullyCorrected[$a.ID].Rows[$p]
        [decimal]$totalRevenue = $row.Sales * ([decimal]1 + $a.OtherIncomePct[$p])
        $revenue += $a.Probability * $totalRevenue
        $netIncome += $a.Probability * $row.NI
    }
    $revenue /= $operatingProbability
    $netIncome /= $operatingProbability
    $weightedOperating += [pscustomobject]@{ P=$p+1; Revenue=$revenue; NI=$netIncome; EPS=$netIncome/$shares }
}

$o1Compare = @()
for ($p = 0; $p -lt 2; $p++) {
    $row = $fullyCorrected['O1'].Rows[$p]
    [decimal]$totalRevenue = $row.Sales * ([decimal]1 + $o1.OtherIncomePct[$p])
    $o1Compare += [pscustomobject]@{ P=$p+1; Revenue=$totalRevenue; NI=$row.NI; EPS=$row.NI/$shares; Margin=$row.NI/$totalRevenue }
}

# Consensus-minus-O1 earnings gaps. Identified basis is zero after rebasing the
# consensus EPS to the run share count and because both series exclude equity-
# investment fair-value changes and use normalized tax. Unknown future analyst
# adjustments remain a limitation, not a fabricated amount.
$consensusCompare = @(
    [pscustomobject]@{ P=1; Revenue=$consP1Revenue; NI=$consP1NetIncomeEquivalent; EPS=$consP1Eps },
    [pscustomobject]@{ P=2; Revenue=$consP2Revenue; NI=$consP2NetIncomeEquivalent; EPS=$consP2Eps }
)
$gaps = @()
for ($p = 0; $p -lt 2; $p++) {
    [decimal]$gap = $consensusCompare[$p].NI - $o1Compare[$p].NI
    [decimal]$basis = 0
    [decimal]$scale = ($consensusCompare[$p].Revenue - $o1Compare[$p].Revenue) * $o1Compare[$p].Margin
    [decimal]$margin = $gap - $basis - $scale
    $gaps += [pscustomobject]@{ P=$p+1; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin }
}

function Compare-ValueAtRate($model, [decimal]$growth, [decimal]$rate) {
    $dfs = Compare-DiscountFactors $rate
    [decimal]$pvExplicit = 0
    for ($i = 0; $i -lt 10; $i++) { $pvExplicit += $model.Rows[$i].OwnerCash * $dfs[$i] }
    [decimal]$terminalValue = $model.TerminalOwnerCash / ($rate - $growth)
    [decimal]$equityValue = $pvExplicit + ($terminalValue * $dfs[9]) + [decimal]4867
    return $equityValue / $shares
}

[decimal]$correctedWeighted = 0
[decimal]$morningstarRateWeighted = 0
[decimal]$henryRateWeighted = 0
$rateBridge = @()
foreach ($a in $operatingOutcomes) {
    [decimal]$baseValue = $fullyCorrected[$a.ID].PerShare
    [decimal]$morningstarValue = Compare-ValueAtRate $fullyCorrected[$a.ID] $a.G ([decimal]0.0700)
    [decimal]$henryValue = Compare-ValueAtRate $fullyCorrected[$a.ID] $a.G ([decimal]0.0709)
    $correctedWeighted += $a.Probability * $baseValue
    $morningstarRateWeighted += $a.Probability * $morningstarValue
    $henryRateWeighted += $a.Probability * $henryValue
    $rateBridge += [pscustomobject]@{
        ID=$a.ID; Base=$baseValue; Morningstar=$morningstarValue; MorningstarEffect=$morningstarValue-$baseValue
        Henry=$henryValue; HenryEffect=$henryValue-$baseValue
    }
}
# O5 contributes zero under every tested convention.

if ((Compare-Abs ($correctedWeighted - $fullyCorrectedWeighted)) -gt [decimal]0.00000001) {
    throw 'Corrected weighted value did not reproduce.'
}

'DECIMAL TEST'
'1.50 + 2.25 = {0:N2}' -f $known
''
'CONSENSUS QUARTER DERIVATION'
'FY28 revenue quarters: {0:N6} | {1:N6} | {2:N6} | {3:N6}; sum {4:N6}' -f $fy28QuarterRevenue[0],$fy28QuarterRevenue[1],$fy28QuarterRevenue[2],$fy28QuarterRevenue[3],(($fy28QuarterRevenue | Measure-Object -Sum).Sum)
'FY28 EPS quarters: {0:N9} | {1:N9} | {2:N9} | {3:N9}; sum {4:N9}' -f $fy28QuarterEps[0],$fy28QuarterEps[1],$fy28QuarterEps[2],$fy28QuarterEps[3],(($fy28QuarterEps | Measure-Object -Sum).Sum)
'FY29 revenue quarters: {0:N6} | {1:N6} | {2:N6} | {3:N6}; sum {4:N6}' -f $fy29QuarterRevenue[0],$fy29QuarterRevenue[1],$fy29QuarterRevenue[2],$fy29QuarterRevenue[3],(($fy29QuarterRevenue | Measure-Object -Sum).Sum)
'FY29 EPS quarters: {0:N9} | {1:N9} | {2:N9} | {3:N9}; sum {4:N9}' -f $fy29QuarterEps[0],$fy29QuarterEps[1],$fy29QuarterEps[2],$fy29QuarterEps[3],(($fy29QuarterEps | Measure-Object -Sum).Sum)
''
'ROLLING CONSENSUS AND MODEL COMPARISON'
'Series | Period | revenue | net income / adjusted earnings equivalent | EPS'
foreach ($c in $consensusCompare) { 'Consensus | P{0} | {1:N6} | {2:N6} | {3:N9}' -f $c.P,$c.Revenue,$c.NI,$c.EPS }
foreach ($m in $weightedOperating) { 'Weighted operating conditional on no O5 | P{0} | {1:N6} | {2:N6} | {3:N9}' -f $m.P,$m.Revenue,$m.NI,$m.EPS }
foreach ($m in $o1Compare) { 'O1 | P{0} | {1:N6} | {2:N6} | {3:N9}' -f $m.P,$m.Revenue,$m.NI,$m.EPS }
''
'CONSENSUS MINUS O1 NET-INCOME GAP'
'Period | gap | identified basis | scale | margin residual'
foreach ($g in $gaps) { 'P{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6}' -f $g.P,$g.Gap,$g.Basis,$g.Scale,$g.Margin }
''
'RATE-ONLY OUTSIDE-METHOD DIAGNOSTIC'
'Outcome | corrected 9.29% | Morningstar 7.00% | effect | Henry Fund 7.09% | effect'
foreach ($b in $rateBridge) { '{0} | {1:N9} | {2:N9} | {3:N9} | {4:N9} | {5:N9}' -f $b.ID,$b.Base,$b.Morningstar,$b.MorningstarEffect,$b.Henry,$b.HenryEffect }
'Weighted | {0:N9} | {1:N9} | {2:N9} | {3:N9} | {4:N9}' -f $correctedWeighted,$morningstarRateWeighted,($morningstarRateWeighted-$correctedWeighted),$henryRateWeighted,($henryRateWeighted-$correctedWeighted)

