$ErrorActionPreference = 'Stop'

# Research judgments as of November 30, 2026.
$probabilities = [ordered]@{
    A = [decimal]0.55 # Platform Holds
    B = [decimal]0.20 # Sweep Reset
    C = [decimal]0.15 # Advisor Portability
    D = [decimal]0.08 # Practice Ownership
    E = [decimal]0.02 # Financial Restructuring
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) {
    throw 'Known decimal calculation failed.'
}

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    [decimal]$probability = $entry.Value
    [decimal]$step = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($probability -lt 0 -or $probability -gt 1 -or $probability % $step -ne 0) {
        throw "Invalid probability for outcome $($entry.Key)."
    }
    $total += $probability
    [pscustomobject]@{ Outcome = $entry.Key; Probability = $probability }
}

if ($total -ne [decimal]1) { throw "Probabilities total $total; expected 1." }
[pscustomobject]@{ Outcome = 'Total'; Probability = $total }
