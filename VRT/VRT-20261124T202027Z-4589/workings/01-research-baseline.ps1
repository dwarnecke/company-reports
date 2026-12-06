$ErrorActionPreference = 'Stop'

# Vertiv research-stage baseline. All monetary inputs are USD millions.
# Fiscal-year inputs: Vertiv 2025 Form 10-K.
# Interim inputs: Vertiv Q3 2026 Form 10-Q.

[decimal]$fy25Revenue = 10229.9
[decimal]$fy25ProductRevenue = 8390.6
[decimal]$fy25ServiceRevenue = 1839.3
[decimal]$fy25ProductCostOfSales = 5447.2
[decimal]$fy25ServiceCostOfSales = 1067.5
[decimal]$fy25OperatingIncome = 1829.7
[decimal]$fy25NetIncome = 1332.8
[decimal]$fy25Depreciation = 97.1
[decimal]$fy25Amortization = 211.5
[decimal]$fy25Capex = 220.0
[decimal]$fy25WorkingCapitalCashSource = 339.3
[decimal]$fy25Sbc = 45.9
[decimal]$fy25Acquisitions = 1184.8
[decimal]$fy25CapitalizedSoftware = 6.4
[decimal]$fy25EngineeringResearchDevelopment = 441.7
[decimal]$fy25CashFromOperations = 2113.8

[decimal]$fy24Revenue = 8011.8
[decimal]$fy24OperatingIncome = 1367.4
[decimal]$fy24NetIncome = 495.8
[decimal]$fy24Depreciation = 81.6
[decimal]$fy24Amortization = 195.4
[decimal]$fy24Capex = 167.0
[decimal]$fy24WorkingCapitalCashSource = 114.1
[decimal]$fy24Sbc = 34.6
[decimal]$fy24Acquisitions = 17.6
[decimal]$fy24CapitalizedSoftware = 17.1
[decimal]$fy24EngineeringResearchDevelopment = 367.6

[decimal]$fy23Revenue = 6863.2
[decimal]$fy23OperatingIncome = 872.2
[decimal]$fy23NetIncome = 460.2
[decimal]$fy23Depreciation = 74.3
[decimal]$fy23Amortization = 196.7
[decimal]$fy23Capex = 127.9
[decimal]$fy23WorkingCapitalCashSource = 66.7
[decimal]$fy23Sbc = 25.0
[decimal]$fy23Acquisitions = 28.8
[decimal]$fy23CapitalizedSoftware = 6.7
[decimal]$fy23EngineeringResearchDevelopment = 303.5

[decimal]$nineMonth26Revenue = 10236.6
[decimal]$nineMonth25Revenue = 7349.9
[decimal]$nineMonth26ProductRevenue = 8419.6
[decimal]$nineMonth25ProductRevenue = 6030.1
[decimal]$nineMonth26ServiceRevenue = 1817.0
[decimal]$nineMonth25ServiceRevenue = 1319.8
[decimal]$nineMonth26ProductCostOfSales = 5307.7
[decimal]$nineMonth25ProductCostOfSales = 3980.8
[decimal]$nineMonth26ServiceCostOfSales = 1050.9
[decimal]$nineMonth25ServiceCostOfSales = 775.3
[decimal]$nineMonth26OperatingIncome = 2061.8
[decimal]$nineMonth25OperatingIncome = 1249.8
[decimal]$nineMonth26NetIncome = 1652.4
[decimal]$nineMonth25NetIncome = 887.2
[decimal]$nineMonth26DepreciationAmortization = 331.4
[decimal]$nineMonth25DepreciationAmortization = 220.3
[decimal]$nineMonth26Capex = 425.0
[decimal]$nineMonth25Capex = 126.7
[decimal]$nineMonth26WorkingCapitalCashSource = 540.5
[decimal]$nineMonth25WorkingCapitalCashSource = -166.7
[decimal]$nineMonth26Sbc = 50.5
[decimal]$nineMonth25Sbc = 38.7
[decimal]$nineMonth26Acquisitions = 278.1
[decimal]$nineMonth25Acquisitions = 195.7
[decimal]$nineMonth26CapitalizedSoftware = 5.3
[decimal]$nineMonth25CapitalizedSoftware = 4.7
[decimal]$nineMonth26EngineeringResearchDevelopment = 416.6
[decimal]$nineMonth25EngineeringResearchDevelopment = 320.0
[decimal]$nineMonth26CashFromOperations = 2660.6
[decimal]$nineMonth25CashFromOperations = 1108.9

[decimal]$fy25AdjustedOperatingIncome = 2089.7
[decimal]$nineMonth26AdjustedOperatingIncome = 2377.5
[decimal]$nineMonth25AdjustedOperatingIncome = 1421.6
[decimal]$fy25AdjustedNetIncome = 1640.2
[decimal]$nineMonth26AdjustedNetIncome = 1925.8
[decimal]$nineMonth25AdjustedNetIncome = 1106.4

[decimal]$ttmContingentConsiderationAdjustment = 101.0
[decimal]$ttmRestructuringAdjustment = 14.9
[decimal]$ttmMergerAcquisitionAdjustment = 12.1

[decimal]$cash = 3512.9
[decimal]$shortTermInvestments = 198.8
[decimal]$notes2028 = 850.0
[decimal]$notes2036 = 600.0
[decimal]$notes2046 = 500.0
[decimal]$notes2056 = 500.0
[decimal]$notes2066 = 500.0
[decimal]$otherNotes = 5.2
[decimal]$uigUpfrontCashPaidAfterQuarterEnd = 1450.0

# Known-calculation check before company calculations.
[decimal]$knownCalculation = [decimal]1 + [decimal]2
if ($knownCalculation -ne [decimal]3) {
    throw 'Decimal arithmetic check failed.'
}

function Get-TtmValue {
    param(
        [decimal]$FiscalYear,
        [decimal]$CurrentInterim,
        [decimal]$PriorInterim
    )
    return $FiscalYear + $CurrentInterim - $PriorInterim
}

[decimal]$fy25Da = $fy25Depreciation + $fy25Amortization
[decimal]$fy24Da = $fy24Depreciation + $fy24Amortization
[decimal]$fy23Da = $fy23Depreciation + $fy23Amortization

[decimal]$ttmRevenue = Get-TtmValue $fy25Revenue $nineMonth26Revenue $nineMonth25Revenue
[decimal]$ttmProductRevenue = Get-TtmValue $fy25ProductRevenue $nineMonth26ProductRevenue $nineMonth25ProductRevenue
[decimal]$ttmServiceRevenue = Get-TtmValue $fy25ServiceRevenue $nineMonth26ServiceRevenue $nineMonth25ServiceRevenue
[decimal]$ttmProductCostOfSales = Get-TtmValue $fy25ProductCostOfSales $nineMonth26ProductCostOfSales $nineMonth25ProductCostOfSales
[decimal]$ttmServiceCostOfSales = Get-TtmValue $fy25ServiceCostOfSales $nineMonth26ServiceCostOfSales $nineMonth25ServiceCostOfSales
[decimal]$ttmOperatingIncome = Get-TtmValue $fy25OperatingIncome $nineMonth26OperatingIncome $nineMonth25OperatingIncome
[decimal]$ttmNetIncome = Get-TtmValue $fy25NetIncome $nineMonth26NetIncome $nineMonth25NetIncome
[decimal]$ttmDa = Get-TtmValue $fy25Da $nineMonth26DepreciationAmortization $nineMonth25DepreciationAmortization
[decimal]$ttmCapex = Get-TtmValue $fy25Capex $nineMonth26Capex $nineMonth25Capex
[decimal]$ttmWorkingCapitalCashSource = Get-TtmValue $fy25WorkingCapitalCashSource $nineMonth26WorkingCapitalCashSource $nineMonth25WorkingCapitalCashSource
[decimal]$ttmWorkingCapitalInvestment = -$ttmWorkingCapitalCashSource
[decimal]$ttmSbc = Get-TtmValue $fy25Sbc $nineMonth26Sbc $nineMonth25Sbc
[decimal]$ttmAcquisitions = Get-TtmValue $fy25Acquisitions $nineMonth26Acquisitions $nineMonth25Acquisitions
[decimal]$ttmCapitalizedSoftware = Get-TtmValue $fy25CapitalizedSoftware $nineMonth26CapitalizedSoftware $nineMonth25CapitalizedSoftware
[decimal]$ttmEngineeringResearchDevelopment = Get-TtmValue $fy25EngineeringResearchDevelopment $nineMonth26EngineeringResearchDevelopment $nineMonth25EngineeringResearchDevelopment
[decimal]$ttmCashFromOperations = Get-TtmValue $fy25CashFromOperations $nineMonth26CashFromOperations $nineMonth25CashFromOperations
[decimal]$ttmFreeCashFlowBeforeAcquisitions = $ttmCashFromOperations - $ttmCapex - $ttmCapitalizedSoftware

[decimal]$ttmCompanyAdjustedOperatingIncome = Get-TtmValue $fy25AdjustedOperatingIncome $nineMonth26AdjustedOperatingIncome $nineMonth25AdjustedOperatingIncome
[decimal]$ttmCompanyAdjustedNetIncome = Get-TtmValue $fy25AdjustedNetIncome $nineMonth26AdjustedNetIncome $nineMonth25AdjustedNetIncome
[decimal]$ttmAnalystNormalizedOperatingIncomeRetainingRestructuring = $ttmOperatingIncome + $ttmContingentConsiderationAdjustment + $ttmMergerAcquisitionAdjustment
[decimal]$ttmBroadNormalizedOperatingIncome = $ttmAnalystNormalizedOperatingIncomeRetainingRestructuring + $ttmRestructuringAdjustment

[decimal]$grossDebtPrincipal = $notes2028 + $notes2036 + $notes2046 + $notes2056 + $notes2066 + $otherNotes
[decimal]$reportedNetDebt = $grossDebtPrincipal - $cash - $shortTermInvestments
[decimal]$proFormaNetDebtBeforeFourthQuarterCashFlows = $reportedNetDebt + $uigUpfrontCashPaidAfterQuarterEnd

[decimal]$ttmOperatingMarginPercent = ($ttmOperatingIncome / $ttmRevenue) * [decimal]100
[decimal]$ttmCompanyAdjustedOperatingMarginPercent = ($ttmCompanyAdjustedOperatingIncome / $ttmRevenue) * [decimal]100
[decimal]$fy25ProductGrossMarginPercent = (($fy25ProductRevenue - $fy25ProductCostOfSales) / $fy25ProductRevenue) * [decimal]100
[decimal]$fy25ServiceGrossMarginPercent = (($fy25ServiceRevenue - $fy25ServiceCostOfSales) / $fy25ServiceRevenue) * [decimal]100
[decimal]$ttmProductGrossMarginPercent = (($ttmProductRevenue - $ttmProductCostOfSales) / $ttmProductRevenue) * [decimal]100
[decimal]$ttmServiceGrossMarginPercent = (($ttmServiceRevenue - $ttmServiceCostOfSales) / $ttmServiceRevenue) * [decimal]100

Write-Output "Known decimal check (1 + 2): $knownCalculation"
Write-Output 'TTM bridge formula: FY2025 + nine months 2026 - nine months 2025'
Write-Output ('TTM revenue: {0:N1}' -f $ttmRevenue)
Write-Output ('TTM product revenue: {0:N1}' -f $ttmProductRevenue)
Write-Output ('TTM service revenue: {0:N1}' -f $ttmServiceRevenue)
Write-Output ('TTM operating income: {0:N1}' -f $ttmOperatingIncome)
Write-Output ('TTM net income: {0:N1}' -f $ttmNetIncome)
Write-Output ('TTM D&A: {0:N1}' -f $ttmDa)
Write-Output ('TTM capex: {0:N1}' -f $ttmCapex)
Write-Output ('TTM working-capital cash source: {0:N1}' -f $ttmWorkingCapitalCashSource)
Write-Output ('TTM working-capital investment (negative means a cash source): {0:N1}' -f $ttmWorkingCapitalInvestment)
Write-Output ('TTM SBC: {0:N1}' -f $ttmSbc)
Write-Output ('TTM acquisition cash paid, net of cash acquired: {0:N1}' -f $ttmAcquisitions)
Write-Output ('TTM capitalized software: {0:N1}' -f $ttmCapitalizedSoftware)
Write-Output ('TTM expensed engineering/R&D: {0:N1}' -f $ttmEngineeringResearchDevelopment)
Write-Output ('TTM cash from operations: {0:N1}' -f $ttmCashFromOperations)
Write-Output ('TTM FCF before acquisitions: {0:N1}' -f $ttmFreeCashFlowBeforeAcquisitions)
Write-Output ('TTM GAAP operating margin: {0:N2}%' -f $ttmOperatingMarginPercent)
Write-Output ('FY2025 product gross margin: {0:N2}%' -f $fy25ProductGrossMarginPercent)
Write-Output ('FY2025 service gross margin: {0:N2}%' -f $fy25ServiceGrossMarginPercent)
Write-Output ('TTM product gross margin: {0:N2}%' -f $ttmProductGrossMarginPercent)
Write-Output ('TTM service gross margin: {0:N2}%' -f $ttmServiceGrossMarginPercent)
Write-Output ('TTM company-adjusted operating income: {0:N1}' -f $ttmCompanyAdjustedOperatingIncome)
Write-Output ('TTM company-adjusted net income: {0:N1}' -f $ttmCompanyAdjustedNetIncome)
Write-Output ('TTM company-adjusted operating margin: {0:N2}%' -f $ttmCompanyAdjustedOperatingMarginPercent)
Write-Output ('TTM analyst-normalized operating income (amortization and restructuring retained): {0:N1}' -f $ttmAnalystNormalizedOperatingIncomeRetainingRestructuring)
Write-Output ('TTM broad-normalized operating income (amortization retained; restructuring excluded): {0:N1}' -f $ttmBroadNormalizedOperatingIncome)
Write-Output ('Gross debt principal at 2026-09-30: {0:N1}' -f $grossDebtPrincipal)
Write-Output ('Reported net debt/(cash) at 2026-09-30: {0:N1}' -f $reportedNetDebt)
Write-Output ('Pro forma net debt after UIG upfront cash, before Q4 cash flows/other closing items: {0:N1}' -f $proFormaNetDebtBeforeFourthQuarterCashFlows)
