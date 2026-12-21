# World Bank WITS / UN Comtrade HS 284690. Fixed basket: China, Malaysia, Japan, US.
# Receipts in USD millions, China volumes in kt; oxide prices in USD/kg.
$basket = [ordered]@{
    '2019' = [decimal[]]@(305.85242, 249.66896, 125.04395, 80.45151)
    '2020' = [decimal[]]@(246.80357, 238.67483, 130.70194, 114.59205)
    '2022' = [decimal[]]@(648.88648, 659.10905, 180.96897, 567.42722)
    '2024' = [decimal[]]@(377.00323, 367.12282, 154.80907, 254.30324)
}
$cycleInputs = @(
    @{Peak='2019'; Trough='2020'; PricePeak=45.8; PriceTrough=36; ChinaVolPeak=30.6366; ChinaVolTrough=21.9004; RevenuePeak=73.411; RevenueTrough=134.310; EBITPeak=-7.620; EBITTrough=-34.703}
    @{Peak='2022'; Trough='2024'; PricePeak=124; PriceTrough=55; ChinaVolPeak=30.5750; ChinaVolTrough=35.3048; RevenuePeak=527.510; RevenueTrough=203.855; EBITPeak=327.411; EBITTrough=-169.426}
)
function Get-Total([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}
function Get-Change([decimal]$Before, [decimal]$After) {
    $After / $Before - [decimal]1
}
if ((Get-Change 100 80) -ne [decimal](-0.2)) { throw 'Change calculation check failed' }
foreach ($cycle in $cycleInputs) {
    $peak = Get-Total $basket[$cycle.Peak]
    $trough = Get-Total $basket[$cycle.Trough]
    $tradeChange = Get-Change $peak $trough
    $chinaTradeChange = Get-Change $basket[$cycle.Peak][0] $basket[$cycle.Trough][0]
    $priceChange = Get-Change $cycle.PricePeak $cycle.PriceTrough
    $volumeChange = Get-Change $cycle.ChinaVolPeak $cycle.ChinaVolTrough
    $marginPeak = [decimal]$cycle.EBITPeak / [decimal]$cycle.RevenuePeak
    $marginTrough = [decimal]$cycle.EBITTrough / [decimal]$cycle.RevenueTrough
    '{0}-{1}: basket {2:F3} to {3:F3} ({4:P1}); China export value {5:P1}; China volume {6:P1}; price {7:P1}; MP EBIT margins {8:P1} and {9:P1}' -f $cycle.Peak,$cycle.Trough,$peak,$trough,$tradeChange,$chinaTradeChange,$volumeChange,$priceChange,$marginPeak,$marginTrough
}
