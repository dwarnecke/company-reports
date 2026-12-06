# Salesforce (CRM) Stage 02 -- Weigh calculations
# Monetary inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Valuation date read from the shell on 2026-11-09 in America/Chicago.
$valuationDate = [datetime]'2026-11-09'

# TTM inputs: FY2026 + six months ended 2026-07-31 - six months ended 2025-07-31.
$revenue = [decimal]43938
$netIncome = [decimal]9662
$pretaxIncome = [decimal]12413
$taxExpense = [decimal]2751
$dandA = [decimal]3922
$capex = [decimal]596
$strategicInvestmentGainPretax = [decimal]4245

# Filed five-year combined reinvestment ratios. Combined reinvestment is core
# working-capital investment plus cash contract-acquisition costs.
$combinedReinvestmentRatios = @(
    [decimal]0.0626,
    [decimal]0.0660,
    [decimal]0.0818,
    [decimal]0.0523,
    [decimal]0.0188
)

# Pending Braze acquisition and Braze's latest quarterly revenue.
$brazeEnterpriseValue = [decimal]5660
$brazeLatestQuarterRevenue = [decimal]227.230

# Subjective unconditional outcome probabilities.
$probabilities = [ordered]@{
    O1_AgenticControl      = [decimal]0.23
    O2_WorkflowIncumbent   = [decimal]0.45
    O3_AcquisitionTreadmill = [decimal]0.18
    O4_PlatformBypass      = [decimal]0.12
    O5_DebtRestructuring   = [decimal]0.015
    O6_Liquidation         = [decimal]0.005
}

function Pct([decimal]$value) {
    return ('{0:N2}%' -f ($value * [decimal]100))
}

# Required arithmetic sanity check.
$test = [decimal]1.25 + [decimal]2.75
Write-Output ("Decimal arithmetic test: 1.25 + 2.75 = {0} ({1})" -f $test, $(if ($test -eq [decimal]4) {'PASS'} else {'FAIL'}))

# Normalize only the volatile strategic-investment gain. Repeated restructuring
# cash costs are retained rather than treated as free owner cash.
$taxRate = $taxExpense / $pretaxIncome
$strategicGainAfterTax = $strategicInvestmentGainPretax * ([decimal]1 - $taxRate)
$normalizedNetIncome = $netIncome - $strategicGainAfterTax

$ratioTotal = [decimal]0
foreach ($ratio in $combinedReinvestmentRatios) {
    $ratioTotal += $ratio
}
$averageCombinedReinvestmentRatio = $ratioTotal / [decimal]$combinedReinvestmentRatios.Count
$normalizedReinvestment = $revenue * $averageCombinedReinvestmentRatio
$normalizedOwnerCashBeforeBorrowing = $normalizedNetIncome + $dandA - $capex - $normalizedReinvestment
$normalizedOwnerCashMarginBeforeBorrowing = $normalizedOwnerCashBeforeBorrowing / $revenue

Write-Output ''
Write-Output 'Normalized TTM owner-cash bridge before net borrowing'
Write-Output ("Revenue:                                      {0:N0}" -f $revenue)
Write-Output ("Filed net income:                             {0:N0}" -f $netIncome)
Write-Output ("TTM tax rate:                                 {0}" -f (Pct $taxRate))
Write-Output ("Less after-tax strategic-investment gain:    {0:N0}" -f $strategicGainAfterTax)
Write-Output ("Normalized net income:                        {0:N0}" -f $normalizedNetIncome)
Write-Output ("Plus D&A:                                     {0:N0}" -f $dandA)
Write-Output ("Less capex:                                   {0:N0}" -f $capex)
Write-Output ("Five-year average combined reinvestment rate: {0}" -f (Pct $averageCombinedReinvestmentRatio))
Write-Output ("Less normalized combined reinvestment:        {0:N0}" -f $normalizedReinvestment)
Write-Output ("Owner cash before net borrowing:              {0:N0}" -f $normalizedOwnerCashBeforeBorrowing)
Write-Output ("Owner-cash margin before net borrowing:       {0}" -f (Pct $normalizedOwnerCashMarginBeforeBorrowing))

$brazeAnnualizedRevenue = $brazeLatestQuarterRevenue * [decimal]4
$brazeEvToAnnualizedRevenue = $brazeEnterpriseValue / $brazeAnnualizedRevenue
$brazeCostAsTtmRevenue = $brazeEnterpriseValue / $revenue

Write-Output ''
Write-Output 'Acquisition-treadmill sizing'
Write-Output ("Braze annualized latest-quarter revenue:      {0:N1}" -f $brazeAnnualizedRevenue)
Write-Output ("Braze EV / annualized revenue:                {0:N2}x" -f $brazeEvToAnnualizedRevenue)
Write-Output ("Braze EV / Salesforce TTM revenue:            {0}" -f (Pct $brazeCostAsTtmRevenue))
foreach ($growthPoints in @([decimal]0.03, [decimal]0.04, [decimal]0.05)) {
    $purchaseSpendRatio = $growthPoints * $brazeEvToAnnualizedRevenue
    $postAcquisitionOwnerCashMargin = $normalizedOwnerCashMarginBeforeBorrowing - $purchaseSpendRatio
    Write-Output ("At {0} acquired growth and {1:N2}x sales, acquisition spend/revenue = {2}; baseline owner cash less spend = {3}" -f (Pct $growthPoints),$brazeEvToAnnualizedRevenue,(Pct $purchaseSpendRatio),(Pct $postAcquisitionOwnerCashMargin))
}

$probabilitySum = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probabilitySum += $entry.Value
}
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) {
    $probabilityDifference = -$probabilityDifference
}

Write-Output ''
Write-Output 'Outcome probabilities'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0,-28} {1}" -f $entry.Key,(Pct $entry.Value))
}
Write-Output ("Sum: {0:N12}; absolute difference from 1: {1:N12}; within 1e-9: {2}" -f $probabilitySum,$probabilityDifference,($probabilityDifference -le [decimal]0.000000001))
$distressProbability = $probabilities.O5_DebtRestructuring + $probabilities.O6_Liquidation
$solventProbability = [decimal]1 - $distressProbability
$solventNoBypassProbability = $solventProbability - $probabilities.O4_PlatformBypass
Write-Output ("P(distress): {0}; P(solvent): {1}" -f (Pct $distressProbability),(Pct $solventProbability))
Write-Output ("Within solvent futures, P(platform bypass): {0}" -f (Pct ($probabilities.O4_PlatformBypass / $solventProbability)))
Write-Output ("Within solvent, non-bypass futures: Agentic {0}; Workflow {1}; Acquisition {2}" -f (Pct ($probabilities.O1_AgenticControl / $solventNoBypassProbability)),(Pct ($probabilities.O2_WorkflowIncumbent / $solventNoBypassProbability)),(Pct ($probabilities.O3_AcquisitionTreadmill / $solventNoBypassProbability)))

Write-Output ''
Write-Output 'Twelve-month period ends from valuation date'
for ($period = 1; $period -le 10; $period++) {
    Write-Output ("P{0}: {1:yyyy-MM-dd}" -f $period,$valuationDate.AddYears($period))
}
