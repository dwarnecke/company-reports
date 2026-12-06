$ErrorActionPreference = 'Stop'

# JPMorgan Chase & Co. — Weigh stage calculations
# Units: $ millions unless stated otherwise. Percentages are decimals.
# Sources are documented in the stage report; this script makes every derived
# amount used in the outcome economics reproducible.

# Arithmetic check required by the analytical policy.
$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

# Trailing-twelve-month baseline: FY2025 + 9M2026 - 9M2025.
$ttmRevenue = [decimal]203153
$ttmCommonNetIncome = [decimal]64810

# Identified TTM pretax one-offs:
# Visa gain +4,600; equity gains +1,026; securities losses -1,061;
# Apple Card provision -2,200; FDIC special-assessment release +326.
$ttmPretaxOneOffs = [decimal]2691

# 9M2026 effective tax rate: income-tax expense / income before tax.
$taxExpense9M26 = [decimal]15175
$pretaxIncome9M26 = [decimal]68129
$taxRate = $taxExpense9M26 / $pretaxIncome9M26
$normalizedCommonNetIncome = $ttmCommonNetIncome - ($ttmPretaxOneOffs * ([decimal]1 - $taxRate))
$reportedCommonMargin = $ttmCommonNetIncome / $ttmRevenue
$normalizedCommonMargin = $normalizedCommonNetIncome / $ttmRevenue

# 2026-09-30 capital baseline.
$cet1Capital = [decimal]304146
$riskWeightedAssets = [decimal]2177516
$currentRequiredCET1Ratio = [decimal]0.115
$currentRequiredCET1 = $riskWeightedAssets * $currentRequiredCET1Ratio
$currentCET1Cushion = $cet1Capital - $currentRequiredCET1

# JPM's estimate: Basel III and GSIB proposals together increase required CET1
# capital by about 4% relative to the current-rule 2028 requirement. This is a
# percentage increase in required capital, not a four-percentage-point ratio rise.
$proposedRequiredCapitalIncrease = [decimal]0.04
$proposalIncrementalCET1 = $currentRequiredCET1 * $proposedRequiredCapitalIncrease
$proposalRequiredCET1 = $currentRequiredCET1 + $proposalIncrementalCET1
$proposalEquivalentRatio = $proposalRequiredCET1 / $riskWeightedAssets
$proposalCET1Cushion = $cet1Capital - $proposalRequiredCET1

# Unconditional subjective probabilities. They must sum exactly to 1.
$probabilities = [ordered]@{
    O1_ScaleCompounding  = [decimal]0.230
    O2_FranchiseDurability = [decimal]0.500
    O3_CapitalConstraint = [decimal]0.100
    O4_DistributionErosion = [decimal]0.075
    O5_ControlsConstraint = [decimal]0.020
    O6_CreditImpairment = [decimal]0.070
    O7_ResolutionEvent = [decimal]0.005
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
$probabilityDelta = $probabilitySum - [decimal]1
if ($probabilityDelta -lt [decimal]0) { $probabilityDelta = -$probabilityDelta }
if ($probabilityDelta -gt [decimal]0.000000001) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

# Bank-specific owner-cash convention for operating outcomes:
# normalized common net income margin + D&A - maintenance capex (assumed equal,
# net zero) - industrial working capital (not meaningful for a bank) - required
# CET1 retention as other reinvestment + net borrowing (zero; funding is operating).
# Thus owner-cash margin = normalized common-income margin - CET1 retention margin.
$outcomeRanges = @(
    [pscustomobject]@{ ID='O1'; CommonLow=[decimal]0.30; CommonHigh=[decimal]0.33; RetainLow=[decimal]0.05; RetainHigh=[decimal]0.08 },
    [pscustomobject]@{ ID='O2'; CommonLow=[decimal]0.27; CommonHigh=[decimal]0.31; RetainLow=[decimal]0.04; RetainHigh=[decimal]0.07 },
    [pscustomobject]@{ ID='O3'; CommonLow=[decimal]0.24; CommonHigh=[decimal]0.29; RetainLow=[decimal]0.08; RetainHigh=[decimal]0.12 },
    [pscustomobject]@{ ID='O4'; CommonLow=[decimal]0.18; CommonHigh=[decimal]0.25; RetainLow=[decimal]0.02; RetainHigh=[decimal]0.05 },
    [pscustomobject]@{ ID='O5'; CommonLow=[decimal]0.08; CommonHigh=[decimal]0.20; RetainLow=[decimal]0.05; RetainHigh=[decimal]0.10 }
)

Write-Output ("Decimal test: {0:N2}" -f $test)
Write-Output ("9M26 effective tax rate: {0:P4}" -f $taxRate)
Write-Output ('TTM reported common net income: ${0:N3}bn; margin {1:P4}' -f ($ttmCommonNetIncome / 1000), $reportedCommonMargin)
Write-Output ('TTM pretax one-offs: ${0:N3}bn; after-tax effect ${1:N3}bn' -f ($ttmPretaxOneOffs / 1000), (($ttmPretaxOneOffs * ([decimal]1 - $taxRate)) / 1000))
Write-Output ('TTM normalized common net income: ${0:N3}bn; margin {1:P4}' -f ($normalizedCommonNetIncome / 1000), $normalizedCommonMargin)
Write-Output ('Current required CET1: ${0:N3}bn; actual CET1: ${1:N3}bn; cushion ${2:N3}bn' -f ($currentRequiredCET1 / 1000), ($cet1Capital / 1000), ($currentCET1Cushion / 1000))
Write-Output ('Proposal equivalent: required CET1 ${0:N3}bn, ratio {1:P4}, incremental ${2:N3}bn, remaining cushion ${3:N3}bn' -f ($proposalRequiredCET1 / 1000), $proposalEquivalentRatio, ($proposalIncrementalCET1 / 1000), ($proposalCET1Cushion / 1000))
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
foreach ($key in $probabilities.Keys) {
    Write-Output ("  {0}: {1:P3}" -f $key, $probabilities[$key])
}
Write-Output 'Owner-cash margin ranges (common-income margin less CET1 retention):'
foreach ($row in $outcomeRanges) {
    $ownerLow = $row.CommonLow - $row.RetainHigh
    $ownerHigh = $row.CommonHigh - $row.RetainLow
    Write-Output ("  {0}: common {1:P1}-{2:P1}; retention {3:P1}-{4:P1}; owner cash {5:P1}-{6:P1}" -f $row.ID, $row.CommonLow, $row.CommonHigh, $row.RetainLow, $row.RetainHigh, $ownerLow, $ownerHigh)
}
Write-Output '  O6: shock-period common-income margin -2%-3%; all positive earnings retained; owner cash -2%-0%; later repair is modeled separately.'
Write-Output '  O7: operating owner-cash margin is not meaningful; resolution/restructuring governs common recovery.'
