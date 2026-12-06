Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# November 30, 2026 research judgments. The probabilities are mutually exclusive.
$outcomes = [ordered]@{
    A = [decimal]0.45d
    B = [decimal]0.25d
    C = [decimal]0.20d
    D = [decimal]0.08d
    E = [decimal]0.02d
}

if (([decimal]0.05d + [decimal]0.05d) -ne [decimal]0.10d) {
    throw 'Known decimal calculation failed.'
}

$total = [decimal]0
foreach ($outcome in $outcomes.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -ge 1 -or $probability % [decimal]0.01d -ne 0) {
        throw "Invalid probability increment for outcome $($outcome.Key)."
    }
    if ($probability -ge [decimal]0.10d -and $probability % [decimal]0.05d -ne 0) {
        throw "Outcome $($outcome.Key) must use increments of 0.05."
    }
    $total += $probability
    Write-Output ('{0} {1:F2}' -f $outcome.Key, $probability)
}

if ($total -ne [decimal]1) {
    throw "Probabilities must sum to 1.00. Actual total: $total"
}
Write-Output ('Total {0:F2}' -f $total)
