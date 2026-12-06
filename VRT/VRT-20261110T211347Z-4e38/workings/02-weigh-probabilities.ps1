$ErrorActionPreference = 'Stop'

# Vertiv weigh-stage calculations. USD millions unless stated otherwise.
# Inputs are from the research-stage TTM bridge and the latest company filings.

[decimal]$revenue = 13116.6
[decimal]$reportedNetIncome = 2098.0
[decimal]$dAndA = 419.7
[decimal]$capex = 525.3
[decimal]$effectiveTaxRate = 0.2349

# TTM items provisionally removed solely to establish an owner-cash-margin anchor.
# This is not a forecast and does not decide any model-stage normalization.
[decimal]$restructuring = 12.2
[decimal]$debtExtinguishment = 6.2
[decimal]$contingentConsideration = 101.0
[decimal]$acquisitionExpense = 12.1
[decimal]$termLoanSettlementAfterTaxBenefit = 42.3
[decimal]$nonmarketableSecurityGainPreTax = 18.1

[decimal]$expenseAdjustmentsPreTax = $restructuring + $debtExtinguishment + $contingentConsideration + $acquisitionExpense
[decimal]$expenseAdjustmentsAfterTax = $expenseAdjustmentsPreTax * (1 - $effectiveTaxRate)
[decimal]$securityGainAfterTax = $nonmarketableSecurityGainPreTax * (1 - $effectiveTaxRate)
[decimal]$provisionalNormalizedNetIncome = $reportedNetIncome + $expenseAdjustmentsAfterTax - $termLoanSettlementAfterTaxBenefit - $securityGainAfterTax
[decimal]$ownerCashBeforeNormalizedWcAndOtherReinvestment = $provisionalNormalizedNetIncome + $dAndA - $capex
[decimal]$ownerCashMarginBeforeNormalizedWcAndOtherReinvestment = $ownerCashBeforeNormalizedWcAndOtherReinvestment / $revenue

# Company 2030 organic-growth framework translated into implied revenue only
# to size the management topic; it is not adopted as an outcome assumption.
[decimal]$fiscal2025Revenue = 10229.9
[decimal]$targetLowGrowth = 0.20
[decimal]$targetHighGrowth = 0.22
[decimal]$targetLowFactor = 1
[decimal]$targetHighFactor = 1
1..5 | ForEach-Object {
    $targetLowFactor = $targetLowFactor * (1 + $targetLowGrowth)
    $targetHighFactor = $targetHighFactor * (1 + $targetHighGrowth)
}
[decimal]$implied2030RevenueLow = $fiscal2025Revenue * $targetLowFactor
[decimal]$implied2030RevenueHigh = $fiscal2025Revenue * $targetHighFactor

# Subjective probabilities are set from the evidence in the weigh report.
$outcomes = @(
    [pscustomobject]@{ Id = 'O1'; Name = 'Architecture leader'; Probability = [decimal]0.30; OwnerCashMarginLow = [decimal]0.13; OwnerCashMarginHigh = [decimal]0.16 },
    [pscustomobject]@{ Id = 'O2'; Name = 'Balanced scaling'; Probability = [decimal]0.42; OwnerCashMarginLow = [decimal]0.09; OwnerCashMarginHigh = [decimal]0.12 },
    [pscustomobject]@{ Id = 'O3'; Name = 'Execution overload'; Probability = [decimal]0.14; OwnerCashMarginLow = [decimal]0.04; OwnerCashMarginHigh = [decimal]0.08 },
    [pscustomobject]@{ Id = 'O4'; Name = 'Buildout reversal'; Probability = [decimal]0.12; OwnerCashMarginLow = [decimal]-0.10; OwnerCashMarginHigh = [decimal]0.09 },
    [pscustomobject]@{ Id = 'O5'; Name = 'Financial distress'; Probability = [decimal]0.02; OwnerCashMarginLow = [decimal]-0.20; OwnerCashMarginHigh = [decimal]0.00 }
)

[decimal]$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
[decimal]$distanceFromOne = [math]::Abs([double]($probabilitySum - 1))

Write-Output 'DECIMAL ARITHMETIC CHECK'
Write-Output ('Known check: (1.20 + 2.30) / 0.50 = {0:N2}' -f (([decimal]1.20 + [decimal]2.30) / [decimal]0.50))
Write-Output ''
Write-Output 'PROVISIONAL NORMALIZED OWNER-CASH ANCHOR'
Write-Output ('TTM revenue                                             {0,12:N1}' -f $revenue)
Write-Output ('Reported net income                                     {0,12:N1}' -f $reportedNetIncome)
Write-Output ('Expense adjustments, pre-tax                           {0,12:N1}' -f $expenseAdjustmentsPreTax)
Write-Output ('Expense adjustments, after tax                         {0,12:N1}' -f $expenseAdjustmentsAfterTax)
Write-Output ('Less term-loan/swap after-tax benefit                  {0,12:N1}' -f $termLoanSettlementAfterTaxBenefit)
Write-Output ('Less nonmarketable-security gain, after tax             {0,12:N1}' -f $securityGainAfterTax)
Write-Output ('Provisional normalized net income                       {0,12:N1}' -f $provisionalNormalizedNetIncome)
Write-Output ('Plus D&A, less capex                                    {0,12:N1}' -f ($dAndA - $capex))
Write-Output ('Owner cash before normalized WC and other reinvestment  {0,12:N1}' -f $ownerCashBeforeNormalizedWcAndOtherReinvestment)
Write-Output ('Margin before normalized WC and other reinvestment       {0,12:P2}' -f $ownerCashMarginBeforeNormalizedWcAndOtherReinvestment)
Write-Output ''
Write-Output 'MANAGEMENT 2030 ORGANIC-GROWTH FRAMEWORK, NOT ADOPTED'
Write-Output ('FY2025 revenue                                           {0,12:N1}' -f $fiscal2025Revenue)
Write-Output ('Implied 2030 revenue at 20% five-year CAGR                {0,12:N1}' -f $implied2030RevenueLow)
Write-Output ('Implied 2030 revenue at 22% five-year CAGR                {0,12:N1}' -f $implied2030RevenueHigh)
Write-Output ''
Write-Output 'OUTCOME PROBABILITY AND OWNER-CASH-MARGIN CHECK'
Write-Output 'ID Name                   Probability Margin range'
foreach ($outcome in $outcomes) {
    Write-Output ('{0,-2} {1,-22} {2,10:P2} {3,8:P0} to {4,5:P0}' -f $outcome.Id, $outcome.Name, $outcome.Probability, $outcome.OwnerCashMarginLow, $outcome.OwnerCashMarginHigh)
}
Write-Output ('Probability sum: {0:N12}' -f $probabilitySum)
Write-Output ('Absolute distance from 1: {0:N12}' -f $distanceFromOne)

if ($distanceFromOne -gt [decimal]0.000000001) {
    throw 'Outcome probabilities do not sum to 1 within 1e-9.'
}
