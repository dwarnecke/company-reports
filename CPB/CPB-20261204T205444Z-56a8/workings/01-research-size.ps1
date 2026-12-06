# Median scenario endpoints. Revenue is USD billions on the FY2026 segment perimeter.
$MealsBase = [decimal]5.928
$SnacksBase = [decimal]3.816
$Horizon = 10
$Periods = @(5, 10)
$USPopulationBillions = [decimal]0.35
$DailyMealOpportunities = [decimal]3
$DaysPerYear = [decimal]365
$AtHomeSourcing = [decimal]0.86
$ApplicableMealsRevenueShare = [decimal]0.90
$NetRevenuePerUse = [decimal]1.25
$AtHomeSpending2025 = [decimal]1100
$AtHomeNominalGrowth = [decimal]0.03
$YearsTo2036From2025 = 11
$Scenarios = @(
    @{ Id = 'A'; Probability = [decimal]0.55; Meals = [decimal[]]@(-0.005, 0.02, 0.02); Snacks = [decimal[]]@(-0.05, 0, 0.015) }
    @{ Id = 'B'; Probability = [decimal]0.20; Meals = [decimal[]]@(-0.005, 0.02, 0.02); Snacks = [decimal[]]@(-0.05, 0.045, 0.035) }
    @{ Id = 'C'; Probability = [decimal]0.20; Meals = [decimal[]]@(-0.02, -0.01, 0.0025); Snacks = [decimal[]]@(-0.06, -0.03, -0.01) }
)
$RestructuringProbability = [decimal]0.05

if (([decimal]3 * [decimal]0.1) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
$Sum = $RestructuringProbability
foreach ($Scenario in $Scenarios) { $Sum += $Scenario.Probability }
if ($Sum -ne [decimal]1) { throw 'Probabilities must sum to one without rescaling.' }
$MarketMealOpportunities = $USPopulationBillions * $DailyMealOpportunities * $DaysPerYear * $AtHomeSourcing
$MarketSpending = $AtHomeSpending2025
for ($Year = 1; $Year -le $YearsTo2036From2025; $Year++) {
    $MarketSpending *= 1 + $AtHomeNominalGrowth
}
[pscustomobject]@{
    ProbabilitySum = $Sum
    MarketMealOpportunitiesBillions = [decimal]::Round($MarketMealOpportunities, 2)
    MarketSpendingUSDBillions = [decimal]::Round($MarketSpending, 2)
}
foreach ($Scenario in $Scenarios) {
    $Meals = $MealsBase
    $Snacks = $SnacksBase
    for ($Period = 1; $Period -le $Horizon; $Period++) {
        $RateIndex = 0
        if ($Period -gt 5) { $RateIndex = 2 }
        elseif ($Period -gt 1) { $RateIndex = 1 }
        $Meals *= 1 + $Scenario.Meals[$RateIndex]
        $Snacks *= 1 + $Scenario.Snacks[$RateIndex]
        if ($Periods -contains $Period) {
            $CPBMealUses = $Meals * $ApplicableMealsRevenueShare / $NetRevenuePerUse
            [pscustomobject]@{
                Id = $Scenario.Id
                Period = $Period
                Meals = [decimal]::Round($Meals, 3)
                Snacks = [decimal]::Round($Snacks, 3)
                Total = [decimal]::Round(($Meals + $Snacks), 3)
                CPBMealUsesBillions = [decimal]::Round($CPBMealUses, 2)
                SharePercent = [decimal]::Round((100 * $CPBMealUses / $MarketMealOpportunities), 2)
            }
        }
    }
}
