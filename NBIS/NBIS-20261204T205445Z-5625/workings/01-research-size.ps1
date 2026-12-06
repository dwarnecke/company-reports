$ErrorActionPreference = 'Stop'

# Judgment inputs in effective IT GW, USD thousands per effective kW-year,
# and USD billions for other revenue. Facility TWh includes in-house supply.
$scenarios = @(
    @{ ID = 'A'; P = [decimal]0.25; GW5 = [decimal]2.60; Yield5 = [decimal]9.20; Other5 = [decimal]0.10; GW10 = [decimal]5.80; Yield10 = [decimal]8.40; Other10 = [decimal]0.30; FacilityTWh = [decimal]1840; AIShare = [decimal]0.80 },
    @{ ID = 'B'; P = [decimal]0.40; GW5 = [decimal]2.00; Yield5 = [decimal]8.45; Other5 = [decimal]0.10; GW10 = [decimal]3.20; Yield10 = [decimal]7.75; Other10 = [decimal]0.20; FacilityTWh = [decimal]1500; AIShare = [decimal]0.70 },
    @{ ID = 'C'; P = [decimal]0.20; GW5 = [decimal]1.55; Yield5 = [decimal]6.40; Other5 = [decimal]0.10; GW10 = [decimal]0.90; Yield10 = [decimal]6.55; Other10 = [decimal]0.10; FacilityTWh = [decimal]1150; AIShare = [decimal]0.64 },
    @{ ID = 'E'; P = [decimal]0.10; GW5 = [decimal]0.95; Yield5 = [decimal]8.30; Other5 = [decimal]0.10; GW10 = [decimal]1.45; Yield10 = [decimal]7.45; Other10 = [decimal]0.20; FacilityTWh = [decimal]1500; AIShare = [decimal]0.70 }
)
$defaultProbability = [decimal]0.05
$facilityPue = [decimal]1.20
$annualHours = [decimal]8760

# Ornn H100 peak and trough, and a judgment for trough merchant utilization.
$h100Peak = [decimal]3.15
$h100Trough = [decimal]1.63
$merchantPeakOccupancy = [decimal]0.80
$merchantTroughOccupancy = [decimal]0.65
$merchantExposureAtTrough = [ordered]@{ A = [decimal]0.25; B = [decimal]0.35; C = [decimal]0.60; E = [decimal]0.45 }

[decimal]$total = $defaultProbability
'| ID | Probability | P5 revenue (USD bn) | P10 revenue (USD bn) | P10 total market (TWh IT equivalent) | P10 Nebius (TWh IT equivalent) | P10 power-equivalent share |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($scenario in $scenarios) {
    $total += $scenario.P
    $revenue5 = $scenario.GW5 * $scenario.Yield5 + $scenario.Other5
    $revenue10 = $scenario.GW10 * $scenario.Yield10 + $scenario.Other10
    $marketTWh = $scenario.FacilityTWh * $scenario.AIShare / $facilityPue
    $nebiusTWh = $scenario.GW10 * $annualHours / [decimal]1000
    '| {0} | {1:P0} | {2:N2} | {3:N2} | {4:N1} | {5:N1} | {6:P2} |' -f $scenario.ID, $scenario.P, $revenue5, $revenue10, $marketTWh, $nebiusTWh, ($nebiusTWh / $marketTWh)
}
'| D | {0:P0} | n/a | n/a | n/a | n/a | n/a |' -f $defaultProbability
if ($total -ne [decimal]1) {
    throw 'The scenario probabilities must sum to one.'
}
''
'Total probability: {0:P0}' -f $total
'H100 rental price drawdown: {0:P1}' -f (1 - $h100Trough / $h100Peak)
$merchantDecline = 1 - ($h100Trough * $merchantTroughOccupancy) / ($h100Peak * $merchantPeakOccupancy)
'Peak-to-trough revenue decline for an exposed merchant cohort: {0:P1}' -f $merchantDecline
foreach ($id in $merchantExposureAtTrough.Keys) {
    'Case {0} same-fleet cloud revenue drawdown: {1:P1}' -f $id, ($merchantDecline * $merchantExposureAtTrough[$id])
}
