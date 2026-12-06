# Fair Isaac Corporation (FICO) research-stage calculations
# Valuation date: 2026-11-15
# Units: USD millions except per-share/share data and ratios.
# Inputs are sourced from FICO FY2026 and FY2024 Forms 10-K and the FY2026 Q4 earnings exhibit.

$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic test required by the analytical policy.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal arithmetic test: 1 + 2 = $known (expected 3)"

$history = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]1377.270; OperatingIncome=[decimal]542.414; NetIncome=[decimal]373.541; DA=[decimal]20.465; PPECapex=[decimal]6.029; CapitalizedSoftware=[decimal]0; AR=[decimal]-31.557; Prepaids=[decimal]7.368; AP=[decimal]-2.802; AccruedComp=[decimal]-3.637; OtherLiabilities=[decimal]-28.830; DeferredRevenue=[decimal]23.547; SBC=[decimal]115.355; DebtProceeds=[decimal]1589.000; DebtRepayments=[decimal]988.250; FinanceLeaseBorrowing=[decimal]0; FinanceLeaseRepayments=[decimal]0; Buybacks=[decimal]1104.180; EndingCash=[decimal]133.202 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]1513.557; OperatingIncome=[decimal]642.830; NetIncome=[decimal]429.375; DA=[decimal]14.638; PPECapex=[decimal]4.237; CapitalizedSoftware=[decimal]0; AR=[decimal]-70.117; Prepaids=[decimal]-11.904; AP=[decimal]2.236; AccruedComp=[decimal]4.631; OtherLiabilities=[decimal]-7.057; DeferredRevenue=[decimal]18.763; SBC=[decimal]123.847; DebtProceeds=[decimal]407.000; DebtRepayments=[decimal]402.000; FinanceLeaseBorrowing=[decimal]0; FinanceLeaseRepayments=[decimal]0; Buybacks=[decimal]405.526; EndingCash=[decimal]136.778 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]1717.526; OperatingIncome=[decimal]733.629; NetIncome=[decimal]512.811; DA=[decimal]13.827; PPECapex=[decimal]8.884; CapitalizedSoftware=[decimal]16.667; AR=[decimal]-34.144; Prepaids=[decimal]-14.034; AP=[decimal]3.316; AccruedComp=[decimal]3.195; OtherLiabilities=[decimal]7.216; DeferredRevenue=[decimal]13.966; SBC=[decimal]149.439; DebtProceeds=[decimal]947.000; DebtRepayments=[decimal]602.000; FinanceLeaseBorrowing=[decimal]11.740; FinanceLeaseRepayments=[decimal]1.333; Buybacks=[decimal]821.702; EndingCash=[decimal]150.667 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]1990.869; OperatingIncome=[decimal]924.850; NetIncome=[decimal]651.946; DA=[decimal]14.952; PPECapex=[decimal]8.922; CapitalizedSoftware=[decimal]30.485; AR=[decimal]-100.377; Prepaids=[decimal]0.610; AP=[decimal]9.849; AccruedComp=[decimal]10.065; OtherLiabilities=[decimal]31.566; DeferredRevenue=[decimal]29.740; SBC=[decimal]156.667; DebtProceeds=[decimal]2225.000; DebtRepayments=[decimal]1368.750; FinanceLeaseBorrowing=[decimal]0; FinanceLeaseRepayments=[decimal]3.144; Buybacks=[decimal]1414.502; EndingCash=[decimal]134.136 },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]2534.873; OperatingIncome=[decimal]1265.694; NetIncome=[decimal]834.967; DA=[decimal]16.718; PPECapex=[decimal]2.140; CapitalizedSoftware=[decimal]35.550; AR=[decimal]-62.346; Prepaids=[decimal]-1.496; AP=[decimal]2.365; AccruedComp=[decimal]7.187; OtherLiabilities=[decimal]72.896; DeferredRevenue=[decimal]32.610; SBC=[decimal]185.457; DebtProceeds=[decimal]4095.000; DebtRepayments=[decimal]1885.000; FinanceLeaseBorrowing=[decimal]0; FinanceLeaseRepayments=[decimal]3.450; Buybacks=[decimal]3045.991; EndingCash=[decimal]217.599 }
)

Write-Output ''
Write-Output 'Five-year history and ratios:'
Write-Output 'FY | Revenue | Op margin | Net margin | D&A | D&A/rev | Capex* | Capex/rev | WC investment** | WC/rev | SBC | SBC/rev | Net borrowing | Buybacks'
foreach ($row in $history) {
    $capex = $row.PPECapex + $row.CapitalizedSoftware
    $wcCashEffect = $row.AR + $row.Prepaids + $row.AP + $row.AccruedComp + $row.OtherLiabilities + $row.DeferredRevenue
    $wcInvestment = -$wcCashEffect
    $netBorrowing = $row.DebtProceeds + $row.FinanceLeaseBorrowing - $row.DebtRepayments - $row.FinanceLeaseRepayments
    $opMargin = $row.OperatingIncome / $row.Revenue
    $netMargin = $row.NetIncome / $row.Revenue
    $daRatio = $row.DA / $row.Revenue
    $capexRatio = $capex / $row.Revenue
    $wcRatio = $wcInvestment / $row.Revenue
    $sbcRatio = $row.SBC / $row.Revenue
    Write-Output ("{0} | {1:N3} | {2:P2} | {3:P2} | {4:N3} | {5:P2} | {6:N3} | {7:P2} | {8:N3} | {9:P2} | {10:N3} | {11:P2} | {12:N3} | {13:N3}" -f $row.FY,$row.Revenue,$opMargin,$netMargin,$row.DA,$daRatio,$capex,$capexRatio,$wcInvestment,$wcRatio,$row.SBC,$sbcRatio,$netBorrowing,$row.Buybacks)
}
Write-Output '* Capex = purchases of property/equipment + capitalized internal-use software.'
Write-Output '** WC investment = negative of the cash-flow-statement sum of changes in A/R, prepaids/other assets, A/P, accrued compensation, other liabilities, and deferred revenue. A negative value is a release of working capital.'
Write-Output 'Net borrowing includes new finance-lease obligations and finance-lease repayments. Cash capex excludes the separately disclosed $11.740 million FY2024 non-cash finance-lease asset.'

# TTM bridge. No FY2027 interim report existed by the valuation date, so TTM equals FY2026.
$fy2026 = $history | Where-Object { $_.FY -eq 2026 }
$ttmRevenue = $fy2026.Revenue
$ttmNetIncome = $fy2026.NetIncome
$ttmDA = $fy2026.DA
$ttmCapex = $fy2026.PPECapex + $fy2026.CapitalizedSoftware
$ttmWCCashEffect = $fy2026.AR + $fy2026.Prepaids + $fy2026.AP + $fy2026.AccruedComp + $fy2026.OtherLiabilities + $fy2026.DeferredRevenue
$ttmWCInvestment = -$ttmWCCashEffect
$ttmNetBorrowing = $fy2026.DebtProceeds + $fy2026.FinanceLeaseBorrowing - $fy2026.DebtRepayments - $fy2026.FinanceLeaseRepayments
$otherIdentifiedReinvestment = [decimal]12.810
$ownerCashBeforeBorrowing = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $otherIdentifiedReinvestment
$reportedOwnerCash = $ownerCashBeforeBorrowing + $ttmNetBorrowing

Write-Output ''
Write-Output 'TTM bridge (FY2026 + no current YTD - no prior YTD):'
Write-Output ("Revenue: {0:N3} + N/A - N/A = {0:N3}" -f $ttmRevenue)
Write-Output ("Net income: {0:N3} + N/A - N/A = {0:N3}" -f $ttmNetIncome)
Write-Output ("D&A: {0:N3} + N/A - N/A = {0:N3}" -f $ttmDA)
Write-Output ("Capex: {0:N3} + N/A - N/A = {0:N3}" -f $ttmCapex)
Write-Output ("Working-capital investment: {0:N3} + N/A - N/A = {0:N3}" -f $ttmWCInvestment)

# Cross-check the annual totals against the latest interim filing plus Q4.
$nineMonthRevenue2026 = [decimal]1877.824
$q4Revenue2026 = [decimal]657.049
$nineMonthNetIncome2026 = [decimal]660.003
$q4NetIncome2026 = [decimal]174.964
Write-Output ("Revenue cross-check: nine-month 2026 {0:N3} + Q4 {1:N3} = {2:N3}" -f $nineMonthRevenue2026,$q4Revenue2026,($nineMonthRevenue2026+$q4Revenue2026))
Write-Output ("Net-income cross-check: nine-month 2026 {0:N3} + Q4 {1:N3} = {2:N3}" -f $nineMonthNetIncome2026,$q4NetIncome2026,($nineMonthNetIncome2026+$q4NetIncome2026))
Write-Output ''
Write-Output 'Mechanical owner-cash bridge before normalization:'
Write-Output ("Net income {0:N3} + D&A {1:N3} - capex {2:N3} - WC investment ({3:N3}) - other identified reinvestment {4:N3} = {5:N3} before net borrowing" -f $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWCInvestment,$otherIdentifiedReinvestment,$ownerCashBeforeBorrowing)
Write-Output ("Add net borrowing {0:N3} = reported owner cash {1:N3}" -f $ttmNetBorrowing,$reportedOwnerCash)
Write-Output 'SBC remains an expense in net income and is not added back. FY2026 one-offs are not normalized in this mechanical bridge.'

# Segment economics.
$scoresRevenue2026 = [decimal]1652.222
$scoresOI2026 = [decimal]1489.862
$scoresRevenue2025 = [decimal]1168.575
$scoresOI2025 = [decimal]1026.243
$softwareRevenue2026 = [decimal]882.651
$softwareOI2026 = [decimal]249.621
$softwareRevenue2025 = [decimal]822.294
$softwareOI2025 = [decimal]247.694
$softwareARR2026 = [decimal]850.9

Write-Output ''
Write-Output 'Segment unit-economics proxies:'
Write-Output ("Scores 2026 segment margin: {0:P2}; 2025: {1:P2}; expense per `$1 revenue 2026: `${2:N3}" -f ($scoresOI2026/$scoresRevenue2026),($scoresOI2025/$scoresRevenue2025),(1-($scoresOI2026/$scoresRevenue2026)))
Write-Output ("Software 2026 segment margin: {0:P2}; 2025: {1:P2}; expense per `$1 revenue 2026: `${2:N3}; revenue/ending ARR: {3:N3}x" -f ($softwareOI2026/$softwareRevenue2026),($softwareOI2025/$softwareRevenue2025),(1-($softwareOI2026/$softwareRevenue2026)),($softwareRevenue2026/$softwareARR2026))

# Balance sheet and share count.
$cash = [decimal]217.599
$minimumOperatingCash = [decimal]100.000
$excessCash = $cash - $minimumOperatingCash
$scoreSaleReceivable = [decimal]47.927
$scoreSaleDeferredTax = [decimal]11.503
$scoreSaleNetAsset = $scoreSaleReceivable - $scoreSaleDeferredTax
$marketableDeferredCompAssets = [decimal]51.714
$debtFace = [decimal]5285.000
$financeLeaseDebt = [decimal]3.063
$totalDebtIncludingFinanceLeases = $debtFace + $financeLeaseDebt
$totalCashNetDebt = $totalDebtIncludingFinanceLeases - $cash
$valuationDebtLessExcessAssets = $totalDebtIncludingFinanceLeases - $excessCash - $scoreSaleNetAsset
$daysRevenueMinimumCash = $minimumOperatingCash / $ttmRevenue * [decimal]365
$coverShares = [decimal]21.380929
$q4BasicWeightedShares = [decimal]21.446
$q4DilutedWeightedShares = [decimal]21.559
$incrementalDilution = $q4DilutedWeightedShares - $q4BasicWeightedShares
$pointDilutedShares = $coverShares + $incrementalDilution

Write-Output ''
Write-Output 'Balance-sheet/share calculations:'
Write-Output ("Cash {0:N3} - minimum operating cash {1:N3} = excess cash {2:N3}; minimum equals {3:N2} revenue days" -f $cash,$minimumOperatingCash,$excessCash,$daysRevenueMinimumCash)
Write-Output ("Marketable securities excluded from excess assets because all {0:N3} supports the non-qualified deferred-compensation plan." -f $marketableDeferredCompAssets)
Write-Output ("Borrowing principal {0:N3} + finance-lease debt {1:N3} = total debt {2:N3}; less total cash {3:N3} = net debt {4:N3}" -f $debtFace,$financeLeaseDebt,$totalDebtIncludingFinanceLeases,$cash,$totalCashNetDebt)
Write-Output ("Equity-sale receivable {0:N3} - associated deferred tax liability {1:N3} = net excess asset {2:N3}" -f $scoreSaleReceivable,$scoreSaleDeferredTax,$scoreSaleNetAsset)
Write-Output ("Total debt {0:N3} - excess cash {1:N3} - after-tax equity-sale asset {2:N3} = valuation debt net of identified excess assets {3:N3}" -f $totalDebtIncludingFinanceLeases,$excessCash,$scoreSaleNetAsset,$valuationDebtLessExcessAssets)
Write-Output ("Point diluted shares: cover shares {0:N6} + Q4 treasury-stock dilution ({1:N3} - {2:N3}) = {3:N6} million" -f $coverShares,$q4DilutedWeightedShares,$q4BasicWeightedShares,$pointDilutedShares)

# Five-year financing and repurchase totals.
$fiveYearNetBorrowing = [decimal]0
foreach ($row in $history) { $fiveYearNetBorrowing += ($row.DebtProceeds + $row.FinanceLeaseBorrowing - $row.DebtRepayments - $row.FinanceLeaseRepayments) }
$fiveYearBuybacks = ($history | Measure-Object -Property Buybacks -Sum).Sum
Write-Output ("FY2022-FY2026 cumulative net borrowing: {0:N3}; cumulative share repurchases: {1:N3}" -f $fiveYearNetBorrowing,$fiveYearBuybacks)

# Approximate reported accounting ROIC, using average 2025/2026 operating assets.
$assets2026 = [decimal]2075.022
$nonOperatingFinancialAssets2026 = [decimal]269.313 # cash + marketable securities
$operatingLiabilities2026 = [decimal]689.929 # AP + accrued comp + other accrued + deferred revenue + operating lease liabilities + other liabilities
$operatingCapital2026 = $assets2026 - $nonOperatingFinancialAssets2026 - $operatingLiabilities2026
$assets2025 = [decimal]1868.133
$nonOperatingFinancialAssets2025 = [decimal]188.761
$operatingLiabilities2025 = [decimal]558.226
$operatingCapital2025 = $assets2025 - $nonOperatingFinancialAssets2025 - $operatingLiabilities2025
$averageOperatingCapital = ($operatingCapital2025 + $operatingCapital2026) / [decimal]2
$effectiveTaxRate2026 = [decimal]0.241
$reportedNOPAT = $fy2026.OperatingIncome * (1 - $effectiveTaxRate2026)
$reportedROIC = $reportedNOPAT / $averageOperatingCapital

Write-Output ''
Write-Output ("Approximate reported ROIC: operating income {0:N3} x (1 - {1:P1}) / average operating capital {2:N3} = {3:P2}" -f $fy2026.OperatingIncome,$effectiveTaxRate2026,$averageOperatingCapital,$reportedROIC)
Write-Output 'This ROIC is a derived accounting proxy, not a forecast: it uses the reported effective tax rate, includes FY2026 one-offs, and excludes cash/marketable securities and non-interest operating liabilities from capital.'
