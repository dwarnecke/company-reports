$ErrorActionPreference = 'Stop'
$subordinatedCoupon = [decimal]8.45
$residualEquitySpread = [decimal]3
$latestClose = [decimal]4.07
$source = Join-Path $PSScriptRoot '03-refute-validated-outcomes.json'
$outcomes = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath $source)
$weighted = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $weight = [decimal]$outcome.probability
    $weighted += $weight*[decimal]$outcome.fair_value
    $probability += $weight
}
if ($probability -ne 1 -or [math]::Round($weighted,2) -ne [decimal]10.25) { throw 'Outcome values failed to reconcile.' }
$marketRate = [math]::Round(($subordinatedCoupon+$residualEquitySpread)*2,0)/2
if ($marketRate -ne [decimal]11.5) { throw 'Market rate rounding failed.' }
function Format-ShareValue([decimal]$value) {
    if ($value -lt 5) { return '{0:0.00}' -f $value }
    return '{0:0}' -f [math]::Round($value,0,[MidpointRounding]::AwayFromZero)
}
if ((Format-ShareValue 6.50) -ne '7' -or (Format-ShareValue 3.923) -ne '3.92') { throw 'Known rounding check failed.' }
'Weighted per share {0} shown as {1}, quote {2}, market rate {3}%' -f $weighted,(Format-ShareValue $weighted),(Format-ShareValue $latestClose),$marketRate
foreach ($outcome in $outcomes) { '{0} {1:P0} {2}' -f $outcome.name,[decimal]$outcome.probability,(Format-ShareValue ([decimal]$outcome.fair_value)) }
