$ErrorActionPreference = 'Stop'

# USD billions. FY2025, FY2024, FY2023, 9M2026, 9M2025 in each vector.
# JPM FY2025 10-K pp. 165, 169 and Notes 15 and 32. JPM 3Q26 10-Q pp. 92, 96 and Notes 14 and 18.
$source = [ordered]@{
    Revenue = [decimal[]]@(182.447,177.556,158.104,157.355,136.649)
    NII = [decimal[]]@(95.443,92.583,89.267,77.913,70.448)
    Opex = [decimal[]]@(95.640,91.797,87.172,81.461,71.657)
    Provision = [decimal[]]@(14.212,10.678,9.320,7.765,9.557)
    FiledPretax = [decimal[]]@(72.595,75.081,61.612,68.129,55.435)
    Taxes = [decimal[]]@(15.547,16.610,12.060,15.175,11.412)
    FiledNet = [decimal[]]@(57.048,58.471,49.552,52.954,44.023)
    CommonIncome = [decimal[]]@(55.681,56.868,47.760,51.837,42.991)
    Da = [decimal[]]@(8.821,7.938,7.512,7.584,6.509)
    Sbc = [decimal[]]@(3.614,3.504,3.117,3.446,2.922)
    TradingAssets = [decimal[]]@(-156.461,-95.729,-74.091,-292.539,-304.983)
    BorrowedSecurities = [decimal[]]@(-66.648,-18.762,-14.902,-43.680,-28.828)
    Receivables = [decimal[]]@(-11.514,5.735,19.928,-54.566,-41.383)
    OtherAssets = [decimal[]]@(-12.582,-7.650,32.970,-24.123,-7.559)
    TradingLiabilities = [decimal[]]@(23.134,2.276,5.315,88.826,48.148)
    OtherLiabilities = [decimal[]]@(5.270,-0.090,-25.388,53.645,5.984)
    HfsOriginations = [decimal[]]@(-260.772,-212.238,-115.245,-219.486,-183.408)
    HfsProceeds = [decimal[]]@(235.232,205.303,116.430,220.382,171.286)
    HfiOther = [decimal[]]@(-188.497,-83.176,-88.343,-147.350,-124.402)
    HfiProceeds = [decimal[]]@(57.565,57.921,47.312,45.455,40.946)
    OtherInvesting = [decimal[]]@(-12.665,-2.146,-16.740,-5.554,-9.393)
    ChangeInOperatingCash = [decimal[]]@(-147.782,-42.012,12.974,-203.883,-267.506)
    PurchasedMsrs = [decimal[]]@(0.624,0.601,1.028,0.041,0.526)
    FirstRepublicCash = [decimal[]]@(0,-2.362,-9.920,0,0)
}
$annualSegments25 = [decimal[]]@(76.029,78.454,24.073,7.025,-3.134)
$annualSegmentPretax25 = [decimal[]]@(24.269,37.623,8.644,5.193,-3.134)
$annualSegments24 = [decimal[]]@(71.507,70.114,21.578,17.394,-3.037)
$q3LongDebtRate = [decimal]0.0486
$debtAtSeptember = [decimal]246.679
$visaGain = [decimal]4.600
$otherEquityMark = [decimal]0.763 + [decimal]0.263
$treasuryLoss = [decimal]0.658
$appleReserves = [decimal]2.200
$ttmFdicRelease = [decimal]0.763 - [decimal]0.437

# Funding classification from 03-model applied to the 2024/25 10-K funding tables.
# Order is FY2023, FY2024, FY2025.
$yearEndSenior = [decimal[]]@(191.202,203.639,210.571)
$yearEndSub = [decimal[]]@(19.708,16.060,20.101)
$yearEndPaper = [decimal[]]@(14.737,14.932,12.111)
$yearEndEquity = [decimal[]]@(327.878,344.758,362.438)
$interestProxy = [decimal]0.049
$pretaxNormalizations = [decimal[]]@(-6.900,2.200)
$taxNormalizationAdjustments = [decimal[]]@(0,0.774)

function Total([decimal[]]$Items) {
    $amount = [decimal]0
    foreach ($item in $Items) { $amount += $item }
    $amount
}

$check = [decimal]121
for ($i = 0; $i -lt 2; $i++) { $check /= [decimal]1.10 }
if ($check -ne 100) { throw 'Known calculation failed.' }
if ((Total $annualSegments25) -ne $source.Revenue[0] -or
    (Total $annualSegmentPretax25) -ne $source.FiledPretax[0] -or
    (Total $annualSegments24) -ne $source.Revenue[1]) { throw 'Managed segment reconciling totals failed.' }

for ($i = 0; $i -lt 5; $i++) {
    $pretax = $source.Revenue[$i] - $source.Opex[$i] - $source.Provision[$i]
    if ($pretax -ne $source.FiledPretax[$i] -or $pretax - $source.Taxes[$i] -ne $source.FiledNet[$i]) {
        throw "Filed source column $i did not reconcile."
    }
}
$ttm = @{}
foreach ($line in $source.Keys) {
    $ttm[$line] = $source[$line][0] - $source[$line][4] + $source[$line][3]
}
$pretax = $ttm.Revenue - $ttm.Opex - $ttm.Provision
$net = $pretax - $ttm.Taxes
$sixLine = -(Total @($ttm.TradingAssets,$ttm.BorrowedSecurities,$ttm.Receivables,$ttm.OtherAssets,
    $ttm.TradingLiabilities,$ttm.OtherLiabilities))
$heldForSale = -($ttm.HfsOriginations + $ttm.HfsProceeds)
$heldForInvestment = -($ttm.HfiOther + $ttm.HfiProceeds)
$normRevenue = $ttm.Revenue - $visaGain - $otherEquityMark + $treasuryLoss
$normPretax = $pretax - $visaGain - $otherEquityMark + $treasuryLoss + $appleReserves - $ttmFdicRelease
$interest = $debtAtSeptember * $q3LongDebtRate
$normMargin = ($normPretax + $interest) / ($normRevenue + $interest)
$trailingShares = ([decimal]2740.5 * [decimal]92 + [decimal]2699.1 * [decimal]273) / [decimal]365
'TTM GAAP net revenue {0:F3} | NII {1:F3} | expense {2:F3} | provision {3:F3} | pre-provision profit {4:F3} | pretax {5:F3} | taxes {6:F3} | net income {7:F3} | common income {8:F3}' -f $ttm.Revenue,$ttm.NII,$ttm.Opex,$ttm.Provision,($ttm.Revenue-$ttm.Opex),$pretax,$ttm.Taxes,$net,$ttm.CommonIncome
'TTM D&A {0:F3} | SBC {1:F3} | WC cash proxy {2:F3} | HFS investment {3:F3} | HFI investment {4:F3} | other investing cash {5:F3} | MSR purchases {6:F3} | CFO {7:F3} | First Republic cash {8:F3} | diluted share average (million) {9:F3}' -f $ttm.Da,$ttm.Sbc,$sixLine,$heldForSale,$heldForInvestment,$ttm.OtherInvesting,$ttm.PurchasedMsrs,$ttm.ChangeInOperatingCash,$ttm.FirstRepublicCash,$trailingShares
'Selected normalization | net revenue {0:F3} | GAAP pretax {1:F3} | pre-financing EBIT margin {2:P4} | estimated financing interest {3:F3}' -f $normRevenue,$normPretax,$normMargin,$interest

for ($yearIndex = 0; $yearIndex -lt 2; $yearIndex++) {
    $previousDebt = $yearEndSenior[$yearIndex] + $yearEndSub[$yearIndex] + $yearEndPaper[$yearIndex]
    $currentDebt = $yearEndSenior[$yearIndex + 1] + $yearEndSub[$yearIndex + 1] + $yearEndPaper[$yearIndex + 1]
    $averageDebt = ($previousDebt + $currentDebt) / [decimal]2
    $averageCapital = $averageDebt + ($yearEndEquity[$yearIndex] + $yearEndEquity[$yearIndex + 1]) / [decimal]2
    $f = 1 - $yearIndex
    $ebit = $source.FiledPretax[$f] + $averageDebt * $interestProxy
    $reportedTax = $source.Taxes[$f] / $source.FiledPretax[$f]
    $normalizedTax = ($source.Taxes[$f] + $taxNormalizationAdjustments[$yearIndex]) / $source.FiledPretax[$f]
    $return = $ebit * ([decimal]1 - $reportedTax) / $averageCapital
    $normalizedReturn = ($ebit + $pretaxNormalizations[$yearIndex]) * ([decimal]1 - $normalizedTax) / $averageCapital
    '{0} average finance capital {1:F6} | estimated NOPAT {2:F6} | reported-input ROIC {3:P4} | selective normalized ROIC {4:P4}' -f (2024+$yearIndex),$averageCapital,($ebit*([decimal]1-$reportedTax)),$return,$normalizedReturn
}
