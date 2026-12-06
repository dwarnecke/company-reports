$ErrorActionPreference = 'Stop'

# FHWA Highway Statistics 2024, table VM-1, and FHWA 2026 VMT forecast, table 1.
$baseYear = 2024
$period10Year = 2036
$baseCombinationMiles = [decimal]192520000000
$annualCombinationMileageGrowth = [decimal]0.013

# Scenario judgments. Equivalent trucks are annual-average revenue-active units.
# Unit prices are flat translation conventions for the size exercise.
$scenarios = @(
    [pscustomobject]@{
        Id = 'A'
        Probability = [decimal]0.25
        Period5Trucks = [decimal]18000
        Period10Trucks = [decimal]55000
        PaidMilesPerTruck = [decimal]225000
        RevenuePerPaidMile = [decimal]0.90
    }
    [pscustomobject]@{
        Id = 'B'
        Probability = [decimal]0.35
        Period5Trucks = [decimal]10000
        Period10Trucks = [decimal]25000
        PaidMilesPerTruck = [decimal]180000
        RevenuePerPaidMile = [decimal]0.70
    }
    [pscustomobject]@{
        Id = 'C'
        Probability = [decimal]0.20
        Period5Trucks = [decimal]1000
        Period10Trucks = [decimal]2000
        PaidMilesPerTruck = [decimal]175000
        RevenuePerPaidMile = [decimal]2.00
    }
)
$impairmentProbability = [decimal]0.20

$mileageCheck = [decimal]100 * ([decimal]1 + [decimal]0.10)
$mileageCheck *= [decimal]1 + [decimal]0.10
if ($mileageCheck -ne [decimal]121) { throw 'Decimal compounding check failed.' }

$period10Miles = $baseCombinationMiles
for ($year = $baseYear; $year -lt $period10Year; $year++) {
    $period10Miles *= [decimal]1 + $annualCombinationMileageGrowth
}

$totalProbability = $impairmentProbability
foreach ($scenario in $scenarios) {
    $totalProbability += $scenario.Probability
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to one.' }

[pscustomobject]@{
    Period10UsCombinationMilesBn = $period10Miles / [decimal]1000000000
    ImpairmentProbability = $impairmentProbability
    TotalProbability = $totalProbability
} | Format-List

$scenarios | ForEach-Object {
    $period5PaidMiles = $_.Period5Trucks * $_.PaidMilesPerTruck
    $period10PaidMiles = $_.Period10Trucks * $_.PaidMilesPerTruck
    [pscustomobject]@{
        ID = $_.Id
        Probability = $_.Probability
        PaidMilesP5Bn = $period5PaidMiles / [decimal]1000000000
        PaidMilesP10Bn = $period10PaidMiles / [decimal]1000000000
        RevenueP5UsdBn = $period5PaidMiles * $_.RevenuePerPaidMile / [decimal]1000000000
        RevenueP10UsdBn = $period10PaidMiles * $_.RevenuePerPaidMile / [decimal]1000000000
        PaidMilesAsPctOfP10UsCombinationMiles = [decimal]100 * $period10PaidMiles / $period10Miles
    }
} | Format-Table -AutoSize
