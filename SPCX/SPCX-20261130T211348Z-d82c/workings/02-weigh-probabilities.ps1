# Subjective outcome probabilities from the November 30, 2026 SPCX weigh stage.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    'A - Connectivity Cash Engine' = [decimal]0.35
    'B - Terrestrial Compute Platform' = [decimal]0.30
    'C - Software Workflow Platform' = [decimal]0.05
    'D - Orbital Compute Network' = [decimal]0.03
    'E - Connectivity Advantage Erodes' = [decimal]0.15
    'F - Tesla Combination' = [decimal]0.10
    'G - Financial Restructuring' = [decimal]0.02
}

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Known decimal arithmetic check failed.'
}
'Known decimal arithmetic check passed.'

$total = [decimal]0
foreach ($outcome in $probabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -le 0 -or $probability -gt 1) {
        throw "Probability outside the valid range for $($outcome.Key)."
    }
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $step = [decimal]0.01
    }
    if (($probability % $step) -ne 0) {
        throw "Probability has invalid precision for $($outcome.Key)."
    }
    $total += $probability
    '{0,-38} {1:F2}' -f $outcome.Key, $probability
}
if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total instead of 1.00."
}
'{0,-38} {1:F2}' -f 'Total', $total

