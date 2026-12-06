$ErrorActionPreference = 'Stop'

# Probabilities express judgment as at 30 November 2026.
$Outcomes = [ordered]@{
    A = [decimal]0.55
    B = [decimal]0.20
    C = [decimal]0.15
    D = [decimal]0.09
    E = [decimal]0.01
}

if (([decimal]0.55 + [decimal]0.20) -ne [decimal]0.75) {
    throw 'Decimal arithmetic check failed.'
}

$Total = [decimal]0
foreach ($Outcome in $Outcomes.GetEnumerator()) {
    $Probability = [decimal]$Outcome.Value
    if ($Probability -le 0 -or $Probability -ge 1 -or ($Probability % [decimal]0.01) -ne 0) {
        throw "Invalid probability for outcome $($Outcome.Key)."
    }
    if ($Probability -ge [decimal]0.10 -and ($Probability % [decimal]0.05) -ne 0) {
        throw "Probability for outcome $($Outcome.Key) must use 0.05 steps."
    }
    $Total += $Probability
    '{0}  {1:F2}' -f $Outcome.Key, $Probability
}
if ($Total -ne [decimal]1) { throw 'Probabilities must sum to one.' }
'Total  {0:F2}' -f $Total
