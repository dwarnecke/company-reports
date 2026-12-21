$ErrorActionPreference = 'Stop'

# Wendy's filed figures in USD millions, annual series and matching historical half/quarter comparisons.
$history = [ordered]@{
    FY19 = @(1709.002, 262.579, 136.940, 74.453)
    FY20 = @(1733.825, 269.308, 117.832, 68.969)
    FY21 = @(1896.998, 366.960, 200.392, 77.984)
    FY22 = @(2095.505, 353.314, 177.370, 85.5)
    FY23 = @(2181.578, 381.984, 204.440, 85.021)
    FY24 = @(2246.492, 371.359, 194.357, 94.388)
    FY25 = @(2176.891, 343.452, 165.075, 101.927)
    TTM26 = @(2201.175, 264.029, 96.902, 86.608)
}
$covidHalf = @(@(843.9, 146.8), @(807.3, 109.4))
$q3Past = @(549.516, 92.049)
$q3Current = @(546.993, 55.807)
$oldCompanyData = @(@(2437.1, 97.6), @(2375.4, 150.4), @(2431.4, 137.1))
$fy21AssetSaleGain = 33.545
$fy22AssetSaleGain = 6.779
$usPeakSales = 12553.8
$usFY25Sales = 11897.5
$usNineMonths = @(8355.8, 9051.5)

$annualMargins = @{}
foreach ($row in $history.GetEnumerator()) {
    $v = $row.Value
    $annualMargins[$row.Key] = $v[1] / $v[0]
    '{0,-7} Revenue {1:N1}; EBIT {2:N1}; net income {3:N1}; capex {4:N1}; EBIT margin {5:P2}' -f $row.Key, $v[0], $v[1], $v[2], $v[3], $annualMargins[$row.Key]
}
'COVID first-half margin, comparison and shock: {0:P2}, {1:P2}; FY19 to FY21 mean {2:P2}' -f ($covidHalf[0][1] / $covidHalf[0][0]), ($covidHalf[1][1] / $covidHalf[1][0]), (($annualMargins.FY19 + $annualMargins.FY20 + $annualMargins.FY21) / 3)
'2021 to 2023 margin average: {0:P2}; FY21/22 EBIT margin less reported optimization gains: {1:P2}, {2:P2}' -f (($annualMargins.FY21 + $annualMargins.FY22 + $annualMargins.FY23) / 3), (($history.FY21[1] - $fy21AssetSaleGain) / $history.FY21[0]), (($history.FY22[1] - $fy22AssetSaleGain) / $history.FY22[0])
'FY24 through TTM26 margin average: {0:P2}; peak-to-trough margin step: {1:P2}; Sep quarter year/year: {2:P2} to {3:P2}' -f (($annualMargins.FY24 + $annualMargins.FY25 + $annualMargins.TTM26) / 3), ($annualMargins.FY24 - $annualMargins.TTM26), ($q3Past[1] / $q3Past[0]), ($q3Current[1] / $q3Current[0])
$oldMargins = foreach ($year in $oldCompanyData) { $year[1] / $year[0] }
'2009 to 2011 continuing company margins: {0:P2}, {1:P2}, {2:P2}; mean {3:P2}' -f $oldMargins[0], $oldMargins[1], $oldMargins[2], (($oldMargins | Measure-Object -Average).Average)
$usTrailing = $usFY25Sales + $usNineMonths[0] - $usNineMonths[1]
'US trailing system sales: {0:N1}; decline from FY24 nominal sales peak: {1:P2}' -f $usTrailing, (1 - $usTrailing / $usPeakSales)
