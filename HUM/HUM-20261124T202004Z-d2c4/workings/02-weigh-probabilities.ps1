# Humana weigh-stage outcome probabilities.
# Probabilities are judgments, stated in the stage-required increments; no financial forecast inputs are set here.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$knownA = 0.10
[decimal]$knownB = 0.20
if (($knownA + $knownB) -ne [decimal]0.30) {
    throw 'Decimal arithmetic check failed.'
}

$probabilities = [ordered]@{
    O1_IntegratedCompounding = [decimal]0.25
    O2_InsuranceRepair = [decimal]0.40
    O3_StructuralSqueeze = [decimal]0.30
    O4_CapitalRestructuring = [decimal]0.05
}

[decimal]$total = 0
foreach ($probability in $probabilities.Values) {
    if ($probability -lt 0 -or $probability -gt 1) {
        throw 'Each probability must be between zero and one.'
    }
    $total += $probability
}

if ($total -ne [decimal]1.00) {
    throw ("Probabilities sum to {0}, not 1.00." -f $total)
}

Write-Output 'Known decimal check: 0.10 + 0.20 = 0.30 (passed)'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output (('{0}={1}' -f $entry.Key, $entry.Value.ToString('0.00')))
}
Write-Output (('Total={0}' -f $total.ToString('0.00')))
