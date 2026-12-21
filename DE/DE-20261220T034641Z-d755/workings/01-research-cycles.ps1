$equipment = @(
    @{ Year=2008; Sales=25803; Profit=2927 },
    @{ Year=2009; Sales=20756; Profit=1365 },
    @{ Year=2010; Sales=23573; Profit=2909 },
    @{ Year=2011; Sales=29466; Profit=3839 },
    @{ Year=2013; Sales=34998; Profit=5058 },
    @{ Year=2014; Sales=32961; Profit=4297 },
    @{ Year=2015; Sales=25775; Profit=2177 },
    @{ Year=2016; Sales=23387; Profit=1880 },
    @{ Year=2017; Sales=25885; Profit=2859 },
    @{ Year=2018; Sales=33351; Profit=3684 },
    @{ Year=2019; Sales=34886; Profit=3721 },
    @{ Year=2020; Sales=31272; Profit=3559 },
    @{ Year=2021; Sales=39737; Profit=6868 },
    @{ Year=2022; Sales=47917; Profit=8349 },
    @{ Year=2023; Sales=55565; Profit=12163 },
    @{ Year=2024; Sales=44759; Profit=8150 },
    @{ Year=2025; Sales=38917; Profit=4906 },
    @{ Year=2026; Sales=41292; Profit=5022 }
)
$cycles = @(
    @{ Peak=2008; Trough=2009; Recovered=2011 },
    @{ Peak=2013; Trough=2016; Recovered=2021 },
    @{ Peak=2019; Trough=2020; Recovered=2021 },
    @{ Peak=2023; Trough=2025; Recovered=$null }
)
$combines2023 = 10753
$combines2025 = 3579
$large2wd2023 = 37232
$large2wd2025 = 17648
$cycleCapex2023 = 1498
$cycleCapex2026 = 1144
$lateCycleYears = @(2023, 2024, 2025, 2026)

$cycles | ForEach-Object {
    $cycle = $_
    $window = @($equipment | Where-Object { $_.Year -ge $cycle.Peak -and $_.Year -le $cycle.Trough })
    $peakMargin = 100 * $window[0].Profit / $window[0].Sales
    $troughMargin = 100 * $window[-1].Profit / $window[-1].Sales
    $average = ($window | ForEach-Object { 100 * $_.Profit / $_.Sales } | Measure-Object -Average).Average
    $recoveryYears = if ($cycle.Recovered) { $cycle.Recovered - $cycle.Trough } else { 'Open' }
    [pscustomobject]@{
        Peak=$cycle.Peak; Trough=$cycle.Trough
        SalesDeclinePct=[math]::Round(100 * (1 - $window[-1].Sales / $window[0].Sales), 2)
        PeakMarginPct=[math]::Round($peakMargin, 2)
        TroughMarginPct=[math]::Round($troughMargin, 2)
        AverageMarginPct=[math]::Round($average, 2)
        RecoveryYearsFromTrough=$recoveryYears
    }
} | Format-Table -AutoSize

[pscustomobject]@{
    USCombineUnitsDecline2023To2025Pct=[math]::Round(100 * (1 - $combines2025 / $combines2023), 2)
    USLarge2wdUnitsDecline2023To2025Pct=[math]::Round(100 * (1 - $large2wd2025 / $large2wd2023), 2)
    LatestCapexVs2023Pct=[math]::Round(100 * ($cycleCapex2026 / $cycleCapex2023 - 1), 2)
    MeanMargin2023Through2026Pct=[math]::Round(($equipment | Where-Object { $_.Year -in $lateCycleYears } | ForEach-Object { 100 * $_.Profit / $_.Sales } | Measure-Object -Average).Average, 2)
} | Format-List
