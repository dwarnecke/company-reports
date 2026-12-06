# Report-stage presentation calculations. USD per share unless stated otherwise.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$quote = 232.47
[datetime]$quoteDate = [datetime]'2026-11-24'
$outcomes = @(
    [pscustomobject]@{ Name='Content Platform'; Probability=[decimal]0.30; FairValue=[decimal]593.46 },
    [pscustomobject]@{ Name='Professional Stronghold'; Probability=[decimal]0.35; FairValue=[decimal]366.19 },
    [pscustomobject]@{ Name='Enterprise Pivot'; Probability=[decimal]0.15; FairValue=[decimal]289.42 },
    [pscustomobject]@{ Name='Workflow Unbundling'; Probability=[decimal]0.20; FairValue=[decimal]101.55 }
)
[decimal]$fy25Revenue = 23769
$segments = @(
    [pscustomobject]@{ Name='Digital Media'; Revenue=[decimal]17649; PriorRevenue=[decimal]15864 },
    [pscustomobject]@{ Name='Digital Experience'; Revenue=[decimal]5864; PriorRevenue=[decimal]5366 },
    [pscustomobject]@{ Name='Publishing and Advertising'; Revenue=[decimal]256; PriorRevenue=[decimal]275 }
)

[decimal]$known = [decimal]100 + [decimal]30 - [decimal]20
if ($known -ne 110) { throw 'Known decimal check failed' }

[decimal]$probability = 0
[decimal]$weighted = 0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.FairValue
}
if ($probability -ne 1) { throw 'Probability sum failed' }

[decimal]$low = ($outcomes | Measure-Object FairValue -Minimum).Minimum
[decimal]$high = ($outcomes | Measure-Object FairValue -Maximum).Maximum
[decimal]$quoteGap = $weighted - $quote
[decimal]$quoteDiscount = $quoteGap / $weighted

Write-Output ("Quote date={0:yyyy-MM-dd}; quote={1:N2}; weighted={2:N4}; roundedWeighted={3:N0}; range={4:N0} to {5:N0}; gap={6:N0}; discount={7:P1}" -f $quoteDate,$quote,$weighted,$weighted,$low,$high,$quoteGap,$quoteDiscount)
Write-Output 'Outcome|Probability|FairValue|WeightedContribution'
foreach ($outcome in $outcomes) {
    Write-Output ("{0}|{1:N2}|{2:N2}|{3:N4}" -f $outcome.Name,$outcome.Probability,$outcome.FairValue,($outcome.Probability*$outcome.FairValue))
}
Write-Output 'Segment|RevenueShare|Growth'
foreach ($segment in $segments) {
    Write-Output ("{0}|{1:P2}|{2:P2}" -f $segment.Name,($segment.Revenue/$fy25Revenue),($segment.Revenue/$segment.PriorRevenue-1))
}
