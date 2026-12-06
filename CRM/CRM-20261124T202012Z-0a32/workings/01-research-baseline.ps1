# Salesforce (CRM) research-stage baseline calculations
# Valuation date: 2026-11-24
# Currency: USD millions unless stated otherwise
# Sources: FY2026 Form 10-K (year ended 2026-01-31) and FY2027 Q2 Form 10-Q
# (six months ended 2026-07-31). Inputs are kept at the top for later stages.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# A small known calculation, required as a calculation-engine check.
[decimal]$check = [decimal]100 + [decimal]50 - [decimal]25
if ($check -ne [decimal]125) { throw "Decimal arithmetic check failed." }

# Annual income statement and cash-flow inputs.
$fy2026 = [ordered]@{
    Revenue = [decimal]41525
    OperatingIncome = [decimal]8331
    NetIncome = [decimal]7457
    DepreciationAndAmortization = [decimal]3631
    NetCashFromOperations = [decimal]14996
    Capex = [decimal]594
    StockBasedCompensation = [decimal]3509
    ResearchAndDevelopmentExpense = [decimal]5993
    Restructuring = [decimal]586
    AcquiredIntangibleAmortization = [decimal]1687
    StrategicInvestmentGain = [decimal]1017
    BusinessCombinationsNetCash = [decimal]9268
    CapitalizedContractCosts = [decimal]2811
    PurchasesOfStrategicInvestments = [decimal]1958
    AccountsReceivableCashEffect = [decimal]-2160
    PrepaidsAndOtherAssetsCashEffect = [decimal]819
    AccountsPayableAndOtherLiabilitiesCashEffect = [decimal]1014
    UnearnedRevenueCashEffect = [decimal]2924
}

$fy2025 = [ordered]@{
    Revenue = [decimal]37895
    OperatingIncome = [decimal]7205
    NetIncome = [decimal]6197
    DepreciationAndAmortization = [decimal]3477
    NetCashFromOperations = [decimal]13092
    Capex = [decimal]658
    StockBasedCompensation = [decimal]3183
    ResearchAndDevelopmentExpense = [decimal]5493
    Restructuring = [decimal]461
    AcquiredIntangibleAmortization = [decimal]1651
    StrategicInvestmentGain = [decimal]-121
    BusinessCombinationsNetCash = [decimal]2734
    CapitalizedContractCosts = [decimal]2121
    PurchasesOfStrategicInvestments = [decimal]539
    AccountsReceivableCashEffect = [decimal]-490
    PrepaidsAndOtherAssetsCashEffect = [decimal]-1495
    AccountsPayableAndOtherLiabilitiesCashEffect = [decimal]1089
    UnearnedRevenueCashEffect = [decimal]1584
}

$fy2024 = [ordered]@{
    Revenue = [decimal]34857
    OperatingIncome = [decimal]5011
    NetIncome = [decimal]4136
    DepreciationAndAmortization = [decimal]3959
    NetCashFromOperations = [decimal]10234
    Capex = [decimal]736
    StockBasedCompensation = [decimal]2787
    ResearchAndDevelopmentExpense = [decimal]4906
    Restructuring = [decimal]988
    AcquiredIntangibleAmortization = [decimal]1869
    StrategicInvestmentGain = [decimal]-277
    BusinessCombinationsNetCash = [decimal]82
    CapitalizedContractCosts = [decimal]1872
    PurchasesOfStrategicInvestments = [decimal]496
    AccountsReceivableCashEffect = [decimal]-659
    PrepaidsAndOtherAssetsCashEffect = [decimal]-843
    AccountsPayableAndOtherLiabilitiesCashEffect = [decimal]-478
    UnearnedRevenueCashEffect = [decimal]1623
}

# Interim inputs used to construct TTM = FY2026 + H1 FY2027 - H1 FY2026.
$h1fy2027 = [ordered]@{
    Revenue = [decimal]22478
    OperatingIncome = [decimal]4678
    NetIncome = [decimal]5633
    DepreciationAndAmortization = [decimal]1951
    NetCashFromOperations = [decimal]7970
    Capex = [decimal]316
    StockBasedCompensation = [decimal]1763
    ResearchAndDevelopmentExpense = [decimal]3314
    Restructuring = [decimal]174
    AcquiredIntangibleAmortization = [decimal]1083
    StrategicInvestmentGain = [decimal]3171
    BusinessCombinationsNetCash = [decimal]1504
    CapitalizedContractCosts = [decimal]1057
    PurchasesOfStrategicInvestments = [decimal]1283
    AccountsReceivableCashEffect = [decimal]8035
    PrepaidsAndOtherAssetsCashEffect = [decimal]510
    AccountsPayableAndOtherLiabilitiesCashEffect = [decimal]-1006
    UnearnedRevenueCashEffect = [decimal]-5576
}

$h1fy2026 = [ordered]@{
    Revenue = [decimal]20065
    OperatingIncome = [decimal]4274
    NetIncome = [decimal]3428
    DepreciationAndAmortization = [decimal]1660
    NetCashFromOperations = [decimal]7216
    Capex = [decimal]314
    StockBasedCompensation = [decimal]1607
    ResearchAndDevelopmentExpense = [decimal]2941
    Restructuring = [decimal]40
    AcquiredIntangibleAmortization = [decimal]775
    StrategicInvestmentGain = [decimal]-57
    BusinessCombinationsNetCash = [decimal]54
    CapitalizedContractCosts = [decimal]771
    PurchasesOfStrategicInvestments = [decimal]323
    AccountsReceivableCashEffect = [decimal]6349
    PrepaidsAndOtherAssetsCashEffect = [decimal]-513
    AccountsPayableAndOtherLiabilitiesCashEffect = [decimal]-1224
    UnearnedRevenueCashEffect = [decimal]-4188
}

function Get-Ttm([string]$line) {
    return [decimal]$fy2026[$line] + [decimal]$h1fy2027[$line] - [decimal]$h1fy2026[$line]
}

function Get-WorkingCapitalInvestment($period) {
    # Positive = cash invested/used; negative = cash released/source.
    # Excludes capitalized sales commissions (shown separately), leases, cash,
    # marketable securities, debt, tax balances and acquisition effects.
    [decimal]$cashEffect = (
        [decimal]$period.AccountsReceivableCashEffect +
        [decimal]$period.PrepaidsAndOtherAssetsCashEffect +
        [decimal]$period.AccountsPayableAndOtherLiabilitiesCashEffect +
        [decimal]$period.UnearnedRevenueCashEffect
    )
    return -$cashEffect
}

$ttm = [ordered]@{}
foreach ($line in $fy2026.Keys) {
    $ttm[$line] = Get-Ttm $line
}
$ttmWorkingCapitalInvestment = (
    Get-WorkingCapitalInvestment $fy2026
) + (
    Get-WorkingCapitalInvestment $h1fy2027
) - (
    Get-WorkingCapitalInvestment $h1fy2026
)

$fy2026WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy2026
$fy2025WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy2025
$fy2024WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy2024

[decimal]$ttmFreeCashFlow = [decimal]$ttm.NetCashFromOperations - [decimal]$ttm.Capex
[decimal]$fy2026FreeCashFlow = [decimal]$fy2026.NetCashFromOperations - [decimal]$fy2026.Capex
[decimal]$fy2025FreeCashFlow = [decimal]$fy2025.NetCashFromOperations - [decimal]$fy2025.Capex
[decimal]$fy2024FreeCashFlow = [decimal]$fy2024.NetCashFromOperations - [decimal]$fy2024.Capex

# FY2026 product economics.
[decimal]$subscriptionRevenueFY2026 = [decimal]39388
[decimal]$subscriptionCostFY2026 = [decimal]6796
[decimal]$professionalServicesRevenueFY2026 = [decimal]2137
[decimal]$professionalServicesCostFY2026 = [decimal]2474
[decimal]$totalGrossProfitFY2026 = [decimal]32255
[decimal]$subscriptionGrossMargin = ($subscriptionRevenueFY2026 - $subscriptionCostFY2026) / $subscriptionRevenueFY2026
[decimal]$professionalServicesGrossMargin = ($professionalServicesRevenueFY2026 - $professionalServicesCostFY2026) / $professionalServicesRevenueFY2026
[decimal]$totalGrossMargin = $totalGrossProfitFY2026 / [decimal]$fy2026.Revenue

# Normalization diagnostics. This is not a forecast.
[decimal]$illustrativeTaxRateOnInvestmentGains = [decimal]0.235
[decimal]$ttmStrategicGainAfterTax = [decimal]$ttm.StrategicInvestmentGain * ([decimal]1 - $illustrativeTaxRateOnInvestmentGains)
[decimal]$ttmNetIncomeExStrategicGain = [decimal]$ttm.NetIncome - $ttmStrategicGainAfterTax
[decimal]$ttmOperatingIncomeExRestructuring = [decimal]$ttm.OperatingIncome + [decimal]$ttm.Restructuring

# Latest reported balance sheet and provisional post-ASR share estimate.
[decimal]$cashAndEquivalentsJuly2026 = [decimal]8310
[decimal]$marketableSecuritiesJuly2026 = [decimal]3093
[decimal]$debtPrincipalJuly2026 = [decimal]39500
[decimal]$netDebtJuly2026 = $debtPrincipalJuly2026 - $cashAndEquivalentsJuly2026 - $marketableSecuritiesJuly2026

[decimal]$reportedBasicSharesAugust20 = [decimal]823
[decimal]$latestQuarterDilutiveIncrement = [decimal]1
[decimal]$asrCash = [decimal]25000
[decimal]$asrExpectedAveragePrice = [decimal]182
[decimal]$initialAsrSharesDelivered = [decimal]103
[decimal]$estimatedTotalAsrShares = $asrCash / $asrExpectedAveragePrice
[decimal]$estimatedFinalAsrShares = $estimatedTotalAsrShares - $initialAsrSharesDelivered
[decimal]$provisionalPostAsrDilutedShares = $reportedBasicSharesAugust20 - $estimatedFinalAsrShares + $latestQuarterDilutiveIncrement

# FY2026 product growth inputs.
$productRevenue = @(
    [pscustomobject]@{ Product = 'Agentforce Sales'; FY2026 = [decimal]9028; FY2025 = [decimal]8322 }
    [pscustomobject]@{ Product = 'Agentforce Service'; FY2026 = [decimal]9818; FY2025 = [decimal]9054 }
    [pscustomobject]@{ Product = 'Agentforce 360 Platform, Slack and Other'; FY2026 = [decimal]8882; FY2025 = [decimal]7247 }
    [pscustomobject]@{ Product = 'Agentforce Marketing and Commerce'; FY2026 = [decimal]5428; FY2025 = [decimal]5281 }
    [pscustomobject]@{ Product = 'Agentforce Integration and Analytics'; FY2026 = [decimal]6232; FY2025 = [decimal]5775 }
)

Write-Output "Decimal check: $check"
Write-Output ""
Write-Output "Baseline (USD millions; positive working-capital investment = cash use)"
$baselineLines = @('Revenue','OperatingIncome','NetIncome','DepreciationAndAmortization','NetCashFromOperations','Capex','StockBasedCompensation','ResearchAndDevelopmentExpense','BusinessCombinationsNetCash','CapitalizedContractCosts','PurchasesOfStrategicInvestments','Restructuring','AcquiredIntangibleAmortization','StrategicInvestmentGain')
foreach ($line in $baselineLines) {
    '{0,-38} TTM {1,10:N0} | FY26 {2,10:N0} | FY25 {3,10:N0} | FY24 {4,10:N0}' -f $line, [decimal]$ttm[$line], [decimal]$fy2026[$line], [decimal]$fy2025[$line], [decimal]$fy2024[$line]
}
'{0,-38} TTM {1,10:N0} | FY26 {2,10:N0} | FY25 {3,10:N0} | FY24 {4,10:N0}' -f 'WorkingCapitalInvestment', $ttmWorkingCapitalInvestment, $fy2026WorkingCapitalInvestment, $fy2025WorkingCapitalInvestment, $fy2024WorkingCapitalInvestment
'{0,-38} TTM {1,10:N0} | FY26 {2,10:N0} | FY25 {3,10:N0} | FY24 {4,10:N0}' -f 'FreeCashFlowBeforeAcquisitions', $ttmFreeCashFlow, $fy2026FreeCashFlow, $fy2025FreeCashFlow, $fy2024FreeCashFlow

Write-Output ""
Write-Output "Margins and normalization diagnostics"
'FY2026 subscription gross margin:        {0:P2}' -f $subscriptionGrossMargin
'FY2026 professional services gross margin:{0:P2}' -f $professionalServicesGrossMargin
'FY2026 total gross margin:                {0:P2}' -f $totalGrossMargin
'TTM GAAP operating margin:                {0:P2}' -f ([decimal]$ttm.OperatingIncome / [decimal]$ttm.Revenue)
'TTM op margin ex restructuring:           {0:P2}' -f ($ttmOperatingIncomeExRestructuring / [decimal]$ttm.Revenue)
'TTM strategic investment gain after tax:  {0:N0}' -f $ttmStrategicGainAfterTax
'TTM net income ex strategic gain:          {0:N0}' -f $ttmNetIncomeExStrategicGain

Write-Output ""
Write-Output "Balance sheet and provisional share count"
'Cash + marketable securities:              {0:N0}' -f ($cashAndEquivalentsJuly2026 + $marketableSecuritiesJuly2026)
'Debt principal:                            {0:N0}' -f $debtPrincipalJuly2026
'Net debt:                                  {0:N0}' -f $netDebtJuly2026
'Expected total ASR shares at $182:          {0:N2}' -f $estimatedTotalAsrShares
'Estimated additional final ASR shares:      {0:N2}' -f $estimatedFinalAsrShares
'Provisional post-ASR diluted shares:        {0:N2}' -f $provisionalPostAsrDilutedShares

Write-Output ""
Write-Output "FY2026 product revenue and growth"
foreach ($row in $productRevenue) {
    [decimal]$growth = ([decimal]$row.FY2026 / [decimal]$row.FY2025) - [decimal]1
    '{0,-48} FY26 {1,8:N0} | FY25 {2,8:N0} | growth {3,8:P2}' -f $row.Product, $row.FY2026, $row.FY2025, $growth
}
