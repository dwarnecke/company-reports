$ErrorActionPreference = 'Stop'

# USD millions from IREN's FY26 Form 10-K, Note 3, as carried in the research table.
$fy26Total = [decimal]707.007
$segments = @(
    @{ Name='AI Cloud Services'; Latest=[decimal]128.795; Prior=[decimal]16.394 }
    @{ Name='Bitcoin Mining'; Latest=[decimal]578.212; Prior=[decimal]484.629 }
)

# Final review outcome rows in USD per ordinary share.
$outcomes = @(
    @{ Name='Power Advantage'; Probability=[decimal]0.25; Value=[decimal]31.06 }
    @{ Name='Competitive Buildout'; Probability=[decimal]0.35; Value=[decimal]0.00 }
    @{ Name='Capital Retrenchment'; Probability=[decimal]0.25; Value=[decimal]0.00 }
    @{ Name='Hosting Pivot'; Probability=[decimal]0.05; Value=[decimal]0.00 }
    @{ Name='Creditor Restructuring'; Probability=[decimal]0.10; Value=[decimal]0.00 }
)

function Get-Growth([decimal]$Latest, [decimal]$Prior) {
    100 * ($Latest / $Prior - 1)
}

if ((Get-Growth 120 100) -ne 20) { throw 'Known growth check failed.' }

$weightedValue = [decimal]0
$probability = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1 -or $weightedValue -ne [decimal]7.765) { throw 'Review outcome weights or values did not reconcile.' }

$segmentTotal = [decimal]0
foreach ($segment in $segments) {
    $segmentTotal += $segment.Latest
    [pscustomobject]@{
        Segment=$segment.Name; RevenueSharePercent=100*$segment.Latest/$fy26Total;
        RevenueGrowthPercent=Get-Growth $segment.Latest $segment.Prior
    }
}
if ($segmentTotal -ne $fy26Total) { throw 'Reportable segment sales did not reconcile.' }

"Weighted value before presentation rounding: $weightedValue"
"Weighted value at report precision: $([math]::Round($weightedValue,0,[MidpointRounding]::AwayFromZero))"
