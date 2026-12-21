$ErrorActionPreference = 'Stop'

# EIA annual Brent and rounded global liquids volumes. Volumes are rounded research inputs.
$cycles = @(
    @{ Peak=2014; Trough=2016; Price=@(98.97,43.64); Volume=@(93,96); Sales=@(394105,259488,218608); SalesTax=@(29342,22678,21090); Ebit=@(51916,22277,8422); TradeFactors=@(0.59,0.83) }
    @{ Peak=2018; Trough=2020; Price=@(71.34,41.96); Volume=@(100,92); Sales=@(279332,255583,178574); SalesTax=@(0,0,0); Ebit=@(31719,20886,-27725); TradeFactors=@(0.93,0.67) }
    @{ Peak=2022; Trough=2025; Price=@(100.93,69.14); Volume=@(100,103); Sales=@(398675,334697,339247,323905); SalesTax=@(0,0,0,0); Ebit=@(78551,53632,49869,41871); TradeFactors=@(0.89,0.93,0.91) }
)
function Get-Change([decimal]$start, [decimal]$end) { ($end / $start) - 1 }
if ((Get-Change 100 70) -ne [decimal]-0.30) { throw 'Change example failed.' }
'Check passed: 100 to 70 is a 30% decline.'
foreach ($cycle in $cycles) {
    $pricePeak = [decimal]$cycle.Price[0]
    $priceTrough = [decimal]$cycle.Price[1]
    $volumePeak = [decimal]$cycle.Volume[0]
    $volumeTrough = [decimal]$cycle.Volume[1]
    $last = $cycle.Sales.Count - 1
    $margins = for ($i = 0; $i -le $last; $i++) {
        [decimal]$cycle.Ebit[$i] / ([decimal]$cycle.Sales[$i] - [decimal]$cycle.SalesTax[$i])
    }
    $sum = [decimal]0
    foreach ($margin in $margins) { $sum += $margin }
    $tradeIndex = [decimal]1
    foreach ($factor in $cycle.TradeFactors) { $tradeIndex *= [decimal]$factor }
    '{0}-{1}: Brent {2:P1}; oil-value proxy {3:P1}; WTO fuel exports {4:P1}; XOM margin {5:P2} to {6:P2}, average {7:P2}.' -f $cycle.Peak, $cycle.Trough, (Get-Change $pricePeak $priceTrough), (Get-Change ($pricePeak * $volumePeak) ($priceTrough * $volumeTrough)), ($tradeIndex - 1), $margins[0], $margins[$last], ($sum / $margins.Count)
}
