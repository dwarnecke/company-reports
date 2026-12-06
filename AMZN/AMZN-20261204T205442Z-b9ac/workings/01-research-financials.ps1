$ErrorActionPreference = 'Stop'

# Amazon FY25 10-K, Q3 2026 10-Q and Q3 2026 Exhibit 99.1. USD millions unless noted.
# Columns are TTM September 2026, FY 2025, FY 2024 and FY 2023.
$sales = [decimal[]]@(797455, 716924, 637959, 574785)
$ebit = [decimal[]]@(104366, 79975, 68593, 36852)
$netIncome = [decimal[]]@(134779, 77670, 59248, 30425)
$interest = [decimal[]]@(4484, 2274, 2406, 3182)
$depreciation = [decimal[]]@(79353, 65756, 52795, 48663)
$sbc = [decimal[]]@(19873, 19467, 22011, 24023)
$cfo = [decimal[]]@(168300, 139514, 115877, 84946)
$cashPpe = [decimal[]]@(215192, 131819, 82999, 52729)
$proceeds = [decimal[]]@(4535, 3499, 5341, 4596)
$investments = [decimal[]]@(65156, 3841, 7082, 5839)
$financeLeaseAdditions = [decimal[]]@(4543, 2911, 854, 642)
$operatingLeaseAdditions = [decimal[]]@(27247, 19930, 15424, 14052)
$unpaidPpeChange = [decimal[]]@(26779, 10155, 7039, -1414)
$segmentPpe = [decimal[]]@(242167, 142352, 85752, 48344)
$inventoryEffect = [decimal[]]@(-1611, -3002, -1884, 1449)
$receivablesEffect = [decimal[]]@(-21559, -7333, -3249, -8348)
$otherAssetsEffect = [decimal[]]@(-18385, -15632, -14483, -12265)
$payablesEffect = [decimal[]]@(13272, 11231, 2972, 5473)
$accrualsEffect = [decimal[]]@(-7918, -5019, -2904, -2428)
$unearnedEffect = [decimal[]]@(3164, -214, 4007, 4578)
$basicOctober = [decimal]10813.138306
$q3AwardIncrement = [decimal]132
$q3OperatingIncome = [decimal]28076
$q3Interest = [decimal]1691
$awsAsset2023 = [decimal]108533
$awsAsset2024 = [decimal]155953
$awsAsset2025 = [decimal]252588
$awsEbit2024 = [decimal]39834
$awsEbit2025 = [decimal]45606
$buybackSpend2022 = [decimal]6000
$buybackShares2022 = [decimal]46.2
$faceDebtSeptember = [decimal]180887
$currentCashAndSecurities = [decimal]114226
$convertiblePrincipal = [decimal]13000
$convertibleNet = [decimal]12960
$cappedCallCost = [decimal]1385
$convertibleCoupon = [decimal]0.0075
$cyclicSales = [decimal[]]@(14835, 19166, 24509, 34204, 280522, 386064, 469822, 513983, 574785)
$cyclicEbit = [decimal[]]@(655, 842, 1129, 1406, 14541, 22899, 24879, 12248, 36852)
$cyclicYears = @(2007, 2008, 2009, 2010, 2019, 2020, 2021, 2022, 2023)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or ([decimal]110 / [decimal]100) -ne [decimal]1.1) {
    throw 'Decimal arithmetic check failed.'
}
'Decimal arithmetic check passed.'
'| Line | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
'|---|---:|---:|---:|---:|'
$workingCapital = [decimal[]]@(0, 0, 0, 0)
$operatingAssetUse = [decimal[]]@(0, 0, 0, 0)
$netPpe = [decimal[]]@(0, 0, 0, 0)
$freeCash = [decimal[]]@(0, 0, 0, 0)
for ($i = 0; $i -lt $sales.Count; $i++) {
    $workingCapital[$i] = -($inventoryEffect[$i] + $receivablesEffect[$i] + $payablesEffect[$i] + $accrualsEffect[$i] + $unearnedEffect[$i])
    $operatingAssetUse[$i] = $workingCapital[$i] - $otherAssetsEffect[$i]
    $netPpe[$i] = $cashPpe[$i] - $proceeds[$i]
    $freeCash[$i] = $cfo[$i] - $netPpe[$i]
}
$rows = [ordered]@{
    'Revenue' = $sales
    'Operating income' = $ebit
    'Net income' = $netIncome
    'D&A, including leases, content and other' = $depreciation
    'SBC' = $sbc
    'Cash PP&E purchases, gross' = $cashPpe
    'PP&E sale proceeds and incentives' = $proceeds
    'Cash capex, net' = $netPpe
    'Working-capital investment proxy, excluding other assets' = $workingCapital
    'Other operating assets cash use' = ($otherAssetsEffect | ForEach-Object { -$_ })
    'Total change in operating assets and liabilities, cash use' = $operatingAssetUse
    'Acquisitions, nonmarketable investments and other, bundled cash use' = $investments
    'Finance-lease PP&E additions' = $financeLeaseAdditions
    'Operating-lease asset additions' = $operatingLeaseAdditions
    'Increase in PP&E acquired but unpaid' = $unpaidPpeChange
    'Net PP&E additions, including noncash activity' = $segmentPpe
    'Operating cash flow' = $cfo
    'Company-defined free cash flow' = $freeCash
    'Gross interest expense' = $interest
}
foreach ($row in $rows.GetEnumerator()) {
    $billions = $row.Value | ForEach-Object { ([decimal]$_ / [decimal]1000).ToString('0.000') }
    '| ' + $row.Key + ' | ' + ($billions -join ' | ') + ' |'
}
'Estimated diluted shares, millions: {0:0.000}' -f ($basicOctober + $q3AwardIncrement)
'EBIT/gross interest, TTM: {0:0.00}x; Q3: {1:0.00}x' -f ($ebit[0] / $interest[0]), ($q3OperatingIncome / $q3Interest)
'AWS EBIT/average segment assets (pre-tax proxy), 2024: {0:P1}; 2025: {1:P1}' -f ($awsEbit2024 / (($awsAsset2023 + $awsAsset2024) / [decimal]2)), ($awsEbit2025 / (($awsAsset2024 + $awsAsset2025) / [decimal]2))
'AWS incremental EBIT/added year-end segment assets, FY25: {0:P1}' -f (($awsEbit2025 - $awsEbit2024) / ($awsAsset2025 - $awsAsset2024))
'2022 buyback average: USD {0:0.00}' -f ($buybackSpend2022 / $buybackShares2022)
'Convertible pro forma face debt and liquidity, in USD millions: {0:0.000} and {1:0.000}' -f ($faceDebtSeptember + $convertiblePrincipal), ($currentCashAndSecurities + $convertibleNet - $cappedCallCost)
'Convertible incremental annual coupon, in USD millions: {0:0.000}' -f ($convertiblePrincipal * $convertibleCoupon)
$cycle1MarginSum = [decimal]0
$cycle2MarginSum = [decimal]0
$cycle3MarginSum = [decimal]0
for ($i = 0; $i -lt $cyclicYears.Count; $i++) {
    $margin = $cyclicEbit[$i] / $cyclicSales[$i]
    '{0} operating margin: {1:P2}' -f $cyclicYears[$i], $margin
    if ($i -le 3) { $cycle1MarginSum += $margin }
    if ($i -ge 4 -and $i -le 5) { $cycle2MarginSum += $margin }
    if ($i -ge 6) { $cycle3MarginSum += $margin }
}
'Cycle operating-margin averages (2007-10, 2019-20, 2021-23): {0:P2}, {1:P2}, {2:P2}' -f ($cycle1MarginSum / [decimal]4), ($cycle2MarginSum / [decimal]2), ($cycle3MarginSum / [decimal]3)
