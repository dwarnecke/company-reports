# GW of recognized product and USD billions per GW, plus other revenue in USD billions.
$outcomes = @(
    [pscustomobject]@{ Id = 'A'; Probability = [decimal]0.20; GW5 = [decimal]6.5; Price5 = [decimal]2.4; Other5 = [decimal]2.2; GW10 = [decimal]9.0; Price10 = [decimal]2.15; Other10 = [decimal]4.65; DataCenterGW10 = [decimal]7.2; GrowthTWh10 = [decimal]120; ReplacementGW10 = [decimal]5 },
    [pscustomobject]@{ Id = 'B'; Probability = [decimal]0.50; GW5 = [decimal]3.5; Price5 = [decimal]2.35; Other5 = [decimal]1.375; GW10 = [decimal]2.3; Price10 = [decimal]1.95; Other10 = [decimal]2.015; DataCenterGW10 = [decimal]1.65; GrowthTWh10 = [decimal]90; ReplacementGW10 = [decimal]4 },
    [pscustomobject]@{ Id = 'C'; Probability = [decimal]0.25; GW5 = [decimal]1.3; Price5 = [decimal]2.2; Other5 = [decimal]0.74; GW10 = [decimal]1.6; Price10 = [decimal]1.95; Other10 = [decimal]1.38; DataCenterGW10 = [decimal]0.92; GrowthTWh10 = [decimal]90; ReplacementGW10 = [decimal]4 }
)
$distressProbability = [decimal]0.05
$hoursPerYear = [decimal]8760
$thousand = [decimal]1000
$firmCapacityLoadFactor = [decimal]0.90
$cycleVolumeDrawdown = [decimal]0.40
$cyclePriceDrawdown = [decimal]0.15
if (([decimal]1.25 * [decimal]1.25) -ne [decimal]1.5625) { throw 'Decimal multiplication check failed.' }
$probabilityTotal = $distressProbability
foreach ($case in $outcomes) {
    $probabilityTotal += $case.Probability
    $revenue5 = $case.GW5 * $case.Price5 + $case.Other5
    $revenue10 = $case.GW10 * $case.Price10 + $case.Other10
    $market = $case.GrowthTWh10 / ($hoursPerYear * $firmCapacityLoadFactor / $thousand) + $case.ReplacementGW10
    $marketShare = 100 * $case.DataCenterGW10 / $market
    Write-Output "$($case.Id) | $($case.Probability) | Revenue P5 $revenue5 | Revenue P10 $revenue10 | Data center GW P10 $($case.DataCenterGW10) | Market GW $([decimal]::Round($market, 2)) | Share % $([decimal]::Round($marketShare, 2))"
}
Write-Output "Cycle trough product sales / preceding local peak when both drawdowns apply: $(([decimal]1 - $cycleVolumeDrawdown) * ([decimal]1 - $cyclePriceDrawdown))"
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities sum to $probabilityTotal." }
Write-Output "Probability total including distressed outcome: $probabilityTotal"

