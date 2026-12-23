$ErrorActionPreference = 'Stop'

# Sources: FY25 10-K, statements and Notes 1, 3, 5, 6 and 10; Q3 2026 10-Q,
# statements and Notes 1, 4, 5, 6 and 9; FY23 10-K balance sheets; December convert 8-K.
# All amounts in USD millions except share data, also in millions.
$annual = [ordered]@{
    Revenue = @(716924, 637959, 574785)
    EBIT = @(79975, 68593, 36852)
    NetIncome = @(77670, 59248, 30425)
    DA = @(65756, 52795, 48663)
    CapexGross = @(131819, 82999, 52729)
    PPEProceeds = @(3499, 5341, 4596)
    PPENetAdditions = @(142352, 85752, 48344)
    PPEFinanceLease = @(2911, 854, 642)
    PPEAccruedChange = @(10155, 7039, -1414)
    SBC = @(19467, 22011, 24023)
    AcquisitionsAndInvestments = @(3841, 7082, 5839)
    OCF = @(139514, 115877, 84946)
    InventoryChange = @(-3002, -1884, 1449)
    ReceivablesChange = @(-7333, -3249, -8348)
    PayableChange = @(11231, 2972, 5473)
    AccrualChange = @(-5019, -2904, -2428)
    UnearnedChange = @(-214, 4007, 4578)
    OtherAssetChange = @(-15632, -14483, -12265)
    OtherNonOperatingIncome = @(15229, -2250, 938)
    InterestExpense = @(2274, 2406, 3182)
}
$nineMonthsOld = @{ Revenue=503538; EBIT=54998; NetIncome=56478; PPENetAdditions=97095; OtherNonOperatingIncome=14052; InterestExpense=1595 }
$nineMonthsNew = @{ Revenue=584069; EBIT=79389; NetIncome=113587; PPENetAdditions=196910; OtherNonOperatingIncome=68359; InterestExpense=3805 }
$directTtm = @{
    DA=79353; CapexGross=215192; PPEProceeds=4535; PPEFinanceLease=4543; PPEAccruedChange=26779
    SBC=19873; AcquisitionsAndInvestments=65156; OCF=168300
    InventoryChange=-1611; ReceivablesChange=-21559; PayableChange=13272; AccrualChange=-7918; UnearnedChange=3164; OtherAssetChange=-18385
}
$cash = 55783; $marketableSecurities = 58443; $revolvers = 20000; $debtFace = 180887; $otherShortTermDebt = 380
$convertPrincipal = 13000; $convertProceeds = 12960; $cappedCallCost = 1385
$convertRate = 2.9306; $q3Interest = 1691; $convertCoupon = 0.0075
$anthropicNotePrincipalSep = 6203; $anthropicNotePrincipalConverted = 612.7
$contentExpense = @(22400, 15700, 18800) # FY25, 9M25, 9M26.
$lastBasicShares = 10813.138306; $q3AwardDilution = 132; $grossAwards = 223.3; $fy22BasicShares = 10242
$netPpe = @(186715, 204177, 252665, 357025, 508862)
$goodwill = @(20288, 22789, 23074, 23273, 23743)
$taxProxy = 0.21
$fy25SegmentSales = @(426305, 161894, 128725)
$fy25SegmentEBIT = @(29619, 4750, 45606)
$nineMonthsOldSegmentSales = @(299222, 111170, 93146)
$nineMonthsNewSegmentSales = @(333172, 125094, 125803)
$nineMonthsOldSegmentEBIT = @(18147, 3710, 33141)
$nineMonthsNewSegmentEBIT = @(26113, 4721, 48555)

$data = @{}
foreach ($name in $annual.Keys) {
    $ttm = $directTtm[$name]
    if ($nineMonthsNew.ContainsKey($name)) { $ttm = $annual[$name][0] + $nineMonthsNew[$name] - $nineMonthsOld[$name] }
    $data[$name] = @($ttm) + $annual[$name]
}
function Format-Row($label, $values) {
    '| {0} | {1} |' -f $label, (($values | ForEach-Object { '{0:N2}' -f ($_ / 1000) }) -join ' | ')
}
$workingCapital = @(); $broadOperatingAssets = @(); $netCapex = @(); $fcf = @(); $reportedMargins = @()
for ($i = 0; $i -lt 4; $i++) {
    $wc = -($data.InventoryChange[$i] + $data.ReceivablesChange[$i] + $data.PayableChange[$i] + $data.AccrualChange[$i] + $data.UnearnedChange[$i])
    $net = $data.CapexGross[$i] - $data.PPEProceeds[$i]
    $workingCapital += $wc
    $broadOperatingAssets += $wc - $data.OtherAssetChange[$i]
    $netCapex += $net
    $fcf += $data.OCF[$i] - $net
    $reportedMargins += $data.EBIT[$i] / $data.Revenue[$i]
}
$table = @(
    '| Financials, USD bn | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
    '|---|---:|---:|---:|---:|'
    (Format-Row 'Revenue' $data.Revenue)
    (Format-Row 'Operating income' $data.EBIT)
    (Format-Row 'Net income' $data.NetIncome)
    (Format-Row 'D&A including content, lease assets and other' $data.DA)
    (Format-Row 'Cash capex, gross' $data.CapexGross)
    (Format-Row 'Cash capex, net of proceeds and incentives' $netCapex)
    (Format-Row 'Net PP&E additions, reported including noncash activity' $data.PPENetAdditions)
    (Format-Row 'Finance lease PP&E additions, net' $data.PPEFinanceLease)
    (Format-Row 'Increase in PP&E acquired but unpaid' $data.PPEAccruedChange)
    (Format-Row 'Working capital investment, narrow cash flow proxy' $workingCapital)
    (Format-Row 'Operating asset and liability investment, incl. other assets' $broadOperatingAssets)
    (Format-Row 'Stock-based compensation' $data.SBC)
    (Format-Row 'Acquisitions, private investments and other combined outflow' $data.AcquisitionsAndInvestments)
    (Format-Row 'Other non-operating income (expense), net' $data.OtherNonOperatingIncome)
    (Format-Row 'Operating cash flow' $data.OCF)
    (Format-Row 'Operating cash flow less net cash capex' $fcf)
)
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials-generated.md') -Encoding UTF8
$table
'EBIT margin TTM, FY25, FY24, FY23: ' + (($reportedMargins | ForEach-Object { '{0:P2}' -f $_ }) -join ', ')
'Cash + securities; plus revolvers: {0:N0}; {1:N0}' -f ($cash + $marketableSecurities), ($cash + $marketableSecurities + $revolvers)
'Dec convert isolated cash/securities after expected capped calls and before final fees: {0:N0}; debt face including short-term facilities: {1:N0}' -f ($cash + $marketableSecurities + $convertProceeds - $cappedCallCost), ($debtFace + $otherShortTermDebt + $convertPrincipal)
'Anthropic residual note principal after IPO conversion: {0:N1}. TTM content expense: {1:N0}.' -f ($anthropicNotePrincipalSep - $anthropicNotePrincipalConverted), ($contentExpense[0] + $contentExpense[2] - $contentExpense[1])
'Interest coverage TTM: {0:N2}x; using annualized Q3 interest plus convert coupon: {1:N2}x' -f ($data.EBIT[0] / $data.InterestExpense[0]), ($data.EBIT[0] / (4 * $q3Interest + $convertPrincipal * $convertCoupon))
'Diluted shares: {0:N3}; gross shares plus awards: {1:N3}; gross convert equivalent: {2:N3}; change from Dec 2022 basic: {3:P2}' -f ($lastBasicShares + $q3AwardDilution), ($lastBasicShares + $grossAwards), ($convertPrincipal * $convertRate / 1000), ($lastBasicShares / $fy22BasicShares - 1)
'Return on average net PP&E + goodwill, FY23/FY24/FY25: '
for ($i = 1; $i -le 3; $i++) {
    $capital = ($netPpe[$i-1] + $goodwill[$i-1] + $netPpe[$i] + $goodwill[$i]) / 2
    '{0:N0} capital; {1:P2} return' -f $capital, ($annual.EBIT[3-$i] * (1-$taxProxy) / $capital)
}
'Incremental FY23 to FY25 NOPAT over increase in ending net PP&E + goodwill: {0:P2}' -f (($annual.EBIT[0] - $annual.EBIT[2]) * (1-$taxProxy) / ($netPpe[3] + $goodwill[3] - $netPpe[1] - $goodwill[1]))
for ($i = 0; $i -lt 3; $i++) {
    '{0} TTM sales {1:N0}; EBIT {2:N0}' -f @('North America','International','AWS')[$i], ($fy25SegmentSales[$i] + $nineMonthsNewSegmentSales[$i] - $nineMonthsOldSegmentSales[$i]), ($fy25SegmentEBIT[$i] + $nineMonthsNewSegmentEBIT[$i] - $nineMonthsOldSegmentEBIT[$i])
}
