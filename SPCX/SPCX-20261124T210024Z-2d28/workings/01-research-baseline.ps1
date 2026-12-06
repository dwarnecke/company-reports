# Space Exploration Technologies Corp. (SPCX) research-stage baseline
# All financial statement inputs are USD millions; share inputs are millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known-arithmetic control required before the substantive calculations.
[decimal]$controlLeft = 2
[decimal]$controlRight = 3
[decimal]$controlExpected = 5
[decimal]$controlActual = $controlLeft + $controlRight
if ($controlActual -ne $controlExpected) { throw 'Decimal arithmetic control failed.' }

# FY 2025 inputs.
[decimal]$fy25Revenue = 18674
[decimal]$fy25OperatingIncome = -2589
[decimal]$fy25NetIncome = -4937
[decimal]$fy25DA = 6701
[decimal]$fy25Capex = 20737
[decimal]$fy25SBC = 1947
[decimal]$fy25CFO = 6785
[decimal]$fy25WorkingCapitalCashSource = 2089
[decimal]$fy25BoughtIntangibles = 0
[decimal]$fy25CapitalizedInterest = 169
[decimal]$fy25NoncashAcquisitions = 0
[decimal]$fy25RD = 8643

# Nine months ended September 30, 2026 inputs.
[decimal]$m9_26Revenue = 27083
[decimal]$m9_26OperatingIncome = 705
[decimal]$m9_26NetIncome = -413
[decimal]$m9_26DA = 8934
[decimal]$m9_26Capex = 48069
[decimal]$m9_26SBC = 3833
[decimal]$m9_26CFO = 13097
[decimal]$m9_26WorkingCapitalCashSource = 375
[decimal]$m9_26BoughtIntangibles = 866
[decimal]$m9_26CapitalizedInterest = 20
[decimal]$m9_26NoncashAcquisitions = 42723
[decimal]$m9_26RD = 11658

# Nine months ended September 30, 2025 inputs.
[decimal]$m9_25Revenue = 13714
[decimal]$m9_25OperatingIncome = -1216
[decimal]$m9_25NetIncome = -2590
[decimal]$m9_25DA = 4784
[decimal]$m9_25Capex = 13846
[decimal]$m9_25SBC = 1044
[decimal]$m9_25CFO = 4120
[decimal]$m9_25WorkingCapitalCashSource = 455
[decimal]$m9_25BoughtIntangibles = 0
[decimal]$m9_25CapitalizedInterest = 96
[decimal]$m9_25NoncashAcquisitions = 0
[decimal]$m9_25RD = 5806

# September 30, 2026 balance-sheet and October 15, 2026 capitalization inputs.
[decimal]$cash = 51294
[decimal]$marketableSecurities = 38561
[decimal]$debtPrincipal = 38006
[decimal]$financeLeaseLiabilities = 983
[decimal]$classAOutstanding = 8246.541218
[decimal]$classBOutstanding = 5334.522491
[decimal]$unearnedRestrictedClassB = 1302.072285
[decimal]$q3IncrementalDilutiveShares = 533
[decimal]$nonContingentOptions = 508
[decimal]$nonContingentRSUs = 142
[decimal]$totalPerformanceAndMarketAwards = 1333

# Operating-metric inputs used for transparent unit derivations.
[decimal]$fy25LaunchServicesRevenue = 2576
[decimal]$fy25CustomerLaunches = 43
[decimal]$fy25ConsumerRevenue = 7208
[decimal]$fy25ConsumerMonthlyARPU = 81
[decimal]$monthsPerYear = 12
[decimal]$anthropicMonthlyFee = 1250
[decimal]$anthropicGpuCount = 325000
[decimal]$dollarsPerMillion = 1000000
[decimal]$ttmAcquisitionSBC = 1217
[decimal]$ttmRestructuring = 9
[decimal]$ttmImpairment = 9

function Get-TTM([decimal]$fiscalYear, [decimal]$currentNineMonths, [decimal]$priorNineMonths) {
    return $fiscalYear + $currentNineMonths - $priorNineMonths
}

$ttm = [ordered]@{
    Revenue = Get-TTM $fy25Revenue $m9_26Revenue $m9_25Revenue
    OperatingIncome = Get-TTM $fy25OperatingIncome $m9_26OperatingIncome $m9_25OperatingIncome
    NetIncome = Get-TTM $fy25NetIncome $m9_26NetIncome $m9_25NetIncome
    DepreciationAndAmortization = Get-TTM $fy25DA $m9_26DA $m9_25DA
    CapexPurchasesOfPropertyAndEquipment = Get-TTM $fy25Capex $m9_26Capex $m9_25Capex
    StockBasedCompensation = Get-TTM $fy25SBC $m9_26SBC $m9_25SBC
    CashFromOperations = Get-TTM $fy25CFO $m9_26CFO $m9_25CFO
    WorkingCapitalCashSource = Get-TTM $fy25WorkingCapitalCashSource $m9_26WorkingCapitalCashSource $m9_25WorkingCapitalCashSource
    WorkingCapitalInvestment = -(Get-TTM $fy25WorkingCapitalCashSource $m9_26WorkingCapitalCashSource $m9_25WorkingCapitalCashSource)
    BoughtIntangibles = Get-TTM $fy25BoughtIntangibles $m9_26BoughtIntangibles $m9_25BoughtIntangibles
    CapitalizedInterest = Get-TTM $fy25CapitalizedInterest $m9_26CapitalizedInterest $m9_25CapitalizedInterest
    NoncashAcquisitions = Get-TTM $fy25NoncashAcquisitions $m9_26NoncashAcquisitions $m9_25NoncashAcquisitions
    ResearchAndDevelopmentExpense = Get-TTM $fy25RD $m9_26RD $m9_25RD
}

[decimal]$legalSharesOutstanding = $classAOutstanding + $classBOutstanding
[decimal]$estimatedEarnedBasicShares = $legalSharesOutstanding - $unearnedRestrictedClassB
[decimal]$estimatedCurrentDilutedShares = $estimatedEarnedBasicShares + $q3IncrementalDilutiveShares
[decimal]$grossNonContingentDilutedShares = $estimatedEarnedBasicShares + $nonContingentOptions + $nonContingentRSUs
[decimal]$grossMaximumAwardShares = $grossNonContingentDilutedShares + $totalPerformanceAndMarketAwards
[decimal]$netCashAndMarketableSecurities = $cash + $marketableSecurities - $debtPrincipal - $financeLeaseLiabilities
[decimal]$ttmFreeCashFlowBeforeAcquisitions = $ttm.CashFromOperations - $ttm.CapexPurchasesOfPropertyAndEquipment
[decimal]$ttmCapexToRevenue = $ttm.CapexPurchasesOfPropertyAndEquipment / $ttm.Revenue
[decimal]$illustrativeAdjustedOperatingIncome = $ttm.OperatingIncome + $ttmAcquisitionSBC + $ttmRestructuring + $ttmImpairment
[decimal]$revenuePerCustomerLaunch = $fy25LaunchServicesRevenue / $fy25CustomerLaunches
[decimal]$impliedAverageConsumerServiceLines = $fy25ConsumerRevenue / ($fy25ConsumerMonthlyARPU * $monthsPerYear)
[decimal]$anthropicDollarsPerGpuMonth = ($anthropicMonthlyFee * $dollarsPerMillion) / $anthropicGpuCount

Write-Output ("Decimal control: {0} + {1} = {2} (expected {3})" -f $controlLeft, $controlRight, $controlActual, $controlExpected)
Write-Output 'TTM through September 30, 2026 (USD millions):'
$ttm.GetEnumerator() | ForEach-Object { Write-Output ("  {0}: {1:N0}" -f $_.Key, $_.Value) }
Write-Output ("  FreeCashFlowBeforeAcquisitions: {0:N0}" -f $ttmFreeCashFlowBeforeAcquisitions)
Write-Output ("  CapexToRevenue: {0:P1}" -f $ttmCapexToRevenue)
Write-Output ("  IllustrativeOperatingIncomeExcludingAcquisitionSBCRestructuringAndImpairment: {0:N0}" -f $illustrativeAdjustedOperatingIncome)
Write-Output 'Capitalization (millions of shares unless stated otherwise):'
Write-Output ("  LegalOutstandingAtOctober15: {0:N3}" -f $legalSharesOutstanding)
Write-Output ("  EstimatedEarnedBasic: {0:N3}" -f $estimatedEarnedBasicShares)
Write-Output ("  EstimatedCurrentTreasuryStockDiluted: {0:N3}" -f $estimatedCurrentDilutedShares)
Write-Output ("  GrossNonContingentDiluted: {0:N3}" -f $grossNonContingentDilutedShares)
Write-Output ("  GrossMaximumIncludingAllDisclosedPerformanceAwards: {0:N3}" -f $grossMaximumAwardShares)
Write-Output ("Net cash plus marketable securities (USD millions): {0:N0}" -f $netCashAndMarketableSecurities)
Write-Output 'Derived operating metrics:'
Write-Output ("  FY2025 launch-services revenue per customer launch (USD millions): {0:N1}" -f $revenuePerCustomerLaunch)
Write-Output ("  FY2025 implied average consumer service lines (millions): {0:N3}" -f $impliedAverageConsumerServiceLines)
Write-Output ("  Anthropic contracted dollars per GPU-month: {0:N2}" -f $anthropicDollarsPerGpuMonth)
