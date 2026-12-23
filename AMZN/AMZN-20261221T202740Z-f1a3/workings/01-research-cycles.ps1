$ErrorActionPreference = 'Stop'

# USD millions. Amazon annual 10-Ks (2012/2014/2016/2018/2021/2023). Historical
# cash capex as defined in each period's FCF reconciliation. 2026 from latest 10-Q.
# Year, sales, operating income, net income, operating cash flow, net cash capex.
$history = @{
    2010=@(34204,1406,1152,3495,979); 2011=@(48077,862,631,3903,1811)
    2012=@(61093,676,-39,4180,3785); 2013=@(74452,745,274,5475,3444)
    2014=@(88988,178,-241,6842,4893); 2015=@(107006,2233,596,11920,4589)
    2016=@(135987,4186,2371,17203,6737); 2017=@(177866,4106,3033,18365,10058)
    2018=@(232887,12421,10073,30723,11323); 2019=@(280522,14541,11588,38514,12689)
    2020=@(386064,22899,21331,66064,35044); 2021=@(469822,24879,33364,46327,55396)
    2022=@(513983,12248,-2722,46752,58321); 2023=@(574785,36852,30425,84946,48133)
}
# US Census AIES via FRED AIES44RCTUS, in USD billions. Census QFR annual
# seasonally adjusted retail corporation sales and net income are quarterly sums.
$retailAies = @{2010=3742.372; 2014=4555.159; 2016=4759.153; 2017=4949.604; 2021=6447.091435; 2022=6974.691329}
$retailQfr = @{
    2016=@(@(689952,696224,704290,712790),@(20150,22807,22839,28408))
    2017=@(@(717623,719980,732773,745975),@(18744,22035,18110,29797))
    2021=@(@(922704,943316,947835,971827),@(48225,71034,46106,58602))
    2022=@(@(999288,1005879,999780,989742),@(34907,42413,20979,29787))
}
$realRetailPeak = 229244; $realRetailEnd2022 = 216946  # FRED RRSFS: Apr and Dec 2022.
$aws2021 = @(62202,18532); $aws2022 = @(80096,22841); $aws2023 = @(90757,24631); $aws2024 = @(107556,39834)
$inventory = @(32640,34405,33318,38325,42632) # FY21/22/23/25 and Sep 26, in USD millions.
$latest = @{AwsSales=161382; AwsEbit=61020; Sales=797455; Ebit=104366; PriorSegmentCapex=64808; NowSegmentCapex=147236}

function Get-Margin($year) { $history[$year][1] / $history[$year][0] }
function Get-MeanMargin($start, $end) { (($start..$end | ForEach-Object { Get-Margin $_ }) | Measure-Object -Average).Average }
$table = @(
    '| Fiscal year | Revenue, USD bn | Operating income, USD bn | Net income, USD bn | Operating cash flow, USD bn | Net cash capex, USD bn | EBIT margin |'
    '|---|---:|---:|---:|---:|---:|---:|'
)
foreach ($year in ($history.Keys | Sort-Object)) {
    $r = $history[$year]
    $table += ('| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:P2} |' -f $year, ($r[0]/1000), ($r[1]/1000), ($r[2]/1000), ($r[3]/1000), ($r[4]/1000), (Get-Margin $year))
}
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-cycle-history.md') -Encoding UTF8
$table
foreach ($year in ($retailQfr.Keys | Sort-Object)) {
    $sales = ($retailQfr[$year][0] | Measure-Object -Sum).Sum
    $income = ($retailQfr[$year][1] | Measure-Object -Sum).Sum
    'Retail QFR {0}: {1:N0} sales, {2:P2} net margin' -f $year, $sales, ($income/$sales)
}
'Retail AIES endpoint growth 2010-14, 2016-17, 2021-22: {0:P1}, {1:P1}, {2:P1}' -f ($retailAies[2014]/$retailAies[2010]-1), ($retailAies[2017]/$retailAies[2016]-1), ($retailAies[2022]/$retailAies[2021]-1)
'Average EBIT margin 2010-18, 2016-18, 2021-23: {0:P2}, {1:P2}, {2:P2}' -f (Get-MeanMargin 2010 2018), (Get-MeanMargin 2016 2018), (Get-MeanMargin 2021 2023)
'Peak-to-trough drops in the same order: {0:P2}, {1:P2}, {2:P2}' -f ((Get-Margin 2010)-(Get-Margin 2014)), ((Get-Margin 2016)-(Get-Margin 2017)), ((Get-Margin 2021)-(Get-Margin 2022))
'AWS margins FY21/22/23/24 and latest TTM: {0:P2}, {1:P2}, {2:P2}, {3:P2}, {4:P2}' -f ($aws2021[1]/$aws2021[0]), ($aws2022[1]/$aws2022[0]), ($aws2023[1]/$aws2023[0]), ($aws2024[1]/$aws2024[0]), ($latest.AwsEbit/$latest.AwsSales)
'Stores margin FY21/22 and TTM: {0:P2}, {1:P2}, {2:P2}' -f (($history[2021][1]-$aws2021[1])/($history[2021][0]-$aws2021[0])), (($history[2022][1]-$aws2022[1])/($history[2022][0]-$aws2022[0])), (($latest.Ebit-$latest.AwsEbit)/($latest.Sales-$latest.AwsSales))
'Real retail Apr to Dec 2022: {0:P1}. Inventory FY21-22 change: {1:P1}. AWS latest 9M net PP&E adds growth: {2:P1}.' -f ($realRetailEnd2022/$realRetailPeak-1), ($inventory[1]/$inventory[0]-1), ($latest.NowSegmentCapex/$latest.PriorSegmentCapex-1)
