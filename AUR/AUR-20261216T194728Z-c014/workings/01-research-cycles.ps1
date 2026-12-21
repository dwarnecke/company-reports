$ErrorActionPreference = 'Stop'
# Cass Shipments Index monthly observations from FRED FRGSHPUSM649NCIS, read December 16, 2026.
$shipments = [ordered]@{
    '2018' = [decimal[]]@(1.13100,1.19800,1.20900,1.23400,1.30700,1.24700,1.24500,1.22700,1.24100,1.22400,1.16200,1.14200)
    '2019' = [decimal[]]@(1.12800,1.17300,1.19700,1.19400,1.22800,1.18100,1.17100,1.19000,1.19900,1.15200,1.12400,1.05200)
    '2020' = [decimal[]]@(1.02200,1.08500,1.08700,0.92300,0.93800,0.97100,1.01800,1.09900,1.17700,1.18000,1.15400,1.12200)
    '2021' = [decimal[]]@(1.11000,1.13000,1.19600,1.17800,1.26900,1.23100,1.17700,1.23400,1.18400,1.18900,1.20600,1.20800)
    '2022' = [decimal[]]@(1.07800,1.17100,1.20300,1.17200,1.23500,1.20300,1.23200,1.27800,1.24100,1.22400,1.20100,1.16100)
    '2023' = [decimal[]]@(1.12400,1.16700,1.15500,1.14400,1.16600,1.14700,1.12200,1.14300,1.16300,1.10800,1.09400,1.07700)
    '2024' = [decimal[]]@(1.03900,1.11500,1.11300,1.09800,1.09800,1.07800,1.11000,1.12100,1.10200,1.08100,1.08600,1.00700)
    '2025' = [decimal[]]@(0.95400,1.05400,1.05400,1.05800,1.05400,1.05200,1.03300,1.01700,1.04200,0.99700,1.00382,0.93191)
}
$aies2019 = [decimal]314.044208
$aies2020 = [decimal]308.130970
$aies2022 = [decimal]423.270958
$aies2024 = [decimal]402.827246
$ata2023 = [decimal]987
$ata2024 = [decimal]906
$ata2025 = [decimal]936.4
$q22019 = [decimal]81.244
$q22020 = [decimal]72.798
$q22022 = [decimal]119.450
$q22023 = [decimal]104.338
$q22026 = [decimal]116.651
$cass2023LinehaulChange = [decimal]-0.10
$cass2024LinehaulChange = [decimal]-0.034
$wernerTruckloadRatios = [decimal[]]@(84.9,90.9,95.5,98.0)
$wernerCapex2019 = [decimal]283.9
$wernerCapex2020 = [decimal]266.2
$wernerCapex2024 = [decimal]234.9
$wernerCapex2025 = [decimal]162.7
$legacyCensus2008 = [decimal]269.618
$legacyCensus2009 = [decimal]219.993
$legacyCensus2015 = [decimal]329.406
$legacyCensus2016 = [decimal]328.427
$longDistance2008 = [decimal]86.540
$longDistance2009 = [decimal]70.551

function Get-ChangePercent([decimal]$initial,[decimal]$final) {
    return [decimal]::Round((($final / $initial) - 1) * 100, 2)
}

if ((Get-ChangePercent 80 60) -ne -25) { throw 'Known percentage change check failed.' }
$averages = @{}
foreach ($year in $shipments.Keys) {
    $sum = [decimal]0
    foreach ($observation in $shipments[$year]) { $sum += $observation }
    if ($shipments[$year].Count -ne 12) { throw "Incomplete observation year $year." }
    $averages[$year] = $sum / 12
}
$ratioSum = [decimal]0
foreach ($ratio in $wernerTruckloadRatios) { $ratioSum += $ratio }
[pscustomobject]@{
    AnnualCensus2019to2020 = Get-ChangePercent $aies2019 $aies2020
    AnnualCensus2022to2024 = Get-ChangePercent $aies2022 $aies2024
    AnnualATA2023to2024 = Get-ChangePercent $ata2023 $ata2024
    AnnualATA2024to2025 = Get-ChangePercent $ata2024 $ata2025
    Q2Census2019to2020 = Get-ChangePercent $q22019 $q22020
    Q2Census2022to2023 = Get-ChangePercent $q22022 $q22023
    Q2Census2022to2026 = Get-ChangePercent $q22022 $q22026
    AnnualCassShipments2018to2020 = Get-ChangePercent $averages['2018'] $averages['2020']
    AnnualCassShipments2022to2025 = Get-ChangePercent $averages['2022'] $averages['2025']
    AnnualCassLinehaul2022to2024 = Get-ChangePercent 1 ((1 + $cass2023LinehaulChange) * (1 + $cass2024LinehaulChange))
    WernerAverageAdjustedTruckloadMargin2022to2025 = 100 - $ratioSum / $wernerTruckloadRatios.Count
    WernerCapex2019to2020 = Get-ChangePercent $wernerCapex2019 $wernerCapex2020
    WernerCapex2024to2025 = Get-ChangePercent $wernerCapex2024 $wernerCapex2025
    LegacyCensus2008to2009 = Get-ChangePercent $legacyCensus2008 $legacyCensus2009
    LegacyCensus2015to2016 = Get-ChangePercent $legacyCensus2015 $legacyCensus2016
    LongDistanceCensus2008to2009 = Get-ChangePercent $longDistance2008 $longDistance2009
} | Format-List
$averages.GetEnumerator() | Sort-Object Name | Format-Table -AutoSize
