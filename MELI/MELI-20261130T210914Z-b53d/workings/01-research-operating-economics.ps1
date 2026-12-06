$ErrorActionPreference = 'Stop'

# MercadoLibre Forms 10-K FY2024 and FY2025, Form 10-Q Q3 2026,
# Q4 2023 and Q3 2026 letters, and Brazil MDIC and Banco Central.
# Currency values from the issuer are already in USD millions.
$revenueByGeography9M2026 = 16305, 6742, 5355, 1362
$revenueByGeography9M2025 = 10564, 4379, 4350, 841
$contributionByGeography9M2026 = 1418, 996, 1843, 174
$contributionByGeography9M2025 = 1558, 790, 1881, 116
$names = 'Brazil', 'Mexico', 'Argentina', 'Other Countries'
$recastOperatingIncome2023 = [decimal]2207
$recastRevenue2023 = [decimal]15107
$taxProvisionCatchUp2023 = [decimal]351
$currentYearExpense2023 = [decimal]70
$grossLoansQ3 = [decimal]17884
$loanAllowanceQ3 = [decimal]4844
$cardLoansQ3 = [decimal]8467
$grossPastDueQ3 = [decimal]5135
$pastDueThrough90DaysQ3 = 424, 354, 463, 437
$currentFinancialDebtQ3 = [decimal]6909
$totalFinancialDebtQ3 = [decimal]13190
$brazilMarketBRLBillions = [decimal]225
$brlPerUSD = [decimal]5.5501
$brazilFreeShippingLowerBRL = [decimal]19
$brazilFreeShippingUpperBRL = [decimal]79
$fy2022WorkingCapitalCashFlows = -71, -1084, 114, -87, 449, -82
$fy2022CustomerAndCardSettlementCash = 1044, 128

for ($index = 0; $index -lt $names.Count; $index++) {
    $margin2026 = 100 * [decimal]$contributionByGeography9M2026[$index] / $revenueByGeography9M2026[$index]
    $margin2025 = 100 * [decimal]$contributionByGeography9M2025[$index] / $revenueByGeography9M2025[$index]
    '9M direct contribution margin, {0}: {1:N2}% in 2026, {2:N2}% in 2025' -f $names[$index], $margin2026, $margin2025
}
$normalizedOperatingIncome = $recastOperatingIncome2023 + $taxProvisionCatchUp2023 - $currentYearExpense2023
'FY2023 operating income with the prior-year charge reversed: ${0:N0}m or {1:N2}%' -f $normalizedOperatingIncome, (100 * $normalizedOperatingIncome / $recastRevenue2023)
'Q3 gross loan allowance ratio: {0:N2}%' -f (100 * $loanAllowanceQ3 / $grossLoansQ3)
'Q3 card proportion of gross loans: {0:N2}%' -f (100 * $cardLoansQ3 / $grossLoansQ3)
'Q3 current share of financial debt: {0:N2}%' -f (100 * $currentFinancialDebtQ3 / $totalFinancialDebtQ3)
'Brazil invoiced domestic online sales 2024 at valuation-date PTAX: ${0:N2}bn' -f ($brazilMarketBRLBillions / $brlPerUSD)
'Brazil low-price free-shipping bracket at valuation-date PTAX: ${0:N2} to ${1:N2}' -f ($brazilFreeShippingLowerBRL / $brlPerUSD), ($brazilFreeShippingUpperBRL / $brlPerUSD)

$fy2022WorkingCapitalInvestment = [decimal]0
foreach ($cashFlow in $fy2022WorkingCapitalCashFlows) { $fy2022WorkingCapitalInvestment -= [decimal]$cashFlow }
$fy2022WorkingCapitalInvestmentWithSettlement = $fy2022WorkingCapitalInvestment
foreach ($cashFlow in $fy2022CustomerAndCardSettlementCash) { $fy2022WorkingCapitalInvestmentWithSettlement -= [decimal]$cashFlow }
'FY2022 working capital investment excluding explicit customer funds and card settlement (leases embedded): ${0:N0}m' -f $fy2022WorkingCapitalInvestment
'FY2022 working capital investment including explicit customer funds and card settlement: ${0:N0}m' -f $fy2022WorkingCapitalInvestmentWithSettlement


$pastDueOver90DaysQ3 = $grossPastDueQ3
foreach ($ageBucket in $pastDueThrough90DaysQ3) { $pastDueOver90DaysQ3 -= [decimal]$ageBucket }
'Q3 more than 90 days past due: ${0:N0}m or {1:N2}% of gross loans' -f $pastDueOver90DaysQ3, (100 * $pastDueOver90DaysQ3 / $grossLoansQ3)
