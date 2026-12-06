$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions except dividends per share.
# SEC FY2025 10-K pp. 165, 169, Note 9 and Note 15.
# SEC 3Q26 10-Q pp. 3, 92, 96, Note 8, Note 14 and Note 18.
# Input order is FY2025, FY2024, FY2023, 9M2026, 9M2025.
$flows = [ordered]@{
    'Net revenue' = [decimal[]]@(182447, 177556, 158104, 157355, 136649)
    'Net interest income' = [decimal[]]@(95443, 92583, 89267, 77913, 70448)
    'Noninterest expense' = [decimal[]]@(95640, 91797, 87172, 81461, 71657)
    'Credit loss provision' = [decimal[]]@(14212, 10678, 9320, 7765, 9557)
    'Pretax income' = [decimal[]]@(72595, 75081, 61612, 68129, 55435)
    'Income tax expense' = [decimal[]]@(15547, 16610, 12060, 15175, 11412)
    'Net income' = [decimal[]]@(57048, 58471, 49552, 52954, 44023)
    'Net income applicable to common' = [decimal[]]@(55681, 56868, 47760, 51837, 42991)
    'D&A, cash flow statement' = [decimal[]]@(8821, 7938, 7512, 7584, 6509)
    'Share-based compensation expense' = [decimal[]]@(3614, 3504, 3117, 3446, 2922)
    'Trading assets change' = [decimal[]]@(-156461, -95729, -74091, -292539, -304983)
    'Securities borrowed change' = [decimal[]]@(-66648, -18762, -14902, -43680, -28828)
    'Accrued interest and accounts receivable change' = [decimal[]]@(-11514, 5735, 19928, -54566, -41383)
    'Other assets change' = [decimal[]]@(-12582, -7650, 32970, -24123, -7559)
    'Trading liabilities change' = [decimal[]]@(23134, 2276, 5315, 88826, 48148)
    'Accounts payable and other liabilities change' = [decimal[]]@(5270, -90, -25388, 53645, 5984)
    'Originations and purchases, held-for-sale loans' = [decimal[]]@(-260772, -212238, -115245, -219486, -183408)
    'Proceeds and paydowns, held-for-sale loans' = [decimal[]]@(235232, 205303, 116430, 220382, 171286)
    'Operating cash flow' = [decimal[]]@(-147782, -42012, 12974, -203883, -267506)
    'Sales and securitizations, held-for-investment loans' = [decimal[]]@(57565, 57921, 47312, 45455, 40946)
    'Other changes, held-for-investment loans' = [decimal[]]@(-188497, -83176, -88343, -147350, -124402)
    'All other investing cash flow, net' = [decimal[]]@(-12665, -2146, -16740, -5554, -9393)
    'Net cash used in First Republic acquisition' = [decimal[]]@(0, -2362, -9920, 0, 0)
    'Mortgage servicing rights purchases' = [decimal[]]@(624, 601, 1028, 41, 526)
    'Cash treasury stock repurchases' = [decimal[]]@(-31591, -18830, -9824, -16222, -23327)
    'Cash dividends paid including preferred' = [decimal[]]@(-16625, -14783, -13463, -13038, -12208)
    'Common dividends declared per share' = [decimal[]]@(5.80, 4.80, 4.10, 4.65, 4.30)
}

# Quarter-end shares and quarterly average increment are in millions.
$commonShares = [decimal]2655.609509
$q3DilutiveIncrement = [decimal]4.4
$q4DilutedAverage = [decimal]2740.5
$nineMonthDilutedAverage = [decimal]2699.1
$q4Days = [decimal]92
$nineMonthDays = [decimal]273
$reportedQ3Equity = [decimal]372368
$reportedQ3Preferred = [decimal]21040
$reportedCet1Capital = [decimal]304146
$standardizedRiskWeightedAssets = [decimal]2177516
$cet1Requirement = [decimal]0.115
$fy2025FdicAssessmentRelease = [decimal]763
$nineMonth2025FdicAssessmentRelease = [decimal]437
$nineMonth2026Aum = [decimal]5210
$fy2025Aum = [decimal]4791
$nineMonth2026AumMarketAndOther = [decimal]187

# FY2025 10-K Note 32. Managed amounts include the tax-equivalent adjustment.
$fy2025SegmentRevenue = [decimal[]]@(76029, 78454, 24073, 7025, -3134)
$fy2025SegmentPretax = [decimal[]]@(24269, 37623, 8644, 5193, -3134)
$fy2024SegmentRevenue = [decimal[]]@(71507, 70114, 21578, 17394, -3037)
$fy2025LongTermDebt = [decimal]435206
$fy2025LongTermDebtAfterFiveYears = [decimal]160299

# FY2022 Form 10-K consolidated income, cash flows and employee share-based incentives.
# Input order is FY2022, FY2021, FY2020.
$cycleRevenue = [decimal[]]@(128695, 121649, 119951)
$cycleNoninterestExpense = [decimal[]]@(76140, 71343, 66656)
$cycleCreditProvision = [decimal[]]@(6389, -9256, 17480)
$cycleTradingAssets = [decimal[]]@(-31449, 85710, -148749)
$cycleSecuritiesBorrowed = [decimal[]]@(20203, -45635, -20734)
$cycleReceivables = [decimal[]]@(-22970, -12401, -18012)
$cycleOtherAssets = [decimal[]]@(-2882, -11745, -42430)
$cycleTradingLiabilities = [decimal[]]@(11170, -23190, 77198)
$cyclePayablesAndOtherLiabilities = [decimal[]]@(58614, 43162, 7415)

# Sanity-check decimal arithmetic and sequential discounting before using any inputs.
$discount = [decimal]1
for ($period = 0; $period -lt 2; $period++) {
    $discount = $discount * [decimal]1.10
}
if (([decimal]121 / $discount) -ne [decimal]100) {
    throw 'Decimal discounting check failed.'
}

$flows['Pre-provision profit'] = [decimal[]]::new(5)
$flows['Operating balance investment, six cash-flow rows'] = [decimal[]]::new(5)
$flows['Held-for-sale loan investment, net cash'] = [decimal[]]::new(5)
$flows['Held-for-investment loan investment, net cash'] = [decimal[]]::new(5)
for ($i = 0; $i -lt 5; $i++) {
    $flows['Pre-provision profit'][$i] = $flows['Net revenue'][$i] - $flows['Noninterest expense'][$i]
    if (($flows['Pre-provision profit'][$i] - $flows['Credit loss provision'][$i]) -ne $flows['Pretax income'][$i]) {
        throw "Pretax income does not reconcile in column $i."
    }
    if (($flows['Pretax income'][$i] - $flows['Income tax expense'][$i]) -ne $flows['Net income'][$i]) {
        throw "Net income does not reconcile in column $i."
    }
    $flows['Operating balance investment, six cash-flow rows'][$i] = -(
        $flows['Trading assets change'][$i] + $flows['Securities borrowed change'][$i] +
        $flows['Accrued interest and accounts receivable change'][$i] + $flows['Other assets change'][$i] +
        $flows['Trading liabilities change'][$i] + $flows['Accounts payable and other liabilities change'][$i]
    )
    $flows['Held-for-sale loan investment, net cash'][$i] = -(
        $flows['Originations and purchases, held-for-sale loans'][$i] + $flows['Proceeds and paydowns, held-for-sale loans'][$i]
    )
    $flows['Held-for-investment loan investment, net cash'][$i] = -(
        $flows['Sales and securitizations, held-for-investment loans'][$i] + $flows['Other changes, held-for-investment loans'][$i]
    )
}

$segmentRevenue2025 = [decimal]0
$segmentPretax2025 = [decimal]0
$segmentRevenue2024 = [decimal]0
for ($i = 0; $i -lt $fy2025SegmentRevenue.Count; $i++) {
    $segmentRevenue2025 += $fy2025SegmentRevenue[$i]
    $segmentPretax2025 += $fy2025SegmentPretax[$i]
    $segmentRevenue2024 += $fy2024SegmentRevenue[$i]
}
if (($segmentRevenue2025 -ne $flows['Net revenue'][0]) -or
    ($segmentPretax2025 -ne $flows['Pretax income'][0]) -or
    ($segmentRevenue2024 -ne $flows['Net revenue'][1])) {
    throw 'Segment bridge does not reconcile.'
}

'Decimal check: 121 discounted twice at 10% = 100'
'Line | TTM 2026-09-30 | FY2025 | FY2024 | FY2023 | 9M2026 | 9M2025'
foreach ($entry in $flows.GetEnumerator()) {
    $values = $entry.Value
    $ttm = $values[0] + $values[3] - $values[4]
    '{0} | {1} | {2} | {3} | {4} | {5} | {6}' -f $entry.Key, $ttm, $values[0], $values[1], $values[2], $values[3], $values[4]
}
$ttmDilutedAverage = ($q4DilutedAverage * $q4Days + $nineMonthDilutedAverage * $nineMonthDays) /
    ($q4Days + $nineMonthDays)
'TTM day-weighted diluted average, millions: {0:F3}' -f $ttmDilutedAverage
'September common shares plus quarterly average dilution, millions: {0:F6}' -f ($commonShares + $q3DilutiveIncrement)
'September common book equity, USD millions: {0}' -f ($reportedQ3Equity - $reportedQ3Preferred)
'September CET1 above the standardized regulatory requirement, USD millions: {0:F2}' -f (
    $reportedCet1Capital - $cet1Requirement * $standardizedRiskWeightedAssets
)
'December 2025 long-term debt due within five years, USD millions: {0}' -f ($fy2025LongTermDebt - $fy2025LongTermDebtAfterFiveYears)
'4Q25 FDIC special assessment accrual release, USD millions: {0}' -f (
    $fy2025FdicAssessmentRelease - $nineMonth2025FdicAssessmentRelease
)
'9M26 AWM net assets-under-management flows, USD billions: {0}' -f (
    $nineMonth2026Aum - $fy2025Aum - $nineMonth2026AumMarketAndOther
)

'Year | Pre-provision profit | Pretax income | Operating balance investment, six cash-flow rows'
for ($i = 0; $i -lt $cycleRevenue.Count; $i++) {
    $preProvisionProfit = $cycleRevenue[$i] - $cycleNoninterestExpense[$i]
    $pretaxIncome = $preProvisionProfit - $cycleCreditProvision[$i]
    $operatingBalanceInvestment = -(
        $cycleTradingAssets[$i] + $cycleSecuritiesBorrowed[$i] + $cycleReceivables[$i] +
        $cycleOtherAssets[$i] + $cycleTradingLiabilities[$i] + $cyclePayablesAndOtherLiabilities[$i]
    )
    '{0} | {1} | {2} | {3}' -f (2022 - $i), $preProvisionProfit, $pretaxIncome, $operatingBalanceInvestment
}
