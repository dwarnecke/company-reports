# Scenario probabilities are judgment inputs, as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]'0.50' # Protected Renewal
    B = [decimal]'0.20' # Device Displacement
    C = [decimal]'0.20' # Drug Displacement
    D = [decimal]'0.08' # Dual Displacement
    E = [decimal]'0.02' # Parent Restructuring
}

$ErrorActionPreference = 'Stop'
$known = [decimal]100 / ([decimal]'1.1' * [decimal]'1.1')
if ([decimal]::Round($known, 4) -ne [decimal]'82.6446') { throw 'Decimal check failed' }

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $value = $entry.Value
    if ($value -lt [decimal]'0.10') {
        $step = [decimal]'0.01'
    } else {
        $step = [decimal]'0.05'
    }
    if ($value -le 0 -or $value -gt 1 -or ($value % $step) -ne 0) {
        throw "Outcome $($entry.Key) has an invalid probability."
    }
    $total += $value
    Write-Output ('{0} {1:F2}' -f $entry.Key, $value)
}
if ($total -ne 1) { throw "Probabilities sum to $total." }
Write-Output ('Total {0:F2}' -f $total)
