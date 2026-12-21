$ErrorActionPreference = 'Stop'

# USD billions except per-MW amounts in USD millions. Historical inputs come from
# IREN FY26 Form 10-K and September 2026 10-Q. Scenario revenues and market sizes are judgments.
$recentRevenue = [decimal]0.695007
$fy24Revenue = [decimal]0.187192
$fy26Revenue = [decimal]0.707007
$latestQuarterCloud = [decimal]0.200
$currentMarket = [decimal]300
$scenarioSizes = [ordered]@{
    A = @(7.5,12.5,1400,0.45)
    B = @(12,25,2200,0.20)
    C = @(3.5,4.5,950,0.15)
    D = @(4.5,6.5,1400,0.15)
    E = @(0,0,0,0.05)
}
$historicalMiningRevenue = @(@(5.47,5.01),@(16.75,9.55),@(17.04,12.00))
$horizonHardware = [decimal]5800
$horizonMegawatts = [decimal]200
$horizonRevenue = [decimal]9700
$nvidiaHardware = [decimal]1600
$nvidiaMegawatts = [decimal]60
$nvidiaRevenue = [decimal]3400
$hardwareYears = 5
$projectCashMargin = [decimal]0.85
$facilityCostLow = [decimal]11
$facilityCostHigh = [decimal]13
$facilityYears = 20
$facilityLeaseRevenue = [decimal]36200
$facilityLeaseYears = 15
$facilityLeaseMegawatts = [decimal]1410
$capitalChargeBenchmark = [decimal]0.09
$miningAllInDollarsPerMWh = [decimal]55.5
$miningEfficiencies = @(20,30,40)

function Get-GrowthRate([decimal]$Beginning, [decimal]$Ending, [int]$Years) {
    $target = $Ending / $Beginning
    $low = [decimal]0
    $high = $target + 1
    for ($iteration = 0; $iteration -lt 64; $iteration++) {
        $midpoint = ($low + $high) / 2
        $multiple = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $multiple *= $midpoint }
        if ($multiple -lt $target) { $low = $midpoint } else { $high = $midpoint }
    }
    return ($low + $high) / 2 - 1
}

function Get-CapitalRecoveryFactor([decimal]$Rate, [int]$Years) {
    $discount = [decimal]1
    $annuity = [decimal]0
    for ($year = 1; $year -le $Years; $year++) {
        $discount /= (1 + $Rate)
        $annuity += $discount
    }
    return 1 / $annuity
}

if ([decimal]::Round((Get-GrowthRate 100 121 2), 8) -ne [decimal]0.1) { throw 'Growth check failed.' }
if ([decimal]::Round((Get-CapitalRecoveryFactor 0.10 1), 8) -ne [decimal]1.10) { throw 'Capital recovery check failed.' }
$probabilityTotal = [decimal]0
'ID | P5 CAGR | P10 CAGR | P5 to P10 CAGR | P10 market share | market CAGR'
foreach ($entry in $scenarioSizes.GetEnumerator()) {
    $period5,$period10,$market10,$probability = $entry.Value
    $probabilityTotal += [decimal]$probability
    if ($market10 -gt 0) {
        '{0} | {1:P1} | {2:P1} | {3:P1} | {4:P2} | {5:P1}' -f $entry.Key,(Get-GrowthRate $recentRevenue $period5 5),(Get-GrowthRate $recentRevenue $period10 10),(Get-GrowthRate $period5 $period10 5),([decimal]$period10 / [decimal]$market10),(Get-GrowthRate $currentMarket $market10 10)
    }
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
'Current AI Cloud proxy market share | {0:P2}' -f (4 * $latestQuarterCloud / $currentMarket)
'FY24 to FY26 revenue CAGR | {0:P1}' -f (Get-GrowthRate $fy24Revenue $fy26Revenue 2)
foreach ($cycle in $historicalMiningRevenue) {
    'Mining industry revenue fall, {0} to {1} | {2:P1}' -f $cycle[0],$cycle[1],(1 - [decimal]$cycle[1] / [decimal]$cycle[0])
}
$annualRevenuePerMw = $horizonRevenue / $hardwareYears / $horizonMegawatts
$annualCashCostPerMw = $annualRevenuePerMw * (1 - $projectCashMargin)
$hardwareRecoveryPerMw = $horizonHardware / $horizonMegawatts * (Get-CapitalRecoveryFactor $capitalChargeBenchmark $hardwareYears)
$facilityRecoveryFactor = Get-CapitalRecoveryFactor $capitalChargeBenchmark $facilityYears
'Horizon annual revenue and direct cash cost per IT MW | {0:F2} | {1:F2}' -f $annualRevenuePerMw,$annualCashCostPerMw
'Horizon-equivalent new entrant cost range per IT MW | {0:F2} to {1:F2}' -f ($annualCashCostPerMw + $hardwareRecoveryPerMw + $facilityCostLow * $facilityRecoveryFactor),($annualCashCostPerMw + $hardwareRecoveryPerMw + $facilityCostHigh * $facilityRecoveryFactor)
$nvidiaHardwareRecovery = $nvidiaHardware / $nvidiaMegawatts * (Get-CapitalRecoveryFactor $capitalChargeBenchmark $hardwareYears)
'NVIDIA contract revenue per IT MW-year | {0:F2}' -f ($nvidiaRevenue / $hardwareYears / $nvidiaMegawatts)
'NVIDIA hardware with same imputed site cost and operating costs | {0:F2} to {1:F2}' -f ($annualCashCostPerMw + $nvidiaHardwareRecovery + $facilityCostLow * $facilityRecoveryFactor),($annualCashCostPerMw + $nvidiaHardwareRecovery + $facilityCostHigh * $facilityRecoveryFactor)
'Comparable facility lease revenue per critical IT MW-year | {0:F2}' -f ($facilityLeaseRevenue / $facilityLeaseYears / $facilityLeaseMegawatts)
foreach ($efficiency in $miningEfficiencies) {
    'Mining cash cost per PH/s-day at {0} J/TH | {1:F2}' -f $efficiency,([decimal]$efficiency * 24 / 1000 * $miningAllInDollarsPerMWh)
}
