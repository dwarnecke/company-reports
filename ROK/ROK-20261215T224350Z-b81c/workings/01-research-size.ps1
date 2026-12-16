Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Revenue and market inputs in USD billions. Endpoints and growth rates are research judgments.
$RevenueToday = [decimal]8.989
$VendorMarket = [decimal]120
$InternalAndManualProxy = [decimal]15
$Paths = @(
    @{ Id = 'A'; Probability = [decimal]0.60; Sales5 = [decimal]11.3; Sales10 = [decimal]14.6; MarketGrowth = [decimal]0.045 }
    @{ Id = 'B'; Probability = [decimal]0.25; Sales5 = [decimal]13.0; Sales10 = [decimal]18.7; MarketGrowth = [decimal]0.055 }
    @{ Id = 'C'; Probability = [decimal]0.14; Sales5 = [decimal]9.3; Sales10 = [decimal]10.4; MarketGrowth = [decimal]0.04 }
)
$DistressProbability = [decimal]0.01
$Historical = @(
    @{ Name = 'ROK FY2016 to FY2026'; Start = [decimal]5.8795; End = $RevenueToday; Years = 10 }
    @{ Name = 'ROK FY2019 to FY2026'; Start = [decimal]6.6948; End = $RevenueToday; Years = 7 }
    @{ Name = 'ROK FY2021 to FY2026'; Start = [decimal]6.9974; End = $RevenueToday; Years = 5 }
    @{ Name = 'ROK FY2023 to FY2026'; Start = [decimal]9.058; End = $RevenueToday; Years = 3 }
    @{ Name = 'Cognex FY2018 to FY2025'; Start = [decimal]0.806338; End = [decimal]0.994359; Years = 7 }
    @{ Name = 'iRobot FY2021 to FY2024'; Start = [decimal]1.5650; End = [decimal]0.681849; Years = 3 }
)
$ManufacturingHandMovers = [decimal]406630
$AnnualHandMoverWage = [decimal]42620
$ManufacturingInspectors = [decimal]377260
$AnnualInspectorWage = [decimal]51990
$IllustrativeTaskEquivalents = [decimal]300000
$IllustrativeTaskValue = [decimal]50000
$PeakFactoryConstruction = [decimal]250233
$CurrentFactoryConstruction = [decimal]168637
$RobotRevenueFactor = [decimal]0.942
$RobotVolumeFactor = [decimal]0.976
$MotionRevenueFactor2024 = [decimal]0.935
$MotionRevenueFactor2025 = [decimal]0.98
$MotionRecoveryFactor2026 = [decimal]1.039
$CycleMargins = @(
    @{ Name = 'Latest cycle FY23-26'; Income = @(1535.8,1192,1199,1769); Sales = @(9058,8264,8342,8989) }
    @{ Name = 'Pandemic FY19-21'; Income = @(1361.6,1115.4,1217.7); Sales = @(6694.8,6329.8,6997.4) }
    @{ Name = 'Oil cycle FY14-18'; Income = @(1183.8,1196.7,1008.1,1110.3,1297.0); Sales = @(6623.5,6307.9,5879.5,6311.3,6666.0) }
    @{ Name = 'Credit crisis FY08-11'; Income = @(858.6,341.5,613.1,929.2); Sales = @(5697.8,4332.5,4857,6000.4) }
)

function Get-CompoundedValue([decimal]$StartingValue, [decimal]$Factor, [int]$Years) {
    $result = $StartingValue
    for ($year = 0; $year -lt $Years; $year++) { $result *= $Factor }
    return $result
}

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $low = [decimal]0
    $high = [decimal]2
    for ($step = 0; $step -lt 48; $step++) {
        $midpoint = ($low + $high) / 2
        if ((Get-CompoundedValue $Start $midpoint $Years) -lt $End) {
            $low = $midpoint
        } else {
            $high = $midpoint
        }
    }
    return [decimal]::Round(100 * (($low + $high) / 2 - 1), 2)
}

if ((Get-CompoundedValue 100 1.1 2) -ne [decimal]121 -or (Get-AnnualGrowth 100 121 2) -ne [decimal]10) {
    throw 'Two-year 10% arithmetic check failed.'
}
Write-Output 'Decimal arithmetic check passed: 100 grows to 121 at 10% in two years.'

$marketToday = $VendorMarket + $InternalAndManualProxy
$shareToday = 100 * $RevenueToday / $marketToday
$probabilityTotal = $DistressProbability
$outcomeOutput = foreach ($path in $Paths) {
    $probabilityTotal += $path.Probability
    $market10 = Get-CompoundedValue $marketToday (1 + $path.MarketGrowth) 10
    [pscustomobject]@{
        ID = $path.Id
        Probability = $path.Probability
        Sales5 = $path.Sales5
        Sales10 = $path.Sales10
        CAGR5Pct = Get-AnnualGrowth $RevenueToday $path.Sales5 5
        CAGR10Pct = Get-AnnualGrowth $RevenueToday $path.Sales10 10
        CAGRBetweenPct = Get-AnnualGrowth $path.Sales5 $path.Sales10 5
        Market10UsdBn = [decimal]::Round($market10, 1)
        Share10Pct = [decimal]::Round(100 * $path.Sales10 / $market10, 2)
    }
}
if ($probabilityTotal -ne 1) { throw "Probabilities add to $probabilityTotal." }
$outcomeOutput | Format-Table -AutoSize
Write-Output "Market today: $marketToday billion. Today share: $([decimal]::Round($shareToday, 2))%. Outcome probabilities including distress sum to $probabilityTotal."

$historicalOutput = foreach ($comparison in $Historical) {
    [pscustomobject]@{ Comparison = $comparison.Name; CAGR_Pct = Get-AnnualGrowth $comparison.Start $comparison.End $comparison.Years }
}
$historicalOutput | Format-Table -AutoSize

$cycleOutput = foreach ($cycle in $CycleMargins) {
    $marginSum = [decimal]0
    for ($index = 0; $index -lt $cycle.Income.Count; $index++) {
        $marginSum += 100 * [decimal]$cycle.Income[$index] / [decimal]$cycle.Sales[$index]
    }
    [pscustomobject]@{ Cycle = $cycle.Name; MeanMarginPct = [decimal]::Round($marginSum / $cycle.Income.Count, 2) }
}
$cycleOutput | Format-Table -AutoSize
[pscustomobject]@{
    MotionDeclinePct = 100 * ($MotionRevenueFactor2024 * $MotionRevenueFactor2025 - 1)
    Motion2026GapToPeakPct = 100 * ($MotionRevenueFactor2024 * $MotionRevenueFactor2025 * $MotionRecoveryFactor2026 - 1)
    OilCycleIndustryDeclinePct = 100 * ([decimal]0.955 * [decimal]0.995 - 1)
    NorthAmericanRobotOrderValuePerUnit = [decimal]723500000 / 10989
    FactoryConstructionDeclinePct = [decimal]::Round(100 * ($CurrentFactoryConstruction / $PeakFactoryConstruction - 1), 2)
    RobotAvgRevenuePerUnitChangePct = [decimal]::Round(100 * ($RobotRevenueFactor / $RobotVolumeFactor - 1), 2)
    LaborScaleCheckUsdBn = ($ManufacturingHandMovers * $AnnualHandMoverWage + $ManufacturingInspectors * $AnnualInspectorWage) / 1000000000
    IllustrativeTaskProxyUsdBn = $IllustrativeTaskEquivalents * $IllustrativeTaskValue / 1000000000
} | Format-List
