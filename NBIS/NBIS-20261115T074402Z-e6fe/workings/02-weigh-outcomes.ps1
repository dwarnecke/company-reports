# NBIS weigh-stage calculations. All dollar inputs are USD millions.
# Inputs are transcribed from the 2025 Form 20-F and September 2026 interim filing,
# except outcome probabilities and mature owner-cash margins, which are judgments.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$x) {
    return ('{0:N2}%' -f ($x * [decimal]100))
}

# Test that the shell is using decimal arithmetic as required.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Unconditional outcome probabilities (judgments).
$probabilities = [ordered]@{
    O1_PlatformScale = [decimal]0.24
    O2_ContractedBuild = [decimal]0.46
    O3_CapacityTrap = [decimal]0.22
    O4_DeliveryBreak = [decimal]0.08
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

# TTM reported-input owner-cash diagnostic: FY2025 + 9M2026 - 9M2025.
# Reported net income is used because a normalized amount cannot be established from
# disclosed tax effects and the undisclosed costs attached to partnership revenue.
$ttmRevenue = [decimal]2189.8
$ttmNetIncomeCommon = [decimal]124.5
$ttmDA = [decimal]1021.0
$ttmCapex = [decimal]17486.7
$ttmWorkingCapitalInvestment = [decimal]-4172.1  # negative means a cash source
$ttmOtherReinvestment = [decimal]600.2           # $348.6 notes advances + $251.6 acquisitions

$fy2025NewDebt = [decimal]4162.5
$fy2025DebtRepayments = [decimal]0.8
$nineMonth2026NewDebt = [decimal]10087.5 + [decimal]773.3
$nineMonth2026DebtRepayments = [decimal]21.5
$nineMonth2025NewDebt = [decimal]4162.5
$nineMonth2025DebtRepayments = [decimal]0.8

$ttmNetBorrowing = ($fy2025NewDebt - $fy2025DebtRepayments) +
    ($nineMonth2026NewDebt - $nineMonth2026DebtRepayments) -
    ($nineMonth2025NewDebt - $nineMonth2025DebtRepayments)

$ttmOwnerCashBeforeBorrowing = $ttmNetIncomeCommon + $ttmDA - $ttmCapex -
    $ttmWorkingCapitalInvestment - $ttmOtherReinvestment
$ttmOwnerCash = $ttmOwnerCashBeforeBorrowing + $ttmNetBorrowing
$ttmOwnerCashMargin = $ttmOwnerCash / $ttmRevenue

# 2027 funding arithmetic from management's disclosed ranges.
$capexLow = [decimal]40000
$capexHigh = [decimal]45000
$coverageLow = [decimal]0.75
$coverageHigh = [decimal]0.85
$prepaymentsLow = [decimal]17000
$prepaymentsHigh = [decimal]20000
$revenueLow = [decimal]12000
$revenueHigh = [decimal]13000

$coveredFundingLow = $capexLow * $coverageLow
$coveredFundingHigh = $capexHigh * $coverageHigh
$residualFundingLow = $capexLow * ([decimal]1 - $coverageHigh)
$residualFundingHigh = $capexHigh * ([decimal]1 - $coverageLow)
$impliedAssetBackedLow = $coveredFundingLow - $prepaymentsHigh
if ($impliedAssetBackedLow -lt [decimal]0) { $impliedAssetBackedLow = [decimal]0 }
$impliedAssetBackedHigh = $coveredFundingHigh - $prepaymentsLow
if ($impliedAssetBackedHigh -lt [decimal]0) { $impliedAssetBackedHigh = [decimal]0 }
$residualAsRevenueLow = $residualFundingLow / $revenueHigh
$residualAsRevenueHigh = $residualFundingHigh / $revenueLow

# Q3 recurring-cloud adjusted EBITDA sensitivity. Removing all $325m of non-recurring
# partnership revenue from both revenue and EBITDA assumes it had zero direct cost and
# therefore gives the most conservative residual adjusted-EBITDA margin.
$q3CloudRevenue = [decimal]973.8
$q3CloudAdjustedEBITDA = [decimal]518.2
$q3NonRecurringPartnershipRevenue = [decimal]325.0
$q3ResidualRevenue = $q3CloudRevenue - $q3NonRecurringPartnershipRevenue
$q3ResidualAdjustedEBITDA = $q3CloudAdjustedEBITDA - $q3NonRecurringPartnershipRevenue
$q3ResidualAdjustedEBITDAMargin = $q3ResidualAdjustedEBITDA / $q3ResidualRevenue

# Post-build (2032-2036) policy owner-cash margins selected for the outcome definitions.
# At that point net borrowing is assumed to be approximately zero; the margin is therefore
# normalized net income + D&A - capex - WC investment - other reinvestment, divided by revenue.
$matureMargins = [ordered]@{
    O1_PlatformScale = '18% to 24%'
    O2_ContractedBuild = '8% to 14%'
    O3_CapacityTrap = '-8% to 2%'
    O4_DeliveryBreak = 'not meaningful after restructuring; below -50% before filing'
}

"Decimal test: 10 / 4 = $known"
"Probability sum: $probabilitySum"
foreach ($entry in $probabilities.GetEnumerator()) {
    "  {0}: {1}" -f $entry.Key, (Pct $entry.Value)
}
''
'TTM reported-input owner-cash diagnostic (net income is not normalized):'
"  Net income attributable to common: $ttmNetIncomeCommon"
"  + D&A: $ttmDA"
"  - Capex: $ttmCapex"
"  - Working-capital investment: $ttmWorkingCapitalInvestment"
"  - Other identified reinvestment: $ttmOtherReinvestment"
"  = Owner cash before net borrowing: $ttmOwnerCashBeforeBorrowing"
"  + Net borrowing: $ttmNetBorrowing"
"  = Owner cash on the policy bridge using reported net income: $ttmOwnerCash"
"  Owner-cash margin: $(Pct $ttmOwnerCashMargin)"
''
'2027 disclosed funding arithmetic:'
"  Capex: $capexLow to $capexHigh"
"  75%-85% covered amount (endpoint range): $coveredFundingLow to $coveredFundingHigh"
"  Customer prepayments: $prepaymentsLow to $prepaymentsHigh"
"  Implied asset-backed financing (wide endpoint range): $impliedAssetBackedLow to $impliedAssetBackedHigh"
"  Residual funding requirement: $residualFundingLow to $residualFundingHigh"
"  Residual as a share of guided revenue: $(Pct $residualAsRevenueLow) to $(Pct $residualAsRevenueHigh)"
''
'Q3 cloud adjusted-EBITDA sensitivity:'
"  Residual revenue after removing partnership revenue: $q3ResidualRevenue"
"  Residual adjusted EBITDA under zero-cost assumption: $q3ResidualAdjustedEBITDA"
"  Residual adjusted-EBITDA margin: $(Pct $q3ResidualAdjustedEBITDAMargin)"
''
'Selected mature policy owner-cash margins:'
foreach ($entry in $matureMargins.GetEnumerator()) {
    "  {0}: {1}" -f $entry.Key, $entry.Value
}
