# ServiceNow (NOW) Stage 2 probability schedule
# Valuation date: 2026-11-24
# All inputs are judgments expressed as decimal probabilities.

[decimal]$ControlTower = [decimal]'0.35'
[decimal]$CaptiveCore = [decimal]'0.40'
[decimal]$AgentBypass = [decimal]'0.20'
[decimal]$FederalExclusion = [decimal]'0.04'
[decimal]$DebtRestructuring = [decimal]'0.01'

# Known arithmetic check: 0.10 + 0.20 + 0.70 = 1.00.
[decimal]$KnownSum = [decimal]'0.10' + [decimal]'0.20' + [decimal]'0.70'
if ($KnownSum -ne [decimal]'1.00') {
    throw "Known decimal arithmetic check failed: $KnownSum"
}

[decimal]$ProbabilitySum =
    $ControlTower +
    $CaptiveCore +
    $AgentBypass +
    $FederalExclusion +
    $DebtRestructuring

if ($ProbabilitySum -ne [decimal]'1.00') {
    throw "Outcome probabilities do not sum to 1.00: $ProbabilitySum"
}

"Known decimal check: {0}" -f $KnownSum.ToString('0.00')
"O1 Control Tower: {0}" -f $ControlTower.ToString('0.00')
"O2 Captive Core: {0}" -f $CaptiveCore.ToString('0.00')
"O3 Agent Bypass: {0}" -f $AgentBypass.ToString('0.00')
"O4 Federal Exclusion: {0}" -f $FederalExclusion.ToString('0.00')
"O5 Debt Restructuring: {0}" -f $DebtRestructuring.ToString('0.00')
"Probability total: {0}" -f $ProbabilitySum.ToString('0.00')
