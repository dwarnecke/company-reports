# Mutually exclusive FMC scenario weights as of November 30, 2026.
$probabilities = [ordered] @{
    A = [decimal] 0.25
    B = [decimal] 0.45
    C = [decimal] 0.05
    D = [decimal] 0.25
}
$step = [decimal] 0.05

if (([decimal] 0.15 + [decimal] 0.25) -ne [decimal] 0.40) {
    throw 'The known decimal calculation failed.'
}

$total = [decimal] 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $weight = $entry.Value
    if ($weight -le 0 -or $weight -ge 1 -or $weight % $step -ne 0) {
        throw "Invalid probability for outcome $($entry.Key)."
    }
    $total += $weight
    '{0}  {1:F2}' -f $entry.Key, $weight
}
if ($total -ne [decimal] 1) {
    throw "Outcome probabilities total $total."
}
'Total  {0:F2}' -f $total
