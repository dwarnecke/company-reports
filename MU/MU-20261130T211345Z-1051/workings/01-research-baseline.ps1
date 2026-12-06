$ErrorActionPreference = 'Stop'

# Amounts are in USD millions, except share counts and percentage inputs.
# Source: Micron FY2026 10-K, Item 8 and Notes 9, 16, 17, 18, and 20;
# FY2024 10-K, Item 8; FY2023 10-K, MD&A; FY2026 earnings release;
# and FY2026 proxy, Security Ownership of Certain Beneficial Owners and Management.
$years = @(
    [pscustomobject]@{ Year = 2026; Revenue = 133188; GrossProfit = 107504; Ebit = 99340; NetIncome = 84969; CashFromOperations = 89675; GrossCapex = 30712; CapexIncentives = 3316; DisposalProceeds = 29; Receivables = -25206; Inventory = -2017; AccruedPayables = 8707; OtherCurrentLiabilities = 3141; NoncurrentLiabilities = 9633; EbitAdjustments = @(500) }
    [pscustomobject]@{ Year = 2025; Revenue = 37378; GrossProfit = 14873; Ebit = 9770; NetIncome = 8539; CashFromOperations = 17525; GrossCapex = 15857; CapexIncentives = 2005; DisposalProceeds = 48; Receivables = -1776; Inventory = 520; AccruedPayables = 862; OtherCurrentLiabilities = -272; NoncurrentLiabilities = 381; EbitAdjustments = @(57) }
    [pscustomobject]@{ Year = 2024; Revenue = 25111; GrossProfit = 5613; Ebit = 1304; NetIncome = 778; CashFromOperations = 8507; GrossCapex = 8386; CapexIncentives = 315; DisposalProceeds = $null; Receivables = -3581; Inventory = -488; AccruedPayables = 1915; OtherCurrentLiabilities = 989; NoncurrentLiabilities = 76; EbitAdjustments = @(-987, -200) }
    [pscustomobject]@{ Year = 2023; Revenue = 15540; GrossProfit = -1416; Ebit = -5745; NetIncome = -5833; CashFromOperations = 1559; GrossCapex = 7676; CapexIncentives = 710; DisposalProceeds = $null; Receivables = 2763; Inventory = -3555; AccruedPayables = -1302; OtherCurrentLiabilities = -817; NoncurrentLiabilities = $null; EbitAdjustments = @(1831, -844) }
    [pscustomobject]@{ Year = 2022; Revenue = 30758; GrossProfit = 13898; Ebit = 9702; NetIncome = 8687; CashFromOperations = 15181; GrossCapex = 12067; CapexIncentives = 115; DisposalProceeds = $null; Receivables = 190; Inventory = -2179; AccruedPayables = 334; OtherCurrentLiabilities = 400; NoncurrentLiabilities = $null; EbitAdjustments = @() }
)

$segments = @(
    [pscustomobject]@{ Name = 'Cloud Memory'; Revenue = 43085; PriorRevenue = 13524; Cogs = 8802; Ebit = 31225 }
    [pscustomobject]@{ Name = 'Core Data Center'; Revenue = 37592; PriorRevenue = 7229; Cogs = 6031; Ebit = 29539 }
    [pscustomobject]@{ Name = 'Mobile and Client'; Revenue = 36601; PriorRevenue = 11859; Cogs = 6413; Ebit = 29208 }
    [pscustomobject]@{ Name = 'Automotive and Embedded'; Revenue = 15886; PriorRevenue = 4753; Cogs = 3891; Ebit = 11217 }
)
$otherRevenue = [decimal]24
$otherPriorRevenue = [decimal]13
$otherEbit = [decimal]2
$unallocatedEbit = [decimal]-1851
$dramRevenue = [decimal]100679
$nandRevenue = [decimal]31785
$otherTechnologyRevenue = [decimal]724
$cash = [decimal]38364
$shortTermMarketableInvestments = [decimal]5070
$longTermMarketableInvestments = [decimal]30019
$restrictedCash = [decimal]27
$carryingDebt = [decimal]5179
$financeLeasePayments = [decimal[]]@(577, 560, 500, 349, 130, 659)
$imputedFinanceLeaseInterest = [decimal]388
$notePrincipalByMaturity = [ordered]@{ 2032 = 1071; 2033 = 391; 2035 = 356; 2041 = 500; 2051 = 490 }
$notesDiscount = [decimal]16
$customerDepositCash = [decimal]12747
$performanceObligations = [decimal]134000
$estimatedOneYearRecognitionFraction = [decimal]0.25
$noncurrentTaxPayable = [decimal]9820
$priorNoncurrentTaxPayable = [decimal]648
$incomeTaxProvision = [decimal]14761
$cashIncomeTaxPaid = [decimal]1254
$latestBasicShares = [decimal]1132748958
$proxyVotingShareCount = [decimal]1280934313
$quarterlyBasicSharesMillions = [decimal]1130
$quarterlyDilutedSharesMillions = [decimal]1147

# Small known calculation. Build the discount factor by repeated multiplication.
$discountFactor = [decimal]1
for ($period = 0; $period -lt 2; $period++) {
    $discountFactor *= ([decimal]1 + [decimal]0.10)
}
$knownPresentValue = [decimal]121 / $discountFactor
if ($knownPresentValue -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }
"Decimal check, 121 discounted twice at 10 percent: $knownPresentValue"

foreach ($year in $years) {
    $tradeCashFlow = [decimal]$year.Receivables + [decimal]$year.Inventory + [decimal]$year.AccruedPayables
    $workingCapitalInvestment = -($tradeCashFlow + [decimal]$year.OtherCurrentLiabilities)
    $afterIncentivesCapex = [decimal]$year.GrossCapex - [decimal]$year.CapexIncentives
    $adjustedEbit = [decimal]$year.Ebit
    foreach ($adjustment in $year.EbitAdjustments) { $adjustedEbit += [decimal]$adjustment }
    $cashEffectIncludingNoncurrentLiabilities = $null
    if ($null -ne $year.NoncurrentLiabilities) {
        $cashEffectIncludingNoncurrentLiabilities = -$workingCapitalInvestment + [decimal]$year.NoncurrentLiabilities
    }
    $companyNetCapex = $null
    $companyAdjustedFreeCashFlow = $null
    if ($null -ne $year.DisposalProceeds) {
        $companyNetCapex = $afterIncentivesCapex - [decimal]$year.DisposalProceeds
        $companyAdjustedFreeCashFlow = [decimal]$year.CashFromOperations - $companyNetCapex
    }
    [pscustomobject]@{
        FiscalYear = $year.Year
        GrossMarginPct = [decimal]100 * $year.GrossProfit / $year.Revenue
        OperatingMarginPct = [decimal]100 * $year.Ebit / $year.Revenue
        CashWorkingCapitalInvestment = $workingCapitalInvestment
        InvestmentBeforeOtherCurrentLiabilities = -$tradeCashFlow
        CashEffectIncludingNoncurrentLiabilities = $cashEffectIncludingNoncurrentLiabilities
        CapexAfterIncentivesBeforeDisposals = $afterIncentivesCapex
        CompanyNetCapex = $companyNetCapex
        CompanyAdjustedFreeCashFlow = $companyAdjustedFreeCashFlow
        EbitAfterSpecifiedAdjustments = $adjustedEbit
    } | Format-List
}

$segmentRevenue = $otherRevenue
$segmentPriorRevenue = $otherPriorRevenue
$segmentEbit = $otherEbit + $unallocatedEbit
foreach ($segment in $segments) {
    $segmentRevenue += [decimal]$segment.Revenue
    $segmentPriorRevenue += [decimal]$segment.PriorRevenue
    $segmentEbit += [decimal]$segment.Ebit
    [pscustomobject]@{
        Segment = $segment.Name
        CogsPer100Sales = [decimal]100 * $segment.Cogs / $segment.Revenue
        OperatingIncomePer100Sales = [decimal]100 * $segment.Ebit / $segment.Revenue
    } | Format-List
}
if ($segmentRevenue -ne $years[0].Revenue -or $segmentPriorRevenue -ne $years[1].Revenue -or $segmentEbit -ne $years[0].Ebit) {
    throw 'Segment revenue or operating income failed to reconcile.'
}
if (($dramRevenue + $nandRevenue + $otherTechnologyRevenue) -ne $years[0].Revenue) {
    throw 'Revenue by technology failed to reconcile.'
}

$cashAndInvestments = $cash + $shortTermMarketableInvestments + $longTermMarketableInvestments
$notesPrincipal = [decimal]0
foreach ($principal in $notePrincipalByMaturity.Values) { $notesPrincipal += [decimal]$principal }
$totalLeasePayments = [decimal]0
foreach ($payment in $financeLeasePayments) { $totalLeasePayments += $payment }
if (($notesPrincipal - $notesDiscount + $totalLeasePayments - $imputedFinanceLeaseInterest) -ne $carryingDebt) {
    throw 'Debt maturities failed to reconcile to carrying debt.'
}

$lastQuarterIncrementalDilutedShares = ($quarterlyDilutedSharesMillions - $quarterlyBasicSharesMillions) * [decimal]1000000
[pscustomobject]@{
    DataCenterShareOfRevenuePct = ([decimal]$segments[0].Revenue + [decimal]$segments[1].Revenue) * [decimal]100 / $segmentRevenue
    DramShareOfRevenuePct = $dramRevenue * [decimal]100 / $segmentRevenue
    NandShareOfRevenuePct = $nandRevenue * [decimal]100 / $segmentRevenue
    UnrestrictedCashAndMarketableInvestments = $cashAndInvestments
    CashAndMarketableInvestmentsIncludingRestrictedCash = $cashAndInvestments + $restrictedCash
    UnrestrictedCashAndMarketableInvestmentsLessCarryingDebt = $cashAndInvestments - $carryingDebt
    NotesPrincipal = $notesPrincipal
    UndiscountedFinanceLeasePayments = $totalLeasePayments
    CustomerDepositsReceivedInFinancingCashFlow = $customerDepositCash
    ImpliedOneYearRecognitionFromReportedObligations = $performanceObligations * $estimatedOneYearRecognitionFraction
    NoncurrentTaxPayableIncrease = $noncurrentTaxPayable - $priorNoncurrentTaxPayable
    TaxProvisionLessCashIncomeTaxPaid = $incomeTaxProvision - $cashIncomeTaxPaid
    ProxyBasicVersusVotingShareGap = $proxyVotingShareCount - $latestBasicShares
    EstimatedDilutedShares = $latestBasicShares + $lastQuarterIncrementalDilutedShares
    EstimatedDilutedSharesIfVotingCountIsEconomic = $proxyVotingShareCount + $lastQuarterIncrementalDilutedShares
} | Format-List
