$ErrorActionPreference = 'Stop'

# FY2026 Form 10-K, amounts in USD millions, ordered FY2026, FY2025, FY2024.
$years = 2026, 2025, 2024
$revenue = [decimal[]](2534.873, 1990.869, 1717.526)
$operatingIncome = [decimal[]](1265.694, 924.850, 733.629)
$netIncome = [decimal[]](834.967, 651.946, 512.811)
$operatingCash = [decimal[]](1072.065, 778.807, 632.964)
$propertyCapex = [decimal[]](2.140, 8.922, 8.884)
$capitalizedSoftware = [decimal[]](35.550, 30.485, 16.667)
$restructuring = [decimal[]](27.293, 10.922, 0)
$litigationAccrual = [decimal[]](65, 0, 0)
$equitySaleGain = [decimal[]](47.927, 0, 0)
$receivables = [decimal[]](-62.346, -100.377, -34.144)
$prepaids = [decimal[]](-1.496, 0.610, -14.034)
$payables = [decimal[]](2.365, 9.849, 3.316)
$compensation = [decimal[]](7.187, 10.065, 3.195)
$otherLiabilities = [decimal[]](72.896, 31.566, 7.216)
$deferredRevenue = [decimal[]](32.610, 29.740, 13.966)
$scoresRevenue = [decimal[]](1652.222, 1168.575, 919.650)
$softwareRevenue = [decimal[]](882.651, 822.294, 797.876)
$scoresIncome = [decimal[]](1489.862, 1026.243, 813.354)
$softwareIncome = [decimal[]](249.621, 247.694, 257.529)
$fy26Interest = [decimal]223.314
$creditFacility = [decimal]1000
$creditUsed = [decimal]700
$termLoan = [decimal]1185
$notes = [decimal]3400
$cash = [decimal]217.599
$termRate = [decimal]0.05761
$creditRate = [decimal]0.05873
$notesCouponCash = [decimal]188.500
$filedShares = [decimal]21.380929
$quarterlyBasicShares = [decimal]21.446
$quarterlyDilutedShares = [decimal]21.559
$annualIncrementalDilution = [decimal]0.125
$settledBuybackCash = [decimal[]](3045.991, 1414.502, 821.702)
$repurchaseEquityCost = [decimal[]](3055.737, 1419.527, 833.272)
$sharesRepurchased = [decimal[]](2.514, 0.833, 0.606)
$asrCost = [decimal]1500
$asrShares = [decimal]1.284743
$fy23EndShares = [decimal]24.770
$openingCapitalizedCommission = [decimal[]](63.2, 60.5, 58.6)
$closingCapitalizedCommission = [decimal[]](64.4, 63.2, 60.5)
$commissionAmortization = [decimal[]](10.8, 9.9, 9.2)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal check: 0.1 + 0.2 = 0.3'
$cumulativeCashAfterCapex = [decimal]0
$cumulativeRepurchaseCash = [decimal]0
for ($i = 0; $i -lt $years.Count; $i++) {
    $narrowCashChange = $receivables[$i] + $prepaids[$i] + $payables[$i] + $compensation[$i] + $deferredRevenue[$i]
    $totalCashChange = $narrowCashChange + $otherLiabilities[$i]
    $capex = $propertyCapex[$i] + $capitalizedSoftware[$i]
    $cumulativeCashAfterCapex += $operatingCash[$i] - $capex
    $cumulativeRepurchaseCash += $settledBuybackCash[$i]
    $adjustedOperatingIncome = $operatingIncome[$i] + $restructuring[$i] + $litigationAccrual[$i]
    'FY{0}: WC investment {1:N3}; ex settlement {2:N3}; ex all other liabilities {3:N3}; total capex {4:N3}; CFO less capex {5:N3}; EBIT margin {6:P2}; EBIT ex settlement and restructuring {7:N3}; Scores margin {8:P2}; Software margin {9:P2}; unallocated EBIT {10:N3}' -f $years[$i], (-$totalCashChange), (-$totalCashChange + $litigationAccrual[$i]), (-$narrowCashChange), $capex, ($operatingCash[$i] - $capex), ($operatingIncome[$i] / $revenue[$i]), $adjustedOperatingIncome, ($scoresIncome[$i] / $scoresRevenue[$i]), ($softwareIncome[$i] / $softwareRevenue[$i]), ($operatingIncome[$i] - $scoresIncome[$i] - $softwareIncome[$i])
    'FY{0} approximate accounting repurchase cost per share including excise tax: ${1:N0}' -f $years[$i], ($repurchaseEquityCost[$i] / $sharesRepurchased[$i])
    'FY{0} implied commission additions before other movements: {1:N1}' -f $years[$i], ($closingCapitalizedCommission[$i] - $openingCapitalizedCommission[$i] + $commissionAmortization[$i])
}
'FY26 net-interest coverage on reported EBIT: {0:N2}x' -f ($operatingIncome[0] / $fy26Interest)
'Illustrative annual interest from year-end draws and coupons: {0:N3}; coverage: {1:N2}x' -f ($notesCouponCash + $termLoan * $termRate + $creditUsed * $creditRate), ($operatingIncome[0] / ($notesCouponCash + $termLoan * $termRate + $creditUsed * $creditRate))
'FY26 pretax income ex litigation accrual and investment gain, including restructuring: {0:N3}' -f ([decimal]1100.050 + $litigationAccrual[0] - $equitySaleGain[0])
'FY26 principal debt: {0:N3}; net of cash: {1:N3}; unused revolving credit: {2:N3}' -f ($creditUsed + $termLoan + $notes), ($creditUsed + $termLoan + $notes - $cash), ($creditFacility - $creditUsed)
'Illustrative diluted shares in millions using Q4 incremental dilution: {0:N6}; using FY2026 dilution: {1:N6}' -f ($filedShares + $quarterlyDilutedShares - $quarterlyBasicShares), ($filedShares + $annualIncrementalDilution)
'FY2024-FY2026 cash paid on buybacks {0:N3} vs CFO after capex {1:N3}; basic shares change since FY2023 {2:P1}' -f $cumulativeRepurchaseCash, $cumulativeCashAfterCapex, ($filedShares / $fy23EndShares - 1)
'ASR cost per share ${0:N2}; term-loan initial annualized interest at FY26 ending rate {1:N3}' -f ($asrCost / $asrShares), ($asrCost * $termRate)
'FY2026 incremental segment margins: Scores {0:P1}; Software {1:P1}' -f (($scoresIncome[0] - $scoresIncome[1]) / ($scoresRevenue[0] - $scoresRevenue[1])), (($softwareIncome[0] - $softwareIncome[1]) / ($softwareRevenue[0] - $softwareRevenue[1]))
