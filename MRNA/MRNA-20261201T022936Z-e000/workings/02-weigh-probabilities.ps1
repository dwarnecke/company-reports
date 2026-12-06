$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    A = [decimal]0.25
    B = [decimal]0.45
    C = [decimal]0.20
    D = [decimal]0.07
    E = [decimal]0.03
}

$discountFactor = [decimal]1.10 * [decimal]1.10
if (([decimal]121 / $discountFactor) -ne [decimal]100) {
    throw 'Decimal discount-factor check failed.'
}
Write-Output 'Decimal check: 121 / (1.10 * 1.10) = 100.'

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability for $($entry.Key) is out of range."
    }
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $step = [decimal]0.01
    }
    if ($probability % $step -ne [decimal]0) {
        throw "Probability for $($entry.Key) does not use the allowed increment."
    }
    $total += $probability
    Write-Output ('{0}  {1:F2}' -f $entry.Key, $probability)
}
if ($total -ne [decimal]1) {
    throw "The probabilities sum to $total instead of 1.00."
}
Write-Output ('Total  {0:F2}' -f $total)
