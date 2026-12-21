$ErrorActionPreference = 'Stop'

# SEC statement amounts in USD thousands. Cash-flow changes retain filed signs.
$periods = [ordered]@{
    FY2025 = @(3696277,1226542,860769,759221,1195358,18327,2425015,1542253,297746,4246,339126,0,0,208520,21679,18084)
    FY2024 = @(3504981,1434698,971343,885322,974300,14982,2246885,1222831,283881,5691,454443,1831214,0,171687,12724,13299)
    FY2023 = @(2806785,1209322,910359,846074,716688,13661,1867828,1192800,165719,3636,187655,1676132,0,121520,-9575,-1261)
    FY2022 = @(3058025,1759270,1286317,1214206,466348,15123,1978739,771830,80051,1213,155074,0,75816,67164,-157483,18809)
    FY2021 = @(1662981,793076,640636,584968,344905,9039,1053355,431136,63359,376,238609,0,0,74687,-220105,21011)
    FY2020 = @(862126,-521499,-553560,-593205,361831,13625,477582,471087,234359,2200,72809,0,0,76692,42999,-32008)
    FY2019 = @(983670,235480,122982,87777,350540,18505,552042,679395,192035,3701,50766,0,0,73873,11193,-53727)
    YTD2026 = @(3020672,978025,592933,526900,950809,17529,2002106,1177707,96033,3697,1277510,63750,767158,192326,-247151,-237744)
    YTD2025 = @(2848285,983794,645230,566674,889847,14641,1950566,1093010,237436,3047,261831,0,0,153475,13607,-12290)
}
$workingCapital = [ordered]@{
    FY2025 = @(114285,-35313,-8930,123196,-19170)
    FY2024 = @(-138137,-10934,33748,56193,63384)
    FY2023 = @(48136,-3034,2810,34273,-32402)
    FY2022 = @(-205426,-2847,-22952,63455,23339,34283)
    FY2021 = @(-98456,-1537,-11786,76891,28310,7018)
    FY2020 = @(53001,-655,-3010,-43844,-19144,-10646)
    FY2019 = @(-43261,4777,-4844,-19004,20417,3869)
    YTD2026 = @(-360090,-10812,304553,27344,15395)
    YTD2025 = @(14360,-32303,42708,115036,36143)
}
$segment2025 = @(3227055,99346,21679,18084,11695,549865,153685,-385132)
$segment2024 = @(3129598,22186,12724,13299,14236,453464,171911,-312437)
$historicalCompany = @(
    @{Year=2014; R=432249; E=180331; NI=110754; DDA=134737; SBC=5524; Property=560849; OtherCapex=9152; Combination=0; Current=@(-13318,-211,-783,607,6663,0)},
    @{Year=2015; R=318033; E=-806662; NI=-679524; DDA=178847; SBC=9450; Property=432715; OtherCapex=64499; Combination=24028; Current=@(3633,-180,-544,1375,1654,700)},
    @{Year=2016; R=264422; E=-177167; NI=-97057; DDA=122048; SBC=12362; Property=379067; OtherCapex=74845; Combination=0; Current=@(-14259,-700,-124,6611,7495,1000)},
    @{Year=2017; R=544276; E=160841; NI=138007; DDA=177502; SBC=16654; Property=699445; OtherCapex=120816; Combination=0; Current=@(-82549,-3623,-2960,33559,37370,1089)},
    @{Year=2018; R=899599; E=363271; NI=299764; DDA=265142; SBC=17200; Property=1357802; OtherCapex=165784; Combination=0; Current=@(-4934,-12176,-1770,68647,3418,8179)}
)
# EIA nominal benchmark gross production value. Oil in billion bbl and gas in Tcf.
$markets = [ordered]@{
    '2014'=@(3.205229,93.17,25.889605,4.37)
    '2015'=@(3.443220,48.66,27.065460,2.62)
    '2016'=@(3.242282,43.29,26.592115,2.52)
    '2017'=@(3.421618,50.80,27.340583,2.99)
    '2018'=@(4.004845,65.23,30.774274,3.15)
    '2019'=@(4.502389,56.99,33.899021,2.56)
    '2020'=@(4.153695,39.16,33.811129,2.03)
    '2021'=@(4.133116,68.13,34.529276,3.89)
    '2022'=@(4.389672,94.90,36.254942,6.45)
    '2023'=@(4.734700,77.58,37.652438,2.53)
    '2024'=@(4.855656,76.63,37.709911,2.19)
    '2025'=@(4.986606,65.39,39.549942,3.52)
}

function Sum-Amounts($Amounts) {
    [decimal]$sum = 0
    foreach ($amount in $Amounts) { $sum += [decimal]$amount }
    return $sum
}
if ((Sum-Amounts @(1.1,2.2,-.3)) -ne [decimal]3) { throw 'Decimal check failed.' }

$periods['TTM'] = @(for ($i = 0; $i -lt $periods.FY2025.Length; $i++) {
    [decimal]$periods.FY2025[$i] + [decimal]$periods.YTD2026[$i] - [decimal]$periods.YTD2025[$i]
})
$wc = [ordered]@{}
foreach ($key in $workingCapital.Keys) { $wc[$key] = -(Sum-Amounts $workingCapital[$key]) }
$wc['TTM'] = $wc.FY2025 + $wc.YTD2026 - $wc.YTD2025
'Period | Revenue | EBIT | Net income | Parent NI | DDA | SBC | OCF | DCE | MS Capex | Other capex | Cash capex | Operating WC investment | Property purchases | Corporate upstream | Midstream acquisitions | Interest'
foreach ($key in $periods.Keys) {
    $r = $periods[$key]
    $values = @($r[0..9]) + @( (Sum-Amounts $r[7..9]), $wc[$key]) + @($r[10..13])
    $output = $values | ForEach-Object { '{0:F3}' -f ([decimal]$_ / 1000) }
    $key + ' | ' + ($output -join ' | ')
}
foreach ($year in $historicalCompany) {
    'MTDR {0}: margin {1:P2}, USD m total property capex {2:F3}, working capital investment {3:F3}' -f $year.Year, ([decimal]$year.E / [decimal]$year.R), ((Sum-Amounts @($year.Property,$year.OtherCapex)) / 1000), (-(Sum-Amounts $year.Current) / 1000)
}
foreach ($key in @('FY2019','FY2020','FY2021','FY2022','FY2023','FY2024','FY2025','TTM')) {
    $r = $periods[$key]
    '{0}: GAAP EBIT margin {1:P2}; GAAP interest coverage {2:F2}x; physical revenue USD {3:F3}mn' -f $key, ([decimal]$r[1] / $r[0]), ([decimal]$r[1] / $r[13]), (([decimal]$r[0] - $r[14] - $r[15]) / 1000)
}
'2025 segments E&P / midstream / elimination: {0} / {1} / {2}' -f (Sum-Amounts $segment2025[0..3]), (Sum-Amounts $segment2025[4..6]), $segment2025[7]
'2024 segments E&P / midstream / elimination: {0} / {1} / {2}' -f (Sum-Amounts $segment2024[0..3]), (Sum-Amounts $segment2024[4..6]), $segment2024[7]
$gross = @{}
foreach ($key in $markets.Keys) {
    $r = $markets[$key]
    $gross[$key] = [decimal]$r[0] * $r[1] + [decimal]$r[2] * $r[3]
    'US upstream {0}: benchmark gross USD {1:F2}bn' -f $key, $gross[$key]
}
foreach ($pair in @('2014/2016','2018/2020','2019/2020','2022/2025','2022/2024')) {
    $start,$end = $pair.Split('/')
    'US upstream {0}: {1:P2} change' -f $pair, ($gross[$end] / $gross[$start] - 1)
}
