$ErrorActionPreference = 'Stop'

# Review outcome table, in order. USD per ordinary share.
$probabilities = [decimal[]]@(0.50,0.25,0.20,0.04,0.01)
$reviewedValues = [decimal[]]@(24.13,45.39,6.54,26.05,0.00)

# Market-rate judgment uses Repository Anchor's continuing investment economics.
[decimal]$returnOnNewCapital = 0.125
[decimal]$reinvestedShare = 0.24
[decimal]$marketRateIncrement = 0.005

# ChartExchange regular-session close, November 30, 2026, USD per share.
[decimal]$sessionClose = 116.90
$midpoint = [MidpointRounding]::AwayFromZero

function Weighted-Value([decimal[]]$Weights, [decimal[]]$Values) {
    if ($Weights.Count -ne $Values.Count) { throw 'Outcome counts differ' }
    [decimal]$value = 0
    [decimal]$weight = 0
    for ($i = 0; $i -lt $Weights.Count; $i++) {
        $value += $Weights[$i]*$Values[$i]
        $weight += $Weights[$i]
    }
    if ($weight -ne 1) { throw 'Weights must sum to one' }
    $value
}

function Report-Price([decimal]$Amount) {
    if ([math]::Abs($Amount) -lt 5) { return [decimal]::Round($Amount,2,$midpoint).ToString('F2') }
    [decimal]::Round($Amount,0,$midpoint).ToString('F0')
}

if ((Weighted-Value @(0.25,0.75) @(4,8)) -ne 7) { throw 'Known weighted value failed' }
$weighted = Weighted-Value $probabilities $reviewedValues
$marketBenchmark = $returnOnNewCapital*(1-$reinvestedShare)
$marketRate = [decimal]::Round($marketBenchmark/$marketRateIncrement,0,$midpoint)*$marketRateIncrement
$range = $reviewedValues | Measure-Object -Minimum -Maximum
if ($sessionClose -le $range.Maximum) { throw 'Close is not above the modeled range' }
'Analyst required market return: {0:0.0%}' -f $marketRate
'Weighted value: {0:F6}, printed {1}' -f $weighted,(Report-Price $weighted)
'Outcome values as printed: {0}' -f (($reviewedValues | ForEach-Object { Report-Price $_ }) -join ', ')
'Quote: {0:F2}, printed {1}, above the modeled range of {2} to {3}' -f `
    $sessionClose,(Report-Price $sessionClose),(Report-Price $range.Minimum),(Report-Price $range.Maximum)
