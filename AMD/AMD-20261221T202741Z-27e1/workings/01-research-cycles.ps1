# USD millions. AMD 2015, 2017, 2020, 2023, 2025 Forms 10-K and September 2026 10-Q.
# Operating cash flow and capex use continuing operations where separately reported.
$AnnualHistory = @(
    @(2014,5506,-155,-403,95),@(2015,3991,-481,-660,96),@(2016,4272,-372,-497,77),
    @(2017,5329,204,43,113),@(2018,6475,451,337,163),@(2019,6731,631,341,217),
    @(2020,9763,1369,2490,294),@(2021,16434,3648,3162,301),@(2022,23601,1264,1320,450),
    @(2023,22680,401,854,546),@(2024,25785,1900,1641,636),@(2025,34639,3694,4335,974)
)
$Windows = @(
    @{ Name='AMD competitive downturn'; Years=2014..2018 },
    @{ Name='Industry 2018-19 contraction and recovery'; Years=2018..2021 },
    @{ Name='Industry 2022-23 contraction and recovery'; Years=2022..2024 },
    @{ Name='Embedded destocking, consolidated'; Years=2023..2025 },
    @{ Name='AMD margin high-water sensitivity'; Years=2021..2026 }
)
$Ttm = @(2026,45436,8050,7619,2067)
$IndustryInput = @(@(468.8,412.0),@(574.1,526.9)) # SIA/WSTS, USD billions
$EmbeddedInput = @(5321,3454,2628,1243,3557,1421)
$ClientInput = @(6201,4651,1190,-46) # AMD FY23 10-K segment results, peak 2022 then 2023

$History = @($AnnualHistory) + ,$Ttm
$Lines = @('| AMD financial history, US$ million | Revenue | EBIT | EBIT margin (D) | Net income | Capex |','|---|---:|---:|---:|---:|---:|')
foreach ($row in $History) {
    $year = if ($row[0] -eq 2026) { 'TTM Sep 2026' } else { $row[0] }
    $Lines += '| {0} | {1:N0} | {2:N0} | {3:P1} | {4:N0} | {5:N0} |' -f $year,$row[1],$row[2],($row[2]/$row[1]),$row[3],$row[4]
}
$Lines | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '01-research-cycle-financials.md')
$Lines
foreach ($window in $Windows) {
    $margins = foreach ($row in $History) { if ($row[0] -in $window.Years) { $row[2]/$row[1] } }
    '{0}: mean AMD operating margin {1:P2}' -f $window.Name,($margins | Measure-Object -Average).Average
}
foreach ($pair in $IndustryInput) { 'Industry sales change {0:P1}' -f ($pair[1]/$pair[0]-1) }
'AMD Embedded sales change {0:P1}, operating margins {1:P1} to {2:P1}' -f ($EmbeddedInput[1]/$EmbeddedInput[0]-1),($EmbeddedInput[2]/$EmbeddedInput[0]),($EmbeddedInput[3]/$EmbeddedInput[1])
'AMD Embedded three-year mean operating margin {0:P1}' -f ((($EmbeddedInput[2]/$EmbeddedInput[0])+($EmbeddedInput[5]/$EmbeddedInput[4])+($EmbeddedInput[3]/$EmbeddedInput[1]))/3)
'AMD 2014 to 2015 revenue change {0:P1}' -f ($AnnualHistory[1][1]/$AnnualHistory[0][1]-1)
'AMD Client sales change {0:P1}, operating margins {1:P1} to {2:P1}' -f ($ClientInput[1]/$ClientInput[0]-1),($ClientInput[2]/$ClientInput[0]),($ClientInput[3]/$ClientInput[1])
