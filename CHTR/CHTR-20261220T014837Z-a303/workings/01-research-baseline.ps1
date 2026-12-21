# USD millions, except actual shares and ratios. Inputs are filed unless annotated.
$ErrorActionPreference = 'Stop'
$annual = [ordered]@{
    Revenue = @(54774, 55085, 54607)
    OperatingIncome = @(12908, 13118, 12559)
    NetIncome = @(5766, 5853, 5261)
    ParentNetIncome = @(4987, 5083, 4557)
    DA = @(8711, 8673, 8696)
    Capex = @(11659, 11269, 11115)
    ReceivablesCash = @(-416, -129, -44)
    OtherAssetsCash = @(-517, -609, -572)
    PayablesCash = @(280, -310, 169)
    StockCompensation = @(673, 651, 692)
    CoxCashAcquisition = @(0, 0, 0)
    OtherInvestingOutflow = @(547, 481, 184)
    FranchiseImpairment = @(0, 0, 0)
    OtherOperatingExpense = @(416, 127, -53)
    DebtExtinguishmentGain = @(-28, 1, -3)
    NetInterest = @(5042, 5229, 5188)
    OperatingCash = @(16077, 14430, 14433)
    CapitalAccrualCash = @(586, 1096, 172)
    TreasuryStockPurchases = @(5132, 1213, 3215)
    UnitPurchases = @(373, 189, 427)
}
$nineMonths = @{
    Revenue = @(42045, 41173)
    OperatingIncome = @(2745, 9647)
    NetIncome = @(188, 4220)
    ParentNetIncome = @(58, 3655)
    DA = @(7029, 6517)
    Capex = @(8753, 8324)
    ReceivablesCash = @(-216, -334)
    OtherAssetsCash = @(-284, -355)
    PayablesCash = @(706, 446)
    StockCompensation = @(518, 530)
    CoxCashAcquisition = @(4158, 0)
    OtherInvestingOutflow = @(312, 497)
    FranchiseImpairment = @(6326, 0)
    OtherOperatingExpense = @(411, 323)
    DebtExtinguishmentGain = @(1630, -28)
    NetInterest = @(3873, 3772)
    OperatingCash = @(12256, 12316)
    CapitalAccrualCash = @(-488, 239)
    TreasuryStockPurchases = @(1899, 4366)
    UnitPurchases = @(0, 373)
}
$balanceSheet = @{
    2022 = @(97603, 0, 12549, 645)
    2023 = @(97777, 0, 14718, 709)
    2024 = @(93933, 1072, 19707, 459)
    2025 = @(94756, 1447, 20519, 477)
}
$standardTaxRate = 0.25 # Judgment, used consistently for this historical comparison.
$issuerShares = 177382160
$preferredEquivalents = 12567840
$preferredFace = 6000
$preferredDividendRate = 0.06875
$consolidatedDebtPrincipal = 108574
$cash = 573
$availableRevolver = 2400
$maturities = @(75, 2305, 6516, 7183, 16588, 9383, 6537, 6117, 6001, 3900, 2441)
$tender = @(
    @{ Year = 2061; Principal = 1274; PricePercent = 0.54371; Coupon = 0.0385 }
    @{ Year = 2062; Principal = 917; PricePercent = 0.54883; Coupon = 0.0395 }
    @{ Year = 2051; Principal = 528; PricePercent = 0.57670; Coupon = 0.0370 }
)
$combinedFY25 = 67359
$combinedNineMonths = @(49720, 50615)
$combinedLtmEbitda = 27299
$combinedLtmEbitdaBeforeTransition = 27479
$combinedLtmInterest = 6032
$combinedPriorQuarterRevenue = 16764
$combinedQuarterRevenue = 16505
$combinedPriorQuarterEbit = 3587
$combinedQuarterEbit = -3313
$combinedQuarterFranchiseImpairment = 6326
$proFormaPriorSubs = 35.212
$proFormaCurrentSubs = 34.314
$currentPassings = 70.706

$ttm = @{}
foreach ($line in $annual.Keys) {
    $ttm[$line] = $annual[$line][0] + $nineMonths[$line][0] - $nineMonths[$line][1]
    '{0}: {1:N0} | {2:N0} | {3:N0} | {4:N0}' -f $line, $ttm[$line], $annual[$line][0], $annual[$line][1], $annual[$line][2]
}
$workingCapital = @()
$freeCashFlow = @()
for ($i = 0; $i -lt 3; $i++) {
    $workingCapital += -($annual.ReceivablesCash[$i] + $annual.OtherAssetsCash[$i] + $annual.PayablesCash[$i])
    $freeCashFlow += $annual.OperatingCash[$i] - $annual.Capex[$i] + $annual.CapitalAccrualCash[$i]
    $year = 2025 - $i
    $end = $balanceSheet[$year]
    $start = $balanceSheet[($year - 1)]
    $averageCapital = ($end[0]+$end[1]+$end[2]-$end[3]+$start[0]+$start[1]+$start[2]-$start[3]) / 2
    '{0} average book invested capital {1:N1}, normalized tax ROIC {2:P2}' -f $year, $averageCapital, ($annual.OperatingIncome[$i]*(1-$standardTaxRate)/$averageCapital)
}
$ltmWorkingCapital = -($ttm.ReceivablesCash + $ttm.OtherAssetsCash + $ttm.PayablesCash)
$ltmFcf = $ttm.OperatingCash - $ttm.Capex + $ttm.CapitalAccrualCash
$combinedLtmRevenue = $combinedFY25 + $combinedNineMonths[0] - $combinedNineMonths[1]
$tenderPrincipal = ($tender | ForEach-Object { $_.Principal } | Measure-Object -Sum).Sum
$tenderCash = ($tender | ForEach-Object { $_.Principal * $_.PricePercent } | Measure-Object -Sum).Sum
$tenderCoupon = ($tender | ForEach-Object { $_.Principal * $_.Coupon } | Measure-Object -Sum).Sum
'Working capital investment: {0} | {1}' -f $ltmWorkingCapital, ($workingCapital -join ' | ')
'Free cash flow: {0} | {1}' -f $ltmFcf, ($freeCashFlow -join ' | ')
'Point-in-time diluted common excluding preferred: {0:N0}; accrued/paid annual preferred distributions at face {1:N1}' -f ($issuerShares-$preferredEquivalents), ($preferredFace*$preferredDividendRate)
'Reported liquidity {0:N0}; 2030 maturities {1:N0}; after 2036 before tender {2:N0}' -f ($cash+$availableRevolver), $maturities[4], ($consolidatedDebtPrincipal - ($maturities | Measure-Object -Sum).Sum)
'November tender principal {0:N0}; cash ex accrued interest {1:N1}; annual gross coupon saved {2:N1}; standalone net-debt effect {3:N1}' -f $tenderPrincipal, $tenderCash, $tenderCoupon, ($tenderPrincipal-$tenderCash)
'TTM EBIT/net interest {0:N2}x; impairment-adjusted {1:N2}x; pro forma adjusted EBITDA/net interest {2:N2}x' -f ($ttm.OperatingIncome/$ttm.NetInterest), (($ttm.OperatingIncome+$ttm.FranchiseImpairment)/$ttm.NetInterest), ($combinedLtmEbitda/$combinedLtmInterest)
'Pro forma LTM revenue {0:N0}; transition-adjusted EBITDA margin {1:P2}; quarterly comparable EBIT margins {2:P2} and {3:P2}' -f $combinedLtmRevenue, ($combinedLtmEbitdaBeforeTransition/$combinedLtmRevenue), ($combinedPriorQuarterEbit/$combinedPriorQuarterRevenue), (($combinedQuarterEbit+$combinedQuarterFranchiseImpairment)/$combinedQuarterRevenue)
'Combined subscriber change {0:P2}; passings penetration proxy {1:P2}' -f ($proFormaCurrentSubs/$proFormaPriorSubs-1), ($proFormaCurrentSubs/$currentPassings)
'FY23-FY25 revenue CAGR {0:P2}; recent combined 9M revenue YoY {1:P2}; LTM versus FY25 service-period difference {2:P2}' -f ([math]::Pow($annual.Revenue[0]/$annual.Revenue[2],0.5)-1), ($combinedNineMonths[0]/$combinedNineMonths[1]-1), ($combinedLtmRevenue/$combinedFY25-1)
