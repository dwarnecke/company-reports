$ErrorActionPreference = 'Stop'

# USD billions, with search volumes in trillions of intent sessions.
# Revenue component order: Search & other, YouTube ads, Network,
# subscriptions/platforms/devices, Cloud, Other Bets.
$baselineRevenue = [decimal] 471.098
$outcomes = [ordered]@{
    A = @{ P5 = [decimal[]] @(340, 75, 27, 95, 210, 8); P10 = [decimal[]] @(450, 110, 25, 145, 345, 18); Probability = [decimal] 0.45; SearchUnits = [decimal] 7.5 }
    B = @{ P5 = [decimal[]] @(240, 67, 24, 85, 190, 8); P10 = [decimal[]] @(220, 95, 19, 120, 310, 18); Probability = [decimal] 0.20; SearchUnits = [decimal] 4.8 }
    C = @{ P5 = [decimal[]] @(285, 75, 23, 92, 205, 8); P10 = [decimal[]] @(320, 110, 18, 140, 315, 18); Probability = [decimal] 0.10; SearchUnits = [decimal] 5.7 }
    D = @{ P5 = [decimal[]] @(340, 75, 27, 95, 340, 8); P10 = [decimal[]] @(450, 110, 25, 145, 780, 18); Probability = [decimal] 0.15; SearchUnits = [decimal] 7.5 }
    E = @{ P5 = [decimal[]] @(340, 75, 27, 95, 155, 8); P10 = [decimal[]] @(450, 110, 25, 145, 195, 18); Probability = [decimal] 0.09; SearchUnits = [decimal] 7.5 }
    F = @{ Probability = [decimal] 0.01 }
}
$intentMarket = [decimal] 13
$cloudAndOwnedCapacityMarket = @{ B = [decimal] 2700; D = [decimal] 4200 }

function Get-Total([decimal[]] $Values) {
    [decimal] $total = 0
    foreach ($value in $Values) { $total += $value }
    $total
}

if ((Get-Total @(10.1, 3.2)) -ne [decimal] 13.3) { throw 'Decimal check failed.' }
if ((Get-Total @($outcomes.Values | ForEach-Object { $_.Probability })) -ne [decimal] 1) {
    throw 'Probabilities do not sum to one.'
}
foreach ($id in $outcomes.Keys) {
    $outcome = $outcomes[$id]
    "Outcome {0}, probability {1:F2}" -f $id, $outcome.Probability
    if ($id -eq 'F') { continue }
    $p5 = Get-Total $outcome.P5
    $p10 = Get-Total $outcome.P10
    "Revenue in USD billions, periods 5 and 10: {0} / {1}" -f $p5, $p10
    "P10 search session share: {0:P1} and indicated cents per session: {1:F2}" -f (
        $outcome.SearchUnits / $intentMarket
    ), ($outcome.P10[0] / $outcome.SearchUnits / 10)
    if ($cloudAndOwnedCapacityMarket.ContainsKey($id)) {
        "P10 matching Cloud dollar share: {0:P1}" -f ($outcome.P10[4] / $cloudAndOwnedCapacityMarket[$id])
    }
    "P10 revenue divided by September 2026 LTM: {0:F2}x" -f ($p10 / $baselineRevenue)
}
