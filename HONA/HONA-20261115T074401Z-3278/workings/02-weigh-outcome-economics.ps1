# HONA Stage 02 (Weigh): outcome economics and probability checks
# All monetary amounts are USD billions unless otherwise stated.
# All ratios are percentages of revenue. Inputs are stated here so a later
# stage can change them and rerun the calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Arithmetic sanity check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

# Primary-source starting point: 2025 Form 10 adjusted net sales used at the
# June 2026 Investor Day (17.716). Management's 2030 organic-sales target is
# a 6%-8% CAGR from 2025.
$baseRevenue2025 = [decimal]17.716
$targetGrowthLow = [decimal]0.06
$targetGrowthHigh = [decimal]0.08

function Get-CompoundedAmount {
    param(
        [decimal]$Amount,
        [decimal]$Rate,
        [int]$Years
    )
    $factor = [decimal]1
    1..$Years | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return $Amount * $factor
}

$targetRevenue2030Low = Get-CompoundedAmount -Amount $baseRevenue2025 -Rate $targetGrowthLow -Years 5
$targetRevenue2030High = Get-CompoundedAmount -Amount $baseRevenue2025 -Rate $targetGrowthHigh -Years 5
$managementFcfTarget = [decimal]4.0
$targetFcfMarginAtLowRevenue = $managementFcfTarget / $targetRevenue2030Low * [decimal]100
$targetFcfMarginAtHighRevenue = $managementFcfTarget / $targetRevenue2030High * [decimal]100

# Outcome probabilities are unconditional judgments based only on primary
# company, regulator/government and counterparty evidence. They deliberately
# exclude the share quote and external analyst forecasts.
$probabilities = [ordered]@{
    O1 = [decimal]0.25 # Platform compounding
    O2 = [decimal]0.49 # Installed-base conversion
    O3 = [decimal]0.20 # Supplier trap
    O4 = [decimal]0.05 # Franchise erosion
    O5 = [decimal]0.01 # Debt restructuring
}
$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum, not 1." }

# Normalized steady-state owner-cash margin bridge under the policy:
# net income attributable to common + D&A - capex - working-capital investment
# - other identified reinvestment + net borrowing. SBC remains an expense.
# These are outcome assumptions (judgments), not sourced historical facts.
$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Platform compounding'; NetIncome=[decimal]15.0; DA=[decimal]2.5; Capex=[decimal]3.0; WCInvestment=[decimal]0.8; OtherReinvestment=[decimal]0.7; NetBorrowing=[decimal]-1.0},
    [pscustomobject]@{ID='O2'; Name='Installed-base conversion'; NetIncome=[decimal]12.5; DA=[decimal]2.5; Capex=[decimal]2.8; WCInvestment=[decimal]0.6; OtherReinvestment=[decimal]0.6; NetBorrowing=[decimal]-0.8},
    [pscustomobject]@{ID='O3'; Name='Supplier trap'; NetIncome=[decimal]8.0; DA=[decimal]2.7; Capex=[decimal]3.5; WCInvestment=[decimal]1.2; OtherReinvestment=[decimal]0.8; NetBorrowing=[decimal]0.0},
    [pscustomobject]@{ID='O4'; Name='Franchise erosion'; NetIncome=[decimal]2.0; DA=[decimal]2.8; Capex=[decimal]2.5; WCInvestment=[decimal]-0.8; OtherReinvestment=[decimal]1.2; NetBorrowing=[decimal]0.5},
    [pscustomobject]@{ID='O5'; Name='Debt restructuring'; NetIncome=[decimal]-8.0; DA=[decimal]3.0; Capex=[decimal]1.5; WCInvestment=[decimal]-3.0; OtherReinvestment=[decimal]3.0; NetBorrowing=[decimal]0.0}
)

$results = foreach ($outcome in $outcomes) {
    $preFinancing = $outcome.NetIncome + $outcome.DA - $outcome.Capex - $outcome.WCInvestment - $outcome.OtherReinvestment
    $ownerCash = $preFinancing + $outcome.NetBorrowing
    [pscustomobject]@{
        ID = $outcome.ID
        Name = $outcome.Name
        Probability = $probabilities[$outcome.ID]
        NetIncomeMargin = $outcome.NetIncome
        DAMargin = $outcome.DA
        CapexMargin = $outcome.Capex
        WCInvestmentMargin = $outcome.WCInvestment
        OtherReinvestmentMargin = $outcome.OtherReinvestment
        NetBorrowingMargin = $outcome.NetBorrowing
        PreFinancingOwnerCashMargin = $preFinancing
        OwnerCashMargin = $ownerCash
    }
}

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output ("2025 adjusted revenue input: {0:N3}" -f $baseRevenue2025)
Write-Output ("2030 revenue implied by 6% CAGR: {0:N3}" -f $targetRevenue2030Low)
Write-Output ("2030 revenue implied by 8% CAGR: {0:N3}" -f $targetRevenue2030High)
Write-Output ("Management >4.0 FCF target / low implied revenue: >{0:N2}%" -f $targetFcfMarginAtLowRevenue)
Write-Output ("Management >4.0 FCF target / high implied revenue: >{0:N2}%" -f $targetFcfMarginAtHighRevenue)
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
Write-Output 'ID|Name|Probability|NI%|D&A%|Capex%|WC investment%|Other reinvestment%|Net borrowing%|Pre-financing owner cash%|Owner cash%'
foreach ($result in $results) {
    Write-Output ("{0}|{1}|{2:N2}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}" -f `
        $result.ID, $result.Name, $result.Probability, $result.NetIncomeMargin, $result.DAMargin, $result.CapexMargin, `
        $result.WCInvestmentMargin, $result.OtherReinvestmentMargin, $result.NetBorrowingMargin, `
        $result.PreFinancingOwnerCashMargin, $result.OwnerCashMargin)
}
