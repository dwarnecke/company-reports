# Adobe Inc. (ADBE) compare-stage consensus rebasing and valuation diagnostics
# Units: USD millions except per-share values, shares (millions), and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function Eq([string]$label,[decimal]$actual,[decimal]$expected) {
    if ($actual -ne $expected) { throw "$label actual=$actual expected=$expected" }
}

# Required known arithmetic check.
Eq 'known arithmetic' ((D '100') + (D '25') - (D '10')) (D '115')
Write-Output 'Known arithmetic: 100 + 25 - 10 = 115 (PASS)'

# Load the independently corrected Refute-stage model without emitting its report.
$null = . .\04-refute-recompute.ps1

# MarketScreener consensus, retrieved 2026-11-09. Fiscal years end in November.
# Quarterly estimates permit day-weighted rebasing from Adobe fiscal years onto
# the run's periods ending 2027-11-09 and 2028-11-09. Adobe's FY2027 is a
# 53-week year, so its Q4 is treated as 98 days; FY2026 and FY2028 Q4 are 91.
[decimal]$fy26Revenue = D '26607'
[decimal]$fy27Revenue = D '29034'
[decimal]$fy28Revenue = D '31288'
[decimal]$fy26NetIncome = D '7310'
[decimal]$fy27NetIncome = D '8230'
[decimal]$fy28NetIncome = D '9186'
[decimal]$fy26Q4Revenue = D '6831'
[decimal]$fy27Q4Revenue = D '7426'
[decimal]$fy26Q4NetIncome = D '1851'
[decimal]$fy27Q4NetIncome = D '2105'
[decimal]$fy28Q1Revenue = D '7571'
[decimal]$fy28Q2Revenue = D '7764'
[decimal]$fy28Q3Revenue = D '7908'
[decimal]$fy28Q1NetIncome = D '2188'
[decimal]$fy28Q2NetIncome = D '2222'
[decimal]$fy28Q3NetIncome = D '2295'
[decimal]$fy28Q4Revenue = $fy28Revenue - $fy28Q1Revenue - $fy28Q2Revenue - $fy28Q3Revenue
[decimal]$fy28Q4NetIncome = $fy28NetIncome - $fy28Q1NetIncome - $fy28Q2NetIncome - $fy28Q3NetIncome
Eq 'FY28 Q4 revenue derived' $fy28Q4Revenue (D '8045')
Eq 'FY28 Q4 net income derived' $fy28Q4NetIncome (D '2481')

# Period 1 = FY27 + 18/91 of FY26 Q4 - 24/98 of FY27 Q4.
# Period 2 = FY28 + 24/98 of FY27 Q4 - 22/91 of FY28 Q4.
[decimal]$p1ConsensusRevenue = $fy27Revenue + $fy26Q4Revenue * (D '18') / (D '91') - $fy27Q4Revenue * (D '24') / (D '98')
[decimal]$p1ConsensusNI = $fy27NetIncome + $fy26Q4NetIncome * (D '18') / (D '91') - $fy27Q4NetIncome * (D '24') / (D '98')
[decimal]$p2ConsensusRevenue = $fy28Revenue + $fy27Q4Revenue * (D '24') / (D '98') - $fy28Q4Revenue * (D '22') / (D '91')
[decimal]$p2ConsensusNI = $fy28NetIncome + $fy27Q4NetIncome * (D '24') / (D '98') - $fy28Q4NetIncome * (D '22') / (D '91')
[decimal]$p1ConsensusEPS = $p1ConsensusNI / $shares
[decimal]$p2ConsensusEPS = $p2ConsensusNI / $shares

# Corrected model: unconditional probability weights. Failure-path revenue is the
# modeled operating indicator; its net income is undefined, so A-E produce an
# upper bound on total net income because F incurs losses before default.
[decimal]$fProbability = D '0.005'
[decimal]$p1WeightedRevenue = $fProbability * (D '18000')
[decimal]$p2WeightedRevenue = $fProbability * (D '9000')
[decimal]$p1WeightedNIUpper = D '0'
[decimal]$p2WeightedNIUpper = D '0'
foreach ($id in $paths.Keys) {
    [decimal]$p = $paths[$id].P
    $p1WeightedRevenue += $p * $s4.Outcomes[$id].Rows[0].Revenue
    $p2WeightedRevenue += $p * $s4.Outcomes[$id].Rows[1].Revenue
    $p1WeightedNIUpper += $p * $s4.Outcomes[$id].Rows[0].NI
    $p2WeightedNIUpper += $p * $s4.Outcomes[$id].Rows[1].NI
}
[decimal]$p1WeightedEPSUpper = $p1WeightedNIUpper / $shares
[decimal]$p2WeightedEPSUpper = $p2WeightedNIUpper / $shares

$b1 = $s4.Outcomes['B'].Rows[0]
$b2 = $s4.Outcomes['B'].Rows[1]
[decimal]$b1EPS = $b1.NI / $shares
[decimal]$b2EPS = $b2.NI / $shares

# Net-income gap decomposition, consensus minus highest-probability outcome B.
# Basis is an estimate of after-tax investment gains plus other income excluded
# by the model because excess assets are separately valued. TTM pretax amount:
# investment gains = 43 + 44 - 31 = 56; other income = 248 + 157 - 191 = 214.
[decimal]$ttmExcludedPretax = (D '43') + (D '44') - (D '31') + (D '248') + (D '157') - (D '191')
Eq 'TTM excluded pretax income' $ttmExcludedPretax (D '270')
[decimal]$p1Basis = $ttmExcludedPretax * (1 - (D '0.225'))
[decimal]$p2Basis = $ttmExcludedPretax * (1 - (D '0.226'))
[decimal]$p1Gap = $p1ConsensusNI - $b1.NI
[decimal]$p2Gap = $p2ConsensusNI - $b2.NI
[decimal]$p1Scale = ($p1ConsensusRevenue - $b1.Revenue) * ($b1.NI / $b1.Revenue)
[decimal]$p2Scale = ($p2ConsensusRevenue - $b2.Revenue) * ($b2.NI / $b2.Revenue)
[decimal]$p1Margin = $p1Gap - $p1Basis - $p1Scale
[decimal]$p2Margin = $p2Gap - $p2Basis - $p2Scale
Eq 'P1 gap adds' ($p1Basis + $p1Scale + $p1Margin) $p1Gap
Eq 'P2 gap adds' ($p2Basis + $p2Scale + $p2Margin) $p2Gap

# Outside-method diagnostic: a public practitioner DCF states 9% discount rate,
# 3% terminal growth and a ten-year explicit horizon. Change one convention at a
# time while preserving the corrected model's operating paths and scenario weights.
[decimal]$correctedWeighted = $s4.Weighted
[decimal]$discountOnlyWeighted = D '0'
$discountOnly = [ordered]@{}
$oldRonic = @{}
foreach ($id in @('A','B','C','D')) {
    $oldRonic[$id] = $paths[$id].ronic
    $paths[$id].ronic = '0.0929'
}
foreach ($id in $paths.Keys) {
    $discountOnly[$id] = (Run $id (D '0.09') $correctIC $correctL $true $true).Per
    $discountOnlyWeighted += $paths[$id].P * $discountOnly[$id]
}
foreach ($id in @('A','B','C','D')) { $paths[$id].ronic = $oldRonic[$id] }

[decimal]$terminalGrowthOnlyWeighted = D '0'
$terminalGrowthOnly = [ordered]@{}
$oldGrowth = @{}
foreach ($id in $paths.Keys) {
    $oldGrowth[$id] = $paths[$id].g
    $paths[$id].g = D '0.03'
}
foreach ($id in $paths.Keys) {
    $terminalGrowthOnly[$id] = (Run $id $correctR $correctIC $correctL $true $true).Per
    $terminalGrowthOnlyWeighted += $paths[$id].P * $terminalGrowthOnly[$id]
}
foreach ($id in $paths.Keys) { $paths[$id].g = $oldGrowth[$id] }

# Outside aggregators state 389.2 million shares, which is cover-page shares
# outstanding rather than the model's diluted 389.7 million. Diagnose but do not
# adopt the lower count; F remains floored at zero.
[decimal]$outsideShares = D '389.2'
[decimal]$outsideShareWeighted = D '0'
$outsideShareValue = [ordered]@{}
foreach ($id in $paths.Keys) {
    $outsideShareValue[$id] = $s4.Outcomes[$id].Equity / $outsideShares
    $outsideShareWeighted += $paths[$id].P * $outsideShareValue[$id]
}

Write-Output ("Consensus rebase: P1 revenue={0:N6}; NI={1:N6}; EPS={2:N6}; P2 revenue={3:N6}; NI={4:N6}; EPS={5:N6}" -f $p1ConsensusRevenue,$p1ConsensusNI,$p1ConsensusEPS,$p2ConsensusRevenue,$p2ConsensusNI,$p2ConsensusEPS)
Write-Output ("Weighted model: P1 revenue={0:N6}; NI upper bound={1:N6}; EPS upper bound={2:N6}; P2 revenue={3:N6}; NI upper bound={4:N6}; EPS upper bound={5:N6}" -f $p1WeightedRevenue,$p1WeightedNIUpper,$p1WeightedEPSUpper,$p2WeightedRevenue,$p2WeightedNIUpper,$p2WeightedEPSUpper)
Write-Output ("Outcome B: P1 revenue={0:N6}; NI={1:N6}; EPS={2:N6}; P2 revenue={3:N6}; NI={4:N6}; EPS={5:N6}" -f $b1.Revenue,$b1.NI,$b1EPS,$b2.Revenue,$b2.NI,$b2EPS)
Write-Output ("Gaps: P1 total={0:N6}; basis={1:N6}; scale={2:N6}; margin={3:N6}; P2 total={4:N6}; basis={5:N6}; scale={6:N6}; margin={7:N6}" -f $p1Gap,$p1Basis,$p1Scale,$p1Margin,$p2Gap,$p2Basis,$p2Scale,$p2Margin)
Write-Output ("Bridge: corrected={0:N6}; discount 9.00% only={1:N6} effect={2:+0.000000;-0.000000;0.000000}; terminal g 3.00% only={3:N6} effect={4:+0.000000;-0.000000;0.000000}; horizon 10 years effect=0.000000" -f $correctedWeighted,$discountOnlyWeighted,($discountOnlyWeighted-$correctedWeighted),$terminalGrowthOnlyWeighted,($terminalGrowthOnlyWeighted-$correctedWeighted))
foreach ($id in $paths.Keys) {
    Write-Output ("Bridge {0}: discount effect={1:+0.000000;-0.000000;0.000000}; terminal-growth effect={2:+0.000000;-0.000000;0.000000}; 389.2m-share effect={3:+0.000000;-0.000000;0.000000}" -f $id,($discountOnly[$id]-$s4.Outcomes[$id].Per),($terminalGrowthOnly[$id]-$s4.Outcomes[$id].Per),($outsideShareValue[$id]-$s4.Outcomes[$id].Per))
}
Write-Output ("Share-count diagnostic: 389.2m weighted={0:N6}; effect={1:+0.000000;-0.000000;0.000000}" -f $outsideShareWeighted,($outsideShareWeighted-$correctedWeighted))

# Raw outside fair-value level differences are diagnostics, not assumption effects.
$outsideFairValues = [ordered]@{
    'Morningstar analyst (2026-03-20)' = D '380.00'
    'GLS DCF (2026-11-02)' = D '346.12'
    'GLS eight-model blend (2026-11-02)' = D '360.41'
    'Fair Price Index blend (retrieved snapshot)' = D '318.25'
    'Reddit practitioner DCF (2026-10-28)' = D '626.00'
}
foreach ($label in $outsideFairValues.Keys) {
    Write-Output ("Outside level {0}: fair value={1:N6}; raw difference from corrected weighted={2:+0.000000;-0.000000;0.000000}" -f $label,$outsideFairValues[$label],($outsideFairValues[$label]-$correctedWeighted))
}
