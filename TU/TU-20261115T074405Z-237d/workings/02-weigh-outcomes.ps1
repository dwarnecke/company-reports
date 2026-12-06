$ErrorActionPreference = 'Stop'

# TELUS Stage: Weigh calculations. CAD millions except ratios.
# Baseline inputs are the TTM results from 01-research-telus-baseline.ps1.
# Adjusted net income is TELUS's non-GAAP normalization proxy: Q4 2025 plus
# Q1-Q3 2026. Outcome component margins are research judgments, not guidance.

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$ttmRevenue = [decimal]20159
$adjustedNetIncomeProxy = [decimal]311 + [decimal]356 + [decimal]254 + [decimal]251
$ttmDA = [decimal]4062
$ttmCapex = [decimal]2679
$ttmWCInvestment = [decimal]-334
$ttmOtherReinvestment = [decimal]587
$ttmNetBorrowing = [decimal]198

function Owner-Cash([decimal]$ni,[decimal]$da,[decimal]$capex,[decimal]$wc,[decimal]$other,[decimal]$netBorrowing) {
    return $ni + $da - $capex - $wc - $other + $netBorrowing
}

$normalizedProxy = Owner-Cash $adjustedNetIncomeProxy $ttmDA $ttmCapex $ttmWCInvestment $ttmOtherReinvestment $ttmNetBorrowing
$zeroBorrowingProxy = Owner-Cash $adjustedNetIncomeProxy $ttmDA $ttmCapex $ttmWCInvestment $ttmOtherReinvestment ([decimal]0)
$zeroBorrowingAndWCReleaseProxy = Owner-Cash $adjustedNetIncomeProxy $ttmDA $ttmCapex ([decimal]0) $ttmOtherReinvestment ([decimal]0)

Write-Output 'Known check: 2 + 3 = 5'
Write-Output 'TTM normalized owner-cash proxy'
'Adjusted NI proxy: Q4 2025 311 + Q1 2026 356 + Q2 2026 254 + Q3 2026 251 = {0:N0}' -f $adjustedNetIncomeProxy
'With actual net borrowing: {0:N0} + {1:N0} - {2:N0} - ({3:N0}) - {4:N0} + {5:N0} = {6:N0}; margin {7:N2}%' -f $adjustedNetIncomeProxy,$ttmDA,$ttmCapex,$ttmWCInvestment,$ttmOtherReinvestment,$ttmNetBorrowing,$normalizedProxy,([decimal]100*$normalizedProxy/$ttmRevenue)
'With zero net borrowing: {0:N0}; margin {1:N2}%' -f $zeroBorrowingProxy,([decimal]100*$zeroBorrowingProxy/$ttmRevenue)
'With zero net borrowing and no TTM working-capital release: {0:N0}; margin {1:N2}%' -f $zeroBorrowingAndWCReleaseProxy,([decimal]100*$zeroBorrowingAndWCReleaseProxy/$ttmRevenue)

$efficiencyRunRate = [decimal]900
$efficiencyInvestment = [decimal]150
$currentNetDebt = [decimal]25981
$currentLeverage = [decimal]3.6
$targetLeverage = [decimal]3.0
$impliedAdjustedEBITDA = $currentNetDebt / $currentLeverage
$flatEBITDATargetDebt = $targetLeverage * $impliedAdjustedEBITDA
$flatEBITDADebtReduction = $currentNetDebt - $flatEBITDATargetDebt
$aiThreeYearRevenue = [decimal]500
$oldAIRevenueBase = [decimal]800
$oldAIRevenueTarget = [decimal]2000
Write-Output ''
Write-Output 'Management-target sizing checks'
'$900m efficiency run-rate / TTM revenue = {0:N2}%; $150m stated investment / run-rate savings = {1:N2}%' -f ([decimal]100*$efficiencyRunRate/$ttmRevenue),([decimal]100*$efficiencyInvestment/$efficiencyRunRate)
'At unchanged Adjusted EBITDA: implied EBITDA {0:N0}; 3.0x target debt {1:N0}; debt reduction from 25,981 = {2:N0}' -f $impliedAdjustedEBITDA,$flatEBITDATargetDebt,$flatEBITDADebtReduction
'$500m cumulative AI-infrastructure revenue / 3 years = {0:N2} annual average, or {1:N2}% of TTM revenue' -f ($aiThreeYearRevenue/[decimal]3),([decimal]100*($aiThreeYearRevenue/[decimal]3)/$ttmRevenue)
'Prior AI-enabling target increase: 2,000 - 800 = {0:N0}, or {1:N2}% of TTM revenue' -f ($oldAIRevenueTarget-$oldAIRevenueBase),([decimal]100*($oldAIRevenueTarget-$oldAIRevenueBase)/$ttmRevenue)

# Outcomes are mutually exclusive under the precedence rules in the report.
$outcomes = @(
    [ordered]@{ID='O1'; Name='Asset-led refocus'; Probability=[decimal]'0.36'; NIMargin=[decimal]'6.50'; DAMargin=[decimal]'16.00'; CapexMargin=[decimal]'10.00'; WCMargin=[decimal]'0.25'; OtherMargin=[decimal]'0.50'; NetBorrowingMargin=[decimal]'-2.25'; MarginLow=[decimal]'8.00'; MarginHigh=[decimal]'11.00'},
    [ordered]@{ID='O2'; Name='Cost-led repair'; Probability=[decimal]'0.32'; NIMargin=[decimal]'7.00'; DAMargin=[decimal]'17.00'; CapexMargin=[decimal]'10.50'; WCMargin=[decimal]'0.25'; OtherMargin=[decimal]'0.50'; NetBorrowingMargin=[decimal]'-2.00'; MarginLow=[decimal]'9.00'; MarginHigh=[decimal]'12.00'},
    [ordered]@{ID='O3'; Name='AI infrastructure scale'; Probability=[decimal]'0.11'; NIMargin=[decimal]'8.00'; DAMargin=[decimal]'17.00'; CapexMargin=[decimal]'11.50'; WCMargin=[decimal]'0.50'; OtherMargin=[decimal]'0.75'; NetBorrowingMargin=[decimal]'-1.00'; MarginLow=[decimal]'10.00'; MarginHigh=[decimal]'14.00'},
    [ordered]@{ID='O4'; Name='Competitive erosion'; Probability=[decimal]'0.18'; NIMargin=[decimal]'3.50'; DAMargin=[decimal]'16.00'; CapexMargin=[decimal]'12.00'; WCMargin=[decimal]'0.75'; OtherMargin=[decimal]'1.00'; NetBorrowingMargin=[decimal]'0.50'; MarginLow=[decimal]'3.00'; MarginHigh=[decimal]'8.00'},
    [ordered]@{ID='O5'; Name='Funding restructuring'; Probability=[decimal]'0.03'; NIMargin=[decimal]'0.00'; DAMargin=[decimal]'14.00'; CapexMargin=[decimal]'9.00'; WCMargin=[decimal]'1.00'; OtherMargin=[decimal]'1.00'; NetBorrowingMargin=[decimal]'-5.00'; MarginLow=[decimal]'-5.00'; MarginHigh=[decimal]'0.00'}
)

$probabilityTotal = [decimal]0
$weightedRepresentativeMargin = [decimal]0
Write-Output ''
Write-Output 'Outcome probability and owner-cash-margin checks'
Write-Output 'ID Probability NI% D&A% Capex% WC% Other% NetBorrowing% OwnerCash% Range'
foreach ($o in $outcomes) {
    $margin = $o.NIMargin + $o.DAMargin - $o.CapexMargin - $o.WCMargin - $o.OtherMargin + $o.NetBorrowingMargin
    $probabilityTotal += $o.Probability
    $weightedRepresentativeMargin += $o.Probability * $margin
    '{0} {1:N2} {2:N2} {3:N2} {4:N2} {5:N2} {6:N2} {7:N2} {8:N2} {9:N2}% to {10:N2}%' -f $o.ID,$o.Probability,$o.NIMargin,$o.DAMargin,$o.CapexMargin,$o.WCMargin,$o.OtherMargin,$o.NetBorrowingMargin,$margin,$o.MarginLow,$o.MarginHigh
}

if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 0.000000001) {
    throw ('Probabilities do not sum to one: {0}' -f $probabilityTotal)
}
'Probability total: {0:N9}' -f $probabilityTotal
'Probability-weighted representative owner-cash margin (diagnostic only, not a DCF input): {0:N4}%' -f $weightedRepresentativeMargin
