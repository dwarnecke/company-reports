$ErrorActionPreference = 'Stop'

# USD millions. Inputs follow FY25, FY24, FY23, 9M26, 9M25.
# Ionis 2025 Form 10-K F-5/F-8 and September 2026 Form 10-Q pp. 4/8.
$reported = [ordered]@{
    'Revenue' = @(943.711, 705.138, 787.647, 756.762, 740.381)
    'Direct net product sales' = @(115.315, 0, 0, 122.390, 58.091)
    'Royalty revenue' = @(285.529, 257.307, 272.803, 214.874, 209.811)
    'Other commercial revenue' = @(35.004, 35.769, 35.788, 25.375, 26.621)
    'Collaboration revenue' = @(465.785, 332.647, 352.657, 356.567, 413.387)
    'WAINUA joint development revenue' = @(42.078, 79.415, 126.399, 37.556, 32.471)
    'Operating income (loss)' = @(-381.684, -475.081, -353.730, -350.416, -167.225)
    'Net income (loss)' = @(-381.387, -453.897, -366.286, -317.145, -151.993)
    'Cost of sales' = @(15.909, 11.215, 9.133, 9.043, 7.952)
    'Depreciation' = @(10.008, 9.614, 10.292, 10.333, 6.749)
    'Amortization of other assets' = @(2.439, 2.336, 2.559, 2.096, 1.801)
    'Operating lease ROU amortization' = @(10.247, 10.040, 9.647, 10.514, 6.803)
    'PP&E purchases' = @(51.444, 45.280, 23.805, 50.556, 30.152)
    'Cash paid for licenses and other assets, net' = @(5.640, 5.061, 4.184, 5.139, 4.275)
    'SBC expensed' = @(133.874, 130.200, 105.809, 132.294, 90.554)
    'SBC capitalized' = @(1.790, 0.799, 0, 0.556, 1.435)
    'Research, development and patent expense' = @(915.619, 901.530, 899.625, 643.158, 635.973)
    'SG&A expense' = @(393.867, 267.474, 232.619, 454.977, 263.681)
    'Cash flow from operations' = @(-268.583, -500.947, -307.513, -406.705, -130.874)
    'Interest expense, excluding royalty financing' = @(17.262, 16.994, 12.660, 14.405, 12.434)
    'Royalty financing interest expense' = @(73.282, 73.457, 68.797, 38.972, 55.422)
    'Noncash royalties assigned' = @(52.452, 44.981, 44.628, 35.986, 38.478)
    'SPINRAZA royalty revenue' = @(212.280, 216.090, 240.379, 166.589, 158.243)
}
$workingCapitalCashChanges = [ordered]@{
    Receivables = @(26.129, 5.590, -72.059, -22.281, 67.580)
    Inventory = @(-13.674, -5.071, -2.469, -46.622, -14.600)
    OtherAssets = @(-33.212, -25.857, -33.763, -60.346, -123.489)
    Payables = @(-15.360, 15.990, 8.119, -2.051, -29.116)
    Compensation = @(46.622, 1.887, 18.549, -54.857, -12.595)
    AccruedAndOtherLiabilities = @(5.332, -42.993, -5.506, 15.512, 87.683)
    DeferredContractRevenue = @(-69.731, -156.819, 13.967, -46.804, -50.601)
}
[decimal]$sapablursenUpfront = 280
[decimal]$cash = 296.303
[decimal]$shortTermInvestments = 1587.604
[decimal]$notes2028 = 575
[decimal]$notes2030 = 770
[decimal]$noteCoupon2028 = 0.0175
[decimal]$latestShares = 166.545100
[decimal]$yearEnd2025Shares = 163.304875
[decimal]$yearEnd2024Shares = 157.908815
# March 31, 2026 overhang from the proxy, Proposal 3 including footnote 1.
$optionShares = @([decimal]9.562483, [decimal]0.372387, [decimal]0.750232)
$optionStrikes = @([decimal]50.51, [decimal]41.96, [decimal]47.45)
$fullValueAwards = @([decimal]5.580930, [decimal]0.199002, [decimal]0.062343)

function Get-TrailingValue($Values) {
    [decimal]$Values[0] + [decimal]$Values[3] - [decimal]$Values[4]
}

if ((Get-TrailingValue @(100, 0, 0, 40, 35)) -ne [decimal]105) {
    throw 'Trailing-period check failed.'
}

$reported['D&A excluding operating lease ROU'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$reported['Depreciation'][$i] + [decimal]$reported['Amortization of other assets'][$i]
})
$reported['Operating working-capital investment proxy'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$cashChange = 0
    foreach ($line in $workingCapitalCashChanges.Values) { $cashChange += [decimal]$line[$i] }
    -$cashChange
})

$table = @(
    '| Line | TTM to Sep. 30, 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
    foreach ($line in $reported.GetEnumerator()) {
        '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $line.Key, (Get-TrailingValue $line.Value), $line.Value[0], $line.Value[1], $line.Value[2]
    }
)
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding utf8
$table
[decimal]$trailingRevenue = Get-TrailingValue $reported['Revenue']
[decimal]$trailingEbit = Get-TrailingValue $reported['Operating income (loss)']
[decimal]$interest = Get-TrailingValue $reported['Interest expense, excluding royalty financing']
'Interest coverage (TTM EBIT/interest): {0:N2}x' -f ($trailingEbit / $interest)
'Interest coverage with royalty financing interest: {0:N2}x' -f ($trailingEbit / ($interest + (Get-TrailingValue $reported['Royalty financing interest expense'])))
'Cash and short-term investments: {0:N3}m' -f ($cash + $shortTermInvestments)
'Cash and short-term investments less note principal: {0:N3}m' -f ($cash + $shortTermInvestments - $notes2028 - $notes2030)
'Annual 2028 coupon: {0:N3}m' -f ($notes2028 * $noteCoupon2028)
'FY25 revenue and EBIT excluding Ono upfront: {0:N3}m, {1:N3}m' -f ([decimal]$reported['Revenue'][0] - $sapablursenUpfront), ([decimal]$reported['Operating income (loss)'][0] - $sapablursenUpfront)
'FY24 reported revenue change: {0:P2}' -f ([decimal]$reported['Revenue'][1] / [decimal]$reported['Revenue'][2] - 1)
'FY25 reported revenue change: {0:P2}' -f ([decimal]$reported['Revenue'][0] / [decimal]$reported['Revenue'][1] - 1)
'TTM change against FY25: {0:P2}' -f ($trailingRevenue / [decimal]$reported['Revenue'][0] - 1)
'9M26/9M25 reported revenue growth and growth adjusting 9M25 for Ono: {0:P2}, {1:P2}' -f ([decimal]$reported['Revenue'][3] / [decimal]$reported['Revenue'][4] - 1), ([decimal]$reported['Revenue'][3] / ([decimal]$reported['Revenue'][4] - $sapablursenUpfront) - 1)
'Basic share count growth since YE2024 and YE2025: {0:P2}, {1:P2}' -f ($latestShares / $yearEnd2024Shares - 1), ($latestShares / $yearEnd2025Shares - 1)
[decimal]$grossOptions = 0
[decimal]$optionExerciseProceeds = 0
[decimal]$grossFullValue = 0
for ($i = 0; $i -lt $optionShares.Count; $i++) {
    $grossOptions += $optionShares[$i]
    $optionExerciseProceeds += $optionShares[$i] * $optionStrikes[$i]
    $grossFullValue += $fullValueAwards[$i]
}
'Latest basic plus March full-value awards, proxy: {0:N3}m' -f ($latestShares + $grossFullValue)
'Gross equity plan shares, proxy: {0:N3}m; options {1:N3}m at weighted strike ${2:N2}' -f ($latestShares + $grossFullValue + $grossOptions), $grossOptions, ($optionExerciseProceeds / $grossOptions)
'Gross share equivalents with both notes fully converted, proxy: {0:N3}m' -f ($latestShares + $grossFullValue + $grossOptions + $notes2028 / [decimal]53.73 + $notes2030 / [decimal]98.10)
[decimal]$trailingCashBurn = -(Get-TrailingValue $reported['Cash flow from operations']) + (Get-TrailingValue $reported['PP&E purchases']) + (Get-TrailingValue $reported['Cash paid for licenses and other assets, net'])
'TTM cash burn before financing: {0:N3}m' -f $trailingCashBurn
'Cash after 21 months of unchanged trailing burn and the 2028 note principal: {0:N3}m' -f ($cash + $shortTermInvestments - $trailingCashBurn * 21 / 12 - $notes2028)
