$ErrorActionPreference = 'Stop'
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$outcomes = Get-Content -Raw -LiteralPath $outcomePath | ConvertFrom-Json

if (121d / (1.10d * 1.10d) -ne 100d) { throw 'Decimal arithmetic check failed' }
$probability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probability -ne 1d) { throw 'Outcome probabilities differ from one' }
'Weighted USD per share {0:N4}; report display {1:N0}' -f $weightedValue,$weightedValue

$total = 10677d
$segments = @(
    @{ Name='Banking Solutions'; Latest=7285d; Prior=6892d }
    @{ Name='Capital Market Solutions'; Latest=3196d; Prior=2979d }
)
foreach ($segment in $segments) {
    '{0}: revenue share {1:P1}; growth {2:P1}' -f
        $segment.Name,($segment.Latest/$total),($segment.Latest/$segment.Prior-1)
}
