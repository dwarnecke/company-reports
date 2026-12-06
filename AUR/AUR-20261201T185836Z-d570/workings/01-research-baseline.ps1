$ErrorActionPreference = 'Stop'

# Aurora Innovation, Inc. FY2025 Form 10-K and Q3 2026 Form 10-Q.
# Flow inputs are in USD millions. Cash-flow changes retain their filed signs.
$annual = [ordered]@{
    FY2025 = @{ Revenue = 3; CostOfRevenue = 17; ResearchAndDevelopment = 745; SGA = 142; OperatingIncome = -901; NetIncome = -816; DA = 30; Capex = 31; SBC = 188; OtherAssetsCF = -9; OtherLiabilitiesCF = 67; OperatingLeaseLiabilitiesCF = -29; OperatingCashFlow = -581; DerivativeIncome = 29; OtherIncome = 56 }
    FY2024 = @{ Revenue = 0; CostOfRevenue = 0; ResearchAndDevelopment = 676; SGA = 110; OperatingIncome = -786; NetIncome = -748; DA = 21; Capex = 34; SBC = 144; OtherAssetsCF = -22; OtherLiabilitiesCF = -3; OperatingLeaseLiabilitiesCF = -26; OperatingCashFlow = -611; DerivativeIncome = -24; OtherIncome = 62 }
    FY2023 = @{ Revenue = 0; CostOfRevenue = 0; ResearchAndDevelopment = 716; SGA = 119; OperatingIncome = -835; NetIncome = -796; DA = 21; Capex = 15; SBC = 160; OtherAssetsCF = 1; OtherLiabilitiesCF = 22; OperatingLeaseLiabilitiesCF = -25; OperatingCashFlow = -598; DerivativeIncome = -20; OtherIncome = 59 }
}
$nineMonths2026 = @{ Revenue = 6; CostOfRevenue = 21; ResearchAndDevelopment = 609; SGA = 143; OperatingIncome = -767; NetIncome = -727; DA = 18; Capex = 92; SBC = 160; OtherAssetsCF = -2; OtherLiabilitiesCF = 2; OperatingLeaseLiabilitiesCF = -19; OperatingCashFlow = -554; DerivativeIncome = -4; OtherIncome = 44 }
$nineMonths2025 = @{ Revenue = 2; CostOfRevenue = 11; ResearchAndDevelopment = 551; SGA = 103; OperatingIncome = -663; NetIncome = -610; DA = 17; Capex = 23; SBC = 140; OtherAssetsCF = -6; OtherLiabilitiesCF = 46; OperatingLeaseLiabilitiesCF = -21; OperatingCashFlow = -435; DerivativeIncome = 12; OtherIncome = 41 }

$cash = [decimal]141
$shortTermInvestments = [decimal]893
$fy2025Liquidity = [decimal]221 + [decimal]1055 + [decimal]183
$classAShares = [decimal]1730329427
$classBShares = [decimal]290118430
$fy2023YearEndSharesMillions = [decimal]1529
$restrictedStockUnitsMillions = [decimal]109
$optionsMillions = [decimal]77
$optionsWeightedAverageStrike = [decimal]2.26
$conditionalEarnoutSharesMillions = [decimal]5
# Nov. 30 last completed session as reported by market-data distributors.
# The second price is the Oct. 27 Nasdaq sale reported in the SEC prospectus.
$referenceSharePrice = [decimal]4.16
$filedReferenceSharePrice = [decimal]5.12
$atmGrossProceeds = [decimal]1174785034
$atmSharesIssued = [decimal]189522984
$refreshedAtmCapacity = [decimal]1000000000
$previousAtmCapacityRemaining = [decimal]245835654

# Issuer's Sept. 23 investor day illustrations, not claimed realized results.
$taasMilesPerTruck = [decimal]200000
$taasPricePerMile = [decimal]2
$daasMilesPerTruck = [decimal]250000
$daasPricePerMile = [decimal]0.85
$conventionalCostPerMile = [decimal]2.50
$auroraCustomerCostPerMile = [decimal]2.00

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or
    ([decimal]10 + [decimal]7 - [decimal]4) -ne [decimal]13) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check passed: 0.1 + 0.2 = 0.3 and 10 + 7 - 4 = 13.'

$lines = @('Revenue', 'CostOfRevenue', 'ResearchAndDevelopment', 'SGA', 'OperatingIncome', 'NetIncome', 'DA', 'Capex', 'SBC', 'OtherAssetsCF', 'OtherLiabilitiesCF', 'OperatingLeaseLiabilitiesCF', 'OperatingCashFlow', 'DerivativeIncome', 'OtherIncome')
$ttm = @{}
foreach ($line in $lines) {
    $ttm[$line] = [decimal]$annual.FY2025[$line] + [decimal]$nineMonths2026[$line] - [decimal]$nineMonths2025[$line]
}
$periods = [ordered]@{ TTM = $ttm; FY2025 = $annual.FY2025; FY2024 = $annual.FY2024; FY2023 = $annual.FY2023; NineMonths2026 = $nineMonths2026; NineMonths2025 = $nineMonths2025 }
$columns = $periods.Keys -join ' | '
Write-Output "Line | $columns"
foreach ($line in $lines) {
    $values = foreach ($period in $periods.Values) { $period[$line] }
    Write-Output "$line | $($values -join ' | ')"
}

$grossProfit = foreach ($period in $periods.Values) { [decimal]$period.Revenue - [decimal]$period.CostOfRevenue }
$workingCapital = foreach ($period in $periods.Values) { -[decimal]$period.OtherAssetsCF - [decimal]$period.OtherLiabilitiesCF }
$changesIncludingLeases = foreach ($period in $periods.Values) { -[decimal]$period.OtherAssetsCF - [decimal]$period.OtherLiabilitiesCF - [decimal]$period.OperatingLeaseLiabilitiesCF }
$cashAfterCapex = foreach ($period in $periods.Values) { [decimal]$period.OperatingCashFlow - [decimal]$period.Capex }
$netIncomeWithoutDerivativeMarks = foreach ($period in $periods.Values) { [decimal]$period.NetIncome - [decimal]$period.DerivativeIncome }
Write-Output "GrossProfit | $($grossProfit -join ' | ')"
Write-Output "WorkingCapitalInvestmentProxy | $($workingCapital -join ' | ')"
Write-Output "OperatingAssetAndLiabilityInvestmentIncludingLeases | $($changesIncludingLeases -join ' | ')"
Write-Output "OperatingCashFlowLessCapex | $($cashAfterCapex -join ' | ')"
Write-Output "NetIncomeExcludingDerivativeMarks | $($netIncomeWithoutDerivativeMarks -join ' | ')"

$basicSharesMillions = ($classAShares + $classBShares) / [decimal]1000000
$netOptionsMillions = [decimal]0
if ($referenceSharePrice -gt $optionsWeightedAverageStrike) {
    $netOptionsMillions = $optionsMillions * ($referenceSharePrice - $optionsWeightedAverageStrike) / $referenceSharePrice
}
$netOptionsAtFiledPriceMillions = [decimal]0
if ($filedReferenceSharePrice -gt $optionsWeightedAverageStrike) {
    $netOptionsAtFiledPriceMillions = $optionsMillions * ($filedReferenceSharePrice - $optionsWeightedAverageStrike) / $filedReferenceSharePrice
}
$cumulativeResearch = [decimal]$annual.FY2025.ResearchAndDevelopment + [decimal]$annual.FY2024.ResearchAndDevelopment + [decimal]$annual.FY2023.ResearchAndDevelopment + [decimal]$nineMonths2026.ResearchAndDevelopment
$cumulativeCashUse = -[decimal]$annual.FY2025.OperatingCashFlow - [decimal]$annual.FY2024.OperatingCashFlow - [decimal]$annual.FY2023.OperatingCashFlow - [decimal]$nineMonths2026.OperatingCashFlow
$cumulativeCapex = [decimal]$annual.FY2025.Capex + [decimal]$annual.FY2024.Capex + [decimal]$annual.FY2023.Capex + [decimal]$nineMonths2026.Capex
$results = [ordered]@{
    'Sep. 30 unrestricted liquidity ($m)' = $cash + $shortTermInvestments
    'Liquidity decline from FY2025 ($m)' = $fy2025Liquidity - ($cash + $shortTermInvestments)
    'Oct. 21 basic Class A equivalents (millions)' = $basicSharesMillions
    'Approximate net option shares at reference price (millions)' = $netOptionsMillions
    'Illustrative economic diluted equivalents (millions)' = $basicSharesMillions + $restrictedStockUnitsMillions + $netOptionsMillions
    'Illustrative economic diluted equivalents at filed Oct. price (millions)' = $basicSharesMillions + $restrictedStockUnitsMillions + $netOptionsAtFiledPriceMillions
    'Gross award share sensitivity before exercise proceeds (millions)' = $basicSharesMillions + $restrictedStockUnitsMillions + $optionsMillions
    'Conditional earnouts to reconcile separately (millions)' = $conditionalEarnoutSharesMillions
    'Basic shares growth since FY2023 (%)' = ($basicSharesMillions / $fy2023YearEndSharesMillions - [decimal]1) * [decimal]100
    'Cumulative ATM gross price per share ($)' = $atmGrossProceeds / $atmSharesIssued
    'Increase in ATM capacity at amendment ($)' = $refreshedAtmCapacity - $previousAtmCapacityRemaining
    'Cumulative R&D from FY2023 through Q3 2026 ($m)' = $cumulativeResearch
    'Cumulative operating cash use plus capex from FY2023 through Q3 2026 ($m)' = $cumulativeCashUse + $cumulativeCapex
    'TaaS illustrated Aurora revenue per truck-year ($)' = $taasMilesPerTruck * $taasPricePerMile
    'DaaS illustrated Aurora revenue per truck-year ($)' = $daasMilesPerTruck * $daasPricePerMile
    'Illustrated customer-class cost reduction (%)' = ([decimal]1 - $auroraCustomerCostPerMile / $conventionalCostPerMile) * [decimal]100
    'TTM gross margin (%)' = ([decimal]$grossProfit[0] / [decimal]$ttm.Revenue) * [decimal]100
}
foreach ($result in $results.GetEnumerator()) {
    Write-Output "$($result.Key) = $($result.Value.ToString('0.######'))"
}
