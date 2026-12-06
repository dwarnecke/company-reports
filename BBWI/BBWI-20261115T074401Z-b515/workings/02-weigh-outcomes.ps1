# BBWI weigh-stage calculations
# All currency amounts are USD millions unless stated otherwise.
# Sources: FY2025 10-K, Q2 FY2026 10-Q, and Q2 FY2026 earnings presentation.
# Outcome assumptions are judgments for the weigh stage; no discounting or valuation.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function OwnerCashMargin(
    [decimal]$netIncomeMargin,
    [decimal]$depreciationMargin,
    [decimal]$capexMargin,
    [decimal]$workingCapitalInvestmentMargin,
    [decimal]$otherReinvestmentMargin,
    [decimal]$netBorrowingMargin
) {
    return $netIncomeMargin + $depreciationMargin - $capexMargin -
        $workingCapitalInvestmentMargin - $otherReinvestmentMargin + $netBorrowingMargin
}

# Required known-result test.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
"Known test: 2 + 3 = $known"

# Current-guidance anchors.
$fy2025Revenue = [decimal]7291
$fy2026SalesDeclineLow = [decimal]0.04
$fy2026SalesDeclineHigh = [decimal]0.025
$fy2026RevenueLow = $fy2025Revenue * ([decimal]1 - $fy2026SalesDeclineLow)
$fy2026RevenueHigh = $fy2025Revenue * ([decimal]1 - $fy2026SalesDeclineHigh)
$fy2026RevenueMid = ($fy2026RevenueLow + $fy2026RevenueHigh) / [decimal]2
$fy2026AdjustedEpsMid = ([decimal]2.60 + [decimal]2.80) / [decimal]2
$fy2026DilutedShares = [decimal]203
$fy2026AdjustedNetIncomeMid = $fy2026AdjustedEpsMid * $fy2026DilutedShares
$fy2026FreeCashFlowGuide = [decimal]650
$fy2026DebtRepayments = [decimal]534
$fy2026GrossMargin = [decimal]43.3
$fy2026SgaMargin = [decimal]29.6
$fy2026OperatingMargin = $fy2026GrossMargin - $fy2026SgaMargin

"`nCurrent guidance anchors"
"FY2026 revenue range = $('{0:N1}' -f $fy2026RevenueLow) to $('{0:N1}' -f $fy2026RevenueHigh); midpoint = $('{0:N1}' -f $fy2026RevenueMid)"
"Midpoint adjusted net income proxy = $fy2026AdjustedEpsMid EPS * $fy2026DilutedShares shares = $('{0:N1}' -f $fy2026AdjustedNetIncomeMid)"
"Midpoint adjusted net income margin proxy = $('{0:N2}%' -f (Pct $fy2026AdjustedNetIncomeMid $fy2026RevenueMid))"
"Guided adjusted operating margin from gross less SG&A = $('{0:N1}%' -f $fy2026OperatingMargin)"
"Company FCF guidance / revenue midpoint = $('{0:N2}%' -f (Pct $fy2026FreeCashFlowGuide $fy2026RevenueMid))"
"Known FY2026 debt repayments / revenue midpoint = $('{0:N2}%' -f (Pct $fy2026DebtRepayments $fy2026RevenueMid))"
"Company FCF less known debt repayments = $($fy2026FreeCashFlowGuide - $fy2026DebtRepayments)"

# Channel mix and prior-guidance reliability checks.
$q2StoreChange = [decimal]-65
$q2DirectChange = [decimal]8
$q2InternationalOtherChange = [decimal]22
$q2GrowthChannelOffset = $q2DirectChange + $q2InternationalOtherChange
$fy2024Revenue = [decimal]7307
$fy2025InitialGuideLow = $fy2024Revenue * [decimal]1.01
$fy2025Q2GuideLow = $fy2024Revenue * [decimal]1.015
$fy2025ActualRevenue = [decimal]7291
"Q2 direct plus international/other growth offset = $q2GrowthChannelOffset of $(-$q2StoreChange) store decline, or $('{0:N2}%' -f (Pct $q2GrowthChannelOffset (-$q2StoreChange)))"
"FY2025 actual revenue shortfall to initial +1% guide low end = $('{0:N1}' -f ($fy2025InitialGuideLow - $fy2025ActualRevenue))"
"FY2025 actual revenue shortfall to Q2 +1.5% guide low end = $('{0:N1}' -f ($fy2025Q2GuideLow - $fy2025ActualRevenue))"

# Representative normalized owner-cash margins. These are not DCF schedules.
# Each follows: normalized NI + D&A - capex - WC investment - other reinvestment + net borrowing.
# Margins are percentages of revenue. Negative net borrowing means debt repayment.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Marketplace Renewal'; Probability=[decimal]0.25;
        NetIncome=[decimal]10.0; Depreciation=[decimal]3.4; Capex=[decimal]3.3;
        WcInvestment=[decimal]0.4; OtherReinvestment=[decimal]0.3;
        EarlyNetBorrowing=[decimal]-2.5; LateNetBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        Id='O2'; Name='Cost-Led Plateau'; Probability=[decimal]0.44;
        NetIncome=[decimal]8.0; Depreciation=[decimal]3.5; Capex=[decimal]3.3;
        WcInvestment=[decimal]0.2; OtherReinvestment=[decimal]0.3;
        EarlyNetBorrowing=[decimal]-2.5; LateNetBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        Id='O3'; Name='Channel Dilution'; Probability=[decimal]0.21;
        NetIncome=[decimal]5.5; Depreciation=[decimal]3.7; Capex=[decimal]3.0;
        WcInvestment=[decimal]0.0; OtherReinvestment=[decimal]0.5;
        EarlyNetBorrowing=[decimal]0.0; LateNetBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        Id='O4'; Name='Brand Rejection'; Probability=[decimal]0.08;
        NetIncome=[decimal]1.5; Depreciation=[decimal]4.0; Capex=[decimal]2.6;
        WcInvestment=[decimal]-0.5; OtherReinvestment=[decimal]1.0;
        EarlyNetBorrowing=[decimal]1.0; LateNetBorrowing=[decimal]0.0
    },
    [pscustomobject]@{
        Id='O5'; Name='Debt Restructuring'; Probability=[decimal]0.02;
        NetIncome=[decimal]-3.0; Depreciation=[decimal]4.5; Capex=[decimal]1.8;
        WcInvestment=[decimal]1.0; OtherReinvestment=[decimal]1.5;
        EarlyNetBorrowing=[decimal]2.0; LateNetBorrowing=[decimal]0.0
    }
)

$probabilityTotal = [decimal]0
foreach ($o in $outcomes) { $probabilityTotal += $o.Probability }
if ($probabilityTotal -ne [decimal]1.00) { throw "Probabilities sum to $probabilityTotal, not 1.00" }

"`nOutcome probability and representative owner-cash margins"
"ID | Probability | NI | D&A | Capex | WC investment | Other reinvestment | Early net borrowing | Early OCF margin | Late OCF margin"
foreach ($o in $outcomes) {
    $early = OwnerCashMargin $o.NetIncome $o.Depreciation $o.Capex $o.WcInvestment $o.OtherReinvestment $o.EarlyNetBorrowing
    $late = OwnerCashMargin $o.NetIncome $o.Depreciation $o.Capex $o.WcInvestment $o.OtherReinvestment $o.LateNetBorrowing
    "$($o.Id) | $($o.Probability) | $($o.NetIncome)% | $($o.Depreciation)% | $($o.Capex)% | $($o.WcInvestment)% | $($o.OtherReinvestment)% | $($o.EarlyNetBorrowing)% | $early% | $late%"
}
"Probability total = $probabilityTotal"

# Historical margin anchors and savings context.
$fy2023AdjustedOperatingMargin = [decimal]17.30
$fy2024AdjustedOperatingMargin = [decimal]17.33
$fy2025AdjustedOperatingIncome = [decimal]1156
$fy2025AdjustedOperatingMargin = Pct $fy2025AdjustedOperatingIncome $fy2025Revenue
$currentSavingsExpected = [decimal]200
$currentMarketingInvestment = [decimal]35
$currentTariffInputPressure = [decimal]30

"`nSizing anchors"
"FY2023 operating margin = $fy2023AdjustedOperatingMargin%"
"FY2024 operating margin = $fy2024AdjustedOperatingMargin%"
"FY2025 adjusted operating margin = $('{0:N2}%' -f $fy2025AdjustedOperatingMargin)"
"FY2026 guided adjusted operating margin = $('{0:N1}%' -f $fy2026OperatingMargin)"
"Expected FY2026 savings as percent of revenue midpoint = $('{0:N2}%' -f (Pct $currentSavingsExpected $fy2026RevenueMid))"
"Incremental marketing as percent of revenue midpoint = $('{0:N2}%' -f (Pct $currentMarketingInvestment $fy2026RevenueMid))"
"Tariff/input pressure as percent of revenue midpoint = $('{0:N2}%' -f (Pct $currentTariffInputPressure $fy2026RevenueMid))"
