$ErrorActionPreference = 'Stop'

# USD millions. FY inputs are from the 2025 20-F, F-8 and F-11.
# Interim inputs are from the 2026 Q3 6-K, exhibit 99.2, F-3 and F-8.
$rows = [ordered]@{
    'Revenue' = [decimal[]](529.8, 91.5, 9.8, 302.1, 1962.1)
    'Operating income (loss)' = [decimal[]](-611.7, -399.6, -285.7, -361.7, -253.5)
    'Net income (loss), continuing' = [decimal[]](9.8, -352.0, -299.0, 278.6, 393.3)
    'Net income (loss), consolidated' = [decimal[]](82.5, -641.4, 265.9, 351.3, 393.3)
    'D&A' = [decimal[]](417.9, 77.1, 29.3, 223.3, 826.4)
    'Cash PP&E and intangibles' = [decimal[]](4066.0, 807.5, 82.9, 2010.0, 15430.7)
    'SBC expense' = [decimal[]](83.2, 54.5, 28.8, 58.5, 196.5)
    'Product development expense' = [decimal[]](177.3, 114.8, 87.1, 124.2, 377.0)
    'Continuing operating cash flow' = [decimal[]](401.9, -269.9, -222.0, -432.4, 4231.1)
    'Cash business acquisitions, net' = [decimal[]](0, 0, 0, 0, 251.6)
    'Shares issued as Eigen acquisition consideration' = [decimal[]](0, 0, 0, 0, 298.7)
    'New right-of-use assets from leases, noncash' = [decimal[]](913.8, 40.5, 14.3, 481.8, 1332.6)
    'Equity investment in Toloka, net' = [decimal[]](42.7, 0, 0, 42.7, 0)
    'Nonmarketable equity purchases' = [decimal[]](50, 0, 0, 50, 0)
    'Financing advances to site counterparties' = [decimal[]](0, 0, 0, 0, 348.6)
    'Deferred-revenue cash-flow contribution' = [decimal[]](1565.8, 10.0, 1.9, -0.7, 7829.0)
    'Reported interest expense' = [decimal[]](61.5, 0, 0, 19.5, 295.3)
}
$workingCapitalCashFlows = @(
    [decimal[]](-714.6, -17.8, -29.0, 1565.8, -339.2, -101.8),
    [decimal[]](-9.8, -14.8, -28.0, 10.0, -23.7, -6.1),
    [decimal[]](2.3, -5.6, 1.5, 1.9, -7.8, 6.8),
    [decimal[]](-81.8, -5.9, -54.4, -0.7, -172.3, -109.0),
    [decimal[]](-3333.9, -119.0, -116.4, 7829.0, -842.3, -32.8)
)

function Get-Trailing([decimal[]]$Amounts) {
    $Amounts[0] - $Amounts[3] + $Amounts[4]
}

if ((Get-Trailing ([decimal[]](100, 90, 80, 75, 105))) -ne [decimal]130) {
    throw 'Trailing-year arithmetic check failed.'
}

$investment = foreach ($period in $workingCapitalCashFlows) {
    [decimal]$total = 0
    foreach ($cashFlow in $period) { $total -= $cashFlow }
    $total
}
$rows['Working-capital investment, including deferred revenue'] = [decimal[]]$investment
$investmentExcludingDeferred = for ($i = 0; $i -lt $investment.Count; $i++) {
    $investment[$i] + $rows['Deferred-revenue cash-flow contribution'][$i]
}
$rows['Working-capital investment, excluding deferred revenue'] = [decimal[]]$investmentExcludingDeferred
$lines = @(
    '| Line (USD millions) | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |',
    '|---|---:|---:|---:|---:|'
)
foreach ($row in $rows.GetEnumerator()) {
    $amounts = $row.Value
    $lines += '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $row.Key, (Get-Trailing $amounts), $amounts[0], $amounts[1], $amounts[2]
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
$lines
'Q3 EBIT / reported interest = {0:N2}x' -f ([decimal]50.4 / [decimal]112.5)
'TTM EBIT / reported interest = {0:N2}x' -f ((Get-Trailing $rows['Operating income (loss)']) / (Get-Trailing $rows['Reported interest expense']))
