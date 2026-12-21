$ErrorActionPreference = 'Stop'

# Recent observed after-tax operating returns, used as a business-specific
# anchor for the market-rate judgment. The midpoint is rounded to 0.5%.
$lastFullYearReturn = [decimal]0.0992
$trailingReturn = [decimal]0.1218
$perHalfPoint = [decimal]0.005
$marketRate = [decimal]::Round((($lastFullYearReturn + $trailingReturn)/2)/$perHalfPoint,0,[MidpointRounding]::AwayFromZero)*$perHalfPoint
if ($marketRate -ne [decimal]0.11) { throw 'Market-rate check failed.' }
'Market return estimate, determined before retrieving the quote: {0:P1}' -f $marketRate
