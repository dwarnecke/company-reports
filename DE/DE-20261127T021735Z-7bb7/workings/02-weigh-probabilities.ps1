$ErrorActionPreference = 'Stop'

# Inputs: judgmental outcome probabilities as of 2026-11-26.
[decimal]$platformLeadership = 0.25
[decimal]$cyclicalIncumbent = 0.50
[decimal]$openStackErosion = 0.15
[decimal]$financeRetrenchment = 0.08
[decimal]$severeRestructuring = 0.02

# Small known calculation check before the decision-tree total.
[decimal]$knownCheck = [decimal]0.25 + [decimal]0.50
if ($knownCheck -ne [decimal]0.75) {
    throw "Known decimal check failed: expected 0.75, got $knownCheck"
}

[decimal]$probabilityTotal =
    $platformLeadership +
    $cyclicalIncumbent +
    $openStackErosion +
    $financeRetrenchment +
    $severeRestructuring

Write-Output "Known decimal check: $knownCheck"
Write-Output "Platform leadership: $platformLeadership"
Write-Output "Cyclical incumbent: $cyclicalIncumbent"
Write-Output "Open-stack erosion: $openStackErosion"
Write-Output "Finance retrenchment: $financeRetrenchment"
Write-Output "Severe restructuring: $severeRestructuring"
Write-Output "Probability total: $probabilityTotal"

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities must total 1.00, got $probabilityTotal"
}
