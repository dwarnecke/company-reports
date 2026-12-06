$ErrorActionPreference = 'Stop'

# Broadcom weigh-stage calculation inputs.
# USD amounts are millions. Probabilities and margins are decimals.

[decimal]$ttmRevenue = 89104
[decimal]$ttmOwnerCash = 29552
[decimal]$ttmNetBorrowing = -5209
[decimal]$ttmAiRevenueAnchor = 58000
[decimal]$managementFy2028AiRevenue = 230000
[decimal]$aiPlatformTestRevenue = 150000
[decimal]$ttmSoftwareRevenue = 29669
[decimal]$softwareRetentionTestRevenue = 30000
[decimal]$juneBackstopMaximum = 29000
[decimal]$octoberBackstopMaximum = 43000
[decimal]$cashAtAugust2026 = 23975
[decimal]$debtPrincipalAtAugust2026 = 61079
[decimal]$anthropicCash = 95562
[decimal]$anthropicShortTermInvestments = 36298
[decimal]$anthropicBroadcomLeaseRent = 161200
[decimal]$anthropicTotalComputeCommitments = 895400

$outcomes = @(
    [pscustomobject]@{ Id = 'O1'; Name = 'Integrated Platform'; Probability = [decimal]'0.30' },
    [pscustomobject]@{ Id = 'O2'; Name = 'Silicon Platform'; Probability = [decimal]'0.16' },
    [pscustomobject]@{ Id = 'O3'; Name = 'Delayed Integration'; Probability = [decimal]'0.04' },
    [pscustomobject]@{ Id = 'O4'; Name = 'Delayed Silicon'; Probability = [decimal]'0.02' },
    [pscustomobject]@{ Id = 'O5'; Name = 'Transient Platform'; Probability = [decimal]'0.09' },
    [pscustomobject]@{ Id = 'O6'; Name = 'Concentration Fade'; Probability = [decimal]'0.05' },
    [pscustomobject]@{ Id = 'O7'; Name = 'Software Ballast'; Probability = [decimal]'0.15' },
    [pscustomobject]@{ Id = 'O8'; Name = 'Dual Erosion'; Probability = [decimal]'0.11' },
    [pscustomobject]@{ Id = 'O9'; Name = 'Financing Loss'; Probability = [decimal]'0.07' },
    [pscustomobject]@{ Id = 'O10'; Name = 'Corporate Restructuring'; Probability = [decimal]'0.01' }
)

# Judgmental owner-cash-margin ranges used only to size the operating paths.
# These are not DCF schedules. The policy bridge includes net borrowing.
$ownerCashMarginRanges = @(
    [pscustomobject]@{ Id = 'O1'; P1P2Low = [decimal]'0.27'; P1P2High = [decimal]'0.34'; P3P5Low = [decimal]'0.34'; P3P5High = [decimal]'0.40'; P6P10Low = [decimal]'0.32'; P6P10High = [decimal]'0.38' },
    [pscustomobject]@{ Id = 'O2'; P1P2Low = [decimal]'0.25'; P1P2High = [decimal]'0.32'; P3P5Low = [decimal]'0.29'; P3P5High = [decimal]'0.35'; P6P10Low = [decimal]'0.27'; P6P10High = [decimal]'0.34' },
    [pscustomobject]@{ Id = 'O3'; P1P2Low = [decimal]'0.20'; P1P2High = [decimal]'0.28'; P3P5Low = [decimal]'0.28'; P3P5High = [decimal]'0.36'; P6P10Low = [decimal]'0.31'; P6P10High = [decimal]'0.37' },
    [pscustomobject]@{ Id = 'O4'; P1P2Low = [decimal]'0.18'; P1P2High = [decimal]'0.26'; P3P5Low = [decimal]'0.25'; P3P5High = [decimal]'0.33'; P6P10Low = [decimal]'0.27'; P6P10High = [decimal]'0.34' },
    [pscustomobject]@{ Id = 'O5'; P1P2Low = [decimal]'0.26'; P1P2High = [decimal]'0.33'; P3P5Low = [decimal]'0.29'; P3P5High = [decimal]'0.36'; P6P10Low = [decimal]'0.26'; P6P10High = [decimal]'0.33' },
    [pscustomobject]@{ Id = 'O6'; P1P2Low = [decimal]'0.24'; P1P2High = [decimal]'0.31'; P3P5Low = [decimal]'0.22'; P3P5High = [decimal]'0.30'; P6P10Low = [decimal]'0.19'; P6P10High = [decimal]'0.27' },
    [pscustomobject]@{ Id = 'O7'; P1P2Low = [decimal]'0.21'; P1P2High = [decimal]'0.29'; P3P5Low = [decimal]'0.28'; P3P5High = [decimal]'0.35'; P6P10Low = [decimal]'0.26'; P6P10High = [decimal]'0.33' },
    [pscustomobject]@{ Id = 'O8'; P1P2Low = [decimal]'0.14'; P1P2High = [decimal]'0.24'; P3P5Low = [decimal]'0.18'; P3P5High = [decimal]'0.27'; P6P10Low = [decimal]'0.20'; P6P10High = [decimal]'0.27' }
)
[decimal]$o9TriggerMarginLow = -0.45
[decimal]$o9TriggerMarginHigh = 0.05
[decimal]$o9PostWorkoutMarginLow = 0.18
[decimal]$o9PostWorkoutMarginHigh = 0.32

[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
}

[decimal]$onTimeAiProbability = ($outcomes | Where-Object Id -in @('O1', 'O2') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$delayedAiProbability = ($outcomes | Where-Object Id -in @('O3', 'O4') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$transientAiProbability = ($outcomes | Where-Object Id -in @('O5', 'O6') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$aiResetProbability = ($outcomes | Where-Object Id -in @('O7', 'O8') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$aiPlatformP2PassProbability = $onTimeAiProbability + $transientAiProbability
[decimal]$durableAiProbability = $onTimeAiProbability + $delayedAiProbability
[decimal]$softwareRetainedProbability = ($outcomes | Where-Object Id -in @('O1', 'O3', 'O5', 'O7') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$softwareErodedProbability = ($outcomes | Where-Object Id -in @('O2', 'O4', 'O6', 'O8') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$creditOrRestructuringProbability = ($outcomes | Where-Object Id -in @('O9', 'O10') | ForEach-Object Probability | Measure-Object -Sum).Sum
[decimal]$ordinaryOperatingPathsProbability = $probabilitySum - $creditOrRestructuringProbability

Write-Output 'Known arithmetic check: 2 + 3 ='
Write-Output ([decimal]2 + [decimal]3)
Write-Output ''
Write-Output 'Outcome probabilities'
$outcomes | Format-Table Id, Name, Probability -AutoSize | Out-String | Write-Output
Write-Output ('Probability sum: {0:N12}' -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to 1 within 1e-9."
}

Write-Output ''
Write-Output 'Marginal probability checks (not separately valued outcomes)'
Write-Output ('On-time durable AI platform (O1 + O2): {0:P2}' -f $onTimeAiProbability)
Write-Output ('Delayed durable AI platform (O3 + O4): {0:P2}' -f $delayedAiProbability)
Write-Output ('Transient AI platform (O5 + O6): {0:P2}' -f $transientAiProbability)
Write-Output ('AI reset without later platform durability (O7 + O8): {0:P2}' -f $aiResetProbability)
Write-Output ('P2 AI platform test passes: {0:P2}' -f $aiPlatformP2PassProbability)
Write-Output ('P10 durable AI platform test passes: {0:P2}' -f $durableAiProbability)
Write-Output ('Software retention test passes: {0:P2}' -f $softwareRetainedProbability)
Write-Output ('Software retention test fails: {0:P2}' -f $softwareErodedProbability)
Write-Output ('Customer financing loss or corporate restructuring: {0:P2}' -f $creditOrRestructuringProbability)
Write-Output ('Ordinary operating paths (O1 through O8): {0:P2}' -f $ordinaryOperatingPathsProbability)
Write-Output ('Conditional P2 AI platform pass probability, absent O9/O10: {0:P4}' -f ($aiPlatformP2PassProbability / $ordinaryOperatingPathsProbability))
Write-Output ('Conditional durable AI platform probability, absent O9/O10: {0:P4}' -f ($durableAiProbability / $ordinaryOperatingPathsProbability))
Write-Output ('Conditional software retention, absent O9/O10: {0:P4}' -f ($softwareRetainedProbability / $ordinaryOperatingPathsProbability))

Write-Output ''
Write-Output 'Baseline and observable-test anchors'
Write-Output ('TTM reported-basis owner cash margin: {0:P4}' -f ($ttmOwnerCash / $ttmRevenue))
Write-Output ('TTM owner cash margin before net borrowing: {0:P4}' -f (($ttmOwnerCash - $ttmNetBorrowing) / $ttmRevenue))
Write-Output ('AI platform revenue test / FY2026 management AI anchor: {0:N4}x' -f ($aiPlatformTestRevenue / $ttmAiRevenueAnchor))
Write-Output ('AI platform revenue test / FY2028 management outlook: {0:P4}' -f ($aiPlatformTestRevenue / $managementFy2028AiRevenue))
Write-Output ('Software retention revenue test / TTM software revenue: {0:P4}' -f ($softwareRetentionTestRevenue / $ttmSoftwareRevenue))

Write-Output ''
Write-Output 'Financing scale checks'
[decimal]$grossBackstopMaximum = $juneBackstopMaximum + $octoberBackstopMaximum
[decimal]$anthropicLiquidity = $anthropicCash + $anthropicShortTermInvestments
Write-Output ('Two separately disclosed backstop maxima, gross: ${0:N0}' -f $grossBackstopMaximum)
Write-Output ('Gross backstop maximum / Broadcom August cash: {0:N4}x' -f ($grossBackstopMaximum / $cashAtAugust2026))
Write-Output ('Gross backstop maximum / Broadcom debt principal: {0:P4}' -f ($grossBackstopMaximum / $debtPrincipalAtAugust2026))
Write-Output ('Anthropic cash plus short-term investments: ${0:N0}' -f $anthropicLiquidity)
Write-Output ('Anthropic Broadcom lease rent / liquid resources: {0:N4}x' -f ($anthropicBroadcomLeaseRent / $anthropicLiquidity))
Write-Output ('Anthropic total compute commitments / liquid resources: {0:N4}x' -f ($anthropicTotalComputeCommitments / $anthropicLiquidity))

Write-Output ''
Write-Output 'Twelve-month valuation periods and partition tests'
$valuationDate = [datetime]'2026-11-09'
1..10 | ForEach-Object {
    $period = $_
    $periodEnd = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
    $test = 'O10 corporate restructuring; then O9 customer/SPV default'
    if ($period -eq 2) { $test += '; then AI platform test' }
    if ($period -eq 5) { $test += '; then first software retention observation' }
    if ($period -eq 10) { $test += '; close the no-default window; then AI durability and final software retention tests' }
    Write-Output ('P{0} ends {1}: {2}' -f $period, $periodEnd, $test)
}

Write-Output ''
Write-Output 'Judgmental owner-cash-margin ranges (not DCF schedules)'
$ownerCashMarginRanges | Format-Table Id, P1P2Low, P1P2High, P3P5Low, P3P5High, P6P10Low, P6P10High -AutoSize | Out-String | Write-Output
Write-Output ('O9 trigger-period owner-cash margin: {0:P0} to {1:P0}' -f $o9TriggerMarginLow, $o9TriggerMarginHigh)
Write-Output ('O9 post-workout owner-cash margin if Broadcom remains solvent: {0:P0} to {1:P0}' -f $o9PostWorkoutMarginLow, $o9PostWorkoutMarginHigh)
Write-Output 'O10: owner-cash margin is non-positive at the inability-to-pay trigger and is not a going-concern forecast thereafter.'

Write-Output ''
Write-Output 'Partition exhaustiveness test over every Boolean condition combination'
$partitionRows = @()
foreach ($ownRestructuring in @($false, $true)) {
    foreach ($customerDefault in @($false, $true)) {
        foreach ($p2AiPass in @($false, $true)) {
            foreach ($p10AiDurable in @($false, $true)) {
                foreach ($softwareRetained in @($false, $true)) {
                    $assigned = if ($ownRestructuring) {
                        'O10'
                    } elseif ($customerDefault) {
                        'O9'
                    } elseif ($p2AiPass -and $p10AiDurable -and $softwareRetained) {
                        'O1'
                    } elseif ($p2AiPass -and $p10AiDurable -and -not $softwareRetained) {
                        'O2'
                    } elseif (-not $p2AiPass -and $p10AiDurable -and $softwareRetained) {
                        'O3'
                    } elseif (-not $p2AiPass -and $p10AiDurable -and -not $softwareRetained) {
                        'O4'
                    } elseif ($p2AiPass -and -not $p10AiDurable -and $softwareRetained) {
                        'O5'
                    } elseif ($p2AiPass -and -not $p10AiDurable -and -not $softwareRetained) {
                        'O6'
                    } elseif (-not $p2AiPass -and -not $p10AiDurable -and $softwareRetained) {
                        'O7'
                    } else {
                        'O8'
                    }
                    $partitionRows += [pscustomobject]@{
                        OwnRestructuring = $ownRestructuring
                        CustomerDefault = $customerDefault
                        P2AiPass = $p2AiPass
                        P10AiDurable = $p10AiDurable
                        SoftwareRetained = $softwareRetained
                        Assigned = $assigned
                    }
                }
            }
        }
    }
}
if ($partitionRows.Count -ne 32) { throw 'Partition enumeration did not produce 32 combinations.' }
$coveredIds = @($partitionRows.Assigned | Sort-Object -Unique)
$expectedIds = @($outcomes.Id | Sort-Object)
if ((Compare-Object $coveredIds $expectedIds).Count -ne 0) { throw 'Partition does not cover every outcome ID.' }
Write-Output ('Condition combinations tested: {0}' -f $partitionRows.Count)
Write-Output 'Every combination maps through one ordered if/elseif branch; no combination is unassigned or multiply assigned.'
$partitionRows | Group-Object Assigned | Sort-Object Name | Select-Object Name, Count | Format-Table -AutoSize | Out-String | Write-Output
