# Opendoor Technologies Inc. (OPEN) weigh-stage calculations
# All financial amounts are USD millions unless stated otherwise.
# Inputs are from the 2025 Form 10-K and Q3 2026 Form 10-Q / Exhibit 99.1.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return ([decimal]100 * $Numerator / $Denominator)
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

Write-Output 'Arithmetic test'
$test = [decimal]2 + [decimal]3
Write-Output ("2 + 3 = {0}; expected 5; pass={1}" -f $test, ($test -eq [decimal]5))

# TTM operating inputs.
$ttmRevenue = [decimal]3361
$ttmGaapNetLoss = [decimal]-1649
$ttmDandA = [decimal]35
$ttmCapex = [decimal]16
$ttmOtherReinvestment = [decimal]15
$ttmWorkingCapitalInvestment = [decimal]1587
$ttmNetBorrowing = [decimal]358

# TTM one-offs retained/reversed for the normalization check. SBC is not reversed.
$ttmDebtExtinguishmentLoss = [decimal]934
$ttmRestructuring = [decimal]3
$ttmLongLivedImpairment = [decimal]4
$ttmCeoMakeWhole = [decimal]14
$ttmSbc = [decimal]452

$normalizedNetIncomeIncludingSbc = $ttmGaapNetLoss + $ttmDebtExtinguishmentLoss + $ttmRestructuring + $ttmLongLivedImpairment + $ttmCeoMakeWhole
$normalizedOwnerCashBeforeWcAndBorrowing = $normalizedNetIncomeIncludingSbc + $ttmDandA - $ttmCapex - $ttmOtherReinvestment
$rawOwnerCash = $ttmGaapNetLoss + $ttmDandA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing

# Company-adjusted metrics, used only to reconcile management's view to the policy view.
$ttmCompanyAdjustedNetLoss = Ttm ([decimal]-195) ([decimal]-145) ([decimal]-133)
$companyAdjustedLossPlusSbc = $ttmCompanyAdjustedNetLoss - $ttmSbc
$ttmAdjustedEbitda = Ttm ([decimal]-83) ([decimal]-66) ([decimal]-40)

# Financing intensity.
$ttmPropertyFinancing = Ttm ([decimal]102) ([decimal]77) ([decimal]81)
$ttmOtherInterest = Ttm ([decimal]29) ([decimal]13) ([decimal]22)
$ttmInterestIncome = Ttm ([decimal]39) ([decimal]25) ([decimal]26)
$ttmNetFinanceCost = $ttmPropertyFinancing + $ttmOtherInterest - $ttmInterestIncome
$q3Revenue = [decimal]1022
$q3ContributionProfit = [decimal]34
$q3PropertyFinancing = [decimal]34

Write-Output ''
Write-Output 'Evidence-sized economic checks'
Write-Output ("TTM company-adjusted net loss={0}; adjusted net loss after restoring SBC expense={1}; margin={2:N2}%" -f $ttmCompanyAdjustedNetLoss, $companyAdjustedLossPlusSbc, (Pct $companyAdjustedLossPlusSbc $ttmRevenue))
Write-Output ("TTM normalized net income including SBC={0}; margin={1:N2}%" -f $normalizedNetIncomeIncludingSbc, (Pct $normalizedNetIncomeIncludingSbc $ttmRevenue))
Write-Output ("TTM normalized owner cash before working-capital investment and net borrowing={0}; margin={1:N2}%" -f $normalizedOwnerCashBeforeWcAndBorrowing, (Pct $normalizedOwnerCashBeforeWcAndBorrowing $ttmRevenue))
Write-Output ("TTM raw owner cash={0}; margin={1:N2}%" -f $rawOwnerCash, (Pct $rawOwnerCash $ttmRevenue))
Write-Output ("TTM adjusted EBITDA={0}; margin={1:N2}%" -f $ttmAdjustedEbitda, (Pct $ttmAdjustedEbitda $ttmRevenue))
Write-Output ("TTM property financing={0}; property financing/revenue={1:N2}%; net finance cost={2}; net finance cost/revenue={3:N2}%" -f $ttmPropertyFinancing, (Pct $ttmPropertyFinancing $ttmRevenue), $ttmNetFinanceCost, (Pct $ttmNetFinanceCost $ttmRevenue))
Write-Output ("Q3 contribution profit={0}; Q3 property financing={1}; difference={2}; property financing/revenue={3:N2}%" -f $q3ContributionProfit, $q3PropertyFinancing, ($q3ContributionProfit - $q3PropertyFinancing), (Pct $q3PropertyFinancing $q3Revenue))

# Unconditional subjective probabilities. These are judgments based only on the cited evidence.
$outcomes = @(
    [pscustomobject]@{ ID = 'A'; Name = 'Fee Platform'; Probability = [decimal]0.18 },
    [pscustomobject]@{ ID = 'B'; Name = 'Integrated Hybrid'; Probability = [decimal]0.20 },
    [pscustomobject]@{ ID = 'C'; Name = 'Underwriting Scale'; Probability = [decimal]0.10 },
    [pscustomobject]@{ ID = 'D'; Name = 'Marginal Survivor'; Probability = [decimal]0.26 },
    [pscustomobject]@{ ID = 'E'; Name = 'Controlled Runoff'; Probability = [decimal]0.18 },
    [pscustomobject]@{ ID = 'F'; Name = 'Restructuring'; Probability = [decimal]0.08 }
)

[decimal]$sum = 0
Write-Output ''
Write-Output 'Outcome probabilities'
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
    Write-Output ("{0} | {1} | {2:P2}" -f $outcome.ID, $outcome.Name, $outcome.Probability)
}
$difference = [decimal]1 - $sum
Write-Output ("Probability sum={0}; difference from 1={1}; within 1e-9={2}" -f $sum, $difference, ([math]::Abs([double]$difference) -le 1e-9))

