$ErrorActionPreference = 'Stop'

# Judgment probabilities as of November 30, 2026.
$outcomes = @(
    [pscustomobject]@{ ID = 'W1'; Name = 'Integrated Platform'; Probability = [decimal]0.30 }
    [pscustomobject]@{ ID = 'W2'; Name = 'Local Operators'; Probability = [decimal]0.45 }
    [pscustomobject]@{ ID = 'W3'; Name = 'Local Share Loss'; Probability = [decimal]0.20 }
    [pscustomobject]@{ ID = 'W4'; Name = 'Creditor Restructuring'; Probability = [decimal]0.05 }
)

if ([decimal]0.05 + [decimal]0.10 -ne [decimal]0.15) {
    throw 'Known decimal addition check failed.'
}

$total = [decimal]0
foreach ($outcome in $outcomes) {
    $total += $outcome.Probability
}
if ($total -ne [decimal]1.00) {
    throw "Probabilities must total 1.00. Found $total."
}

$outcomes | Format-Table ID, Name, Probability -AutoSize
"Total probability = $total"
