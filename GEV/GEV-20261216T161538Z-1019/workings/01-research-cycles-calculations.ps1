$ErrorActionPreference = 'Stop'

# Source series: GE 2004/2018/2022 Forms 10-K, EIA, USITC, Berkeley Lab, Vestas.
$declines = @(
    @{ Label='GE Energy revenue, 2002 to 2004, rounded'; Peak=[decimal]23.6; Trough=[decimal]17.3 },
    @{ Label='GE heavy-duty units, 2002 to 2004'; Peak=323; Trough=122 },
    @{ Label='Broad U.S. turbine exports, lower-bound drawdown'; Peak=10; Trough=[decimal]6.7 },
    @{ Label='Global 30 MW+ orders vs low end of 2010-16 range'; Peak=45; Trough=29 },
    @{ Label='Global 30 MW+ orders vs high end of 2010-16 range'; Peak=56; Trough=29 },
    @{ Label='GE Power equipment sales, 2016 to 2018'; Peak=[decimal]17.4; Trough=[decimal]12.3 },
    @{ Label='U.S. wind project investment, 2020 to 2023, reported dollars'; Peak=[decimal]24.6; Trough=[decimal]10.8 },
    @{ Label='U.S. installed wind GW, 2020 to 2024'; Peak=[decimal]16.836; Trough=[decimal]5.1 },
    @{ Label='U.S. wind project investment, 2012 to 2013, reported dollars'; Peak=25; Trough=[decimal]1.8 },
    @{ Label='U.S. installed wind GW, 2012 to 2013'; Peak=[decimal]13.1; Trough=[decimal]1.087 }
)
$margins = @(
    @{Label='GE Energy, 2002-04'; Values=@(([decimal]6.3/23.6),([decimal]4.1/19.1),([decimal]2.8/17.3))},
    @{Label='GE Power, 2016-18'; Values=[decimal[]]@('0.117','0.056','-0.030')},
    @{Label='GE Renewable Energy, 2020-22'; Values=[decimal[]]@('-0.046','-0.051','-0.173')},
    @{Label='Vestas, 2012-13'; Values=[decimal[]]@('-0.097','0.017')}
)
$fy25EquipmentRevenue = [decimal]20934
$fy25EquipmentCost = [decimal]18759
$fy25ServiceRevenue = [decimal]17134
$fy25ServiceCost = [decimal]11774
$gridCycles = @(
    @{ Label='2008-10'; ShipmentsPeak=[decimal]7267894; ShipmentsTrough=5332144; PricePeak=[decimal]173.2; PriceTrough=[decimal]191.7 },
    @{ Label='2014-17'; ShipmentsPeak=[decimal]5817407; ShipmentsTrough=5162111; PricePeak=[decimal]190.4; PriceTrough=[decimal]183.8 },
    @{ Label='2019-20'; ShipmentsPeak=[decimal]6649481; ShipmentsTrough=6552799; PricePeak=[decimal]200.3; PriceTrough=[decimal]201.5 }
)

foreach ($period in $declines) {
    '{0}: {1:P1}' -f $period.Label,(1-[decimal]$period.Trough/[decimal]$period.Peak)
}
foreach ($period in $margins) {
    $sum = [decimal]0
    foreach ($margin in $period.Values) { $sum += $margin }
    '{0}: {1:P1}' -f $period.Label,($sum/$period.Values.Length)
}
foreach ($period in $gridCycles) {
    $nominalMultiple = $period.ShipmentsTrough / $period.ShipmentsPeak
    $priceMultiple = $period.PriceTrough / $period.PricePeak
    'Transformers {0}: nominal drawdown {1:P1}; December PPI-adjusted proxy {2:P1}' -f $period.Label,(1-$nominalMultiple),(1-$nominalMultiple/$priceMultiple)
}
'Global electricity network investment drawdown 2016-20: {0:P1}' -f (1-[decimal]306/348)
'Equipment and service gross margins: {0:P1}, {1:P1}' -f (1-$fy25EquipmentCost/$fy25EquipmentRevenue),(1-$fy25ServiceCost/$fy25ServiceRevenue)
'FY25 implied whole Power equipment revenue/GW: {0:N3} USD B; Wind equipment/GW: {1:N3} USD B' -f ([decimal]6.686/[decimal]15.3),([decimal]7.251/[decimal]6.9)
'Trench indicated 2028 EBITDA return before investment/tax: {0:P1}' -f ([decimal]1.9*[decimal]0.36/9)
'Electrification FY23-25 incremental EBITDA conversion: {0:P1}' -f (([decimal]1433-234)/(9642-6378))
