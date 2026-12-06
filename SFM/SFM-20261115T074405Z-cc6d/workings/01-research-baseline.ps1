# Sprouts Farmers Market (SFM) research-stage reproducible calculations
# Units: $ thousands except per-share data, ratios, store counts, and shares as labeled.
# Sources for inputs are documented in the accompanying research deliverable.

# Required arithmetic smoke tests before the material calculations.
$knownAddition = [decimal]1.2 + [decimal]3.4
$knownFactor = [decimal]1
1..2 | ForEach-Object { $knownFactor = $knownFactor * ([decimal]1 + [decimal]0.10) }
"KNOWN_ADD=$knownAddition (expected 4.6)"
"KNOWN_FACTOR=$knownFactor (expected 1.21)"

$history = @(
    [pscustomobject]@{ FiscalYear=2019; Weeks=52; Revenue=[decimal]5634835; GrossProfit=[decimal]1894818; OperatingIncome=[decimal]217360; NetIncome=[decimal]149629; DA=[decimal]122804; Capex=[decimal]183232; WorkingCapitalCashEffect=[decimal]72652; SBC=[decimal]8949;  EndingStores=[decimal]340; EndingSquareFeet=[decimal]9734353;  StoreClosureCosts=[decimal]7260;  Impairment=[decimal]4113 },
    [pscustomobject]@{ FiscalYear=2020; Weeks=53; Revenue=[decimal]6468759; GrossProfit=[decimal]2379289; OperatingIncome=[decimal]391665; NetIncome=[decimal]287450; DA=[decimal]126507; Capex=[decimal]121968; WorkingCapitalCashEffect=[decimal]83352; SBC=[decimal]14339; EndingStores=[decimal]362; EndingSquareFeet=[decimal]10351594; StoreClosureCosts=[decimal]-369;  Impairment=[decimal]0 },
    [pscustomobject]@{ FiscalYear=2021; Weeks=52; Revenue=[decimal]6099869; GrossProfit=[decimal]2209212; OperatingIncome=[decimal]334076; NetIncome=[decimal]244157; DA=[decimal]125541; Capex=[decimal]102378; WorkingCapitalCashEffect=[decimal]-13186; SBC=[decimal]15883; EndingStores=[decimal]374; EndingSquareFeet=[decimal]10619893; StoreClosureCosts=[decimal]4673; Impairment=[decimal]4762 },
    [pscustomobject]@{ FiscalYear=2022; Weeks=52; Revenue=[decimal]6404223; GrossProfit=[decimal]2348564; OperatingIncome=[decimal]358360; NetIncome=[decimal]261164; DA=[decimal]127067; Capex=[decimal]124010; WorkingCapitalCashEffect=[decimal]-28635; SBC=[decimal]16603; EndingStores=[decimal]386; EndingSquareFeet=[decimal]10894396; StoreClosureCosts=[decimal]11025; Impairment=[decimal]8066 },
    [pscustomobject]@{ FiscalYear=2023; Weeks=52; Revenue=[decimal]6837384; GrossProfit=[decimal]2521841; OperatingIncome=[decimal]350231; NetIncome=[decimal]258856; DA=[decimal]137811; Capex=[decimal]225310; WorkingCapitalCashEffect=[decimal]31367; SBC=[decimal]18898; EndingStores=[decimal]407; EndingSquareFeet=[decimal]11322798; StoreClosureCosts=[decimal]39280; Impairment=[decimal]30549 },
    [pscustomobject]@{ FiscalYear=2024; Weeks=52; Revenue=[decimal]7719290; GrossProfit=[decimal]2941491; OperatingIncome=[decimal]504497; NetIncome=[decimal]380601; DA=[decimal]140164; Capex=[decimal]230375; WorkingCapitalCashEffect=[decimal]112310; SBC=[decimal]28417; EndingStores=[decimal]440; EndingSquareFeet=[decimal]12123032; StoreClosureCosts=[decimal]12896; Impairment=[decimal]406 },
    [pscustomobject]@{ FiscalYear=2025; Weeks=52; Revenue=[decimal]8806159; GrossProfit=[decimal]3416389; OperatingIncome=[decimal]686158; NetIncome=[decimal]523670; DA=[decimal]157722; Capex=[decimal]248267; WorkingCapitalCashEffect=[decimal]14591; SBC=[decimal]31103; EndingStores=[decimal]477; EndingSquareFeet=[decimal]12992097; StoreClosureCosts=[decimal]5575; Impairment=[decimal]0 }
)

$fy2025 = [ordered]@{
    Revenue=[decimal]8806159; NetIncome=[decimal]523670; DA=[decimal]157722
    Capex=[decimal]248267; WorkingCapitalInvestment=[decimal]-14591; SBC=[decimal]31103
    GrossProfit=[decimal]3416389; OperatingIncome=[decimal]686158
}
$ytd2026 = [ordered]@{
    Revenue=[decimal]6959703; NetIncome=[decimal]406340; DA=[decimal]137671
    Capex=[decimal]284210; WorkingCapitalInvestment=[decimal]39365; SBC=[decimal]19465
    GrossProfit=[decimal]2698718; OperatingIncome=[decimal]542266
}
$ytd2025 = [ordered]@{
    Revenue=[decimal]6657468; NetIncome=[decimal]433845; DA=[decimal]116003
    Capex=[decimal]176081; WorkingCapitalInvestment=[decimal]-23242; SBC=[decimal]22045
    GrossProfit=[decimal]2600014; OperatingIncome=[decimal]563086
}

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}

"TTM bridge: FY2025 + 39 weeks 2026 - 39 weeks 2025 ($ thousands)"
$ttmRows = foreach ($line in $ttm.Keys) {
    [pscustomobject]@{
        Line=$line
        FY2025=$fy2025[$line]
        YTD2026=$ytd2026[$line]
        YTD2025=$ytd2025[$line]
        TTM=$ttm[$line]
    }
}
$ttmRows | Format-Table -AutoSize

$ownerCashBeforeOtherReinvestmentAndBorrowing = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment
# Non-cash property acquired through finance obligations is both capex/other reinvestment
# and new borrowing. The equal amounts offset in owner cash; finance-lease principal paid
# in cash is a financing outflow. There were no cash revolver borrowings or repayments.
$fy2025FinanceObligationAssetAndBorrowing = [decimal]69839
$ytd2026FinanceObligationAssetAndBorrowing = [decimal]48209
$ytd2025FinanceObligationAssetAndBorrowing = [decimal]40978
$ttmNewFinanceLeaseAssetsAndBorrowing = [decimal]6266
$ttmFinanceObligationAssetAndBorrowing = $fy2025FinanceObligationAssetAndBorrowing + $ytd2026FinanceObligationAssetAndBorrowing - $ytd2025FinanceObligationAssetAndBorrowing + $ttmNewFinanceLeaseAssetsAndBorrowing
$ttmFinanceLeasePrincipalPaid = [decimal]1017 + [decimal]598 - [decimal]793
$ttmNetBorrowing = $ttmFinanceObligationAssetAndBorrowing - $ttmFinanceLeasePrincipalPaid
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment - $ttmFinanceObligationAssetAndBorrowing + $ttmNetBorrowing
"TTM owner cash before other identified reinvestment and net borrowing = $ownerCashBeforeOtherReinvestmentAndBorrowing"
"TTM matched non-cash finance-obligation asset and borrowing = $ttmFinanceObligationAssetAndBorrowing"
"TTM finance-lease principal paid = $ttmFinanceLeasePrincipalPaid"
"TTM owner cash after matched non-cash financing and principal payments = $ttmOwnerCash"
"TTM gross margin % = $([math]::Round([double](100*$ttm.GrossProfit/$ttm.Revenue),3))"
"TTM operating margin % = $([math]::Round([double](100*$ttm.OperatingIncome/$ttm.Revenue),3))"
"TTM net margin % = $([math]::Round([double](100*$ttm.NetIncome/$ttm.Revenue),3))"

"Fiscal history and ratios (positive WC investment is a use of cash)"
$historyRatios = foreach ($h in $history) {
    $wcInvestment = -$h.WorkingCapitalCashEffect
    [pscustomobject]@{
        FY=$h.FiscalYear
        Weeks=$h.Weeks
        Revenue=$h.Revenue
        GrossMarginPct=[math]::Round([double](100*$h.GrossProfit/$h.Revenue),2)
        OperatingMarginPct=[math]::Round([double](100*$h.OperatingIncome/$h.Revenue),2)
        NetMarginPct=[math]::Round([double](100*$h.NetIncome/$h.Revenue),2)
        CapexPct=[math]::Round([double](100*$h.Capex/$h.Revenue),2)
        DAPct=[math]::Round([double](100*$h.DA/$h.Revenue),2)
        WCInvestment=$wcInvestment
        WCInvestmentPct=[math]::Round([double](100*$wcInvestment/$h.Revenue),2)
        SBCPct=[math]::Round([double](100*$h.SBC/$h.Revenue),2)
        Stores=$h.EndingStores
    }
}
$historyRatios | Format-Table -AutoSize
$historyRatios | ForEach-Object {
    "HISTORY|FY=$($_.FY)|gross=$($_.GrossMarginPct)%|operating=$($_.OperatingMarginPct)%|net=$($_.NetMarginPct)%|capex=$($_.CapexPct)%|D&A=$($_.DAPct)%|WC-investment=$($_.WCInvestmentPct)%|SBC=$($_.SBCPct)%"
}

"One-off/store-closure history ($ thousands)"
$history | Select-Object FiscalYear,StoreClosureCosts,Impairment | Format-Table -AutoSize

# 2025 physical productivity proxies. These are chain-level derived amounts, not mature-store cohorts.
$avgStores2025 = ([decimal]440 + [decimal]477) / [decimal]2
$avgSquareFeet2025 = ([decimal]12123032 + [decimal]12992097) / [decimal]2
$salesPerAvgStore2025 = [decimal]8806159 / $avgStores2025
$opIncomePerAvgStore2025 = [decimal]686158 / $avgStores2025
$salesPerAvgSqFt2025 = ([decimal]8806159 * [decimal]1000) / $avgSquareFeet2025
"2025 average stores = $avgStores2025"
"2025 sales per average store (`$000) = $([math]::Round([double]$salesPerAvgStore2025,1))"
"2025 operating income per average store (`$000) = $([math]::Round([double]$opIncomePerAvgStore2025,1))"
"2025 sales per average square foot ($) = $([math]::Round([double]$salesPerAvgSqFt2025,1))"

# Balance-sheet judgments and share count.
$cashAt2026Q3 = [decimal]228664
$restrictedCashAt2026Q3 = [decimal]2595
$minimumOperatingCash = [decimal]125000
$excessCash = $cashAt2026Q3 - $minimumOperatingCash
$minimumCashDaysOfTtmSales = $minimumOperatingCash / $ttm.Revenue * [decimal]365
$currentFinanceAndOtherObligations = [decimal]3509
$longTermFinanceAndOtherObligations = [decimal]129577
$totalFinanceAndOtherObligations = $currentFinanceAndOtherObligations + $longTermFinanceAndOtherObligations
$coverSharesMillions = [decimal]92.232635
$q3IncrementalDilutionMillions = [decimal]93.666 - [decimal]93.128
$dilutedSharesMillions = $coverSharesMillions + $q3IncrementalDilutionMillions
"Restricted cash excluded from excess assets (`$000) = $restrictedCashAt2026Q3"
"Minimum operating cash judgment (`$000) = $minimumOperatingCash"
"Minimum operating cash days of TTM sales = $([math]::Round([double]$minimumCashDaysOfTtmSales,2))"
"Excess cash (`$000) = $excessCash"
"Total current plus long-term finance and other obligations (`$000) = $totalFinanceAndOtherObligations"
"Cover shares (millions) = $coverSharesMillions"
"Latest-quarter incremental dilution (millions) = $q3IncrementalDilutionMillions"
"Selected diluted shares (millions) = $dilutedSharesMillions"

# Share reduction, historical buyback execution, and industry scale comparisons.
$sharesJan2021Millions = [decimal]117.953435
$shareReductionPct = [decimal]1 - $coverSharesMillions / $sharesJan2021Millions
$fy2025BuybackCash = [decimal]471926
$fy2025BuybackShares = [decimal]3955324
$fy2026YtdBuybackCash = [decimal]299221
$fy2026YtdBuybackShares = [decimal]3888075
"Share-count reduction Jan-2021 to Oct-2026 % = $([math]::Round([double](100*$shareReductionPct),2))"
"FY2025 repurchase cash per share, excluding excise tax = $([math]::Round([double](1000*$fy2025BuybackCash/$fy2025BuybackShares),2))"
"YTD2026 repurchase cash per share, excluding excise tax = $([math]::Round([double](1000*$fy2026YtdBuybackCash/$fy2026YtdBuybackShares),2))"

$usFoodAtHome2025Millions = [decimal]1100000
$competitors = @(
    [pscustomobject]@{ Company='Walmart U.S. grocery'; SalesMillions=[decimal]285482; OperatingIncomeMillions=$null; SalesBasis='grocery sales' },
    [pscustomobject]@{ Company='Kroger'; SalesMillions=[decimal]147642; OperatingIncomeMillions=[decimal]1890; SalesBasis='total sales; share is an upper bound' },
    [pscustomobject]@{ Company='Albertsons'; SalesMillions=[decimal]83172.5; OperatingIncomeMillions=[decimal]727.6; SalesBasis='total revenue; share is an upper bound' },
    [pscustomobject]@{ Company='Sprouts'; SalesMillions=[decimal]8806.159; OperatingIncomeMillions=[decimal]686.158; SalesBasis='total sales; share is an upper bound' },
    [pscustomobject]@{ Company='Natural Grocers'; SalesMillions=[decimal]1330.836; OperatingIncomeMillions=[decimal]61.990; SalesBasis='total sales; share is an upper bound' }
)
"Competitor scale against USDA 2025 food-at-home expenditures (revenue proxies, not measured market shares)"
$competitors | ForEach-Object {
    [pscustomobject]@{
        Company=$_.Company
        SalesMillions=$_.SalesMillions
        FAHShareProxyPct=[math]::Round([double](100*$_.SalesMillions/$usFoodAtHome2025Millions),2)
        OperatingMarginPct=if ($null -eq $_.OperatingIncomeMillions) { $null } else { [math]::Round([double](100*$_.OperatingIncomeMillions/$_.SalesMillions),2) }
        Basis=$_.SalesBasis
    }
} | Format-Table -AutoSize

# Current guidance: management presents the core outlook on a 52-week basis and separately estimates week 53.
$fy2025Revenue = [decimal]8806159
$guided52WeekSalesGrowth = [decimal]0.043
$guided52WeekRevenue = $fy2025Revenue * ([decimal]1 + $guided52WeekSalesGrowth)
$extraWeekRevenue = [decimal]190000
$implied53WeekRevenue = $guided52WeekRevenue + $extraWeekRevenue
$implied53WeekGrowth = $implied53WeekRevenue / $fy2025Revenue - [decimal]1
$guided52WeekEBIT = [decimal]605000
$extraWeekEBIT = [decimal]20000
$guided52WeekEPS = [decimal]4.80
$extraWeekEPS = [decimal]0.16
"Guidance-derived 52-week 2026 revenue (`$000) = $guided52WeekRevenue"
"Guidance-derived 53-week 2026 revenue (`$000) = $implied53WeekRevenue"
"Guidance-derived 53-week revenue growth % = $([math]::Round([double](100*$implied53WeekGrowth),3))"
"Guidance-derived 53-week EBIT (`$000) = $($guided52WeekEBIT+$extraWeekEBIT)"
"Guidance-derived 53-week diluted EPS = $($guided52WeekEPS+$extraWeekEPS)"

# Cross-check that detailed working-capital inputs reproduce the company's stated cash effects.
$wc2025 = [decimal]27216-[decimal]83766+[decimal]36672+[decimal]11198+[decimal]25246-[decimal]1975
$wcYtd2026 = [decimal]8495-[decimal]13339+[decimal]25836+[decimal]4819-[decimal]34660-[decimal]30516
$wcYtd2025 = [decimal]24688-[decimal]56608+[decimal]5310+[decimal]23231+[decimal]23496-[decimal]8397+[decimal]11522
"WC cash-effect check FY2025 = $wc2025 (expected 14591)"
"WC cash-effect check YTD2026 = $wcYtd2026 (expected -39365)"
"WC cash-effect check YTD2025 = $wcYtd2025 (expected 23242)"
