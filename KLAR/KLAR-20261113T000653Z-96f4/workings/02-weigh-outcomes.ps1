# KLAR Stage 02 (Weigh): probability and normalized owner-cash-margin checks
# All currency inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Filing anchors
[decimal]$ttmRevenue = 4039
[decimal]$ttmCommonNetIncome = -142
[decimal]$ttmDA = 92
[decimal]$ttmCapex = 32
[decimal]$ttmWorkingCapitalInvestment = 325
[decimal]$fy2025Revenue = 3507
[decimal]$fy2026RevenueGuideLow = 4080
[decimal]$fy2026RevenueGuideHigh = 4160
[decimal]$fy2026GMVGuideLow = 149000
[decimal]$fy2026GMVGuideHigh = 151000
[decimal]$june2026ConsumerDeposits = 11673
[decimal]$june2026TotalFunding = $june2026ConsumerDeposits / [decimal]0.88
[decimal]$june2026Equity = 2666
[decimal]$possibleMattersLow = 100
[decimal]$possibleMattersHigh = 200
[decimal]$june2026FFGrossReceivables = 3259
[decimal]$june2026FFStage2And3 = 156 + 127
[decimal]$june2026PayLaterGrossReceivables = 5986
[decimal]$june2026PayLaterStage2And3 = 186 + 115
[decimal]$dec2025CET1RatioPct = 15.7
[decimal]$dec2025CET1RequirementPct = 8.6

# Subjective unconditional probabilities chosen from the primary evidence.
$probabilities = [ordered]@{
    'O1 Capital-light network' = [decimal]0.23
    'O2 Deposit-bank expansion' = [decimal]0.39
    'O3 Checkout commoditization' = [decimal]0.24
    'O4 Credit retrenchment' = [decimal]0.11
    'O5 Resolution event' = [decimal]0.03
}

# Normalized owner-cash bridges per $100 of revenue. These are judgments for the
# operating endpoint of each outcome, not DCF schedules. SBC remains in net income.
# "Other reinvestment" includes retained consumer-receivable growth and related
# funding assets. Consumer-deposit growth is included in net borrowing.
$bridges = @(
    [pscustomobject]@{
        ID = 'O1'; Name = 'Capital-light network'; NetIncome = [decimal]12.5;
        DA = [decimal]1.5; Capex = [decimal]0.8; WorkingCapital = [decimal]0.5;
        OtherReinvestment = [decimal]2.7; NetBorrowing = [decimal]0.0
    },
    [pscustomobject]@{
        ID = 'O2'; Name = 'Deposit-bank expansion'; NetIncome = [decimal]10.0;
        DA = [decimal]1.5; Capex = [decimal]0.8; WorkingCapital = [decimal]0.5;
        OtherReinvestment = [decimal]20.0; NetBorrowing = [decimal]17.0
    },
    [pscustomobject]@{
        ID = 'O3'; Name = 'Checkout commoditization'; NetIncome = [decimal]4.0;
        DA = [decimal]2.0; Capex = [decimal]1.0; WorkingCapital = [decimal]0.5;
        OtherReinvestment = [decimal]8.0; NetBorrowing = [decimal]6.0
    },
    [pscustomobject]@{
        ID = 'O4'; Name = 'Credit retrenchment'; NetIncome = [decimal]-1.0;
        DA = [decimal]2.2; Capex = [decimal]1.0; WorkingCapital = [decimal]0.2;
        OtherReinvestment = [decimal]2.0; NetBorrowing = [decimal]1.0
    }
)

function Get-OwnerCashMargin([object]$bridge) {
    return [decimal]$bridge.NetIncome + [decimal]$bridge.DA - [decimal]$bridge.Capex -
        [decimal]$bridge.WorkingCapital - [decimal]$bridge.OtherReinvestment +
        [decimal]$bridge.NetBorrowing
}

# Known arithmetic check required before using the calculations.
[decimal]$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw "Decimal arithmetic check failed: $known" }

[decimal]$probabilitySum = 0
foreach ($probability in $probabilities.Values) {
    $probabilitySum += [decimal]$probability
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

[decimal]$revenueGuideMidpoint = ($fy2026RevenueGuideLow + $fy2026RevenueGuideHigh) / [decimal]2
[decimal]$gmvGuideMidpoint = ($fy2026GMVGuideLow + $fy2026GMVGuideHigh) / [decimal]2
[decimal]$guideRevenueGrowthPct = (($revenueGuideMidpoint / $ttmRevenue) - [decimal]1) * [decimal]100
[decimal]$guideRevenueGrowthVsFY2025Pct = (($revenueGuideMidpoint / $fy2025Revenue) - [decimal]1) * [decimal]100
[decimal]$ttmCoreOwnerCash = $ttmCommonNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment
[decimal]$ttmCoreOwnerCashMarginPct = ($ttmCoreOwnerCash / $ttmRevenue) * [decimal]100
[decimal]$impliedNonDepositFunding = $june2026TotalFunding - $june2026ConsumerDeposits
[decimal]$cet1HeadroomPpt = $dec2025CET1RatioPct - $dec2025CET1RequirementPct
[decimal]$possibleMattersLowPctEquity = ($possibleMattersLow / $june2026Equity) * [decimal]100
[decimal]$possibleMattersHighPctEquity = ($possibleMattersHigh / $june2026Equity) * [decimal]100
[decimal]$ffStage2And3Pct = ($june2026FFStage2And3 / $june2026FFGrossReceivables) * [decimal]100
[decimal]$payLaterStage2And3Pct = ($june2026PayLaterStage2And3 / $june2026PayLaterGrossReceivables) * [decimal]100

Write-Output "Known decimal check: 10 / 4 = $known"
Write-Output ("Probability sum: {0:N10}" -f $probabilitySum)
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:P2}" -f $entry.Key, $entry.Value)
}
Write-Output ''
Write-Output ("FY2026 revenue guidance midpoint: USD {0:N0}m; growth vs FY2025: {1:N2}%; growth vs TTM revenue: {2:N2}%" -f $revenueGuideMidpoint, $guideRevenueGrowthVsFY2025Pct, $guideRevenueGrowthPct)
Write-Output ("FY2026 GMV guidance midpoint: USD {0:N0}m" -f $gmvGuideMidpoint)
Write-Output ("TTM core owner cash before lending/funding: USD {0:N0}m; margin: {1:N2}%" -f $ttmCoreOwnerCash, $ttmCoreOwnerCashMarginPct)
Write-Output ("June 2026 implied total funding at 88% deposits: USD {0:N2}m; implied non-deposit funding: USD {1:N2}m" -f $june2026TotalFunding, $impliedNonDepositFunding)
Write-Output ("December 2025 CET1 headroom over disclosed requirement: {0:N1} percentage points" -f $cet1HeadroomPpt)
Write-Output ("Disclosed USD 100m-200m aggregate possible matters as a share of June 2026 equity: {0:N2}%-{1:N2}%" -f $possibleMattersLowPctEquity, $possibleMattersHighPctEquity)
Write-Output ("June 2026 Stage 2+3 share of gross receivables: Fair Financing {0:N2}%; Pay Later {1:N2}%" -f $ffStage2And3Pct, $payLaterStage2And3Pct)
Write-Output ''
Write-Output 'Normalized owner-cash bridges per $100 revenue:'
foreach ($bridge in $bridges) {
    [decimal]$margin = Get-OwnerCashMargin $bridge
    Write-Output ("{0} {1}: NI {2:N1} + D&A {3:N1} - capex {4:N1} - WC {5:N1} - other reinvestment {6:N1} + net borrowing {7:N1} = owner cash {8:N1} ({8:N1}% margin)" -f
        $bridge.ID, $bridge.Name, $bridge.NetIncome, $bridge.DA, $bridge.Capex,
        $bridge.WorkingCapital, $bridge.OtherReinvestment, $bridge.NetBorrowing, $margin)
}
Write-Output 'O5 Resolution event: no going-concern owner-cash margin; model as an equity recovery after recapitalization, restructuring, or bank resolution.'
