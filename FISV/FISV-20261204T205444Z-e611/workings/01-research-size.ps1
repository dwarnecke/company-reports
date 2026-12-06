$ErrorActionPreference = 'Stop'

# All amounts are in USD billions and purchase counts are in billions.
# Each segment's inputs are conditional judgments ordered Merchant,
# Financial, Corporate and Other.
$trailingRevenue = [decimal]20.799
$outcomes = [ordered]@{
    A = @{ Period5 = @(13.4, 11.3, 1.3); Period10 = @(18.9, 13.8, 1.3); Purchases10 = 112; Probability = 0.50 }
    B = @{ Period5 = @(17.6, 12.1, 1.3); Period10 = @(29.5, 16.2, 1.3); Purchases10 = 152; Probability = 0.20 }
    C = @{ Period5 = @(12.0, 8.7, 1.3); Period10 = @(16.0, 8.7, 1.3); Purchases10 = 103; Probability = 0.15 }
    D = @{ Period5 = @(9.5, 10.2, 1.3); Period10 = @(10.5, 12.2, 1.3); Purchases10 = 77; Probability = 0.10 }
    E = @{ Period5 = @(8.6, 8.1, 1.3); Period10 = @(9.4, 8.3, 1.3); Purchases10 = 69; Probability = 0.02 }
    F = @{ Probability = 0.03 }
}

# McKinsey 2026 Global Payments Report opening section, 2025 global count.
# Purchase fraction and count growth are research judgments. Nilson issue
# 1316 reports the counts and share among the top 150 acquirers.
$globalPaymentCountBillions = [decimal]3800
$merchantPurchaseFraction = [decimal]0.70
$purchaseCountGrowth = [decimal]0.035
$yearsToPeriod10FromMarketBase = 11
$topAcquirerCardPurchases2025 = [decimal]579.93
$fiservShareAmongTop2025 = [decimal]0.1121
$topAcquirerCardPurchaseGrowth2025 = [decimal]0.054
$fiservShareAmongTop2024 = [decimal]0.0825
$merchantRevenue2025 = [decimal]10.140
$merchantDirectCost2025 = [decimal]3.488

if (([decimal]1.1 * [decimal]1.1) -ne [decimal]1.21) {
    throw 'Decimal control failed.'
}

$globalCheckoutPurchases2036 = $globalPaymentCountBillions * $merchantPurchaseFraction
for ($year = 1; $year -le $yearsToPeriod10FromMarketBase; $year++) {
    $globalCheckoutPurchases2036 *= [decimal]1 + $purchaseCountGrowth
}
$fiservPurchases2025 = $topAcquirerCardPurchases2025 * $fiservShareAmongTop2025
$fiservPurchases2024 = ($topAcquirerCardPurchases2025 / ([decimal]1 + $topAcquirerCardPurchaseGrowth2025)) * $fiservShareAmongTop2024

$probability = [decimal]0
foreach ($id in $outcomes.Keys) {
    $outcome = $outcomes[$id]
    $probability += [decimal]$outcome.Probability
    if ($id -eq 'F') { continue }
    $period5 = [decimal]0
    $period10 = [decimal]0
    foreach ($segment in $outcome.Period5) { $period5 += [decimal]$segment }
    foreach ($segment in $outcome.Period10) { $period10 += [decimal]$segment }
    $merchantShare = [decimal]$outcome.Purchases10 / $globalCheckoutPurchases2036
    $revenuePerPurchase = [decimal]$outcome.Period10[0] / [decimal]$outcome.Purchases10
    '{0} | P5 {1:N1}bn | P10 {2:N1}bn | P10 card purchases {3:N0}bn | all-checkout share {4:P1} | Merchant revenue per card purchase {5:N3}' -f $id, $period5, $period10, $outcome.Purchases10, $merchantShare, $revenuePerPurchase
}
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
'Probabilities {0:N2}; TTM revenue baseline {1:N3}bn' -f $probability, $trailingRevenue
'Global purchase count in 2036 {0:N2}bn; Fiserv card purchases in 2025 and 2024 {1:N2}bn and {2:N2}bn' -f $globalCheckoutPurchases2036, $fiservPurchases2025, $fiservPurchases2024
'Fiserv Merchant GAAP revenue per card purchase in 2025, mixed-service proxy {0:N3}' -f ($merchantRevenue2025 / $fiservPurchases2025)
'Fiserv Merchant segment direct cost per card purchase in 2025, mixed-service proxy {0:N3}' -f ($merchantDirectCost2025 / $fiservPurchases2025)
