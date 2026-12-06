$ErrorActionPreference = 'Stop'

# USD billions. These are midpoint sizing judgments. The market anchor is
# Synergy Q3 2026 trailing rented infrastructure including hosted private cloud.
$rentedMarket = [decimal]558
$rentedValueShare = [decimal]0.75
$marketGrowth = [decimal]0.12
$periods = 10
$exposedRevenueDecline = [decimal]0.12
$rpo = [decimal]664
$recognitionShares = [decimal[]](0.13,0.37,0.34,0.16)
$recognitionYears = 1,2,2

# Columns: P5 OCI pre-cycle, P5 rest, P5 OCI exposed, P10 OCI, P10 rest.
$cases = [ordered]@{
    'A' = [decimal[]](190,80,85,325,100)
    'B' = [decimal[]](150,65,80,195,85)
    'C' = [decimal[]](70,55,65,90,70)
    'D' = [decimal[]](150,35,80,175,35)
}
$probabilities = [ordered]@{ A = [decimal]0.25; B = [decimal]0.45; C = [decimal]0.20; D = [decimal]0.07; E = [decimal]0.03 }

if ([decimal]3 * [decimal]1.1 * [decimal]1.1 -ne [decimal]3.63) { throw 'Decimal check failed' }
$probabilityTotal = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilityTotal += $probability }
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities sum to $probabilityTotal" }
$market = $rentedMarket / $rentedValueShare
for ($year = 0; $year -lt $periods; $year++) { $market *= 1 + $marketGrowth }
$roundedMarket = [decimal]::Round($market / 100, 0) * 100
'Probability total: {0:F2}' -f $probabilityTotal
'Period-10 market: ${0:N0}B unrounded, ${1:N0}B rounded' -f $market,$roundedMarket
for ($i = 0; $i -lt $recognitionYears.Count; $i++) {
    'RPO recognition bucket {0} average per year: ${1:N2}B' -f ($i + 1),($rpo * $recognitionShares[$i] / $recognitionYears[$i])
}
'RPO after month 60: ${0:N2}B' -f ($rpo * $recognitionShares[3])
'| ID | P5 OCI before cycle | P5 rest | P5 exposed | P5 cycle loss | P5 total exact | P5 midpoint rounded | P10 OCI | P10 rest | P10 total | P10 OCI share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $cases.Keys) {
    $values = $cases[$id]
    $cycleLoss = $values[2] * $exposedRevenueDecline
    $period5 = $values[0] + $values[1] - $cycleLoss
    $period10 = $values[3] + $values[4]
    $roundedPeriod5 = [decimal]::Round($period5 / 5, 0) * 5
    '| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N1} | {5:N1} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:P1} |' -f $id,$values[0],$values[1],$values[2],$cycleLoss,$period5,$roundedPeriod5,$values[3],$values[4],$period10,($values[3] / $roundedMarket)
}
