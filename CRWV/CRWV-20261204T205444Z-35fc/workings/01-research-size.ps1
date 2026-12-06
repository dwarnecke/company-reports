$ErrorActionPreference = 'Stop'

# Market inputs are research judgments anchored to IEA data-center electricity scenarios.
# Energy conversion keeps average workload and reserved capacity in the same model units.
$worldFacilityEnergyTWh = [decimal]1250
$workloadFraction = [decimal]0.63
$facilityToITPowerRatio = [decimal]1.2
$hoursPerYear = [decimal]8760
$referenceKWPerGPU = [decimal]1.5
$workloadDownturnVolumeRatio = [decimal]0.80
$workloadDownturnPriceRatio = [decimal]0.52

# GW-years of average serving IT load, realization in USD billions per GW-year.
# The case sizes already reflect the operating regime and are after the cycle trough.
$cases = @(
    @{ Id = 'A'; P = [decimal]0.15; Volume5 = [decimal]7.5; Price5 = [decimal]9; Volume10 = [decimal]13; Price10 = [decimal]8.5; ExposedTrough = [decimal]0.25 },
    @{ Id = 'B'; P = [decimal]0.40; Volume5 = [decimal]6; Price5 = [decimal]7.5; Volume10 = [decimal]10; Price10 = [decimal]7.2; ExposedTrough = [decimal]0.40 },
    @{ Id = 'C'; P = [decimal]0.25; Volume5 = [decimal]4.5; Price5 = [decimal]5.5; Volume10 = [decimal]5; Price10 = [decimal]5.2; ExposedTrough = [decimal]0.60 },
    @{ Id = 'D'; P = [decimal]0.20 }
)
if (([decimal]4.5 * [decimal]5.5) -ne [decimal]24.75) { throw 'Decimal multiplication check failed.' }
$probabilityTotal = [decimal]0
foreach ($case in $cases) { $probabilityTotal += $case.P }
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }

$marketGWYears = $worldFacilityEnergyTWh * $workloadFraction / $facilityToITPowerRatio / ($hoursPerYear / [decimal]1000)
$billionGPUHoursPerGWYear = $hoursPerYear / ([decimal]1000 * $referenceKWPerGPU)
$troughExposedRevenueRatio = $workloadDownturnVolumeRatio * $workloadDownturnPriceRatio
"Period-10 market GW-years: $marketGWYears"
"Period-10 market billions of reference GPU-hours: $($marketGWYears * $billionGPUHoursPerGWYear)"
"Trough exposed revenue decline: $((1 - $troughExposedRevenueRatio) * 100)%"
foreach ($case in $cases) {
    if ($case.Id -eq 'D') { continue }
    $troughRevenueLoss = $case.ExposedTrough * (1 - $troughExposedRevenueRatio)
    [pscustomobject]@{
        Case = $case.Id
        Probability = $case.P
        Period5RevenueBn = $case.Volume5 * $case.Price5
        Period10RevenueBn = $case.Volume10 * $case.Price10
        Period10BillionsOfReferenceGPUHours = $case.Volume10 * $billionGPUHoursPerGWYear
        Period10VolumeSharePct = [decimal]100 * $case.Volume10 / $marketGWYears
        TroughRevenueShortfallPct = [decimal]100 * $troughRevenueLoss
    }
}
