$ErrorActionPreference = 'Stop'

# Saleable kt LCE, blended realized USD/kg, and other consolidated sales in USD bn.
# Market size in kt LCE and millions of new motor vehicles.
$MobilityMarket = [decimal]100
$KilogramsPerVehicle = [decimal]40
$Outcomes = @(
    @{ ID = 'A'; Probability = '0.60'; Volume5 = '315'; Price5 = '16'; Other5 = '1.80'; Volume10 = '400'; Price10 = '17'; Other10 = '2.20'; LCE10 = '3500'; AutoFraction = '0.75' }
    @{ ID = 'B'; Probability = '0.20'; Volume5 = '390'; Price5 = '17'; Other5 = '1.80'; Volume10 = '560'; Price10 = '18'; Other10 = '2.30'; LCE10 = '4600'; AutoFraction = '0.75' }
    @{ ID = 'C'; Probability = '0.10'; Volume5 = '260'; Price5 = '12.5'; Other5 = '1.70'; Volume10 = '290'; Price10 = '13'; Other10 = '2.00'; LCE10 = '2500'; AutoFraction = '0.70' }
    @{ ID = 'D'; Probability = '0.07'; Volume5 = '255'; Price5 = '15'; Other5 = '1.80'; Volume10 = '340'; Price10 = '16'; Other10 = '2.15'; LCE10 = '3500'; AutoFraction = '0.75' }
    @{ ID = 'E'; Probability = '0.03' }
)
$TotalProbability = [decimal]0
foreach ($Outcome in $Outcomes) {
    $TotalProbability += [decimal]$Outcome.Probability
    if ($Outcome.ID -eq 'E') { continue }
    $Revenue5 = [decimal]$Outcome.Volume5 * [decimal]$Outcome.Price5 / 1000 + [decimal]$Outcome.Other5
    $Revenue10 = [decimal]$Outcome.Volume10 * [decimal]$Outcome.Price10 / 1000 + [decimal]$Outcome.Other10
    $LithiumShare = [decimal]$Outcome.Volume10 / [decimal]$Outcome.LCE10
    $AlbemarleVehicles = [decimal]$Outcome.Volume10 * [decimal]$Outcome.AutoFraction / $KilogramsPerVehicle
    $MobilityShare = $AlbemarleVehicles / $MobilityMarket
    '{0} | P5 USD {1:N3}bn | P10 USD {2:N3}bn | ALB lithium share {3:P1} | ALB equiv. vehicles {4:N2}m | mobility share {5:P1}' -f $Outcome.ID,$Revenue5,$Revenue10,$LithiumShare,$AlbemarleVehicles,$MobilityShare
}
if ($TotalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
'Total probability: {0:N2}' -f $TotalProbability


