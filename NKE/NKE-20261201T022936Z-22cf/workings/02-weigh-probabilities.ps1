$ErrorActionPreference = 'Stop'

# Judgment probabilities as of November 30, 2026. Values are unconditional.
$outcomes = @(
    [pscustomobject]@{ ID = 'A'; Outcome = 'Broad Brand Recovery'; Probability = [decimal]0.35 }
    [pscustomobject]@{ ID = 'B'; Outcome = 'Performance-Led Portfolio'; Probability = [decimal]0.45 }
    [pscustomobject]@{ ID = 'C'; Outcome = 'Shelf Space Erosion'; Probability = [decimal]0.15 }
    [pscustomobject]@{ ID = 'D'; Outcome = 'Financial Restructuring'; Probability = [decimal]0.05 }
)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = $outcome.Probability
    if ($probability -le 0 -or $probability -gt 1) {
        throw "Invalid probability for outcome $($outcome.ID)."
    }
    $increment = [decimal]0.05
    if ($probability -lt [decimal]0.10) {
        $increment = [decimal]0.01
    }
    if ($probability % $increment -ne 0) {
        throw "Invalid probability increment for outcome $($outcome.ID)."
    }
    $total += $probability
}

if ($total -ne [decimal]1) {
    throw "Probabilities sum to $total."
}

$outcomes | Format-Table -AutoSize
'Total probability {0:0.00}' -f $total
