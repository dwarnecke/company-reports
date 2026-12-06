$ErrorActionPreference = 'Stop'

# Aurora Q3 2026 Form 10-Q cover and Notes 5, 6, 7 and 10.
$classA = [decimal]1730329427
$classB = [decimal]290118430
$restrictedStockUnits = [decimal]109000000
$options = [decimal]77000000
$averageOptionStrike = [decimal]2.26
$contingentSponsorShares = [decimal]5000000 # Already-issued shares, rounded in the filing.
$sharePrice = [decimal]4.16 # ChartExchange, 2026-11-30 regular session close.
$sharesFY2025 = [decimal]1943000000
$sharesFY2023 = [decimal]1529000000
$sharesPerMillion = [decimal]1000000

# Aurora Q3 2026 Form 10-Q balance sheet, FY2025 Form 10-K cash flows and Q3 letter CFO section.
$cash = [decimal]141
$shortTermInvestments = [decimal]893
$cashFY2025 = [decimal]221
$shortTermInvestmentsFY2025 = [decimal]1055
$longTermInvestmentsFY2025 = [decimal]183
$cashFY2024 = [decimal]211
$shortTermInvestmentsFY2024 = [decimal]1012
$cashFY2023 = [decimal]501
$shortTermInvestmentsFY2023 = [decimal]699
$longTermInvestmentsFY2023 = [decimal]148
$currentLeaseLiability = [decimal]10
$longTermLeaseLiability = [decimal]70
$ltmOperatingCashBurnPlusCapex = [decimal]800
$q3OperatingCashBurn = [decimal]170
$q3Capex = [decimal]36
$monthsInYear = [decimal]12

# Aurora September 2026 Analyst & Investor Day, slides 22 and 40-45.
$taasPrice = [decimal]2.00
$taasAnnualMiles = [decimal]200000
$daasPrice = [decimal]0.85
$daasAnnualMiles = [decimal]250000
$companyIllustratedConventionalCost = [decimal]2.50
$companyIllustratedAutonomousCost = [decimal]2.00
$illustratedRoadRevenueConventional = [decimal]340000 # Slide 24, Fort Worth-Phoenix.
$illustratedRoadProfitConventional = [decimal]30000
$illustratedRoadRevenueAurora = [decimal]680000
$illustratedRoadProfitAurora = [decimal]190000
$company2030ExitFleetTarget = [decimal]30000
$company2030GrossMarginTarget = [decimal]0.60

# American Trucking Associations, American Trucking Trends 2026; FHWA Highway Statistics 2024, VM-1.
$freightRevenue2025 = [decimal]936.4
$freightRevenue2024 = [decimal]906
$freightTons2025 = [decimal]11.46
$freightTons2024 = [decimal]11.27
$combinationTruckMiles2024 = [decimal]192.520
$combinationTruckMiles2023 = [decimal]195.758

if (([decimal]1 - [decimal]2 / [decimal]4) * [decimal]100 -ne [decimal]50) {
    throw 'Decimal arithmetic check failed.'
}

$basicShares = $classA + $classB
$optionsNetOfStrike = $options * [math]::Max([decimal]0, [decimal]1 - $averageOptionStrike / $sharePrice)
$dilutedShares = $basicShares + $restrictedStockUnits + $optionsNetOfStrike
$grossShares = $basicShares + $restrictedStockUnits + $options
$liquidAssets = $cash + $shortTermInvestments
$taasRevenuePerTruck = $taasPrice * $taasAnnualMiles
$daasRevenuePerTruck = $daasPrice * $daasAnnualMiles

$results = [pscustomobject][ordered]@{
    'Issued economic shares, millions' = $basicShares / $sharesPerMillion
    'Issued-share market capitalization, USD millions' = [decimal]::Round($basicShares * $sharePrice / $sharesPerMillion, 2)
    'Approximate incremental options after strike, millions' = [decimal]::Round($optionsNetOfStrike / $sharesPerMillion, 2)
    'Approximate point-in-time dilution, treasury method, millions' = [decimal]::Round($dilutedShares / $sharesPerMillion, 2)
    'Treasury method if outstanding sponsor shares forfeit, millions' = [decimal]::Round(($dilutedShares - $contingentSponsorShares) / $sharesPerMillion, 2)
    'Gross shares including awards, millions' = $grossShares / $sharesPerMillion
    'Shares increase since FY2025, percent' = [decimal]::Round(($basicShares / $sharesFY2025 - 1) * 100, 2)
    'Shares increase since FY2023, percent' = [decimal]::Round(($basicShares / $sharesFY2023 - 1) * 100, 2)
    'Sep 2026 cash and short-term investments, USD millions' = $liquidAssets
    'FY2025 cash and short-term investments, USD millions' = $cashFY2025 + $shortTermInvestmentsFY2025
    'FY2024 cash and short-term investments, USD millions' = $cashFY2024 + $shortTermInvestmentsFY2024
    'FY2023 cash and short-term investments, USD millions' = $cashFY2023 + $shortTermInvestmentsFY2023
    'FY2025 cash and short- and long-term investments, USD millions' = $cashFY2025 + $shortTermInvestmentsFY2025 + $longTermInvestmentsFY2025
    'FY2023 cash and short- and long-term investments, USD millions' = $cashFY2023 + $shortTermInvestmentsFY2023 + $longTermInvestmentsFY2023
    'Sep 2026 operating lease liabilities, USD millions' = $currentLeaseLiability + $longTermLeaseLiability
    'Q3 2026 operating cash use plus capex, USD millions' = $q3OperatingCashBurn + $q3Capex
    'September liquid assets at trailing cash-use pace, months' = [decimal]::Round($liquidAssets / $ltmOperatingCashBurnPlusCapex * $monthsInYear, 2)
    'Illustrative TaaS revenue per full truck-year, USD' = $taasRevenuePerTruck
    'Illustrative DaaS revenue per full truck-year, USD' = $daasRevenuePerTruck
    'Illustrative carrier cost saving, percent' = [decimal]::Round((1 - $companyIllustratedAutonomousCost / $companyIllustratedConventionalCost) * 100, 2)
    'Fort Worth-Phoenix illustrated conventional annual carrier cost, USD' = $illustratedRoadRevenueConventional - $illustratedRoadProfitConventional
    'Fort Worth-Phoenix illustrated autonomous annual carrier cost, USD' = $illustratedRoadRevenueAurora - $illustratedRoadProfitAurora
    'DaaS cost per mile implied by 60 percent gross margin, USD' = $daasPrice * (1 - $company2030GrossMarginTarget)
    'Annualized DaaS revenue if 30,000 trucks ran a full year, USD millions' = $daasRevenuePerTruck * $company2030ExitFleetTarget / $sharesPerMillion
    'ATA trucking revenue year-over-year change, percent' = [decimal]::Round(($freightRevenue2025 / $freightRevenue2024 - 1) * 100, 2)
    'ATA trucking tonnage year-over-year change, percent' = [decimal]::Round(($freightTons2025 / $freightTons2024 - 1) * 100, 2)
    'FHWA combination truck miles year-over-year change, percent' = [decimal]::Round(($combinationTruckMiles2024 / $combinationTruckMiles2023 - 1) * 100, 2)
}
$results | Format-List
