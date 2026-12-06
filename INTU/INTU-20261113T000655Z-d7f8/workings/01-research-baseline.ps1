$ErrorActionPreference = 'Stop'

# INTU research-stage calculation workbook.
# Units are USD millions except shares (millions), per-share amounts, units, and ratios.
# Filing inputs are from Intuit's FY2026 and FY2024 Forms 10-K unless noted.

[decimal]$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 100 / 4 = $known"

$history = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]12726; OpIncome=[decimal]2571; NetIncome=[decimal]2066; Dep=[decimal]187; Amort=[decimal]559; PPandE=[decimal]157; InternalSoftware=[decimal]72; WCChange=[decimal]-436; SBC=[decimal]1308; LoanOriginations=[decimal]933; LoanSales=[decimal]0; LoanRepayments=[decimal]519 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]14368; OpIncome=[decimal]3141; NetIncome=[decimal]2384; Dep=[decimal]160; Amort=[decimal]646; PPandE=[decimal]210; InternalSoftware=[decimal]50; WCChange=[decimal]601; SBC=[decimal]1712; LoanOriginations=[decimal]1983; LoanSales=[decimal]0; LoanRepayments=[decimal]1727 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]16285; OpIncome=[decimal]3630; NetIncome=[decimal]2963; Dep=[decimal]159; Amort=[decimal]630; PPandE=[decimal]191; InternalSoftware=[decimal]59; WCChange=[decimal]-429; SBC=[decimal]1940; LoanOriginations=[decimal]2538; LoanSales=[decimal]234; LoanRepayments=[decimal]2068 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]18831; OpIncome=[decimal]4923; NetIncome=[decimal]3869; Dep=[decimal]172; Amort=[decimal]637; PPandE=[decimal]84; InternalSoftware=[decimal]40; WCChange=[decimal]-206; SBC=[decimal]1968; LoanOriginations=[decimal]3992; LoanSales=[decimal]562; LoanRepayments=[decimal]2706 },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]21448; OpIncome=[decimal]5884; NetIncome=[decimal]4566; Dep=[decimal]187; Amort=[decimal]659; PPandE=[decimal]175; InternalSoftware=[decimal]46; WCChange=[decimal]-4; SBC=[decimal]2056; LoanOriginations=[decimal]6755; LoanSales=[decimal]2210; LoanRepayments=[decimal]4253 }
)

Write-Output "`nFive-year history and ratios"
foreach ($y in $history) {
    [decimal]$da = $y.Dep + $y.Amort
    [decimal]$capex = $y.PPandE + $y.InternalSoftware
    [decimal]$wcInvestment = -$y.WCChange
    [decimal]$loanInvestment = $y.LoanOriginations - $y.LoanSales - $y.LoanRepayments
    [pscustomobject]@{
        FY = $y.FY
        Revenue = $y.Revenue
        OperatingMarginPct = [math]::Round([decimal]100 * $y.OpIncome / $y.Revenue, 3)
        NetMarginPct = [math]::Round([decimal]100 * $y.NetIncome / $y.Revenue, 3)
        DA = $da
        DAtoRevenuePct = [math]::Round([decimal]100 * $da / $y.Revenue, 3)
        Capex = $capex
        CapexToRevenuePct = [math]::Round([decimal]100 * $capex / $y.Revenue, 3)
        WCInvestment = $wcInvestment
        WCInvestmentToRevenuePct = [math]::Round([decimal]100 * $wcInvestment / $y.Revenue, 3)
        SBC = $y.SBC
        SBCToRevenuePct = [math]::Round([decimal]100 * $y.SBC / $y.Revenue, 3)
        LoanBookInvestment = $loanInvestment
        LoanInvestmentToRevenuePct = [math]::Round([decimal]100 * $loanInvestment / $y.Revenue, 3)
    } | Format-List | Out-String | Write-Output
}

# No FY2027 interim financial statements were filed by the 2026-11-12 valuation date.
$baseline = @(
    [pscustomobject]@{ Line='Revenue'; LatestFY=[decimal]21448; CurrentYTD=[decimal]0; PriorYTD=[decimal]0 },
    [pscustomobject]@{ Line='Net income'; LatestFY=[decimal]4566; CurrentYTD=[decimal]0; PriorYTD=[decimal]0 },
    [pscustomobject]@{ Line='D&A'; LatestFY=[decimal](187+659); CurrentYTD=[decimal]0; PriorYTD=[decimal]0 },
    [pscustomobject]@{ Line='Capex'; LatestFY=[decimal](175+46); CurrentYTD=[decimal]0; PriorYTD=[decimal]0 },
    [pscustomobject]@{ Line='Working-capital investment'; LatestFY=[decimal]4; CurrentYTD=[decimal]0; PriorYTD=[decimal]0 }
)

Write-Output "`nTTM formula: latest FY + current YTD - prior YTD"
foreach ($b in $baseline) {
    [decimal]$ttm = $b.LatestFY + $b.CurrentYTD - $b.PriorYTD
    [pscustomobject]@{ Line=$b.Line; LatestFY=$b.LatestFY; CurrentYTD=$b.CurrentYTD; PriorYTD=$b.PriorYTD; TTM=$ttm } |
        Format-List | Out-String | Write-Output
}

[decimal]$gbsRevenue = 12864
[decimal]$gbsSegmentOI = 9887
[decimal]$consumerRevenue = 8584
[decimal]$consumerSegmentOI = 6308
[decimal]$consolidatedRevenue = 21448
[decimal]$consolidatedOI = 5884
[decimal]$grossProfit = $consolidatedRevenue - [decimal]4253
[decimal]$rd = 3376

Write-Output "`nMargin and segment proxies"
[pscustomobject]@{
    GrossMarginPct = [math]::Round([decimal]100 * $grossProfit / $consolidatedRevenue, 3)
    GBSFiledSegmentMarginPct = [math]::Round([decimal]100 * $gbsSegmentOI / $gbsRevenue, 3)
    ConsumerFiledSegmentMarginPct = [math]::Round([decimal]100 * $consumerSegmentOI / $consumerRevenue, 3)
    ConsolidatedOperatingMarginPct = [math]::Round([decimal]100 * $consolidatedOI / $consolidatedRevenue, 3)
    RDtoRevenuePct = [math]::Round([decimal]100 * $rd / $consolidatedRevenue, 3)
} | Format-List | Out-String | Write-Output

[decimal]$turboTaxRevenue26 = 5296
[decimal]$turboTaxRevenue25 = 4933
[decimal]$turboTaxUnits26 = 39.0
[decimal]$turboTaxUnits25 = 39.9
[decimal]$irsSelfPreparedEfiles = 64.796
[decimal]$hAndRBlockTotalReturns = 22.3

Write-Output "`nTax unit proxies (not customer prices or like-for-like market shares)"
[pscustomobject]@{
    TurboTaxRevenuePerFederalUnitFY26 = [math]::Round($turboTaxRevenue26 / $turboTaxUnits26, 2)
    TurboTaxRevenuePerFederalUnitFY25 = [math]::Round($turboTaxRevenue25 / $turboTaxUnits25, 2)
    ProxyGrowthPct = [math]::Round([decimal]100 * (($turboTaxRevenue26 / $turboTaxUnits26) / ($turboTaxRevenue25 / $turboTaxUnits25) - 1), 2)
    TurboTaxUnitsDividedByIRSSelfPreparedEfilesPct = [math]::Round([decimal]100 * $turboTaxUnits26 / $irsSelfPreparedEfiles, 2)
    HRBlockTotalReturnsDividedByIRSTotalReturnsPct = [math]::Round([decimal]100 * $hAndRBlockTotalReturns / [decimal]140.222, 2)
} | Format-List | Out-String | Write-Output

[decimal]$businessLoanPurchases = 6200
[decimal]$loanProvision = 199
[decimal]$chargeOffs = 185
[decimal]$recoveries = 20
[decimal]$endingNetBusinessLoans = 1500

Write-Output "`nCredit proxies (not cohort returns)"
[pscustomobject]@{
    ProvisionToPurchasesPct = [math]::Round([decimal]100 * $loanProvision / $businessLoanPurchases, 2)
    NetChargeOffsToPurchasesPct = [math]::Round([decimal]100 * ($chargeOffs - $recoveries) / $businessLoanPurchases, 2)
    PurchasesToEndingNetBookTimes = [math]::Round($businessLoanPurchases / $endingNetBusinessLoans, 2)
} | Format-List | Out-String | Write-Output

# Balance sheet and known post-balance-sheet cash/debt movements.
[decimal]$cash = 4705
[decimal]$currentInvestments = 2495
[decimal]$longTermInvestments = 248
[decimal]$restrictedCustomerFunds = 5038
[decimal]$debtPrincipal = 7720
[decimal]$augustDebtRepayment = 750
[decimal]$unsettledJulyBuybacks = 31
[decimal]$augustDividendPerShare = 1.38
[decimal]$coverShares = 267.236
[decimal]$dilutiveEquivalents = 1.000
[decimal]$minimumOperatingLiquidity = 3000
[decimal]$postBalanceDividend = $augustDividendPerShare * $coverShares
[decimal]$proFormaCashAndInvestments = $cash + $currentInvestments + $longTermInvestments - $augustDebtRepayment - $unsettledJulyBuybacks - $postBalanceDividend
[decimal]$proFormaDebtPrincipal = $debtPrincipal - $augustDebtRepayment
[decimal]$excessAssets = $proFormaCashAndInvestments - $minimumOperatingLiquidity

Write-Output "`nBalance sheet and diluted-share derivations"
[pscustomobject]@{
    ReportedCashAndInvestmentsIncludingLongTerm = $cash + $currentInvestments + $longTermInvestments
    RestrictedCustomerFundsExcluded = $restrictedCustomerFunds
    KnownPostBalanceDividend = [math]::Round($postBalanceDividend, 3)
    ProFormaCashAndInvestments = [math]::Round($proFormaCashAndInvestments, 3)
    MinimumOperatingLiquidityJudgment = $minimumOperatingLiquidity
    ProFormaExcessAssets = [math]::Round($excessAssets, 3)
    ProFormaDebtPrincipal = $proFormaDebtPrincipal
    BestSupportedDilutedShares = $coverShares + $dilutiveEquivalents
} | Format-List | Out-String | Write-Output

$cashHistory = @(
    [pscustomobject]@{ FY=2022; CashCurrentInvestments=[decimal]3281; LongTermInvestments=[decimal]98 },
    [pscustomobject]@{ FY=2023; CashCurrentInvestments=[decimal]3662; LongTermInvestments=[decimal]105 },
    [pscustomobject]@{ FY=2024; CashCurrentInvestments=[decimal]4074; LongTermInvestments=[decimal]131 },
    [pscustomobject]@{ FY=2025; CashCurrentInvestments=[decimal]4552; LongTermInvestments=[decimal]94 },
    [pscustomobject]@{ FY=2026; CashCurrentInvestments=[decimal]7200; LongTermInvestments=[decimal]248 }
)
Write-Output "`nHistorical corporate liquidity"
foreach ($c in $cashHistory) {
    [pscustomobject]@{ FY=$c.FY; TotalCorporateLiquidity=$c.CashCurrentInvestments+$c.LongTermInvestments } |
        Format-List | Out-String | Write-Output
}

[decimal]$cashOperatingCostProxy = ($consolidatedRevenue - $consolidatedOI) - [decimal]846 - [decimal]2056
Write-Output "`nLiquidity floor scale check"
[pscustomobject]@{
    CashOperatingCostProxy = $cashOperatingCostProxy
    MinimumLiquidityAsRevenuePct = [math]::Round([decimal]100 * $minimumOperatingLiquidity / $consolidatedRevenue, 2)
    MonthsOfCashOperatingCost = [math]::Round([decimal]12 * $minimumOperatingLiquidity / $cashOperatingCostProxy, 2)
    ExcessIfMinimumIs2000 = [math]::Round($proFormaCashAndInvestments - [decimal]2000, 3)
    ExcessIfMinimumIs4000 = [math]::Round($proFormaCashAndInvestments - [decimal]4000, 3)
} | Format-List | Out-String | Write-Output

# Mechanical owner-cash bridge. Net income is unnormalized; the research report separately inventories one-offs.
[decimal]$ttmNetIncome = 4566
[decimal]$ttmDA = 846
[decimal]$ttmCapex = 221
[decimal]$ttmWCInvestment = 4
[decimal]$ttmLoanBookInvestment = 6755 - 2210 - 4253
[decimal]$ttmNetBorrowing = 1736 + 186 - 230
[decimal]$mechanicalOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmLoanBookInvestment + $ttmNetBorrowing

Write-Output "`nMechanical TTM owner-cash bridge (unnormalized)"
[pscustomobject]@{
    NetIncome = $ttmNetIncome
    PlusDA = $ttmDA
    LessCapex = $ttmCapex
    LessWCInvestment = $ttmWCInvestment
    LessLoanBookInvestment = $ttmLoanBookInvestment
    PlusNetBorrowing = $ttmNetBorrowing
    MechanicalOwnerCash = $mechanicalOwnerCash
} | Format-List | Out-String | Write-Output

[decimal[]]$buybacks = 5412,2772,1988,1967,1861
[decimal[]]$dividends = 1347,1189,1034,889,774
[decimal[]]$acquisitions = 0,184,83,33,5682
[decimal]$buybackTotal = ($buybacks | Measure-Object -Sum).Sum
[decimal]$dividendTotal = ($dividends | Measure-Object -Sum).Sum
[decimal]$acquisitionTotal = ($acquisitions | Measure-Object -Sum).Sum
[decimal]$sharesFY22 = 281.932

Write-Output "`nFY2022-FY2026 cash allocation"
[pscustomobject]@{
    Buybacks = $buybackTotal
    Dividends = $dividendTotal
    CashAcquisitions = $acquisitionTotal
    SharesOutstandingChangeMillions = [math]::Round($coverShares - $sharesFY22, 3)
    SharesOutstandingChangePct = [math]::Round([decimal]100 * ($coverShares / $sharesFY22 - 1), 2)
} | Format-List | Out-String | Write-Output
