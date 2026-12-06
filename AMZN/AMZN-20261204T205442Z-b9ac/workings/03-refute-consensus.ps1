$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement annual and quarterly,
# and Valuation table for fiscal EPS. Retrieved 2026-12-04.
# USD billions and billions of shares. The forecast splice matches the DCF.
$stubDays = 27d
$quarterDays = 92d
$shares = 10.945138306d
$data = @{
    2026 = @{ Sales = 829.232d; Net = 139.348d; Q4Sales = 244.981d; Q4Net = 26.062d; Q4EBT = 32.551d; Q4EBIT = 32.574d }
    2027 = @{ Sales = 960.548d; Net = 117.522d; Q4Sales = 283.133d; Q4Net = 33.991d; Q4EBT = 42.890d; Q4EBIT = 43.002d; EBT = 145.731d; EBIT = 146.596d }
    2028 = @{ Sales = 1123.790d; Net = 158.611d; Q1To3Sales = @(248.832d,273.333d,280.067d); Q1To3Net = @(37.605d,40.750d,43.723d); EBT = 194.087d; EBIT = 197.059d }
}

# Independently recomputed model. Retain the source schedule's displayed precision.
$audit = @{
    1 = @{ ASales = 937.274d; ANet = 97.322d; WeightedSales = 927.895d; WeightedNet = 95.899d }
    2 = @{ ASales = 1071.318d; ANet = 113.721d; WeightedSales = 1057.787d; WeightedNet = 111.898d }
}

$knownCalculation = (10d+(2d/4d)*(8d-4d))/2d
if ($knownCalculation -ne 6d) { throw 'Stub/EPS arithmetic check failed.' }

$fiscal2028 = $data[2028]
$fiscal2028.Q4Sales = $fiscal2028.Sales
foreach ($quarterSales in $fiscal2028.Q1To3Sales) {
    $fiscal2028.Q4Sales -= $quarterSales
}
$fiscal2028.Q4Net = $fiscal2028.Net
foreach ($quarterNet in $fiscal2028.Q1To3Net) {
    $fiscal2028.Q4Net -= $quarterNet
}

$fraction = $stubDays/$quarterDays
'Implied FY28 Q4 revenue: {0:F3}; implied FY28 Q4 net income: {1:F3}' -f $fiscal2028.Q4Sales,$fiscal2028.Q4Net
'| Period | Series | Sales | Net income | EPS |'
'|---|---|---:|---:|---:|'
$gaps = @()
for ($period = 1; $period -le 2; $period++) {
    $earlier = $data[2025+$period]
    $later = $data[2026+$period]
    $comparison = $audit[$period]
    $sales = $later.Sales+$fraction*($earlier.Q4Sales-$later.Q4Sales)
    $net = $later.Net+$fraction*($earlier.Q4Net-$later.Q4Net)
    $aMargin = $comparison.ANet/$comparison.ASales
    $scale = ($sales-$comparison.ASales)*$aMargin
    $gap = $net-$comparison.ANet
    $remainder = $gap-$scale
    $gaps += [pscustomobject]@{ Period=$period; Gap=$gap; Scale=$scale; Remainder=$remainder }
    '| {0} | Rebased consensus | {1:F3} | {2:F3} | {3:F3} |' -f $period,$sales,$net,($net/$shares)
    '| {0} | Weighted model | {1:F3} | {2:F3} | {3:F3} |' -f $period,$comparison.WeightedSales,$comparison.WeightedNet,($comparison.WeightedNet/$shares)
    '| {0} | Most likely, A | {1:F3} | {2:F3} | {3:F3} |' -f $period,$comparison.ASales,$comparison.ANet,($comparison.ANet/$shares)
}
'| Period | NI gap | Basis | Scale | Margin | Unallocated basis and margin |'
'|---|---:|---|---:|---|---:|'
foreach ($entry in $gaps) {
    if ([math]::Abs($entry.Gap-($entry.Scale+$entry.Remainder)) -gt .000000001d) {
        throw 'Gap bridge failed.'
    }
    '| {0} | {1:+0.000;-0.000;0.000} | Not computable | {2:+0.000;-0.000;0.000} | Not computable | {3:+0.000;-0.000;0.000} |' -f $entry.Period,$entry.Gap,$entry.Scale,$entry.Remainder
}
