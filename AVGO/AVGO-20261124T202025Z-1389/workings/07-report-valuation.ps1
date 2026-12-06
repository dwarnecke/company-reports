# Inputs used in the report. USD billions except per-share figures and ratios.
$Outcomes = @(
    [pscustomobject]@{ Name = 'Open Standard';        Probability = [decimal]'0.20'; FairValue = [decimal]'521.74' },
    [pscustomobject]@{ Name = 'Design-In Harvest';    Probability = [decimal]'0.45'; FairValue = [decimal]'318.53' },
    [pscustomobject]@{ Name = 'Silicon Displacement'; Probability = [decimal]'0.15'; FairValue = [decimal]'125.05' },
    [pscustomobject]@{ Name = 'Software Escape';      Probability = [decimal]'0.10'; FairValue = [decimal]'247.08' },
    [pscustomobject]@{ Name = 'Financing Unwind';     Probability = [decimal]'0.07'; FairValue = [decimal]'144.39' },
    [pscustomobject]@{ Name = 'Restructuring';        Probability = [decimal]'0.03'; FairValue = [decimal]'0.00' }
)
$RegularSessionClose = [decimal]'303.47'
$LatestFiscalRevenue = [decimal]'63.887'
$Segments = @(
    [pscustomobject]@{ Name = 'Semiconductor solutions'; Revenue = [decimal]'36.858'; PriorRevenue = [decimal]'30.096'; OperatingIncome = [decimal]'21.232' },
    [pscustomobject]@{ Name = 'Infrastructure software'; Revenue = [decimal]'27.029'; PriorRevenue = [decimal]'21.478'; OperatingIncome = [decimal]'20.765' }
)

# Small known decimal calculation.
$Known = [decimal]'100' / [decimal]'1.10'
if ($Known -lt [decimal]'90.909090909' -or $Known -gt [decimal]'90.909090910') {
    throw 'Known decimal calculation failed.'
}
Write-Output ("KNOWN | 100/1.10={0:N12}" -f $Known)

$ProbabilityTotal = [decimal]'0'
$WeightedFairValue = [decimal]'0'
foreach ($Outcome in $Outcomes) {
    $ProbabilityTotal += $Outcome.Probability
    $WeightedFairValue += $Outcome.Probability * $Outcome.FairValue
}
if ($ProbabilityTotal -ne [decimal]'1.00') {
    throw "Probability total is $ProbabilityTotal rather than 1.00."
}

Write-Output ("VALUATION | probability={0:N2} | weighted={1:N4} | rounded={2:N0} | range={3:N2} to {4:N2}" -f $ProbabilityTotal, $WeightedFairValue, ([decimal]::Round($WeightedFairValue, 0, [MidpointRounding]::AwayFromZero)), ($Outcomes | Measure-Object FairValue -Minimum).Minimum, ($Outcomes | Measure-Object FairValue -Maximum).Maximum)
Write-Output ("QUOTE | close={0:N2} | difference={1:N4} | rounded difference={2:N2}" -f $RegularSessionClose, ($RegularSessionClose - $WeightedFairValue), ([decimal]::Round(($RegularSessionClose - $WeightedFairValue), 2, [MidpointRounding]::AwayFromZero)))

foreach ($Segment in $Segments) {
    $RevenueShare = $Segment.Revenue / $LatestFiscalRevenue
    $Growth = $Segment.Revenue / $Segment.PriorRevenue - [decimal]'1'
    $Margin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output ("SEGMENT {0} | revenue share={1:P1} | growth={2:P1} | margin={3:P1}" -f $Segment.Name, $RevenueShare, $Growth, $Margin)
}
