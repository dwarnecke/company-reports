$ErrorActionPreference = 'Stop'

# Each array is FY2025, FY2024, FY2023, 9M2026, 9M2025.
# FY2025 10-K Items 7 and 8; September 2026 10-Q Items 1 and 2.
$inputs = [ordered]@{
    'GAAP gross revenue' = @(4180, 3331, 2565, 3735, 2991)
    'Revenue less network fees' = @(1981, 1355, 940.4, 1821, 1371)
    'Payments revenue' = @(3471, 2990, 2386, 3063, 2552)
    'Tax-free shopping revenue' = @(255, 0, 0, 358, 130)
    'Subscription and other revenue' = @(454, 341, 179, 314, 309)
    'Operating income' = @(351, 247, 115, 275, 223)
    'Consolidated net income' = @(147, 295, 123, 76, 94)
    'Parent net income' = @(119, 230, 86, 75, 79)
    'Net income to common' = @(79, 230, 86, 28, 54)
    'D&A' = @(432, 297, 215, 403, 298)
    'Property and equipment' = @(10, 7, 14, 17, 9)
    'Merchant leased equipment' = @(125, 101, 78, 96, 89)
    'Software' = @(99, 65, 44, 90, 68)
    'Receivables CFO change' = @(5, -75, -53, -13, -7)
    'Prepaids CFO change' = @(-5, -2, 0, -2, 1)
    'Payables CFO change' = @(4, 25, 15, -35, 0)
    'Accruals CFO change' = @(-4, 42, 2, 10, -12)
    'Capitalized customer acquisition' = @(61, 39, 34, 56, 41)
    'SBC' = @(82, 65, 57, 66, 57)
    'Acquisitions net of acquired cash' = @(2745, 555, 170, -42, 2568)
    'Acquisition of noncontrolling interests' = @(47, 0, 0, 6, 47)
    'Standalone intangibles' = @(0, 0, 2, 0, 0)
    'Residual commissions purchased' = @(27, 16, 9, 4, 20)
    'Operating cash flow' = @(634, 500, 346, 418, 410)
    'Interest expense' = @(190, 62, 32, 208, 129)
    'Volume in USD billions' = @(209, 165, 109.034, 178, 150)
    'Adjusted EBITDA' = @(970, 678, 459.9, 828, 666)
}
# FY2019 to FY2022, 2020 and 2022 Forms 10-K. Prepaids include inventory
# and contract balances in the historical core working-capital calculation.
$historicalGross = [decimal[]]@(731.4, 766.9, 1367.5, 1993.6)
$historicalEbit = [decimal[]]@(-4.4, -57.6, -49.2, 94.7)
$historicalCapex = @(@(8.2, 0, 8.4), @(4.8, 14.5, 9.7), @(8.2, 45.9, 21), @(8, 53.8, 42.7))
$historicalWc = @(@(-18.6, -2.4, -2.7, -1.7, 12.3, 6), @(-19.3, -1.8, 1.2, -2, -5.3),
    @(-120.7, -0.7, 1.8, 56.5, 5.1), @(4.1, -1.5, 2.8, 37.3, 8.1))
[decimal]$testFactor = 1
foreach ($period in 1..2) { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne [decimal]100) { throw 'Decimal check failed' }

function Get-Bridge([decimal[]]$values) {
    @(($values[0] + $values[3] - $values[4]), $values[0], $values[1], $values[2])
}

$bridged = [ordered]@{}
foreach ($item in $inputs.GetEnumerator()) {
    $bridged[$item.Key] = Get-Bridge $item.Value
}
$capex = foreach ($i in 0..3) {
    $bridged['Property and equipment'][$i] + $bridged['Merchant leased equipment'][$i] + $bridged['Software'][$i]
}
$workingCapital = foreach ($i in 0..3) {
    -($bridged['Receivables CFO change'][$i] + $bridged['Prepaids CFO change'][$i] +
      $bridged['Payables CFO change'][$i] + $bridged['Accruals CFO change'][$i])
}
$bridged['Capex including software'] = $capex
$bridged['Core working capital investment'] = $workingCapital
foreach ($row in $bridged.GetEnumerator()) {
    '{0} | {1}' -f $row.Key, ($row.Value -join ' | ')
}
'LTM gross operating margin % | {0:N2}' -f (100 * $bridged['Operating income'][0] / $bridged['GAAP gross revenue'][0])
'LTM gross interest coverage | {0:N2}' -f ($bridged['Operating income'][0] / $bridged['Interest expense'][0])
'LTM operating EBITDA coverage | {0:N2}' -f (($bridged['Operating income'][0] + $bridged['D&A'][0]) / $bridged['Interest expense'][0])
'LTM payments revenue before and after network fees, bps of volume | {0:N2} | {1:N2}' -f (
    10 * $bridged['Payments revenue'][0] / $bridged['Volume in USD billions'][0]),
    (10 * ($bridged['Payments revenue'][0] - $bridged['GAAP gross revenue'][0] + $bridged['Revenue less network fees'][0]) /
    $bridged['Volume in USD billions'][0])
[decimal]$cycleMarginSum = 0
foreach ($i in 0..3) {
    [decimal]$margin = $historicalEbit[$i] / $historicalGross[$i]
    [decimal]$historicalCapexSum = 0
    foreach ($item in $historicalCapex[$i]) { $historicalCapexSum += [decimal]$item }
    [decimal]$historicalWcUse = 0
    foreach ($item in $historicalWc[$i]) { $historicalWcUse -= [decimal]$item }
    $cycleMarginSum += $margin
    'FY{0} capex {1:N1}, WC use {2:N1}, EBIT margin {3:P2}' -f (2019 + $i), $historicalCapexSum, $historicalWcUse, $margin
}
'FY2019 to FY2022 simple average operating margin | {0:P2}' -f ($cycleMarginSum / 4)
