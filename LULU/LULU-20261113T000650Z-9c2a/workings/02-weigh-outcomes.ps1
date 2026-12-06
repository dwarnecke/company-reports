$ErrorActionPreference = 'Stop'

# All margins are percentages of revenue. These are outcome-level economic
# endpoints for the later model stage, not DCF schedules or fair values.
# Probabilities are subjective judgments from the evidence documented in the
# weigh report.

Write-Output "Arithmetic control: $([decimal]1 + [decimal]2)"

$ttmRevenue = [decimal]11093.955
$ttmOwnerCash = [decimal]1474.237
$ttmOwnerCashMargin = ($ttmOwnerCash / $ttmRevenue) * 100
Write-Output "TTM reported owner-cash margin: $([math]::Round($ttmOwnerCashMargin, 3))%"

$fy2025Revenue = [decimal]11102.600
$fy2026GuidanceLow = [decimal]10350
$fy2026GuidanceHigh = [decimal]10500
$fy2026GuidanceMid = ($fy2026GuidanceLow + $fy2026GuidanceHigh) / [decimal]2
$fy2026GuidanceMidGrowth = (($fy2026GuidanceMid / $fy2025Revenue) - [decimal]1) * [decimal]100
$fy2025OperatingMargin = [decimal]19.911
$guidedOperatingMarginDecline = [decimal]5.3
$tariffRefundOperatingMarginBenefit = [decimal]1.3
$fy2026GuidedOperatingMargin = $fy2025OperatingMargin - $guidedOperatingMarginDecline
$fy2026GuidedOperatingMarginExRefund = $fy2026GuidedOperatingMargin - $tariffRefundOperatingMarginBenefit
Write-Output "FY2026 revenue guidance midpoint: $fy2026GuidanceMid; growth from FY2025: $([math]::Round($fy2026GuidanceMidGrowth, 3))%"
Write-Output "Implied FY2026 operating margin: $fy2026GuidedOperatingMargin%; excluding 130 bp refund benefit: $fy2026GuidedOperatingMarginExRefund%"

$outcomes = @(
    [pscustomobject]@{
        ID = 'O1'; Name = 'Product Renewal'; Probability = [decimal]0.24
        NetMargin = [decimal]15.5; DA = [decimal]4.2; Capex = [decimal]5.5
        WCInvestment = [decimal]0.5; OtherReinvestment = [decimal]0.5
        NetBorrowing = [decimal]0
    }
    [pscustomobject]@{
        ID = 'O2'; Name = 'Global Rebalance'; Probability = [decimal]0.36
        NetMargin = [decimal]12.5; DA = [decimal]4.7; Capex = [decimal]6.0
        WCInvestment = [decimal]0.5; OtherReinvestment = [decimal]0.5
        NetBorrowing = [decimal]0
    }
    [pscustomobject]@{
        ID = 'O3'; Name = 'Managed Contraction'; Probability = [decimal]0.28
        NetMargin = [decimal]9.0; DA = [decimal]5.0; Capex = [decimal]3.8
        WCInvestment = [decimal]0.0; OtherReinvestment = [decimal]0.3
        NetBorrowing = [decimal]0
    }
    [pscustomobject]@{
        ID = 'O4'; Name = 'Brand Unwind'; Probability = [decimal]0.12
        NetMargin = [decimal]3.5; DA = [decimal]5.5; Capex = [decimal]4.0
        WCInvestment = [decimal]0.0; OtherReinvestment = [decimal]0.3
        NetBorrowing = [decimal]0
    }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $ownerCashMargin = $outcome.NetMargin + $outcome.DA - $outcome.Capex -
        $outcome.WCInvestment - $outcome.OtherReinvestment + $outcome.NetBorrowing
    [pscustomobject]@{
        ID = $outcome.ID
        Name = $outcome.Name
        Probability = $outcome.Probability
        NetMarginPct = $outcome.NetMargin
        DAPct = $outcome.DA
        CapexPct = $outcome.Capex
        WCInvestmentPct = $outcome.WCInvestment
        OtherReinvestmentPct = $outcome.OtherReinvestment
        NetBorrowingPct = $outcome.NetBorrowing
        OwnerCashMarginPct = $ownerCashMargin
    } | Format-Table -AutoSize
}

$tolerance = [decimal]0.000000001
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt $tolerance) {
    throw "Probabilities sum to $probabilitySum, not 1 within tolerance $tolerance"
}
Write-Output "Probability sum: $probabilitySum (PASS within 1e-9)"
