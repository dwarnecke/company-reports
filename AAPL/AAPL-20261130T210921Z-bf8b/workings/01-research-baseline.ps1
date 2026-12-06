$ErrorActionPreference = 'Stop'

# Inputs are in USD millions unless otherwise noted. See Apple Forms 10-K,
# FY2026 statements and Notes 8, 9, 10 and 14, and FY2023 statements.
# Period order is FY2026, FY2025, FY2024, FY2023, FY2022.
$years = 2026, 2025, 2024, 2023, 2022
[decimal[]]$revenue = 478834, 416161, 391035, 383285, 394328
[decimal[]]$operatingIncome = 158063, 133050, 123216, 114301, 119437
[decimal[]]$netIncome = 132175, 112010, 93736, 96995, 99803
[decimal[]]$pretaxIncome = 159237, 132729, 123485, 113736, 119103
[decimal[]]$taxProvision = 27062, 20719, 29749, 16741, 19300
[decimal[]]$cashTaxes = 34588, 43369, 26102, 18679, 19573
[decimal[]]$da = 13423, 11698, 11445, 11519, 11104
[decimal[]]$sbc = 13789, 12863, 11688, 10833, 9038
[decimal[]]$rd = 45765, 34550, 31370, 29915, 26251
[decimal[]]$cfo = 145097, 111482, 118254, 110543, 122151
[decimal[]]$cashCapex = 9041, 12715, 9447, 10959, 10708
[decimal[]]$otherInvestingOutflow = 2389, 1480, 1308, 1337, 2086
[decimal[]]$annualWeightedDilutedMillions = 14720.306, 15004.697, 15408.095, 15812.547, 16325.819

# Cash-flow statement changes, with a positive amount denoting a source of cash.
[decimal[]]$tradeReceivables = -3994, -6682, -3788, -1688, -1823
[decimal[]]$vendorReceivables = -6716, -347, -1356, 1271, -7520
[decimal[]]$inventories = -8905, 1400, -1046, -1618, 1484
[decimal[]]$tradePayables = 12171, 902, 6020, -1889, 9448
[decimal[]]$otherOperatingAssets = -21117, -9197, -11731, -5684, -6499
[decimal[]]$otherOperatingLiabilities = 13703, -11076, 15552, 3031, 6110
[decimal[]]$otherCfoAdjustments = 568, -89, -2266, -2227, 1006

# FY2026 cover and Apple fourth-quarter supplemental financial statements.
[decimal]$latestBasicSharesMillions = 14532.182
[decimal]$q4WeightedBasicSharesMillions = 14570.195
[decimal]$q4WeightedDilutedSharesMillions = 14630.318

# Apple FY2026 10-K balance sheet and Notes 6, 9 and 10.
[decimal]$cashAndEquivalents = 36305
[decimal]$currentMarketableSecurities = 20417
[decimal]$noncurrentMarketableSecurities = 80213
[decimal]$commercialPaper = 1997
[decimal]$currentTermDebtCarryingValue = 9906
[decimal]$longTermDebtCarryingValue = 68208
[decimal]$termDebtFairValue = 64000
[decimal]$termDebtPrincipal = 78678
[decimal[]]$termDebtMaturities = 9991, 9300, 5175, 4956, 3750, 45506
[decimal]$financeLeaseLiability = 1456
[decimal]$grossLicensedIntangibles2026 = 29582
[decimal]$grossLicensedIntangibles2025 = 16061
[decimal]$totalNetIntangibles2026 = 25700
[decimal]$totalNetIntangibles2025 = 13301
[decimal]$grossMachineryEquipmentAndSoftware2026 = 84379
[decimal]$grossMachineryEquipmentAndSoftware2025 = 83420

# Tax bridge in FY2026 Note 8 and tariff effects in Apple's Q3/Q4 releases.
[decimal]$fy24StateAidTaxCharge = 10246
[decimal]$fy25StateAidTaxBenefit = 486
[decimal]$fy25TaxValuationAllowanceCharge = 2091
[decimal]$q3Revenue = 109417
[decimal]$q4Revenue = 114477
[decimal]$q3TariffGrossMarginEffect = 0.02
[decimal]$q4TariffGrossMarginEffect = 0.01
[decimal]$q3TariffDilutedEpsEffect = 0.11
[decimal]$q4TariffDilutedEpsEffect = 0.05
[decimal]$q3WeightedDilutedSharesMillions = 14714.676

# Check a known calculation with decimal arithmetic before using the inputs.
if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$annualResults = for ($i = 0; $i -lt $years.Count; $i++) {
    $coreWorkingCapital = -($tradeReceivables[$i] + $vendorReceivables[$i] + $inventories[$i] + $tradePayables[$i])
    $broadOperatingInvestment = $coreWorkingCapital - $otherOperatingAssets[$i] - $otherOperatingLiabilities[$i]
    $reconciledCfo = $netIncome[$i] + $da[$i] + $sbc[$i] + $otherCfoAdjustments[$i] - $broadOperatingInvestment
    if ($reconciledCfo -ne $cfo[$i]) { throw "Cash-flow reconciliation failed for FY$($years[$i])." }

    [pscustomobject]@{
        FiscalYear = $years[$i]
        Revenue = $revenue[$i]
        OperatingIncome = $operatingIncome[$i]
        OperatingMarginPercent = [decimal]::Round(100 * $operatingIncome[$i] / $revenue[$i], 2)
        NetIncome = $netIncome[$i]
        EffectiveTaxRatePercent = [decimal]::Round(100 * $taxProvision[$i] / $pretaxIncome[$i], 2)
        CashTaxes = $cashTaxes[$i]
        DepreciationAndAmortization = $da[$i]
        ShareBasedCompensation = $sbc[$i]
        ExpensedResearchAndDevelopment = $rd[$i]
        CoreWorkingCapitalInvestment = $coreWorkingCapital
        BroadOperatingBalanceInvestment = $broadOperatingInvestment
        CashFromOperations = $cfo[$i]
        CashCapex = $cashCapex[$i]
        NetOtherInvestingCashOutflow = $otherInvestingOutflow[$i]
        OperatingCashLessCashCapex = $cfo[$i] - $cashCapex[$i]
        OperatingCashLessCashCapexAndOtherInvesting = $cfo[$i] - $cashCapex[$i] - $otherInvestingOutflow[$i]
        WeightedDilutedMillions = $annualWeightedDilutedMillions[$i]
    }
}
$annualResults | Format-List

$maturityTotal = [decimal]0
foreach ($maturity in $termDebtMaturities) { $maturityTotal += $maturity }
if ($maturityTotal -ne $termDebtPrincipal) { throw 'Term debt maturity schedule does not reconcile.' }

$cashAndSecurities = $cashAndEquivalents + $currentMarketableSecurities + $noncurrentMarketableSecurities
$grossDebtCarryingValue = $commercialPaper + $currentTermDebtCarryingValue + $longTermDebtCarryingValue
$q4DilutiveSharesMillions = $q4WeightedDilutedSharesMillions - $q4WeightedBasicSharesMillions
$approximatePretaxTariffRefunds = $q3Revenue * $q3TariffGrossMarginEffect + $q4Revenue * $q4TariffGrossMarginEffect
$approximateAfterTaxTariffRefunds = $q3WeightedDilutedSharesMillions * $q3TariffDilutedEpsEffect + $q4WeightedDilutedSharesMillions * $q4TariffDilutedEpsEffect

[pscustomobject]@{
    LatestReportedBasicSharesMillions = $latestBasicSharesMillions
    QuarterlyDilutiveIncrementMillions = $q4DilutiveSharesMillions
    PointInTimeDilutedSharesProxyMillions = $latestBasicSharesMillions + $q4DilutiveSharesMillions
    CashAndMarketableSecurities = $cashAndSecurities
    GrossDebtCarryingValueExcludingLeases = $grossDebtCarryingValue
    NetCashAtDebtCarryingValue = $cashAndSecurities - $grossDebtCarryingValue
    NetCashAtDebtPrincipal = $cashAndSecurities - $commercialPaper - $termDebtPrincipal
    NetCashAtTermDebtFairValue = $cashAndSecurities - $commercialPaper - $termDebtFairValue
    NetCashAtDebtCarryingValueLessFinanceLeases = $cashAndSecurities - $grossDebtCarryingValue - $financeLeaseLiability
    TermDebtMaturityTotal = $maturityTotal
    GrossLicensedIntangibleBalanceIncrease = $grossLicensedIntangibles2026 - $grossLicensedIntangibles2025
    TotalNetIntangibleBalanceIncrease = $totalNetIntangibles2026 - $totalNetIntangibles2025
    GrossMachineryEquipmentAndSoftwareBalanceIncrease = $grossMachineryEquipmentAndSoftware2026 - $grossMachineryEquipmentAndSoftware2025
    FY24NetIncomeExcludingStateAidCharge = $netIncome[2] + $fy24StateAidTaxCharge
    FY24TaxRateExcludingStateAidChargePercent = [decimal]::Round(100 * ($taxProvision[2] - $fy24StateAidTaxCharge) / $pretaxIncome[2], 2)
    FY25NetIncomeExcludingStateAidBenefit = $netIncome[1] - $fy25StateAidTaxBenefit
    FY25NetIncomeExcludingTaxAllowanceChargeAndStateAidBenefit = $netIncome[1] + $fy25TaxValuationAllowanceCharge - $fy25StateAidTaxBenefit
    FY26ApproximateQ3Q4PretaxTariffRefunds = $approximatePretaxTariffRefunds
    FY26ApproximateQ3Q4AfterTaxTariffRefunds = [decimal]::Round($approximateAfterTaxTariffRefunds, 2)
    FY26ApproximateOperatingIncomeExcludingRefunds = [decimal]::Round($operatingIncome[0] - $approximatePretaxTariffRefunds, 2)
    FY26ApproximateOperatingMarginExcludingRefundsPercent = [decimal]::Round(100 * ($operatingIncome[0] - $approximatePretaxTariffRefunds) / $revenue[0], 2)
    FY26ApproximateNetIncomeExcludingRefunds = [decimal]::Round($netIncome[0] - $approximateAfterTaxTariffRefunds, 2)
} | Format-List
