$ErrorActionPreference = 'Stop'

# Walmart research-stage calculations. All monetary inputs are USD millions
# except per-store figures, per-share figures, and explicit share counts.
# Sources: Walmart FY2026 Form 10-K, Q2 FY2027 Form 10-Q, and FY2022-FY2026
# earnings releases/annual filings. The script keeps sourced inputs separate
# from derived outputs so later stages can change an input and rerun it.

function Pct([decimal]$numerator, [decimal]$denominator) {
    return ($numerator / $denominator) * [decimal]100
}

function Show-Bridge([string]$name, [decimal]$fy, [decimal]$cytd, [decimal]$pytd) {
    $ttm = $fy + $cytd - $pytd
    Write-Host ('{0,-28} FY {1,12:N0} + CYTD {2,12:N0} - PYTD {3,12:N0} = TTM {4,12:N0}' -f $name, $fy, $cytd, $pytd, $ttm)
    return $ttm
}

$baseline = [ordered]@{
    TotalRevenue = @{ FY = [decimal]713163; CYTD = [decimal]365688; PYTD = [decimal]343011 }
    NetSales = @{ FY = [decimal]706413; CYTD = [decimal]361784; PYTD = [decimal]339731 }
    NetIncomeAttributable = @{ FY = [decimal]21893; CYTD = [decimal]11696; PYTD = [decimal]11513 }
    DepreciationAmortization = @{ FY = [decimal]14203; CYTD = [decimal]7746; PYTD = [decimal]6856 }
    CapitalExpenditures = @{ FY = [decimal]26642; CYTD = [decimal]14181; PYTD = [decimal]11409 }
    OperatingIncome = @{ FY = [decimal]29825; CYTD = [decimal]16876; PYTD = [decimal]14421 }
}

# Cash-flow statement working-capital components. Positive = source of cash.
$wc = [ordered]@{
    FY = @{ Receivables = [decimal]-1136; Inventory = [decimal]-1443; AccountsPayable = [decimal]1611; AccruedLiabilities = [decimal]1607; IncomeTaxes = [decimal]113 }
    CYTD = @{ Receivables = [decimal]9; Inventory = [decimal]-2660; AccountsPayable = [decimal]1648; AccruedLiabilities = [decimal]-1449; IncomeTaxes = [decimal]-211 }
    PYTD = @{ Receivables = [decimal]-405; Inventory = [decimal]-659; AccountsPayable = [decimal]1302; AccruedLiabilities = [decimal]-1453; IncomeTaxes = [decimal]66 }
}

function Sum-Wc($period) {
    [decimal]$sum = 0
    foreach ($value in $period.Values) { $sum += [decimal]$value }
    return $sum
}

$wcCashFY = Sum-Wc $wc.FY
$wcCashCYTD = Sum-Wc $wc.CYTD
$wcCashPYTD = Sum-Wc $wc.PYTD
$wcInvestmentFY = -$wcCashFY
$wcInvestmentCYTD = -$wcCashCYTD
$wcInvestmentPYTD = -$wcCashPYTD
$wcInvestmentTTM = $wcInvestmentFY + $wcInvestmentCYTD - $wcInvestmentPYTD

$borrowing = [ordered]@{
    FY = @{ ShortTermNet = [decimal]3523; LongTermProceeds = [decimal]3983; LongTermRepayments = [decimal]-2625 }
    CYTD = @{ ShortTermNet = [decimal]3923; LongTermProceeds = [decimal]4230; LongTermRepayments = [decimal]-2303 }
    PYTD = @{ ShortTermNet = [decimal]759; LongTermProceeds = [decimal]3983; LongTermRepayments = [decimal]-875 }
}

function Sum-Values($period) {
    [decimal]$sum = 0
    foreach ($value in $period.Values) { $sum += [decimal]$value }
    return $sum
}

$netBorrowingFY = Sum-Values $borrowing.FY
$netBorrowingCYTD = Sum-Values $borrowing.CYTD
$netBorrowingPYTD = Sum-Values $borrowing.PYTD
$netBorrowingTTM = $netBorrowingFY + $netBorrowingCYTD - $netBorrowingPYTD

'TTM baseline bridge (USD millions)'
$ttmRevenue = Show-Bridge 'Total revenue' $baseline.TotalRevenue.FY $baseline.TotalRevenue.CYTD $baseline.TotalRevenue.PYTD
$ttmNetSales = Show-Bridge 'Net sales' $baseline.NetSales.FY $baseline.NetSales.CYTD $baseline.NetSales.PYTD
$ttmNetIncome = Show-Bridge 'Net income attributable' $baseline.NetIncomeAttributable.FY $baseline.NetIncomeAttributable.CYTD $baseline.NetIncomeAttributable.PYTD
$ttmDA = Show-Bridge 'D&A' $baseline.DepreciationAmortization.FY $baseline.DepreciationAmortization.CYTD $baseline.DepreciationAmortization.PYTD
$ttmCapex = Show-Bridge 'Capital expenditures' $baseline.CapitalExpenditures.FY $baseline.CapitalExpenditures.CYTD $baseline.CapitalExpenditures.PYTD
$ttmOperatingIncome = Show-Bridge 'Operating income' $baseline.OperatingIncome.FY $baseline.OperatingIncome.CYTD $baseline.OperatingIncome.PYTD
'Working-capital investment   FY {0,12:N0} + CYTD {1,12:N0} - PYTD {2,12:N0} = TTM {3,12:N0}' -f $wcInvestmentFY, $wcInvestmentCYTD, $wcInvestmentPYTD, $wcInvestmentTTM
'Net borrowing                FY {0,12:N0} + CYTD {1,12:N0} - PYTD {2,12:N0} = TTM {3,12:N0}' -f $netBorrowingFY, $netBorrowingCYTD, $netBorrowingPYTD, $netBorrowingTTM

# Policy bridge. SBC is already an expense in net income and is not added back.
$unadjustedOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $wcInvestmentTTM + $netBorrowingTTM
'Unadjusted owner cash flow = NI {0:N0} + D&A {1:N0} - capex {2:N0} - WC investment {3:N0} + net borrowing {4:N0} = {5:N0}' -f $ttmNetIncome, $ttmDA, $ttmCapex, $wcInvestmentTTM, $netBorrowingTTM, $unadjustedOwnerCash
''

$history = @(
    [ordered]@{ Year='FY2022'; NetSales=[decimal]567762; TotalRevenue=[decimal]572754; CostOfSales=[decimal]429000; OperatingIncome=[decimal]25942; NetIncome=[decimal]13673; DA=[decimal]10658; Capex=[decimal]13106; WCInvestment=[decimal]6597; SBC=[decimal]1163 },
    [ordered]@{ Year='FY2023'; NetSales=[decimal]605881; TotalRevenue=[decimal]611289; CostOfSales=[decimal]463721; OperatingIncome=[decimal]20428; NetIncome=[decimal]11680; DA=[decimal]10945; Capex=[decimal]16857; WCInvestment=[decimal]-2553; SBC=[decimal]1578 },
    [ordered]@{ Year='FY2024'; NetSales=[decimal]642637; TotalRevenue=[decimal]648125; CostOfSales=[decimal]490142; OperatingIncome=[decimal]27012; NetIncome=[decimal]15511; DA=[decimal]11853; Capex=[decimal]20606; WCInvestment=[decimal]-1943; SBC=[decimal]2093 },
    [ordered]@{ Year='FY2025'; NetSales=[decimal]674538; TotalRevenue=[decimal]680985; CostOfSales=[decimal]511753; OperatingIncome=[decimal]29348; NetIncome=[decimal]19436; DA=[decimal]12973; Capex=[decimal]23783; WCInvestment=[decimal]-181; SBC=[decimal]2769 },
    [ordered]@{ Year='FY2026'; NetSales=[decimal]706413; TotalRevenue=[decimal]713163; CostOfSales=[decimal]535395; OperatingIncome=[decimal]29825; NetIncome=[decimal]21893; DA=[decimal]14203; Capex=[decimal]26642; WCInvestment=[decimal]-752; SBC=[decimal]3603 }
)

'Five-year ratio history'
'Year     Gross%   OpInc/NS%   NI/Rev%   Capex/NS%   D&A/NS%   WCinv/NS%   SBC/NS%'
foreach ($h in $history) {
    $grossProfit = $h.NetSales - $h.CostOfSales
    '{0,-8} {1,7:N2} {2,11:N2} {3,10:N2} {4,11:N2} {5,10:N2} {6,12:N2} {7,10:N2}' -f $h.Year, (Pct $grossProfit $h.NetSales), (Pct $h.OperatingIncome $h.NetSales), (Pct $h.NetIncome $h.TotalRevenue), (Pct $h.Capex $h.NetSales), (Pct $h.DA $h.NetSales), (Pct $h.WCInvestment $h.NetSales), (Pct $h.SBC $h.NetSales)
}
''

$segments = @(
    [ordered]@{ Year='FY2022'; USSales=[decimal]393247; USOI=[decimal]21587; IntlSales=[decimal]100959; IntlOI=[decimal]3758; SamSales=[decimal]73556; SamOI=[decimal]2259 },
    [ordered]@{ Year='FY2023'; USSales=[decimal]420553; USOI=[decimal]20620; IntlSales=[decimal]100983; IntlOI=[decimal]2965; SamSales=[decimal]84345; SamOI=[decimal]1964 },
    [ordered]@{ Year='FY2024'; USSales=[decimal]441817; USOI=[decimal]22154; IntlSales=[decimal]114641; IntlOI=[decimal]4909; SamSales=[decimal]86179; SamOI=[decimal]2192 },
    [ordered]@{ Year='FY2025'; USSales=[decimal]462415; USOI=[decimal]23882; IntlSales=[decimal]121885; IntlOI=[decimal]5501; SamSales=[decimal]90238; SamOI=[decimal]2404 },
    [ordered]@{ Year='FY2026'; USSales=[decimal]482975; USOI=[decimal]25158; IntlSales=[decimal]130423; IntlOI=[decimal]5103; SamSales=[decimal]93015; SamOI=[decimal]2442 }
)

'Segment operating margins'
'Year       U.S.%     International%     Sam''s%'
foreach ($s in $segments) {
    '{0,-8} {1,8:N2} {2,18:N2} {3,11:N2}' -f $s.Year, (Pct $s.USOI $s.USSales), (Pct $s.IntlOI $s.IntlSales), (Pct $s.SamOI $s.SamSales)
}
''

$ttmUSSales = [decimal]482975 + [decimal]242358 - [decimal]233074
$ttmUSOI = [decimal]25158 + [decimal]14017 - [decimal]12428
$ttmIntlSales = [decimal]130423 + [decimal]70308 - [decimal]60955
$ttmIntlOI = [decimal]5103 + [decimal]3041 - [decimal]2527
$ttmSamSales = [decimal]93015 + [decimal]49118 - [decimal]45702
$ttmSamOI = [decimal]2442 + [decimal]1352 - [decimal]1136
'TTM segment bridge results (USD millions; margin on net sales)'
'Walmart U.S. sales {0:N0}; OI {1:N0}; margin {2:N2}%' -f $ttmUSSales, $ttmUSOI, (Pct $ttmUSOI $ttmUSSales)
'International sales {0:N0}; OI {1:N0}; margin {2:N2}%' -f $ttmIntlSales, $ttmIntlOI, (Pct $ttmIntlOI $ttmIntlSales)
'Sam''s Club U.S. sales {0:N0}; OI {1:N0}; margin {2:N2}%' -f $ttmSamSales, $ttmSamOI, (Pct $ttmSamOI $ttmSamSales)
''

$segmentReinvestment = @(
    [ordered]@{ Year='FY2022'; USSales=[decimal]393247; USDA=[decimal]6773; USCapex=[decimal]8475; IntlSales=[decimal]100959; IntlDA=[decimal]1963; IntlCapex=[decimal]2497; SamSales=[decimal]73556; SamDA=[decimal]601; SamCapex=[decimal]622; CorpDA=[decimal]1321; CorpCapex=[decimal]1512 },
    [ordered]@{ Year='FY2023'; USSales=[decimal]420553; USDA=[decimal]7054; USCapex=[decimal]11425; IntlSales=[decimal]100983; IntlDA=[decimal]1964; IntlCapex=[decimal]2625; SamSales=[decimal]84345; SamDA=[decimal]609; SamCapex=[decimal]727; CorpDA=[decimal]1318; CorpCapex=[decimal]2080 },
    [ordered]@{ Year='FY2024'; USSales=[decimal]441817; USDA=[decimal]7671; USCapex=[decimal]13877; IntlSales=[decimal]114641; IntlDA=[decimal]2159; IntlCapex=[decimal]2911; SamSales=[decimal]86179; SamDA=[decimal]642; SamCapex=[decimal]1041; CorpDA=[decimal]1381; CorpCapex=[decimal]2777 },
    [ordered]@{ Year='FY2025'; USSales=[decimal]462415; USDA=[decimal]8549; USCapex=[decimal]16466; IntlSales=[decimal]121885; IntlDA=[decimal]2260; IntlCapex=[decimal]3178; SamSales=[decimal]90238; SamDA=[decimal]706; SamCapex=[decimal]1212; CorpDA=[decimal]1458; CorpCapex=[decimal]2927 },
    [ordered]@{ Year='FY2026'; USSales=[decimal]482975; USDA=[decimal]9390; USCapex=[decimal]20157; IntlSales=[decimal]130423; IntlDA=[decimal]2304; IntlCapex=[decimal]3197; SamSales=[decimal]93015; SamDA=[decimal]782; SamCapex=[decimal]914; CorpDA=[decimal]1727; CorpCapex=[decimal]2374 }
)
'Segment D&A and capex as percent of segment net sales; Corporate shown in USD millions'
'Year     US D&A% US capex%  Intl D&A% Intl capex%  Sam D&A% Sam capex%  Corp D&A Corp capex'
foreach ($s in $segmentReinvestment) {
    '{0,-8} {1,7:N2} {2,9:N2} {3,10:N2} {4,11:N2} {5,9:N2} {6,10:N2} {7,9:N0} {8,10:N0}' -f $s.Year, (Pct $s.USDA $s.USSales), (Pct $s.USCapex $s.USSales), (Pct $s.IntlDA $s.IntlSales), (Pct $s.IntlCapex $s.IntlSales), (Pct $s.SamDA $s.SamSales), (Pct $s.SamCapex $s.SamSales), $s.CorpDA, $s.CorpCapex
}
''

# Latest balance sheet, July 31, 2026.
$shortTermBorrowing = [decimal]10479
$longTermDebtCurrent = [decimal]3470
$longTermDebt = [decimal]36462
$financeLeaseCurrent = [decimal]880
$financeLeaseLongTerm = [decimal]5952
$interestBearingDebt = $shortTermBorrowing + $longTermDebtCurrent + $longTermDebt
$financeLeases = $financeLeaseCurrent + $financeLeaseLongTerm
$debtIncludingLeases = $interestBearingDebt + $financeLeases
$cash = [decimal]11529
$cashAndRestricted = [decimal]11992
$restrictedCash = $cashAndRestricted - $cash
$operatingCashMinimum = [decimal]8000
$nominalCashAboveMinimum = $cash - $operatingCashMinimum
$notFreelyTransferableCashAtFYEnd = [decimal]3900
$accessibleExcessCash = [decimal]0 # judgment: nominal surplus is less than the latest disclosed trapped/unavailable amount
$strategicInvestmentsFairValue = [decimal]4867

'Balance sheet (USD millions)'
'Interest-bearing debt: {0:N0}; finance leases: {1:N0}; total including leases: {2:N0}' -f $interestBearingDebt, $financeLeases, $debtIncludingLeases
'Cash: {0:N0}; restricted cash excluded: {1:N0}; operating minimum judgment: {2:N0}; nominal surplus: {3:N0}; accessible excess used: {4:N0}' -f $cash, $restrictedCash, $operatingCashMinimum, $nominalCashAboveMinimum, $accessibleExcessCash
'Strategic equity/debt investments at gross fair value, separately identified: {0:N0}' -f $strategicInvestmentsFairValue
''

# Diluted share count judgment at the valuation date.
$sharesOutstandingAug26 = [decimal]7933.746241
$quarterDilutiveAwards = [decimal]24
$supportedDilutedShares = $sharesOutstandingAug26 + $quarterDilutiveAwards
'Shares (millions): outstanding 2026-08-26 {0:N3} + Q2 dilutive awards {1:N0} = supported diluted count {2:N3}' -f $sharesOutstandingAug26, $quarterDilutiveAwards, $supportedDilutedShares
''

# Unit economics. These are segment-wide averages, not pure four-wall economics.
$usStores = [decimal]4611
$intlUnits = [decimal]5743
$samClubs = [decimal]601
$usSalesPerStore = [decimal]482975 / $usStores
$usOIPerStore = [decimal]25158 / $usStores
$intlSalesPerUnit = [decimal]130423 / $intlUnits
$intlOIPerUnit = [decimal]5103 / $intlUnits
$samSalesPerClub = [decimal]93015 / $samClubs
$samOIPerClub = [decimal]2442 / $samClubs
$samMembershipOtherIncome = [decimal]2525
$samPreMembershipIndicator = [decimal]2442 - $samMembershipOtherIncome

'FY2026 unit indicators (USD millions per unit)'
'Walmart U.S.: sales/store {0:N2}; operating income/store {1:N2}' -f $usSalesPerStore, $usOIPerStore
'International: sales/unit {0:N2}; operating income/unit {1:N2}' -f $intlSalesPerUnit, $intlOIPerUnit
'Sam''s Club: sales/club {0:N2}; operating income/club {1:N2}' -f $samSalesPerClub, $samOIPerClub
'Sam''s operating income less membership and other income = {0:N0} (indicator only; not a disclosed merchandise contribution margin)' -f $samPreMembershipIndicator
''

# Capital allocation totals for FY2022-FY2026.
$capexFiveYear = [decimal]13106 + 16857 + 20606 + 23783 + 26642
$dividendsFiveYear = [decimal]6152 + 6114 + 6140 + 6688 + 7507
$buybacksFiveYear = [decimal]9787 + 9920 + 2779 + 4494 + 8088
$salesCagr = ([math]::Pow([double]([decimal]706413 / [decimal]567762), [double]([decimal]1 / [decimal]4)) - 1) * 100
$oiCagr = ([math]::Pow([double]([decimal]29825 / [decimal]25942), [double]([decimal]1 / [decimal]4)) - 1) * 100
'FY2022-FY2026 allocation (USD millions): capex {0:N0}; dividends {1:N0}; buybacks {2:N0}' -f $capexFiveYear, $dividendsFiveYear, $buybacksFiveYear
'Four-year CAGR (double root, decimal ratio): net sales {0:N2}%; operating income {1:N2}%' -f $salesCagr, $oiCagr
''

# Current guidance math from the August 20, 2026 release.
$fy26NetSales = [decimal]706413
$guideLowSales = $fy26NetSales * ([decimal]1 + [decimal]0.04)
$guideHighSales = $fy26NetSales * ([decimal]1 + [decimal]0.05)
$guideCapexLow = $guideLowSales * [decimal]0.04
$guideCapexHigh = $guideHighSales * [decimal]0.04
$fy26AdjustedOperatingIncome = [decimal]31000
$guideAdjustedOILow = $fy26AdjustedOperatingIncome * ([decimal]1 + [decimal]0.07)
$guideAdjustedOIHigh = $fy26AdjustedOperatingIncome * ([decimal]1 + [decimal]0.085)
'FY2027 guidance-derived range (USD millions): net sales {0:N0}-{1:N0}; adjusted OI {2:N0}-{3:N0}; capex at about 4% {4:N0}-{5:N0}' -f $guideLowSales, $guideHighSales, $guideAdjustedOILow, $guideAdjustedOIHigh, $guideCapexLow, $guideCapexHigh
''

# Non-recurring TTM items, using the same FY + CYTD - PYTD bridge where possible.
# A positive value below is a charge/loss; a negative value is a benefit/gain.
$investmentLossTTM = [decimal]-2016 + [decimal]947 - [decimal]-2066
$phonePeChargeTTM = [decimal]722 + [decimal]0 - [decimal]0
$legalChargeTTM = [decimal]285 + [decimal]0 - [decimal]440
$reorganizationChargeTTM = [decimal]150 + [decimal]181 - [decimal]150
$tariffRefundBenefitTTM = [decimal]-2900
$taxAndInterestBenefitTTM = [decimal]-900
'TTM identified non-recurring items (USD millions; charge/loss positive, benefit/gain negative)'
'Investment fair-value/realized loss: {0:N0}' -f $investmentLossTTM
'PhonePe incremental SBC charge: {0:N0}' -f $phonePeChargeTTM
'Certain legal matters, net credit: {0:N0}' -f $legalChargeTTM
'Business reorganization charge: {0:N0}' -f $reorganizationChargeTTM
'Tariff refund recorded in cost of sales: {0:N0}' -f $tariffRefundBenefitTTM
'Unrecognized-tax-benefit income-tax and interest benefit: {0:N0}' -f $taxAndInterestBenefitTTM
''

# Competitor economics. These are directional because reporting scope and cost
# classification differ. Kroger adjusted profit is management's non-GAAP figure.
$competitors = @(
    [ordered]@{ Company='Walmart FY2026'; Sales=[decimal]706413; OI=[decimal]29825 },
    [ordered]@{ Company='Amazon North America FY2025'; Sales=[decimal]426305; OI=[decimal]29619 },
    [ordered]@{ Company='Amazon International FY2025'; Sales=[decimal]161894; OI=[decimal]4750 },
    [ordered]@{ Company='Costco FY2026 total revenue'; Sales=[decimal]303154; OI=[decimal]11685 },
    [ordered]@{ Company='Target FY2025'; Sales=[decimal]104780; OI=[decimal]5117 },
    [ordered]@{ Company='Kroger FY2025 GAAP'; Sales=[decimal]147642; OI=[decimal]1890 },
    [ordered]@{ Company='Kroger FY2025 adjusted FIFO'; Sales=[decimal]147642; OI=[decimal]4905 }
)
'Directional competitor operating margins'
foreach ($c in $competitors) {
    '{0,-37} {1,6:N2}%' -f $c.Company, (Pct $c.OI $c.Sales)
}
