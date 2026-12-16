# Amounts are USD thousands unless a line says otherwise.
# DraftKings FY2025 Form 10-K F-2, F-5, F-6, F-30 and MD&A; September 2026 10-Q pp. 1-6, 12-13, 16-17, 42-43.
$records = [ordered]@{
    'Revenue' = @(6054525, 4767699, 3665393, 4418374, 4065332)
    'Operating income' = @(-15817, -608999, -789225, -555456, -167577)
    'Net income' = @(3710, -507285, -802142, -515260, -132716)
    'D&A' = @(275488, 270854, 201920, 229383, 201486)
    'Cash property capex' = @(15352, 10176, 20902, 55431, 11396)
    'Cash software development' = @(131154, 95698, 80378, 113460, 93432)
    'Cash license and access' = @(7956, 14983, 12105, 2068, 4343)
    'Cash acquisitions' = @(16381, 441487, 0, 0, 0)
    'Other investing outflow' = @(6938, 4257, 1400, 6471, 6938)
    'SBC expensed' = @(339311, 381367, 398463, 233794, 236020)
    'Operating cash flow' = @(662855, 417767, -1751, 63026, 342382)
    'Customer reserve cash change' = @(-55958, 184117, -128363, 87571, -50088)
    'Cash interest' = @(27881, 0, 0, 29602, 18630)
    'Open-market buyback cash' = @(571528, 48067, 0, 154218, 313953)
    'RSU withholding cash' = @(257759, 102897, 80049, 62432, 133480)
    'Sales and marketing' = @(1379880, 1264920, 1200718, 1329934, 937237)
}
# Cash-flow movements ordered FY25, FY24, FY23, 9M26, 9M25. Each entry retains the cash-flow sign.
$tradeReceivables = @(-57695, -10116, 3558, 13797, -17673)
$prepaidAndOtherCurrent = @(-16423, -26266, 2451, -18092, -25097)
$payablesAndAccruals = @(132182, -18200, 103593, 127675, 54988)
$unrestrictedCash = [decimal]1100.921
$convertiblePrincipal = [decimal]945
$firstTermPrincipal = [decimal]591
$secondTermPrincipal = [decimal]700
$firstTermRate = [decimal]0.0554
$secondTermRate = [decimal]0.0567
$unusedRevolver = [decimal]738.1
$coverClassAMillions = [decimal]498.291090
$quarterEndRSUMillions = [decimal]31.640
$quarterEndOptionsMillions = [decimal]15.447

[decimal]$factor = 1
1..2 | ForEach-Object { $factor *= [decimal]0.9 }
if ($factor -ne [decimal]0.81 -or [decimal]81 / $factor -ne [decimal]100) {
    throw 'Decimal check failed'
}

$records['Trade working-capital investment'] = @(0..4 | ForEach-Object {
    -([decimal]$tradeReceivables[$_] + $prepaidAndOtherCurrent[$_] + $payablesAndAccruals[$_])
})
$records['Cash capex and operating intangibles'] = @(0..4 | ForEach-Object {
    [decimal]$records['Cash property capex'][$_] + $records['Cash software development'][$_] + $records['Cash license and access'][$_]
})
$records['CFO after segregated-cash change and cash capex'] = @(0..4 | ForEach-Object {
    [decimal]$records['Operating cash flow'][$_] - $records['Customer reserve cash change'][$_] - $records['Cash capex and operating intangibles'][$_]
})

function Get-TrailingAmount([array]$Values) {
    [decimal]$Values[0] + $Values[3] - $Values[4]
}

'USD million | TTM Sep. 2026 | FY25 | FY24 | FY23'
foreach ($item in $records.GetEnumerator()) {
    $value = $item.Value
    '{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $item.Key, ((Get-TrailingAmount $value) / 1000), ($value[0] / [decimal]1000), ($value[1] / [decimal]1000), ($value[2] / [decimal]1000)
}
$debt = $convertiblePrincipal + $firstTermPrincipal + $secondTermPrincipal
$interestAtQuarterEndRates = $firstTermPrincipal * $firstTermRate + $secondTermPrincipal * $secondTermRate
'Gross principal, net principal, stated cash plus undrawn availability, annualized term-loan interest: {0:N2}, {1:N2}, {2:N2}, {3:N2} USD million' -f $debt, ($debt - $unrestrictedCash), ($unrestrictedCash + $unusedRevolver), $interestAtQuarterEndRates
'TTM EBIT / cash interest: {0:N2}; TTM EBIT / current term-loan interest: {1:N2}' -f ((Get-TrailingAmount $records['Operating income']) / (Get-TrailingAmount $records['Cash interest'])), ((Get-TrailingAmount $records['Operating income']) / 1000 / $interestAtQuarterEndRates)
'Gross award-diluted, debt bridge basis: {0:N6} million Class A' -f ($coverClassAMillions + $quarterEndRSUMillions + $quarterEndOptionsMillions)


# FY25 and FY24 balance sheets, debt notes and repurchase note. USD millions and million shares.
$fy25Cash = [decimal]1127.545
$fy24Cash = [decimal]788.287
$fy25Equity = [decimal]631.461
$fy24Equity = [decimal]1010.626
$fy25Debt = [decimal]1860.5
$fy24Debt = [decimal]1265
$fy25CapitalizedSbc = [decimal]23.5
$fy24CapitalizedSbc = [decimal]17.8
$nineMonth26CapitalizedSbc = [decimal]19.173
$nineMonth25CapitalizedSbc = [decimal]17.466
$optionStrike = [decimal]10.34
$classBShareMillions = [decimal]393.013951

$averageCapital = ($fy25Equity + $fy25Debt - $fy25Cash + $fy24Equity + $fy24Debt - $fy24Cash) / 2
'FY25 average book invested capital {0:N1} USD million; EBIT/book capital {1:P2}' -f $averageCapital, ($records['Operating income'][0] / [decimal]1000 / $averageCapital)
'FY25 vs FY23 incremental GAAP operating margin {0:P1}' -f (([decimal]$records['Operating income'][0] - $records['Operating income'][2]) / ($records['Revenue'][0] - [decimal]$records['Revenue'][2]))
'Capitalized SBC USD million: TTM {0:N1}, FY25 {1:N1}, FY24 {2:N1}' -f ($fy25CapitalizedSbc + $nineMonth26CapitalizedSbc - $nineMonth25CapitalizedSbc), $fy25CapitalizedSbc, $fy24CapitalizedSbc
'Buyback USD/share FY25 {0:N2}; FY24 {1:N2}; 9M26 {2:N2}; cumulative {3:N2}' -f ([decimal]571.528 / 16), ([decimal]48.067 / [decimal]1.1), ([decimal]154.218 / [decimal]5.5), ([decimal]773.8 / [decimal]22.7)
'Class A plus gross RSUs {0:N6} million; gross options strike proceeds {1:N1} USD million' -f ($coverClassAMillions + $quarterEndRSUMillions), ($quarterEndOptionsMillions * $optionStrike)
'Class B voting share only at current cover counts {0:P2}' -f (10 * $classBShareMillions / ($coverClassAMillions + 10 * $classBShareMillions))
'FY25 per payer-month, consolidated disclosed revenue KPI $125 and gross profit proxy {0:C0}' -f (([decimal]6054.525 - 3556.947) / (4 * 12))
'FY25 vs FY24 revenue growth {0:P1}; FY24 vs FY23 {1:P1}; latest TTM vs FY25 {2:P1}' -f ([decimal]6054525 / 4767699 - 1), ([decimal]4767699 / 3665393 - 1), ((Get-TrailingAmount $records['Revenue']) / 6054525 - 1)
'FY25 state-only US product-proxy share: stakes {0:P1}; net revenue vs gross pool {1:P1}' -f (([decimal]53.553697 * 5895465 / 6054525) / [decimal]166.94), (([decimal]3.827091 * 5895465 / 6054525) / [decimal]16.96)
'FY25 broad conventional US product-proxy share: stakes {0:P1}; net revenue vs gross pool {1:P1}' -f (([decimal]53.553697 * 5895465 / 6054525) / [decimal]250.94), (([decimal]3.827091 * 5895465 / 6054525) / [decimal]21.96)
