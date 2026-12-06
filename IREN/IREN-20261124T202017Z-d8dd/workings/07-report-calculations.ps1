# Report-stage derived presentation figures for IREN.
# USD millions except probabilities and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$LatestRevenue = 707.007
[decimal]$AiLatestRevenue = 128.795
[decimal]$AiPriorRevenue = 16.394
[decimal]$MiningLatestRevenue = 578.212
[decimal]$MiningPriorRevenue = 484.629
[decimal]$Quote = 14.64

$Outcomes = @(
    [pscustomobject]@{ Name='Platform compounding'; Probability=[decimal]0.25; FairValue=[decimal]44.403548 },
    [pscustomobject]@{ Name='Contract harvest'; Probability=[decimal]0.40; FairValue=[decimal]0 },
    [pscustomobject]@{ Name='Funding reset'; Probability=[decimal]0.20; FairValue=[decimal]0 },
    [pscustomobject]@{ Name='Customer unwind'; Probability=[decimal]0.10; FairValue=[decimal]0 },
    [pscustomobject]@{ Name='Restructuring'; Probability=[decimal]0.05; FairValue=[decimal]0 }
)

# Small known decimal check.
[decimal]$Known = [decimal]100 / [decimal]1.10
if ([decimal]::Round($Known,2) -ne [decimal]90.91) { throw 'Known decimal check failed' }

[decimal]$AiRevenueShare = $AiLatestRevenue / $LatestRevenue
[decimal]$AiGrowth = $AiLatestRevenue / $AiPriorRevenue - 1
[decimal]$MiningRevenueShare = $MiningLatestRevenue / $LatestRevenue
[decimal]$MiningGrowth = $MiningLatestRevenue / $MiningPriorRevenue - 1
[decimal]$ProbabilityTotal = 0
[decimal]$WeightedFairValue = 0
foreach ($outcome in $Outcomes) {
    $ProbabilityTotal += $outcome.Probability
    $WeightedFairValue += $outcome.Probability * $outcome.FairValue
}
if ($ProbabilityTotal -ne 1) { throw "Probabilities sum to $ProbabilityTotal" }

Write-Output ("Known={0:N12}" -f $Known)
Write-Output ("AI revenue share={0:P6}; growth={1:P6}" -f $AiRevenueShare,$AiGrowth)
Write-Output ("Mining revenue share={0:P6}; growth={1:P6}" -f $MiningRevenueShare,$MiningGrowth)
Write-Output ("Weighted fair value={0:N6}; probability total={1:N2}" -f $WeightedFairValue,$ProbabilityTotal)
Write-Output ("Quote={0:N2}; quote less weighted fair value={1:N6}" -f $Quote,($Quote-$WeightedFairValue))
