# Fiserv research-stage baseline calculations
# Valuation date: 2026-11-24
# All monetary inputs are USD millions unless noted.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-Line([string]$Label, [decimal]$Value) {
    '{0,-46} {1,14:N1}' -f $Label, $Value
}

function Write-Year([string]$Year, [decimal]$Value) {
    '{0,-46} {1,14:N1}' -f ("Debt principal due " + $Year), $Value
}

# Small known-calculation check required by the common policy.
[decimal]$check = [decimal]100 + [decimal]30 - [decimal]20
if ($check -ne [decimal]110) {
    throw "Decimal arithmetic check failed."
}
Write-Line 'Decimal check: 100 + 30 - 20' $check

# TTM = FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
[decimal]$fyRevenue = 21193
[decimal]$nineMonthRevenue2026 = 15515
[decimal]$nineMonthRevenue2025 = 15909

[decimal]$fyOperatingIncome = 5818
[decimal]$nineMonthOperatingIncome2026 = -3561
[decimal]$nineMonthOperatingIncome2025 = 4527

[decimal]$fyNetIncome = 3490
[decimal]$nineMonthNetIncome2026 = -4736
[decimal]$nineMonthNetIncome2025 = 2677

[decimal]$fyNetIncomeAttributable = 3480
[decimal]$nineMonthNetIncomeAttributable2026 = -4743
[decimal]$nineMonthNetIncomeAttributable2025 = 2669

[decimal]$fyDepreciationAmortization = 3207
[decimal]$nineMonthDepreciationAmortization2026 = 2554
[decimal]$nineMonthDepreciationAmortization2025 = 2392

[decimal]$fyCapitalExpenditures = 1763
[decimal]$nineMonthCapitalExpenditures2026 = 1438
[decimal]$nineMonthCapitalExpenditures2025 = 1321

# Positive value means cash invested/consumed. The annual and interim filing labels
# this as net changes in working capital and other.
[decimal]$fyWorkingCapitalInvestment = 22
[decimal]$nineMonthWorkingCapitalInvestment2026 = 968
[decimal]$nineMonthWorkingCapitalInvestment2025 = 720

[decimal]$fyStockCompensation = 357
[decimal]$nineMonthStockCompensation2026 = 345
[decimal]$nineMonthStockCompensation2025 = 302

[decimal]$fyCashAcquisitions = 820
[decimal]$nineMonthCashAcquisitions2026 = 0
[decimal]$nineMonthCashAcquisitions2025 = 369

[decimal]$fyFinancedSoftwareIntangibles = 578
[decimal]$nineMonthFinancedSoftwareIntangibles2026 = 170
[decimal]$nineMonthFinancedSoftwareIntangibles2025 = 554

[decimal]$fyCashFromOperations = 6062
[decimal]$nineMonthCashFromOperations2026 = 3094
[decimal]$nineMonthCashFromOperations2025 = 4118

[decimal]$fyAdjustedRevenue = 19804
[decimal]$nineMonthAdjustedRevenue2026 = 14490
[decimal]$nineMonthAdjustedRevenue2025 = 14904

[decimal]$fyAdjustedOperatingIncome = 7398
[decimal]$nineMonthAdjustedOperatingIncome2026 = 4482
[decimal]$nineMonthAdjustedOperatingIncome2025 = 5689

[decimal]$ttmRevenue = $fyRevenue + $nineMonthRevenue2026 - $nineMonthRevenue2025
[decimal]$ttmOperatingIncome = $fyOperatingIncome + $nineMonthOperatingIncome2026 - $nineMonthOperatingIncome2025
[decimal]$ttmNetIncome = $fyNetIncome + $nineMonthNetIncome2026 - $nineMonthNetIncome2025
[decimal]$ttmNetIncomeAttributable = $fyNetIncomeAttributable + $nineMonthNetIncomeAttributable2026 - $nineMonthNetIncomeAttributable2025
[decimal]$ttmDepreciationAmortization = $fyDepreciationAmortization + $nineMonthDepreciationAmortization2026 - $nineMonthDepreciationAmortization2025
[decimal]$ttmCapitalExpenditures = $fyCapitalExpenditures + $nineMonthCapitalExpenditures2026 - $nineMonthCapitalExpenditures2025
[decimal]$ttmWorkingCapitalInvestment = $fyWorkingCapitalInvestment + $nineMonthWorkingCapitalInvestment2026 - $nineMonthWorkingCapitalInvestment2025
[decimal]$ttmStockCompensation = $fyStockCompensation + $nineMonthStockCompensation2026 - $nineMonthStockCompensation2025
[decimal]$ttmCashAcquisitions = $fyCashAcquisitions + $nineMonthCashAcquisitions2026 - $nineMonthCashAcquisitions2025
[decimal]$ttmFinancedSoftwareIntangibles = $fyFinancedSoftwareIntangibles + $nineMonthFinancedSoftwareIntangibles2026 - $nineMonthFinancedSoftwareIntangibles2025
[decimal]$ttmCashFromOperations = $fyCashFromOperations + $nineMonthCashFromOperations2026 - $nineMonthCashFromOperations2025
[decimal]$ttmFreeCashFlowGaapBasis = $ttmCashFromOperations - $ttmCapitalExpenditures
[decimal]$ttmAdjustedRevenue = $fyAdjustedRevenue + $nineMonthAdjustedRevenue2026 - $nineMonthAdjustedRevenue2025
[decimal]$ttmAdjustedOperatingIncome = $fyAdjustedOperatingIncome + $nineMonthAdjustedOperatingIncome2026 - $nineMonthAdjustedOperatingIncome2025
[decimal]$ttmAdjustedOperatingMarginPercent = ($ttmAdjustedOperatingIncome / $ttmAdjustedRevenue) * 100

''
'TTM calculations'
Write-Line 'Revenue' $ttmRevenue
Write-Line 'GAAP operating income (loss)' $ttmOperatingIncome
Write-Line 'GAAP net income (loss), consolidated' $ttmNetIncome
Write-Line 'GAAP net income (loss), attributable' $ttmNetIncomeAttributable
Write-Line 'Depreciation and amortization' $ttmDepreciationAmortization
Write-Line 'Capital expenditures' $ttmCapitalExpenditures
Write-Line 'Working-capital investment and other' $ttmWorkingCapitalInvestment
Write-Line 'Stock-based compensation' $ttmStockCompensation
Write-Line 'Cash acquisitions, net of acquired cash' $ttmCashAcquisitions
Write-Line 'Software/intangibles financed, noncash' $ttmFinancedSoftwareIntangibles
Write-Line 'Cash from operating activities' $ttmCashFromOperations
Write-Line 'GAAP-basis CFO less capex' $ttmFreeCashFlowGaapBasis
Write-Line 'Company-adjusted revenue' $ttmAdjustedRevenue
Write-Line 'Company-adjusted operating income' $ttmAdjustedOperatingIncome
Write-Line 'Company-adjusted operating margin (%)' $ttmAdjustedOperatingMarginPercent

# Additional reinvestment measures used in the baseline table. Positive values
# are cash invested; a negative value is a net release. The working-capital
# measure includes the filing's "other operating activities" line so that it is
# comparable to management's MD&A presentation.
[decimal]$workingCapitalInvestment2024 = 355
[decimal]$workingCapitalInvestment2023 = 939
[decimal]$ttmMerchantAndSettlementAdvanceInvestment = 636 - 227 - 614
[decimal]$merchantAndSettlementAdvanceInvestment2025 = 636
[decimal]$merchantAndSettlementAdvanceInvestment2024 = 801
[decimal]$ttmNoncontrollingInterestPurchases = 436 + 0 - 436
[decimal]$noncontrollingInterestPurchases2025 = 436
[decimal]$noncontrollingInterestPurchases2024 = 0
[decimal]$noncontrollingInterestPurchases2023 = 56

''
'Additional reinvestment calculations'
Write-Line 'Working-capital investment and other, 2024' $workingCapitalInvestment2024
Write-Line 'Working-capital investment and other, 2023' $workingCapitalInvestment2023
Write-Line 'TTM merchant/settlement advance investment' $ttmMerchantAndSettlementAdvanceInvestment
Write-Line 'Merchant/settlement advance investment, 2025' $merchantAndSettlementAdvanceInvestment2025
Write-Line 'Merchant/settlement advance investment, 2024' $merchantAndSettlementAdvanceInvestment2024
Write-Line 'TTM purchases of noncontrolling interests' $ttmNoncontrollingInterestPurchases
Write-Line 'Purchases of noncontrolling interests, 2025' $noncontrollingInterestPurchases2025
Write-Line 'Purchases of noncontrolling interests, 2024' $noncontrollingInterestPurchases2024
Write-Line 'Purchases of noncontrolling interests, 2023' $noncontrollingInterestPurchases2023

# TTM normalization items: same FY + 9M26 - 9M25 convention.
[decimal]$ttmGoodwillImpairment = 6452
[decimal]$ttmMergerIntegration = 59 + 83 - 47
[decimal]$ttmOneFiserv = 86 + 487 - 13
[decimal]$ttmSeverance = 79 + 196 - 56
[decimal]$ttmAcquiredIntangibleAmortization = 1304 + 923 - 994

''
'Selected TTM normalization items'
Write-Line 'Goodwill impairment' $ttmGoodwillImpairment
Write-Line 'Merger and integration costs' $ttmMergerIntegration
Write-Line 'One Fiserv costs' $ttmOneFiserv
Write-Line 'Severance costs' $ttmSeverance
Write-Line 'Acquired intangible amortization' $ttmAcquiredIntangibleAmortization

# Senior-note principal shown in the 2026 Q3 debt footnote, grouped by contractual
# maturity year. The footnote separately presents commercial paper, revolver and
# finance/other financing obligations.
[decimal]$debt2027 = 234 + 1000 + 569
[decimal]$debt2028 = 900 + 852 + 700 + 1000
[decimal]$debt2029 = 3000
[decimal]$debt2030 = 850 + 1000 + 569 + 569
[decimal]$debt2031 = 1000 + 500 + 910 + 696
[decimal]$debt2032 = 880
[decimal]$debt2033 = 900 + 1300
[decimal]$debt2034 = 750 + 569 + 900
[decimal]$debt2035 = 1000
[decimal]$debt2036 = 738
[decimal]$debt2049 = 1006
[decimal]$seniorNotePrincipal = $debt2027 + $debt2028 + $debt2029 + $debt2030 + $debt2031 + $debt2032 + $debt2033 + $debt2034 + $debt2035 + $debt2036 + $debt2049

[decimal]$commercialPaperUsd = 1063
[decimal]$commercialPaperEuro = 547
[decimal]$revolver = 240
[decimal]$financeAndOtherObligations = 1808
[decimal]$unamortizedDiscountAndFees = 142
[decimal]$fairValueHedgeAdjustment = 99
[decimal]$longTermDebtCarryingValue = $seniorNotePrincipal + $commercialPaperUsd + $commercialPaperEuro + $revolver + $financeAndOtherObligations - $unamortizedDiscountAndFees - $fairValueHedgeAdjustment
[decimal]$currentDebtAndFinancingObligations = 1254
[decimal]$totalDebtAndFinancingObligations = $longTermDebtCarryingValue + $currentDebtAndFinancingObligations
[decimal]$cash = 545
[decimal]$netDebt = $totalDebtAndFinancingObligations - $cash

''
'Debt calculations at 2026-09-30'
Write-Year '2027' $debt2027
Write-Year '2028' $debt2028
Write-Year '2029' $debt2029
Write-Year '2030' $debt2030
Write-Year '2031' $debt2031
Write-Year '2032' $debt2032
Write-Year '2033' $debt2033
Write-Year '2034' $debt2034
Write-Year '2035' $debt2035
Write-Year '2036' $debt2036
Write-Year '2049' $debt2049
Write-Line 'Senior-note principal' $seniorNotePrincipal
Write-Line 'Commercial paper, USD' $commercialPaperUsd
Write-Line 'Commercial paper, EUR' $commercialPaperEuro
Write-Line 'Revolver' $revolver
Write-Line 'Finance and other financing obligations' $financeAndOtherObligations
Write-Line 'Less: unamortized discounts and fees' $unamortizedDiscountAndFees
Write-Line 'Less: fair-value hedge adjustment' $fairValueHedgeAdjustment
Write-Line 'Long-term debt carrying value' $longTermDebtCarryingValue
Write-Line 'Current debt and financing obligations' $currentDebtAndFinancingObligations
Write-Line 'Total debt and financing obligations' $totalDebtAndFinancingObligations
Write-Line 'Cash and cash equivalents' $cash
Write-Line 'Net debt' $netDebt

# Equity-count references. Outstanding is the legal count at 2026-10-30; adjusted
# diluted is management's Q3 weighted-average measure and is used as the economic
# diluted-share baseline pending a point-in-time treasury-stock calculation.
[decimal]$sharesOutstanding = 532.047720
[decimal]$q3AdjustedDilutedShares = 533.6
[decimal]$incrementalDilution = $q3AdjustedDilutedShares - $sharesOutstanding

''
'Share-count references (millions)'
Write-Line 'Common shares outstanding at 2026-10-30' $sharesOutstanding
Write-Line 'Q3 2026 adjusted diluted weighted average' $q3AdjustedDilutedShares
Write-Line 'Indicative incremental dilution' $incrementalDilution

# Approximate unit economics from rounded 2025 Investor Day operating statistics.
# Revenue and GPV are USD millions; merchant/client counts are millions or whole
# clients as labeled. These are directional because the presentation uses rounded
# ecosystem counts and revenue includes more than transaction-processing fees.
[decimal]$cloverRevenue = 3300
[decimal]$cloverGpv = 300000
[decimal]$cloverMerchantsMillions = 0.9
[decimal]$fiservSmbRevenue = 6800
[decimal]$fiservSmbGpv = 1000000
[decimal]$fiservSmbMerchantsMillions = 2.7
[decimal]$financialRevenue = 9664
[decimal]$financialClients = 6000
[decimal]$bankingRevenue = 2435
[decimal]$bankingClients = 3500

[decimal]$cloverRevenuePerMerchantDollars = $cloverRevenue / $cloverMerchantsMillions
[decimal]$cloverGpvPerMerchantDollars = $cloverGpv / $cloverMerchantsMillions
[decimal]$cloverRevenueToGpvPercent = ($cloverRevenue / $cloverGpv) * 100
[decimal]$fiservSmbRevenuePerMerchantDollars = $fiservSmbRevenue / $fiservSmbMerchantsMillions
[decimal]$fiservSmbGpvPerMerchantDollars = $fiservSmbGpv / $fiservSmbMerchantsMillions
[decimal]$fiservSmbRevenueToGpvPercent = ($fiservSmbRevenue / $fiservSmbGpv) * 100
[decimal]$financialRevenuePerClientDollars = ($financialRevenue * 1000000) / $financialClients
[decimal]$bankingRevenuePerClientDollars = ($bankingRevenue * 1000000) / $bankingClients

''
'Approximate 2025 unit economics from rounded company statistics'
Write-Line 'Clover revenue per merchant ($)' $cloverRevenuePerMerchantDollars
Write-Line 'Clover GPV per merchant ($)' $cloverGpvPerMerchantDollars
Write-Line 'Clover revenue / GPV (%)' $cloverRevenueToGpvPercent
Write-Line 'Total SMB revenue per merchant ($)' $fiservSmbRevenuePerMerchantDollars
Write-Line 'Total SMB GPV per merchant ($)' $fiservSmbGpvPerMerchantDollars
Write-Line 'Total SMB revenue / GPV (%)' $fiservSmbRevenueToGpvPercent
Write-Line 'Financial revenue per client ($)' $financialRevenuePerClientDollars
Write-Line 'Banking revenue per client ($)' $bankingRevenuePerClientDollars
