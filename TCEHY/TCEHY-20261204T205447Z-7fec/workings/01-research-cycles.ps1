$YuanPerUsd = [decimal]'6.7050'
$ChinaSalesCnyBillion = @{
    2017 = [decimal]'203.61'; 2018 = [decimal]'214.44'; 2019 = [decimal]'230.88'
    2021 = [decimal]'296.513'; 2022 = [decimal]'265.884'; 2023 = [decimal]'302.964'
}
$ChinaPlayersMillion = @{
    2017 = [decimal]626 / [decimal]'1.073'; 2018 = [decimal]626
    2021 = [decimal]'666.24'; 2022 = [decimal]'664.07'
}
$EbitAndRevenue = @{
    2017 = @(90302,237760); 2018 = @(97648,312694); 2019 = @(118694,377289)
    2021 = @(124656,560118); 2022 = @(110827,554552); 2023 = @(160074,609015)
}
$Episodes = @(@(2017,2018), @(2021,2022,2023))

foreach ($episode in $Episodes) {
    $peak = $episode[0]
    $trough = $episode[1]
    $margins = @(foreach ($year in $episode) {
        [decimal]$EbitAndRevenue[$year][0] / [decimal]$EbitAndRevenue[$year][1]
    })
    $marginTotal = [decimal]0
    foreach ($margin in $margins) { $marginTotal += $margin }
    $salesRatio = $ChinaSalesCnyBillion[$trough] / $ChinaSalesCnyBillion[$peak]
    $audienceRatio = $ChinaPlayersMillion[$trough] / $ChinaPlayersMillion[$peak]
    '{0}-{1}: sales USD bn {2:N2} -> {3:N2}, spending per player change {4:P1}, EBIT margin {5:P1} -> {6:P1}, average {7:P1}' -f $peak, $trough, ($ChinaSalesCnyBillion[$peak]/$YuanPerUsd), ($ChinaSalesCnyBillion[$trough]/$YuanPerUsd), ($salesRatio/$audienceRatio-[decimal]1), $margins[0], $margins[1], ($marginTotal/[decimal]$episode.Count)
}
