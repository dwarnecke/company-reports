# Quantinuum (QNT) research-stage baseline calculations.
# Units are USD millions except shares, ratios and per-share amounts.
# Source inputs: Quantinuum 2026 Q3 Form 10-Q and 2026 IPO prospectus.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known check required by the common valuation policy.
$check = [decimal]1.20 + [decimal]2.30
if ($check -ne [decimal]3.50) { throw 'Decimal arithmetic check failed.' }

# Income statement and cash-flow inputs.
$fy2025Revenue = [decimal]30.931
$m9_2025Revenue = [decimal]23.908
$m9_2026Revenue = [decimal]22.285
$fy2025OperatingIncome = [decimal]-199.295
$m9_2025OperatingIncome = [decimal]-133.841
$m9_2026OperatingIncome = [decimal]-764.992
$fy2025NetIncome = [decimal]-192.561
$m9_2025NetIncome = [decimal]-139.442
$m9_2026NetIncome = [decimal]-850.964
$fy2025DA = [decimal]29.775
$m9_2025DA = [decimal]22.442
$m9_2026DA = [decimal]27.868
$fy2025Capex = [decimal]65.077
$m9_2025Capex = [decimal]61.021
$m9_2026Capex = [decimal]64.705
$fy2025SBC = [decimal]0.000
$m9_2025SBC = [decimal]0.000
$m9_2026SBC = [decimal]484.699
$fy2025OtherReinvestment = [decimal]69.952 # Perpetual licensed technology: $10m cash + $59.952m noncash.
$m9_2025OtherReinvestment = [decimal]0.000
$m9_2026OtherReinvestment = [decimal]0.000
$fy2025CostOfRevenue = [decimal]4.730
$m9_2025CostOfRevenue = [decimal]3.728
$m9_2026CostOfRevenue = [decimal]14.618
$fy2025ResearchAndDevelopment = [decimal]165.421
$m9_2025ResearchAndDevelopment = [decimal]117.822
$m9_2026ResearchAndDevelopment = [decimal]519.433
$fy2025OperatingCashFlow = [decimal]-160.273
$m9_2025OperatingCashFlow = [decimal]-96.859
$m9_2026OperatingCashFlow = [decimal]-229.912

# Clearly identified non-recurring accounting/settlement items in the TTM.
$ipoTriggeredCumulativeSBC = [decimal]431.700 # $103.8m 2023 Plan + $327.9m 2026 Plan.
$warrantFairValueLoss = [decimal]111.815
$serviceProviderSettlementAccrual = [decimal]8.200

# September 30, 2026 liquidity and debt-like obligations.
$cash = [decimal]1936.114
$fundedDebt = [decimal]0.000
$licensePayableCurrent = [decimal]4.607
$licensePayableNonCurrent = [decimal]55.345
$licenseAccruedInterest = [decimal]3.974
$operatingLeaseLiabilities = [decimal]31.995

# Commercial activity inputs.
$rpoAt20260930 = [decimal]149.400
$rpoNextTwelveMonthPercentage = [decimal]0.469
$m9_2026CloudResearchSupportRevenue = [decimal]22.102
$m9_2025CloudResearchSupportRevenue = [decimal]7.712

# Cash-flow-statement changes in operating assets and liabilities. A positive
# cash-flow sum is a release of working capital; "investment" below reverses it.
$fy2025WorkingCapitalCashFlow =
    [decimal]-0.258 + [decimal]-0.098 + [decimal]-6.762 + [decimal]5.773 +
    [decimal]-1.161 + [decimal]-5.431 + [decimal]1.155 + [decimal]0.000 +
    [decimal]11.746 + [decimal]0.585
$fy2024WorkingCapitalCashFlow =
    [decimal]-3.773 + [decimal]-0.469 + [decimal]-9.306 + [decimal]0.000 +
    [decimal]-0.399 + [decimal]-5.140 + [decimal]-0.002 + [decimal]-0.086 +
    [decimal]0.631 + [decimal]0.000
$m9_2026WorkingCapitalCashFlow =
    [decimal]1.804 + [decimal]0.224 + [decimal]-20.836 + [decimal]4.330 +
    [decimal]-16.100 + [decimal]4.864 + [decimal]-1.126 + [decimal]12.481 +
    [decimal]-0.253
$m9_2025WorkingCapitalCashFlow =
    [decimal]1.769 + [decimal]0.424 + [decimal]-1.064 + [decimal]4.330 +
    [decimal]0.926 + [decimal]5.718 + [decimal]0.076 + [decimal]7.052 +
    [decimal]0.084

# Current economic-equivalent and potential dilution inputs.
$classAAt20261109 = [decimal]45555575
$classBPairedUnitsAt20261109 = [decimal]220260482
$unvestedRSUsAt20260930 = [decimal]5774180 # 5,584,728 (2026 plan) + 189,452 (2023 plan).
$optionsAt20260930 = [decimal]122791
$optionStrike = [decimal]60.00

function Get-TTM([decimal]$fiscalYear, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $fiscalYear + $currentNineMonths - $priorNineMonths
}

$ttmRevenue = Get-TTM $fy2025Revenue $m9_2026Revenue $m9_2025Revenue
$ttmOperatingIncome = Get-TTM $fy2025OperatingIncome $m9_2026OperatingIncome $m9_2025OperatingIncome
$ttmNetIncome = Get-TTM $fy2025NetIncome $m9_2026NetIncome $m9_2025NetIncome
$ttmDA = Get-TTM $fy2025DA $m9_2026DA $m9_2025DA
$ttmCapex = Get-TTM $fy2025Capex $m9_2026Capex $m9_2025Capex
$ttmSBC = Get-TTM $fy2025SBC $m9_2026SBC $m9_2025SBC
$ttmOtherReinvestment = Get-TTM $fy2025OtherReinvestment $m9_2026OtherReinvestment $m9_2025OtherReinvestment
$ttmCostOfRevenue = Get-TTM $fy2025CostOfRevenue $m9_2026CostOfRevenue $m9_2025CostOfRevenue
$ttmGrossProfit = $ttmRevenue - $ttmCostOfRevenue
$ttmGrossMargin = $ttmGrossProfit / $ttmRevenue
$ttmResearchAndDevelopment = Get-TTM $fy2025ResearchAndDevelopment $m9_2026ResearchAndDevelopment $m9_2025ResearchAndDevelopment
$ttmOperatingCashFlow = Get-TTM $fy2025OperatingCashFlow $m9_2026OperatingCashFlow $m9_2025OperatingCashFlow
$ttmFreeCashFlowBeforeOtherReinvestment = $ttmOperatingCashFlow - $ttmCapex
$operatingLossExcludingIpoCumulativeSBC = $ttmOperatingIncome + $ipoTriggeredCumulativeSBC
$netLossExcludingIpoCumulativeSBCAndWarrant = $ttmNetIncome + $ipoTriggeredCumulativeSBC + $warrantFairValueLoss
$operatingLossExcludingIpoCumulativeSBCAndSettlement = $ttmOperatingIncome + $ipoTriggeredCumulativeSBC + $serviceProviderSettlementAccrual
$netCashAfterDebtLikeObligations = $cash - $fundedDebt - $licensePayableCurrent - $licensePayableNonCurrent - $licenseAccruedInterest - $operatingLeaseLiabilities
$rpoExpectedNextTwelveMonths = $rpoAt20260930 * $rpoNextTwelveMonthPercentage
$m9TotalRevenueGrowth = ($m9_2026Revenue / $m9_2025Revenue) - [decimal]1.0
$m9CloudResearchSupportGrowth = ($m9_2026CloudResearchSupportRevenue / $m9_2025CloudResearchSupportRevenue) - [decimal]1.0
$fy2025WorkingCapitalInvestment = -$fy2025WorkingCapitalCashFlow
$fy2024WorkingCapitalInvestment = -$fy2024WorkingCapitalCashFlow
$m9_2026WorkingCapitalInvestment = -$m9_2026WorkingCapitalCashFlow
$m9_2025WorkingCapitalInvestment = -$m9_2025WorkingCapitalCashFlow
$ttmWorkingCapitalInvestment = Get-TTM $fy2025WorkingCapitalInvestment $m9_2026WorkingCapitalInvestment $m9_2025WorkingCapitalInvestment
$currentEconomicUnits = $classAAt20261109 + $classBPairedUnitsAt20261109
$potentialUnitsBeforeOptionTreasuryMethod = $currentEconomicUnits + $unvestedRSUsAt20260930 + $optionsAt20260930
$potentialDilutionBeforeOptionTreasuryMethod = ($potentialUnitsBeforeOptionTreasuryMethod / $currentEconomicUnits) - [decimal]1.0

Write-Output ('Decimal check: {0:N2}' -f $check)
Write-Output ('TTM revenue: ${0:N3}m' -f $ttmRevenue)
Write-Output ('TTM operating income: ${0:N3}m' -f $ttmOperatingIncome)
Write-Output ('TTM net income: ${0:N3}m' -f $ttmNetIncome)
Write-Output ('TTM D&A: ${0:N3}m' -f $ttmDA)
Write-Output ('TTM capex: ${0:N3}m' -f $ttmCapex)
Write-Output ('TTM working-capital investment: ${0:N3}m' -f $ttmWorkingCapitalInvestment)
Write-Output ('TTM SBC: ${0:N3}m' -f $ttmSBC)
Write-Output ('TTM other reinvestment: ${0:N3}m' -f $ttmOtherReinvestment)
Write-Output ('TTM gross profit: ${0:N3}m; gross margin: {1:P1}' -f $ttmGrossProfit, $ttmGrossMargin)
Write-Output ('TTM R&D as reported: ${0:N3}m' -f $ttmResearchAndDevelopment)
Write-Output ('TTM operating cash flow: ${0:N3}m' -f $ttmOperatingCashFlow)
Write-Output ('TTM free cash flow before other reinvestment: ${0:N3}m' -f $ttmFreeCashFlowBeforeOtherReinvestment)
Write-Output ('TTM operating loss excluding $431.7m IPO-triggered cumulative SBC: ${0:N3}m' -f $operatingLossExcludingIpoCumulativeSBC)
Write-Output ('TTM net loss excluding IPO-triggered cumulative SBC and warrant fair-value loss: ${0:N3}m' -f $netLossExcludingIpoCumulativeSBCAndWarrant)
Write-Output ('TTM operating loss also excluding $8.2m settlement accrual: ${0:N3}m' -f $operatingLossExcludingIpoCumulativeSBCAndSettlement)
Write-Output ('Cash less funded debt, license payable and operating leases: ${0:N3}m' -f $netCashAfterDebtLikeObligations)
Write-Output ('RPO expected in next 12 months under management timing estimate: ${0:N3}m' -f $rpoExpectedNextTwelveMonths)
Write-Output ('Nine-month total revenue growth: {0:P1}' -f $m9TotalRevenueGrowth)
Write-Output ('Nine-month cloud/research/support revenue growth: {0:P1}' -f $m9CloudResearchSupportGrowth)
Write-Output ('FY2025 working-capital investment: ${0:N3}m' -f $fy2025WorkingCapitalInvestment)
Write-Output ('FY2024 working-capital investment: ${0:N3}m' -f $fy2024WorkingCapitalInvestment)
Write-Output ('Current Class A-equivalent economic units: {0:N0}' -f $currentEconomicUnits)
Write-Output ('Potential units before option treasury-stock adjustment: {0:N0}' -f $potentialUnitsBeforeOptionTreasuryMethod)
Write-Output ('Potential dilution before option treasury-stock adjustment: {0:P2}' -f $potentialDilutionBeforeOptionTreasuryMethod)
Write-Output ('Options: {0:N0} at ${1:N2} strike; treasury-stock dilution depends on assumed share value.' -f $optionsAt20260930, $optionStrike)
