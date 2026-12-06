$ErrorActionPreference = 'Stop'

# USD millions. Columns are FY25, FY24, FY23, 9M26, 9M25.
# Source: Molina FY25 Form 10-K, pp. 56 and 59; 3Q26 Form 10-Q, pp. 3 and 6.
$financials = [ordered]@{
    'Revenue' = 45426, 40650, 34072, 32752, 34051
    'Premium revenue' = 43052, 38627, 32529, 30873, 32337
    'Premium tax revenue' = 1863, 1486, 1069, 1509, 1325
    'Investment income' = 420, 452, 394, 301, 322
    'Operating income' = 781, 1707, 1573, 334, 943
    'Interest expense' = 192, 118, 109, 161, 140
    'Net income' = 472, 1179, 1091, 112, 632
    'D&A' = 195, 186, 171, 117, 151
    'Cash capex including capitalized software' = 101, 100, 84, 94, 102
    'Share-based compensation' = 47, 116, 115, 85, 27
    'Net cash paid for acquisitions' = 245, 344, 3, 0, 245
    'Operating cash flow' = -535, 644, 1662, 629, -237
}
# Signed cash-flow contributions, excluding the income-tax line.
$receivables = -145, -78, -778, 174, -118
$prepaids = 52, -57, -69, 11, -25
$claims = -132, -40, 580, 101, -157
$government = -591, -453, 196, -185, -467
$otherAccruals = -221, 115, 328, 88, -195
$deferredRevenue = -51, -367, 59, 16, -44
$notePrincipal = 800, 650, 850, 750, 750
$noteCoupons = [decimal[]]('0.04375', '0.03875', '0.065', '0.03875', '0.0625')
$latestBasicShares = [decimal]'52.2'
$latestQuarterDilution = [decimal]'0.3'
$q3SegmentMembers = [decimal[]]('4.372', '0.222', '0.267')
$q3SegmentPremium = 8199, 1616, 642
$q3SegmentMedicalMargin = 577, 113, 48
$fiscalYearEndEquity = 2964, 4215, 4496, 4069
$publishedPurchaseAmounts = 1000, 1000
$openMarketSharesMillion = [decimal[]]('3.131', '4.528')

function Get-TrailingTwelveMonths ([decimal[]]$values) {
    return $values[0] + $values[3] - $values[4]
}
if ((Get-TrailingTwelveMonths @(100, 0, 0, 45, 40)) -ne 105) {
    throw 'Trailing twelve months arithmetic check failed.'
}

$financials['Working-capital investment excluding tax'] = foreach ($index in 0..4) {
    -([decimal]$receivables[$index] + $prepaids[$index] + $claims[$index] +
        $government[$index] + $otherAccruals[$index] + $deferredRevenue[$index])
}
$rows = foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    [pscustomobject]@{
        Line = $line
        TTM = Get-TrailingTwelveMonths $values
        FY25 = $values[0]
        FY24 = $values[1]
        FY23 = $values[2]
    }
}
$rows | Format-Table -AutoSize
$cashCoupon = [decimal]0
foreach ($index in 0..4) {
    $cashCoupon += [decimal]$notePrincipal[$index] * $noteCoupons[$index]
}
$ttmOperatingIncome = Get-TrailingTwelveMonths $financials['Operating income']
$ttmInterest = Get-TrailingTwelveMonths $financials['Interest expense']
'Annual cash coupons, USDm = {0:N2}' -f $cashCoupon
'TTM GAAP operating income / interest expense = {0:N2}x' -f ($ttmOperatingIncome / $ttmInterest)
'TTM simple EBITDA / interest expense = {0:N2}x' -f (($ttmOperatingIncome +
    (Get-TrailingTwelveMonths $financials['D&A'])) / $ttmInterest)
'FY25 GAAP operating income / interest expense = {0:N2}x' -f ([decimal]781 / 192)
'Estimated current diluted common shares, millions = {0:N1}' -f ($latestBasicShares + $latestQuarterDilution)
foreach ($index in 1..3) {
    $averageEquity = ([decimal]$fiscalYearEndEquity[$index - 1] + $fiscalYearEndEquity[$index]) / 2
    $annualNetIncome = [decimal]$financials['Net income'][3 - $index]
    'FY{0} GAAP net income / average equity = {1:P2}' -f ((2022 + $index), ($annualNetIncome / $averageEquity))
}
foreach ($index in 0..1) {
    'FY{0} blended buyback price in USD = {1:N2}' -f ((2024 + $index),
        ([decimal]$publishedPurchaseAmounts[$index] / $openMarketSharesMillion[$index]))
}
foreach ($index in 0..2) {
    $segment = @('Medicaid', 'Medicare', 'Marketplace')[$index]
    $memberMonthsProxy = $q3SegmentMembers[$index] * 3
    $premiumPerMemberMonth = [decimal]$q3SegmentPremium[$index] / $memberMonthsProxy
    $costPerMemberMonth = ([decimal]$q3SegmentPremium[$index] - $q3SegmentMedicalMargin[$index]) / $memberMonthsProxy
    $marginPerMemberMonth = [decimal]$q3SegmentMedicalMargin[$index] / $memberMonthsProxy
    '{0} Q3 proxy premium, medical cost and medical margin per member per month, USD = {1:N0}, {2:N0}, {3:N0}' -f (
        $segment, $premiumPerMemberMonth, $costPerMemberMonth, $marginPerMemberMonth)
}
