$ErrorActionPreference = 'Stop'

$segmentInputs = @(
    @{ Name = 'Agents and Infra'; Revenue = 268.127d; Prior = 218.783d; OperatingIncome = 136.365d }
    @{ Name = 'Devices and Consumer'; Revenue = 63.712d; Prior = 62.941d; OperatingIncome = 18.872d }
)
$totalRevenue = 331.839d
$closingPrice = 450.00d
$outcomesPath = Join-Path $PSScriptRoot '03-refute-outcomes.json'

$knownResult = 12.5d * 0.4d + 20d * 0.6d
if ($knownResult -ne 17d) { throw 'The weighted-sum check failed.' }

$outcomes = Get-Content -LiteralPath $outcomesPath -Raw | ConvertFrom-Json
$weighted = 0d
$probabilities = 0d
$highest = 0d
foreach ($outcome in $outcomes) {
    $probabilities += [decimal]$outcome.probability
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    if ([decimal]$outcome.fair_value -gt $highest) {
        $highest = [decimal]$outcome.fair_value
    }
}
if ($probabilities -ne 1d) { throw 'Outcome probabilities do not total one.' }

$segments = foreach ($segment in $segmentInputs) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueShare = $segment.Revenue / $totalRevenue
        Growth = $segment.Revenue / $segment.Prior - 1d
        Margin = $segment.OperatingIncome / $segment.Revenue
    }
}
$segments | Format-Table
'Probability-weighted fair value: {0}' -f $weighted
'Regular-session close: {0}' -f $closingPrice
'Highest outcome: {0}' -f $highest
'Close above highest outcome: {0}' -f ($closingPrice -gt $highest)
