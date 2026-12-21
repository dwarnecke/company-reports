$ErrorActionPreference = 'Stop'

# USD millions as filed. Income for 2019 excludes the Elanco disposal.
# 2013, 2015, 2018, 2021, 2022 and 2025 Forms 10-K, operations and cash-flow statements.
$history = @(
    @{Year=2011; Revenue=24286.5; Pretax=5349.5; Other=179; Net=4347.7; Capex=672.0}
    @{Year=2012; Revenue=22603.4; Pretax=5408.2; Other=-674; Net=4088.6; Capex=905.4}
    @{Year=2013; Revenue=23113.1; Pretax=5889.3; Other=-518.9; Net=4684.8; Capex=1012.1}
    @{Year=2014; Revenue=19615.6; Pretax=3000.3; Other=-340.5; Net=2390.5; Capex=1162.6}
    @{Year=2015; Revenue=19958.7; Pretax=2790.0; Other=-100.6; Net=2408.4; Capex=1066.2}
    @{Year=2016; Revenue=21222.1; Pretax=3374.0; Other=-112.8; Net=2737.6; Capex=1037.0}
    @{Year=2017; Revenue=22871.3; Pretax=2197.4; Other=-300.5; Net=-204.1; Capex=1076.8}
    @{Year=2018; Revenue=24555.7; Pretax=3795.7; Other=-74.8; Net=3232.0; Capex=1210.6}
    @{Year=2019; Revenue=22319.5; Pretax=5265.9; Other=-291.6; Net=4637.9; Capex=1033.9}
    @{Year=2020; Revenue=24539.8; Pretax=7229.9; Other=-1171.9; Net=6193.7; Capex=1387.9}
    @{Year=2021; Revenue=28318.4; Pretax=6155.5; Other=201.6; Net=5581.7; Capex=1309.8}
    @{Year=2022; Revenue=28541.4; Pretax=6806.4; Other=320.9; Net=6244.8; Capex=1854.3}
    @{Year=2023; Revenue=34124; Pretax=6554; Other=-97; Net=5240; Capex=3448}
    @{Year=2024; Revenue=45043; Pretax=12680; Other=219; Net=10590; Capex=5058}
)
$windows = @(
    @{Peak=2011; Trough=2012; End=2013}
    @{Peak=2013; Trough=2014; MarginLow=2015; End=2020}
    @{Peak=2016; Trough=2017; End=2019}
    @{Peak=2020; Trough=2021; End=2022}
    @{Peak=2022; Trough=2023; End=2024}
)

foreach ($p in $history) {
    $p.Ebit = $p.Pretax + $p.Other
    $p.Margin = $p.Ebit / $p.Revenue
}
Write-Output '| Year | Revenue, $m | Operating income, $m (D) | Margin (D) | Net income, $m | Cash PP&E, $m |'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach ($p in $history | Where-Object { $_.Year -lt 2023 }) {
    $capex = if ($p.ContainsKey('Capex')) { '{0:N0}' -f $p.Capex } else { '-' }
    Write-Output ('| {0} | {1:N0} | {2:N0} | {3:P1} | {4:N0} | {5} |' -f $p.Year,$p.Revenue,$p.Ebit,$p.Margin,$p.Net,$capex)
}

Write-Output ''
foreach ($w in $windows) {
    $peak = $history | Where-Object { $_.Year -eq $w.Peak }
    $trough = $history | Where-Object { $_.Year -eq $w.Trough }
    $marginLowYear = if ($w.ContainsKey('MarginLow')) { $w.MarginLow } else { $w.Trough }
    $marginLow = $history | Where-Object { $_.Year -eq $marginLowYear }
    $average = ($history | Where-Object { $_.Year -ge $w.Peak -and $_.Year -le $w.End } | ForEach-Object { $_.Margin } | Measure-Object -Average).Average
    Write-Output ('{0}-{1}: sales growth {2:P1}; operating margin {3:P1} -> {4:P1}; lowest {5:P1}; average through {6}: {7:P1}; drop {8:N1} points' -f $w.Peak,$w.Trough,($trough.Revenue / $peak.Revenue - 1),$peak.Margin,$trough.Margin,$marginLow.Margin,$w.End,$average,(100 * ($peak.Margin - $marginLow.Margin)))
}
