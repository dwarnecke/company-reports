$ErrorActionPreference = 'Stop'

# Matador Forms 10-K for FY2016, FY2018, FY2021, FY2022 and FY2025.
# Fields in USD millions except Year. Proportional cycle margins use the same GAAP basis.
$matador = @(
    [pscustomobject]@{Year=2014; Revenue=432.249; EBIT=180.331; ParentIncome=110.771}
    [pscustomobject]@{Year=2015; Revenue=318.033; EBIT=-806.662; ParentIncome=-679.785}
    [pscustomobject]@{Year=2016; Revenue=264.422; EBIT=-177.167; ParentIncome=-97.421}
    [pscustomobject]@{Year=2017; Revenue=544.276; EBIT=160.841; ParentIncome=125.867}
    [pscustomobject]@{Year=2018; Revenue=899.599; EBIT=363.271; ParentIncome=274.207}
    [pscustomobject]@{Year=2019; Revenue=983.670; EBIT=235.480; ParentIncome=87.777}
    [pscustomobject]@{Year=2020; Revenue=862.126; EBIT=-521.499; ParentIncome=-593.205}
    [pscustomobject]@{Year=2021; Revenue=1662.981; EBIT=793.076; ParentIncome=584.968}
    [pscustomobject]@{Year=2022; Revenue=3058.025; EBIT=1759.270; ParentIncome=1214.206}
    [pscustomobject]@{Year=2023; Revenue=2806.785; EBIT=1209.322; ParentIncome=846.074}
    [pscustomobject]@{Year=2024; Revenue=3504.981; EBIT=1434.698; ParentIncome=885.322}
    [pscustomobject]@{Year=2025; Revenue=3696.277; EBIT=1226.542; ParentIncome=759.221}
)
# EOG consolidated operating revenues and income from its audited FY2016, FY2020, FY2022 and FY2025 reports.
$eog = @{
    2014=@(18035.340, 5241.823)
    2015=@(8757.428, -6686.079)
    2016=@(7650.632, -1225.281)
    2018=@(17275.399, 4469.346)
    2020=@(11032.048, -544.016)
    2022=@(25702, 9966)
    2025=@(22632, 6385)
}
# EIA annual WTI, crude production (MMbbl/d), commercial crude inventory in December (MMbbl).
$industry = @{
    2014=@(93.17, 8.781, 360.865)
    2016=@(43.29, 8.859, 484.622)
    2018=@(65.23, 10.972, 442.501)
    2020=@(39.16, 11.349, 485.471)
    2022=@(94.90, 12.026, 430.102)
    2025=@(65.39, 13.662, 411.171)
}
$windows = @(
    [pscustomobject]@{Peak=2014; Trough=2016; End=2018}
    [pscustomobject]@{Peak=2018; Trough=2020; End=2021}
    [pscustomobject]@{Peak=2022; Trough=2025; End=2025}
)
$impairments = @{2015=801.166; 2016=158.633; 2020=684.743}

$matador | Select-Object Year, Revenue, EBIT, ParentIncome,
    @{Name='Margin'; Expression={ '{0:P1}' -f ($_.EBIT / $_.Revenue) }} | Format-Table | Out-Host
foreach ($w in $windows) {
    $peak = $matador | Where-Object Year -eq $w.Peak
    $trough = $matador | Where-Object Year -eq $w.Trough
    $cycle = $matador | Where-Object { $_.Year -ge $w.Peak -and $_.Year -le $w.End }
    $average = ($cycle | ForEach-Object { $_.EBIT / $_.Revenue } | Measure-Object -Average).Average
    $p = $eog[$w.Peak]
    $t = $eog[$w.Trough]
    $ip = $industry[$w.Peak]
    $it = $industry[$w.Trough]
    '{0}-{1}: Matador margin {2:P1} to {3:P1}; average through {4} {5:P1}; EOG margin {6:P1} to {7:P1}; EOG sales change {8:P1}; WTI change {9:P1}; U.S. crude revenue proxy change {10:P1}' -f
        $w.Peak, $w.Trough, ($peak.EBIT / $peak.Revenue), ($trough.EBIT / $trough.Revenue), $w.End,
        $average, ($p[1] / $p[0]), ($t[1] / $t[0]), ($t[0] / $p[0] - 1), ($it[0] / $ip[0] - 1),
        (($it[0] * $it[1]) / ($ip[0] * $ip[1]) - 1)
}
foreach ($year in ($impairments.Keys | Sort-Object)) {
    $period = $matador | Where-Object Year -eq $year
    '{0} impairment-adjusted MTDR operating margin: {1:P1}' -f $year,
        (($period.EBIT + $impairments[$year]) / $period.Revenue)
}
