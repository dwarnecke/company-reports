# Berkshire Hathaway final-report presentation calculations.
# Inputs are copied from the supplied research and final review records.
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

$consolidatedRevenue = [decimal]371444
$segments = @(
    [pscustomobject]@{Name='Insurance';Revenue=[decimal]104212;PriorRevenue=[decimal]105069;Income=[decimal]24721},
    [pscustomobject]@{Name='BNSF';Revenue=[decimal]23533;PriorRevenue=[decimal]23572;Income=[decimal]7175},
    [pscustomobject]@{Name='BHE';Revenue=[decimal]26297;PriorRevenue=[decimal]26348;Income=[decimal]2342},
    [pscustomobject]@{Name='Manufacturing';Revenue=[decimal]78487;PriorRevenue=[decimal]77231;Income=[decimal]12571},
    [pscustomobject]@{Name='Service and retailing';Revenue=[decimal]42647;PriorRevenue=[decimal]39874;Income=[decimal]4039},
    [pscustomobject]@{Name='McLane';Revenue=[decimal]50998;PriorRevenue=[decimal]51907;Income=[decimal]676},
    [pscustomobject]@{Name='Pilot';Revenue=[decimal]42198;PriorRevenue=[decimal]46891;Income=[decimal]190}
)

'Segment presentation ratios'
$segmentRatios = foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment=$segment.Name
        RevenueShare=$segment.Revenue/$consolidatedRevenue
        RevenueGrowth=$segment.Revenue/$segment.PriorRevenue-[decimal]1
        OperatingMargin=$segment.Income/$segment.Revenue
    }
}
$segmentRatios | Format-Table -AutoSize

$outcomes = @(
    [pscustomobject]@{Name='Deployment engine';Probability=[decimal]0.25;Value=[decimal]455.10},
    [pscustomobject]@{Name='Disciplined continuity';Probability=[decimal]0.50;Value=[decimal]395.99},
    [pscustomobject]@{Name='Capital drag';Probability=[decimal]0.18;Value=[decimal]328.43},
    [pscustomobject]@{Name='Liability fracture';Probability=[decimal]0.07;Value=[decimal]270.95}
)
[decimal]$weighted = 0
foreach ($outcome in $outcomes) { $weighted += $outcome.Probability * $outcome.Value }
$quote = [decimal]592.94
"Probability total: $(($outcomes | Measure-Object Probability -Sum).Sum)"
"Weighted fair value from final displayed values: $weighted"
"Quote minus weighted value: $($quote-$weighted)"
"Quote premium to weighted value: $($quote/$weighted-[decimal]1)"
"Quote minus highest outcome: $($quote-$outcomes[0].Value)"
"Quote premium to highest outcome: $($quote/$outcomes[0].Value-[decimal]1)"
