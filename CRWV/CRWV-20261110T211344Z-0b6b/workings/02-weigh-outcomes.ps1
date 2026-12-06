# CoreWeave (CRWV) weigh-stage calculations
# Units: USD millions except ratios and probabilities.
# This script sizes outcome economics; it does not build a DCF or calculate fair value.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { throw 'Percent denominator cannot be zero.' }
    return ($numerator / $denominator) * [decimal]100
}

function F2([decimal]$value) { return $value.ToString('N2') }

# Required decimal-arithmetic smoke test.
$test = ([decimal]7 / [decimal]4) + [decimal]0.25
if ($test -ne [decimal]2) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal arithmetic test: (7 / 4) + 0.25 = $test (PASS)"

# Forecast periods are twelve-month periods from the valuation date, not fiscal years.
$valuationDate = [datetime]'2026-11-10'
Write-Output ''
Write-Output 'Forecast period ends'
1..10 | ForEach-Object {
    Write-Output ("P{0}: {1}" -f $_, $valuationDate.AddYears($_).ToString('yyyy-MM-dd'))
}

# Latest company outlook available at the research cutoff (November 10, 2026).
$fyRevenueLow = [decimal]13000
$fyRevenueHigh = [decimal]13300
$fyAdjustedOperatingIncomeLow = [decimal]1275
$fyAdjustedOperatingIncomeHigh = [decimal]1375
$fyCapexLow = [decimal]37000
$fyCapexHigh = [decimal]39000
$q4InterestLow = [decimal]1050
$q4InterestHigh = [decimal]1150
$q3Backlog = [decimal]132500
$q3ActiveGW = [decimal]1.7
$q3ContractedGW = [decimal]4.6

$fyRevenueMid = ($fyRevenueLow + $fyRevenueHigh) / [decimal]2
$fyAdjustedOperatingIncomeMid = ($fyAdjustedOperatingIncomeLow + $fyAdjustedOperatingIncomeHigh) / [decimal]2
$fyCapexMid = ($fyCapexLow + $fyCapexHigh) / [decimal]2
$q4InterestMid = ($q4InterestLow + $q4InterestHigh) / [decimal]2

Write-Output ''
Write-Output 'Latest outlook midpoint diagnostics'
Write-Output ("FY2026 revenue midpoint: ({0} + {1}) / 2 = {2}" -f (F2 $fyRevenueLow),(F2 $fyRevenueHigh),(F2 $fyRevenueMid))
Write-Output ("FY2026 adjusted operating-income midpoint margin: {0} / {1} = {2}%" -f (F2 $fyAdjustedOperatingIncomeMid),(F2 $fyRevenueMid),(F2 (Pct $fyAdjustedOperatingIncomeMid $fyRevenueMid)))
Write-Output ("FY2026 company-defined capex midpoint / revenue midpoint: {0} / {1} = {2}%" -f (F2 $fyCapexMid),(F2 $fyRevenueMid),(F2 (Pct $fyCapexMid $fyRevenueMid)))
Write-Output ("Q4 interest-expense guidance midpoint: ({0} + {1}) / 2 = {2}" -f (F2 $q4InterestLow),(F2 $q4InterestHigh),(F2 $q4InterestMid))
Write-Output ("Contracted / active power: {0} / {1} = {2}x" -f (F2 $q3ContractedGW),(F2 $q3ActiveGW),(F2 ($q3ContractedGW/$q3ActiveGW)))
Write-Output ("Backlog / FY2026 revenue midpoint: {0} / {1} = {2}x" -f (F2 $q3Backlog),(F2 $fyRevenueMid),(F2 ($q3Backlog/$fyRevenueMid)))

# TTM diagnostic carried from 01-research-baseline.ps1. Net income is reported,
# not normalized, and no other identified reinvestment is included; therefore this
# is a financing-dependence diagnostic, not a normalized owner-cash result.
$ttmRevenue = [decimal]7590
$ttmReportedNetIncomeCommon = [decimal]-1928
$ttmDA = [decimal]3991
$ttmCashCapex = [decimal]20566
$ttmWCInvestment = [decimal]-3680
$ttmOtherReinvestment = [decimal]0
$ttmNetBorrowing = [decimal]17137
$ttmBeforeNetBorrowing = $ttmReportedNetIncomeCommon + $ttmDA - $ttmCashCapex - $ttmWCInvestment - $ttmOtherReinvestment
$ttmAfterNetBorrowing = $ttmBeforeNetBorrowing + $ttmNetBorrowing

Write-Output ''
Write-Output 'TTM reported-income financing diagnostic (not normalized owner cash)'
Write-Output ("Before net borrowing: {0} + {1} - {2} - ({3}) - {4} = {5}; margin = {6}%" -f (F2 $ttmReportedNetIncomeCommon),(F2 $ttmDA),(F2 $ttmCashCapex),(F2 $ttmWCInvestment),(F2 $ttmOtherReinvestment),(F2 $ttmBeforeNetBorrowing),(F2 (Pct $ttmBeforeNetBorrowing $ttmRevenue)))
Write-Output ("After net borrowing: {0} + {1} = {2}; margin = {3}%" -f (F2 $ttmBeforeNetBorrowing),(F2 $ttmNetBorrowing),(F2 $ttmAfterNetBorrowing),(F2 (Pct $ttmAfterNetBorrowing $ttmRevenue)))

# Outcome sizing inputs are subjective judgments expressed as percentages of revenue.
# Owner-cash margin = normalized NI + D&A - cash capex - WC investment
#                     - other reinvestment + net borrowing.
$economics = @(
    [pscustomobject]@{ ID='O1'; Window='P8-P10'; NormalizedNI=[decimal]15; DA=[decimal]27; CashCapex=[decimal]26; WCInvestment=[decimal]1.5; OtherReinvestment=[decimal]0.5; NetBorrowing=[decimal]-1; RangeLow=[decimal]10; RangeHigh=[decimal]16 },
    [pscustomobject]@{ ID='O2'; Window='P8-P10'; NormalizedNI=[decimal]7; DA=[decimal]31; CashCapex=[decimal]30; WCInvestment=[decimal]1; OtherReinvestment=[decimal]0.5; NetBorrowing=[decimal]-1; RangeLow=[decimal]3; RangeHigh=[decimal]8 },
    [pscustomobject]@{ ID='O3'; Window='P8-P10'; NormalizedNI=[decimal]2; DA=[decimal]36; CashCapex=[decimal]44; WCInvestment=[decimal]0.5; OtherReinvestment=[decimal]0.5; NetBorrowing=[decimal]6; RangeLow=[decimal]-5; RangeHigh=[decimal]2 },
    [pscustomobject]@{ ID='O4'; Window='trigger/P1-P3'; NormalizedNI=[decimal]-15; DA=[decimal]30; CashCapex=[decimal]20; WCInvestment=[decimal]5; OtherReinvestment=[decimal]2; NetBorrowing=[decimal]-5; RangeLow=[decimal]-25; RangeHigh=[decimal]-10 },
    [pscustomobject]@{ ID='O4'; Window='P8-P10 downsized'; NormalizedNI=[decimal]-3; DA=[decimal]32; CashCapex=[decimal]19; WCInvestment=[decimal]4; OtherReinvestment=[decimal]1; NetBorrowing=[decimal]-4; RangeLow=[decimal]-3; RangeHigh=[decimal]3 },
    [pscustomobject]@{ ID='O5'; Window='pre-resolution'; NormalizedNI=[decimal]-20; DA=[decimal]30; CashCapex=[decimal]22; WCInvestment=[decimal]5; OtherReinvestment=[decimal]2; NetBorrowing=[decimal]-8; RangeLow=[decimal]-35; RangeHigh=[decimal]-15 }
)

Write-Output ''
Write-Output 'Outcome owner-cash margin bridge (percent of revenue)'
Write-Output 'ID | Window | NI | D&A | cash capex | WC investment | other reinvestment | net borrowing | central margin | judgment range'
foreach ($row in $economics) {
    $margin = $row.NormalizedNI + $row.DA - $row.CashCapex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
    if ($margin -lt $row.RangeLow -or $margin -gt $row.RangeHigh) { throw "Central margin outside judgment range for $($row.ID) $($row.Window)" }
    Write-Output ("{0} | {1} | {2}% | {3}% | {4}% | {5}% | {6}% | {7}% | {8}% | {9}% to {10}%" -f $row.ID,$row.Window,(F2 $row.NormalizedNI),(F2 $row.DA),(F2 $row.CashCapex),(F2 $row.WCInvestment),(F2 $row.OtherReinvestment),(F2 $row.NetBorrowing),(F2 $margin),(F2 $row.RangeLow),(F2 $row.RangeHigh))
}

# Subjective unconditional probabilities set from primary evidence; no normalization.
$probabilities = [ordered]@{
    O1 = [decimal]0.14
    O2 = [decimal]0.29
    O3 = [decimal]0.33
    O4 = [decimal]0.14
    O5 = [decimal]0.10
}
$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilitySum += [decimal]$probability }
$tolerance = [decimal]0.000000001
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt [double]$tolerance) {
    throw "Probability sum $probabilitySum is outside tolerance."
}

Write-Output ''
Write-Output 'Outcome probabilities'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1}%" -f $entry.Key,(F2 ([decimal]$entry.Value * [decimal]100)))
}
Write-Output ("Sum: {0} ({1}%) PASS" -f $probabilitySum,(F2 ($probabilitySum*[decimal]100)))
