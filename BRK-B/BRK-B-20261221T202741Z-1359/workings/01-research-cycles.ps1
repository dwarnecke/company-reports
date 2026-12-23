$ErrorActionPreference = 'Stop'

# Berkshire FY2016, FY2018, FY2020, FY2023 and FY2025 Form 10-Ks, September 2026 10-Q.
# Freight-only operating revenue and income where separately available, USD billions.
# Year, revenues, operating income or stated before-interest proxy, capex when used.
$rail = @(
    @(2008,18.018,3.912), @(2009,14.016,3.262),
    @(2014,23.239,7.002), @(2015,21.967,7.703), @(2016,19.829,6.685), @(2017,21.387,7.344),
    @(2018,22.999,7.784), @(2019,22.745,8.065,3.608), @(2020,20.181,7.752,3.063),
    @(2021,22.513,8.811,2.910), @(2022,25.203,8.603,3.532), @(2023,23.474,7.415,3.920),
    @(2024,23.355,7.469,3.690), @(2025,23.350,8.055,3.796)
)
$latestRailBridge = @(19.391,17.390,6.800,5.981)
$railIndustry = @( @(2014,77.6589,54.1291), @(2016,65.7621,44.9085), @(2018,76.1774,50.8066), @(2019,74.3000,48.7849), @(2020,66.0492,42.8017) ) # GAO Figure 1
$geico = @(
    @(2014,20.496,1.159), @(2015,22.718,.460), @(2016,25.483,.462), @(2017,29.441,-.310),
    @(2018,33.363,2.449), @(2019,35.572,1.506), @(2020,35.093,3.428),
    @(2021,37.706,1.259), @(2022,38.984,-1.880), @(2023,39.264,3.635),
    @(2024,42.252,7.813), @(2025,44.481,6.824)
)
$geicoYtd = @(33.882,3.392)
$clayton = @( @(2022,12.7,2.36), @(2023,11.4,2.03), @(2024,12.4,1.9) ) # Rounded MD&A.
$manufacturing = @( @(2018,61.883,9.366), @(2019,62.730,9.522), @(2020,59.079,8.010), @(2021,68.730,9.841) )

function Get-Margins($observations) {
    foreach ($observation in $observations) {
        [pscustomobject]@{Year=$observation[0]; Revenue=$observation[1]; Profit=$observation[2]; Margin=100*$observation[2]/$observation[1]}
    }
}
function Show-Cycle($name,$observations,$peak,$trough,$end) {
    $window = @($observations | Where-Object { $_.Year -ge $peak -and $_.Year -le $end })
    $start = $window | Where-Object Year -eq $peak
    $low = $window | Where-Object Year -eq $trough
    [pscustomobject]@{Cycle=$name; RevenueChange=100*($low.Revenue/$start.Revenue-1); PeakMargin=$start.Margin; TroughMargin=$low.Margin; AverageMargin=($window.Margin | Measure-Object -Average).Average}
}
$railMargins = @(Get-Margins $rail)
$geicoMargins = @(Get-Margins $geico)
$manufacturingMargins = @(Get-Margins $manufacturing)
$claytonMargins = @(Get-Margins $clayton)
@(
    (Show-Cycle 'Rail 2008–09' $railMargins 2008 2009 2009),
    (Show-Cycle 'Rail 2014–16' $railMargins 2014 2016 2017),
    (Show-Cycle 'Rail 2018–20' $railMargins 2018 2020 2021),
    (Show-Cycle 'Rail 2022–23' $railMargins 2022 2023 2025),
    (Show-Cycle 'Auto 2014–17' $geicoMargins 2014 2017 2018),
    (Show-Cycle 'Auto 2018–19' $geicoMargins 2018 2019 2020),
    (Show-Cycle 'Auto 2020–22' $geicoMargins 2020 2022 2023),
    (Show-Cycle 'Manufacturing 2019–20' $manufacturingMargins 2019 2020 2021),
    (Show-Cycle 'Clayton 2022–23' $claytonMargins 2022 2023 2024)
) | Format-Table -AutoSize
'GAO data, Class I freight rail'
foreach ($row in $railIndustry) {
    [pscustomobject]@{Year=$row[0]; Revenue=$row[1]; Margin=100*(1-$row[2]/$row[1])}
}
$railTtmRevenue = 23.350 + $latestRailBridge[0] - $latestRailBridge[1]
$railTtmProfit = 8.055 + $latestRailBridge[2] - $latestRailBridge[3]
[pscustomobject]@{RailTtmRevenue=$railTtmRevenue; RailTtmMargin=100*$railTtmProfit/$railTtmRevenue; GeicoNineMonthMargin=100*$geicoYtd[1]/$geicoYtd[0]} | Format-List
