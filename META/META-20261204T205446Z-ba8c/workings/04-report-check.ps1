$ErrorActionPreference = 'Stop'
$outcomes = @(
    @{Name='Advertising compounds'; Probability=[decimal]0.45; Value=[decimal]393.27}
    @{Name='Commerce gateway'; Probability=[decimal]0.20; Value=[decimal]392.32}
    @{Name='Audience bypass'; Probability=[decimal]0.15; Value=[decimal]182.11}
    @{Name='Targeting separation'; Probability=[decimal]0.10; Value=[decimal]134.66}
    @{Name='Capacity overhang'; Probability=[decimal]0.09; Value=[decimal]254.06}
    @{Name='Financial restructuring'; Probability=[decimal]0.01; Value=[decimal]0.00}
)
$segmentRows = @(
    @{Name='Family of Apps'; Current=198759; Prior=162355; Profit=102469}
    @{Name='Reality Labs'; Current=2207; Prior=2146; Profit=-19193}
)
$groupSales=[decimal]200966
$treasuryYield=[decimal]0.0508
$cyclePremium=[decimal]0.040
$capacityPremium=[decimal]0.015
$roundingIncrement=[decimal]0.005
$regularClose=[decimal]625.70

if (([decimal]0.45 * [decimal]100) -ne [decimal]45) {throw 'Known multiplication failed.'}
$weightedValue=[decimal]0
$probability=[decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1 -or $weightedValue -ne [decimal]319.0834) {throw 'Outcome reconciliation failed.'}
$marketRate=[decimal]::Round(($treasuryYield+$cyclePremium+$capacityPremium)/$roundingIncrement)*$roundingIncrement
'Weighted value {0}; report value {1:F0}' -f $weightedValue,$weightedValue
'Market rate {0:P1}; regular close as published {1:F2}; report close {1:F0}' -f $marketRate,$regularClose
foreach ($segment in $segmentRows) {
    $share=[decimal]$segment.Current/$groupSales
    $growth=[decimal]$segment.Current/[decimal]$segment.Prior-1
    $margin=[decimal]$segment.Profit/[decimal]$segment.Current
    '{0} | {1:P1} | {2:P1} | {3:P1}' -f $segment.Name,$share,$growth,$margin
}
