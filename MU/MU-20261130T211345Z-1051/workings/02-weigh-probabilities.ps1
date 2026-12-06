$ErrorActionPreference = 'Stop'

$outcomeProbabilities = [ordered]@{
    A = [decimal]0.20 # Contract renewal
    B = [decimal]0.15 # Platform differentiation
    C = [decimal]0.45 # Competitive cycle
    D = [decimal]0.15 # Competitive displacement
    E = [decimal]0.04 # Regional disruption
    F = [decimal]0.01 # Financial restructuring
}

$decimalCheck = [decimal]0.10 + [decimal]0.20
if ($decimalCheck -ne [decimal]0.30) { throw 'Decimal arithmetic check failed.' }
"Decimal check: $decimalCheck"

$total = [decimal]0
foreach ($outcome in $outcomeProbabilities.GetEnumerator()) {
    $probability = $outcome.Value
    if ($probability -lt [decimal]0.01 -or $probability -gt [decimal]1.00) {
        throw "Probability outside the permitted range for outcome $($outcome.Key)."
    }
    $increment = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $increment = [decimal]0.01 }
    if (($probability % $increment) -ne [decimal]0) {
        throw "Probability uses an invalid increment for outcome $($outcome.Key)."
    }
    $total += $probability
    "{0}: {1:0.00}" -f $outcome.Key, $probability
}
"Total: {0:0.00}" -f $total
if ($total -ne [decimal]1.00) { throw 'Outcome probabilities must sum to one.' }
