$ErrorActionPreference = 'Stop'

# USD millions. Annual columns come from the 2025 10-K except where noted.
# Interim columns are the first nine months, from the September 2026 10-Q.
$financials = [ordered]@{
    Revenue           = @(28893, 20777, 15107, 29764, 20134)
    OperatingIncome   = @(3201, 2631, 2207, 1970, 2312)
    NetIncome         = @(1997, 1911, 987, 1331, 1438)
    Depreciation      = @(818, 617, 524, 844, 580)
    OperatingCapex    = @(1327, 860, 509, 1215, 900)
    CombinedCapex     = @(1343, 860, 509, 1215, 916)
    Receivables       = @(-1508, -2687, -1413, -2173, -1103)
    Inventory         = @(-235, -113, -69, -444, -187)
    OtherAssets       = @(-491, -308, -55, -434, -234)
    PayablesAccrued   = @(1487, 1595, 1225, 1612, 718)
    CardPayables      = @(1592, 1213, 693, 1648, 766)
    OtherLiabilities  = @(145, 75, 80, -33, 256)
    CustomerFunds     = @(5341, 3605, 1502, 3816, 2607)
    CashRetentionPay  = @(303, 261, 167, 235, 252)
    FinanceLeaseAdds  = @(40, 52, 99, 25, 9)
    OperatingLeaseROU = @(1202, 516, 314, 960, 974)
    LoanInvestment    = @(6659, 4688, 2047, 6212, 4586)
    Provision         = @(3091, 1858, 1050, 3862, 2108)
    Repurchases       = @(1, 1, 356, 1, 1)
    InterestLosses    = @(160, 165, 174, 185, 110)
    GMV               = @(65037, 51467, 44749, 63694, 45131)
    CommerceRevenue   = @(16294, 12159, 8201, 16771, 11316)
}
$workingCapitalLines = @('Receivables', 'Inventory', 'OtherAssets', 'PayablesAccrued', 'CardPayables', 'OtherLiabilities')
$equity = @(6748, 4351, 3071, 1827) # FY25 through FY22.
$septemberEquity = @(8200, 6218) # 2026 and 2025.
$commonShares = 50696802 # November 4 cover-page count.
$incrementalShares = 112 # Latest quarterly diluted-minus-basic shares, used as a proxy.
$shortTermLiquidity = @(4010, 2740)
$undrawnCommittedRevolver = 400
$currentDebt = 6909
$bond2031Principal = 700 - 70 - 81 - 13
$segmentDirect = @(2075, 1171, 2481, 176)

function Get-TrailingValue($values) {
    $values[0] + $values[3] - $values[4]
}

$financials['WorkingCapitalInvestment'] = @(for ($column = 0; $column -lt 5; $column++) {
    -($workingCapitalLines | ForEach-Object { $financials[$_][$column] } | Measure-Object -Sum).Sum
})

foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    '{0}: TTM {1}; FY25 {2}; FY24 {3}; FY23 {4}; 9M26 {5}; 9M25 {6}' -f $line,
        (Get-TrailingValue $values), $values[0], $values[1], $values[2], $values[3], $values[4]
}

$trailingProfit = Get-TrailingValue $financials.NetIncome
'Annual ROE FY25/FY24/FY23: {0:P1} / {1:P1} / {2:P1}' -f @(for ($year = 0; $year -lt 3; $year++) {
    $financials.NetIncome[$year] / (($equity[$year] + $equity[$year + 1]) / 2)
})
'TTM ROE: {0:P1}' -f ($trailingProfit / (($septemberEquity[0] + $septemberEquity[1]) / 2))
'Point-in-time diluted estimate: {0:N0}' -f ($commonShares + $incrementalShares)
'Cash plus short-term investments after specified restrictions, dollars millions: {0}' -f ($shortTermLiquidity[0] + $shortTermLiquidity[1])
'Near-term liquidity including committed revolver/current financial debt: {0:N2}x' -f (($shortTermLiquidity[0] + $shortTermLiquidity[1] + $undrawnCommittedRevolver) / $currentDebt)
'TTM above-operating-funding interest coverage: {0:N1}x' -f ((Get-TrailingValue $financials.OperatingIncome) / (Get-TrailingValue $financials.InterestLosses))
'2031 senior notes face principal remaining, dollars millions: {0}' -f $bond2031Principal
'FY25 unallocated costs, dollars millions: {0}' -f ($financials.OperatingIncome[0] - ($segmentDirect | Measure-Object -Sum).Sum)
