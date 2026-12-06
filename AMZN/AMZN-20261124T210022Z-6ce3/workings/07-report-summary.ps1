# Report-stage presentation calculations for Amazon.com, Inc.
# Monetary amounts are USD millions except per-share amounts.
# All arithmetic is [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs from the reviewed outcome table.
[decimal[]]$Probabilities = @([decimal]0.50,[decimal]0.25,[decimal]0.15,[decimal]0.10)
[decimal[]]$FairValues = @([decimal]209.58,[decimal]121.10,[decimal]167.62,[decimal]96.24)
[decimal]$RegularSessionClose = [decimal]252.4535

# Inputs from the FY2025 segment table.
[decimal]$TotalRevenue2025 = [decimal]716924
[decimal[]]$SegmentRevenue2025 = @([decimal]426305,[decimal]161894,[decimal]128725)
[decimal[]]$SegmentRevenue2024 = @([decimal]387497,[decimal]142906,[decimal]107556)
[decimal[]]$SegmentOperatingIncome2025 = @([decimal]29619,[decimal]4750,[decimal]45606)
[string[]]$SegmentNames = @('North America','International','AWS')

# Small known-value check.
[decimal]$Known = ([decimal]2 + [decimal]3) * [decimal]4
if ($Known -ne [decimal]20) { throw 'Known-value check failed.' }

[decimal]$ProbabilitySum = [decimal]0
[decimal]$WeightedFairValue = [decimal]0
for ($i = 0; $i -lt $Probabilities.Count; $i++) {
    $ProbabilitySum += $Probabilities[$i]
    $WeightedFairValue += $Probabilities[$i] * $FairValues[$i]
}
if ($ProbabilitySum -ne [decimal]1) { throw "Probability sum is $ProbabilitySum." }

[decimal]$RangeLow = ($FairValues | Measure-Object -Minimum).Minimum
[decimal]$RangeHigh = ($FairValues | Measure-Object -Maximum).Maximum
[decimal]$QuotePremiumToWeighted = $RegularSessionClose - $WeightedFairValue
[decimal]$QuotePremiumPercentage = $RegularSessionClose / $WeightedFairValue - [decimal]1

Write-Output ('Known check={0}' -f $Known)
Write-Output ('Probability sum={0:N2}; weighted value={1:N6}; rounded={2:N0}' -f $ProbabilitySum,$WeightedFairValue,[decimal]::Round($WeightedFairValue,0,[MidpointRounding]::AwayFromZero))
Write-Output ('Modeled range={0:N2} to {1:N2}; quote={2:N4}; quote less weighted value={3:N4}; premium={4:P2}' -f $RangeLow,$RangeHigh,$RegularSessionClose,$QuotePremiumToWeighted,$QuotePremiumPercentage)
Write-Output 'Segment | revenue share | revenue growth | operating margin'
for ($i = 0; $i -lt $SegmentNames.Count; $i++) {
    [decimal]$Share = $SegmentRevenue2025[$i] / $TotalRevenue2025
    [decimal]$Growth = $SegmentRevenue2025[$i] / $SegmentRevenue2024[$i] - [decimal]1
    [decimal]$Margin = $SegmentOperatingIncome2025[$i] / $SegmentRevenue2025[$i]
    Write-Output ('{0} | {1:P4} | {2:P4} | {3:P4}' -f $SegmentNames[$i],$Share,$Growth,$Margin)
}
