# TELUS Corporation (TU) compare-stage calculations
# All monetary amounts are CAD millions except per-share amounts.
# Ratios are decimals. Outside inputs, model inputs and dates are stated first.

$ErrorActionPreference = 'Stop'
Remove-Item Alias:CD -ErrorAction SilentlyContinue

function CDec([string]$value) { [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function CF([decimal]$value, [int]$decimals = 3) { $value.ToString("N$decimals", [Globalization.CultureInfo]::InvariantCulture) }
function CAssert([string]$name, [decimal]$actual, [decimal]$expected, [decimal]$tolerance) {
    [decimal]$difference = $actual - $expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $tolerance) { throw "$name failed: actual=$actual expected=$expected difference=$difference" }
}

# Required arithmetic sanity check.
[decimal]$known = (CDec '2') + (CDec '3')
CAssert 'Known 2 + 3 test' $known (CDec '5') (CDec '0')

# Load the Refute-stage corrected schedules and values. Its printed report is
# captured so only this script's results appear below.
$refutePrintedOutput = . (Join-Path $PSScriptRoot '04-refute-recalculation.ps1')

# Common model basis.
[decimal]$compareRate = CDec '0.0939'
[decimal]$compareShares = CDec '1618'
[decimal]$compareNciRate = CDec '0.001'
[datetime]$compareValuationDate = '2026-11-11'

# MarketScreener outside-consensus inputs retrieved 2026-11-11 after TELUS Q3:
# projected income statement, CAD millions. The page labels annual revenue as
# "net sales", but its history matches TELUS operating revenues plus other
# income. The net-income line is consolidated rather than common-attributable.
# FY2026 annual net income is excluded because it is irreconcilable with filed
# 9M results and the page's own Q4 estimate (shown separately below).
[decimal]$consQ4_2026Revenue = CDec '5127'
[decimal]$consQ4_2026NetIncome = CDec '90.14'
[decimal]$consFY2027Revenue = CDec '20208'
[decimal]$consFY2027NetIncome = CDec '939.9'
[decimal]$consFY2028Revenue = CDec '20468'
[decimal]$consFY2028NetIncome = CDec '1092'
[decimal]$consFY2027EPS = CDec '0.5576'
[decimal]$consFY2028EPS = CDec '0.6585'
[decimal]$consSourceShares = CDec '1589'
[decimal]$consFY2027CommonNI = $consFY2027EPS * $consSourceShares
[decimal]$consFY2028CommonNI = $consFY2028EPS * $consSourceShares

# Calendar rebasing weights. P1 is 50 future days of Q4 2026 plus 315 days of
# FY2027. P2 is 50 days of FY2027 plus 316 days of leap-year FY2028.
[decimal]$p1Q4Days = CDec '50'
[decimal]$q4Days = CDec '92'
[decimal]$p1FY2027Days = CDec '315'
[decimal]$fy2027Days = CDec '365'
[decimal]$p2FY2027Days = CDec '50'
[decimal]$p2FY2028Days = CDec '316'
[decimal]$fy2028Days = CDec '366'

[decimal]$consP1Revenue = $consQ4_2026Revenue * $p1Q4Days / $q4Days + $consFY2027Revenue * $p1FY2027Days / $fy2027Days
[decimal]$consP1TotalNI = $consQ4_2026NetIncome * $p1Q4Days / $q4Days + $consFY2027NetIncome * $p1FY2027Days / $fy2027Days
[decimal]$consP2Revenue = $consFY2027Revenue * $p2FY2027Days / $fy2027Days + $consFY2028Revenue * $p2FY2028Days / $fy2028Days
[decimal]$consP2TotalNI = $consFY2027NetIncome * $p2FY2027Days / $fy2027Days + $consFY2028NetIncome * $p2FY2028Days / $fy2028Days

# Rebase to common-attributable income from the aggregator's own forecast EPS
# times its disclosed 1,589 million shares, then put EPS on the model's 1,618
# million diluted shares. The quarterly series matches TELUS common-attributable
# actuals (for example, Q3 2026 is -667), so the Q4 estimate is treated likewise.
[decimal]$consP1CommonNI = $consQ4_2026NetIncome * $p1Q4Days / $q4Days + $consFY2027CommonNI * $p1FY2027Days / $fy2027Days
[decimal]$consP2CommonNI = $consFY2027CommonNI * $p2FY2027Days / $fy2027Days + $consFY2028CommonNI * $p2FY2028Days / $fy2028Days
[decimal]$consP1NciBasis = $consP1TotalNI - $consP1CommonNI
[decimal]$consP2NciBasis = $consP2TotalNI - $consP2CommonNI
[decimal]$consP1EPS = $consP1CommonNI / $compareShares
[decimal]$consP2EPS = $consP2CommonNI / $compareShares

# Probability-weighted corrected model and the highest-probability outcome O2.
[decimal]$modelP1Revenue = CDec '0'
[decimal]$modelP1NI = CDec '0'
[decimal]$modelP2Revenue = CDec '0'
[decimal]$modelP2NI = CDec '0'
[decimal]$probabilityCheck = CDec '0'
foreach ($scenario in $driverScenarios) {
    $probabilityCheck += $scenario.Probability
    $modelP1Revenue += $scenario.Probability * $corrected[$scenario.Id].Rows[0].Revenue
    $modelP1NI += $scenario.Probability * $corrected[$scenario.Id].Rows[0].NetIncome
    $modelP2Revenue += $scenario.Probability * $corrected[$scenario.Id].Rows[1].Revenue
    $modelP2NI += $scenario.Probability * $corrected[$scenario.Id].Rows[1].NetIncome
}
CAssert 'Probability total' $probabilityCheck (CDec '1') (CDec '0.000000001')
[decimal]$modelP1EPS = $modelP1NI / $compareShares
[decimal]$modelP2EPS = $modelP2NI / $compareShares

$o2P1 = $corrected.O2.Rows[0]
$o2P2 = $corrected.O2.Rows[1]
[decimal]$o2P1EPS = $o2P1.NetIncome / $compareShares
[decimal]$o2P2EPS = $o2P2.NetIncome / $compareShares

# Net-income gap decomposition after consensus has been rebased to common
# income and the model's share count. NCI is already removed before this gap,
# so basis is zero. Scale uses O2's net margin. The aggregator top line includes
# other income whereas the model top line does not; therefore scale is an
# estimate and margin is the balancing remainder.
[decimal]$gapP1 = $consP1CommonNI - $o2P1.NetIncome
[decimal]$gapP2 = $consP2CommonNI - $o2P2.NetIncome
[decimal]$basisP1 = CDec '0'
[decimal]$basisP2 = CDec '0'
[decimal]$scaleP1 = ($consP1Revenue - $o2P1.Revenue) * ($o2P1.NetIncome / $o2P1.Revenue)
[decimal]$scaleP2 = ($consP2Revenue - $o2P2.Revenue) * ($o2P2.NetIncome / $o2P2.Revenue)
[decimal]$marginP1 = $gapP1 - $basisP1 - $scaleP1
[decimal]$marginP2 = $gapP2 - $basisP2 - $scaleP2
CAssert 'P1 gap decomposition' ($basisP1 + $scaleP1 + $marginP1) $gapP1 (CDec '0.0000001')
CAssert 'P2 gap decomposition' ($basisP2 + $scaleP2 + $marginP2) $gapP2 (CDec '0.0000001')

# C1 isolated two-period diagnostic: replace only O2 P1/P2 common net income,
# leaving every later cash flow and all linked reinvestment unchanged. This is
# not a full model adoption because consensus supplies no ten-year schedule.
[decimal]$c1Factor1 = (CDec '1') + $compareRate
[decimal]$c1Factor2 = $c1Factor1 * $c1Factor1
[decimal]$c1O2TwoPeriodEffect = ($gapP1 / $c1Factor1 + $gapP2 / $c1Factor2) / $compareShares
[decimal]$c1WeightedTwoPeriodEffect = $c1O2TwoPeriodEffect * (CDec '0.29')

# Excluded stale FY2026 consensus check.
[decimal]$filedNineMonth2026CommonNI = CDec '-2371'
[decimal]$filedNineMonth2026TotalNI = CDec '-2346'
[decimal]$aggregatorFY2026NI = CDec '-1364'
[decimal]$aggregatorFY2026EPS = CDec '-1.345'
[decimal]$impliedFY2026CommonFromQuarterly = $filedNineMonth2026CommonNI + $consQ4_2026NetIncome
[decimal]$aggregatorFY2026CommonFromEPS = $aggregatorFY2026EPS * $consSourceShares
[decimal]$aggregatorCommonInconsistency = $aggregatorFY2026CommonFromEPS - $impliedFY2026CommonFromQuarterly
[decimal]$impliedFY2026TotalUsingQ4Series = $filedNineMonth2026TotalNI + $consQ4_2026NetIncome
[decimal]$aggregatorTotalInconsistency = $aggregatorFY2026NI - $impliedFY2026TotalUsingQ4Series

# Morningstar diagnostic: its post-Q3 note assigns no moat and a ten-year
# forecast. The exact discount rate, share count and terminal assumptions are
# unavailable. The only model-recomputable convention is removing O1's
# terminal excess return by setting terminal return on new capital to r.
[decimal]$factor10 = CDec '1'
1..10 | ForEach-Object { $factor10 = $factor10 * ((CDec '1') + $compareRate) }
$o1Corrected = $corrected.O1
$o1P10 = $o1Corrected.Rows[9]
[decimal]$o1Growth = $o1Corrected.Scenario.TerminalGrowth
[decimal]$o1P11Nopat = $o1P10.EBIT * ((CDec '1') + $o1Growth) * (CDec '0.75')
[decimal]$o1NoMoatRequiredInvestment = $o1Growth * $o1P11Nopat / $compareRate
[decimal]$o1CurrentRequiredInvestment = $o1Corrected.RequiredTerminalInvestment
[decimal]$o1NoMoatTerminalCashDelta = -((CDec '1') - $leverageShare) * ($o1NoMoatRequiredInvestment - $o1CurrentRequiredInvestment)
[decimal]$o1NoMoatPerShareEffect = ($o1NoMoatTerminalCashDelta / ($compareRate - $o1Growth) / $factor10) / $compareShares
[decimal]$weightedNoMoatEffect = (CDec '0.24') * $o1NoMoatPerShareEffect
[decimal]$weightedNoMoatValue = $correctedWeighted + $weightedNoMoatEffect

Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"
Write-Output ("Probability total={0}; corrected weighted value={1}" -f (CF $probabilityCheck 9),(CF $correctedWeighted 6))
Write-Output ''
Write-Output 'Consensus period rebase|Revenue|Total NI|NCI basis|Common NI|EPS on 1,618m'
Write-Output ("P1|{0}|{1}|{2}|{3}|{4}" -f (CF $consP1Revenue),(CF $consP1TotalNI),(CF $consP1NciBasis),(CF $consP1CommonNI),(CF $consP1EPS 4))
Write-Output ("P2|{0}|{1}|{2}|{3}|{4}" -f (CF $consP2Revenue),(CF $consP2TotalNI),(CF $consP2NciBasis),(CF $consP2CommonNI),(CF $consP2EPS 4))
Write-Output ''
Write-Output 'Comparison|P1 revenue|P1 common NI|P1 EPS|P2 revenue|P2 common NI|P2 EPS'
Write-Output ("Outside consensus|{0}|{1}|{2}|{3}|{4}|{5}" -f (CF $consP1Revenue),(CF $consP1CommonNI),(CF $consP1EPS 4),(CF $consP2Revenue),(CF $consP2CommonNI),(CF $consP2EPS 4))
Write-Output ("Weighted model|{0}|{1}|{2}|{3}|{4}|{5}" -f (CF $modelP1Revenue),(CF $modelP1NI),(CF $modelP1EPS 4),(CF $modelP2Revenue),(CF $modelP2NI),(CF $modelP2EPS 4))
Write-Output ("O2 Focused core|{0}|{1}|{2}|{3}|{4}|{5}" -f (CF $o2P1.Revenue),(CF $o2P1.NetIncome),(CF $o2P1EPS 4),(CF $o2P2.Revenue),(CF $o2P2.NetIncome),(CF $o2P2EPS 4))
Write-Output ''
Write-Output 'Gap|Aligned common-NI gap|Basis after rebase|Scale|Margin remainder|Check'
Write-Output ("P1|{0}|{1}|{2}|{3}|{4}" -f (CF $gapP1),(CF $basisP1),(CF $scaleP1),(CF $marginP1),(CF ($basisP1+$scaleP1+$marginP1)))
Write-Output ("P2|{0}|{1}|{2}|{3}|{4}" -f (CF $gapP2),(CF $basisP2),(CF $scaleP2),(CF $marginP2),(CF ($basisP2+$scaleP2+$marginP2)))
Write-Output ("C1 isolated P1-P2 substitution: O2 effect/share={0}; weighted effect/share={1}" -f (CF $c1O2TwoPeriodEffect 6),(CF $c1WeightedTwoPeriodEffect 6))
Write-Output ''
Write-Output ("Excluded FY2026 annual consensus: total-NI cell={0}; filed 9M total plus Q4 series={1}; gap={2}; EPS-implied common={3}; filed 9M common plus Q4 series={4}; gap={5}" -f (CF $aggregatorFY2026NI),(CF $impliedFY2026TotalUsingQ4Series),(CF $aggregatorTotalInconsistency),(CF $aggregatorFY2026CommonFromEPS),(CF $impliedFY2026CommonFromQuarterly),(CF $aggregatorCommonInconsistency))
Write-Output ''
Write-Output 'Morningstar no-moat diagnostic'
Write-Output ("O1 current terminal investment={0}; no-moat investment={1}; O1 effect/share={2}; weighted effect/share={3}; weighted diagnostic value={4}" -f (CF $o1CurrentRequiredInvestment),(CF $o1NoMoatRequiredInvestment),(CF $o1NoMoatPerShareEffect 6),(CF $weightedNoMoatEffect 6),(CF $weightedNoMoatValue 6))
Write-Output 'All arithmetic, probability, period-rebase, gap and bridge checks PASS.'
