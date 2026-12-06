# CoreWeave research-stage baseline calculations.
# All financial-statement inputs are USD millions unless stated otherwise.

# Fiscal 2025 inputs
[decimal]$fy25Revenue = 5131
[decimal]$fy25OperatingIncome = -46
[decimal]$fy25NetIncome = -1167
[decimal]$fy25DepreciationAmortization = 2454
[decimal]$fy25StockCompensation = 630
[decimal]$fy25CapitalExpenditures = 10309
[decimal]$fy25CashFromOperations = 3058
[decimal]$fy25ResearchDevelopment = 352
[decimal]$fy25CashAcquisitions = 108
[decimal]$fy25OtherInvestingCashUse = 14
[decimal]$fy25AccountsReceivableChange = -2749
[decimal]$fy25PrepaidsOtherAssetsChange = -784
[decimal]$fy25AccountsPayableAccruedChange = 253
[decimal]$fy25DeferredRevenueChange = 4174
[decimal]$fy25FairValueGainLoss = 27
[decimal]$fy25NetInterestExpense = -1229

# Fiscal 2024 inputs
[decimal]$fy24Revenue = 1915
[decimal]$fy24OperatingIncome = 324
[decimal]$fy24NetIncome = -863
[decimal]$fy24DepreciationAmortization = 863
[decimal]$fy24StockCompensation = 31
[decimal]$fy24CapitalExpenditures = 8702
[decimal]$fy24CashFromOperations = 2749
[decimal]$fy24ResearchDevelopment = 56
[decimal]$fy24CashAcquisitions = 0
[decimal]$fy24OtherInvestingCashUse = 50
[decimal]$fy24AccountsReceivableChange = -280
[decimal]$fy24PrepaidsOtherAssetsChange = -514
[decimal]$fy24AccountsPayableAccruedChange = 511
[decimal]$fy24DeferredRevenueChange = 2049

# Fiscal 2023 inputs
[decimal]$fy23Revenue = 229
[decimal]$fy23OperatingIncome = -14
[decimal]$fy23NetIncome = -594
[decimal]$fy23DepreciationAmortization = 103
[decimal]$fy23StockCompensation = 15
[decimal]$fy23CapitalExpenditures = 2943
[decimal]$fy23CashFromOperations = 1833
[decimal]$fy23ResearchDevelopment = 21
[decimal]$fy23CashAcquisitions = 0
[decimal]$fy23OtherInvestingCashUse = 39
[decimal]$fy23AccountsReceivableChange = -162
[decimal]$fy23PrepaidsOtherAssetsChange = -139
[decimal]$fy23AccountsPayableAccruedChange = 27
[decimal]$fy23DeferredRevenueChange = 1986

# Nine months ended September 30, 2026 inputs
[decimal]$nine26Revenue = 8314
[decimal]$nine26OperatingIncome = 14
[decimal]$nine26NetIncome = -2075
[decimal]$nine26DepreciationAmortization = 4429
[decimal]$nine26StockCompensation = 478
[decimal]$nine26CapitalExpenditures = 23558
[decimal]$nine26CashFromOperations = 5638
[decimal]$nine26ResearchDevelopment = 375
[decimal]$nine26CashAcquisitions = 0
[decimal]$nine26OtherInvestingCashUse = 1177
[decimal]$nine26AccountsReceivableChange = -1134
[decimal]$nine26PrepaidsOtherAssetsChange = -1053
[decimal]$nine26AccountsPayableAccruedChange = 613
[decimal]$nine26DeferredRevenueChange = 3492
[decimal]$nine26FairValueGainLoss = 0
[decimal]$nine26NetInterestExpense = -2022

# Nine months ended September 30, 2025 inputs
[decimal]$nine25Revenue = 3559
[decimal]$nine25OperatingIncome = 44
[decimal]$nine25NetIncome = -715
[decimal]$nine25DepreciationAmortization = 1633
[decimal]$nine25StockCompensation = 473
[decimal]$nine25CapitalExpenditures = 6249
[decimal]$nine25CashFromOperations = 1499
[decimal]$nine25ResearchDevelopment = 243
[decimal]$nine25CashAcquisitions = 56
[decimal]$nine25OtherInvestingCashUse = 50
[decimal]$nine25AccountsReceivableChange = -1253
[decimal]$nine25PrepaidsOtherAssetsChange = -516
[decimal]$nine25AccountsPayableAccruedChange = 333
[decimal]$nine25DeferredRevenueChange = 1402
[decimal]$nine25FairValueGainLoss = 27
[decimal]$nine25NetInterestExpense = -841

# Latest balance-sheet and potential-dilution inputs
[decimal]$grossDebtPrincipal = 47505
[decimal]$cashAndEquivalents = 4122
[decimal]$marketableSecurities = 62
[decimal]$operatingLeaseLiabilities = 18697
[decimal]$financeLeaseLiabilities = 649
[decimal]$classASharesOutstanding = 465.847732
[decimal]$classBSharesOutstanding = 90.277992
[decimal]$convertibleNoteShares = 100
[decimal]$optionShares = 23
[decimal]$restrictedStockUnitsAndAwards = 31
[decimal]$warrantShares = 4
[decimal]$fy25IpoTriggeredStockCompensation = 177
[decimal]$fy25AcquisitionCosts = 29

function Get-Ttm {
    param(
        [decimal]$FullYear,
        [decimal]$CurrentNineMonths,
        [decimal]$PriorNineMonths
    )
    return $FullYear + $CurrentNineMonths - $PriorNineMonths
}

function Get-WorkingCapitalInvestment {
    param(
        [decimal]$AccountsReceivableChange,
        [decimal]$PrepaidsOtherAssetsChange,
        [decimal]$AccountsPayableAccruedChange,
        [decimal]$DeferredRevenueChange
    )
    # Positive output is a cash use; negative output is a cash source.
    [decimal]$cashFlowEffect = $AccountsReceivableChange + $PrepaidsOtherAssetsChange +
        $AccountsPayableAccruedChange + $DeferredRevenueChange
    return -$cashFlowEffect
}

# Small known check required by the research protocol.
[decimal]$knownCheck = Get-Ttm -FullYear 5 -CurrentNineMonths 8 -PriorNineMonths 3
if ($knownCheck -ne 10) {
    throw "Known TTM arithmetic check failed."
}

[decimal]$ttmRevenue = Get-Ttm $fy25Revenue $nine26Revenue $nine25Revenue
[decimal]$ttmOperatingIncome = Get-Ttm $fy25OperatingIncome $nine26OperatingIncome $nine25OperatingIncome
[decimal]$ttmNetIncome = Get-Ttm $fy25NetIncome $nine26NetIncome $nine25NetIncome
[decimal]$ttmDepreciationAmortization = Get-Ttm $fy25DepreciationAmortization $nine26DepreciationAmortization $nine25DepreciationAmortization
[decimal]$ttmStockCompensation = Get-Ttm $fy25StockCompensation $nine26StockCompensation $nine25StockCompensation
[decimal]$ttmCapitalExpenditures = Get-Ttm $fy25CapitalExpenditures $nine26CapitalExpenditures $nine25CapitalExpenditures
[decimal]$ttmCashFromOperations = Get-Ttm $fy25CashFromOperations $nine26CashFromOperations $nine25CashFromOperations
[decimal]$ttmResearchDevelopment = Get-Ttm $fy25ResearchDevelopment $nine26ResearchDevelopment $nine25ResearchDevelopment
[decimal]$ttmCashAcquisitions = Get-Ttm $fy25CashAcquisitions $nine26CashAcquisitions $nine25CashAcquisitions
[decimal]$ttmOtherInvestingCashUse = Get-Ttm $fy25OtherInvestingCashUse $nine26OtherInvestingCashUse $nine25OtherInvestingCashUse
[decimal]$ttmFairValueGainLoss = Get-Ttm $fy25FairValueGainLoss $nine26FairValueGainLoss $nine25FairValueGainLoss
[decimal]$ttmNetInterestExpense = Get-Ttm $fy25NetInterestExpense $nine26NetInterestExpense $nine25NetInterestExpense

[decimal]$fy25WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy25AccountsReceivableChange $fy25PrepaidsOtherAssetsChange $fy25AccountsPayableAccruedChange $fy25DeferredRevenueChange
[decimal]$fy24WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy24AccountsReceivableChange $fy24PrepaidsOtherAssetsChange $fy24AccountsPayableAccruedChange $fy24DeferredRevenueChange
[decimal]$fy23WorkingCapitalInvestment = Get-WorkingCapitalInvestment $fy23AccountsReceivableChange $fy23PrepaidsOtherAssetsChange $fy23AccountsPayableAccruedChange $fy23DeferredRevenueChange
[decimal]$nine26WorkingCapitalInvestment = Get-WorkingCapitalInvestment $nine26AccountsReceivableChange $nine26PrepaidsOtherAssetsChange $nine26AccountsPayableAccruedChange $nine26DeferredRevenueChange
[decimal]$nine25WorkingCapitalInvestment = Get-WorkingCapitalInvestment $nine25AccountsReceivableChange $nine25PrepaidsOtherAssetsChange $nine25AccountsPayableAccruedChange $nine25DeferredRevenueChange
[decimal]$ttmWorkingCapitalInvestment = Get-Ttm $fy25WorkingCapitalInvestment $nine26WorkingCapitalInvestment $nine25WorkingCapitalInvestment

[decimal]$ttmFreeCashFlowBeforeAcquisitions = $ttmCashFromOperations - $ttmCapitalExpenditures
[decimal]$ttmOperatingMarginPct = ($ttmOperatingIncome / $ttmRevenue) * 100
[decimal]$ttmNetMarginPct = ($ttmNetIncome / $ttmRevenue) * 100
[decimal]$ttmDepreciationAmortizationPctRevenue = ($ttmDepreciationAmortization / $ttmRevenue) * 100
[decimal]$ttmCapitalExpendituresPctRevenue = ($ttmCapitalExpenditures / $ttmRevenue) * 100
[decimal]$fy25FreeCashFlowBeforeAcquisitions = $fy25CashFromOperations - $fy25CapitalExpenditures
[decimal]$fy24FreeCashFlowBeforeAcquisitions = $fy24CashFromOperations - $fy24CapitalExpenditures
[decimal]$fy23FreeCashFlowBeforeAcquisitions = $fy23CashFromOperations - $fy23CapitalExpenditures
[decimal]$fy25NormalizedOperatingIncome = $fy25OperatingIncome + $fy25IpoTriggeredStockCompensation + $fy25AcquisitionCosts

[decimal]$basicEconomicShares = $classASharesOutstanding + $classBSharesOutstanding
[decimal]$equityAwardDilutedShares = $basicEconomicShares + $optionShares + $restrictedStockUnitsAndAwards + $warrantShares
[decimal]$fullyDilutedPotentialShares = $equityAwardDilutedShares + $convertibleNoteShares
[decimal]$netDebtExcludingRestrictedCash = $grossDebtPrincipal - $cashAndEquivalents - $marketableSecurities
[decimal]$debtPlusRecognizedLeaseLiabilities = $grossDebtPrincipal + $operatingLeaseLiabilities + $financeLeaseLiabilities

Write-Output "Known arithmetic check (5 + 8 - 3): $knownCheck"
Write-Output "TTM revenue: $ttmRevenue"
Write-Output "TTM operating income: $ttmOperatingIncome"
Write-Output "TTM net income: $ttmNetIncome"
Write-Output "TTM D&A: $ttmDepreciationAmortization"
Write-Output "TTM stock compensation: $ttmStockCompensation"
Write-Output "TTM capital expenditures: $ttmCapitalExpenditures"
Write-Output "TTM cash from operations: $ttmCashFromOperations"
Write-Output "TTM free cash flow before acquisitions: $ttmFreeCashFlowBeforeAcquisitions"
Write-Output "TTM working-capital investment (negative means source): $ttmWorkingCapitalInvestment"
Write-Output "TTM R&D expense: $ttmResearchDevelopment"
Write-Output "TTM cash acquisitions: $ttmCashAcquisitions"
Write-Output "TTM other investing cash use: $ttmOtherInvestingCashUse"
Write-Output "TTM fair-value gain/(loss): $ttmFairValueGainLoss"
Write-Output "TTM net interest expense: $ttmNetInterestExpense"
Write-Output ("TTM operating margin: {0:N2}%" -f $ttmOperatingMarginPct)
Write-Output ("TTM net margin: {0:N2}%" -f $ttmNetMarginPct)
Write-Output ("TTM D&A/revenue: {0:N2}%" -f $ttmDepreciationAmortizationPctRevenue)
Write-Output ("TTM capex/revenue: {0:N2}%" -f $ttmCapitalExpendituresPctRevenue)
Write-Output "FY2025 working-capital investment (negative means source): $fy25WorkingCapitalInvestment"
Write-Output "FY2024 working-capital investment (negative means source): $fy24WorkingCapitalInvestment"
Write-Output "FY2023 working-capital investment (negative means source): $fy23WorkingCapitalInvestment"
Write-Output "FY2025 free cash flow before acquisitions: $fy25FreeCashFlowBeforeAcquisitions"
Write-Output "FY2024 free cash flow before acquisitions: $fy24FreeCashFlowBeforeAcquisitions"
Write-Output "FY2023 free cash flow before acquisitions: $fy23FreeCashFlowBeforeAcquisitions"
Write-Output "FY2025 illustrative normalized operating income: $fy25NormalizedOperatingIncome"
Write-Output "Basic economic shares: $basicEconomicShares"
Write-Output "Equity-award diluted shares: $equityAwardDilutedShares"
Write-Output "Fully diluted potential shares: $fullyDilutedPotentialShares"
Write-Output "Net debt excluding restricted cash: $netDebtExcludingRestrictedCash"
Write-Output "Debt plus recognized lease liabilities: $debtPlusRecognizedLeaseLiabilities"
