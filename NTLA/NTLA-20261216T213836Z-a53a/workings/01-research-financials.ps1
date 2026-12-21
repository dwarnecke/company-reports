$ErrorActionPreference = 'Stop'
# USD thousands, SEC FY25 Form 10-K F-4/F-6 and Q3 2026 Form 10-Q pp. 4/6.
$rows = [ordered]@{
    Revenue = @(67671, 57877, 36275, 29870, 44654)
    OperatingIncome = @(-440990, -534263, -515291, -335617, -342280)
    NetIncome = @(-412694, -519021, -481192, -330350, -316908)
    DA = @(9767, 10285, 8976, 6207, 7387)
    Capex = @(1129, 5778, 13985, 2776, 1003)
    SBC = @(80219, 154273, 134050, 45950, 63480)
    RAndD = @(388861, 466311, 435069, 246678, 300209)
    GAndA = @(119800, 125829, 116497, 118809, 86725)
    OperatingCashFlow = @(-394736, -348880, -394086, -285889, -325451)
}
# Signed cash-flow contributions, in order AR, prepaids, AP, accrued expenses and deferred revenue.
$wc = @(
    @(-951, -26352, 5987, -5271, -28111),
    @(27939, 5184, 6800, -10383, -22076),
    @(-32688, -27168, 2522, 6024, -2778),
    @(1969, -11188, -9167, -3093, -7290),
    @(-2533, -17662, -972, -14298, -14131)
)
# September 2026 balance sheet, then Oct 30 share cover count and Sep 30 awards.
$cashAndSecurities = @(156098, 318012, 140697)
$debtFace = [decimal]75000
$common = [decimal]140358512
$rsus = [decimal]6298156
$options = [decimal]5700490
$sharesFY25 = [decimal]116317060
$sharesFY22 = [decimal]87103007

function Get-Sum($values) {
    $sum = [decimal]0
    foreach ($amount in $values) { $sum += [decimal]$amount }
    return $sum
}

if (([decimal]100 + [decimal]40 - [decimal]30) -ne [decimal]110) { throw 'TTM check failed' }
if ((Get-Sum @(2, -5, 1)) -ne [decimal]-2) { throw 'Working-capital check failed' }
$rows['WorkingCapitalInvestment'] = @($wc | ForEach-Object { -(Get-Sum $_) })
'Line | TTM | FY25 | FY24 | FY23 | 9M26 | 9M25 (USD thousands)'
foreach ($name in $rows.Keys) {
    $values = $rows[$name]
    $ttm = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    "$name | $ttm | $($values -join ' | ')"
}
$liquid = Get-Sum $cashAndSecurities
"Cash and marketable securities: $liquid"
"Cash and marketable securities less face debt: $($liquid - $debtFace)"
"Oct common plus Sep RSUs: $($common + $rsus)"
"Gross fully diluted Oct common plus Sep RSUs and options: $($common + $rsus + $options)"
"Share count change since FY25 (%): $([decimal]100 * ($common / $sharesFY25 - 1))"
"Share count change since FY22 (%): $([decimal]100 * ($common / $sharesFY22 - 1))"
