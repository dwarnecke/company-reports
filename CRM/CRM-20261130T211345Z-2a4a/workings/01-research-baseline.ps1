Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, except common shares in millions and coupon rates in percent.
# Salesforce FY26 10-K, consolidated statements of operations and cash flows.
# Salesforce July 2026 10-Q, corresponding statements and Notes 5 and 8.
# FY25 10-K and July 2025 10-Q comparative balance sheets for older debt snapshots.
$periods = [ordered]@{
    FY26  = @(41525, 39388, 2137, 8331, 7457, 3631, 594, -2160, 819, 1014, 2924, 2811, 2197, 3509, 3509, 9268, 1958, 184, 5993, 586, 1017, 1687, 14996, 584, 14439, 2063, 9520)
    FY25  = @(37895, 35679, 2216, 7205, 6197, 3477, 658, -490, -1495, 1089, 1584, 2121, 2095, 3183, 3183, 2734, 539, 126, 5493, 461, -121, 1651, 13092, 603, 8433, 1241, 7438)
    FY24  = @(34857, 32537, 2320, 5011, 4136, 3959, 736, -659, -843, -478, 1623, 1872, 1925, 2787, 2787, 82, 496, 108, 4906, 988, -277, 1869, 10234, 629, 9426, 814, 4950)
    H1FY27 = @(22478, 21413, 1065, 4678, 5633, 1951, 316, 8035, 510, -1006, -5576, 1057, 1173, 1763, 1786, 1504, 1283, 594, 3314, 174, 3171, 1083, 7970, 306, 39288, 1640, 7273)
    H1FY26 = @(20065, 18987, 1078, 4274, 3428, 1660, 314, 6349, -513, -1224, -4188, 771, 1089, 1607, 1607, 54, 323, 44, 2941, 40, -57, 775, 7216, 278, 8436, 952, 4380)
}
$metrics = @(
    'Revenue', 'SubscriptionSupport', 'ProfessionalServicesOther', 'OperatingIncome',
    'NetIncome', 'ReportedDA', 'CashCapex', 'ReceivablesCashFlow', 'OtherAssetsCashFlow',
    'PayablesOtherLiabilitiesCashFlow', 'UnearnedRevenueCashFlow', 'CapitalizedContractCosts',
    'ContractCostAmortization', 'CashFlowSBC', 'IncomeStatementSBC', 'CashAcquisitionsNet',
    'StrategicInvestmentsBought', 'StrategicInvestmentsSold', 'RDExpense',
    'Restructuring', 'StrategicInvestmentGainLoss', 'AcquiredIntangibleAmortization',
    'OperatingCashFlow', 'PrincipalOnFinancingObligations', 'DebtCarryingValueAtPeriodEnd',
    'IncomeTaxProvision', 'PretaxIncome'
)
$debt = @(
    @('2028-03', 3500, 4.50), @('2028-04', 1500, 3.70), @('2028-07', 1000, 1.50),
    @('2029-03', 4250, 4.65), @('2031-03', 6000, 4.24), @('2031-07', 1500, 1.95),
    @('2031-09', 3750, 4.90), @('2033-03', 2750, 5.20), @('2036-03', 4500, 5.55),
    @('2041-07', 1250, 2.70), @('2046-03', 1500, 6.40), @('2051-07', 2000, 2.90),
    @('2056-03', 3750, 6.55), @('2061-07', 1250, 3.05), @('2066-03', 1000, 6.70)
)
$cashJuly = [decimal]8310
$marketableJuly = [decimal]3093
$strategicJuly = [decimal]11324
$carryingDebtJuly = [decimal]39288
$operatingLeaseJuly = [decimal]2455
$financeLeaseJuly = [decimal]633
$basicCoverAugust = [decimal]823
$basicWeightedQuarter = [decimal]820
$dilutedWeightedQuarter = [decimal]821
$contentfulPrice = [decimal]1500
$finPrice = [decimal]3600
$informaticaFY26 = [decimal]399
$informaticaH1 = [decimal]900
$informaticaQ2 = [decimal]456
$revenueQ2 = [decimal]11345
$priorRevenueQ2 = [decimal]10236
$serviceOfferings = [ordered]@{
    'Sales' = @(9028, 8322)
    'Service' = @(9818, 9054)
    'Platform, Slack and Other' = @(8882, 7247)
    'Marketing and Commerce' = @(5428, 5281)
    'Integration and Analytics' = @(6232, 5775)
}
$informaticaPlatformFY26 = [decimal]388
$subscriptionCosts = @(6796, 6198, 3974, 3256)
$professionalCosts = @(2474, 2445, 1245, 1251)
# A two-period discount test also verifies that the arithmetic stays decimal.
$factor = [decimal]1
for ($period = 0; $period -lt 2; $period++) {
    $factor *= [decimal]1.10
}
if (([decimal]121 / $factor) -ne [decimal]100) {
    throw 'Known calculation failed: 121 discounted twice at 10% should equal 100.'
}
'Known calculation passed: 121 / (1.10 * 1.10) = 100.'

$values = [ordered]@{}
foreach ($period in $periods.Keys) {
    if ($periods[$period].Count -ne $metrics.Count) {
        throw "Incorrect number of inputs in $period."
    }
    $values[$period] = [ordered]@{}
    for ($index = 0; $index -lt $metrics.Count; $index++) {
        $values[$period][$metrics[$index]] = [decimal]$periods[$period][$index]
    }
}

$values['TTM'] = [ordered]@{}
foreach ($metric in $metrics) {
    $values['TTM'][$metric] = $values['FY26'][$metric] + $values['H1FY27'][$metric] - $values['H1FY26'][$metric]
}
$values['TTM']['DebtCarryingValueAtPeriodEnd'] = $carryingDebtJuly

foreach ($period in $values.Keys) {
    $v = $values[$period]
    if (($v.Revenue -ne ($v.SubscriptionSupport + $v.ProfessionalServicesOther)) -or
        ($v.NetIncome -ne ($v.PretaxIncome - $v.IncomeTaxProvision))) {
        throw "Income statement check failed in $period."
    }
    $v['OperatingWorkingCapitalInvestment'] = -($v.ReceivablesCashFlow + $v.OtherAssetsCashFlow +
        $v.PayablesOtherLiabilitiesCashFlow + $v.UnearnedRevenueCashFlow)
    $v['WorkingCapitalInvestmentExcludingOtherAssets'] = -($v.ReceivablesCashFlow +
        $v.PayablesOtherLiabilitiesCashFlow + $v.UnearnedRevenueCashFlow)
    $v['NetCapitalizedContractCosts'] = $v.CapitalizedContractCosts - $v.ContractCostAmortization
    $v['WorkingCapitalAndNetContractCostInvestment'] = $v.OperatingWorkingCapitalInvestment + $v.NetCapitalizedContractCosts
    $v['NetStrategicInvestmentPurchases'] = $v.StrategicInvestmentsBought - $v.StrategicInvestmentsSold
    $v['OperatingCashFlowLessCashCapex'] = $v.OperatingCashFlow - $v.CashCapex
    $v['OperatingMarginPct'] = [decimal]::Round(100 * $v.OperatingIncome / $v.Revenue, 2)
    $v['EffectiveTaxPct'] = [decimal]::Round(100 * $v.IncomeTaxProvision / $v.PretaxIncome, 2)
}
foreach ($metric in $values['TTM'].Keys) {
    [pscustomobject]@{
        Line = $metric
        TTM = $values['TTM'][$metric]
        FY26 = $values['FY26'][$metric]
        FY25 = $values['FY25'][$metric]
        FY24 = $values['FY24'][$metric]
        H1FY27 = $values['H1FY27'][$metric]
        H1FY26 = $values['H1FY26'][$metric]
    }
}
'Growth and gross margin checks'
foreach ($offering in $serviceOfferings.Keys) {
    $current = [decimal]$serviceOfferings[$offering][0]
    $prior = [decimal]$serviceOfferings[$offering][1]
    [pscustomobject]@{
        Offering = $offering
        FY26 = $current
        FY25 = $prior
        GrowthPct = [decimal]::Round(100 * ($current / $prior - 1), 2)
    }
}
[pscustomobject]@{
    FY26RevenueGrowthExInformaticaPct = [decimal]::Round(100 * (($values['FY26'].Revenue - $informaticaFY26) / $values['FY25'].Revenue - 1), 2)
    H1FY27RevenueGrowthExInformaticaPct = [decimal]::Round(100 * (($values['H1FY27'].Revenue - $informaticaH1) / $values['H1FY26'].Revenue - 1), 2)
    Q2FY27RevenueGrowthExInformaticaPct = [decimal]::Round(100 * (($revenueQ2 - $informaticaQ2) / $priorRevenueQ2 - 1), 2)
    FY26PlatformGrowthExInformaticaPct = [decimal]::Round(100 * (([decimal]$serviceOfferings['Platform, Slack and Other'][0] - $informaticaPlatformFY26) / [decimal]$serviceOfferings['Platform, Slack and Other'][1] - 1), 2)
    FY26SubscriptionGrossMarginPct = [decimal]::Round(100 * (1 - [decimal]$subscriptionCosts[0] / $values['FY26'].SubscriptionSupport), 2)
    TTMSubscriptionGrossMarginPct = [decimal]::Round(100 * (1 - [decimal]($subscriptionCosts[0] + $subscriptionCosts[2] - $subscriptionCosts[3]) / $values['TTM'].SubscriptionSupport), 2)
    FY26ProfessionalServicesGrossProfit = $values['FY26'].ProfessionalServicesOther - [decimal]$professionalCosts[0]
    TTMProfessionalServicesGrossProfit = $values['TTM'].ProfessionalServicesOther - [decimal]($professionalCosts[0] + $professionalCosts[2] - $professionalCosts[3])
}
'Debt, liquidity and last verified share count'
$principal = [decimal]0
$annualInterest = [decimal]0
foreach ($tranche in $debt) {
    $principal += [decimal]$tranche[1]
    $annualInterest += [decimal]$tranche[1] * [decimal]$tranche[2] / 100
}
if ($principal -ne [decimal]39500) {
    throw 'Debt schedule does not match the filed principal total.'
}
$cashAndMarketable = $cashJuly + $marketableJuly
[pscustomobject]@{
    JulyDebtPrincipal = $principal
    JulyDebtCarryingValue = $carryingDebtJuly
    JulyAnnualInterestAtFiledCouponRates = $annualInterest
    JulyCashAndMarketable = $cashAndMarketable
    JulyDebtPrincipalLessCashAndMarketable = $principal - $cashAndMarketable
    JulyDebtCarryingValueLessCashAndMarketable = $carryingDebtJuly - $cashAndMarketable
    JulyOperatingLeaseLiabilities = $operatingLeaseJuly
    JulyFinanceLeaseLiabilities = $financeLeaseJuly
    JulyStrategicInvestmentsCarryingValue = $strategicJuly
    AugustBasicPlusJulyQuarterIncrementalDilution = $basicCoverAugust + $dilutedWeightedQuarter - $basicWeightedQuarter
    DisclosedConsiderationForPostJulyClosedDeals = $contentfulPrice + $finPrice
    JulyCashAndMarketableLessDisclosedConsiderationOnly = $cashAndMarketable - $contentfulPrice - $finPrice
}


