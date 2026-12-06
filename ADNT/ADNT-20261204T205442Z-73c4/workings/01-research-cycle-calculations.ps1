$ErrorActionPreference = 'Stop'

# Market observations. World production in millions. U.S. shipments in USD billions.
[decimal]$global2007 = 73.3
[decimal]$global2009 = 61.8
[decimal]$global2017 = 97.3
[decimal]$global2019 = 91.8
[decimal]$global2020 = 77.6
[decimal]$shipments2007 = 204.953604
[decimal]$shipments2009 = 133.969704
[decimal]$shipments2018 = 271.821050
[decimal]$shipments2019 = 263.879852
[decimal]$shipments2020 = 228.703987
[decimal[]]$learSeatSales = 12.2, 10.7, 7.8
[decimal[]]$learSeatMargins = 6.2, 3.6, 3.0
[decimal]$lear2007SeatCapex = 114.9
[decimal]$lear2009PredecessorSeatCapex = 46.5
[decimal]$lear2009SuccessorSeatCapex = 19.0
[decimal]$adient2019Capex = 468
[decimal]$adient2020Capex = 326
[decimal]$adient2022Capex = 227
[decimal[]]$adientRecentEbit = 523, 343, 115, 375
[decimal[]]$adientRecentRevenue = 15395, 14688, 14535, 15168

function Get-ChangePercent([decimal]$StartingValue, [decimal]$EndingValue) {
    [decimal]100 * ($EndingValue / $StartingValue - [decimal]1)
}

if ((Get-ChangePercent 16 12) -ne [decimal]-25) { throw 'Known percentage check failed.' }
[decimal]$learWeightedMargin = 0
[decimal]$learTotal = 0
for ($i = 0; $i -lt $learSeatSales.Count; $i++) {
    $learWeightedMargin += $learSeatSales[$i] * $learSeatMargins[$i]
    $learTotal += $learSeatSales[$i]
}
[decimal]$recentEbit = 0
[decimal]$recentRevenue = 0
for ($i = 0; $i -lt $adientRecentEbit.Count; $i++) {
    $recentEbit += $adientRecentEbit[$i]
    $recentRevenue += $adientRecentRevenue[$i]
}
[pscustomobject]@{
    GlobalProduction2007To2009Pct = Get-ChangePercent $global2007 $global2009
    GlobalProduction2017To2020Pct = Get-ChangePercent $global2017 $global2020
    GlobalProduction2019To2020Pct = Get-ChangePercent $global2019 $global2020
    USPartsShipments2007To2009Pct = Get-ChangePercent $shipments2007 $shipments2009
    USPartsShipments2018To2020Pct = Get-ChangePercent $shipments2018 $shipments2020
    USPartsShipments2019To2020Pct = Get-ChangePercent $shipments2019 $shipments2020
    LearSeatingWeightedMargin2007To2009Pct = $learWeightedMargin / $learTotal
    LearSeatingCapex2007To2009Pct = Get-ChangePercent $lear2007SeatCapex ($lear2009PredecessorSeatCapex + $lear2009SuccessorSeatCapex)
    AdientCapex2019To2020Pct = Get-ChangePercent $adient2019Capex $adient2020Capex
    AdientCapex2019To2022Pct = Get-ChangePercent $adient2019Capex $adient2022Capex
    AdientWeightedMargin2023To2026Pct = [decimal]100 * $recentEbit / $recentRevenue
} | Format-List
