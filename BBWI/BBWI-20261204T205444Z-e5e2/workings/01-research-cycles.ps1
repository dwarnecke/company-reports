$ErrorActionPreference = 'Stop'

# Reported peak and trough pairs. Dollar values in millions unless the
# series is BEA annual personal consumption expenditures in billions.
$peakTrough = @(
    @{ Label = 'BBW recession sales FY07-08'; Peak = 2494; Trough = 2374 },
    @{ Label = 'BBW recession capex FY07-08'; Peak = 112; Trough = 92 },
    @{ Label = 'BEA nominal personal care CY08-09'; Peak = 102.034; Trough = 101.851 },
    @{ Label = 'BEA real personal care CY08-09'; Peak = 79.089; Trough = 77.531 },
    @{ Label = 'US health/personal-care retailer sales Jan-Apr 2020'; Peak = 28435; Trough = 25599 },
    @{ Label = 'BBW Q1 sales FY19-20'; Peak = 919.0; Trough = 760.6 },
    @{ Label = 'BEA real personal care CY22-23'; Peak = 136.073; Trough = 135.939 },
    @{ Label = 'BBW sales FY21-FY25'; Peak = 7882; Trough = 7291 },
    @{ Label = 'BBW sales FY21-TTM'; Peak = 7882; Trough = 7193 },
    @{ Label = 'BBW year over year inventory Q3'; Peak = 1251; Trough = 1281 }
)
$pandemicQuarterMargins = @([decimal]0.178, [decimal]0.097)
$recession = @(@(2494,302), @(2374,215), @(2383,358))
$normalization = @(@(7882,2009), @(7560,1376), @(7429,1285), @(7307,1266), @(7291,1126))
$annualTtm = @(7193,1154)
$ytdAdjusted = @(4469,417,4567,542)
$olderWorkingCapital = @(11,0,44)
$earlierConsolidatedCapex = @(270,228)
$discontinuedCapex = @(66,127)
$earlierConsolidatedSbc = @(46,50)
$discontinuedSbc = @(15,25)
$impliedBeaPricePairs = @(@(102.034,79.089),@(101.851,77.531),@(183.625,136.073),@(194.996,135.939))

foreach ($pair in $peakTrough) {
    '{0}: {1:P2}' -f $pair.Label, ([decimal]$pair.Trough / [decimal]$pair.Peak - 1)
}
foreach ($series in @(@{ Periods = $recession; Label = 'FY2007-09' }, @{ Periods = $normalization; Label = 'FY2021-25' })) {
    $totalMargin = [decimal]0
    foreach ($period in $series.Periods) {
        $margin = [decimal]$period[1] / [decimal]$period[0]
        $totalMargin += $margin
        '{0} on revenue {1}: {2:P2}' -f $series.Label, $period[0], $margin
    }
    '{0} average: {1:P2}' -f $series.Label, ($totalMargin / $series.Periods.Count)
}
'Actual TTM operating margin: {0:P2}' -f ([decimal]$annualTtm[1] / [decimal]$annualTtm[0])
'YTD normalized operating margin now / prior: {0:P2} / {1:P2}' -f ([decimal]$ytdAdjusted[1] / [decimal]$ytdAdjusted[0]), ([decimal]$ytdAdjusted[3] / [decimal]$ytdAdjusted[2])
'FY2022 operating working capital investment: {0}' -f (-(($olderWorkingCapital | Measure-Object -Sum).Sum))
for ($i = 0; $i -lt 2; $i++) {
    'FY{0} continuing capex / SBC: {1} / {2}' -f (2021 - $i), ([decimal]$earlierConsolidatedCapex[$i] - $discontinuedCapex[$i]), ([decimal]$earlierConsolidatedSbc[$i] - $discontinuedSbc[$i])
}
for ($i = 0; $i -lt $impliedBeaPricePairs.Count; $i += 2) {
    $from = [decimal]$impliedBeaPricePairs[$i][0] / [decimal]$impliedBeaPricePairs[$i][1]
    $to = [decimal]$impliedBeaPricePairs[$i+1][0] / [decimal]$impliedBeaPricePairs[$i+1][1]
    'BEA implied price change: {0:P2}' -f ($to / $from - 1)
}


'Pre-recast pandemic quarter-pair average margin: {0:P2}' -f (($pandemicQuarterMargins[0] + $pandemicQuarterMargins[1]) / 2)
'FY2020 continuing operating margin: {0:P2}' -f ([decimal]1604 / [decimal]6434)
