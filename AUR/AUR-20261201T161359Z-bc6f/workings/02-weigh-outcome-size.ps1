$ErrorActionPreference = 'Stop'

# FHWA 2024 Highway Statistics, VM-1, total rural and urban, combination trucks.
# FHWA 2026 VMT Forecast, Table 1, 2024-2044 baseline combination-truck growth.
$baseMilesBillions = [decimal]192.520
$annualMarketGrowth = [decimal]0.013
$baseYear = 2024
$period10Year = 2036

# Conditional midpoint judgments. Trucks are average revenue-active trucks
# over the period. Miles per truck are annual billed or haul-equivalent miles.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.20; Trucks5 = 20000; Miles5 = 215000; Fee5 = [decimal]0.85; Trucks10 = 65000; Miles10 = 225000; Fee10 = [decimal]0.85 }
    @{ Id = 'B'; Probability = [decimal]0.40; Trucks5 = 8000; Miles5 = 200000; Fee5 = [decimal]0.75; Trucks10 = 35000; Miles10 = 205000; Fee10 = [decimal]0.70 }
    @{ Id = 'C'; Probability = [decimal]0.15; Trucks5 = 1000; Miles5 = 190000; Fee5 = [decimal]2.00; Trucks10 = 2000; Miles10 = 200000; Fee10 = [decimal]2.00 }
)
$distressProbability = [decimal]0.25

$marketMilesBillions = $baseMilesBillions
for ($year = $baseYear + 1; $year -le $period10Year; $year++) {
    $marketMilesBillions *= [decimal]1 + $annualMarketGrowth
}
$probabilitySum = $distressProbability
$results = foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $miles5 = [decimal]$outcome.Trucks5 * [decimal]$outcome.Miles5
    $miles10 = [decimal]$outcome.Trucks10 * [decimal]$outcome.Miles10
    [pscustomobject][ordered]@{
        Id = $outcome.Id
        Probability = $outcome.Probability
        Period5RevenueBillions = $miles5 * $outcome.Fee5 / [decimal]1000000000
        Period10RevenueBillions = $miles10 * $outcome.Fee10 / [decimal]1000000000
        Period5MilesBillions = $miles5 / [decimal]1000000000
        Period10MilesBillions = $miles10 / [decimal]1000000000
        Period10MarketSharePercent = [decimal]100 * ($miles10 / [decimal]1000000000) / $marketMilesBillions
    }
}
if ($probabilitySum -ne [decimal]1) {
    throw "Probabilities sum to $probabilitySum."
}
Write-Output ('Period 10 U.S. combination truck miles, billions: {0:F3}' -f $marketMilesBillions)
Write-Output ('D probability: {0:F2}; total: {1:F2}' -f $distressProbability, $probabilitySum)
$results | Format-List
