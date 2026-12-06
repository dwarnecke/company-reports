$ErrorActionPreference = 'Stop'

$segments = @(
    @{ Name = 'Value-added Services'; Latest = 369281; Prior = 319168 }
    @{ Name = 'Marketing Services'; Latest = 144973; Prior = 121374 }
    @{ Name = 'FinTech and Business Services'; Latest = 229435; Prior = 211956 }
    @{ Name = 'Others'; Latest = 8077; Prior = 7759 }
)
$latestRevenue = [decimal]751766
$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$sourceValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-published.csv')

if (([decimal]'.5' * [decimal]100) + ([decimal]'.5' * [decimal]80) -ne 90) {
    throw 'Known weighted-average check failed'
}

function Format-ShareValue([decimal]$Amount) {
    if ($Amount -lt 5) { return ('{0:F2}' -f $Amount) }
    return ('{0:F0}' -f [math]::Round($Amount, 0, [MidpointRounding]::AwayFromZero))
}

$weighted = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
}
if ($probability -ne 1) { throw 'Probabilities do not sum to one' }

'Weighted value at model precision from the final outcome table: {0}; report value: {1}' -f $weighted, (Format-ShareValue $weighted)
foreach ($segment in $segments) {
    '{0}: revenue share {1:P1}, growth {2:P1}' -f $segment.Name, ([decimal]$segment.Latest / $latestRevenue), ([decimal]$segment.Latest / [decimal]$segment.Prior - 1)
}
foreach ($row in $sourceValues) {
    '{0}: {1} | {2} | {3} | {4} | {5}' -f $row.Name, (Format-ShareValue $row.After), (Format-ShareValue $row.Minus100), (Format-ShareValue $row.Plus100), (Format-ShareValue $row.NoBorrow), (Format-ShareValue $row.Freeze)
}
