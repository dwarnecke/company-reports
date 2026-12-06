# UnitedHealth Group research-stage baseline reconstruction.
# All monetary inputs are USD millions unless stated otherwise.

# Known decimal-arithmetic check.
[decimal]$KnownA = 1.1
[decimal]$KnownB = 2.2
[decimal]$KnownExpected = 3.3

# Fiscal-year inputs from UnitedHealth Group's 2025 Form 10-K.
[decimal]$FY2025Revenue = 447567
[decimal]$FY2025OperatingIncome = 18964
[decimal]$FY2025CommonNetIncome = 12056
[decimal]$FY2025DepreciationAmortization = 4361
[decimal]$FY2025CapexAndCapitalizedSoftware = 3622
[decimal]$FY2025ShareBasedCompensation = 971
[decimal]$FY2025AcquisitionsAndOtherTransactions = 4509
[decimal]$FY2025AcquiredIntangiblesAtFairValue = 525
[decimal]$FY2025OperatingCashFlow = 19697

[decimal]$FY2024Revenue = 400278
[decimal]$FY2024OperatingIncome = 32287
[decimal]$FY2024CommonNetIncome = 14405
[decimal]$FY2024DepreciationAmortization = 4099
[decimal]$FY2024CapexAndCapitalizedSoftware = 3499
[decimal]$FY2024ShareBasedCompensation = 1018
[decimal]$FY2024AcquisitionsAndOtherTransactions = 13408
[decimal]$FY2024AcquiredIntangiblesAtFairValue = 10602
[decimal]$FY2024OperatingCashFlow = 24204

[decimal]$FY2023Revenue = 371622
[decimal]$FY2023OperatingIncome = 32358
[decimal]$FY2023CommonNetIncome = 22381
[decimal]$FY2023DepreciationAmortization = 3972
[decimal]$FY2023CapexAndCapitalizedSoftware = 3386
[decimal]$FY2023ShareBasedCompensation = 1059
[decimal]$FY2023AcquisitionsAndOtherTransactions = 10136
[decimal]$FY2023AcquiredIntangiblesAtFairValue = 2174
[decimal]$FY2023OperatingCashFlow = 29068

# Nine-month inputs from the Q3 2026 Form 10-Q.
[decimal]$NineMonths2026Revenue = 336447
[decimal]$NineMonths2026OperatingIncome = 23544
[decimal]$NineMonths2026CommonNetIncome = 15874
[decimal]$NineMonths2026DepreciationAmortization = 3142
[decimal]$NineMonths2026CapexAndCapitalizedSoftware = 2421
[decimal]$NineMonths2026ShareBasedCompensation = 843
[decimal]$NineMonths2026AcquisitionsAndOtherTransactions = 1538
[decimal]$NineMonths2026OperatingCashFlow = 25087

[decimal]$NineMonths2025Revenue = 334352
[decimal]$NineMonths2025OperatingIncome = 18584
[decimal]$NineMonths2025CommonNetIncome = 12046
[decimal]$NineMonths2025DepreciationAmortization = 3244
[decimal]$NineMonths2025CapexAndCapitalizedSoftware = 2674
[decimal]$NineMonths2025ShareBasedCompensation = 795
[decimal]$NineMonths2025AcquisitionsAndOtherTransactions = 4436
[decimal]$NineMonths2025OperatingCashFlow = 18589

# Cash-flow-statement working-capital inputs. A positive statement value is a
# cash inflow. "Investment" below reverses the sign, so positive means cash use.
[decimal]$FY2025AccountsReceivableChange = -764
[decimal]$FY2025OtherAssetsChange = -4606
[decimal]$FY2025MedicalCostsPayableChange = 5824
[decimal]$FY2025AccountsPayableAndOtherLiabilitiesChange = 1665
[decimal]$FY2025UnearnedRevenueChange = 163

[decimal]$FY2024AccountsReceivableChange = -1437
[decimal]$FY2024OtherAssetsChange = -4140
[decimal]$FY2024MedicalCostsPayableChange = 2503
[decimal]$FY2024AccountsPayableAndOtherLiabilitiesChange = 2463
[decimal]$FY2024UnearnedRevenueChange = -197

[decimal]$FY2023AccountsReceivableChange = -3114
[decimal]$FY2023OtherAssetsChange = -2444
[decimal]$FY2023MedicalCostsPayableChange = 3482
[decimal]$FY2023AccountsPayableAndOtherLiabilitiesChange = 3516
[decimal]$FY2023UnearnedRevenueChange = 203

[decimal]$NineMonths2026AccountsReceivableChange = 2560
[decimal]$NineMonths2026OtherAssetsChange = 1736
[decimal]$NineMonths2026MedicalCostsPayableChange = -49
[decimal]$NineMonths2026AccountsPayableAndOtherLiabilitiesChange = 88
[decimal]$NineMonths2026UnearnedRevenueChange = -8

[decimal]$NineMonths2025AccountsReceivableChange = 65
[decimal]$NineMonths2025OtherAssetsChange = -3105
[decimal]$NineMonths2025MedicalCostsPayableChange = 6178
[decimal]$NineMonths2025AccountsPayableAndOtherLiabilitiesChange = -417
[decimal]$NineMonths2025UnearnedRevenueChange = 56

# September 30, 2026 balance-sheet and share inputs.
[decimal]$CashAndEquivalents = 25845
[decimal]$ShortTermInvestments = 2704
[decimal]$ShortTermBorrowingsAndCurrentDebt = 5617
[decimal]$LongTermDebt = 68714
[decimal]$BasicSharesOutstanding = 896
[decimal]$Q3DilutedWeightedAverageShares = 902

# Scale/concentration inputs.
[decimal]$FY2025OptumTotalRevenue = 270620
[decimal]$FY2025CorporateEliminations = 167956
[decimal]$FY2025UnitedHealthcareRevenue = 344903
[decimal]$FY2025UnitedHealthcareOperatingIncome = 9425
[decimal]$FY2025OptumHealthRevenue = 101957
[decimal]$FY2025OptumHealthOperatingIncome = -278
[decimal]$FY2025OptumInsightRevenue = 19417
[decimal]$FY2025OptumInsightOperatingIncome = 2624
[decimal]$FY2025OptumInsightBacklog = 31100
[decimal]$FY2025OptumInsightAffiliatedBacklog = 12900
[decimal]$FY2025OptumRxRevenue = 154726
[decimal]$FY2025OptumRxOperatingIncome = 7193
[decimal]$FY2025OptumRxAdjustedScriptsMillions = 1659
[decimal]$September2026MedicareAdvantageMembers = 7.605
[decimal]$July2026TotalMedicareEnrollment = 70.7
[decimal]$July2026MedicareAdvantageShareOfMedicare = 0.511

function Assert-DecimalEqual {
    param(
        [string]$Label,
        [decimal]$Actual,
        [decimal]$Expected
    )
    if ($Actual -ne $Expected) {
        throw "$Label failed: actual $Actual, expected $Expected"
    }
}

function Get-TTM {
    param(
        [decimal]$FullYear,
        [decimal]$CurrentNineMonths,
        [decimal]$PriorNineMonths
    )
    return $FullYear + $CurrentNineMonths - $PriorNineMonths
}

function Get-WorkingCapitalInvestment {
    param(
        [decimal]$AccountsReceivable,
        [decimal]$OtherAssets,
        [decimal]$MedicalCostsPayable,
        [decimal]$AccountsPayableAndOtherLiabilities,
        [decimal]$UnearnedRevenue
    )
    [decimal]$CashImpact = $AccountsReceivable + $OtherAssets + $MedicalCostsPayable + $AccountsPayableAndOtherLiabilities + $UnearnedRevenue
    return -$CashImpact
}

Assert-DecimalEqual -Label "Known decimal check" -Actual ($KnownA + $KnownB) -Expected $KnownExpected

[decimal]$TTMRevenue = Get-TTM $FY2025Revenue $NineMonths2026Revenue $NineMonths2025Revenue
[decimal]$TTMOperatingIncome = Get-TTM $FY2025OperatingIncome $NineMonths2026OperatingIncome $NineMonths2025OperatingIncome
[decimal]$TTMCommonNetIncome = Get-TTM $FY2025CommonNetIncome $NineMonths2026CommonNetIncome $NineMonths2025CommonNetIncome
[decimal]$TTMDepreciationAmortization = Get-TTM $FY2025DepreciationAmortization $NineMonths2026DepreciationAmortization $NineMonths2025DepreciationAmortization
[decimal]$TTMCapexAndCapitalizedSoftware = Get-TTM $FY2025CapexAndCapitalizedSoftware $NineMonths2026CapexAndCapitalizedSoftware $NineMonths2025CapexAndCapitalizedSoftware
[decimal]$TTMShareBasedCompensation = Get-TTM $FY2025ShareBasedCompensation $NineMonths2026ShareBasedCompensation $NineMonths2025ShareBasedCompensation
[decimal]$TTMAcquisitionsAndOtherTransactions = Get-TTM $FY2025AcquisitionsAndOtherTransactions $NineMonths2026AcquisitionsAndOtherTransactions $NineMonths2025AcquisitionsAndOtherTransactions
[decimal]$TTMOperatingCashFlow = Get-TTM $FY2025OperatingCashFlow $NineMonths2026OperatingCashFlow $NineMonths2025OperatingCashFlow

[decimal]$FY2025WorkingCapitalInvestment = Get-WorkingCapitalInvestment $FY2025AccountsReceivableChange $FY2025OtherAssetsChange $FY2025MedicalCostsPayableChange $FY2025AccountsPayableAndOtherLiabilitiesChange $FY2025UnearnedRevenueChange
[decimal]$FY2024WorkingCapitalInvestment = Get-WorkingCapitalInvestment $FY2024AccountsReceivableChange $FY2024OtherAssetsChange $FY2024MedicalCostsPayableChange $FY2024AccountsPayableAndOtherLiabilitiesChange $FY2024UnearnedRevenueChange
[decimal]$FY2023WorkingCapitalInvestment = Get-WorkingCapitalInvestment $FY2023AccountsReceivableChange $FY2023OtherAssetsChange $FY2023MedicalCostsPayableChange $FY2023AccountsPayableAndOtherLiabilitiesChange $FY2023UnearnedRevenueChange
[decimal]$NineMonths2026WorkingCapitalInvestment = Get-WorkingCapitalInvestment $NineMonths2026AccountsReceivableChange $NineMonths2026OtherAssetsChange $NineMonths2026MedicalCostsPayableChange $NineMonths2026AccountsPayableAndOtherLiabilitiesChange $NineMonths2026UnearnedRevenueChange
[decimal]$NineMonths2025WorkingCapitalInvestment = Get-WorkingCapitalInvestment $NineMonths2025AccountsReceivableChange $NineMonths2025OtherAssetsChange $NineMonths2025MedicalCostsPayableChange $NineMonths2025AccountsPayableAndOtherLiabilitiesChange $NineMonths2025UnearnedRevenueChange
[decimal]$TTMWorkingCapitalInvestment = Get-TTM $FY2025WorkingCapitalInvestment $NineMonths2026WorkingCapitalInvestment $NineMonths2025WorkingCapitalInvestment

[decimal]$GrossDebt = $ShortTermBorrowingsAndCurrentDebt + $LongTermDebt
[decimal]$CashAndShortTermInvestments = $CashAndEquivalents + $ShortTermInvestments
[decimal]$NetDebt = $GrossDebt - $CashAndShortTermInvestments
[decimal]$TTMOperatingMarginPercent = ($TTMOperatingIncome / $TTMRevenue) * 100
[decimal]$TTMCommonNetMarginPercent = ($TTMCommonNetIncome / $TTMRevenue) * 100
[decimal]$TTMCommonEarningsPerDilutedShare = $TTMCommonNetIncome / $Q3DilutedWeightedAverageShares
[decimal]$OptumRevenueEliminatedPercent = ($FY2025CorporateEliminations / $FY2025OptumTotalRevenue) * 100
[decimal]$FY2025UnitedHealthcareOperatingMarginPercent = ($FY2025UnitedHealthcareOperatingIncome / $FY2025UnitedHealthcareRevenue) * 100
[decimal]$FY2025OptumHealthOperatingMarginPercent = ($FY2025OptumHealthOperatingIncome / $FY2025OptumHealthRevenue) * 100
[decimal]$FY2025OptumInsightOperatingMarginPercent = ($FY2025OptumInsightOperatingIncome / $FY2025OptumInsightRevenue) * 100
[decimal]$FY2025OptumInsightBacklogToRevenue = $FY2025OptumInsightBacklog / $FY2025OptumInsightRevenue
[decimal]$FY2025OptumInsightExternalBacklog = $FY2025OptumInsightBacklog - $FY2025OptumInsightAffiliatedBacklog
[decimal]$FY2025OptumRxOperatingMarginPercent = ($FY2025OptumRxOperatingIncome / $FY2025OptumRxRevenue) * 100
[decimal]$FY2025OptumRxRevenuePerAdjustedScript = ($FY2025OptumRxRevenue * 1000000) / ($FY2025OptumRxAdjustedScriptsMillions * 1000000)
[decimal]$FY2025OptumRxOperatingIncomePerAdjustedScript = ($FY2025OptumRxOperatingIncome * 1000000) / ($FY2025OptumRxAdjustedScriptsMillions * 1000000)
[decimal]$ApproximateUnitedHealthcareMASharePercent = ($September2026MedicareAdvantageMembers / ($July2026TotalMedicareEnrollment * $July2026MedicareAdvantageShareOfMedicare)) * 100

Assert-DecimalEqual -Label "TTM revenue bridge" -Actual $TTMRevenue -Expected 449662
Assert-DecimalEqual -Label "TTM operating income bridge" -Actual $TTMOperatingIncome -Expected 23924
Assert-DecimalEqual -Label "TTM common net income bridge" -Actual $TTMCommonNetIncome -Expected 15884
Assert-DecimalEqual -Label "TTM working-capital investment bridge" -Actual $TTMWorkingCapitalInvestment -Expected -3832
Assert-DecimalEqual -Label "Gross debt" -Actual $GrossDebt -Expected 74331
Assert-DecimalEqual -Label "Net debt" -Actual $NetDebt -Expected 45782

Write-Output "Known decimal check: $KnownA + $KnownB = $($KnownA + $KnownB) (PASS)"
Write-Output "All monetary outputs are USD millions except per-share amounts."
Write-Output ""
Write-Output "TTM bridge (FY2025 + 9M2026 - 9M2025):"
Write-Output ("Revenue: {0:N0}" -f $TTMRevenue)
Write-Output ("Operating income: {0:N0}" -f $TTMOperatingIncome)
Write-Output ("Common-shareholder net income: {0:N0}" -f $TTMCommonNetIncome)
Write-Output ("Depreciation and amortization: {0:N0}" -f $TTMDepreciationAmortization)
Write-Output ("Capex and capitalized software: {0:N0}" -f $TTMCapexAndCapitalizedSoftware)
Write-Output ("Working-capital investment (positive = cash use): {0:N0}" -f $TTMWorkingCapitalInvestment)
Write-Output ("Share-based compensation: {0:N0}" -f $TTMShareBasedCompensation)
Write-Output ("Acquisitions and other transactions: {0:N0}" -f $TTMAcquisitionsAndOtherTransactions)
Write-Output ("Operating cash flow: {0:N0}" -f $TTMOperatingCashFlow)
Write-Output ("Operating margin: {0:N2}%" -f $TTMOperatingMarginPercent)
Write-Output ("Common net margin: {0:N2}%" -f $TTMCommonNetMarginPercent)
Write-Output ("Common earnings per Q3 diluted share: USD {0:N2}" -f $TTMCommonEarningsPerDilutedShare)
Write-Output ""
Write-Output "Working-capital investment (positive = cash use; negative = source):"
Write-Output ("TTM: {0:N0}; FY2025: {1:N0}; FY2024: {2:N0}; FY2023: {3:N0}" -f $TTMWorkingCapitalInvestment,$FY2025WorkingCapitalInvestment,$FY2024WorkingCapitalInvestment,$FY2023WorkingCapitalInvestment)
Write-Output ("Acquired intangibles at acquisition-date fair value (noncash allocation; FY only): FY2025: {0:N0}; FY2024: {1:N0}; FY2023: {2:N0}" -f $FY2025AcquiredIntangiblesAtFairValue,$FY2024AcquiredIntangiblesAtFairValue,$FY2023AcquiredIntangiblesAtFairValue)
Write-Output ""
Write-Output "September 30, 2026 capital and shares:"
Write-Output ("Gross debt: {0:N0}" -f $GrossDebt)
Write-Output ("Cash plus short-term investments: {0:N0}" -f $CashAndShortTermInvestments)
Write-Output ("Net debt: {0:N0}" -f $NetDebt)
Write-Output ("Basic shares outstanding: {0:N0}" -f $BasicSharesOutstanding)
Write-Output ("Q3 diluted weighted-average shares: {0:N0}" -f $Q3DilutedWeightedAverageShares)
Write-Output ""
Write-Output "Derived scale/concentration checks:"
Write-Output ("FY2025 corporate eliminations / stated Optum revenue: {0:N2}%" -f $OptumRevenueEliminatedPercent)
Write-Output ("Approximate UHC Medicare Advantage share: {0:N2}% (July/September timing mismatch)" -f $ApproximateUnitedHealthcareMASharePercent)
Write-Output ""
Write-Output "FY2025 segment unit economics and margins:"
Write-Output ("UnitedHealthcare operating margin: {0:N2}%" -f $FY2025UnitedHealthcareOperatingMarginPercent)
Write-Output ("Optum Health operating margin: {0:N2}%" -f $FY2025OptumHealthOperatingMarginPercent)
Write-Output ("Optum Insight operating margin: {0:N2}%" -f $FY2025OptumInsightOperatingMarginPercent)
Write-Output ("Optum Insight backlog / annual revenue: {0:N2}x; external backlog: USD {1:N0} million" -f $FY2025OptumInsightBacklogToRevenue,$FY2025OptumInsightExternalBacklog)
Write-Output ("Optum Rx operating margin: {0:N2}%" -f $FY2025OptumRxOperatingMarginPercent)
Write-Output ("Optum Rx revenue per adjusted script: USD {0:N2}; operating income per adjusted script: USD {1:N2}" -f $FY2025OptumRxRevenuePerAdjustedScript,$FY2025OptumRxOperatingIncomePerAdjustedScript)
