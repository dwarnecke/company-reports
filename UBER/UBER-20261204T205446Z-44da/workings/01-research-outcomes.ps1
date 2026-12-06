$ErrorActionPreference = 'Stop'

# Endpoints are conditional economic midpoints. Units are annual billions of rides or orders.
# Prices are nominal USD recognized revenue per completed ride or order, including other segment sales.
$mobilityHybrid = @{ Units = [decimal[]]@(16, 24); RevenuePerUnit = [decimal[]]@(3.40, 3.40) }
$mobilityOpen = @{ Units = [decimal[]]@(18, 37); RevenuePerUnit = [decimal[]]@(3.40, 3.00) }
$mobilityDirect = @{ Units = [decimal[]]@(15, 17); RevenuePerUnit = [decimal[]]@(3.05, 2.90) }
$mobilityLabor = @{ Units = [decimal[]]@(14.5, 19); RevenuePerUnit = [decimal[]]@(3.20, 3.10) }
$deliveryOrganic = @{ Units = [decimal[]]@(9, 12); RevenuePerUnit = [decimal[]]@(3.45, 3.65) }
$deliveryAcquired = @{ Units = [decimal[]]@(3.5, 5.5); RevenuePerUnit = [decimal[]]@(3.10, 3.30) }
$laborDelivery = @{ Units = [decimal[]]@(8, 10); RevenuePerUnit = [decimal[]]@(3.30, 3.40) }
$freightBeforeCycle = [decimal]7.4
$freightCycleDecline = [decimal]0.266
$freightPeriod10 = [decimal]8
$market2018VehicleMiles = [decimal]4700
$marketVehicleGrowth = [decimal]0.018
$marketYears = 18
$milesPerCompletedRide = [decimal]5
$usFoodserviceRevenue2026 = [decimal]1360
$assumedCheckUSD = [decimal]20
$offPremiseFraction = [decimal]0.75
$retainedFootprintUSMultiple = [decimal]3
$decadeOrderGrowthFactor = [decimal]1.06
$preparedFoodFraction = [decimal]0.80
$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]0.40; Mobility = $mobilityHybrid; Delivery = $deliveryOrganic; Deal = $true },
    @{ ID = 'B'; Probability = [decimal]0.07; Mobility = $mobilityHybrid; Delivery = $deliveryOrganic; Deal = $false },
    @{ ID = 'C'; Probability = [decimal]0.25; Mobility = $mobilityOpen; Delivery = $deliveryOrganic; Deal = $true },
    @{ ID = 'D'; Probability = [decimal]0.04; Mobility = $mobilityOpen; Delivery = $deliveryOrganic; Deal = $false },
    @{ ID = 'E'; Probability = [decimal]0.15; Mobility = $mobilityDirect; Delivery = $deliveryOrganic; Deal = $true },
    @{ ID = 'F'; Probability = [decimal]0.03; Mobility = $mobilityDirect; Delivery = $deliveryOrganic; Deal = $false },
    @{ ID = 'G'; Probability = [decimal]0.04; Mobility = $mobilityLabor; Delivery = $laborDelivery; Deal = $true },
    @{ ID = 'H'; Probability = [decimal]0.01; Mobility = $mobilityLabor; Delivery = $laborDelivery; Deal = $false },
    @{ ID = 'I'; Probability = [decimal]0.01 }
)

if (([decimal]110 / [decimal]1.10) -ne [decimal]100) { throw 'Decimal check failed.' }
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
$mobilityMarketMiles = $market2018VehicleMiles
for ($year = 1; $year -le $marketYears; $year++) {
    $mobilityMarketMiles *= 1 + $marketVehicleGrowth
}
$foodMarketOrders = $usFoodserviceRevenue2026 / $assumedCheckUSD * $offPremiseFraction *
    $retainedFootprintUSMultiple * $decadeOrderGrowthFactor
$freight = ($freightBeforeCycle * (1 - $freightCycleDecline)), $freightPeriod10
$results = foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Mobility) { continue }
    for ($index = 0; $index -lt 2; $index++) {
        $mobility = $outcome.Mobility.Units[$index] * $outcome.Mobility.RevenuePerUnit[$index]
        $delivery = $outcome.Delivery.Units[$index] * $outcome.Delivery.RevenuePerUnit[$index]
        $deliveryOrders = $outcome.Delivery.Units[$index]
        if ($outcome.Deal) {
            $delivery += $deliveryAcquired.Units[$index] * $deliveryAcquired.RevenuePerUnit[$index]
            $deliveryOrders += $deliveryAcquired.Units[$index]
        }
        [pscustomobject]@{
            ID = $outcome.ID; Period = (5 + 5 * $index); Probability = $outcome.Probability
            MobilityUSD_Bn = $mobility; DeliveryUSD_Bn = $delivery; FreightUSD_Bn = $freight[$index]
            TotalUSD_Bn = $mobility + $delivery + $freight[$index]
            MobilityVehicleMiles_Bn = $outcome.Mobility.Units[$index] * $milesPerCompletedRide
            MobilityMarketSharePct = [decimal]::Round(
                $outcome.Mobility.Units[$index] * $milesPerCompletedRide / $mobilityMarketMiles * 100, 2)
            PreparedOrders_Bn = $deliveryOrders * $preparedFoodFraction
            PreparedFoodMarketSharePct = [decimal]::Round(
                $deliveryOrders * $preparedFoodFraction / $foodMarketOrders * 100, 2)
        }
    }
}
$results | Select-Object ID,Period,Probability,MobilityUSD_Bn,DeliveryUSD_Bn,FreightUSD_Bn,TotalUSD_Bn | Format-Table -AutoSize
$results | Where-Object Period -eq 10 |
    Select-Object ID,MobilityVehicleMiles_Bn,MobilityMarketSharePct,PreparedOrders_Bn,PreparedFoodMarketSharePct |
    Format-Table -AutoSize
[pscustomobject]@{
    TotalProbability = $probabilitySum
    MobilityBroadMarketVehicleMiles_Bn = [decimal]::Round($mobilityMarketMiles, 0)
    PreparedFoodMarketOrders_Bn = [decimal]::Round($foodMarketOrders, 1)
} | Format-List
