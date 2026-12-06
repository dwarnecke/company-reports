[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# USD millions except where noted. Cash-flow movements use the filing's signs.
# FY26 Form 10-K pp. 35, 41-46, 57, 59-61, 67, 75-77, 82-83, 97-100.
# FY25 Form 10-K pp. 30, 58-62 and FY24 Form 10-K pp. 29, 56-60.
$history = @(
    @{ Year = 2026; Sales = 15168; EBIT = 375; AffiliateIncome = 80; Pretax = 180
       NetIncome = 65; ParentIncome = -17; Dep = 286; Amort = 47; SBC = 34
       AR = -140; Inventory = -4; OtherAssets = 180; APAccruals = 47; AccruedTax = 3
       CFO = 533; Capex = 311; NCIDividends = 92; Restructuring = 108; Impairment = 0
       EBITDA = 884; Interest = 198; GrossResearch = 327; ResearchRecovery = 232 }
    @{ Year = 2025; Sales = 14535; EBIT = 115; AffiliateIncome = 68; Pretax = -88
       NetIncome = -191; ParentIncome = -281; Dep = 279; Amort = 46; SBC = 32
       AR = 31; Inventory = 75; OtherAssets = -121; APAccruals = -69; AccruedTax = 39
       CFO = 449; Capex = 245; NCIDividends = 90; Restructuring = 392; Impairment = 341
       EBITDA = 881; Interest = 201; GrossResearch = 387; ResearchRecovery = 288 }
    @{ Year = 2024; Sales = 14688; EBIT = 343; AffiliateIncome = 90; Pretax = 133
       NetIncome = 101; ParentIncome = 18; Dep = 285; Amort = 47; SBC = 31
       AR = 12; Inventory = 93; OtherAssets = -57; APAccruals = 90; AccruedTax = -63
       CFO = 543; Capex = 266; NCIDividends = 72; Restructuring = 168; Impairment = 9
       EBITDA = 880; Interest = 191; GrossResearch = 372; ResearchRecovery = 280 }
    @{ Year = 2023; Sales = 15395; EBIT = 523; AffiliateIncome = 84; Pretax = 295
       NetIncome = 295; ParentIncome = 205; Dep = 290; Amort = 50; SBC = 34
       AR = 16; Inventory = 126; OtherAssets = -26; APAccruals = -19; AccruedTax = 29
       CFO = 667; Capex = 252; NCIDividends = 67; Restructuring = 40; Impairment = 0
       EBITDA = 938 }
    @{ Year = 2022; Sales = 14121; EBIT = 259; AffiliateIncome = 75; Pretax = 54
       NetIncome = -40; ParentIncome = -120; Dep = 298; Amort = 52; SBC = 29
       AR = -576; Inventory = -62; OtherAssets = 32; APAccruals = 485; AccruedTax = 12
       CFO = 274; Capex = 227; NCIDividends = 106; Restructuring = 25; Impairment = 14
       EBITDA = 675 }
)
$segments = @(
    @{ Name = 'Americas'; Sales = 7369; PriorSales = 6856; EBITDA = 399
       PriorEBITDA = 402; Dep = 123; Amort = 2; EquityIncome = 0
       Materials = 4795; LaborAndOverhead = 1967 }
    @{ Name = 'EMEA'; Sales = 4742; PriorSales = 4773; EBITDA = 125
       PriorEBITDA = 124; Dep = 112; Amort = 0; EquityIncome = 17
       Materials = 2900; LaborAndOverhead = 1541 }
    @{ Name = 'Asia'; Sales = 3148; PriorSales = 2983; EBITDA = 450
       PriorEBITDA = 440; Dep = 51; Amort = 45; EquityIncome = 66
       Materials = 2197; LaborAndOverhead = 448 }
)
$corporateCosts = [decimal]90
$basicShares = [decimal]74790776
$priorShares = [decimal]79151497
$fy24Shares = [decimal]84866763
$rsus = [decimal]2356719
$psus = [decimal]1715552
$buybackSpending = [decimal]565
$fy23Through25Repurchases = [decimal]17297377
$fy26Repurchases = [decimal]4877462
$fy24Repurchases = [decimal]9424668
$fy25Repurchases = [decimal]6115932
$cash = [decimal]886
$ablAvailability = [decimal]857
$longTermContractualPrincipal = [decimal]2378
$otherPrincipal = [decimal]5
$novemberRedemption = [decimal]25
$novemberPremium = [decimal]1
$bookDebt = [decimal]2352
$priorBookDebt = [decimal]2397
$priorCash = [decimal]958
$totalEquity = [decimal]1927
$priorTotalEquity = [decimal]2063
$redeemableNCI = [decimal]88
$priorRedeemableNCI = [decimal]95
$affiliateAsset = [decimal]267
$priorAffiliateAsset = [decimal]276
$fy24AffiliateAsset = [decimal]338
$affiliateCfoAdjustment = [decimal[]]@(29, 36, -17)
$presentedAffiliateDividends = [decimal[]]@(110, 100)
$fy25NetEquityIn = [decimal]68
$fy24NetEquityIn = [decimal]90
$industryVehicles = [decimal]96383650
$industryChinaVehicles = [decimal]34530738
$restructuringGrossSavings = [decimal[]]@(80, 70, 110)
$restructuringNetFractions = [decimal[]]@(0.20, 0.45, 0.60)
$cashTaxes = [decimal[]]@(127, 92, 96)
$noncontrollingEquity = [decimal]293
$reportedSalesBridge = [decimal[]]@(292, 135, 206)

# Known arithmetic check before using the inputs. Twelve percent of $250 is $30.
$check = [decimal]250 * ([decimal]12 / [decimal]100)
if (($check -ne [decimal]30) -or ($check.GetType() -ne [decimal])) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output "Decimal check passed: $check"

$recent = $history[0]
$affiliateDividends = [decimal[]]@(
    ([decimal]$recent.AffiliateIncome + $affiliateCfoAdjustment[0]),
    ($fy25NetEquityIn + $affiliateCfoAdjustment[1]),
    ($fy24NetEquityIn + $affiliateCfoAdjustment[2])
)

$annualResults = foreach ($fiscal in $history) {
    $coreOperatingIncome = [decimal]$fiscal.EBIT - $fiscal.AffiliateIncome
    $operatingInvestment = -([decimal]$fiscal.AR + $fiscal.Inventory + $fiscal.OtherAssets + $fiscal.APAccruals)
    $freeCashFlow = [decimal]$fiscal.CFO - $fiscal.Capex
    $adjustedMargin = if ($fiscal.ContainsKey('EBITDA')) {
        [decimal]100 * $fiscal.EBITDA / $fiscal.Sales
    }
    $netResearch = if ($fiscal.ContainsKey('GrossResearch')) {
        [decimal]$fiscal.GrossResearch - $fiscal.ResearchRecovery
    }
    [pscustomobject]@{
        Year = $fiscal.Year
        OperatingIncomeExAffiliate = $coreOperatingIncome
        DA = [decimal]$fiscal.Dep + $fiscal.Amort
        OpexWorkingCapitalInvestment = $operatingInvestment
        AllOperatingChangesInvestment = $operatingInvestment - $fiscal.AccruedTax
        FCF = $freeCashFlow
        FCFPostNCIDividends = $freeCashFlow - $fiscal.NCIDividends
        NetExpensedResearch = $netResearch
        AdjustedEBITDAMarginPct = $adjustedMargin
        EBITBeforeSeparateRestructuring = [decimal]$fiscal.EBIT + $fiscal.Restructuring
        IncomeExAffiliateBeforeSeparateRestructuring = $coreOperatingIncome + $fiscal.Restructuring
        EBITBeforeNonCashImpairments = [decimal]$fiscal.EBIT + $fiscal.Impairment
    }
}
$annualResults | Select-Object Year, OperatingIncomeExAffiliate, DA, OpexWorkingCapitalInvestment,
    AllOperatingChangesInvestment, FCF, FCFPostNCIDividends, NetExpensedResearch |
    Format-Table -AutoSize | Out-String -Width 180 | Write-Output
$annualResults | Select-Object Year, AdjustedEBITDAMarginPct, EBITBeforeSeparateRestructuring,
    IncomeExAffiliateBeforeSeparateRestructuring, EBITBeforeNonCashImpairments |
    Format-Table -AutoSize | Out-String -Width 170 | Write-Output

$segmentResults = foreach ($segment in $segments) {
    $adjustedEBIT = [decimal]$segment.EBITDA - $segment.Dep - $segment.Amort
    [pscustomobject]@{
        Segment = $segment.Name
        SalesChange = [decimal]$segment.Sales - $segment.PriorSales
        EBITDAChange = [decimal]$segment.EBITDA - $segment.PriorEBITDA
        EBITDAper100Sales = [decimal]100 * $segment.EBITDA / $segment.Sales
        MaterialsPer100Sales = [decimal]100 * $segment.Materials / $segment.Sales
        LaborOverheadPer100Sales = [decimal]100 * $segment.LaborAndOverhead / $segment.Sales
        AdjustedEBIT = $adjustedEBIT
        AdjustedEBITExEquityIncome = $adjustedEBIT - $segment.EquityIncome
    }
}
$segmentResults | Format-Table -AutoSize | Out-String -Width 210 | Write-Output

$grossDebt = $longTermContractualPrincipal + $otherPrincipal
$averageCoreCapital = (
    ($bookDebt + $totalEquity + $redeemableNCI - $cash - $affiliateAsset) +
    ($priorBookDebt + $priorTotalEquity + $priorRedeemableNCI - $priorCash - $priorAffiliateAsset)
) / [decimal]2
$sharesBought = $fy23Through25Repurchases + $fy26Repurchases
$adjustedEbitTotal = [decimal]0
foreach ($item in $segmentResults) {
    $adjustedEbitTotal += $item.AdjustedEBIT
}
$reconciledSalesChange = [decimal]0
foreach ($driver in $reportedSalesBridge) {
    $reconciledSalesChange += $driver
}
$restructuringNetSavings = for ($i = 0; $i -lt $restructuringGrossSavings.Count; $i++) {
    $restructuringGrossSavings[$i] * $restructuringNetFractions[$i]
}

[pscustomobject]@{
    SalesIncreaseUSDm = [decimal]$recent.Sales - $history[1].Sales
    SalesGrowthPct = [decimal]100 * ($recent.Sales - $history[1].Sales) / $history[1].Sales
    FiledSalesBridgeTotalUSDm = $reconciledSalesChange
    ImpliedAffiliateDividendsUSDmFY26FY25FY24 = $affiliateDividends -join ', '
    EarningsPresentationAffiliateDividendsFY26FY25 = $presentedAffiliateDividends -join ', '
    FY26AffiliateEquityIncomeOnAverageBookPct = [decimal]100 * $recent.AffiliateIncome / (($affiliateAsset + $priorAffiliateAsset) / 2)
    FY25AffiliateEquityIncomeOnAverageBookPct = [decimal]100 * $fy25NetEquityIn / (($priorAffiliateAsset + $fy24AffiliateAsset) / 2)
    FY26PresentedAffiliateDividendsOnAverageBookPct = [decimal]100 * $presentedAffiliateDividends[0] / (($affiliateAsset + $priorAffiliateAsset) / 2)
    FY26AverageCoreCapitalUSDm = $averageCoreCapital
    FY26PretaxReturnOnCoreCapitalPct = [decimal]100 * $annualResults[0].OperatingIncomeExAffiliate / $averageCoreCapital
    FY26PretaxReturnBeforeSeparateRestructuringPct = [decimal]100 * $annualResults[0].IncomeExAffiliateBeforeSeparateRestructuring / $averageCoreCapital
    BasicsPlusRSUs = $basicShares + $rsus
    BasicsPlusRSUsAndTargetPSUs = $basicShares + $rsus + $psus
    ShareCountReductionFromFY25Pct = [decimal]100 * ($priorShares - $basicShares) / $priorShares
    ShareCountReductionFromFY24Pct = [decimal]100 * ($fy24Shares - $basicShares) / $fy24Shares
    SharesRepurchasedFY23ThroughFY26 = $sharesBought
    AverageBuybackPriceFY23ThroughFY26 = $buybackSpending * [decimal]1000000 / $sharesBought
    FY23SharesRepurchased = $fy23Through25Repurchases - $fy24Repurchases - $fy25Repurchases
    GrossDebtBeforeFeesUSDm = $grossDebt
    GrossDebtAfterDisclosedNovemberRedemptionUSDm = $grossDebt - $novemberRedemption
    NetDebtBeforeFeesUSDm = $grossDebt - $cash
    NetDebtAfterRedemptionIfFundedSolelyWithCashUSDm = ($grossDebt - $novemberRedemption) - ($cash - $novemberRedemption - $novemberPremium)
    TotalCashPlusUnusedCreditUSDm = $cash + $ablAvailability
    NetDebtToAdjustedEBITDA = ($grossDebt - $cash) / [decimal]$recent.EBITDA
    FY26EBITCoverage = [decimal]$recent.EBIT / $recent.Interest
    FY26OperatingIncomeExAffiliateCoverage = $annualResults[0].OperatingIncomeExAffiliate / [decimal]$recent.Interest
    FY26AdjustedEBITDACoverage = [decimal]$recent.EBITDA / $recent.Interest
    AdjustedSegmentEBITAfterCorporateUSDm = $adjustedEbitTotal - $corporateCosts
    BookValueOfAllNoncontrollingInterestsUSDm = $noncontrollingEquity + $redeemableNCI
    CashTaxPaidUSDmFY26FY25FY24 = $cashTaxes -join ', '
    ManagementNetSavingsByRestructuringPlanFY26FY25FY24 = $restructuringNetSavings -join ', '
    ChinaShareWorldVehicleProductionPct = [decimal]100 * $industryChinaVehicles / $industryVehicles
} | Format-List | Out-String | Write-Output
