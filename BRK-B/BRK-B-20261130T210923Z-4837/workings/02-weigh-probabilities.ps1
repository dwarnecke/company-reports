$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Judgmental probabilities as of 2026-11-30. Each path is assigned once.
$outcomes = [ordered]@{
    A = [decimal]0.35 # Selective Continuity
    B = [decimal]0.15 # Acquisition Program
    C = [decimal]0.10 # Contracted Power Buildout
    D = [decimal]0.10 # Auto Cost Disadvantage
    E = [decimal]0.05 # Reinsurance Capacity Loss
    F = [decimal]0.10 # Rail Gateway Erosion
    G = [decimal]0.10 # Utility Capital Restriction
    H = [decimal]0.04 # Aerospace Supplier Substitution
    I = [decimal]0.01 # Parent Financial Distress
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal sum failed.'
}
Write-Output 'Decimal check passed: 0.10 + 0.20 = 0.30.'

$sum = [decimal]0
foreach ($id in $outcomes.Keys) {
    $probability = $outcomes[$id]
    if ($probability -le 0 -or $probability -gt 1 -or ($probability % [decimal]0.01) -ne 0) {
        throw "Invalid probability for outcome $id."
    }
    if ($probability -ge [decimal]0.10 -and ($probability % [decimal]0.05) -ne 0) {
        throw "Outcome $id must use 0.05 increments."
    }
    $sum += $probability
    Write-Output ('{0} {1:F2}' -f $id, $probability)
}
if ($sum -ne [decimal]1) {
    throw "Probabilities sum to $sum."
}
Write-Output ('Total {0:F2}' -f $sum)
