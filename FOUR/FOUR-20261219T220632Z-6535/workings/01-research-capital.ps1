$ErrorActionPreference = 'Stop'

# Shares and USD millions unless labeled otherwise. October cover and September 10-Q;
# conversion bounds from FY2025 10-K, Item 1A and Note 17.
[decimal]$basic = 74943944
[decimal]$quarterAwardIncrement = 701159
[decimal]$unvestedAwards = 2897424
[decimal]$preferred = 10253296
[decimal[]]$conversionBounds = @(0.9780, 1.2224)
[decimal]$economicCommon2024 = 67737305 + 19801028 + 1519826
[decimal]$economicCommon2025 = 63666837 + 19801028 + 1123309
[decimal]$debt = 5539
[decimal]$cash = 1242
[decimal]$revolver = 550
[decimal]$ltmAdjustedEbitda = 1132
[decimal]$operatingIncome = 403
[decimal]$forwardInterest = 306
[decimal]$preferredDividend = 61
[decimal]$paramountClosing = 143
[decimal]$nextYearPrincipal = 653
[decimal]$usdPerEur = 1.0704
[decimal]$gbPrice = 2719
[decimal]$gbNetCashPrice = 2612
[decimal]$gbMinorityFairValue = 117
[decimal]$gbEbit = 134.7
[decimal]$gbEbitda = 202.4
[decimal]$gbCapex = 50.9

'Economic common shares 2024 / 2025 / October 2026: {0:N0} / {1:N0} / {2:N0}' -f $economicCommon2024, $economicCommon2025, $basic
'EPS-style point-in-time proxy: {0:N0}' -f ($basic + $quarterAwardIncrement)
'Full award vesting before preferred: {0:N0}' -f ($basic + $unvestedAwards)
foreach ($bound in $conversionBounds) {
    $conversionShares = $preferred * $bound
    'Preferred at {0}: {1:N0} shares. All awards plus conversion: {2:N0}' -f $bound, $conversionShares, ($basic + $unvestedAwards + $conversionShares)
}
'Net debt, reported September USD: {0:N0} | Net debt / LTM adjusted EBITDA: {1:N2}' -f ($debt - $cash), (($debt - $cash) / $ltmAdjustedEbitda)
'Cash plus revolver: {0:N0} | Illustrative unallocated liquidity after Paramount, principal, interest and preferred cash dividends: {1:N0}' -f ($cash + $revolver), ($cash + $revolver - $paramountClosing - $nextYearPrincipal - $forwardInterest - $preferredDividend)
'Coverage at latest run-rate cash interest: {0:N2}' -f ($operatingIncome / $forwardInterest)
'Global Blue IFRS EBIT, EBITDA and capex translated: {0:N1} / {1:N1} / {2:N1}' -f ($gbEbit * $usdPerEur), ($gbEbitda * $usdPerEur), ($gbCapex * $usdPerEur)
'Global Blue historical EBIT / cash purchase price: {0:P1}' -f ($gbEbit * $usdPerEur / $gbPrice)
'Global Blue historic adjusted EBITDA less capex / net cash purchase plus subsidiary minority: {0:P1}' -f (($gbEbitda - $gbCapex) * $usdPerEur / ($gbNetCashPrice + $gbMinorityFairValue))
