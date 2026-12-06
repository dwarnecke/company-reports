$ErrorActionPreference = 'Stop'

# FHWA Highway Statistics 2024: VM-1 national combination-truck miles in millions.
# VM-2 gives Texas interstate miles for all vehicles in millions, and VM-4
# gives the share driven by combination trucks on the same roads.
$nationalRuralInterstateMilesM = [decimal]59367
$nationalUrbanInterstateMilesM = [decimal]49968
$texasRuralInterstateMilesM = [decimal]20267
$texasUrbanInterstateMilesM = [decimal]58820
$texasRuralCombinationShare = [decimal]0.3032
$texasUrbanCombinationShare = [decimal]0.0826

# FHWA Spring 2025 baseline combination-truck VMT growth through 2043.
# Applying the national rate to interstate miles and Texas is a sizing judgment.
$annualMilesGrowth = [decimal]0.01
$fhwaBaseYear = 2024
$period10Year = 2036

# Conditional midpoint sizing inputs. Truck counts are average active trucks.
# Rates are rough blended dollars per paid mile for the size identity only.
$cases = @(
    [pscustomobject]@{
        ID = 'A'; Probability = [decimal]0.15; Market = 'US'
        Trucks5 = [decimal]20000; MilesPerTruck5 = [decimal]200000; Rate5 = [decimal]0.90
        Trucks10 = [decimal]55000; MilesPerTruck10 = [decimal]220000; Rate10 = [decimal]0.90
        InterstateShare10 = [decimal]0.90
    }
    [pscustomobject]@{
        ID = 'B'; Probability = [decimal]0.35; Market = 'US'
        Trucks5 = [decimal]10000; MilesPerTruck5 = [decimal]180000; Rate5 = [decimal]0.75
        Trucks10 = [decimal]30000; MilesPerTruck10 = [decimal]200000; Rate10 = [decimal]0.70
        InterstateShare10 = [decimal]0.90
    }
    [pscustomobject]@{
        ID = 'C'; Probability = [decimal]0.20; Market = 'Texas'
        Trucks5 = [decimal]2500; MilesPerTruck5 = [decimal]165000; Rate5 = [decimal]1.70
        Trucks10 = [decimal]4000; MilesPerTruck10 = [decimal]175000; Rate10 = [decimal]1.70
        InterstateShare10 = [decimal]0.80
    }
)
$restructuringProbability = [decimal]0.30

function Get-GrownMiles([decimal]$miles, [decimal]$growth, [int]$years) {
    for ($year = 0; $year -lt $years; $year++) {
        $miles *= 1 + $growth
    }

    $miles
}

if ((Get-GrownMiles 100 0.10 2) -ne [decimal]121 -or ([decimal]2500 * 100 * [decimal]0.80) -ne 200000) {
    throw 'Size arithmetic check failed.'
}

$probabilityTotal = $restructuringProbability
foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
}
if ($probabilityTotal -ne [decimal]1) {
    throw "Outcome probabilities sum to $probabilityTotal."
}

$nationalInterstateMilesM = $nationalRuralInterstateMilesM + $nationalUrbanInterstateMilesM
$texasInterstateMilesM = ($texasRuralInterstateMilesM * $texasRuralCombinationShare) +
    ($texasUrbanInterstateMilesM * $texasUrbanCombinationShare)
$yearsToPeriod10 = $period10Year - $fhwaBaseYear
$markets2024 = @{ US = $nationalInterstateMilesM; Texas = $texasInterstateMilesM }
$markets2036 = @{
    US = Get-GrownMiles $nationalInterstateMilesM $annualMilesGrowth $yearsToPeriod10
    Texas = Get-GrownMiles $texasInterstateMilesM $annualMilesGrowth $yearsToPeriod10
}
$million = [decimal]1000000

[pscustomobject]@{
    ProbabilityTotal = $probabilityTotal
    US2024InterstateCombinationMilesM = $markets2024.US
    Texas2024InterstateCombinationMilesM = $markets2024.Texas
    US2036InterstateCombinationMilesM = $markets2036.US
    Texas2036InterstateCombinationMilesM = $markets2036.Texas
} | Format-List

$results = foreach ($case in $cases) {
    $paidMiles5M = $case.Trucks5 * $case.MilesPerTruck5 / $million
    $paidMiles10M = $case.Trucks10 * $case.MilesPerTruck10 / $million
    $interstateMiles10M = $paidMiles10M * $case.InterstateShare10

    [pscustomobject]@{
        ID = $case.ID
        Probability = $case.Probability
        PaidMiles5M = $paidMiles5M
        Revenue5UsdM = $paidMiles5M * $case.Rate5
        PaidMiles10M = $paidMiles10M
        Revenue10UsdM = $paidMiles10M * $case.Rate10
        InterstateMiles10M = $interstateMiles10M
        InterstateMarketShare10Pct = [decimal]::Round(100 * $interstateMiles10M / $markets2036[$case.Market], 2)
    }
}
$results | Format-Table -AutoSize
