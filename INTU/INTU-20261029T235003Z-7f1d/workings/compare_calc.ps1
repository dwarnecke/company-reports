$ErrorActionPreference = 'Stop'

[decimal]$known = [decimal]1
1..2 | ForEach-Object { $known = $known * ([decimal]1 + [decimal]0.10) }
if ($known -ne [decimal]1.21) { throw 'Known-value decimal test failed.' }

# Import the independently rebuilt schedules and the corrected refute-stage function.
$auditNoise = . .\refute_calc.ps1

[decimal]$correctRate = [decimal]0.0912
[decimal]$fundamentalyticsRate = [decimal]0.085
[decimal]$stocksXrayRate = [decimal]0.0499 + [decimal]0.0430
[decimal]$correctExcess = [decimal]3798.21432
[decimal]$modelShares = [decimal]268.236
[decimal]$outsideShares = [decimal]271
$ids = @('PF','CC','CO','CE','FD')

[decimal]$weightedBase = 0
[decimal]$weightedLowRate = 0
[decimal]$weightedXrayRate = 0
[decimal]$weightedG25 = 0
[decimal]$weightedOutsideShares = 0
[decimal]$weightedNoTerminalExcess = 0
[decimal]$weightedNi1 = 0
[decimal]$weightedNi2 = 0

foreach ($id in $ids) {
    $probability = [decimal]$scenarios[$id].Probability
    $base = Invoke-IndependentScenario $id $correctRate $correctExcess $true
    $lowRate = Invoke-IndependentScenario $id $fundamentalyticsRate $correctExcess $true
    $xrayRate = Invoke-IndependentScenario $id $stocksXrayRate $correctExcess $true

    [decimal]$originalG = $scenarios[$id].G
    if ($id -ne 'FD') { $scenarios[$id].G = [decimal]0.025 }
    $g25 = Invoke-IndependentScenario $id $correctRate $correctExcess $true
    $scenarios[$id].G = $originalG

    [decimal]$outsideShareValue = ($base.Value * $modelShares) / $outsideShares
    [decimal]$noTerminalExcessValue = $base.Value
    [decimal]$extraAll = 0
    if ($id -ne 'FD') {
        $s = $scenarios[$id]
        [decimal]$revenue10 = $base.Revenue[9]
        [decimal]$nopat10 = $revenue10 * $s.Op[9] * (1 - $s.Tax[9])
        [decimal]$revenue11 = $revenue10 * (1 + $s.G)
        [decimal]$genericReinvestment = $revenue11 * ($s.Capex[9] - $s.Da[9] + $s.Wc[9] + $s.Loan[9] + $s.Other[9])
        [decimal]$currentReinvestment = $genericReinvestment + $base.TerminalExtra
        [decimal]$requiredAll = ($s.G / $correctRate) * $nopat10
        $extraAll = $requiredAll - $currentReinvestment
        if ($extraAll -lt 0) { $extraAll = 0 }
        [decimal]$factor10 = 1
        1..10 | ForEach-Object { $factor10 = $factor10 * (1 + $correctRate) }
        $noTerminalExcessValue = $base.Value - ($extraAll / ($correctRate - $s.G) / $factor10 / $modelShares)
    }

    $weightedBase += $probability * $base.Value
    $weightedLowRate += $probability * $lowRate.Value
    $weightedXrayRate += $probability * $xrayRate.Value
    $weightedG25 += $probability * $g25.Value
    $weightedOutsideShares += $probability * $outsideShareValue
    $weightedNoTerminalExcess += $probability * $noTerminalExcessValue
    $weightedNi1 += $probability * $base.NI[0]
    $weightedNi2 += $probability * $base.NI[1]

    "SCENARIO|$id|Base=$($base.Value)|Rate8.5=$($lowRate.Value)|Rate9.29=$($xrayRate.Value)|G2.5=$($g25.Value)|Shares271=$outsideShareValue|NoTerminalExcess=$noTerminalExcessValue|ExtraAll=$extraAll|NI1=$($base.NI[0])|NI2=$($base.NI[1])"
}

# Simply Wall St's table identifies GAAP earnings (net income) on fiscal July years.
# Align it approximately to this run's 29 October period ends by linearly interpolating
# 90/365 of the change to the next fiscal-year consensus. This preserves the GAAP basis
# but remains an explicit approximation because matching quarterly GAAP consensus is absent.
[decimal]$consensusFy27Ni = 5413
[decimal]$consensusFy28Ni = 6178
[decimal]$consensusFy29Ni = 6988
[decimal]$consensusP1Ni = $consensusFy27Ni + ([decimal]90/[decimal]365) * ($consensusFy28Ni - $consensusFy27Ni)
[decimal]$consensusP2Ni = $consensusFy28Ni + ([decimal]90/[decimal]365) * ($consensusFy29Ni - $consensusFy28Ni)

"TOTAL|Base=$weightedBase|Rate8.5=$weightedLowRate|Rate9.29=$weightedXrayRate|G2.5=$weightedG25|Shares271=$weightedOutsideShares|NoTerminalExcess=$weightedNoTerminalExcess"
"MODEL_EARNINGS|P1_NI=$weightedNi1|P1_EPS=$($weightedNi1/$modelShares)|P2_NI=$weightedNi2|P2_EPS=$($weightedNi2/$modelShares)"
"CONSENSUS_EARNINGS|P1_NI=$consensusP1Ni|P1_EPS=$($consensusP1Ni/$modelShares)|P2_NI=$consensusP2Ni|P2_EPS=$($consensusP2Ni/$modelShares)"
