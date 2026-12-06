$ErrorActionPreference = 'Stop'

# Vehicle miles are in millions. FHWA Highway Statistics 2024, Tables VM-1,
# VM-2 and VM-4. Growth uses FHWA 2026 VMT Forecast, Table 1, 20-year baseline.
$usCombinationMiles2024 = [decimal]192520
$annualCombinationGrowth = [decimal]0.013
$baseYear = 2024
$period5Year = 2031
$period10Year = 2036
$regionalInterstates = @(
    @{ State = 'Texas'; Rural = 20267; Urban = 58820; CombinationShare = [decimal]0.3032 },
    @{ State = 'Arizona'; Rural = 8283; Urban = 8692; CombinationShare = [decimal]0.2311 },
    @{ State = 'New Mexico'; Rural = 5388; Urban = 2740; CombinationShare = [decimal]0.2039 }
)

# Sizing judgments. Real 2026 USD per revenue mile. These are not cost inputs.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.25; Period5Miles = 2000; Period10Miles = 7000; RevenuePerMile = [decimal]0.90; MilesPerTruck = [decimal]250000; Regional = $false },
    @{ Id = 'B'; Probability = [decimal]0.35; Period5Miles = 1000; Period10Miles = 3500; RevenuePerMile = [decimal]0.70; MilesPerTruck = [decimal]250000; Regional = $false },
    @{ Id = 'C'; Probability = [decimal]0.20; Period5Miles = 90; Period10Miles = 200; RevenuePerMile = [decimal]2.00; MilesPerTruck = [decimal]200000; Regional = $true }
)
$distressProbability = [decimal]0.20

function Get-CompoundedMiles([decimal]$Miles, [decimal]$Rate, [int]$Years) {
    for ($year = 0; $year -lt $Years; $year++) {
        $Miles *= (1 + $Rate)
    }
    $Miles
}

if ((Get-CompoundedMiles 100 ([decimal]0.10) 2) -ne [decimal]121) {
    throw 'Known decimal growth calculation failed.'
}

$regionalMiles2024 = [decimal]0
foreach ($state in $regionalInterstates) {
    $stateMiles = ([decimal]$state.Rural + $state.Urban) * $state.CombinationShare
    $regionalMiles2024 += $stateMiles
    Write-Output "$($state.State) 2024 interstate combination miles (millions): $stateMiles"
}
$elapsedYears = $period10Year - $baseYear
$usMarket = Get-CompoundedMiles $usCombinationMiles2024 $annualCombinationGrowth $elapsedYears
$regionalMarket = Get-CompoundedMiles $regionalMiles2024 $annualCombinationGrowth $elapsedYears
Write-Output "National 2036 combination miles (millions): $usMarket"
Write-Output "Regional 2036 interstate combination miles (millions): $regionalMarket"

$probabilityTotal = $distressProbability
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $market = $usMarket
    if ($outcome.Regional) {
        $market = $regionalMarket
    }
    [pscustomobject]@{
        ID = $outcome.Id
        Probability = $outcome.Probability
        Period5 = $period5Year
        Period5RevenueMillions = $outcome.Period5Miles * $outcome.RevenuePerMile
        Period10 = $period10Year
        Period10RevenueMillions = $outcome.Period10Miles * $outcome.RevenuePerMile
        Period10SharePercent = 100 * [decimal]$outcome.Period10Miles / $market
        Period5TruckEquivalents = [decimal]$outcome.Period5Miles * 1000000 / $outcome.MilesPerTruck
        Period10TruckEquivalents = [decimal]$outcome.Period10Miles * 1000000 / $outcome.MilesPerTruck
    } | Format-List
}
if ($probabilityTotal -ne [decimal]1) {
    throw 'Outcome probabilities must sum to 1.'
}
Write-Output "Total probability including distress: $probabilityTotal"
