[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Report-stage presentation calculations from the supplied final records.
# USD millions except per-share values.

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal self-test failed.' }

[decimal]$TotalRevenue = 9467
$Segments = @(
    [pscustomobject]@{Name='United States';Revenue=[decimal]5097;PriorRevenue=[decimal]5074;Earnings=[decimal]3438},
    [pscustomobject]@{Name='International';Revenue=[decimal]4254;PriorRevenue=[decimal]4102;Earnings=[decimal]2264},
    [pscustomobject]@{Name='Other business activities';Revenue=[decimal]116;PriorRevenue=[decimal]80;Earnings=[decimal]-562}
)
[decimal]$Unallocated = -1240 - 128 - 2 - 82 - 328

foreach ($segment in $Segments) {
    [decimal]$share = $segment.Revenue / $TotalRevenue
    [decimal]$growth = ($segment.Revenue / $segment.PriorRevenue) - 1
    [decimal]$margin = $segment.Earnings / $segment.Revenue
    Write-Output "$($segment.Name)|Share=$($share.ToString('P4'))|Growth=$($growth.ToString('P4'))|Margin=$($margin.ToString('P4'))"
}
Write-Output "Unallocated=$Unallocated"

$Outcomes = @(
    [pscustomobject]@{Name='Category Expansion';Probability=[decimal]0.22;Value=[decimal]119.38;NoBorrow=[decimal]93.74},
    [pscustomobject]@{Name='Portfolio Defense';Probability=[decimal]0.46;Value=[decimal]89.93;NoBorrow=[decimal]74.06},
    [pscustomobject]@{Name='Competitive Erosion';Probability=[decimal]0.26;Value=[decimal]64.78;NoBorrow=[decimal]55.63},
    [pscustomobject]@{Name='Safety Restriction';Probability=[decimal]0.06;Value=[decimal]49.81;NoBorrow=[decimal]44.12}
)
[decimal]$ProbabilityTotal=0
[decimal]$WeightedValue=0
foreach ($outcome in $Outcomes) {
    $ProbabilityTotal += $outcome.Probability
    $WeightedValue += $outcome.Probability * $outcome.Value
}
if ([math]::Abs($ProbabilityTotal-1) -gt [decimal]0.000000001) { throw 'Probability total failed.' }
Write-Output "ProbabilityTotal=$($ProbabilityTotal.ToString('F9'))"
Write-Output "WeightedValue=$($WeightedValue.ToString('F6'))"

[decimal]$Quote = 83.82
Write-Output "QuoteGapToWeighted=$(($WeightedValue-$Quote).ToString('F6'))"
Write-Output "QuoteVsLow=$(($Quote-$Outcomes[-1].Value).ToString('F6'))"
Write-Output "HighVsQuote=$(($Outcomes[0].Value-$Quote).ToString('F6'))"
