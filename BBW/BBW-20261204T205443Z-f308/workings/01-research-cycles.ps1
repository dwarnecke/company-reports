$ErrorActionPreference = 'Stop'
# Amounts in USD thousands. Operating EBIT excludes interest and the 2009 affiliate loss.
$greatRecession = @(
    @{ Year = 2007; Revenue = 474361; EBIT = 33492 }
    @{ Year = 2008; Revenue = 467861; EBIT = 6428 }
    @{ Year = 2009; Revenue = 394375; EBIT = -14368 }
)
$shutdown = @(
    @{ Year = 2019; Revenue = 338543; EBIT = 1576 }
    @{ Year = 2020; Revenue = 255310; EBIT = -20176 }
    @{ Year = 2021; Revenue = 411522; EBIT = 50705 }
)
$toyCorrection = @(
    @{ Year = 2022; Revenue = 467937; EBIT = 61943 }
    @{ Year = 2023; Revenue = 486114; EBIT = 65400 }
    @{ Year = 2024; Revenue = 496404; EBIT = 66280 }
    @{ Year = 2025; Revenue = 529832; EBIT = 66426 }
)
$industryStoreRevenue2007 = [decimal]15.633
$industryStoreRevenue2009 = [decimal]14.899
$industryToyRevenue2022 = [decimal]30.6
$industryToyRevenue2023 = [decimal]28.4
function Show-Margins($sample) {
    $marginTotal = [decimal]0
    foreach ($row in $sample) {
        $margin = 100 * [decimal]$row.EBIT / $row.Revenue
        $marginTotal += $margin
        '{0}: {1:N2}%' -f $row.Year, $margin
    }
    'Mean: {0:N2}%' -f ($marginTotal / $sample.Count)
}
Show-Margins $greatRecession
Show-Margins $shutdown
Show-Margins $toyCorrection
'2007-09 specialty channel sales change: {0:N2}%' -f (100 * ($industryStoreRevenue2009 / $industryStoreRevenue2007 - 1))
'2022-23 US toy channel sales change: {0:N2}%' -f (100 * ($industryToyRevenue2023 / $industryToyRevenue2022 - 1))
'2019-20 BBW sales change: {0:N2}%' -f (100 * ([decimal]$shutdown[1].Revenue / $shutdown[0].Revenue - 1))
'FY25 fixed lease coverage proxy: {0:N2}x' -f (([decimal]66426 + 43489) / 43489)

