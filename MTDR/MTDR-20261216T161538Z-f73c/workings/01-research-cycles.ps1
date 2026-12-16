$ErrorActionPreference = 'Stop'

# Input columns: year, US oil thousand b/d, crude first-purchase USD/bbl,
# dry gas million cubic feet, Henry Hub USD/MMBtu, WTI USD/bbl, commercial
# crude stocks million bbl, US refinery use percent, Matador revenue and EBIT USDm.
# EIA annual series MCRFPUS2, F000000__3, N9070US2, RNGWHHD, RWTC,
# MCESTUS1 and MOPUEUS2, and Matador Forms 10-K for 2016, 2020, 2022 and 2025.
$inputs = @(
    @(2014,8781,87.39,25889605,4.37,93.17,360.865,90.4,432.249,180.331),
    @(2015,9433,44.39,27065460,2.62,48.66,449.220,91.0,318.033,-806.662),
    @(2016,8859,38.29,26592115,2.52,43.29,484.622,89.7,264.422,-177.167),
    @(2017,9374,48.05,27340583,2.99,50.80,421.646,91.1,544.276,160.841),
    @(2018,10972,61.40,30774274,3.15,65.23,442.501,93.1,899.599,363.271),
    @(2019,12335,55.59,33899021,2.56,56.99,432.772,90.4,983.670,235.480),
    @(2020,11349,36.86,33811129,2.03,39.16,485.471,78.9,862.126,-521.499),
    @(2021,11324,65.84,34529276,3.89,68.13,421.184,86.6,1662.981,793.076),
    @(2022,12026,93.97,36254942,6.45,94.90,430.102,91.8,3058.025,1759.270),
    @(2023,12972,76.10,37652438,2.53,77.58,426.491,90.4,2806.785,1209.322),
    @(2024,13267,74.52,37709911,2.19,76.63,413.380,90.5,3504.981,1434.698),
    @(2025,13662,63.41,39549942,3.52,65.39,411.171,92.0,3696.277,1226.542)
)
$cycles = @(@(2014,2016),@(2018,2020),@(2022,2024))
# BLS Industry Productivity, NAICS 211 nominal sectoral output, USD billions.
$sectorOutput = @{2014=396.337468;2015=225.760219;2016=193.283388;2017=248.740310;2018=346.041595;2019=340.121178;2020=224.643696;2021=412.319365;2022=657.106127;2023=459.949439;2024=448.628928;2025=461.624373}

# Fixed conversion of 1 MMBtu per Mcf for a comparable revenue proxy.
if (([decimal]1 * [decimal]365 * [decimal]100 / 1000000) -ne [decimal]0.0365) { throw 'Oil sales units check failed.' }
$rows = foreach ($line in $inputs) {
    $year = [int]$line[0]
    $days = ([datetime]::new($year+1,1,1)-[datetime]::new($year,1,1)).Days
    $oilSales = [decimal]$line[1] * [decimal]$line[2] * [decimal]$days / 1000000
    $gasSales = [decimal]$line[3] * [decimal]$line[4] / 1000000
    [pscustomobject]@{ Year=$year; Oil=[decimal]$line[1]; Gas=[decimal]$line[3]; Stocks=[decimal]$line[6]; Refinery=[decimal]$line[7]; SectorOutput=[decimal]$sectorOutput[$year]; Proxy=$oilSales+$gasSales; Revenue=[decimal]$line[8]; OperatingIncome=[decimal]$line[9] }
}
$rows | Format-Table -AutoSize
foreach ($cycle in $cycles) {
    $peak = $rows | Where-Object Year -eq $cycle[0]
    $trough = $rows | Where-Object Year -eq $cycle[1]
    $recovery = $rows | Where-Object { $_.Year -gt $trough.Year -and $_.SectorOutput -ge $peak.SectorOutput } | Select-Object -First 1
    $operating = [decimal]0
    $revenue = [decimal]0
    foreach ($row in ($rows | Where-Object { $_.Year -ge $peak.Year -and $_.Year -le $trough.Year })) {
        $operating += $row.OperatingIncome
        $revenue += $row.Revenue
    }
    '{0}-{1}: BLS sector output $bn {2:F1} to {3:F1} ({4:P1}); MTDR margin {5:P1} to {6:P1}, cycle-weighted {7:P1}; first recovery year {8}' -f $peak.Year,$trough.Year,$peak.SectorOutput,$trough.SectorOutput,($trough.SectorOutput/$peak.SectorOutput-1),($peak.OperatingIncome/$peak.Revenue),($trough.OperatingIncome/$trough.Revenue),($operating/$revenue),$recovery.Year
}
