$ErrorActionPreference = 'Stop'

# USD millions. Annual: 2025 Form 10-K, pp. 88, 91-92. Interim: 3Q26 Form
# 10-Q, pp. 2 and 6, using the 2025 presentation recast in that filing.
$rows = [ordered]@{
    'Net interest income' = @(1548.261,1365.590,1262.118,2875,1143)
    'Noninterest revenue' = @(506.590,371.178,433.253,857,369)
    'Noninterest expense' = @(1167.728,1034.970,887.769,2423,864)
    'Credit provision' = @(107.245,120.589,93.596,224,73)
    'Pretax income' = @(779.878,581.209,714.006,1085,575)
    'Net income' = @(641.865,475.056,562.152,857,473)
    'Net income to common' = @(626.673,459.864,546.960,812,461)
    'D&A and net accretion' = @(114.414,98.582,78.698,264,115)
    'Premises and equipment D&A per annual Note 7' = @(36.8,35.1,30.2,$null,$null)
    'Intangible amortization on income statement' = @(5.608,6.254,7.090,140,4)
    'Premises/equipment/software gross' = @(79.926,94.516,78.256,$null,$null)
    'Premises/equipment/software net' = @(71.571,88.570,-120.664,49,58)
    'Other assets cash-flow contribution' = @(-111.216,6.524,-262.851,266,-61)
    'Other liabilities cash-flow contribution' = @(-146.996,154.450,7.944,57,-35)
    'Held-for-sale loans net cash invested' = @(-106.810,69.292,42.011,531,-27)
    'Stock-based compensation' = @(43.626,40.934,41.879,130,32)
    'Net increase in held-for-investment loans' = @(3778.886,2946.232,3812.426,6752,2522)
    'Net increase in deposits' = @(4553.551,4303.213,3578.604,4346,2884)
    'Standalone purchases of intangibles' = @(13.900,2.499,0,$null,$null)
    'Net increase in other investments' = @(222.094,93.932,92.997,147,171)
    'BHG equity-method earnings' = @(118.343,63.172,85.402,103,87)
    'BHG cash distributions' = @(163.104,71.689,36.694,83,135)
}
$securities = @(
    @(2275.130,271.425,1103.746,179.536),
    @(2654.357,898.880,324.630,183.341),
    @(1114.808,312.574,139.251,43.639),
    @(11117,6287,2183,191),
    @(1610,188,660,132)
)
$basis = @(4701.986,2621,763,2875,857)
$basicShares = [decimal]151121528
$q3AwardDilution = [decimal]605000
$borrowings = [decimal]9985
$reposs = [decimal]586
$q3Pretax = [decimal]477
$q3Interest = [decimal]653
$q3WholesaleInterest = [decimal]92
$regulatoryAoci = [decimal]-771
$reportedCet1 = [decimal]10321
$reportedCet1Ratio = [decimal]0.1002
$legacySynovusBuyback2024 = [decimal]42.40
$legacySynovusBuyback2025 = [decimal]48.62
$synovusExchangeRatio = [decimal]0.5237
$legacySynovusTbv2024 = [decimal]29.70
$legacySynovusTbv2025 = [decimal]35.65
$segmentNii = @(@(2398,30,447),@(1062,8,73))
$segmentFees = @(@(381,246,230),@(128,88,153))

if (([decimal]20 + [decimal]5 - [decimal]10) -ne [decimal]15) { throw 'TTM arithmetic check failed' }

function Sum-Rows([string]$first, [string]$second, [decimal]$secondSign = 1) {
    for ($i = 0; $i -lt 5; $i++) {
        [decimal]$rows[$first][$i] + [decimal]$rows[$second][$i] * $secondSign
    }
}

$rows['Net revenue'] = @(Sum-Rows 'Net interest income' 'Noninterest revenue')
$rows['Pre-provision operating income'] = @(Sum-Rows 'Net revenue' 'Noninterest expense' -1)
$rows['Other assets and liabilities cash invested'] = @(
    (Sum-Rows 'Other assets cash-flow contribution' 'Other liabilities cash-flow contribution') |
        ForEach-Object { -$_ }
)
$rows['Net securities purchases'] = @(
    foreach ($period in $securities) {
        [decimal]$period[0] - [decimal]$period[1] - [decimal]$period[2] - [decimal]$period[3]
    }
)

'Line | TTM September 2026 | FY2025 | FY2024 | FY2023'
foreach ($entry in $rows.GetEnumerator()) {
    $v = $entry.Value
    $ttm = 'undisclosed'
    if ($null -ne $v[3] -and $null -ne $v[4]) {
        $ttm = '{0:N2}' -f ([decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4])
    }
    '{0} | {1} | {2:N2} | {3:N2} | {4:N2}' -f $entry.Key,$ttm,$v[0],$v[1],$v[2]
}

$proFormaNine = [decimal]$basis[1] + [decimal]$basis[2]
$currentNine = [decimal]$basis[3] + [decimal]$basis[4]
'Combined illustrative TTM revenue: {0:N2}' -f ([decimal]$basis[0] - $proFormaNine + $currentNine)
'Combined 9M growth versus pro forma: {0:P2}' -f ($currentNine / $proFormaNine - 1)
'Estimated latest diluted common shares: {0:N0}' -f ($basicShares + $q3AwardDilution)
'Gross borrowings, excluding deposits: {0:N0}' -f ($borrowings + $reposs)
'All-interest pretax coverage proxy: {0:N2}x' -f (($q3Pretax + $q3Interest) / $q3Interest)
'Wholesale-interest pretax coverage proxy: {0:N2}x' -f (($q3Pretax + $q3WholesaleInterest) / $q3WholesaleInterest)
'Implied risk-weighted assets: {0:N1}m; combined GAAP AOCI divided by RWA (illustration): {1:P2}' -f
    ($reportedCet1 / $reportedCet1Ratio),($regulatoryAoci / ($reportedCet1 / $reportedCet1Ratio))
'Synovus buybacks 2024 and 2025 per PNFP-equivalent share: {0:N2}, {1:N2}' -f
    ($legacySynovusBuyback2024 / $synovusExchangeRatio),($legacySynovusBuyback2025 / $synovusExchangeRatio)
'Synovus buybacks versus year-end tangible book: {0:N2}x, {1:N2}x' -f
    ($legacySynovusBuyback2024 / $legacySynovusTbv2024),($legacySynovusBuyback2025 / $legacySynovusTbv2025)
'Segment net revenues (Banking, Wealth, Treasury/Corporate)'
for ($period = 0; $period -lt 2; $period++) {
    $amounts = for ($segment = 0; $segment -lt 3; $segment++) {
        [decimal]$segmentNii[$period][$segment] + [decimal]$segmentFees[$period][$segment]
    }
    $amounts -join ' | '
}
