# The Campbell's Company (CPB) research-stage baseline calculations.
# Units: USD millions except ratios and shares. Filing inputs are stated here so
# later stages can revise an input and rerun the arithmetic.

$years = @(
    [pscustomobject]@{ Year=2022; Weeks=52; Revenue=[decimal]8562; COGS=[decimal]5935; EBIT=[decimal]1163; NetIncomeCommon=[decimal]757; DA=[decimal]337; Capex=[decimal]242; SBC=[decimal]59; AR=[decimal]48; Inventory=[decimal]-314; OtherCurrentAssets=[decimal]25; APAccrued=[decimal]200; OtherWC=[decimal]-42 },
    [pscustomobject]@{ Year=2023; Weeks=52; Revenue=[decimal]9357; COGS=[decimal]6440; EBIT=[decimal]1312; NetIncomeCommon=[decimal]858; DA=[decimal]387; Capex=[decimal]370; SBC=[decimal]63; AR=[decimal]-1; Inventory=[decimal]-64; OtherCurrentAssets=[decimal]13; APAccrued=[decimal]-164; OtherWC=[decimal]-51 },
    [pscustomobject]@{ Year=2024; Weeks=52; Revenue=[decimal]9636; COGS=[decimal]6665; EBIT=[decimal]1000; NetIncomeCommon=[decimal]567; DA=[decimal]411; Capex=[decimal]517; SBC=[decimal]99; AR=[decimal]-16; Inventory=[decimal]11; OtherCurrentAssets=[decimal]4; APAccrued=[decimal]-128; OtherWC=[decimal]-77 },
    [pscustomobject]@{ Year=2025; Weeks=53; Revenue=[decimal]10253; COGS=[decimal]7134; EBIT=[decimal]1124; NetIncomeCommon=[decimal]602; DA=[decimal]434; Capex=[decimal]426; SBC=[decimal]57; AR=[decimal]26; Inventory=[decimal]-80; OtherCurrentAssets=[decimal]-14; APAccrued=[decimal]-167; OtherWC=[decimal]-41 },
    [pscustomobject]@{ Year=2026; Weeks=52; Revenue=[decimal]9744; COGS=[decimal]7002; EBIT=[decimal]852; NetIncomeCommon=[decimal]394; DA=[decimal]413; Capex=[decimal]361; SBC=[decimal]56; AR=[decimal]21; Inventory=[decimal]-89; OtherCurrentAssets=[decimal]-3; APAccrued=[decimal]-90; OtherWC=[decimal]-44 }
)

"HISTORICAL RATIOS"
"Year | Revenue | Gross margin | EBIT margin | Net margin | D&A/revenue | Capex/revenue | WC investment | WC investment/revenue | SBC/revenue"
foreach ($y in $years) {
    $grossMargin = ($y.Revenue - $y.COGS) / $y.Revenue
    $ebitMargin = $y.EBIT / $y.Revenue
    $netMargin = $y.NetIncomeCommon / $y.Revenue
    $daRatio = $y.DA / $y.Revenue
    $capexRatio = $y.Capex / $y.Revenue
    $wcCashEffect = $y.AR + $y.Inventory + $y.OtherCurrentAssets + $y.APAccrued + $y.OtherWC
    $wcInvestment = -$wcCashEffect
    $wcRatio = $wcInvestment / $y.Revenue
    $sbcRatio = $y.SBC / $y.Revenue
    "{0} | {1:N0} | {2:P2} | {3:P2} | {4:P2} | {5:P2} | {6:P2} | {7:N0} | {8:P2} | {9:P2}" -f $y.Year,$y.Revenue,$grossMargin,$ebitMargin,$netMargin,$daRatio,$capexRatio,$wcInvestment,$wcRatio,$sbcRatio
}

""
"TTM BRIDGE (no fiscal 2027 interim filing existed at 2026-11-15)"
$ttm = [ordered]@{
    Revenue = [decimal]9744 + [decimal]0 - [decimal]0
    NetIncomeCommon = [decimal]394 + [decimal]0 - [decimal]0
    DA = [decimal]413 + [decimal]0 - [decimal]0
    Capex = [decimal]361 + [decimal]0 - [decimal]0
    WorkingCapitalInvestment = [decimal]205 + [decimal]0 - [decimal]0
}
foreach ($key in $ttm.Keys) { "{0} = FY2026 + current YTD - prior YTD = {1:N0} + 0 - 0 = {2:N0}" -f $key,$ttm[$key],$ttm[$key] }

""
"REPORTED (UNNORMALIZED) OWNER-CASH-FLOW BRIDGE, FY2026/TTM"
$netIncomeCommon = [decimal]394
$da = [decimal]413
$capex = [decimal]361
$workingCapitalInvestment = [decimal]205
$routePurchases = [decimal]56
$routeSales = [decimal]53
$otherReinvestment = $routePurchases - $routeSales
$shortTermBorrowing = [decimal]1755
$shortTermRepayment = [decimal]1778
$longTermBorrowing = [decimal]577
$longTermRepayment = [decimal]459
$netBorrowing = $shortTermBorrowing - $shortTermRepayment + $longTermBorrowing - $longTermRepayment
$reportedOwnerCashFlow = $netIncomeCommon + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
"Net income attributable to common (diluted basis): {0:N0}" -f $netIncomeCommon
"+ D&A: {0:N0}" -f $da
"- Capex: {0:N0}" -f $capex
"- Working-capital investment: {0:N0}" -f $workingCapitalInvestment
"- Other reinvestment (route purchases less route sales): {0:N0}" -f $otherReinvestment
"+ Net borrowing: {0:N0}" -f $netBorrowing
"= Reported, unnormalized owner cash flow: {0:N0}" -f $reportedOwnerCashFlow
"SBC is already expensed in net income and is not added back. Acquisitions/divestitures are excluded from this operating bridge and handled separately."

""
"BALANCE-SHEET DERIVATIONS"
$cash = [decimal]394
$restrictedVIECash = [decimal]92
$minimumOperatingCash = [decimal]125
$usableCashBeforeMinimum = $cash - $restrictedVIECash
$excessCashCandidate = $usableCashBeforeMinimum - $minimumOperatingCash
if ($excessCashCandidate -gt [decimal]0) { $excessCash = $excessCashCandidate } else { $excessCash = [decimal]0 }
$shortTermBorrowingsBalance = [decimal]977
$longTermDebtBalance = [decimal]6160
$totalBookDebt = $shortTermBorrowingsBalance + $longTermDebtBalance
"Cash: {0:N0}; less VIE-restricted-to-VIE cash: {1:N0}; usable parent cash: {2:N0}" -f $cash,$restrictedVIECash,$usableCashBeforeMinimum
"Minimum operating cash judgment: {0:N0}; excess cash: {1:N0}" -f $minimumOperatingCash,$excessCash
"Total book debt = short-term borrowings + long-term debt = {0:N0} + {1:N0} = {2:N0}" -f $shortTermBorrowingsBalance,$longTermDebtBalance,$totalBookDebt

""
"SHARE COUNT"
$coverShares = [decimal]298.234693
$dilutedShares = [decimal]308
$dilutiveIncrement = $dilutedShares - $coverShares
"Cover-page shares at 2026-09-16: {0:N6} million" -f $coverShares
"FY2027 guidance diluted shares: {0:N0} million" -f $dilutedShares
"Implied dilution above the cover-page count: {0:N6} million" -f $dilutiveIncrement

""
"SEGMENT MARGINS"
$mbRevenue2026 = [decimal]5928
$mbProfit2026 = [decimal]943
$mbRevenue2025 = [decimal]6179
$mbProfit2025 = [decimal]1098
$snacksRevenue2026 = [decimal]3816
$snacksProfit2026 = [decimal]386
$snacksRevenue2025 = [decimal]4074
$snacksProfit2025 = [decimal]538
"Meals & Beverages: FY2026 {0:P2}; FY2025 {1:P2}" -f ($mbProfit2026/$mbRevenue2026),($mbProfit2025/$mbRevenue2025)
"Snacks: FY2026 {0:P2}; FY2025 {1:P2}" -f ($snacksProfit2026/$snacksRevenue2026),($snacksProfit2025/$snacksRevenue2025)

""
"ROUGH REPORTED CORPORATE ROIC"
$taxRate2026 = [decimal]0.234
$nopat2026 = [decimal]852 * ([decimal]1 - $taxRate2026)
$investedCapital2026 = [decimal]7137 + [decimal]3852 + [decimal]304 - [decimal]394
$investedCapital2025 = [decimal]6857 + [decimal]3904 - [decimal]132
$averageInvestedCapital = ($investedCapital2026 + $investedCapital2025) / [decimal]2
$reportedRoic = $nopat2026 / $averageInvestedCapital
"NOPAT = EBIT 852 x (1 - 23.4%) = {0:N3}" -f $nopat2026
"FY2026 invested capital = debt 7,137 + equity 3,852 + redeemable NCI 304 - cash 394 = {0:N0}" -f $investedCapital2026
"FY2025 invested capital = debt 6,857 + equity 3,904 - cash 132 = {0:N0}" -f $investedCapital2025
"Average invested capital: {0:N3}; reported ROIC: {1:P2}" -f $averageInvestedCapital,$reportedRoic

""
"EXCESS-CASH SENSITIVITY"
'Each $25m change in minimum operating cash changes excess assets by ${0:N3} per diluted share.' -f ([decimal]25/$dilutedShares)

""
"PUBLIC-PEER SEGMENT MARGINS (directional; definitions and product mixes differ)"
$generalMillsNARR = [decimal]10571.8
$generalMillsNARProfit = [decimal]2189.0
$conagraGrocerySnacksRevenue = [decimal]4610.1
$conagraGrocerySnacksProfit = [decimal]885.0
$pepsicoPFNARevenue = [decimal]27528
$pepsicoPFNAProfit = [decimal]6173
$kraftHeinzNARevenue = [decimal]18586
$kraftHeinzNAAdjustedProfit = [decimal]4389
"General Mills North America Retail: {0:P2}" -f ($generalMillsNARProfit/$generalMillsNARR)
"Conagra Grocery & Snacks: {0:P2}" -f ($conagraGrocerySnacksProfit/$conagraGrocerySnacksRevenue)
"PepsiCo Foods North America: {0:P2}" -f ($pepsicoPFNAProfit/$pepsicoPFNARevenue)
"Kraft Heinz North America adjusted operating income: {0:P2}" -f ($kraftHeinzNAAdjustedProfit/$kraftHeinzNARevenue)

""
"REPEATED TRADEMARK IMPAIRMENTS"
$impairment2024 = [decimal]129
$impairment2025 = [decimal]176
$impairment2026 = [decimal]117
$threeYearImpairments = $impairment2024 + $impairment2025 + $impairment2026
"FY2024 + FY2025 + FY2026 = {0:N0} + {1:N0} + {2:N0} = {3:N0}" -f $impairment2024,$impairment2025,$impairment2026,$threeYearImpairments
