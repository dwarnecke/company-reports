$ErrorActionPreference = 'Stop'

# Sources and amounts are in the company report. Annual amounts are USD millions.
$annualSales = [decimal]34186.934
$segments = @(
    [pscustomobject]@{ Name = 'Homebuilding East'; Latest = [decimal]6970.209; Prior = [decimal]8254.602; Income = [decimal]703.831 }
    [pscustomobject]@{ Name = 'Homebuilding Central'; Latest = [decimal]7756.137; Prior = [decimal]7875.356; Income = [decimal]668.055 }
    [pscustomobject]@{ Name = 'Homebuilding South Central'; Latest = [decimal]5604.429; Prior = [decimal]4787.125; Income = [decimal]493.114 }
    [pscustomobject]@{ Name = 'Homebuilding West'; Latest = [decimal]11909.080; Prior = [decimal]12955.853; Income = [decimal]1116.257 }
    [pscustomobject]@{ Name = 'Financial Services'; Latest = [decimal]1198.197; Prior = [decimal]1109.263; Income = [decimal]612.466 }
    [pscustomobject]@{ Name = 'Multifamily'; Latest = [decimal]680.627; Prior = [decimal]411.537; Income = [decimal]-75.455 }
    [pscustomobject]@{ Name = 'Lennar Other'; Latest = [decimal]41.430; Prior = [decimal]14.226; Income = [decimal]-19.099 }
)
$otherHomebuildingSales = [decimal]26.825
$reviewed = @(
    [pscustomobject]@{ Name = 'Land Advantage'; Probability = [decimal]0.30; Value = [decimal]162.28 }
    [pscustomobject]@{ Name = 'Competitive Continuity'; Probability = [decimal]0.55; Value = [decimal]92.88 }
    [pscustomobject]@{ Name = 'Land Network Reset'; Probability = [decimal]0.10; Value = [decimal]52.11 }
    [pscustomobject]@{ Name = 'Credit Failure'; Probability = [decimal]0.05; Value = [decimal]0.32 }
)
$returnFY24 = [decimal]14.93
$returnFY25 = [decimal]8.48
$closeUSD = [decimal]82.29

if ([decimal]100 * ([decimal]0.30 + [decimal]0.10) -ne [decimal]40) {
    throw 'Known decimal test failed.'
}
$marketReturn = [decimal]::Round($returnFY24 + $returnFY25, 0, [MidpointRounding]::AwayFromZero) / 2
$valuation = [decimal]0
$probability = [decimal]0
foreach ($outcome in $reviewed) {
    $valuation += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
$reportedSalesCheck = $otherHomebuildingSales
$segmentResults = foreach ($segment in $segments) {
    $reportedSalesCheck += $segment.Latest
    [pscustomobject]@{
        Segment = $segment.Name
        SalesSharePct = [decimal]::Round(100 * $segment.Latest / $annualSales, 1)
        GrowthPct = [decimal]::Round(100 * ($segment.Latest / $segment.Prior - 1), 1)
        MarginPct = [decimal]::Round(100 * $segment.Income / $segment.Latest, 1)
        OperatingIncomeMillions = $segment.Income
    }
}
if ($reportedSalesCheck -ne $annualSales) { throw 'The reported segment sales do not reconcile.' }
if ($closeUSD -le $reviewed[2].Value -or $closeUSD -ge $reviewed[1].Value) {
    throw 'The close is outside the stated pair of outcomes.'
}
'Weighted value from the outcome table: {0:F3}; published as {1:F0} USD' -f
    $valuation, [decimal]::Round($valuation, 0, [MidpointRounding]::AwayFromZero)
'Market rate judgment: {0:F1}%; closing quote: {1:F2} USD' -f $marketReturn, $closeUSD
$segmentResults | Format-Table -AutoSize

