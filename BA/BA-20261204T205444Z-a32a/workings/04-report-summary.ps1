$ErrorActionPreference = 'Stop'
[decimal]$ConsolidatedRevenue = 89463
[decimal]$RegularClose = 169.49
[decimal]$MarketRatePercent = 10.5
$AnnualSegments = @(
    [pscustomobject]@{ Name = 'Commercial Airplanes'; LatestRevenue = 41494d; PriorRevenue = 22861d; OperatingIncome = -7079d }
    [pscustomobject]@{ Name = 'Defense, Space & Security'; LatestRevenue = 27234d; PriorRevenue = 23918d; OperatingIncome = -128d }
    [pscustomobject]@{ Name = 'Global Services'; LatestRevenue = 20923d; PriorRevenue = 19954d; OperatingIncome = 13474d }
)
# Refute outcome table values, exactly as stated.
$Outcomes = @(
    [pscustomobject]@{ Name = 'Reliable Ramp'; Probability = .50d; FairValue = 91.81d }
    [pscustomobject]@{ Name = 'Factory Constraint'; Probability = .30d; FairValue = 25.61d }
    [pscustomobject]@{ Name = 'Competitive Displacement'; Probability = .15d; FairValue = 16.99d }
    [pscustomobject]@{ Name = 'Capital Restructuring'; Probability = .05d; FairValue = 0d }
)

if (100d * 1.10d * 1.10d -ne 121d) { throw 'Decimal check failed' }
[decimal]$Probability = 0
[decimal]$Value = 0
foreach ($Outcome in $Outcomes) {
    $Probability += $Outcome.Probability
    $Value += $Outcome.Probability * $Outcome.FairValue
}
if ($Probability -ne 1d -or [math]::Round($Value, 2) -ne 56.14d) { throw 'Outcome check failed' }
if ($RegularClose -le ($Outcomes.FairValue | Measure-Object -Maximum).Maximum) { throw 'Check quote comparison' }
'Weighted fair value {0:F4}, report {0:F0}' -f $Value
'Regular-session close {0:F2}, report {0:F0}' -f $RegularClose
'Market rate {0:F1}%' -f $MarketRatePercent
foreach ($Segment in $AnnualSegments) {
    [decimal]$Share = $Segment.LatestRevenue / $ConsolidatedRevenue
    [decimal]$Growth = $Segment.LatestRevenue / $Segment.PriorRevenue - 1d
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.LatestRevenue
    '{0} | {1:P1} | {2:P1} | {3:F2} | {4:P1}' -f $Segment.Name,$Share,$Growth,($Segment.OperatingIncome / 1000d),$Margin
}
