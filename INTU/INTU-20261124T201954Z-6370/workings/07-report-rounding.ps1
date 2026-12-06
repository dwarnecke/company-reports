# Report-stage derived figures. USD millions except per-share values.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$fy26Revenue = [decimal]'21448'
$segments = [ordered]@{
    'Global Business Solutions' = [ordered]@{ Revenue=[decimal]'11592'; PriorRevenue=[decimal]'9790'; OperatingIncome=[decimal]'8928' }
    'Consumer' = [ordered]@{ Revenue=[decimal]'8584'; PriorRevenue=[decimal]'7754'; OperatingIncome=[decimal]'6308' }
    'Mailchimp' = [ordered]@{ Revenue=[decimal]'1272'; PriorRevenue=[decimal]'1287'; OperatingIncome=[decimal]'604' }
}
$outcomes = @(
    [ordered]@{ Probability=[decimal]'0.30'; Value=[decimal]'489.68' },
    [ordered]@{ Probability=[decimal]'0.40'; Value=[decimal]'363.23' },
    [ordered]@{ Probability=[decimal]'0.25'; Value=[decimal]'177.26' },
    [ordered]@{ Probability=[decimal]'0.04'; Value=[decimal]'81.12' },
    [ordered]@{ Probability=[decimal]'0.01'; Value=[decimal]'0.00' }
)

[decimal]$known = [decimal]1
$known *= [decimal]'1.10'
$known *= [decimal]'1.10'
if ($known -ne [decimal]'1.2100') { throw 'Decimal check failed.' }

[decimal]$segmentRevenueCheck = [decimal]0
foreach ($name in $segments.Keys) {
    $x = $segments[$name]
    $segmentRevenueCheck += $x.Revenue
    [decimal]$share = $x.Revenue / $fy26Revenue
    [decimal]$growth = ($x.Revenue - $x.PriorRevenue) / $x.PriorRevenue
    [decimal]$margin = $x.OperatingIncome / $x.Revenue
    Write-Output ('{0}: revenue share {1:P1}; growth {2:P1}; operating margin {3:P1}' -f $name,$share,$growth,$margin)
}
if ($segmentRevenueCheck -ne $fy26Revenue) { throw 'Segment revenue does not reconcile.' }

[decimal]$probabilitySum = [decimal]0
[decimal]$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
Write-Output ('Probability sum {0:N2}; weighted value {1:N4}; rounded report value {2:N0}' -f $probabilitySum,$weightedValue,$weightedValue)
