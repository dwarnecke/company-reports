$ErrorActionPreference = 'Stop'

# USD millions; shares and members are in millions. Costco Forms 10-K:
# FY26 (0000909832-26-000093), FY25 (0000909832-25-000101), FY24 (0000909832-24-000049).
# The trailing published 52 weeks are FY26. Cash-flow changes are signed as filed.
$years = @(
    [pscustomobject]@{
        Year = 2024; Revenue = 254453; Sales = 249625; Fees = 4828; MerchandiseCost = 222358
        OperatingIncome = 9285; Pretax = 9740; Tax = 2373; NetIncome = 7367
        Depreciation = 2237; Capex = 4710; Sbc = 818; Cfo = 11339; Interest = 169
        InventoryChange = -2068; PayableChange = 1938; OtherOperatingChange = 741
        EndingInventory = 18647; EndingPayables = 19421
        Equity = 23622; Debt = 5897; FinanceLeases = 1498; Cash = 9906; Investments = 1238
        WeightedShares = [decimal]'444.759'; EndingShares = [decimal]'443.126'
        RepurchaseCost = 698; Repurchased = [decimal]'1.004'; AverageBuybackPrice = [decimal]'695.29'
        CashBuybacks = 700; CashDividends = 9041; PaidMembers = [decimal]'76.2'
        ExecutiveMembers = [decimal]'35.4'; DiscreteTaxes = 202
        TariffRefundInCost = 0; TariffInterest = 0
    }
    [pscustomobject]@{
        Year = 2025; Revenue = 275235; Sales = 269912; Fees = 5323; MerchandiseCost = 239886
        OperatingIncome = 10383; Pretax = 10818; Tax = 2719; NetIncome = 8099
        Depreciation = 2426; Capex = 5498; Sbc = 860; Cfo = 13335; Interest = 154
        InventoryChange = 559; PayableChange = 404; OtherOperatingChange = 801
        EndingInventory = 18116; EndingPayables = 19783
        Equity = 29164; Debt = 5788; FinanceLeases = 1479; Cash = 14161; Investments = 1123
        WeightedShares = [decimal]'444.803'; EndingShares = [decimal]'443.237'
        RepurchaseCost = 903; Repurchased = [decimal]'0.943'; AverageBuybackPrice = [decimal]'957.66'
        CashBuybacks = 903; CashDividends = 2183; PaidMembers = [decimal]'81.0'
        ExecutiveMembers = [decimal]'38.7'; DiscreteTaxes = 100
        TariffRefundInCost = 0; TariffInterest = 0
    }
    [pscustomobject]@{
        Year = 2026; Revenue = 303154; Sales = 297247; Fees = 5907; MerchandiseCost = 264279
        OperatingIncome = 11685; Pretax = 12251; Tax = 3025; NetIncome = 9226
        Depreciation = 2674; Capex = 6435; Sbc = 924; Cfo = 15817; Interest = 145
        InventoryChange = -1153; PayableChange = 2755; OtherOperatingChange = 718
        EndingInventory = 19324; EndingPayables = 22591
        Equity = 35803; Debt = 6162; FinanceLeases = 1413; Cash = 20207; Investments = 1094
        WeightedShares = [decimal]'444.427'; EndingShares = [decimal]'443.266'
        RepurchaseCost = 847; Repurchased = [decimal]'0.891'; AverageBuybackPrice = [decimal]'950.90'
        CashBuybacks = 848; CashDividends = 2458; PaidMembers = [decimal]'84.1'
        ExecutiveMembers = [decimal]'42.3'; DiscreteTaxes = 155
        TariffRefundInCost = 174; TariffInterest = 10
    }
)
$openingEquity = [decimal]25058
$openingDebt = [decimal]6458
$openingFinanceLeases = [decimal]1432
$openingCash = [decimal]13700
$openingInvestments = [decimal]1534
$openingShares = [decimal]'442.793'
$openingInventory = [decimal]16651
$openingPayables = [decimal]17483
$openingPaidMembers = [decimal]'71.0'
$priorMarketSales = [decimal]'751.643842' # U.S. Census AIES, 2023, USD billions.
$latestMarketSales = [decimal]'769.512208' # U.S. Census AIES, 2024, USD billions.
$marketSales2022 = [decimal]'783.097567'
$latestBasicShares = [decimal]'443.129349' # September 29 cover count.
$latestQuarterDilutedShares = [decimal]'444.364' # 16-week FY26 fourth quarter.
$latestAnnualBasicWeightedShares = [decimal]'443.953'
$vestedUndeliveredRSUs = [decimal]'0.704' # FY26 10-K, Note 7, at year-end.
$netTariffEpsBenefit = [decimal]'0.15' # Costco Q4 release, after partial reinvestment.
$comparableSalesIncrease = [decimal]22457
$currentYearFirstNineWeeksSales = [decimal]54520 # October sales release, rounded.
$priorYearFirstNineWeeksSales = [decimal]48330
$executivePremium = [decimal]65
$qualifiedPurchaseReward = [decimal]'0.02'
$specialDividendPerShare = [decimal]30
$specialDividendDisclosed = [decimal]13300 # Approximate aggregate, November 10 8-K exhibit.
$ordinaryDividendPerShare = [decimal]'1.47' # October 14 8-K, payable November 13.
$creditCapacity = [decimal]2118
$lettersOutstanding = [decimal]210
$nextDebtPrincipal = [decimal]2250
$nextOperatingLeasePayment = [decimal]252
$nextFinanceLeasePayment = [decimal]146
$cashCardReceivables = [decimal]2842
$postYearEndTariffReceipts = [decimal]155 # FY26 10-K, Item 7; receipt cut-off is filing disclosure.
$fy23CharterCharge = [decimal]391
$earlierYears = @(
    [pscustomobject]@{ Year = 2022; InventoryChange = -4003; PayableChange = 1891; OtherOperatingChange = 549 }
    [pscustomobject]@{ Year = 2023; InventoryChange = 1228; PayableChange = -382; OtherOperatingChange = 172 }
)
$daysPerFiscalYear = [decimal]364 # 52 weeks.
$segments = @(
    [pscustomobject]@{ Name = 'United States'; Revenue = 219823; PriorRevenue = 200046; EBIT = 7647; PriorEBIT = 6878; PPE = 25714; PriorPPE = 22790 }
    [pscustomobject]@{ Name = 'Canada'; Revenue = 40561; PriorRevenue = 36923; EBIT = 2107; PriorEBIT = 1849; PPE = 3395; PriorPPE = 2930 }
    [pscustomobject]@{ Name = 'Other International'; Revenue = 42770; PriorRevenue = 38266; EBIT = 1931; PriorEBIT = 1656; PPE = 6524; PriorPPE = 6189 }
)

# Known decimal calculation first.
if (([decimal]250 / [decimal]100) * [decimal]2 -ne [decimal]5) {
    throw 'Known decimal calculation failed.'
}
Write-Output 'Known decimal calculation passed: (250 / 100) * 2 = 5.'

$priorCapital = $openingEquity + $openingDebt + $openingFinanceLeases
$priorNetCapital = $priorCapital - $openingCash - $openingInvestments
$priorPaidMembers = $openingPaidMembers
$priorInventory = $openingInventory
$priorPayables = $openingPayables
foreach ($year in $years) {
    $wcCashSource = [decimal]$year.InventoryChange + $year.PayableChange + $year.OtherOperatingChange
    $inventoryFunding = [decimal]$year.InventoryChange + $year.PayableChange
    $fcf = [decimal]$year.Cfo - $year.Capex
    $currentCapital = [decimal]$year.Equity + $year.Debt + $year.FinanceLeases
    $currentNetCapital = $currentCapital - $year.Cash - $year.Investments
    $exDiscreteTaxRate = ([decimal]$year.Tax + $year.DiscreteTaxes) / $year.Pretax
    $reportedTaxRate = [decimal]$year.Tax / $year.Pretax
    $grossRefund = [decimal]$year.TariffRefundInCost + $year.TariffInterest
    $netIncomeBridge = [decimal]$year.NetIncome - $year.DiscreteTaxes - $grossRefund * (1 - $exDiscreteTaxRate)
    $nopat = ([decimal]$year.OperatingIncome - $year.TariffRefundInCost) * (1 - $exDiscreteTaxRate)
    $netCapitalAverage = ($priorNetCapital + $currentNetCapital) / [decimal]2
    $grossCapitalAverage = ($priorCapital + $currentCapital) / [decimal]2
    $averagePaidMembers = ($priorPaidMembers + $year.PaidMembers) / [decimal]2
    $averageInventory = ($priorInventory + $year.EndingInventory) / [decimal]2
    $averagePayables = ($priorPayables + $year.EndingPayables) / [decimal]2
    $merchandiseGrossProfit = [decimal]$year.Sales - $year.MerchandiseCost

    [pscustomobject]@{
        Year = $year.Year; Revenue = $year.Revenue; OperatingIncome = $year.OperatingIncome; NetIncome = $year.NetIncome
        Depreciation = $year.Depreciation; Capex = $year.Capex; Sbc = $year.Sbc; Cfo = $year.Cfo
        WorkingCapitalInvestment = -$wcCashSource; InventoryAndPayablesCashSource = $inventoryFunding
        EndingInventoryLessPayables = [decimal]$year.EndingInventory - $year.EndingPayables
        CfoLessCapex = $fcf; CfoLessCapexAndSbc = $fcf - $year.Sbc
        CfoLessCapexSbcAndWcCashSource = $fcf - $year.Sbc - $wcCashSource
        EbitMarginPct = [decimal]100 * $year.OperatingIncome / $year.Revenue
        InterestCoverage = [decimal]$year.OperatingIncome / $year.Interest
        CapexLessDepreciation = [decimal]$year.Capex - $year.Depreciation
        MerchandiseGrossMarginPct = [decimal]100 * $merchandiseGrossProfit / $year.Sales
        MembershipRevenueToEbitPct = [decimal]100 * $year.Fees / $year.OperatingIncome
        BasicSharesAtClose = $year.EndingShares; WeightedDilutedShares = $year.WeightedShares
        RepurchasesShares = $year.Repurchased; RepurchaseCost = $year.RepurchaseCost
        AverageBuybackPrice = $year.AverageBuybackPrice
        CashPaidForRepurchases = $year.CashBuybacks; CashDividends = $year.CashDividends
        FeePerAveragePaidMember = [decimal]$year.Fees / $averagePaidMembers
        NetSalesPerAveragePaidMember = [decimal]$year.Sales / $averagePaidMembers
        MerchandiseCostPerAveragePaidMember = [decimal]$year.MerchandiseCost / $averagePaidMembers
        MerchandiseGrossProfitPerAveragePaidMember = $merchandiseGrossProfit / $averagePaidMembers
        SgaPerAveragePaidMember = ($merchandiseGrossProfit + $year.Fees - $year.OperatingIncome) / $averagePaidMembers
        OperatingIncomePerAveragePaidMember = [decimal]$year.OperatingIncome / $averagePaidMembers
        ExecutiveMixPct = [decimal]100 * $year.ExecutiveMembers / $year.PaidMembers
        InventoryTurns = [decimal]$year.MerchandiseCost / $averageInventory
        InventoryDays = $averageInventory / $year.MerchandiseCost * $daysPerFiscalYear
        PayableDaysUsingMerchandiseCost = $averagePayables / $year.MerchandiseCost * $daysPerFiscalYear
        ReportedTaxRatePct = 100 * $reportedTaxRate; ExDiscreteTaxRatePct = 100 * $exDiscreteTaxRate
        OperatingIncomeGrossRefundRemoved = [decimal]$year.OperatingIncome - $year.TariffRefundInCost
        NetIncomeIllustrativeBridge = $netIncomeBridge
        Nopat = $nopat; GrossCapital = $currentCapital; NetCapital = $currentNetCapital
        AverageGrossCapital = $grossCapitalAverage; AverageNetCapital = $netCapitalAverage
        RoicIncludingCashPct = 100 * $nopat / $grossCapitalAverage
        RoicExcludingCashPct = 100 * $nopat / $netCapitalAverage
    } | Format-List | Out-String | Write-Output

    $priorCapital = $currentCapital
    $priorNetCapital = $currentNetCapital
    $priorPaidMembers = $year.PaidMembers
    $priorInventory = $year.EndingInventory
    $priorPayables = $year.EndingPayables
}

$last = $years[-1]
$ordinaryDividendEstimate = $ordinaryDividendPerShare * $latestBasicShares
$liquidAssets = [decimal]$last.Cash + $last.Investments
$exSpecialLiquidAssets = $liquidAssets - $specialDividendDisclosed
$creditAvailability = $creditCapacity - $lettersOutstanding
$fy26ExDiscreteTaxRate = ([decimal]$last.Tax + $last.DiscreteTaxes) / $last.Pretax
$netTariffBenefit = $netTariffEpsBenefit * $latestQuarterDilutedShares
$pretaxTariffBenefit = $netTariffBenefit / (1 - $fy26ExDiscreteTaxRate)
$ebitUsingNetTariffBenefit = [decimal]$last.OperatingIncome - ($pretaxTariffBenefit - $last.TariffInterest)
$segmentRevenue = [decimal]0
$segmentEbit = [decimal]0
foreach ($segment in $segments) {
    $segmentRevenue += [decimal]$segment.Revenue
    $segmentEbit += [decimal]$segment.EBIT
}
if ($segmentRevenue -ne $last.Revenue -or $segmentEbit -ne $last.OperatingIncome) {
    throw 'Segment totals do not match consolidated revenue and operating income.'
}
[pscustomobject]@{
    SeptemberBasicShares = $latestBasicShares
    FourthQuarterDilutedShareProxy = $latestQuarterDilutedShares
    SeptemberBasicPlusAnnualEpsDilution = $latestBasicShares + $last.WeightedShares - $latestAnnualBasicWeightedShares
    SeptemberSharesPlusAugustVestedUndeliveredAndAnnualEpsDilution = $latestBasicShares + $vestedUndeliveredRSUs + $last.WeightedShares - $latestAnnualBasicWeightedShares
    NetTariffBenefitAfterMemberReinvestment = $netTariffBenefit
    OperatingIncomeUsingNetTariffBenefit = $ebitUsingNetTariffBenefit
    OperatingMarginUsingNetTariffBenefitPct = 100 * $ebitUsingNetTariffBenefit / $last.Revenue
    NetIncomeUsingNetTariffBenefitAndExcludingDiscreteTaxBenefits = $last.NetIncome - $netTariffBenefit - $last.DiscreteTaxes
    FY26NetSalesIncreaseOutsideComparableSales = [decimal]$last.Sales - $years[1].Sales - $comparableSalesIncrease
    FY26UsRevenueSharePct = [decimal]100 * $segments[0].Revenue / $last.Revenue
    FY26UnallocatedOperatingIncome = [decimal]$last.OperatingIncome - $segmentEbit
    ImpliedNetSalesThroughNovember1UsdMillions = [decimal]$last.Sales + $currentYearFirstNineWeeksSales - $priorYearFirstNineWeeksSales
    ExecutiveFeeIncrementBreakEvenQualifyingSpend = $executivePremium / $qualifiedPurchaseReward
    BasicShareChangeSinceFY23 = $last.EndingShares - $openingShares
    BasicShareChangeSinceFY23Pct = 100 * ($last.EndingShares / $openingShares - 1)
    SpecialDividendBasedOnSeptemberShares = $latestBasicShares * $specialDividendPerShare
    AugustLiquidAssets = $liquidAssets
    AugustLiquidAssetsLessCardReceivables = $liquidAssets - $cashCardReceivables
    AugustNetCashAfterDebtAndFinanceLeases = $liquidAssets - $last.Debt - $last.FinanceLeases
    ExSpecialLiquidAssets = $exSpecialLiquidAssets
    ExSpecialNetCashAfterDebtAndFinanceLeases = $exSpecialLiquidAssets - $last.Debt - $last.FinanceLeases
    OrdinaryDividendEstimate = $ordinaryDividendEstimate
    StaticExBothLiquidAssets = $exSpecialLiquidAssets - $ordinaryDividendEstimate
    StaticExBothNetCashAfterDebtAndFinanceLeases = $exSpecialLiquidAssets - $ordinaryDividendEstimate - $last.Debt - $last.FinanceLeases
    CashBridgeAddingIdentifiedLaterTariffReceipts = $exSpecialLiquidAssets - $ordinaryDividendEstimate + $postYearEndTariffReceipts
    UnusedDrawCapacityAfterLetters = $creditAvailability
    ExBothLiquidAssetsAndCreditLessNextDebtAndLeasePayments = $exSpecialLiquidAssets - $ordinaryDividendEstimate + $creditAvailability - $nextDebtPrincipal - $nextOperatingLeasePayment - $nextFinanceLeasePayment
    Census2024GrowthPct = 100 * ($latestMarketSales / $priorMarketSales - 1)
    Census2023GrowthPct = 100 * ($priorMarketSales / $marketSales2022 - 1)
    FY23CharterCharge = $fy23CharterCharge
} | Format-List | Out-String | Write-Output

foreach ($year in $earlierYears) {
    [pscustomobject]@{
        Year = $year.Year
        WorkingCapitalInvestment = -([decimal]$year.InventoryChange + $year.PayableChange + $year.OtherOperatingChange)
    } | Format-List | Out-String | Write-Output
}

foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueGrowthPct = [decimal]100 * ($segment.Revenue - $segment.PriorRevenue) / $segment.PriorRevenue
        EbitMarginPct = [decimal]100 * $segment.EBIT / $segment.Revenue
        PriorEbitMarginPct = [decimal]100 * $segment.PriorEBIT / $segment.PriorRevenue
        EbitToAverageNetPpePct = [decimal]200 * $segment.EBIT / ($segment.PPE + $segment.PriorPPE)
    } | Format-List | Out-String | Write-Output
}
