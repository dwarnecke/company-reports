# USD millions from CAT annual Reports and exhibits. 2012 through 2017 and 2018 through 2022.
# Rows are revenue, operating profit, common profit, D&A, plant capex, lease capex, SBC, investment/acquisitions and the eight signed cash flow changes.
$history = [ordered]@{
    '2012' = @(65875,8573,5681,2813,3350,1726,245,618,@(-15,-1149,-1868,126,-490,83,252,-679))
    '2013' = @(55656,5628,3789,3087,2522,1924,231,195,@(835,2658,134,-108,-279,-301,-49,-71))
    '2014' = @(55184,3314,2452,3163,1539,1840,254,30,@(163,101,222,-10,901,-593,-139,-359))
    '2015' = @(47011,3785,2512,3046,1388,1873,283,400,@(764,2274,-1165,-199,-389,-501,143,-146))
    '2016' = @(38537,498,-67,3034,1109,1819,218,191,@(829,1109,-200,-201,-708,-37,224,-388))
    '2017' = @(45462,4406,754,2877,898,1438,206,59,@(-1151,-1295,1478,175,1187,-69,-192,-327))
    '2018' = @(54722,8293,6147,2766,1276,1640,197,392,@(-1619,-1579,709,101,-162,-183,41,-1385))
    '2019' = @(53800,8290,6093,2577,1056,1613,205,47,@(171,274,-1025,172,-757,-10,-93,-1662))
    '2020' = @(41748,4553,2998,2432,978,1137,202,111,@(1442,-34,98,-366,-544,-126,-201,-686))
    '2021' = @(50971,6878,6489,2352,1093,1379,200,490,@(-1259,-2586,2041,196,1107,34,-97,-83))
    '2022' = @(59427,7904,6705,2219,1296,1303,193,88,@(-220,-2589,798,317,90,768,-210,-754))
    '2023' = @(67060,12966)
    '2024' = @(64809,13072)
    '2025' = @(67589,11151)
}
$windows = @(
    @{ Name = '2012 to 2016'; Years = 2012..2016; IndustryRevenuePeak = [decimal]186; IndustryRevenueTrough = [decimal]134; UnitPricePeak = [decimal]208.4; UnitPriceTrough = [decimal]219.4 },
    @{ Name = '2018 to 2020'; Years = 2018..2020; IndustryRevenuePeak = [decimal]202.7; IndustryRevenueTrough = [decimal]191.5; UnitPricePeak = [decimal]228.9; UnitPriceTrough = [decimal]236.8 },
    @{ Name = '2023 to 2025'; Years = 2023..2025; IndustryRevenuePeak = [decimal]237.6; IndustryRevenueTrough = [decimal]246.6; UnitPricePeak = [decimal]304.493; UnitPriceTrough = [decimal]323.988 }
)
$history.GetEnumerator() | Where-Object { $_.Value.Count -gt 2 } | ForEach-Object {
    $line = $_.Value
    [decimal]$wc = 0
    foreach ($value in $line[8]) { $wc -= [decimal]$value }
    [pscustomobject]@{
        Year = $_.Key
        Revenue = $line[0]
        OperatingProfit = $line[1]
        NetIncome = $line[2]
        DA = $line[3]
        PlantCapex = $line[4]
        LeaseCapex = $line[5]
        GrossCapex = [decimal]$line[4] + [decimal]$line[5]
        WorkingCapitalInvestment = $wc
        SBC = $line[6]
        InvestmentsAndAcquisitions = $line[7]
    }
} | Format-Table -AutoSize
foreach ($window in $windows) {
    [decimal[]]$margins = @(foreach ($yr in $window.Years) {
        $line = $history[[string]$yr]
        100 * [decimal]$line[1] / [decimal]$line[0]
    })
    [decimal]$sum = 0
    foreach ($margin in $margins) { $sum += $margin }
    [pscustomobject]@{
        Episode = $window.Name
        FirstMargin = [decimal]::Round($margins[0], 2)
        FinalMargin = [decimal]::Round($margins[-1], 2)
        AverageAnnualMargin = [decimal]::Round($sum / $margins.Count, 2)
        IndustryNominalRevenueChange = [decimal]::Round(100 * ($window.IndustryRevenueTrough / $window.IndustryRevenuePeak - 1), 2)
        USProducerPriceChange = [decimal]::Round(100 * ($window.UnitPriceTrough / $window.UnitPricePeak - 1), 2)
    }
}

# Use the original peak through the first year that recovers both nominal CAT sales and operating margin.
foreach ($years in @(@(2012, 2023), @(2018, 2023))) {
    [decimal]$cumulativeMargin = 0
    foreach ($year in ($years[0]..$years[1])) {
        $data = $history[[string]$year]
        $cumulativeMargin += [decimal]$data[1] / [decimal]$data[0]
    }
    [pscustomobject]@{
        PeakYear = $years[0]
        RecoveryYear = $years[1]
        AverageAnnualMarginPct = [decimal]::Round(100 * $cumulativeMargin / ($years[1] - $years[0] + 1), 2)
    } | Format-List
}
