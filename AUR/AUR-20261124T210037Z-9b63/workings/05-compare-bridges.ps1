# Compare-stage convention bridges for Aurora Innovation, Inc. (AUR).
# Units: USD millions except per-share amounts and percentages.
# The refute-stage decimal DCF is reused so every bridge changes one convention.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs from outside methods and the corrected run.
[decimal]$RunRate = 0.0932d
[decimal]$SimplyWallStRate = 0.086d
[decimal]$MorningstarRate = 0.125d
[decimal]$RunShares = 2211.447857d
[decimal]$LegalShares = 2020.447857d
[decimal]$RunWeightedValue = 2.32282369d
[string]$RecalculationScript = (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

# Small known-value control using repeated discount division.
[decimal]$KnownFactor = 1d
$KnownFactor /= 1.10d
$KnownFactor /= 1.10d
[decimal]$Known = 100d*$KnownFactor
[decimal]$KnownExpected = 82.64462809917355371900826446d
[decimal]$KnownError = $Known-$KnownExpected
if ($KnownError -lt 0d) { $KnownError = -$KnownError }
if ($KnownError -gt 0.00000000000000000000000001d) { throw 'Known calculation failed' }
Write-Output ("KNOWN_CHECK={0:N12} PASS" -f $Known)

# Dot-source the independently rebuilt DCF while suppressing its report output.
$null = . $RecalculationScript

function Get-WeightedValueAtRate([decimal]$Rate) {
    [decimal]$Weighted = 0d
    foreach ($Case in $Cases) {
        $Result = Invoke-Recalculation $Case $Rate $true $false 0d
        $Weighted += $Case.Probability*$Result.PerShare
    }
    # Outcome E is floored at zero under every bridge.
    $Weighted
}

[decimal]$BaseRecomputed = Get-WeightedValueAtRate $RunRate
[decimal]$AtSimplyWallStRate = Get-WeightedValueAtRate $SimplyWallStRate
[decimal]$AtMorningstarRate = Get-WeightedValueAtRate $MorningstarRate
[decimal]$AtLegalShares = $RunWeightedValue*$RunShares/$LegalShares

Write-Output ("BASE recomputed={0:N10}; stated={1:N10}; check={2:N12}" -f $BaseRecomputed,$RunWeightedValue,($BaseRecomputed-$RunWeightedValue))
Write-Output ("BRIDGE SimplyWallSt r={0:P4}: value={1:N10}; effect={2:N10}" -f $SimplyWallStRate,$AtSimplyWallStRate,($AtSimplyWallStRate-$BaseRecomputed))
Write-Output ("BRIDGE Morningstar r={0:P4}: value={1:N10}; effect={2:N10}" -f $MorningstarRate,$AtMorningstarRate,($AtMorningstarRate-$BaseRecomputed))
Write-Output ("BRIDGE legal-share-denominator shares={0:N6}: value={1:N10}; effect={2:N10}" -f $LegalShares,$AtLegalShares,($AtLegalShares-$RunWeightedValue))
