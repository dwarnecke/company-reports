# CoreWeave weigh-stage calculations
# Revenue uses annual average revenue-producing site MW equivalents.
# Prices are USD millions per MW-year. Capacity is GW-years.
# IEA Key Questions on Energy and AI (2026), ch. 1, Figure 1.5 supports the 2030 starting point.
# Subsequent growth, legacy capacity and draw assumptions are judgments, as are the company inputs.
$aiFacilityTWh2030 = [decimal]465
$energyGrowthAfter2030 = [decimal]0.11
$additionalLegacyWorkloadFraction = [decimal]0.05
$averagePowerDrawFraction = [decimal]0.80
$tWhPerContinuousGWYear = [decimal]8.76
$reportedMarketCapacityGW = [decimal]130
$yearsAfter2030 = 6
$cases = @(
    [pscustomobject]@{
        ID = 'A'
        Probability = [decimal]0.50
        Period5Capacity = [decimal]5.0
        Period5Yield = [decimal]12.0
        Period10Capacity = [decimal]9.0
        Period10Yield = [decimal]11.0
    }
    [pscustomobject]@{
        ID = 'B'
        Probability = [decimal]0.20
        Period5Capacity = [decimal]5.6
        Period5Yield = [decimal]17.0
        Period10Capacity = [decimal]11.0
        Period10Yield = [decimal]18.0
    }
    [pscustomobject]@{
        ID = 'C'
        Probability = [decimal]0.15
        Period5Capacity = [decimal]2.5
        Period5Yield = [decimal]10.0
        Period10Capacity = [decimal]1.5
        Period10Yield = [decimal]8.0
    }
)
$distressProbability = [decimal]0.15

# Comparable data from Amazon's 2015/2020/2025 10-K segment disclosures and Gartner's June 2026 release.
$awsRevenue = [decimal[]](7.880, 45.370, 128.725)
$gartner2030AICloudBillions = [decimal]267
$gartnerNeocloudShare = [decimal]0.20

$ErrorActionPreference = 'Stop'
$knownDiscountFactor = [decimal]1
foreach ($year in 1..2) {
    $knownDiscountFactor *= [decimal]1.10
}
if ([decimal]121 / $knownDiscountFactor -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

$aiFacilityTWh2036 = $aiFacilityTWh2030
foreach ($year in 1..$yearsAfter2030) {
    $aiFacilityTWh2036 *= ([decimal]1 + $energyGrowthAfter2030)
}
$marketTWh2036 = $aiFacilityTWh2036 * ([decimal]1 + $additionalLegacyWorkloadFraction)
$marketCapacityGW2036 = $marketTWh2036 / ($tWhPerContinuousGWYear * $averagePowerDrawFraction)

$probabilitySum = $distressProbability
$results = foreach ($case in $cases) {
    $probabilitySum += $case.Probability
    [pscustomobject]@{
        ID = $case.ID
        Probability = $case.Probability
        Period5RevenueBillions = $case.Period5Capacity * $case.Period5Yield
        Period10RevenueBillions = $case.Period10Capacity * $case.Period10Yield
        Period10CapacitySharePct = [decimal]100 * $case.Period10Capacity / $reportedMarketCapacityGW
    }
}

if ($probabilitySum -ne [decimal]1) {
    throw 'Outcome probabilities must sum to 1.'
}

[pscustomobject]@{
    AiFocusedElectricity2036TWh = $aiFacilityTWh2036
    ElectricityIncludingLegacy2036TWh = $marketTWh2036
    ImpliedCapacity2036GW = $marketCapacityGW2036
    RoundedPeriod10MarketGWYears = $reportedMarketCapacityGW
    DistressProbability = $distressProbability
    ProbabilitySum = $probabilitySum
    AwsFiveYearRevenueMultiple = $awsRevenue[1] / $awsRevenue[0]
    AwsTenYearRevenueMultiple = $awsRevenue[2] / $awsRevenue[0]
    GartnerImpliedNeocloudSpending2030Billions = $gartner2030AICloudBillions * $gartnerNeocloudShare
} | Format-List

$results | Format-Table -AutoSize
