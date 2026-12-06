$ErrorActionPreference = 'Stop'

# USD per billable mile. Truck counts are averages in each outcome year.
# Truck miles are total operated miles. The billable fraction is a judgment.
$outcomes = [ordered]@{
    A = @{ Probability = [decimal]0.25; Period5 = @{ Trucks = 20000; Miles = 220000; BillableFraction = 0.90; Price = 0.88 }; Period10 = @{ Trucks = 50000; Miles = 240000; BillableFraction = 0.90; Price = 0.85 } }
    B = @{ Probability = [decimal]0.35; Period5 = @{ Trucks = 6000; Miles = 200000; BillableFraction = 0.88; Price = 0.72 }; Period10 = @{ Trucks = 22000; Miles = 220000; BillableFraction = 0.88; Price = 0.70 } }
    C = @{ Probability = [decimal]0.20; Period5 = @{ Trucks = 500; Miles = 175000; BillableFraction = 0.85; Price = 1.90 }; Period10 = @{ Trucks = 1500; Miles = 180000; BillableFraction = 0.85; Price = 1.85 } }
    D = @{ Probability = [decimal]0.20 }
}

# FHWA Highway Statistics 2024, Table VM-1, and FHWA 2025 VMT forecasts, Table 1.
$usCombinationTruckMiles2024 = [decimal]192520000000
$annualTruckMileageGrowth = [decimal]0.01
$usMarketYears = 12

# TxDOT 2025 Roadway Inventory Report, Table 6, on-system truck DVMT.
# This regional proxy includes truck categories other than combination trucks.
$texasDailyOnSystemTruckMiles2025 = [decimal]88405426
$daysPerYear = [decimal]365
$texasMarketYears = 11
$steerAcceleratedMiles2035 = [decimal]33000000000

# Embark Aug. 2, 2023 Form 8-K and June 2023 merger prospectus.
$embarkMergerCashPerShare = [decimal]2.88
$embarkOldSharesPerNewShare = [decimal]20

if (([decimal]10 * [decimal]100 * [decimal]0.8 * [decimal]0.5) -ne [decimal]400 -or
    ([decimal]100 * [decimal]1.1 * [decimal]1.1) -ne [decimal]121) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check passed: 10 x 100 x 0.8 x 0.5 = 400 and 100 x 1.1 x 1.1 = 121.'

$usMarket = $usCombinationTruckMiles2024
for ($year = 0; $year -lt $usMarketYears; $year++) {
    $usMarket *= [decimal]1 + $annualTruckMileageGrowth
}
$texasMarket = $texasDailyOnSystemTruckMiles2025 * $daysPerYear
for ($year = 0; $year -lt $texasMarketYears; $year++) {
    $texasMarket *= [decimal]1 + $annualTruckMileageGrowth
}
Write-Output "Period 10 U.S. combination truck market (billion miles): $($usMarket / [decimal]1000000000)"
Write-Output "Period 10 Texas on-system truck proxy (billion miles): $($texasMarket / [decimal]1000000000)"
Write-Output "Embark cash per pre-split share (USD): $($embarkMergerCashPerShare / $embarkOldSharesPerNewShare)"

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes.GetEnumerator()) {
    $probabilitySum += $outcome.Value.Probability
    Write-Output "Outcome $($outcome.Key) probability: $($outcome.Value.Probability)"
    if ($outcome.Value.ContainsKey('Period5')) {
        foreach ($period in @('Period5', 'Period10')) {
            $inputs = $outcome.Value[$period]
            $operatedMiles = [decimal]$inputs.Trucks * [decimal]$inputs.Miles
            $billableMiles = $operatedMiles * [decimal]$inputs.BillableFraction
            $revenue = $billableMiles * [decimal]$inputs.Price
            Write-Output "$period operated miles: $operatedMiles, billable miles: $billableMiles, revenue USD: $revenue"
            if ($period -eq 'Period10') {
                $shareOfUs = [decimal]100 * $operatedMiles / $usMarket
                Write-Output "Period 10 share of U.S. combination truck miles (%): $shareOfUs"
                if ($outcome.Key -eq 'A') {
                    Write-Output "Scale comparison to Steer's accelerated 2035 driverless miles (%): $([decimal]100 * $operatedMiles / $steerAcceleratedMiles2035)"
                }
                if ($outcome.Key -eq 'C') {
                    Write-Output "Period 10 share of Texas on-system truck-mile proxy (%): $([decimal]100 * $operatedMiles / $texasMarket)"
                }
            }
        }
    }
}

if ($probabilitySum -ne [decimal]1) {
    throw 'Outcome probabilities must sum to one.'
}
Write-Output "Probability sum: $probabilitySum"
