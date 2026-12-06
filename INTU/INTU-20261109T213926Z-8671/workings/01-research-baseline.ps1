# INTU research-stage calculations. All monetary inputs are USD millions unless stated.
# Sources are Intuit FY2026, FY2025, FY2024, FY2023 and FY2022 Forms 10-K,
# the FY2026 Form 10-Q for the nine months ended April 30, 2026, Intuit's
# August 25, 2026 earnings release, and IRS filing-season statistics.

$history = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]12726; OpIncome=[decimal]2571; NetIncome=[decimal]2066; Dep=[decimal]187; Amort=[decimal]559; CapexPPE=[decimal]157; CapSoftware=[decimal]72; WCInvestment=[decimal]436; SBC=[decimal]1308; LoanReinvestment=[decimal]414; Acquisitions=[decimal]5682; NetBorrowing=[decimal]4882; Buybacks=[decimal]1861; Dividends=[decimal]774; Cash=[decimal]2796; Shares=[decimal]281.932 }
    [pscustomobject]@{ FY=2023; Revenue=[decimal]14368; OpIncome=[decimal]3141; NetIncome=[decimal]2384; Dep=[decimal]160; Amort=[decimal]646; CapexPPE=[decimal]210; CapSoftware=[decimal]50; WCInvestment=[decimal]-601; SBC=[decimal]1712; LoanReinvestment=[decimal]256; Acquisitions=[decimal]33; NetBorrowing=[decimal]-810; Buybacks=[decimal]1967; Dividends=[decimal]889; Cash=[decimal]2848; Shares=[decimal]280.421 }
    [pscustomobject]@{ FY=2024; Revenue=[decimal]16285; OpIncome=[decimal]3630; NetIncome=[decimal]2963; Dep=[decimal]159; Amort=[decimal]630; CapexPPE=[decimal]191; CapSoftware=[decimal]59; WCInvestment=[decimal]429; SBC=[decimal]1940; LoanReinvestment=[decimal]236; Acquisitions=[decimal]83; NetBorrowing=[decimal]-89; Buybacks=[decimal]1988; Dividends=[decimal]1034; Cash=[decimal]3609; Shares=[decimal]280.268 }
    [pscustomobject]@{ FY=2025; Revenue=[decimal]18831; OpIncome=[decimal]4923; NetIncome=[decimal]3869; Dep=[decimal]172; Amort=[decimal]637; CapexPPE=[decimal]84; CapSoftware=[decimal]40; WCInvestment=[decimal]206; SBC=[decimal]1968; LoanReinvestment=[decimal]724; Acquisitions=[decimal]184; NetBorrowing=[decimal]-71; Buybacks=[decimal]2772; Dividends=[decimal]1189; Cash=[decimal]2884; Shares=[decimal]279.129 }
    [pscustomobject]@{ FY=2026; Revenue=[decimal]21448; OpIncome=[decimal]5884; NetIncome=[decimal]4566; Dep=[decimal]187; Amort=[decimal]659; CapexPPE=[decimal]175; CapSoftware=[decimal]46; WCInvestment=[decimal]4; SBC=[decimal]2056; LoanReinvestment=[decimal]292; Acquisitions=[decimal]0; NetBorrowing=[decimal]1692; Buybacks=[decimal]5412; Dividends=[decimal]1347; Cash=[decimal]4705; Shares=[decimal]268.384 }
)

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round([double]($numerator / $denominator * [decimal]100), 2)
}

"Known decimal test: (2 + 3) * 4 / 2 = $((([decimal]2 + [decimal]3) * [decimal]4) / [decimal]2)"
""
"TTM bridge at 2026-11-09; no post-FY2026 10-Q had been filed, so both YTD columns are zero-length periods:"
$ttm = [ordered]@{
    Revenue = [decimal]21448
    NetIncome = [decimal]4566
    DA = [decimal](187 + 659)
    Capex = [decimal](175 + 46)
    WCInvestment = [decimal]4
}
foreach ($line in $ttm.Keys) {
    $fy = $ttm[$line]
    $currentYtd = [decimal]0
    $priorYtd = [decimal]0
    $result = $fy + $currentYtd - $priorYtd
    "{0,-16} FY2026={1,8:N0} + currentYTD={2,4:N0} - priorYTD={3,4:N0} = TTM={4,8:N0}" -f $line,$fy,$currentYtd,$priorYtd,$result
}

""
"Five-year history and derived ratios:"
"FY  Revenue  OpMargin  NetMargin  D&A  D&A/Rev  Capex  Capex/Rev  WCInvest  WC/Rev  SBC  SBC/Rev"
foreach ($h in $history) {
    $da = $h.Dep + $h.Amort
    $capex = $h.CapexPPE + $h.CapSoftware
    "{0} {1,8:N0} {2,8:N2}% {3,9:N2}% {4,5:N0} {5,7:N2}% {6,6:N0} {7,9:N2}% {8,8:N0} {9,7:N2}% {10,5:N0} {11,7:N2}%" -f $h.FY,$h.Revenue,(Pct $h.OpIncome $h.Revenue),(Pct $h.NetIncome $h.Revenue),$da,(Pct $da $h.Revenue),$capex,(Pct $capex $h.Revenue),$h.WCInvestment,(Pct $h.WCInvestment $h.Revenue),$h.SBC,(Pct $h.SBC $h.Revenue)
}

""
"Owner-cash-flow bridge (reported, not normalized): NI + D&A - capex - WC investment - loan-book reinvestment - acquisitions + net borrowing"
"FY  NI   D&A Capex WCInv LoanReinv Acq NetBorrow OwnerCashFlow"
foreach ($h in $history) {
    $da = $h.Dep + $h.Amort
    $capex = $h.CapexPPE + $h.CapSoftware
    $ownerCashFlow = $h.NetIncome + $da - $capex - $h.WCInvestment - $h.LoanReinvestment - $h.Acquisitions + $h.NetBorrowing
    "{0} {1,5:N0} {2,4:N0} {3,5:N0} {4,5:N0} {5,9:N0} {6,4:N0} {7,9:N0} {8,13:N0}" -f $h.FY,$h.NetIncome,$da,$capex,$h.WCInvestment,$h.LoanReinvestment,$h.Acquisitions,$h.NetBorrowing,$ownerCashFlow
}

""
"Capital allocation and share count:"
"FY Buybacks Dividends EndingShares ShareChange"
$priorShares = $null
foreach ($h in $history) {
    $change = if ($null -eq $priorShares) { "n/a" } else { "{0:N3}" -f ($h.Shares - $priorShares) }
    "{0} {1,8:N0} {2,9:N0} {3,12:N3} {4,11}" -f $h.FY,$h.Buybacks,$h.Dividends,$h.Shares,$change
    $priorShares = $h.Shares
}

""
"FY2026 segment calculations:"
$segments = @(
    [pscustomobject]@{ Name="GBS"; Revenue=[decimal]12864; SegmentIncome=[decimal]9887 },
    [pscustomobject]@{ Name="Consumer"; Revenue=[decimal]8584; SegmentIncome=[decimal]6308 }
)
foreach ($s in $segments) {
    "{0,-10} revenue={1,7:N0}; segment income={2,7:N0}; disclosed-management-basis margin={3:N2}%" -f $s.Name,$s.Revenue,$s.SegmentIncome,(Pct $s.SegmentIncome $s.Revenue)
}
$unallocated = [decimal]10311
"Segment income total $((($segments | Measure-Object SegmentIncome -Sum).Sum)) less unallocated costs $unallocated = consolidated operating income $((($segments | Measure-Object SegmentIncome -Sum).Sum) - $unallocated)"

""
"Balance-sheet and diluted-share estimates at valuation cutoff:"
$cash = [decimal]4705
$currentInvestments = [decimal]2495
$longTermInvestments = [decimal]248
$postYearEndDebtRepayment = [decimal]750
$minimumOperatingCash = [decimal]3000
$liquidExcess = $cash + $currentInvestments - $postYearEndDebtRepayment - $minimumOperatingCash
$separateLongTermInvestments = $longTermInvestments
$totalExcessAssets = $liquidExcess + $separateLongTermInvestments
$debtPrincipalAtYearEnd = [decimal]7720
$proFormaDebt = $debtPrincipalAtYearEnd - $postYearEndDebtRepayment
$coverShares = [decimal]267.236
$incrementalDilution = [decimal]1.000
$dilutedShares = $coverShares + $incrementalDilution
"Liquid excess = cash $cash + current investments $currentInvestments - August debt repayment $postYearEndDebtRepayment - operating minimum $minimumOperatingCash = $liquidExcess"
"Separately valued nonmarketable long-term investments = $separateLongTermInvestments; total excess assets at carrying value = $totalExcessAssets"
"Debt principal pro forma = year-end $debtPrincipalAtYearEnd - August repayment $postYearEndDebtRepayment = $proFormaDebt"
"Diluted-share estimate = 2026-08-31 cover shares $coverShares + FY2026 incremental dilutive awards $incrementalDilution = $dilutedShares million"

""
"Tax-market scale checks (not homogeneous market shares):"
$turboUnits = [decimal]39.0
$selfPreparedEfile = [decimal]65.730
$turboRevenue = [decimal]5296
"TurboTax federal units / IRS self-prepared e-files through 2026-05-08 = $turboUnits / $selfPreparedEfile = $(Pct $turboUnits $selfPreparedEfile)%"
"TurboTax revenue / U.S. federal TurboTax unit = $turboRevenue million / $turboUnits million = $([math]::Round([double]($turboRevenue / $turboUnits),2)) dollars; this is only a scale proxy because revenue includes Canada, assisted and ancillary money services."

""
"Consolidated economics checks:"
$costOfRevenue = [decimal](4016 + 63 + 174)
$grossProfit = [decimal]21448 - $costOfRevenue
$nopatAt24Pct = [decimal]5884 * ([decimal]1 - [decimal]0.24)
$fy2025ExcessAtMin = [decimal](2884 + 1668 + 94 - 3000)
$fy2026ExcessAtMin = [decimal](4705 + 2495 + 248 - 3000)
$fy2025Invested = [decimal](19710 + 5973) - $fy2025ExcessAtMin
$fy2026Invested = [decimal](18992 + 7669) - $fy2026ExcessAtMin
$averageInvested = ($fy2025Invested + $fy2026Invested) / [decimal]2
$fy2025AllCashNet = [decimal](19710 + 5973 - 2884 - 1668 - 94)
$fy2026AllCashNet = [decimal](18992 + 7669 - 4705 - 2495 - 248)
$averageAllCashNet = ($fy2025AllCashNet + $fy2026AllCashNet) / [decimal]2
"FY2026 gross profit = revenue 21448 - cost of revenue $costOfRevenue = $grossProfit; gross margin = $(Pct $grossProfit ([decimal]21448))%"
"NOPAT proxy = operating income 5884 * (1 - 24% normalized tax) = $nopatAt24Pct"
"Average invested capital retaining the judged 3000 operating-cash minimum = ($fy2025Invested + $fy2026Invested) / 2 = $averageInvested; proxy ROIC = $(Pct $nopatAt24Pct $averageInvested)%"
"If all cash and investments are netted, average invested capital = $averageAllCashNet and proxy ROIC = $(Pct $nopatAt24Pct $averageAllCashNet)%; this upper-bound convention understates required operating capital."
