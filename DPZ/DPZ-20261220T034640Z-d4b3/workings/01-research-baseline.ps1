$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Dollar inputs in millions. DPZ 2025 10-K consolidated statements and Note 11,
# September 2026 10-Q Parts I.1 and I.2, and the December 18 Form 144.
# Cash-flow changes are cash inflows (+) or outflows (-). Core working capital excludes the advertising fund.
$annual = [ordered]@{
    Revenue = @(4939.994, 4706.416, 4479.358)
    OperatingIncome = @(953.974, 878.999, 819.519)
    NetIncome = @(601.704, 584.170, 519.118)
    Depreciation = @(88.827, 87.732, 80.640)
    Capex = @(120.558, 112.885, 105.396)
    ReceivableCashChange = @(-6.149, -27.353, -26.515)
    InventoryPrepaidsCashChange = @(-6.700, 6.651, 0.160)
    PayableAccrualCashChange = @(53.637, -10.218, 69.373)
    InsuranceCashChange = @(0.536, -5.557, -5.163)
    OperatingLeaseCashChange = @(0.691, -0.558, 0.632)
    AdFundCashChange = @(10.736, -6.977, -52.731)
    SBC = @(44.640, 43.255, 37.514)
    OtherInvestingOutflow = @(2.275, 1.336, 1.682)
    RefranchisingGain = @(4.028, -0.158, -0.149)
    AircraftGain = @(0, 0, 0)
    InvestmentGainLoss = @(-2.544, 22.064, 17.713)
    InterestExpense = @(195.972, 195.870, 196.475)
    CashFromOperations = @(792.062, 624.897, 590.864)
    CashBuybacks = @(357.697, 329.557, 269.025)
    CashDividends = @(236.861, 209.945, 169.772)
    AdRevenue = @(559.494, 509.853, 473.195)
    SystemRetailSales = @(20126.8, 19124.2, 18275.8)
}
$yearToDate = @{
    Revenue = @(3530.619, 3404.254)
    OperatingIncome = @(704.169, 658.307)
    NetIncome = @(427.740, 420.061)
    Depreciation = @(61.501, 61.128)
    Capex = @(60.829, 56.667)
    WorkingCapitalCashChange = @(-5.126, 10.242)
    AdFundCashChange = @(-20.628, 27.137)
    SBC = @(30.843, 31.681)
    OtherInvestingOutflow = @(0.961, 1.939)
    RefranchisingGain = @(3.881, 3.883)
    AircraftGain = @(7.780, 0)
    InvestmentGainLoss = @(-20.895, 5.036)
    InterestExpense = @(138.511, 135.245)
    CashFromOperations = @(520.601, 552.256)
    CashBuybacks = @(308.239, 277.698)
    CashDividends = @(134.331, 119.503)
    AdRevenue = @(394.106, 387.818)
    SystemRetailSales = @((7052.3 + 7377.8), (6896.8 + 6933.5))
}
$segmentRevenue = [ordered]@{
    'U.S. stores' = @(1611.761, 1541.944)
    'Supply chain' = @(2989.529, 2845.781)
    'International franchise' = @(338.704, 318.691)
    'Unallocated costs and reconciliation' = @(0, 0)
}
$segmentIncome = @(575.349, 320.070, 288.545)
$segmentOperatingBridge = @(-98.696, -88.827, -44.640, -1.855, 4.028)
$cash = 229.035
$restrictedCash = 167.958
$adRestrictedCash = 71.422
$facilityCommitment = 320.0
$lettersOfCredit = 71.1
$carryingDebt = @(1326.786, 3559.118)
$notePrincipal = @(940.000, 379.000, 826.625, 648.000, 500.000, 972.500, 500.000)
$financeLeases = 126.613
$financingObligation = 14.616
$operatingLeaseLiabilities = @(46.150, 189.769)
$dpcDashInvestment = 15.175
$stepUp = 0.05
$basicShares = 32896056
$quarterBasicWeighted = 33035670
$quarterDilutedWeighted = 33114893
$opCapital2025 = @(324.022, 159.256, 10.726, 315.958, 79.189, 39.767, -135.029, -53.204)
$opCapital2024 = @(301.179, 155.025, 11.578, 309.104, 70.919, 40.363, -85.898, -58.203)
$fy25TaxExpense = 168.634
$fy25PretaxIncome = 770.338
$historic21 = @{Revenue = 4357.373; EBIT = 780.408; Net = 510.467; DA = 72.923; Capex = 94.172; CFO = 654.206}
$historic22 = @{Revenue = 4537.158; EBIT = 767.925; Gain = 21.173; Net = 452.263; DA = 80.251; Capex = 87.234; CFO = 475.317}
$historic20 = @{Revenue = 4117.411; EBIT = 725.642; Net = 491.296; DA = 65.038; Capex = 88.768; CFO = 592.794}
$recessionRevenue = @(1437.3, 1462.9, 1425.1, 1404.1, 1570.9, 1652.2)
$recessionEBIT = @(214.2, 193.9, 195.0, 189.5, 227.7, 259.1)
$recessionExtraWeekEBIT = 6.7
$recessionExtraWeekRevenue = 34.4

function Sum($values) { ($values | Measure-Object -Sum).Sum }
function Show-Money($number) { '{0:N3}' -f $number }
function Show-Stat($label, $value) { '{0} | {1}' -f $label, (Show-Money $value) }

$annual.WorkingCapitalCashChange = @(for ($i = 0; $i -lt 3; $i++) {
    $annual.ReceivableCashChange[$i] + $annual.InventoryPrepaidsCashChange[$i] + $annual.PayableAccrualCashChange[$i] + $annual.InsuranceCashChange[$i] + $annual.OperatingLeaseCashChange[$i]
})
$ltm = @{}
foreach ($key in $yearToDate.Keys) { $ltm[$key] = $annual[$key][0] + $yearToDate[$key][0] - $yearToDate[$key][1] }
$labels = [ordered]@{
    Revenue = 'Revenue'
    OperatingIncome = 'Operating income'
    NetIncome = 'Net income'
    Depreciation = 'D&A'
    Capex = 'Cash capex, including capitalized software'
    WorkingCapitalCashChange = 'Working-capital investment excluding advertising fund, positive is a cash use (D)'
    SBC = 'Equity-based compensation expense'
    OtherInvestingOutflow = 'Other investing outflow, combined filing line'
    RefranchisingGain = 'Refranchising gain / (loss), pretax'
    AircraftGain = 'Corporate aircraft sale gain, pretax'
    InvestmentGainLoss = 'DPC Dash investment gain / (loss), pretax non-operating'
}
$table = @(
    '### Financials ($ millions)',
    '',
    '| Line | TTM to September 6, 2026 (D) | FY2025 | FY2024 | FY2023 |',
    '|---|---:|---:|---:|---:|'
)
foreach ($key in $labels.Keys) {
    $values = @($ltm[$key]) + $annual[$key]
    if ($key -eq 'WorkingCapitalCashChange') { $values = $values | ForEach-Object { -$_ } }
    $formatted = $values | ForEach-Object { Show-Money $_ }
    $table += '| {0} | {1} |' -f $labels[$key], ($formatted -join ' | ')
}
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding utf8
$table

''
'Segment revenue FY25/FY24 and FY25 segment income in filing order'
foreach ($key in $segmentRevenue.Keys) { '{0} | {1} | {2}' -f $key, (Show-Money $segmentRevenue[$key][0]), (Show-Money $segmentRevenue[$key][1]) }
$segmentIncome | ForEach-Object { Show-Money $_ }
Show-Stat 'Segment income bridge' (Sum $segmentOperatingBridge)
Show-Stat 'Reconciled EBIT' ((Sum $segmentIncome) + (Sum $segmentOperatingBridge))
''
Show-Stat 'Debt carrying amount' (Sum $carryingDebt)
Show-Stat 'Fixed note principal' (Sum $notePrincipal)
Show-Stat 'Gross financing obligations before issue costs' ((Sum $notePrincipal) + $financeLeases + $financingObligation)
Show-Stat 'Operating lease liabilities' (Sum $operatingLeaseLiabilities)
Show-Stat 'Revolver availability' ($facilityCommitment - $lettersOfCredit)
Show-Stat 'Cash plus revolver' ($cash + $facilityCommitment - $lettersOfCredit)
Show-Stat '2027 note principal less free cash and unused revolver' ($notePrincipal[0] + $notePrincipal[1] - $cash - $facilityCommitment + $lettersOfCredit)
Show-Stat 'Minimum annualized additional interest at July 2027 ARD' (($notePrincipal[0] + $notePrincipal[1]) * $stepUp)
Show-Stat 'LTM interest expense' $ltm.InterestExpense
Show-Stat 'LTM EBIT / gross interest' ($ltm.OperatingIncome / $ltm.InterestExpense)
Show-Stat 'LTM EBIT / gross interest excluding refranchising and aircraft gains' (($ltm.OperatingIncome - $ltm.RefranchisingGain - $ltm.AircraftGain) / $ltm.InterestExpense)
Show-Stat 'LTM reported CFO less cash capex' ($ltm.CashFromOperations - $ltm.Capex)
Show-Stat 'LTM CFO less capex, excluding cash change in restricted advertising fund' ($ltm.CashFromOperations - $ltm.Capex - $ltm.AdFundCashChange)
Show-Stat 'LTM cash buybacks including excise tax' $ltm.CashBuybacks
Show-Stat 'LTM cash dividends' $ltm.CashDividends
Show-Stat 'FY23-FY25 cumulative cash buybacks' (Sum $annual.CashBuybacks)
Show-Stat 'FY23-FY25 cumulative cash dividends' (Sum $annual.CashDividends)
Show-Stat 'FY25 average proxy operating capital' (((Sum $opCapital2025) + (Sum $opCapital2024)) / 2)
Show-Stat 'FY25 return on proxy operating capital, percent' (100 * ($annual.OperatingIncome[0] - $annual.RefranchisingGain[0]) * (1 - $fy25TaxExpense / $fy25PretaxIncome) / (((Sum $opCapital2025) + (Sum $opCapital2024)) / 2))
Show-Stat 'FY22 to recent basic share change, percent' (100 * ($basicShares / 35419718 - 1))
Show-Stat 'Diluted common share estimate' ($basicShares + $quarterDilutedWeighted - $quarterBasicWeighted)
Show-Stat 'LTM reported operating margin, percent' (100 * $ltm.OperatingIncome / $ltm.Revenue)
Show-Stat 'LTM ex-gain EBIT margin on revenue ex advertising, percent' (100 * ($ltm.OperatingIncome - $ltm.RefranchisingGain - $ltm.AircraftGain) / ($ltm.Revenue - $ltm.AdRevenue))
Show-Stat 'LTM system retail sales' $ltm.SystemRetailSales
Show-Stat 'FY23-FY25 revenue CAGR, percent' (100 * ([Math]::Pow($annual.Revenue[0] / $annual.Revenue[2], 0.5) - 1))
Show-Stat 'FY23-FY25 system sales CAGR, percent' (100 * ([Math]::Pow($annual.SystemRetailSales[0] / $annual.SystemRetailSales[2], 0.5) - 1))
Show-Stat 'LTM revenue growth over FY25 base, percent' (100 * ($ltm.Revenue / $annual.Revenue[0] - 1))

''
'Historical stress years, dollars in millions'
for ($i = 0; $i -lt $recessionRevenue.Count; $i++) { Show-Stat ('FY{0} EBIT margin, percent' -f (2006 + $i)) (100 * $recessionEBIT[$i] / $recessionRevenue[$i]) }
Show-Stat 'FY06-09 average annual reported EBIT margin, percent' ((Sum (0..3 | ForEach-Object { 100 * $recessionEBIT[$_] / $recessionRevenue[$_] })) / 4)
Show-Stat 'FY06-10 average annual reported EBIT margin, percent' ((Sum (0..4 | ForEach-Object { 100 * $recessionEBIT[$_] / $recessionRevenue[$_] })) / 5)
Show-Stat 'FY06-11 average annual reported EBIT margin, percent' ((Sum (0..5 | ForEach-Object { 100 * $recessionEBIT[$_] / $recessionRevenue[$_] })) / 6)
Show-Stat 'FY09 52-week EBIT margin, percent, approximate' (100 * ($recessionEBIT[3] - $recessionExtraWeekEBIT) / ($recessionRevenue[3] - $recessionExtraWeekRevenue))
Show-Stat 'FY21 EBIT margin, percent' (100 * $historic21.EBIT / $historic21.Revenue)
Show-Stat 'FY22 reported EBIT margin, percent' (100 * $historic22.EBIT / $historic22.Revenue)
Show-Stat 'FY22 ex-refranchising EBIT margin, percent' (100 * ($historic22.EBIT - $historic22.Gain) / $historic22.Revenue)
Show-Stat 'FY21-23 average annual reported EBIT margin, percent' ((100 * ($historic21.EBIT / $historic21.Revenue + $historic22.EBIT / $historic22.Revenue + $annual.OperatingIncome[2] / $annual.Revenue[2])) / 3)
Show-Stat 'FY21-24 average annual reported EBIT margin, percent' ((100 * ($historic21.EBIT / $historic21.Revenue + $historic22.EBIT / $historic22.Revenue + $annual.OperatingIncome[2] / $annual.Revenue[2] + $annual.OperatingIncome[1] / $annual.Revenue[1])) / 4)
Show-Stat '2007-09 delivery spending change, percent' (100 * (10.3 / 11.6 - 1))
Show-Stat '2021-22 delivery spending change, percent' (100 * (17.3 / 19.8 - 1))
