# CoreWeave (CRWV) weigh-stage calculations
# All monetary inputs are USD millions unless stated otherwise.
# Sourced inputs are stated first; outcome assumptions are labeled judgments.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Primary-source inputs: research-stage TTM bridge and Q3 2026 company materials.
$ttmRevenue = [decimal]9886
$ttmCommonNetIncome = [decimal]-2527
$ttmDA = [decimal]5250
$ttmCashCapex = [decimal]27618
$ttmWorkingCapitalInvestment = [decimal]-2470
$ttmNetBorrowing = [decimal]23377

$q3Revenue = [decimal]3661
$q3OperatingIncome = [decimal]207
$q3AdjustedEbitda = [decimal]2256
$q3InterestExpense = [decimal]846
$septemberDebt = [decimal]46873
$septemberCash = [decimal]4122
$septemberMarketableSecurities = [decimal]62
$septemberRestrictedCash = [decimal]2282

$q4_2025AdjustedEbitda = [decimal]898
$q1_2026AdjustedEbitda = [decimal]1157
$q2_2026AdjustedEbitda = [decimal]1510
$q3_2026AdjustedEbitda = [decimal]2256
$q4_2025Interest = [decimal]388
$q1_2026Interest = [decimal]536
$q2_2026Interest = [decimal]640
$q3_2026Interest = [decimal]846

$revenueBacklogBillions = [decimal]132.5
$backlogWithin24Months = [decimal]0.39
$backlogMonths25To48 = [decimal]0.40
$backlogAfter48Months = [decimal]0.21
$activePowerGW = [decimal]1.7
$contractedPowerGW = [decimal]4.6

$fy2026RevenueGuideLow = [decimal]13000
$fy2026RevenueGuideHigh = [decimal]13300
$fy2026CapexGuideLow = [decimal]37000
$fy2026CapexGuideHigh = [decimal]39000
$nineMonthCompanyCapex = [decimal]30650

# Unconditional outcome probabilities: subjective judgments from primary evidence.
$probabilities = [ordered]@{
    'P1 Platform flywheel'  = [decimal]0.17
    'P2 Fleet harvest'      = [decimal]0.30
    'P3 Capital treadmill'  = [decimal]0.28
    'P4 Capacity mismatch'  = [decimal]0.17
    'P5 Restructuring'      = [decimal]0.08
}

# Outcome owner-cash assumptions as percentages of revenue.
# Bridge: normalized common NI + D&A - capex - WC investment - other reinvestment
#         + net borrowing. SBC remains in net income and is not added back.
$ownerCashAssumptions = @(
    [pscustomobject]@{ ID='P1'; Period='Years 8-10'; NetIncome=[decimal]15.0; DA=[decimal]18.0; Capex=[decimal]21.0; WC=[decimal]0.5; Other=[decimal]0.5; NetBorrowing=[decimal]1.0 },
    [pscustomobject]@{ ID='P2'; Period='Years 8-10'; NetIncome=[decimal]9.0;  DA=[decimal]28.0; Capex=[decimal]31.0; WC=[decimal]0.0; Other=[decimal]0.5; NetBorrowing=[decimal]2.0 },
    [pscustomobject]@{ ID='P3'; Period='Years 8-10'; NetIncome=[decimal]3.0;  DA=[decimal]34.0; Capex=[decimal]38.0; WC=[decimal]0.0; Other=[decimal]0.5; NetBorrowing=[decimal]3.0 },
    [pscustomobject]@{ ID='P4'; Period='Reset years'; NetIncome=[decimal]-5.0; DA=[decimal]40.0; Capex=[decimal]22.0; WC=[decimal]2.0; Other=[decimal]0.5; NetBorrowing=[decimal]-12.0 },
    [pscustomobject]@{ ID='P4'; Period='Post-reset'; NetIncome=[decimal]2.0;  DA=[decimal]25.0; Capex=[decimal]24.0; WC=[decimal]0.0; Other=[decimal]0.5; NetBorrowing=[decimal]-0.5 },
    [pscustomobject]@{ ID='P5'; Period='Pre-filing stress'; NetIncome=[decimal]-12.0; DA=[decimal]40.0; Capex=[decimal]15.0; WC=[decimal]5.0; Other=[decimal]0.5; NetBorrowing=[decimal]-20.0 }
)

function Percent([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }

$ttmAdjustedEbitda = $q4_2025AdjustedEbitda + $q1_2026AdjustedEbitda + $q2_2026AdjustedEbitda + $q3_2026AdjustedEbitda
$ttmInterest = $q4_2025Interest + $q1_2026Interest + $q2_2026Interest + $q3_2026Interest
$netDebtBeforeMinimumCash = $septemberDebt - $septemberCash - $septemberMarketableSecurities
$inactiveContractedPower = $contractedPowerGW - $activePowerGW
$fy2026RevenueGuideMid = ($fy2026RevenueGuideLow + $fy2026RevenueGuideHigh) / [decimal]2
$q4ImpliedRevenueAtGuideMid = $fy2026RevenueGuideMid - [decimal]8314
$q4CompanyCapexLow = $fy2026CapexGuideLow - $nineMonthCompanyCapex
$q4CompanyCapexHigh = $fy2026CapexGuideHigh - $nineMonthCompanyCapex

Write-Output 'Evidence-derived checks'
Write-Output ("TTM adjusted EBITDA = {0:N0}" -f $ttmAdjustedEbitda)
Write-Output ("TTM interest expense = {0:N0}" -f $ttmInterest)
Write-Output ("Gross debt / TTM adjusted EBITDA = {0:N2}x" -f ($septemberDebt / $ttmAdjustedEbitda))
Write-Output ("Net debt before minimum cash / TTM adjusted EBITDA = {0:N2}x" -f ($netDebtBeforeMinimumCash / $ttmAdjustedEbitda))
Write-Output ("TTM adjusted EBITDA / TTM interest = {0:N2}x" -f ($ttmAdjustedEbitda / $ttmInterest))
Write-Output ("Q3 GAAP operating income / interest = {0:N2}x" -f ($q3OperatingIncome / $q3InterestExpense))
Write-Output ("Q3 adjusted EBITDA / interest = {0:N2}x" -f ($q3AdjustedEbitda / $q3InterestExpense))
Write-Output ("Contracted but inactive power = {0:N1} GW ({1:N2}% of contracted)" -f $inactiveContractedPower, (Percent $inactiveContractedPower $contractedPowerGW))
Write-Output ("Backlog expected <24 months = USD {0:N3}bn" -f ($revenueBacklogBillions * $backlogWithin24Months))
Write-Output ("Backlog expected months 25-48 = USD {0:N3}bn" -f ($revenueBacklogBillions * $backlogMonths25To48))
Write-Output ("Backlog expected >48 months = USD {0:N3}bn" -f ($revenueBacklogBillions * $backlogAfter48Months))
Write-Output ("FY2026 revenue guide midpoint = USD {0:N0}; implied Q4 revenue = USD {1:N0}" -f $fy2026RevenueGuideMid, $q4ImpliedRevenueAtGuideMid)
Write-Output ("Q4 company-defined capex implied by FY guide = USD {0:N0} to USD {1:N0}" -f $q4CompanyCapexLow, $q4CompanyCapexHigh)
Write-Output ("TTM mechanical owner-cash bridge before other reinvestment = USD {0:N0}" -f ($ttmCommonNetIncome + $ttmDA - $ttmCashCapex - $ttmWorkingCapitalInvestment + $ttmNetBorrowing))
Write-Output ''

Write-Output 'Probability check'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:P2}" -f $entry.Key, $entry.Value)
}
Write-Output ("Sum = {0:N12}" -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Probabilities do not sum to one: $probabilitySum"
}
Write-Output ''

Write-Output 'Owner-cash margin bridges (judgmental outcome inputs)'
foreach ($row in $ownerCashAssumptions) {
    $ownerCashMargin = $row.NetIncome + $row.DA - $row.Capex - $row.WC - $row.Other + $row.NetBorrowing
    Write-Output ("{0} {1}: {2:N1} + {3:N1} - {4:N1} - {5:N1} - {6:N1} + {7:N1} = {8:N1}%" -f $row.ID, $row.Period, $row.NetIncome, $row.DA, $row.Capex, $row.WC, $row.Other, $row.NetBorrowing, $ownerCashMargin)
}
