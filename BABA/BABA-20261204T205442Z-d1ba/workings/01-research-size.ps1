$ErrorActionPreference = 'Stop'
$fx = [decimal]'6.6710'
$retailRmbBillions2025 = [decimal]'45141.3'
$retailAnnualGrowth = [decimal]'0.04'
$worldPublicCloudAnnualized2025 = [decimal]'443.6'
$cloudAnnualGrowth = [decimal]'0.115'
$legacyInfrastructure2036 = [decimal]330
# USD billions. Revenue components in order: mainland consumer commerce, other commerce, external cloud and AI, remaining external revenue.
$paths = [ordered]@{
    A = @{ P5 = @(112,30,76,17); P10 = @(135,41,105,22); RetailGmv = 1600; CloudInfrastructure = 92; Probability = [decimal]'0.35' }
    B = @{ P5 = @(115,32,106,17); P10 = @(148,45,220,22); RetailGmv = 1800; CloudInfrastructure = 195; Probability = [decimal]'0.25' }
    C = @{ P5 = @(112,28,34,16); P10 = @(135,37,39,20); RetailGmv = 1600; CloudInfrastructure = 36; Probability = [decimal]'0.10' }
    D = @{ P5 = @(78,26,76,16); P10 = @(61,36,105,20); RetailGmv = 770; CloudInfrastructure = 92; Probability = [decimal]'0.10' }
    E = @{ P5 = @(112,29,62,17); P10 = @(135,39,77,21); RetailGmv = 1600; CloudInfrastructure = 69; Probability = [decimal]'0.10' }
    F = @{ P5 = @(78,26,38,16); P10 = @(57,36,38,20); RetailGmv = 700; CloudInfrastructure = 35; Probability = [decimal]'0.05' }
    G = @{ P5 = @(112,30,76,17); P10 = @(135,41,105,22); RetailGmv = 1600; CloudInfrastructure = 92; Probability = [decimal]'0.04' }
    H = @{ Probability = [decimal]'0.01' }
}
$retail = $retailRmbBillions2025 / $fx
$cloud = $worldPublicCloudAnnualized2025
foreach ($year in 2026..2036) {
    $retail *= 1 + $retailAnnualGrowth
    $cloud *= 1 + $cloudAnnualGrowth
}
$cloud += $legacyInfrastructure2036
$totalProbability = [decimal]0
"Retail market: {0:F2} USD bn. Cloud and legacy market: {1:F2} USD bn." -f $retail, $cloud
foreach ($id in $paths.Keys) {
    $path = $paths[$id]
    $totalProbability += $path.Probability
    if ($null -eq $path.P5) { "$id | Liquidation | $($path.Probability)"; continue }
    $year5 = [decimal]0
    $year10 = [decimal]0
    foreach ($amount in $path.P5) { $year5 += $amount }
    foreach ($amount in $path.P10) { $year10 += $amount }
    '{0} | {1} | {2} | retail {3:P1} | cloud {4:P1} | {5:F2}' -f $id,$year5,$year10,([decimal]$path.RetailGmv / $retail),([decimal]$path.CloudInfrastructure / $cloud),$path.Probability
}
if ($totalProbability -ne 1) { throw 'Probabilities must add to 1.' }
