$ErrorActionPreference = 'Stop'
# Market return judgment for Alphabet fixed before retrieving the closing quote.
[decimal]$marketReturn = '.100'
[decimal]$known = '.40' 
if ($known * 100 -ne 40) { throw 'Decimal check failed' }
$expected = @(274.91,189.70,160.46,64.08,168.81,0)
$weights = @(.40,.30,.15,.10,.04,.01)
[decimal]$weighted = 0
[decimal]$totalWeight = 0
for ($i=0;$i -lt $weights.Count;$i++) {
    $weighted += [decimal]$weights[$i] * [decimal]$expected[$i]
    $totalWeight += [decimal]$weights[$i]
}
if ($totalWeight -ne 1 -or [decimal]::Round($weighted,2) -ne [decimal]'204.10') { throw 'Reviewed value does not reconcile' }
$businesses = @(
    [pscustomobject]@{ Segment='Google Services'; Latest=342.721; Prior=304.930; EBIT=139.404 }
    [pscustomobject]@{ Segment='Google Cloud'; Latest=58.705; Prior=43.229; EBIT=13.910 }
    [pscustomobject]@{ Segment='Other Bets'; Latest=1.537; Prior=1.648; EBIT=-7.515 }
)
[decimal]$consolidated = '402.836'
foreach ($business in $businesses) {
    $rev = [decimal]$business.Latest
    [pscustomobject]@{
        Segment=$business.Segment
        RevenueShare=100*$rev/$consolidated
        Growth=100*($rev/[decimal]$business.Prior-1)
        Margin=100*[decimal]$business.EBIT/$rev
    }
}
"Market return $marketReturn. Unrounded weighted value on reviewed table $weighted."
# Closing price observed after the market return was set.
[decimal]$closingQuote = '295.16'
function Whole-Dollar([decimal]$value) {
    [decimal]::Round($value,0,[MidpointRounding]::AwayFromZero)
}
if ($closingQuote -le (($expected | Measure-Object -Maximum).Maximum)) { throw 'Quote position must be restated' }
"Closing price rounded $(Whole-Dollar $closingQuote). Weighted fair value rounded $(Whole-Dollar $weighted)."
$reviewedSensitivities = Import-Csv ./04-refute-sensitivities.csv
foreach ($case in $reviewedSensitivities) {
    $roundedSensitivities = foreach ($name in 'Minus100','Plus100','NoNewBorrowing','Freeze') {
        Whole-Dollar ([decimal]$case.$name)
    }
    $case.ID + ' ' + ($roundedSensitivities -join ' ')
}
