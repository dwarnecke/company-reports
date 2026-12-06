# Analyst and Investor Day, September 23, 2026, Exhibit 99.2, slides 22 and 41.
# These rates and mileages are management illustrations, not realized averages.
[decimal]$taasPricePerMile = 2
[decimal]$taasAnnualMiles = 200000
[decimal]$daasPricePerMileIllustration = 0.85
[decimal]$daasAnnualMiles = 250000
[decimal]$customerConventionalCostPerMile = 2.50
[decimal]$customerAutonomousCostPerMile = 2
# ATA American Trucking Trends 2026. Revenue in USD billions, freight in billions of tons.
[decimal]$industryRevenue2025 = 936.4
[decimal]$industryRevenue2024 = 906
[decimal]$industryTons2025 = 11.46
[decimal]$industryTons2024 = 11.27

$ErrorActionPreference = 'Stop'
if (([decimal]100 * ([decimal]12 / [decimal]10 - [decimal]1)) -ne [decimal]20) {
    throw 'Percentage-growth arithmetic check failed.'
}

[pscustomobject][ordered]@{
    IllustratedTaaSAnnualRevenuePerTruck = $taasPricePerMile * $taasAnnualMiles
    IllustratedDaaSAnnualRevenuePerTruck = $daasPricePerMileIllustration * $daasAnnualMiles
    IllustratedCarrierSavingsPerMile = $customerConventionalCostPerMile - $customerAutonomousCostPerMile
    IllustratedCarrierSavingsPercent = [decimal]100 * ([decimal]1 - $customerAutonomousCostPerMile / $customerConventionalCostPerMile)
    IndustryRevenueGrowthPercent = [decimal]100 * ($industryRevenue2025 / $industryRevenue2024 - [decimal]1)
    IndustryTonnageGrowthPercent = [decimal]100 * ($industryTons2025 / $industryTons2024 - [decimal]1)
} | ConvertTo-Json
