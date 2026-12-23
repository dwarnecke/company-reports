$ErrorActionPreference = 'Stop'

# USD millions. Historical inputs are filed amounts in thousands divided by 1,000
# or the filing's own rounded series where precision is unavailable.
# See report cycle sources by vintage. 2023 uses the 2025 10-K presentation.
$history = [ordered]@{
    '2007'=@(257.038,52.407); '2008'=@(302.495,47.401); '2009'=@(309.338,45.792)
    '2010'=@(326.6,46.0); '2011'=@(370.9,50.9); '2012'=@(447.419,19.435)
    '2013'=@(503.817,51.542); '2014'=@(564.421,46.364); '2015'=@(637.9,46.7)
    '2016'=@(731.642,68.224); '2017'=@(788.487,68.178); '2018'=@(848.606,59.417)
    '2019'=@(900.423,27.145); '2020'=@(913.219,37.243); '2021'=@(927.740,24.906)
    '2022'=@(1058.105,-28.485); '2023'=@(1107.080,46.353); '2024'=@(1154.624,-271.377)
    '2025'=@(1128.365,190.754); 'LTM'=@(1159.634,232.554)
}
$stanfordRealGiving2007 = 326.6
$stanfordRealGiving2009 = 284.9
$recordVintageRealGivingDecline2022 = 0.105
$fy22SecurityExpenseNet = 55.7
$fy24EverfiCharge = 405.360
$windows = @(
    [pscustomobject]@{ Name='Great Recession'; Observations=@('2007','2008','2009','2010','2011') }
    [pscustomobject]@{ Name='2017-19 comparison'; Observations=@('2017','2018','2019','2020') }
    [pscustomobject]@{ Name='Pandemic and giving reset'; Observations=@('2020','2021','2022','2023') }
)

$margins = @{}
foreach ($period in $history.Keys) {
    $margins[$period] = 100*$history[$period][1]/$history[$period][0]
}
foreach ($window in $windows) {
    $average = ($window.Observations | ForEach-Object { $margins[$_] } | Measure-Object -Average).Average
    Write-Output ('{0} average GAAP operating margin {1:F2}%' -f $window.Name,$average)
}
$observations = foreach ($period in $history.Keys) {
    [pscustomobject]@{ Period=$period; Revenue=$history[$period][0]; OperatingIncome=$history[$period][1]; OperatingMarginPct=[math]::Round($margins[$period],2) }
}
$observations | Format-Table -AutoSize
[pscustomobject]@{
    GreatRecessionGivingChangePct = 100*($stanfordRealGiving2009/$stanfordRealGiving2007-1)
    RealGivingChange2022Pct = -100*$recordVintageRealGivingDecline2022
    FY22MarginExHistoricalIncidentPct = 100*($history['2022'][1]+$fy22SecurityExpenseNet)/$history['2022'][0]
    FY24MarginExEverfiPct = 100*($history['2024'][1]+$fy24EverfiCharge)/$history['2024'][0]
} | Format-List
