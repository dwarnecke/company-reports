$ErrorActionPreference = 'Stop'

# USD millions. Annual inputs are in FY2026, FY2025, FY2024 order.
# Costco FY2026 10-K, Items 7-8 and Note 5; FY2027 Q1 8-K Exhibit 99.1.
$financials = @(
    @('Net sales', 297247, 269912, 249625, 74355, 65978),
    @('Membership fees', 5907, 5323, 4828, 1412, 1329),
    @('Total revenue', 303154, 275235, 254453, 75767, 67307),
    @('Merchandise costs', 264279, 239886, 222358, 66002, 58510),
    @('SG&A', 27190, 24966, 22810, 6845, 6334),
    @('Operating income', 11685, 10383, 9285, 2920, 2463),
    @('Interest expense', 145, 154, 169, 33, 35),
    @('Interest income and other, net', 711, 589, 624, 191, 155),
    @('Income taxes', 3025, 2719, 2373, 564, 582),
    @('Net income', 9226, 8099, 7367, 2514, 2001),
    @('Depreciation and amortization', 2674, 2426, 2237, 661, 597),
    @('Cash PP&E capex', 6435, 5498, 4710, 2180, 1526),
    @('SBC expense', 924, 860, 818, 490, 486),
    @('Other investing, net cash inflow', 34, 74, -19, -22, -17),
    @('Operating cash flow', 15817, 13335, 11339, 5426, 4688)
)
$wc26 = @(-1153, 2755, 718)
$wc25 = @(559, 404, 801)
$wc24 = @(-2068, 1938, 741)
$wcQ27 = [decimal]1743
$wcQ26 = [decimal]1534
$quarterCash = [decimal]22333
$quarterInvestments = [decimal]865
$dividend = [decimal]13314
$quarterDebt = [decimal]2249 + [decimal]3912
$basicShares = [decimal]443.801
$weightedBasic = [decimal]443.847
$weightedDiluted = [decimal]444.176
$proxyBasicShares = [decimal]443.812005
$proxyRSUs = [decimal]1.752652
$rsuAdjustment = [decimal]1.025
$annualFinanceLeases = [decimal]1413
$equity26 = [decimal]35803
$equity25 = [decimal]29164
$debt26 = [decimal]6162
$debt25 = [decimal]5788
$financeLeases25 = [decimal]1479
$cashInvestments26 = [decimal]21301
$cashInvestments25 = [decimal]15284
$cardReceivables26 = [decimal]2842
$cardReceivables25 = [decimal]2670
$taxRate = [decimal]0.25
$actualBuybacks = @([decimal]847, [decimal]903, [decimal]698)
$actualRepurchasedShares = @([decimal]0.891, [decimal]0.943, [decimal]1.004)
$fy26Inventory = [decimal]19324
$fy25Inventory = [decimal]18116
$fy26Payables = [decimal]22591
$fy25Payables = [decimal]19783
$fy26Memberships = [decimal]84.1
$fy25Memberships = [decimal]81
$fy26MemberSalesPenetration = [decimal]0.752
$fy26ExecutiveMemberships = [decimal]42.3
$q1TariffsBps = [decimal]0.0019
$q1TariffsPerDilutedShare = [decimal]0.26
$fy26TariffsBps = [decimal]0.0003

function Get-Trailing([decimal]$annual, [decimal]$currentQuarter, [decimal]$priorQuarter) {
    $annual + $currentQuarter - $priorQuarter
}

function Get-DecimalSum($amounts) {
    $total = [decimal]0
    foreach ($amount in $amounts) { $total += [decimal]$amount }
    $total
}

if ((Get-Trailing 100 26 25) -ne 101 -or (Get-DecimalSum @(1.25, -0.25)) -ne 1) {
    throw 'Known reconciliation failed'
}

$financials += ,@('Working-capital investment (negative is release)', -(Get-DecimalSum $wc26), -(Get-DecimalSum $wc25), -(Get-DecimalSum $wc24), -$wcQ27, -$wcQ26)

'Line | TTM | FY2026 | FY2025 | FY2024'
foreach ($line in $financials) {
    $trailing = Get-Trailing $line[1] $line[4] $line[5]
    '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0}' -f $line[0], $trailing, $line[1], $line[2], $line[3]
}

$grossLiquidity = $quarterCash + $quarterInvestments
$postDividendLiquidity = $grossLiquidity - $dividend
$currentShareProxy = $basicShares + ($weightedDiluted - $weightedBasic) * $rsuAdjustment
$grossRsuSensitivity = $basicShares + $proxyRSUs * $rsuAdjustment
$coverage = (Get-Trailing 11685 2920 2463) / (Get-Trailing 145 33 35)
$cashOnlyCapital26 = $equity26 + $debt26 + $annualFinanceLeases - $cashInvestments26 + $cardReceivables26
$cashOnlyCapital25 = $equity25 + $debt25 + $financeLeases25 - $cashInvestments25 + $cardReceivables25
$avgCapital = ($cashOnlyCapital26 + $cashOnlyCapital25) / 2
$normalizedEbit = [decimal]11685 - ([decimal]297247 * $fy26TariffsBps)
$normalizedNopat = $normalizedEbit * (1 - $taxRate)
$grossBuybacks = Get-DecimalSum $actualBuybacks
$grossRepurchases = Get-DecimalSum $actualRepurchasedShares

'Quarter-end cash and short-term investments: {0:N0}' -f $grossLiquidity
'Pro forma post-dividend cash and short-term investments: {0:N0}' -f $postDividendLiquidity
'Pro forma cash less reported debt: {0:N0}' -f ($postDividendLiquidity - $quarterDebt)
'Pro forma cash less debt and August finance leases: {0:N0}' -f ($postDividendLiquidity - $quarterDebt - $annualFinanceLeases)
'TTM reported interest coverage: {0:N2}x' -f $coverage
'Latest point-in-time diluted proxy (million common shares): {0:N3}' -f $currentShareProxy
'Gross-RSU dilution sensitivity (million common shares): {0:N3}' -f $grossRsuSensitivity
'Proxy-date basic shares (millions): {0:N6}' -f $proxyBasicShares
'FY26/FY25 invested capital, card receivables retained: {0:N0} / {1:N0}' -f $cashOnlyCapital26, $cashOnlyCapital25
'FY26 NOPAT / average invested capital: {0:N2}%' -f ($normalizedNopat / $avgCapital * 100)
'FY26 NOPAT / average invested capital, no cash exclusion: {0:N2}%' -f ($normalizedNopat / (($equity26 + $debt26 + $annualFinanceLeases + $equity25 + $debt25 + $financeLeases25) / 2) * 100)
'FY24-FY26 repurchases: {0:N0} at a weighted cost of {1:N2} for {2:N3} million shares' -f $grossBuybacks, ($grossBuybacks / $grossRepurchases), $grossRepurchases
$inventory = ($fy25Inventory + $fy26Inventory) / 2
$payables = ($fy25Payables + $fy26Payables) / 2
$merchandiseCosts = [decimal]264279
$paidMembers = ($fy25Memberships + $fy26Memberships) / 2
'FY26 inventory turns: {0:N2}; inventory/payable days: {1:N2}/{2:N2}' -f ($merchandiseCosts / $inventory), ($inventory / $merchandiseCosts * 364), ($payables / $merchandiseCosts * 364)
'FY26 sales and fee per average paid account: {0:N0}/{1:N2}' -f ([decimal]297247 / $paidMembers), ([decimal]5907 / $paidMembers)
'FY26 sales per year-end Executive/non-Executive account mix proxy: {0:N0}/{1:N0}' -f ([decimal]297247 * $fy26MemberSalesPenetration / $fy26ExecutiveMemberships), ([decimal]297247 * (1-$fy26MemberSalesPenetration) / ($fy26Memberships-$fy26ExecutiveMemberships))
'Tariff benefits, FY26 and Q1 FY27 approximate pretax, Q1 FY27 after tax: {0:N0}/{1:N0}/{2:N0}' -f ([decimal]297247 * $fy26TariffsBps), ([decimal]74355 * $q1TariffsBps), ($weightedDiluted * $q1TariffsPerDilutedShare)
