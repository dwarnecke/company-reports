# Adobe outcome-probability check for the Weigh stage.
# Probabilities are judgments, not outputs of a statistical model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known arithmetic check required by the valuation workflow.
$sanity = [decimal]0.20 + [decimal]0.30 + [decimal]0.50
if ($sanity -ne [decimal]1.00) {
    throw "Decimal sanity check failed: $sanity"
}

$outcomes = [ordered]@{
    'A-ContentPlatform'       = [decimal]0.30
    'B-ProfessionalStronghold' = [decimal]0.35
    'C-EnterprisePivot'      = [decimal]0.15
    'D-WorkflowUnbundling'   = [decimal]0.20
}

$total = [decimal]0
foreach ($entry in $outcomes.GetEnumerator()) {
    $total += $entry.Value
    Write-Output ("{0}={1:N2}" -f $entry.Key, $entry.Value)
}

Write-Output ("Probability total={0:N2}" -f $total)
if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to exactly 1.00; found $total"
}
