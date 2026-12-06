# Intuit research-stage trailing-twelve-month reconstruction.
# All financial-statement inputs are USD millions except per-share data and shares.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-Ttm {
    param(
        [decimal]$FiscalYear,
        [decimal]$CurrentQuarter,
        [decimal]$PriorYearQuarter
    )
    return $FiscalYear + $CurrentQuarter - $PriorYearQuarter
}

# Small known decimal-arithmetic check required before relying on the reconstruction.
[decimal]$knownCheck = [decimal]2 + [decimal]3
if ($knownCheck -ne [decimal]5) {
    throw "Decimal arithmetic check failed."
}

# Fiscal-year statement of operations inputs.
[decimal]$fy26Revenue = 21448
[decimal]$fy25Revenue = 18831
[decimal]$fy24Revenue = 16285
[decimal]$fy26OperatingIncome = 5884
[decimal]$fy25OperatingIncome = 4923
[decimal]$fy24OperatingIncome = 3630
[decimal]$fy26NetIncome = 4566
[decimal]$fy25NetIncome = 3869
[decimal]$fy24NetIncome = 2963
[decimal]$fy26PretaxIncome = 6017
[decimal]$fy26TaxProvision = 1451
[decimal]$fy26ResearchDevelopment = 3376
[decimal]$fy25ResearchDevelopment = 2928
[decimal]$fy24ResearchDevelopment = 2754
[decimal]$fy26Restructuring = 293
[decimal]$fy25Restructuring = 15
[decimal]$fy24Restructuring = 223

# Q1 FY27 and Q1 FY26 statement of operations inputs.
[decimal]$q1Fy27Revenue = 4354
[decimal]$q1Fy26Revenue = 3885
[decimal]$q1Fy27OperatingIncome = 868
[decimal]$q1Fy26OperatingIncome = 534
[decimal]$q1Fy27NetIncome = 695
[decimal]$q1Fy26NetIncome = 446
[decimal]$q1Fy27PretaxIncome = 966
[decimal]$q1Fy26PretaxIncome = 561
[decimal]$q1Fy27TaxProvision = 271
[decimal]$q1Fy26TaxProvision = 115
[decimal]$q1Fy27ResearchDevelopment = 788
[decimal]$q1Fy26ResearchDevelopment = 843
[decimal]$q1Fy27Restructuring = 11
[decimal]$q1Fy26Restructuring = 0

# Fiscal-year cash-flow inputs.
[decimal]$fy26Depreciation = 187
[decimal]$fy25Depreciation = 172
[decimal]$fy24Depreciation = 159
[decimal]$fy26AcquiredIntangibleAmortization = 659
[decimal]$fy25AcquiredIntangibleAmortization = 637
[decimal]$fy24AcquiredIntangibleAmortization = 630
[decimal]$fy26ShareBasedCompensation = 2056
[decimal]$fy25ShareBasedCompensation = 1968
[decimal]$fy24ShareBasedCompensation = 1940
[decimal]$fy26OperatingAssetLiabilityChange = -4
[decimal]$fy25OperatingAssetLiabilityChange = -206
[decimal]$fy24OperatingAssetLiabilityChange = -429
[decimal]$fy26CashFromOperations = 8838
[decimal]$fy25CashFromOperations = 6207
[decimal]$fy24CashFromOperations = 4884
[decimal]$fy26PropertyEquipmentPurchases = 175
[decimal]$fy25PropertyEquipmentPurchases = 84
[decimal]$fy24PropertyEquipmentPurchases = 191
[decimal]$fy26InternalUseSoftware = 46
[decimal]$fy25InternalUseSoftware = 40
[decimal]$fy24InternalUseSoftware = 59
[decimal]$fy26BusinessAcquisitions = 0
[decimal]$fy25BusinessAcquisitions = 184
[decimal]$fy24BusinessAcquisitions = 83
[decimal]$fy26LoanOriginations = 6755
[decimal]$fy25LoanOriginations = 3992
[decimal]$fy24LoanOriginations = 2538
[decimal]$fy26LoanSales = 2210
[decimal]$fy25LoanSales = 562
[decimal]$fy24LoanSales = 234
[decimal]$fy26LoanRepayments = 4253
[decimal]$fy25LoanRepayments = 2706
[decimal]$fy24LoanRepayments = 2068

# Q1 cash-flow inputs.
[decimal]$q1Fy27Depreciation = 47
[decimal]$q1Fy26Depreciation = 44
[decimal]$q1Fy27AcquiredIntangibleAmortization = 165
[decimal]$q1Fy26AcquiredIntangibleAmortization = 165
[decimal]$q1Fy27ShareBasedCompensation = 495
[decimal]$q1Fy26ShareBasedCompensation = 543
[decimal]$q1Fy27OperatingAssetLiabilityChange = -349
[decimal]$q1Fy26OperatingAssetLiabilityChange = -636
[decimal]$q1Fy27CashFromOperations = 1062
[decimal]$q1Fy26CashFromOperations = 637
[decimal]$q1Fy27PropertyEquipmentPurchases = 75
[decimal]$q1Fy26PropertyEquipmentPurchases = 38
[decimal]$q1Fy27BusinessAcquisitions = 126
[decimal]$q1Fy26BusinessAcquisitions = 0
[decimal]$q1Fy27LoanOriginations = 1798
[decimal]$q1Fy26LoanOriginations = 1297
[decimal]$q1Fy27LoanSales = 781
[decimal]$q1Fy26LoanSales = 213
[decimal]$q1Fy27LoanRepayments = 1048
[decimal]$q1Fy26LoanRepayments = 876

# Non-operating net realized and unrealized long-term investment gains.
[decimal]$fy26LongTermInvestmentGains = 180
[decimal]$fy25LongTermInvestmentGains = -40
[decimal]$fy24LongTermInvestmentGains = 2
[decimal]$q1Fy27LongTermInvestmentGains = 119
[decimal]$q1Fy26LongTermInvestmentGains = 34

# Recurring tax rate disclosed by Intuit excluding discrete items, used only for
# the illustrative normalization below rather than the GAAP effective rate.
[decimal]$recurringTaxRate = 0.24

# Share inputs.
[decimal]$fy26DilutedWeightedAverageShares = 277
[decimal]$fy25DilutedWeightedAverageShares = 283
[decimal]$fy24DilutedWeightedAverageShares = 284
[decimal]$q1Fy27DilutedWeightedAverageShares = 268
[decimal]$q1Fy26DilutedWeightedAverageShares = 281
[decimal]$sharesOutstandingNovember12 = 264.015
[decimal]$q1Fy27IncrementalDilutiveShares = 1
[decimal]$q1Fy27AntiDilutiveAwards = 5

# TTM reconstruction.
[decimal]$ttmRevenue = Get-Ttm $fy26Revenue $q1Fy27Revenue $q1Fy26Revenue
[decimal]$ttmOperatingIncome = Get-Ttm $fy26OperatingIncome $q1Fy27OperatingIncome $q1Fy26OperatingIncome
[decimal]$ttmNetIncome = Get-Ttm $fy26NetIncome $q1Fy27NetIncome $q1Fy26NetIncome
[decimal]$ttmPretaxIncome = Get-Ttm $fy26PretaxIncome $q1Fy27PretaxIncome $q1Fy26PretaxIncome
[decimal]$ttmTaxProvision = Get-Ttm $fy26TaxProvision $q1Fy27TaxProvision $q1Fy26TaxProvision
[decimal]$ttmTaxRate = $ttmTaxProvision / $ttmPretaxIncome
[decimal]$ttmResearchDevelopment = Get-Ttm $fy26ResearchDevelopment $q1Fy27ResearchDevelopment $q1Fy26ResearchDevelopment
[decimal]$ttmDepreciation = Get-Ttm $fy26Depreciation $q1Fy27Depreciation $q1Fy26Depreciation
[decimal]$ttmAmortization = Get-Ttm $fy26AcquiredIntangibleAmortization $q1Fy27AcquiredIntangibleAmortization $q1Fy26AcquiredIntangibleAmortization
[decimal]$ttmDa = $ttmDepreciation + $ttmAmortization
[decimal]$ttmShareBasedCompensation = Get-Ttm $fy26ShareBasedCompensation $q1Fy27ShareBasedCompensation $q1Fy26ShareBasedCompensation
[decimal]$ttmOperatingAssetLiabilityChange = Get-Ttm $fy26OperatingAssetLiabilityChange $q1Fy27OperatingAssetLiabilityChange $q1Fy26OperatingAssetLiabilityChange
[decimal]$ttmWorkingCapitalInvestment = -$ttmOperatingAssetLiabilityChange
[decimal]$ttmCashFromOperations = Get-Ttm $fy26CashFromOperations $q1Fy27CashFromOperations $q1Fy26CashFromOperations
[decimal]$ttmPropertyEquipmentPurchases = Get-Ttm $fy26PropertyEquipmentPurchases $q1Fy27PropertyEquipmentPurchases $q1Fy26PropertyEquipmentPurchases
[decimal]$ttmBusinessAcquisitions = Get-Ttm $fy26BusinessAcquisitions $q1Fy27BusinessAcquisitions $q1Fy26BusinessAcquisitions
[decimal]$fy26LoanBookInvestment = $fy26LoanOriginations - $fy26LoanSales - $fy26LoanRepayments
[decimal]$fy25LoanBookInvestment = $fy25LoanOriginations - $fy25LoanSales - $fy25LoanRepayments
[decimal]$fy24LoanBookInvestment = $fy24LoanOriginations - $fy24LoanSales - $fy24LoanRepayments
[decimal]$q1Fy27LoanBookInvestment = $q1Fy27LoanOriginations - $q1Fy27LoanSales - $q1Fy27LoanRepayments
[decimal]$q1Fy26LoanBookInvestment = $q1Fy26LoanOriginations - $q1Fy26LoanSales - $q1Fy26LoanRepayments
[decimal]$ttmLoanBookInvestment = Get-Ttm $fy26LoanBookInvestment $q1Fy27LoanBookInvestment $q1Fy26LoanBookInvestment
[decimal]$ttmRestructuring = Get-Ttm $fy26Restructuring $q1Fy27Restructuring $q1Fy26Restructuring
[decimal]$ttmLongTermInvestmentGains = Get-Ttm $fy26LongTermInvestmentGains $q1Fy27LongTermInvestmentGains $q1Fy26LongTermInvestmentGains
[decimal]$ttmRestructuringAdjustedOperatingIncome = $ttmOperatingIncome + $ttmRestructuring
[decimal]$ttmIllustrativeNormalizedNetIncome = $ttmNetIncome + (($ttmRestructuring - $ttmLongTermInvestmentGains) * ([decimal]1 - $recurringTaxRate))
[decimal]$fy26IllustrativeNormalizedNetIncome = $fy26NetIncome + (($fy26Restructuring - $fy26LongTermInvestmentGains) * ([decimal]1 - $recurringTaxRate))
[decimal]$fy25IllustrativeNormalizedNetIncome = $fy25NetIncome + (($fy25Restructuring - $fy25LongTermInvestmentGains) * ([decimal]1 - $recurringTaxRate))
[decimal]$fy24IllustrativeNormalizedNetIncome = $fy24NetIncome + (($fy24Restructuring - $fy24LongTermInvestmentGains) * ([decimal]1 - $recurringTaxRate))
[decimal]$ttmDilutedWeightedAverageShares = $fy26DilutedWeightedAverageShares + (($q1Fy27DilutedWeightedAverageShares - $q1Fy26DilutedWeightedAverageShares) / [decimal]4)
[decimal]$valuationDateDilutedShareProxy = $sharesOutstandingNovember12 + $q1Fy27IncrementalDilutiveShares

# Recast segment reconciliation inputs and checks.
[decimal]$fy26GbsRevenue = 11592
[decimal]$fy26ConsumerRevenue = 8584
[decimal]$fy26MailchimpRevenue = 1272
[decimal]$fy26GbsSegmentIncome = 8928
[decimal]$fy26ConsumerSegmentIncome = 6308
[decimal]$fy26MailchimpSegmentIncome = 604
[decimal]$fy26UnallocatedCorporate = -9956

if (($fy26GbsRevenue + $fy26ConsumerRevenue + $fy26MailchimpRevenue) -ne $fy26Revenue) {
    throw "Fiscal 2026 segment revenue does not reconcile."
}
if (($fy26GbsSegmentIncome + $fy26ConsumerSegmentIncome + $fy26MailchimpSegmentIncome + $fy26UnallocatedCorporate) -ne $fy26OperatingIncome) {
    throw "Fiscal 2026 segment operating income does not reconcile."
}

Write-Output "Known decimal check: $knownCheck"
Write-Output "TTM revenue: $ttmRevenue"
Write-Output "TTM operating income: $ttmOperatingIncome"
Write-Output "TTM net income: $ttmNetIncome"
Write-Output "TTM pretax income: $ttmPretaxIncome"
Write-Output ("TTM effective tax rate: {0:P2}" -f $ttmTaxRate)
Write-Output "TTM research and development: $ttmResearchDevelopment"
Write-Output "TTM depreciation: $ttmDepreciation"
Write-Output "TTM acquired-intangible amortization: $ttmAmortization"
Write-Output "TTM D&A: $ttmDa"
Write-Output "TTM share-based compensation: $ttmShareBasedCompensation"
Write-Output "TTM operating-asset/liability change (cash source positive): $ttmOperatingAssetLiabilityChange"
Write-Output "TTM working-capital investment (cash use positive): $ttmWorkingCapitalInvestment"
Write-Output "TTM cash from operations: $ttmCashFromOperations"
Write-Output "TTM property and equipment purchases: $ttmPropertyEquipmentPurchases"
Write-Output "TTM business acquisitions: $ttmBusinessAcquisitions"
Write-Output "TTM net loan-book cash investment: $ttmLoanBookInvestment"
Write-Output "TTM restructuring: $ttmRestructuring"
Write-Output "TTM net realized and unrealized long-term investment gains: $ttmLongTermInvestmentGains"
Write-Output "TTM operating income before restructuring: $ttmRestructuringAdjustedOperatingIncome"
Write-Output ("TTM illustrative normalized net income: {0:N1}" -f $ttmIllustrativeNormalizedNetIncome)
Write-Output ("FY26 illustrative normalized net income: {0:N1}" -f $fy26IllustrativeNormalizedNetIncome)
Write-Output ("FY25 illustrative normalized net income: {0:N1}" -f $fy25IllustrativeNormalizedNetIncome)
Write-Output ("FY24 illustrative normalized net income: {0:N1}" -f $fy24IllustrativeNormalizedNetIncome)
Write-Output "TTM diluted weighted-average shares: $ttmDilutedWeightedAverageShares"
Write-Output "Basic shares outstanding at November 12, 2026: $sharesOutstandingNovember12"
Write-Output "Valuation-date diluted-share proxy: $valuationDateDilutedShareProxy"
Write-Output "Q1 anti-dilutive award overhang: $q1Fy27AntiDilutiveAwards"
Write-Output "Fiscal 2026 segment revenue reconciliation: OK"
Write-Output "Fiscal 2026 segment operating income reconciliation: OK"
