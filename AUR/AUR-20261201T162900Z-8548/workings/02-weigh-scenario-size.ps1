# Cash figures are USD. Mileage inputs represent billions of combination-truck miles.
$valuationDate = [datetime]::new(2026, 12, 1)
[int]$marketBaseYear = 2024
[decimal]$marketBaseMiles = 192.520 # FHWA Highway Statistics 2024, Table VM-1, combination trucks.
[decimal]$marketGrowth = 0.013 # FHWA 2026 VMT forecasts, Table 3, 2024-2044 baseline.

# Miles are truck operating miles served, including repositioning, consistent with FHWA VMT.
# Revenue per operating mile is a blended yield after utilization and unbilled miles.
# A and B are primarily DaaS. C has material gross TaaS freight billings.
$scenarios = @(
    [pscustomobject]@{
        Id = 'A'; Name = 'Protected Platform'; Probability = [decimal]0.20
        Period5Miles = [decimal]7.00; Period5RevenuePerMile = [decimal]0.80
        Period10Miles = [decimal]20.00; Period10RevenuePerMile = [decimal]0.70
    }
    [pscustomobject]@{
        Id = 'B'; Name = 'Competitive Supply'; Probability = [decimal]0.40
        Period5Miles = [decimal]4.00; Period5RevenuePerMile = [decimal]0.55
        Period10Miles = [decimal]10.00; Period10RevenuePerMile = [decimal]0.50
    }
    [pscustomobject]@{
        Id = 'C'; Name = 'Regional Service'; Probability = [decimal]0.25
        Period5Miles = [decimal]0.25; Period5RevenuePerMile = [decimal]1.40
        Period10Miles = [decimal]0.60; Period10RevenuePerMile = [decimal]1.25
    }
)
[decimal]$distressProbability = 0.15
[decimal]$milesPerTruckIllustration = 250000 # 2026 Investor Day, slide 41, DaaS illustration.
[decimal]$milesPerBillion = 1000000000

$ErrorActionPreference = 'Stop'
if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) {
    throw 'Growth arithmetic check failed.'
}

$period5End = $valuationDate.AddYears(5)
$period10End = $valuationDate.AddYears(10)
$period10Market = $marketBaseMiles
for ($year = $marketBaseYear; $year -lt $period10End.Year; $year++) {
    $period10Market *= ([decimal]1 + $marketGrowth)
}

$totalProbability = $distressProbability
$results = foreach ($scenario in $scenarios) {
    $totalProbability += $scenario.Probability
    [pscustomobject][ordered]@{
        Id = $scenario.Id
        Name = $scenario.Name
        Probability = $scenario.Probability
        Period5RevenueUsdBillions = $scenario.Period5Miles * $scenario.Period5RevenuePerMile
        Period10RevenueUsdBillions = $scenario.Period10Miles * $scenario.Period10RevenuePerMile
        Period10MarketSharePct = [decimal]100 * $scenario.Period10Miles / $period10Market
        Period5TruckEquivalentsAtDaaSIllustration = $scenario.Period5Miles * $milesPerBillion / $milesPerTruckIllustration
        Period10TruckEquivalentsAtDaaSIllustration = $scenario.Period10Miles * $milesPerBillion / $milesPerTruckIllustration
    }
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must total exactly one.' }

[pscustomobject][ordered]@{
    Period5End = $period5End.ToString('yyyy-MM-dd')
    Period10End = $period10End.ToString('yyyy-MM-dd')
    Period10UsCombinationTruckMilesBillions = $period10Market
    DistressProbability = $distressProbability
    TotalProbability = $totalProbability
    ScenarioSizes = @($results)
} | ConvertTo-Json -Depth 4
