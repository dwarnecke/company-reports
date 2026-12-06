# BBWI compare-stage outside-research diagnostics.
# Monetary amounts are USD millions except EPS and per-share values. Rates are decimals.
# The refute-stage operating paths are loaded, then outside consensus is rebased to
# the valuation-date periods and valuation conventions are changed one at a time.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function F([decimal]$x, [int]$n = 3) { $x.ToString("N$n") }

# Required known-value decimal test.
$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

# Load the independently recomputed refute-stage schedules and corrections.
$null = . "$PSScriptRoot\04-refute-bbwi-audit.ps1"

# Add the refute-stage operating-cash-income correction to reported net income.
function NetIncome-WithCashIncome($row) {
    $oldTax = if ($row.Pretax -gt 0) { $row.Pretax * $audTax } else { D '0' }
    $newPretax = $row.Pretax + $operatingCashIncome
    $newTax = if ($newPretax -gt 0) { $newPretax * $audTax } else { D '0' }
    return $row.NI + $operatingCashIncome - ($newTax - $oldTax)
}

# Refute-stage model series for periods 1 and 2. O5 is a restructuring path:
# it has the stated first-period operating result and no continuing operation in P2.
$modelSeries = @()
foreach ($period in 1..2) {
    $weightedRevenue = D '0'; $weightedNi = D '0'
    foreach ($m in $corrected) {
        $row = $m.Rows[$period - 1]
        $ni = NetIncome-WithCashIncome $row
        $weightedRevenue += $m.Probability * $row.Revenue
        $weightedNi += $m.Probability * $ni
        if ($m.ID -eq 'O3') {
            $modelSeries += [pscustomobject]@{Period=$period; Series='O3 Managed Plateau'; Revenue=$row.Revenue; NI=$ni; EPS=$ni/$audShares}
        }
    }
    if ($period -eq 1) {
        $o5NiWithCash = $o5Ni + $operatingCashIncome # no tax while pretax is negative
        $weightedRevenue += (D '0.03') * $o5Revenue
        $weightedNi += (D '0.03') * $o5NiWithCash
    }
    # O5 has no continuing revenue or earnings after the restructuring event in P2.
    $modelSeries += [pscustomobject]@{Period=$period; Series='Probability-weighted model'; Revenue=$weightedRevenue; NI=$weightedNi; EPS=$weightedNi/$audShares}
}

# Outside consensus inputs available on 2026-11-10.
# QDD Research (2026-11-05): FY ending Jan. 2027/2028/2029 revenue and normalized EPS.
# Quotelinks/EODHD: current-quarter consensus revenue and adjusted EPS.
$consRevenueFy27 = D '7101'; $consEpsFy27 = D '2.74'
$consRevenueFy28 = D '7227'; $consEpsFy28 = D '2.79'
$consRevenueFy29 = D '7411'; $consEpsFy29 = D '3.05'
$consQ3RevenueFy27 = D '1550'; $consQ3EpsFy27 = D '0.11'
$actualQ1RevenueFy27 = D '1378'; $actualQ2RevenueFy27 = D '1514'
$actualQ1AdjustedEpsFy27 = D '0.32'; $actualQ2AdjustedEpsFy27 = D '0.62'
$impliedQ4RevenueFy27 = $consRevenueFy27 - $actualQ1RevenueFy27 - $actualQ2RevenueFy27 - $consQ3RevenueFy27
$impliedQ4EpsFy27 = $consEpsFy27 - $actualQ1AdjustedEpsFy27 - $actualQ2AdjustedEpsFy27 - $consQ3EpsFy27

# Seasonal allocation for fiscal years without public quarterly consensus.
# Revenue uses company FY2025 quarterly revenue; earnings uses the four quarterly
# adjusted EPS figures displayed by QDD. Quarter shares are normalized to one.
$revQuarter = @((D '1424'); (D '1549'); (D '1594'); (D '2724'))
$epsQuarter = @((D '0.49'); (D '0.37'); (D '0.35'); (D '2.05'))
$revYear = ($revQuarter | Measure-Object -Sum).Sum
$epsYear = ($epsQuarter | Measure-Object -Sum).Sum
$revShare = @($revQuarter | ForEach-Object { $_ / $revYear })
$epsShare = @($epsQuarter | ForEach-Object { $_ / $epsYear })
$revFirstThree = $revShare[0] + $revShare[1] + $revShare[2]
$epsFirstThree = $epsShare[0] + $epsShare[1] + $epsShare[2]

# P1: 81/91 of current Q4 + FY2028 Q1-Q3 + 11/91 of FY2028 Q4.
# P2 spans a leap day: 80/91 of FY2028 Q4 + FY2029 Q1-Q3 + 13/91 of FY2029 Q4.
$p1ConsensusRevenue = $impliedQ4RevenueFy27 * (D '81')/(D '91') +
    $consRevenueFy28 * ($revFirstThree + $revShare[3]*(D '11')/(D '91'))
$p1ConsensusEps = $impliedQ4EpsFy27 * (D '81')/(D '91') +
    $consEpsFy28 * ($epsFirstThree + $epsShare[3]*(D '11')/(D '91'))
$p2ConsensusRevenue = $consRevenueFy28 * $revShare[3]*(D '80')/(D '91') +
    $consRevenueFy29 * ($revFirstThree + $revShare[3]*(D '13')/(D '91'))
$p2ConsensusEps = $consEpsFy28 * $epsShare[3]*(D '80')/(D '91') +
    $consEpsFy29 * ($epsFirstThree + $epsShare[3]*(D '13')/(D '91'))

# Public S&P Global cross-check (StockAnalysis, updated 2026-11-03) exposes only
# FY2027 and FY2028, so it can cross-check P1 but cannot independently form P2.
$spFy27Revenue=D '7100'; $spFy28Revenue=D '7220'; $spFy27Eps=D '2.70'; $spFy28Eps=D '2.78'
$spQ4Revenue= $spFy27Revenue-$actualQ1RevenueFy27-$actualQ2RevenueFy27-$consQ3RevenueFy27
$spQ4Eps=$spFy27Eps-$actualQ1AdjustedEpsFy27-$actualQ2AdjustedEpsFy27-$consQ3EpsFy27
$spP1Revenue=$spQ4Revenue*(D '81')/(D '91')+$spFy28Revenue*($revFirstThree+$revShare[3]*(D '11')/(D '91'))
$spP1Eps=$spQ4Eps*(D '81')/(D '91')+$spFy28Eps*($epsFirstThree+$epsShare[3]*(D '11')/(D '91'))

# Rebase EPS onto the run's fixed diluted share count; this defines comparable NI.
$consensusSeries = @(
    [pscustomobject]@{Period=1;Series='Outside consensus (rebased)';Revenue=$p1ConsensusRevenue;NI=$p1ConsensusEps*$audShares;EPS=$p1ConsensusEps},
    [pscustomobject]@{Period=2;Series='Outside consensus (rebased)';Revenue=$p2ConsensusRevenue;NI=$p2ConsensusEps*$audShares;EPS=$p2ConsensusEps}
)

# Gap decomposition versus the highest-probability outcome. Scale is computable;
# the outside provider does not disclose enough adjustment detail to split the
# remaining basis-plus-margin residual.
$gaps = @()
foreach ($period in 1..2) {
    $cons = $consensusSeries | Where-Object Period -eq $period
    $o3 = $modelSeries | Where-Object { $_.Period -eq $period -and $_.Series -eq 'O3 Managed Plateau' }
    $gap = $cons.NI - $o3.NI
    $o3NetMargin = $o3.NI / $o3.Revenue
    $scale = ($cons.Revenue - $o3.Revenue) * $o3NetMargin
    $basisPlusMargin = $gap - $scale
    $gaps += [pscustomobject]@{Period=$period;Gap=$gap;Scale=$scale;BasisPlusMargin=$basisPlusMargin;O3NetMargin=$o3NetMargin}
}

# Revalue the refute-stage cash flows at one alternative rate. This is a mechanical
# diagnostic only: Morningstar discounts FCFF at WACC, while this run discounts the
# policy owner-cash flow after interest at an equity hurdle.
function Value-AtRate($m, $o, [decimal]$rate) {
    $dfs = DiscountFactors $rate 10
    $pv = D '0'
    for ($i=0; $i -lt 10; $i++) {
        $row = $m.Rows[$i]
        $oldTax = if ($row.Pretax -gt 0) { $row.Pretax*$audTax } else { D '0' }
        $newPretax = $row.Pretax + $operatingCashIncome
        $newTax = if ($newPretax -gt 0) { $newPretax*$audTax } else { D '0' }
        $cashNiDelta = $operatingCashIncome - ($newTax-$oldTax)
        $pv += ($row.OwnerCash + $cashNiDelta) * $dfs[$i]
    }
    $oldTermTax = if ($m.TermPretax -gt 0) { $m.TermPretax*$audTax } else { D '0' }
    $newTermPretax = $m.TermPretax + $operatingCashIncome
    $newTermTax = if ($newTermPretax -gt 0) { $newTermPretax*$audTax } else { D '0' }
    $termCashDelta = $operatingCashIncome - ($newTermTax-$oldTermTax)
    # The operating-cash-income correction is level, not growing: capitalize it
    # separately at the discount rate, consistent with the refute-stage correction.
    $pvTerminal = (($m.TermOwnerCash/($rate-$o.TerminalGrowth)) + ($termCashDelta/$rate))*$dfs[9]
    $equity = $pv + $pvTerminal + $audExcessAssets
    if ($equity -le 0) { return D '0' }
    return $equity/$audShares
}

$currentRateWeighted = D '0'; $morningstarRateWeighted = D '0'
$rateBridge = @()
foreach ($o in $outcomes) {
    $m = $corrected | Where-Object ID -eq $o.ID
    $atCurrent = Value-AtRate $m $o $audR
    $atEight = Value-AtRate $m $o (D '0.08')
    $currentRateWeighted += $o.Probability*$atCurrent
    $morningstarRateWeighted += $o.Probability*$atEight
    $rateBridge += [pscustomobject]@{ID=$o.ID;Current=$atCurrent;Eight=$atEight;Effect=$atEight-$atCurrent}
}
# O5 remains zero at either rate.

# Conditional dilution bounds for the CEO's September 2026 performance award.
$targetPsu = D '0.591366'; $maximumPsu = $targetPsu*(D '2')
$finalValues = @{
    O1=D '44.867786'; O2=D '30.941613'; O3=D '22.295312'; O4=D '3.310262'; O5=D '0'
}
$targetWeighted = D '0'; $maximumWeighted = D '0'; $currentWeighted = D '0'
$psuEffects = @()
foreach ($o in $outcomes) {
    $v = $finalValues[$o.ID]
    $targetValue = $v*$audShares/($audShares+$targetPsu)
    $maximumValue = $v*$audShares/($audShares+$maximumPsu)
    $currentWeighted += $o.Probability*$v
    $targetWeighted += $o.Probability*$targetValue
    $maximumWeighted += $o.Probability*$maximumValue
    $psuEffects += [pscustomobject]@{ID=$o.ID;Target=$targetValue-$v;Maximum=$maximumValue-$v}
}
# Add O5 (zero) probability explicitly to document that total probabilities equal one.
$currentWeighted += (D '0.03')*$finalValues.O5
$targetWeighted += (D '0.03')*$finalValues.O5
$maximumWeighted += (D '0.03')*$finalValues.O5

Write-Output ("Known decimal check: {0}" -f $known)
Write-Output ("Consensus implied FY2027 Q4 revenue {0}; EPS {1}" -f (F $impliedQ4RevenueFy27),(F $impliedQ4EpsFy27))
Write-Output ("Revenue seasonal shares: {0}; {1}; {2}; {3}; sum {4}" -f (F $revShare[0] 9),(F $revShare[1] 9),(F $revShare[2] 9),(F $revShare[3] 9),(F (($revShare|Measure-Object -Sum).Sum) 9))
Write-Output ("EPS seasonal shares: {0}; {1}; {2}; {3}; sum {4}" -f (F $epsShare[0] 9),(F $epsShare[1] 9),(F $epsShare[2] 9),(F $epsShare[3] 9),(F (($epsShare|Measure-Object -Sum).Sum) 9))
Write-Output ("S&P public P1 cross-check: revenue {0}; EPS {1}; differences from selected consensus {2} and {3}" -f (F $spP1Revenue),(F $spP1Eps 4),(F ($spP1Revenue-$p1ConsensusRevenue)),(F ($spP1Eps-$p1ConsensusEps) 4))
Write-Output 'Consensus/model comparison: Period|Series|Revenue|Net income|EPS'
foreach ($period in 1..2) {
    foreach ($x in @($consensusSeries + $modelSeries) | Where-Object Period -eq $period | Sort-Object Series) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $x.Period,$x.Series,(F $x.Revenue),(F $x.NI),(F $x.EPS 4))
    }
}
Write-Output 'Gaps versus O3: Period|NI gap|Scale|Basis plus margin residual|O3 net margin'
foreach ($x in $gaps) { Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $x.Period,(F $x.Gap),(F $x.Scale),(F $x.BasisPlusMargin),(F $x.O3NetMargin 6)) }
Write-Output 'Rate bridge: ID|9.29% value|8.00% mechanical value|effect'
foreach ($x in $rateBridge) { Write-Output ("{0}|{1}|{2}|{3}" -f $x.ID,(F $x.Current 6),(F $x.Eight 6),(F $x.Effect 6)) }
Write-Output ("Weighted rate bridge: {0} to {1}; effect {2}" -f (F $currentRateWeighted 6),(F $morningstarRateWeighted 6),(F ($morningstarRateWeighted-$currentRateWeighted) 6))
Write-Output ("PSU dilution: current {0}; target-share bound {1}, effect {2}; maximum-share bound {3}, effect {4}" -f (F $currentWeighted 6),(F $targetWeighted 6),(F ($targetWeighted-$currentWeighted) 6),(F $maximumWeighted 6),(F ($maximumWeighted-$currentWeighted) 6))
Write-Output 'PSU dilution effects: ID|target effect|maximum effect'
foreach($x in $psuEffects){Write-Output ("{0}|{1}|{2}" -f $x.ID,(F $x.Target 6),(F $x.Maximum 6))}
Write-Output ("Probability total: {0}" -f (F ((($outcomes.Probability|Measure-Object -Sum).Sum)+(D '0.03')) 9))
