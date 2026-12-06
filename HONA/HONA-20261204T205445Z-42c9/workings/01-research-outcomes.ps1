$ErrorActionPreference = 'Stop'

# USD billions. LTM revenue plus the FY2025 Flexjet sales reduction.
$normalizedLtmSales = [decimal]18.338
$airlineFleet2036 = [decimal]41135
$businessAircraftFleet2036 = [decimal]41000
$fleet2036 = $airlineFleet2036 + $businessAircraftFleet2036
# Predecessor aerospace segment FY2019 peak and FY2021 delayed trough, USD millions.
$preCovidSales = [decimal]14054
$covidSales = [decimal]11026
$cases = @(
    [pscustomobject]@{ ID = 'A'; Probability = [decimal]0.55; P5 = [decimal]19.5; P10 = [decimal]30; FleetShare = [decimal]0.85 }
    [pscustomobject]@{ ID = 'B'; Probability = [decimal]0.20; P5 = [decimal]17.5; P10 = [decimal]25; FleetShare = [decimal]0.80 }
    [pscustomobject]@{ ID = 'C'; Probability = [decimal]0.20; P5 = [decimal]21.5; P10 = [decimal]36; FleetShare = [decimal]0.90 }
    [pscustomobject]@{ ID = 'D'; Probability = [decimal]0.04; P5 = [decimal]16.5; P10 = [decimal]23; FleetShare = [decimal]0.80 }
    [pscustomobject]@{ ID = 'E'; Probability = [decimal]0.01; P5 = $null; P10 = $null; FleetShare = $null }
)
$troughFactor = $covidSales / $preCovidSales
$probabilitySum = [decimal]0
foreach ($case in $cases) { $probabilitySum += $case.Probability }
if ($probabilitySum -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
'Probability sum: {0:N2}' -f $probabilitySum
'Cycle precedent, peak-to-trough revenue decline: {0:P1}' -f (1 - $troughFactor)
'Baseline normalized LTM revenue: {0:N3}bn' -f $normalizedLtmSales
'ID | Probability | P5 trough | Implied previous peak | P10 | P10 HONA-equipped aircraft | P10 fleet coverage'
foreach ($case in $cases) {
    if ($null -eq $case.P5) {
        '{0} | {1:P0} | n/a | n/a | n/a | n/a | n/a' -f $case.ID, $case.Probability
        continue
    }
    $peak = $case.P5 / $troughFactor
    $aircraft = [decimal]::Round($case.FleetShare * $fleet2036, 0)
    '{0} | {1:P0} | {2:N1} | {3:N1} | {4:N1} | {5:N0} | {6:P0}' -f $case.ID, $case.Probability, $case.P5, $peak, $case.P10, $aircraft, $case.FleetShare
}
