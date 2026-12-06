# Outcome weights as of November 30, 2026. These are judgments.
$probabilities = [ordered]@{
    'A Integrated Incumbent'    = [decimal]0.55
    'B Chilean Extraction'      = [decimal]0.15
    'C Atacama Curtailment'     = [decimal]0.10
    'D Cost Convergence'        = [decimal]0.10
    'E Sodium Substitution'     = [decimal]0.05
    'F Flame Retardant Shift'   = [decimal]0.03
    'G Creditor Restructuring'  = [decimal]0.02
}

[decimal]$knownSum = [decimal]0.15 + [decimal]0.85
if ($knownSum -ne [decimal]1) { throw 'Known probability sum failed.' }

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    '{0}: {1:F2}' -f $entry.Key, $entry.Value
    $total += $entry.Value
}

'Total: {0:F2}' -f $total
if ($total -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
