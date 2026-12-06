$ErrorActionPreference = 'Stop'

# Uber Technologies, Inc. research-stage calculations.
# Units are USD millions except per-user/per-trip figures and percentages.
# Filing inputs: FY 2025 Form 10-K and Q3 2026 Form 10-Q.

# Fiscal-year inputs: FY2023, FY2024, FY2025.
$RevenueFY = [ordered]@{ FY2023 = [decimal]37281; FY2024 = [decimal]43978; FY2025 = [decimal]52017 }
$OperatingIncomeFY = [ordered]@{ FY2023 = [decimal]1110; FY2024 = [decimal]2799; FY2025 = [decimal]5565 }
$NetIncomeFY = [ordered]@{ FY2023 = [decimal]1887; FY2024 = [decimal]9856; FY2025 = [decimal]10053 }
$DepreciationAmortizationFY = [ordered]@{ FY2023 = [decimal]823; FY2024 = [decimal]711; FY2025 = [decimal]719 }
$CapitalExpenditureFY = [ordered]@{ FY2023 = [decimal]223; FY2024 = [decimal]242; FY2025 = [decimal]336 }
$StockCompensationFY = [ordered]@{ FY2023 = [decimal]1935; FY2024 = [decimal]1796; FY2025 = [decimal]1826 }
$AcquisitionCashFY = [ordered]@{ FY2023 = [decimal]0; FY2024 = [decimal]0; FY2025 = [decimal]815 }
$ResearchDevelopmentFY = [ordered]@{ FY2023 = [decimal]3164; FY2024 = [decimal]3109; FY2025 = [decimal]3402 }
$OperatingCashFlowFY = [ordered]@{ FY2023 = [decimal]3585; FY2024 = [decimal]7137; FY2025 = [decimal]10099 }
$NonGaapOperatingIncomeFY2025 = [decimal]6453

# Working-capital cash-flow components. A positive sum is a source of cash.
$WorkingCapitalFY = [ordered]@{
    FY2023 = @([decimal]-758, [decimal]-1462, [decimal]191, [decimal]64, [decimal]2230, [decimal]80, [decimal]-180)
    FY2024 = @([decimal]-142, [decimal]-694, [decimal]196, [decimal]86, [decimal]2819, [decimal]330, [decimal]-221)
    FY2025 = @([decimal]-466, [decimal]-1028, [decimal]177, [decimal]126, [decimal]2660, [decimal]967, [decimal]-209)
}

# Nine-month inputs used to bridge FY2025 to TTM ended September 30, 2026.
$NineMonth2025 = [ordered]@{
    Revenue = [decimal]37651; OperatingIncome = [decimal]3791; NetIncome = [decimal]9757
    DepreciationAmortization = [decimal]534; CapitalExpenditure = [decimal]261
    StockCompensation = [decimal]1375; AcquisitionCash = [decimal]804
    WorkingCapitalCashSource = [decimal]1575; ResearchDevelopment = [decimal]2517
    NonMarketableEquityPurchases = [decimal]286
}
$NineMonth2026 = [ordered]@{
    Revenue = [decimal]42160; OperatingIncome = [decimal]5260; NetIncome = [decimal]3169
    DepreciationAmortization = [decimal]584; CapitalExpenditure = [decimal]239
    StockCompensation = [decimal]1623; AcquisitionCash = [decimal]1555
    WorkingCapitalCashSource = [decimal]841; ResearchDevelopment = [decimal]3267
    NonMarketableEquityPurchases = [decimal]805
}
$OperatingCashFlowNineMonth2025 = [decimal]7216
$OperatingCashFlowNineMonth2026 = [decimal]7852
$NonGaapOperatingIncomeNineMonth2025 = [decimal]4535
$NonGaapOperatingIncomeNineMonth2026 = [decimal]6330
$NonMarketableEquityPurchasesFY = [ordered]@{ FY2023 = [decimal]52; FY2024 = [decimal]289; FY2025 = [decimal]676 }
$AcquiredIntangiblesFY = [ordered]@{ FY2023 = [decimal]0; FY2024 = [decimal]0; FY2025 = [decimal]132 }
$AcquiredIntangiblesNineMonth2025 = [decimal]132
$AcquiredIntangiblesNineMonth2026 = [decimal]498

# Segment and operating-statistic inputs.
$FY2025 = [ordered]@{
    MobilityRevenue = [decimal]29670; DeliveryRevenue = [decimal]17248; FreightRevenue = [decimal]5099
    MobilityGrossBookings = [decimal]97497; DeliveryGrossBookings = [decimal]90864; FreightGrossBookings = [decimal]5093
    MobilityOperatingIncome = [decimal]7207; DeliveryOperatingIncome = [decimal]3153; FreightOperatingIncome = [decimal]-109
    Trips = [decimal]13567
}
$Q3_2026 = [ordered]@{
    MobilityRevenue = [decimal]7520; DeliveryRevenue = [decimal]5488; FreightRevenue = [decimal]1758
    MobilityGrossBookings = [decimal]29512; DeliveryGrossBookings = [decimal]28539; FreightGrossBookings = [decimal]1768
    MobilityOperatingIncome = [decimal]2362; DeliveryOperatingIncome = [decimal]1057; FreightOperatingIncome = [decimal]-33
    Trips = [decimal]4061; MonthlyActivePlatformConsumers = [decimal]215; Months = [decimal]3
}

# Debt principal by contractual maturity year at September 30, 2026.
$DebtByYear = [ordered]@{
    2028 = [decimal]2925; 2029 = [decimal]2352; 2030 = [decimal]1250; 2031 = [decimal]1000
    2032 = [decimal]1136; 2034 = [decimal]2636; 2035 = [decimal]1250; 2038 = [decimal]1136
    2046 = [decimal]852; 2054 = [decimal]1250
}

function Get-DecimalPower([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    for ($i = 0; $i -lt $Exponent; $i++) { $result *= $Base }
    return $result
}

function Get-Sum([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Get-TTM([decimal]$FullYear, [decimal]$CurrentNineMonths, [decimal]$PriorNineMonths) {
    return $FullYear + $CurrentNineMonths - $PriorNineMonths
}

function Format-Percent([decimal]$Numerator, [decimal]$Denominator) {
    return ('{0:N2}%' -f (($Numerator / $Denominator) * [decimal]100))
}

# Required arithmetic sanity check: 1.05 squared by repeated decimal multiplication.
$knownCheck = Get-DecimalPower -Base ([decimal]1.05) -Exponent 2
if ($knownCheck -ne [decimal]1.1025) { throw "Decimal arithmetic check failed: $knownCheck" }

$workingCapitalCashSource = [ordered]@{}
foreach ($year in $WorkingCapitalFY.Keys) {
    $workingCapitalCashSource[$year] = Get-Sum -Values $WorkingCapitalFY[$year]
}

$ttm = [ordered]@{
    Revenue = Get-TTM $RevenueFY.FY2025 $NineMonth2026.Revenue $NineMonth2025.Revenue
    OperatingIncome = Get-TTM $OperatingIncomeFY.FY2025 $NineMonth2026.OperatingIncome $NineMonth2025.OperatingIncome
    NetIncome = Get-TTM $NetIncomeFY.FY2025 $NineMonth2026.NetIncome $NineMonth2025.NetIncome
    DepreciationAmortization = Get-TTM $DepreciationAmortizationFY.FY2025 $NineMonth2026.DepreciationAmortization $NineMonth2025.DepreciationAmortization
    CapitalExpenditure = Get-TTM $CapitalExpenditureFY.FY2025 $NineMonth2026.CapitalExpenditure $NineMonth2025.CapitalExpenditure
    StockCompensation = Get-TTM $StockCompensationFY.FY2025 $NineMonth2026.StockCompensation $NineMonth2025.StockCompensation
    AcquisitionCash = Get-TTM $AcquisitionCashFY.FY2025 $NineMonth2026.AcquisitionCash $NineMonth2025.AcquisitionCash
    WorkingCapitalCashSource = Get-TTM $workingCapitalCashSource.FY2025 $NineMonth2026.WorkingCapitalCashSource $NineMonth2025.WorkingCapitalCashSource
    ResearchDevelopment = Get-TTM $ResearchDevelopmentFY.FY2025 $NineMonth2026.ResearchDevelopment $NineMonth2025.ResearchDevelopment
    NonMarketableEquityPurchases = Get-TTM $NonMarketableEquityPurchasesFY.FY2025 $NineMonth2026.NonMarketableEquityPurchases $NineMonth2025.NonMarketableEquityPurchases
    AcquiredIntangibles = Get-TTM $AcquiredIntangiblesFY.FY2025 $AcquiredIntangiblesNineMonth2026 $AcquiredIntangiblesNineMonth2025
    OperatingCashFlow = Get-TTM $OperatingCashFlowFY.FY2025 $OperatingCashFlowNineMonth2026 $OperatingCashFlowNineMonth2025
    NonGaapOperatingIncome = Get-TTM $NonGaapOperatingIncomeFY2025 $NonGaapOperatingIncomeNineMonth2026 $NonGaapOperatingIncomeNineMonth2025
}

$debtTotal = Get-Sum -Values ([decimal[]]$DebtByYear.Values)
if ($debtTotal -ne [decimal]15787) { throw "Debt maturity sum does not reconcile: $debtTotal" }

Write-Output "Known decimal check (1.05^2): $knownCheck"
Write-Output ""
Write-Output "Baseline (USD millions; working-capital investment is negative when accruals are a cash source)"
[pscustomobject]@{
    Period = 'TTM 2026-09-30'; Revenue = $ttm.Revenue; OperatingIncome = $ttm.OperatingIncome
    NetIncome = $ttm.NetIncome; DandA = $ttm.DepreciationAmortization; Capex = $ttm.CapitalExpenditure
    WorkingCapitalInvestment = -$ttm.WorkingCapitalCashSource; SBC = $ttm.StockCompensation
    AcquisitionCash = $ttm.AcquisitionCash; AcquiredIntangibles = $ttm.AcquiredIntangibles; RAndDExpensed = $ttm.ResearchDevelopment
    NonMarketableEquityPurchases = $ttm.NonMarketableEquityPurchases
    OperatingCashFlow = $ttm.OperatingCashFlow; FreeCashFlow = $ttm.OperatingCashFlow - $ttm.CapitalExpenditure
    NonGaapOperatingIncome = $ttm.NonGaapOperatingIncome
}
$baselineRows = foreach ($year in @('FY2025','FY2024','FY2023')) {
    [pscustomobject]@{
        Period = $year; Revenue = $RevenueFY[$year]; OperatingIncome = $OperatingIncomeFY[$year]
        NetIncome = $NetIncomeFY[$year]; DandA = $DepreciationAmortizationFY[$year]
        Capex = $CapitalExpenditureFY[$year]; WorkingCapitalInvestment = -$workingCapitalCashSource[$year]
        SBC = $StockCompensationFY[$year]; AcquisitionCash = $AcquisitionCashFY[$year]
        AcquiredIntangibles = $AcquiredIntangiblesFY[$year]; RAndDExpensed = $ResearchDevelopmentFY[$year]
        NonMarketableEquityPurchases = $NonMarketableEquityPurchasesFY[$year]
        OperatingCashFlow = $OperatingCashFlowFY[$year]; FreeCashFlow = $OperatingCashFlowFY[$year] - $CapitalExpenditureFY[$year]
    }
}
$baselineRows | Format-Table -AutoSize

Write-Output ""
Write-Output "FY2025 segment economics"
@(
    [pscustomobject]@{ Segment='Mobility'; RevenuePctBookings=Format-Percent $FY2025.MobilityRevenue $FY2025.MobilityGrossBookings; OperatingIncomePctBookings=Format-Percent $FY2025.MobilityOperatingIncome $FY2025.MobilityGrossBookings }
    [pscustomobject]@{ Segment='Delivery'; RevenuePctBookings=Format-Percent $FY2025.DeliveryRevenue $FY2025.DeliveryGrossBookings; OperatingIncomePctBookings=Format-Percent $FY2025.DeliveryOperatingIncome $FY2025.DeliveryGrossBookings }
    [pscustomobject]@{ Segment='Freight'; RevenuePctBookings=Format-Percent $FY2025.FreightRevenue $FY2025.FreightGrossBookings; OperatingIncomePctBookings=Format-Percent $FY2025.FreightOperatingIncome $FY2025.FreightGrossBookings }
) | Format-Table -AutoSize

Write-Output "Q3 2026 segment economics and engagement"
@(
    [pscustomobject]@{ Segment='Mobility'; RevenuePctBookings=Format-Percent $Q3_2026.MobilityRevenue $Q3_2026.MobilityGrossBookings; OperatingIncomePctBookings=Format-Percent $Q3_2026.MobilityOperatingIncome $Q3_2026.MobilityGrossBookings }
    [pscustomobject]@{ Segment='Delivery'; RevenuePctBookings=Format-Percent $Q3_2026.DeliveryRevenue $Q3_2026.DeliveryGrossBookings; OperatingIncomePctBookings=Format-Percent $Q3_2026.DeliveryOperatingIncome $Q3_2026.DeliveryGrossBookings }
    [pscustomobject]@{ Segment='Freight'; RevenuePctBookings=Format-Percent $Q3_2026.FreightRevenue $Q3_2026.FreightGrossBookings; OperatingIncomePctBookings=Format-Percent $Q3_2026.FreightOperatingIncome $Q3_2026.FreightGrossBookings }
) | Format-Table -AutoSize
$monthlyTripsPerConsumer = $Q3_2026.Trips / $Q3_2026.MonthlyActivePlatformConsumers / $Q3_2026.Months
$consumerBookingsPerTrip = ($Q3_2026.MobilityGrossBookings + $Q3_2026.DeliveryGrossBookings) / $Q3_2026.Trips
$consumerRevenuePerTrip = ($Q3_2026.MobilityRevenue + $Q3_2026.DeliveryRevenue) / $Q3_2026.Trips
Write-Output ('Monthly trips per MAPC: {0:N2}' -f $monthlyTripsPerConsumer)
Write-Output ('Consumer bookings per trip: ${0:N2}' -f $consumerBookingsPerTrip)
Write-Output ('Consumer revenue per trip: ${0:N2}' -f $consumerRevenuePerTrip)

Write-Output ""
Write-Output "Debt principal maturities (USD millions)"
$DebtByYear.GetEnumerator() | ForEach-Object { [pscustomobject]@{ Year=$_.Key; Principal=$_.Value } } | Format-Table -AutoSize
Write-Output "Total debt principal: $debtTotal"
