$ErrorActionPreference = 'Stop'

# Outcome values and probabilities as displayed in the final review table.
$outcomeNames = 'Integrated Continuity','Siri Monetization','App Fee Reset','Search Payment Reset','Ecosystem Unbundles','Financial Restructuring'
[decimal[]]$probabilities = .50,.15,.15,.10,.09,.01
[decimal[]]$fairValues = 151.09,167.23,141.22,139.50,71.80,0.00
$sensitivities = @(
    ,([decimal[]](176.48,132.25,144.28,149.65))
    ,([decimal[]](197.42,145.14,158.93,163.26))
    ,([decimal[]](164.51,123.92,134.36,140.98))
    ,([decimal[]](162.53,122.38,132.70,138.51))
    ,([decimal[]](79.23,65.77,69.02,68.45))
    ,([decimal[]](0,0,0,0))
)

# FY2026 Form 10-K, Note 14. USD millions.
$segments = 'Americas','Europe','Greater China','Japan','Rest of Asia Pacific'
[decimal]$companyRevenue = 478834
[decimal[]]$segmentRevenue = 198083,127604,82378,30908,39861
[decimal[]]$priorSegmentRevenue = 178353,111032,64377,28703,33696
[decimal[]]$segmentOperatingIncome = 86008,58098,35326,14650,18386
[decimal]$corporateCost = 54405
[decimal]$operatingIncome = 158063
[decimal]$iphoneRevenue = 254098
[decimal]$priorIphoneRevenue = 209586
[decimal]$priorCompanyRevenue = 416161
[decimal]$septemberFinancingDebt = 81567
[decimal]$septemberInvestedCapital = 86725

# The market rate was selected before retrieving the quote and does not enter fair value.
[decimal]$apple2036NoteCouponPct = 5.35
[decimal]$ordinaryEquityRiskAllowancePct = 3
[decimal]$sessionClose = 354.00 # November 30, 2026 regular close, Google Finance and Finabase.

function Round-Price([decimal]$Value) {
    $digits = if ([Math]::Abs($Value) -lt 5) {2} else {0}
    return [Math]::Round($Value,$digits,[MidpointRounding]::AwayFromZero).ToString("F$digits",[Globalization.CultureInfo]::InvariantCulture)
}

# Known decimal check using repetition, with no floating-point exponentiation.
[decimal]$testDiscount = 1
for ($i=0; $i -lt 2; $i++) { $testDiscount *= 1+[decimal]0.10 }
if ([decimal]121/$testDiscount -ne 100) { throw 'Known calculation failed.' }

[decimal]$weighted = 0
[decimal]$totalProbability = 0
for ($i=0; $i -lt $outcomeNames.Count; $i++) {
    $weighted += $probabilities[$i]*$fairValues[$i]
    $totalProbability += $probabilities[$i]
    '{0} | {1:F2} | {2} | sensitivities {3}' -f $outcomeNames[$i],$probabilities[$i],(Round-Price $fairValues[$i]),
        (($sensitivities[$i] | ForEach-Object {Round-Price $_}) -join ' / ')
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities do not add to one.' }
$weightedToCent = [Math]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
if ($weightedToCent -ne [decimal]142.22) { throw 'Reported weighted value diverges from the final review.' }
$marketRate = [Math]::Round(2*($apple2036NoteCouponPct+$ordinaryEquityRiskAllowancePct),0,[MidpointRounding]::AwayFromZero)/2
$minValue = ($fairValues | Sort-Object | Select-Object -First 1)
$maxValue = ($fairValues | Sort-Object -Descending | Select-Object -First 1)
'Weighted full precision {0}; displayed {1}; close {2}; range {3} to {4}; market rate {5:F1}%' -f
    $weighted,(Round-Price $weighted),(Round-Price $sessionClose),(Round-Price $minValue),(Round-Price $maxValue),$marketRate

[decimal]$reportedTotal = 0
[decimal]$segmentIncomeTotal = 0
for ($i=0; $i -lt $segments.Count; $i++) {
    $reportedTotal += $segmentRevenue[$i]
    $segmentIncomeTotal += $segmentOperatingIncome[$i]
    '{0} | revenue share {1:P1} | growth {2:P1} | operating income {3:F2}bn | margin {4:P1}' -f
        $segments[$i],($segmentRevenue[$i]/$companyRevenue),($segmentRevenue[$i]/$priorSegmentRevenue[$i]-1),
        ($segmentOperatingIncome[$i]/1000),($segmentOperatingIncome[$i]/$segmentRevenue[$i])
}
if ($reportedTotal -ne $companyRevenue -or $segmentIncomeTotal-$corporateCost -ne $operatingIncome) { throw 'Consolidated totals do not reconcile.' }
'Corporate cost {0:F2}bn; iPhone share {1:P1}, contribution to revenue growth {2:P1}; debt share {3:P1}' -f
    (-$corporateCost/1000),($iphoneRevenue/$companyRevenue),(($iphoneRevenue-$priorIphoneRevenue)/($companyRevenue-$priorCompanyRevenue)),
    ($septemberFinancingDebt/$septemberInvestedCapital)
