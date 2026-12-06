param(
    [ValidateSet('All', 'Summary', 'Schedules')]
    [string]$OutputMode = 'All',
    [ValidateSet('All', 'A', 'B', 'C', 'D', 'E')]
    [string]$Outcome = 'All'
)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-11-30'
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$sensitivityStep = [decimal]0.01
$dilutedShares = [decimal]17.437746913
$forecastYears = 10
$preFadeYear = 5

# Amounts are USD billions, share count is in billions. Source: research and final 424B4.
# Net equipment: owned and finance-lease PP&E plus a pooled operating/capital-advance residual.
$openBalance = @{
    MinCash = [decimal]5.000; Ar = [decimal]7.892; CurrentPrepaid = [decimal]1.283
    RestrictedInCurrentPrepaids = [decimal]0.050; LongPrepaid = [decimal]0.684
    PayablesRaw = [decimal]9.426; CurrentFinanceLease = [decimal]0.349
    TaxAccrual = [decimal]0.907; MatchingAccrual = [decimal]1.960; BartzAccrual = [decimal]0.450
    HoldbackShareLiability = [decimal]0.071; Deferred = [decimal]1.971; Equipment = [decimal]3.061
    OtherNoncurrentAssets = [decimal]4.265; Intangibles = [decimal]0.094; Goodwill = [decimal]0.595
    WarrantRights = [decimal]1.128; PartnerFinancingAsset = [decimal]0.894
    Rou = [decimal]2.839; OpLease = [decimal]2.810
    OtherNoncurrentLiabilities = [decimal]1.974; NoncurrentFinanceLease = [decimal]1.325
    SeptUnrestrictedCash = [decimal]131.845; ClosingCashIncrement = [decimal]112.707
}
# Modeled pre-valuation period; these figures are not filed results.
$stub = @{
    OctoberRevenue = [decimal]6.50; NovemberRevenue = [decimal]7.20
    RevenueMargin = [decimal]-0.08; NoncashSbc = [decimal]0.95; DandA = [decimal]0.35
    Capex = [decimal]6.00; WorkingCapitalInvestment = [decimal]1.25; OtherInvestment = [decimal]0.10
    NetFinanceLeaseAndOtherDebt = [decimal]1.00; CashTax = [decimal]0.05
    InterestIncome = [decimal]1.10; FinanceLeaseInterestRate = [decimal]0.066
    BartzPayOrReserve = [decimal]0.45
}
$decRevenue = [decimal]7.30
$decConsumptionShare = [decimal]0.79
$monthCounts = [decimal[]]@(3, 3, 3, 2)

# Historical input bridges, final 424B4 F-5, F-7, and Notes 5-7 and 13.
$history = @(
    @{ Label = 'FY2024 end'; MinCash = 0.250; Ar = 0.095; Prepaid = 4.440; Payables = 0.333; Tax = 0.014;
       Matching = 0; Bartz = 0; Deferred = 0.028; Equipment = 0.019; Other = 0.005; Rou = 0.035; Lease = 0.052 },
    @{ Label = 'FY2025 end'; MinCash = 1.300; Ar = 0.909; Prepaid = 2.664; Payables = 2.511; Tax = 0.082;
       Matching = 0.541; Bartz = 0.750; Deferred = 0.269; Equipment = 0.146; Other = 0.174; Rou = 0.126; Lease = 0.117 }
)
$historicalOpIncome = @{ FY2025 = [decimal]-8.060; Ttm = [decimal]-4.096; BartzCharge = [decimal]1.500 }
$q3Revenue = [decimal]16.956
$nineMonthRevenue = [decimal]33.242
$nineMonthCashTax = [decimal]0.046
$commitmentsToEnd2030 = [decimal]451.600
$commitmentsNext12MonthsFromSept = [decimal]70.700
$permittedEarlyRephasingD = [decimal]38

# ServiceNow FY2025 Form 10-K pp. 70-71, in FY2024/FY2025 order.
$workflowPeer = @{
    Equity = [decimal[]]@(9.609, 12.964); Debt = [decimal[]]@(1.489, 1.491)
    Cash = [decimal[]]@(2.304, 3.726); CurrentMarketable = [decimal[]]@(3.458, 2.558)
    LongMarketable = [decimal[]]@(4.111, 3.771); Revenue = [decimal[]]@(10.984, 13.278)
    FY2025Ebit = [decimal]1.824
}

# Income taxes: company Note 11, IRS Publication 542 and Form 1120 instructions.
$tax = @{
    FederalRate = [decimal]0.21; StateForeignIncrement = [decimal]0.03
    CashFloorRatio = [decimal]0.0015; LegacyFederalNol = [decimal]8.2
    StateNol = [decimal]4.2; FederalCredit = [decimal]0.656; StateCredit = [decimal]0.343
    FederalNolIncomeLimit = [decimal]0.80; AnnualLegacyFederalNolLimit = [decimal]2.00
    AnnualStateNolLimit = [decimal]1.00; AnnualFederalCreditLimit = [decimal]0.25
    AnnualStateCreditLimit = [decimal]0.15; StateLegacyCutoff = 2033
}

# Operating balance presentation. Payables absorb the differences in each path's WC profile.
$cashRatio = [decimal]0.04
$arRatio = [decimal]0.12
$operatingPrepaidRatio = [decimal]0.03
$deferredRatio = [decimal]0.04
$rouRatio = [decimal]0.08
# Illustrative supplier footprint allocated to the functions. This is a coverage check only.
$costOfRevenueComputeShare = [decimal]0.90
$rdComputeShare = [decimal]0.80
$salesComputeShare = [decimal]0.10
$stubSupplierExpenseRatio = [decimal]0.62

# Ratios and driver growth are in percentage points. Cost ratios include D&A and SBC.
# Volume is indexed paid consumption workloads, yield is realized revenue per workload.
# A/B/C/D array order is P1-P10 except volume/yield/account/ARPA growth, which starts at P2.
$cases = [ordered]@{
    A = @{
        Name = 'Workflow Platform'; Probability = [decimal]0.35; Growth = [decimal]0.035; MoatReturn = [decimal]0.16
        BorrowingRate = [decimal]0.066; JanNovMonthly = @(8.20, 9.70, 11.75, 13.55); JanNovConsumption = [decimal]0.80
        VolumeGrowth = @(100,72,53,38,29,21,15,10,8); YieldGrowth = @(-12,-11,-10,-9,-8,-7,-5,-5,-4)
        AccountsGrowth = @(60,45,36,28,22,15,10,6,4); ArpaGrowth = @(5,4,4,3,3,2,1,1,0)
        Cogs = @(18,17,16,15,15,15,15,15,15,15); Rd = @(53,51,47,44,42,40,38,37,36,35.5)
        Sales = @(21,19.5,18,17,16,15.5,15,14.5,14,14); Admin = @(12,10.5,9,8.5,7.5,7,6.5,6,6,6)
        Sbc = @(7.5,7,6.5,6,5.5,5,5,5,4.8,4.8)
        Da = @(2.5,4.5,5.8,6.5,7,7.2,7.3,7.3,7.3,7.3)
        Capex = @(22,23.5,23,20.5,18,16,15,14,12.8); Wc = @(7,7.5,8,8,8,7.5,7,6.5,6,6)
        Other = @(0.6,0.55,0.5,0.45,0.4,0.35,0.3,0.25,0.2,0.2)
    }
    B = @{
        Name = 'Competitive Inference'; Probability = [decimal]0.35; Growth = [decimal]0.030; MoatReturn = [decimal]0
        BorrowingRate = [decimal]0.070; JanNovMonthly = @(8.10,9.10,10.50,11.75); JanNovConsumption = [decimal]0.81
        VolumeGrowth = @(90,56,42,32,26,19,15,11,8); YieldGrowth = @(-17,-15,-13,-12,-11,-9,-8,-6,-5)
        AccountsGrowth = @(40,30,25,19,14,10,7,5,3); ArpaGrowth = @(0,-1,-1,-1,0,0,0,0,0)
        Cogs = @(19,19,19,20,21,22,22,22,22,22); Rd = @(53,50,47,44,42,40,39,38,38,37.5)
        Sales = @(22,22,21.5,21,20.5,20,20,20,20,20); Admin = @(12,11,10,9,8,7,7,7,7,7)
        Sbc = @(7.5,7,6.5,6,5.7,5.5,5.5,5.5,5.5,5.5)
        Da = @(2.5,4.5,5.7,6.3,6.8,7,7,7,7,7)
        Capex = @(22,23,21.5,19,16.5,14,12.7,11.5,10.7); Wc = @(8,9,10,10,9,8.5,8,7.5,7,7)
        Other = @(0.5,0.45,0.4,0.35,0.3,0.25,0.2,0.2,0.2,0.2)
    }
    C = @{
        Name = 'Restricted Frontier'; Probability = [decimal]0.15; Growth = [decimal]0.025; MoatReturn = [decimal]0
        BorrowingRate = [decimal]0.075; JanNovMonthly = @(7.95,8.50,9.20,9.75); JanNovConsumption = [decimal]0.76
        VolumeGrowth = @(55,39,25,19,14,10,8,6,5); YieldGrowth = @(-10,-9,-8,-7,-6,-5,-5,-4,-3)
        AccountsGrowth = @(32,25,19,15,10,8,6,4,3); ArpaGrowth = @(1,1,1,0,0,0,0,0,0)
        Cogs = @(19,20,21,21,20,20,20,20,20,20); Rd = @(56,55,52,48,46,44,44,43,42.5,42)
        Sales = @(21,20,19,18,18,17,17,17,17,17); Admin = @(14,13,12,12,12,11,11,11,11,11)
        Sbc = @(7.5,7.3,7,6.8,6.5,6.2,6,6,6,6)
        Da = @(2.5,4.5,5.7,6.3,6.7,6.8,6.7,6.6,6.5,6.4)
        Capex = @(23,25,23,20,15.8,13,11,9.7,8.9); Wc = @(8,8.5,9,9,8.5,8,7.5,7,7,7)
        Other = @(0.5,0.45,0.4,0.35,0.3,0.25,0.2,0.2,0.2,0.2)
    }
    D = @{
        Name = 'Adoption Plateau'; Probability = [decimal]0.10; Growth = [decimal]0.020; MoatReturn = [decimal]0
        BorrowingRate = [decimal]0.080; JanNovMonthly = @(7.75,8.00,8.25,8.50); JanNovConsumption = [decimal]0.75
        VolumeGrowth = @(37,24,13,10,7,5,4,4,4); YieldGrowth = @(-13,-12,-10,-8,-6,-5,-3,-2,-2)
        AccountsGrowth = @(26,18,10,7,5,4,3,3,2); ArpaGrowth = @(0,-1,-1,-1,0,0,0,0,0)
        Cogs = @(21,23,24,24,23,22,22,22,22,22); Rd = @(58,54,49,46,44,43,42,41,41,40)
        Sales = @(20,20,20,20,19,19,19,19,19,19); Admin = @(13,12,12,12,12,12,12,12,12,12)
        Sbc = @(7.5,7.2,6.8,6.5,6.1,5.8,5.5,5.5,5.5,5.5)
        Da = @(2.5,4.5,5.5,6,6.4,6.4,6.5,6.4,6.2,6)
        Capex = @(24,25,24,21,15,12,10.6,9,8); Wc = @(9,10,11,11,10,9.5,9,8.5,8,8)
        Other = @(0.45,0.4,0.35,0.3,0.25,0.2,0.2,0.2,0.2,0.2)
    }
}
$distress = @{
    Name = 'Funding Restructuring'; Probability = [decimal]0.05; Year = 4
    ProductAndIpSale = [decimal]45; NetEquipmentProceeds = [decimal]28; RemainingCash = [decimal]7
    SecuredRevolver = [decimal]15; FinancingAndLeaseClaims = [decimal]56
    SupplierAndLegalClaims = [decimal]30; Administration = [decimal]5
    AmazonIfCashSettled = [decimal]5.5903
}

if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) {
    throw 'Known discounting calculation failed.'
}

$discountRate = $treasuryYield + $equityRiskPremium
$effectiveTaxRate = $tax.FederalRate + $tax.StateForeignIncrement
$operatingPayables = $openBalance.PayablesRaw - $openBalance.CurrentFinanceLease -
    $openBalance.TaxAccrual - $openBalance.MatchingAccrual - $openBalance.BartzAccrual - $openBalance.HoldbackShareLiability
$operatingPrepaid = $openBalance.CurrentPrepaid - $openBalance.RestrictedInCurrentPrepaids + $openBalance.LongPrepaid
$septWorkingCapital = $openBalance.MinCash + $openBalance.Ar + $operatingPrepaid -
    $operatingPayables - $openBalance.Deferred
$pooledOperatingResidual = $openBalance.OtherNoncurrentAssets - $openBalance.LongPrepaid -
    $openBalance.Intangibles - $openBalance.WarrantRights - $openBalance.PartnerFinancingAsset
$septEquipment = $openBalance.Equipment + $pooledOperatingResidual
$septGoodwillAndIntangibles = $openBalance.Goodwill + $openBalance.Intangibles
$netOperatingLeaseAssets = $openBalance.Rou - $openBalance.OpLease
$septInvestedCapital = $septWorkingCapital + $septEquipment +
    $septGoodwillAndIntangibles + $netOperatingLeaseAssets
$septDebt = $openBalance.CurrentFinanceLease + $openBalance.NoncurrentFinanceLease
$debtShare = $septDebt / $septInvestedCapital

$stubRevenue = $stub.OctoberRevenue + $stub.NovemberRevenue
$stubEbit = $stubRevenue * $stub.RevenueMargin
$stubInterest = $septDebt * $stub.FinanceLeaseInterestRate * [decimal]2 / [decimal]12
$stubCashChange = $stubEbit + $stub.NoncashSbc + $stub.DandA - $stubInterest - $stub.CashTax -
    $stub.Capex - $stub.WorkingCapitalInvestment - $stub.OtherInvestment + $stub.NetFinanceLeaseAndOtherDebt +
    $stub.InterestIncome - $stub.BartzPayOrReserve
$novUnrestrictedCash = $openBalance.SeptUnrestrictedCash + $openBalance.ClosingCashIncrement + $stubCashChange
$openingLiabilityReserve = $openBalance.TaxAccrual + $openBalance.OtherNoncurrentLiabilities - $openBalance.NoncurrentFinanceLease
$excessAssets = $novUnrestrictedCash - $openBalance.MinCash - $openingLiabilityReserve
$novWorkingCapital = $septWorkingCapital + $stub.WorkingCapitalInvestment
$novEquipment = $septEquipment + $stub.Capex - $stub.DandA
$novOther = $septGoodwillAndIntangibles + $stub.OtherInvestment
$novDebt = $septDebt + $stub.NetFinanceLeaseAndOtherDebt
$novInvestedCapital = $novWorkingCapital + $novEquipment + $novOther + $netOperatingLeaseAssets
$novEquity = $novInvestedCapital - $novDebt

$historicalCapital = foreach ($point in $history) {
    [decimal]$point.MinCash + [decimal]$point.Ar + [decimal]$point.Prepaid -
        ([decimal]$point.Payables - [decimal]$point.Tax - [decimal]$point.Matching - [decimal]$point.Bartz) -
        [decimal]$point.Deferred + [decimal]$point.Equipment + [decimal]$point.Other +
        [decimal]$point.Rou - [decimal]$point.Lease
}
$fy2025Roic = $historicalOpIncome.FY2025 / (($historicalCapital[0] + $historicalCapital[1]) / [decimal]2)
$fy2025OperatingRoicExBartz = ($historicalOpIncome.FY2025 + $historicalOpIncome.BartzCharge) /
    (($historicalCapital[0] + $historicalCapital[1]) / [decimal]2)
$ttmRoicEndCapital = $historicalOpIncome.Ttm / $septInvestedCapital
$workflowPeerCapital = for ($i = 0; $i -lt $workflowPeer.Equity.Length; $i++) {
    $workflowPeer.Equity[$i] + $workflowPeer.Debt[$i] - $workflowPeer.Cash[$i] -
        $workflowPeer.CurrentMarketable[$i] - $workflowPeer.LongMarketable[$i] + $workflowPeer.Revenue[$i] * $cashRatio
}
$workflowPeerRoic = $workflowPeer.FY2025Ebit * ([decimal]1 - $effectiveTaxRate) /
    (($workflowPeerCapital[0] + $workflowPeerCapital[1]) / [decimal]2)

function Get-CurrentCashTax([decimal]$pretax, [decimal]$revenue, [int]$year, [hashtable]$balances) {
    $taxFloor = $revenue * $tax.CashFloorRatio
    if ($pretax -le 0) {
        $balances.NewFederalNol -= $pretax
        return $taxFloor
    }
    $federalLimit = $pretax * $tax.FederalNolIncomeLimit
    $legacyUse = [math]::Min($balances.LegacyFederalNol, [math]::Min($tax.AnnualLegacyFederalNolLimit, $federalLimit))
    $newUse = [math]::Min($balances.NewFederalNol, $federalLimit - $legacyUse)
    $balances.LegacyFederalNol -= $legacyUse
    $balances.NewFederalNol -= $newUse
    $federalBeforeCredit = ($pretax - $legacyUse - $newUse) * $tax.FederalRate
    $federalCreditUse = [math]::Min($balances.FederalCredit, [math]::Min($federalBeforeCredit, $tax.AnnualFederalCreditLimit))
    $balances.FederalCredit -= $federalCreditUse

    if ($year -gt $tax.StateLegacyCutoff) { $balances.StateNol = [decimal]0 }
    $stateUse = [math]::Min($balances.StateNol, [math]::Min($pretax, $tax.AnnualStateNolLimit))
    $balances.StateNol -= $stateUse
    $stateBeforeCredit = ($pretax - $stateUse) * $tax.StateForeignIncrement
    $stateCreditUse = [math]::Min($balances.StateCredit, [math]::Min($stateBeforeCredit, $tax.AnnualStateCreditLimit))
    $balances.StateCredit -= $stateCreditUse

    return [math]::Max($taxFloor, $federalBeforeCredit - $federalCreditUse + $stateBeforeCredit - $stateCreditUse)
}

function Get-TaxShieldValue([decimal]$revenue, [decimal]$pretax, [decimal]$growth, [decimal]$rate, [int]$startYear, [hashtable]$balances) {
    $discountDenominator = [decimal]1
    $value = [decimal]0
    $year = $startYear
    while ($pretax -gt 0 -and $year -lt ($startYear + 100) -and
        ($balances.LegacyFederalNol + $balances.NewFederalNol + $balances.StateNol +
            $balances.FederalCredit + $balances.StateCredit) -gt [decimal]0.00000001) {
        $discountDenominator *= [decimal]1 + $rate
        $normalizedTax = [math]::Max($revenue * $tax.CashFloorRatio, $pretax * $effectiveTaxRate)
        $actualTax = Get-CurrentCashTax $pretax $revenue $year $balances
        $value += ($normalizedTax - $actualTax) / $discountDenominator
        $revenue *= [decimal]1 + $growth
        $pretax *= [decimal]1 + $growth
        $year++
    }
    return $value
}

function Invoke-Outcome([string]$id, [decimal]$rate, [bool]$noBorrowing, [bool]$holdRatios) {
    $case = $cases[$id]
    $g = $case.Growth
    if ($rate -le $g) { throw "Discount rate must exceed terminal growth for $id." }
    $returnOnCapital = $rate
    if ($case.MoatReturn -gt 0) { $returnOnCapital = $case.MoatReturn }
    $reinvestmentFraction = $g / $returnOnCapital
    $janNovRevenue = [decimal]0
    for ($block = 0; $block -lt $monthCounts.Length; $block++) {
        $janNovRevenue += $monthCounts[$block] * [decimal]$case.JanNovMonthly[$block]
    }
    $consumption = $decRevenue * $decConsumptionShare + $janNovRevenue * $case.JanNovConsumption
    $subscription = $decRevenue + $janNovRevenue - $consumption
    $openingWc = $novWorkingCapital
    $openingEquipment = $novEquipment
    $openingOther = $novOther
    $openingDebt = $novDebt
    $openingEquity = $novEquity
    $taxBalances = @{
        LegacyFederalNol = $tax.LegacyFederalNol; NewFederalNol = [decimal]0; StateNol = $tax.StateNol
        FederalCredit = $tax.FederalCredit; StateCredit = $tax.StateCredit
    }
    $discountDenominator = [decimal]1
    $forecastPv = [decimal]0
    $annual = for ($period = 1; $period -le $forecastYears; $period++) {
        $index = $period - 1
        $ratioIndex = $index
        if ($holdRatios -and $period -gt $preFadeYear) { $ratioIndex = $preFadeYear - 1 }
        $annualGrowth = $null
        if ($period -gt 1) {
            $previousRev = $consumption + $subscription
            $driverIndex = $period - 2
            $consumption *= ([decimal]1 + [decimal]$case.VolumeGrowth[$driverIndex] / [decimal]100) *
                ([decimal]1 + [decimal]$case.YieldGrowth[$driverIndex] / [decimal]100)
            $subscription *= ([decimal]1 + [decimal]$case.AccountsGrowth[$driverIndex] / [decimal]100) *
                ([decimal]1 + [decimal]$case.ArpaGrowth[$driverIndex] / [decimal]100)
            $annualGrowth = ($consumption + $subscription) / $previousRev - [decimal]1
        }
        $endDate = $valuationDate.AddYears($period)
        $revenue = $consumption + $subscription
        $cogsRatio = [decimal]$case.Cogs[$ratioIndex] / [decimal]100
        $rdRatio = [decimal]$case.Rd[$ratioIndex] / [decimal]100
        $salesRatio = [decimal]$case.Sales[$ratioIndex] / [decimal]100
        $adminRatio = [decimal]$case.Admin[$ratioIndex] / [decimal]100
        $margin = [decimal]1 - $cogsRatio - $rdRatio - $salesRatio - $adminRatio
        $ebit = $revenue * $margin
        $sbc = $revenue * [decimal]$case.Sbc[$index] / [decimal]100
        $daRatio = [decimal]$case.Da[$ratioIndex] / [decimal]100
        $da = $revenue * $daRatio
        $wcRatio = [decimal]$case.Wc[$ratioIndex] / [decimal]100
        $endWc = $revenue * $wcRatio
        $workingInvestment = $endWc - $openingWc
        $otherRatio = [decimal]$case.Other[$index] / [decimal]100
        $other = $revenue * $otherRatio
        if ($period -eq $forecastYears -and -not $holdRatios) {
            # P10 capex uses the base steady-state target; changing discount rates in sensitivity
            # changes P11's mandated R and reinvestment, not the historical P1-10 assumptions.
            $baseReturn = $discountRate
            if ($case.MoatReturn -gt 0) { $baseReturn = $case.MoatReturn }
            $wcGrowthAsShareOfNextSales = $g * $wcRatio / ([decimal]1 + $g)
            $capexRatio = $daRatio + ($g / $baseReturn) * $margin * ([decimal]1 - $effectiveTaxRate) -
                $wcGrowthAsShareOfNextSales - $otherRatio
        }
        else {
            $capexRatio = [decimal]$case.Capex[$ratioIndex] / [decimal]100
        }
        $capex = $revenue * $capexRatio
        $netInvestment = $capex - $da + $workingInvestment + $other
        $interest = $openingDebt * $case.BorrowingRate
        $pretax = $ebit - $interest
        $cashTax = Get-CurrentCashTax $pretax $revenue $endDate.Year $taxBalances
        $netIncome = $pretax - $cashTax
        $netBorrowing = [decimal]0
        if (-not $noBorrowing) { $netBorrowing = [math]::Max(-$openingDebt, $debtShare * $netInvestment) }
        $cashFlow = $netIncome - $netInvestment + $netBorrowing
        $discountDenominator *= [decimal]1 + $rate
        $periodPv = $cashFlow / $discountDenominator
        $forecastPv += $periodPv

        $endDebt = $openingDebt + $netBorrowing
        $endEquipment = $openingEquipment + $capex - $da
        $endOther = $openingOther + $other
        $endEquity = $openingEquity + $netIncome - $cashFlow
        $endMinCash = $revenue * $cashRatio
        $endAr = $revenue * $arRatio
        $endPrepaid = $revenue * $operatingPrepaidRatio
        $endDeferred = $revenue * $deferredRatio
        $endPayables = $endMinCash + $endAr + $endPrepaid - $endDeferred - $endWc
        $endOpLease = $revenue * $rouRatio
        $endRou = $endOpLease + $netOperatingLeaseAssets
        $endAssets = $endMinCash + $endAr + $endPrepaid + $endRou + $endEquipment + $endOther
        $endLiabilities = $endPayables + $endDeferred + $endOpLease + $endDebt
        $balanceError = $endAssets - $endLiabilities - $endEquity
        if ([math]::Abs($balanceError) -gt [decimal]0.00000000001) {
            throw "Operating balance sheet failed to balance for $id in period $period."
        }
        $grossComputeCashProxy = $revenue * ($cogsRatio * $costOfRevenueComputeShare + $rdRatio * $rdComputeShare +
            $salesRatio * $salesComputeShare) - $da + $capex

        [pscustomobject][ordered]@{
            ID = $id; P = $period; End = $endDate.ToString('yyyy-MM-dd')
            Consumption = $consumption; Subscription = $subscription; Sales = $revenue; Growth = $annualGrowth
            GrossMargin = [decimal]1 - $cogsRatio; Margin = $margin; EBIT = $ebit; SBC = $sbc
            Interest = $interest; Tax = $cashTax; NI = $netIncome; DA = $da; Capex = $capex
            DeltaWC = $workingInvestment; Other = $other; Investment = $netInvestment; Borrowing = $netBorrowing
            OCF = $cashFlow; PV = $periodPv
            MinCash = $endMinCash; AR = $endAr; OpPrepaid = $endPrepaid; AP = $endPayables; Deferred = $endDeferred
            WC = $endWc; Equipment = $endEquipment; OtherAssets = $endOther; ROU = $endRou; OpLease = $endOpLease
            Debt = $endDebt; Common = $endEquity; BalanceError = $balanceError; ComputeCashProxy = $grossComputeCashProxy
            LegacyFederalNol = $taxBalances.LegacyFederalNol; NewFederalNol = $taxBalances.NewFederalNol
        }
        $openingWc = $endWc
        $openingEquipment = $endEquipment
        $openingOther = $endOther
        $openingDebt = $endDebt
        $openingEquity = $endEquity
    }

    $last = $annual[-1]
    if ([math]::Abs($last.Growth - $g) -gt [decimal]0.02) { throw "Growth has not converged in $id." }
    $nextRevenue = $last.Sales * ([decimal]1 + $g)
    $nextEbit = $nextRevenue * $last.Margin
    $nextNopat = $nextEbit * ([decimal]1 - $effectiveTaxRate)
    $nextInterest = $last.Debt * $case.BorrowingRate
    $nextPretax = $nextEbit - $nextInterest
    $nextNi = $nextPretax - [math]::Max($nextRevenue * $tax.CashFloorRatio, $nextPretax * $effectiveTaxRate)
    $nextInvestment = $nextNopat * $reinvestmentFraction
    $nextBorrowing = [decimal]0
    if (-not $noBorrowing) { $nextBorrowing = $debtShare * $nextInvestment }
    $nextOwnerCashFlow = $nextNi - $nextInvestment + $nextBorrowing
    $terminalValue = $nextOwnerCashFlow / ($rate - $g)
    $terminalPv = $terminalValue / $discountDenominator
    $taxShieldAtTerminal = Get-TaxShieldValue $nextRevenue $nextPretax $g $rate ($valuationDate.Year + $forecastYears + 1) $taxBalances
    $taxShieldPv = $taxShieldAtTerminal / $discountDenominator
    $unflooredEquity = $forecastPv + $terminalPv + $taxShieldPv + $excessAssets
    $equity = [math]::Max([decimal]0, $unflooredEquity)

    $stubComputeCapitalProxy = $stubRevenue * $stubSupplierExpenseRatio - $stub.DandA + $stub.Capex
    $coverageThrough2030 = $stubComputeCapitalProxy + $annual[4].ComputeCashProxy / [decimal]12
    for ($i = 0; $i -lt 4; $i++) { $coverageThrough2030 += $annual[$i].ComputeCashProxy }
    $computeGap = [math]::Max([decimal]0, $commitmentsToEnd2030 - $coverageThrough2030)
    if (-not $holdRatios -and $id -eq 'D' -and $computeGap -gt $permittedEarlyRephasingD) {
        throw 'Adoption Plateau requires more early contract relief than assumed.'
    }
    return [pscustomobject][ordered]@{
        ID = $id; Name = $case.Name; Probability = $case.Probability; Dec2026 = $decRevenue; JanNov2027 = $janNovRevenue
        G = $g; R = $returnOnCapital; ReinvestShare = $reinvestmentFraction; LastGrowth = $last.Growth
        LastMargin = $last.Margin; LastCapexRatio = $last.Capex / $last.Sales; LastDaRatio = $last.DA / $last.Sales
        NextRevenue = $nextRevenue; NextEbit = $nextEbit; NextNopat = $nextNopat; NextNi = $nextNi
        NextInterest = $nextInterest; NextInvestment = $nextInvestment; NextBorrowing = $nextBorrowing; NextOCF = $nextOwnerCashFlow
        PVForecast = $forecastPv; TV = $terminalValue; PVTerminal = $terminalPv; PVFiniteTax = $taxShieldPv
        ExcessAssets = $excessAssets
        UnflooredEquity = $unflooredEquity; Equity = $equity
        UnflooredPerShare = $unflooredEquity / $dilutedShares; PerShare = $equity / $dilutedShares
        ComputeProxyP1 = $annual[0].ComputeCashProxy; ComputeProxyTo2030 = $coverageThrough2030
        ComputeRephasingNeed = $computeGap; Schedule = $annual
    }
}

function Get-Distress([decimal]$rate) {
    $assets = $distress.ProductAndIpSale + $distress.NetEquipmentProceeds + $distress.RemainingCash
    $claims = $distress.SecuredRevolver + $distress.FinancingAndLeaseClaims + $distress.SupplierAndLegalClaims +
        $distress.Administration + $distress.AmazonIfCashSettled
    $residual = $assets - $claims
    $discountDenominator = [decimal]1
    for ($i = 1; $i -le $distress.Year; $i++) { $discountDenominator *= [decimal]1 + $rate }
    return [pscustomobject][ordered]@{
        ID = 'E'; Name = $distress.Name; Probability = $distress.Probability; Year = $distress.Year
        GrossRecovery = $assets; SeniorClaims = $claims; ResidualAtEvent = $residual
        ExcessAssets = [decimal]0; UnflooredEquity = $residual / $discountDenominator
        Equity = [math]::Max([decimal]0, $residual) / $discountDenominator
        UnflooredPerShare = $residual / $discountDenominator / $dilutedShares
        PerShare = [math]::Max([decimal]0, $residual) / $discountDenominator / $dilutedShares
    }
}

$allCases = [ordered]@{}
$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($id in $cases.Keys) {
    $base = Invoke-Outcome $id $discountRate $false $false
    $allCases[$id] = $base
    $probabilityTotal += $base.Probability
    $weightedValue += $base.Probability * $base.PerShare
}
$allCases['E'] = Get-Distress $discountRate
$probabilityTotal += $allCases['E'].Probability
$weightedValue += $allCases['E'].Probability * $allCases['E'].PerShare
if ($probabilityTotal -ne [decimal]1) { throw 'Probability total must equal 1.' }

$selected = $allCases.Keys
if ($Outcome -ne 'All') { $selected = @($Outcome) }
if ($OutputMode -ne 'Schedules') {
    [pscustomobject][ordered]@{
        ValuationDate = $valuationDate.ToString('yyyy-MM-dd'); Treasury = $treasuryYield; ERP = $equityRiskPremium
        R = $discountRate; Shares = $dilutedShares; SepNetWC = $septWorkingCapital; SepIC = $septInvestedCapital
        SepDebt = $septDebt; L = $debtShare; PostIpoSepCash = $openBalance.SeptUnrestrictedCash + $openBalance.ClosingCashIncrement
        StubEBIT = $stubEbit; StubCashChange = $stubCashChange; NovUnrestricted = $novUnrestrictedCash
        OpeningLiabilityReserve = $openingLiabilityReserve; Excess = $excessAssets
        NovNetWC = $novWorkingCapital; NovEquipment = $novEquipment; NovOther = $novOther; NovNetOpLease = $netOperatingLeaseAssets
        NovIC = $novInvestedCapital; NovDebt = $novDebt; NovOperatingEquity = $novEquity
        FY24IC = $historicalCapital[0]; FY25IC = $historicalCapital[1]; FY25Roic = $fy2025Roic
        FY25RoicExBartz = $fy2025OperatingRoicExBartz; TtmRoicEndCapital = $ttmRoicEndCapital
        PeerFY24IC = $workflowPeerCapital[0]; PeerFY25IC = $workflowPeerCapital[1]; PeerFY25ROIC = $workflowPeerRoic
        FY2026Revenue = $nineMonthRevenue + $stubRevenue + $decRevenue; Q3Annualized = $q3Revenue * [decimal]4
        HistoricalInterimCashTaxRateOnSales = $nineMonthCashTax / $nineMonthRevenue
        CommitmentTo2030 = $commitmentsToEnd2030; Next12Months = $commitmentsNext12MonthsFromSept; Weighted = $weightedValue
    } | ConvertTo-Csv -NoTypeInformation
    foreach ($id in $selected) {
        $allCases[$id] | Select-Object * -ExcludeProperty Schedule | ConvertTo-Csv -NoTypeInformation
    }
    foreach ($id in $selected) {
        if ($id -eq 'E') {
            [pscustomobject][ordered]@{
                ID = $id; LowerRate = (Get-Distress ($discountRate - $sensitivityStep)).PerShare
                HigherRate = (Get-Distress ($discountRate + $sensitivityStep)).PerShare
                NoNewBorrowing = $null; PreFadeRatios = $null
            } | ConvertTo-Csv -NoTypeInformation
        }
        else {
            [pscustomobject][ordered]@{
                ID = $id; LowerRate = (Invoke-Outcome $id ($discountRate - $sensitivityStep) $false $false).PerShare
                HigherRate = (Invoke-Outcome $id ($discountRate + $sensitivityStep) $false $false).PerShare
                NoNewBorrowing = (Invoke-Outcome $id $discountRate $true $false).PerShare
                PreFadeRatios = (Invoke-Outcome $id $discountRate $false $true).PerShare
            } | ConvertTo-Csv -NoTypeInformation
        }
    }
}
if ($OutputMode -ne 'Summary') {
    foreach ($id in $selected) {
        if ($id -eq 'E') { continue }
        $allCases[$id].Schedule | ConvertTo-Csv -NoTypeInformation
    }
}
