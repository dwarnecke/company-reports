$ErrorActionPreference = 'Stop'

# Netflix 2023 and 2025 Forms 10-K, consolidated balance sheets and equity
# statements. USD amounts in thousands except share counts, which are whole shares.
$capital = @(
    [ordered]@{ Period = 'FY2022'; Equity = 20777401; Debt = 14353076; Cash = 5147176; ShortInvestments = 911276; OperatingIncome = 5632831; Shares = 4453467760; BoughtShares = 0; RepurchaseCash = 0 }
    [ordered]@{ Period = 'FY2023'; Equity = 20588313; Debt = 14543261; Cash = 7116913; ShortInvestments = 20973; OperatingIncome = 6954003; Shares = 4327595840; BoughtShares = 145137900; RepurchaseCash = 6045347 }
    [ordered]@{ Period = 'FY2024'; Equity = 24743567; Debt = 15582804; Cash = 7804733; ShortInvestments = 1779006; OperatingIncome = 10417614; Shares = 4277571000; BoughtShares = 98619350; RepurchaseCash = 6263746 }
    [ordered]@{ Period = 'FY2025'; Equity = 26615488; Debt = 14462836; Cash = 9033681; ShortInvestments = 28678; OperatingIncome = 13326603; Shares = 4222162150; BoughtShares = 86536215; RepurchaseCash = 9127167 }
)
$illustrativeTaxRate = [decimal]0.21
$brazilOperatingCharge = [decimal]619000

# Netflix 2024 Form 10-K Item 7 and 2025 Form 10-K Note 13.
$fy2024AverageMemberships = [decimal]277730000
$fy2024Revenue = [decimal]39000966
$fy2024ContentAmortization = [decimal]15301517
$fy2024CashContent = [decimal]17002752
$fy2024CostOfRevenue = [decimal]21038464
$fy2024OperatingIncome = [decimal]10417614
$fy2025Revenue = [decimal]45183036
$fy2025OperatingIncome = [decimal]13326603

# Netflix Q3 2026 Form 10-Q, balance sheet, notes 7 and 10, and MD&A.
$latestBasic = [decimal]4106325903
$optionsOutstanding = [decimal]120175117
$weightedStrike = [decimal]41.24
$unvestedShareUnits = [decimal]1867761
$latestCash = [decimal]8194275
$latestShortInvestments = [decimal]28678
$latestShortDebt = [decimal]2474796
$latestLongDebt = [decimal]12657598
$revolver = [decimal]3000000
$nextYearDebtAndInterest = [decimal]3193514
$maturingNovemberPrincipal = [decimal]1000000
$novemberNoteCoupon = [decimal]0.04375
$ytDollarsRepurchased = [decimal]10700000000 # Rounded as disclosed in Note 10.
$ytSharesRepurchased = [decimal]130349765
$stockPrice = [decimal]61.54 # 2026-11-30 regular-session close, ChartExchange.
$alternateStockPrice = [decimal]61.58 # Same date, Stock Analysis and Investing.com.
$q3Repurchases = @(
    [ordered]@{ Shares = 21803403; Price = [decimal]72.45 }
    [ordered]@{ Shares = 20889061; Price = [decimal]77.00 }
    [ordered]@{ Shares = 21225515; Price = [decimal]75.79 }
)
# Q3 2026 Form 10-Q Note 7, principal at par, USD millions as filed.
$debtMaturities = [ordered]@{
    '2026' = @(1000)
    '2027' = @(1476)
    '2028' = @(1600, 1900)
    '2029' = @(1249, 800, 1363, 900)
    '2030' = @(1249, 1000)
    '2034' = @(1000)
    '2036' = @(1000)
    '2054' = @(800)
}

$fundedCapital = foreach ($p in $capital) {
    [decimal]$p.Equity + [decimal]$p.Debt - [decimal]$p.Cash - [decimal]$p.ShortInvestments
}
for ($i = 1; $i -lt $capital.Count; $i++) {
    $p = $capital[$i]
    $prior = $capital[$i - 1]
    $averageCapital = ($fundedCapital[$i] + $fundedCapital[$i - 1]) / [decimal]2
    [pscustomobject][ordered]@{
        Period = $p.Period
        BeginningFundedCapital = $fundedCapital[$i - 1]
        EndingFundedCapital = $fundedCapital[$i]
        AverageFundedCapital = $averageCapital
        NOPAT = [decimal]$p.OperatingIncome * ([decimal]1 - $illustrativeTaxRate)
        ROICPct = [decimal]100 * [decimal]$p.OperatingIncome * ([decimal]1 - $illustrativeTaxRate) / $averageCapital
        RepurchaseCashPerShare = [decimal]$p.RepurchaseCash * [decimal]1000 / [decimal]$p.BoughtShares
        NetShareReductionPct = [decimal]100 * ([decimal]1 - [decimal]$p.Shares / [decimal]$prior.Shares)
    } | Format-List
}

$q3SharesBought = [decimal]0
$q3BuybackCost = [decimal]0
foreach ($purchase in $q3Repurchases) {
    $q3SharesBought += [decimal]$purchase.Shares
    $q3BuybackCost += [decimal]$purchase.Shares * $purchase.Price
}
$shareMonths = $fy2024AverageMemberships * [decimal]12
$cashAvailable = $latestCash + $latestShortInvestments
$grossCarryingDebt = $latestShortDebt + $latestLongDebt
$incrementalOptions = $optionsOutstanding * ([decimal]1 - $weightedStrike / $stockPrice)
if ($incrementalOptions -lt [decimal]0) { $incrementalOptions = [decimal]0 }
$alternateOptions = $optionsOutstanding * ([decimal]1 - $weightedStrike / $alternateStockPrice)
if ($alternateOptions -lt [decimal]0) { $alternateOptions = [decimal]0 }
[pscustomobject][ordered]@{
    FY2025BrazilAdjustedROICPct = [decimal]100 * ($fy2025OperatingIncome + $brazilOperatingCharge) * ([decimal]1 - $illustrativeTaxRate) / $averageCapital
    FY2024MonthlyRevenuePerMembership = $fy2024Revenue * [decimal]1000 / $shareMonths
    FY2024MonthlyContentAmortizationPerMembership = $fy2024ContentAmortization * [decimal]1000 / $shareMonths
    FY2024MonthlyCashContentPerMembership = $fy2024CashContent * [decimal]1000 / $shareMonths
    FY2024MonthlyCostOfRevenuePerMembership = $fy2024CostOfRevenue * [decimal]1000 / $shareMonths
    FY2024MonthlyOperatingIncomePerMembership = $fy2024OperatingIncome * [decimal]1000 / $shareMonths
    FY2025IncrementalOperatingMarginPct = [decimal]100 * ($fy2025OperatingIncome - $fy2024OperatingIncome) / ($fy2025Revenue - $fy2024Revenue)
    FY2025BrazilAdjustedIncrementalOperatingMarginPct = [decimal]100 * ($fy2025OperatingIncome + $brazilOperatingCharge - $fy2024OperatingIncome) / ($fy2025Revenue - $fy2024Revenue)
    Q3BuybackPrice = $q3BuybackCost / $q3SharesBought
    YTDBuybackPrice = $ytDollarsRepurchased / $ytSharesRepurchased
    YTDNetShareReduction = [decimal]$capital[-1].Shares - $latestBasic
    YTDNetShareReductionPct = [decimal]100 * ([decimal]1 - $latestBasic / [decimal]$capital[-1].Shares)
    AllPeriodNetShareReductionPct = [decimal]100 * ([decimal]1 - $latestBasic / [decimal]$capital[0].Shares)
    EstimatedIncrementalOptions = $incrementalOptions
    EstimatedDilutedShares = $latestBasic + $incrementalOptions + $unvestedShareUnits
    AlternatePriceEstimatedDilutedShares = $latestBasic + $alternateOptions + $unvestedShareUnits
    CashAndShortInvestments = $cashAvailable
    CarryingDebt = $grossCarryingDebt
    NetCarryingDebt = $grossCarryingDebt - $cashAvailable
    LiquidityExCommercialPaper = $cashAvailable + $revolver
    NextYearDebtAndInterestCashCoverage = $cashAvailable / $nextYearDebtAndInterest
    NextYearDebtAndInterestLiquidityCoverage = ($cashAvailable + $revolver) / $nextYearDebtAndInterest
    CashAfterNovemberPrincipalOnly = $cashAvailable - $maturingNovemberPrincipal
    FinalNovemberCoupon = $maturingNovemberPrincipal * $novemberNoteCoupon / [decimal]2
} | Format-List

$totalPar = [decimal]0
foreach ($year in $debtMaturities.Keys) {
    $amount = [decimal]0
    foreach ($note in $debtMaturities[$year]) { $amount += [decimal]$note }
    $totalPar += $amount
    '{0} debt principal (USD millions) = {1}' -f $year, $amount
}
'Total debt principal (USD millions) = {0}' -f $totalPar
