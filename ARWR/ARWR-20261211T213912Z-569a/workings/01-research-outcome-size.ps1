$baseRevenueM = [decimal]450.817
$priorRevenueM = [decimal]829.448
$twoYearsPriorRevenueM = [decimal]3.551
$severeUSNow = [decimal]2300000
$severeUSP10 = [decimal]2550000
$mixedProxyNow = [decimal]26800000
$mixedProxyP10 = [decimal]29000000
$roughAatdSevereGenotype = [decimal]90000
$illustrativeFibrosisFraction = [decimal]0.25
$fibrosisUSNow = [decimal]23000
$fibrosisUSP10 = [decimal]25000
$approximateAdultsAbroad = [decimal]450000000
$observedExtremeRateUK = [decimal]0.0021
$alternativePooledExtremeRateEurope = [decimal]0.0011
$extremeAbroadNow = [decimal]950000
$extremeAbroadP10 = [decimal]1050000
$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]0.50; P5Patients = [decimal]30000; P5Net = [decimal]27000; P5OtherM = [decimal]210; P10Patients = [decimal]55000; P10Net = [decimal]22000; P10OtherM = [decimal]440; MarketNow = $severeUSNow; MarketP10 = $severeUSP10 },
    @{ ID = 'B'; Probability = [decimal]0.25; P5Patients = [decimal]12000; P5Net = [decimal]25000; P5OtherM = [decimal]200; P10Patients = [decimal]18000; P10Net = [decimal]22000; P10OtherM = [decimal]254; MarketNow = $severeUSNow; MarketP10 = $severeUSP10 },
    @{ ID = 'C'; Probability = [decimal]0.07; P5Patients = [decimal]0; P5Net = [decimal]0; P5OtherM = [decimal]1050; P10Patients = [decimal]390000; P10Net = [decimal]5000; P10OtherM = [decimal]1650; MarketNow = $mixedProxyNow; MarketP10 = $mixedProxyP10 },
    @{ ID = 'R'; Probability = [decimal]0.10; P5Patients = [decimal]1800; P5Net = [decimal]55000; P5OtherM = [decimal]146; P10Patients = [decimal]3000; P10Net = [decimal]45000; P10OtherM = [decimal]220; MarketNow = $fibrosisUSNow; MarketP10 = $fibrosisUSP10 },
    @{ ID = 'L'; Probability = [decimal]0.05; P5Patients = [decimal]10000; P5Net = [decimal]18000; P5OtherM = [decimal]150; P10Patients = [decimal]24000; P10Net = [decimal]16000; P10OtherM = [decimal]256; MarketNow = $extremeAbroadNow; MarketP10 = $extremeAbroadP10 },
    @{ ID = 'D'; Probability = [decimal]0.03 }
)

function Get-AnnualGrowthRate {
    param([decimal]$Start, [decimal]$End, [int]$Periods)
    $target = $End / $Start
    $low = [decimal]0
    $high = [decimal]1
    while ($high -lt $target) { $high *= [decimal]2 }
    foreach ($iteration in 1..45) {
        $factor = ($low + $high) / [decimal]2
        $test = [decimal]1
        foreach ($year in 1..$Periods) { $test *= $factor }
        if ($test -lt $target) { $low = $factor } else { $high = $factor }
    }
    return [decimal]::Round((($low + $high) / [decimal]2 - [decimal]1) * [decimal]100, 2)
}

if ((Get-AnnualGrowthRate -Start 100 -End 121 -Periods 2) -ne [decimal]10) {
    throw 'Known two-year growth calculation failed.'
}

$totalProbability = [decimal]0
foreach ($outcome in $outcomes) { $totalProbability += $outcome.Probability }
if ($totalProbability -ne [decimal]1) { throw 'Scenario probabilities must sum to 1.' }
$results = foreach ($outcome in $outcomes) {
    if ($outcome.ID -eq 'D') { continue }
    $p5 = $outcome.P5Patients * $outcome.P5Net / [decimal]1000000 + $outcome.P5OtherM
    $p10 = $outcome.P10Patients * $outcome.P10Net / [decimal]1000000 + $outcome.P10OtherM
    [pscustomobject]@{
        ID = $outcome.ID
        Probability = $outcome.Probability
        P5RevenueM = $p5
        P10RevenueM = $p10
        CAGR0to5Pct = Get-AnnualGrowthRate -Start $baseRevenueM -End $p5 -Periods 5
        CAGR0to10Pct = Get-AnnualGrowthRate -Start $baseRevenueM -End $p10 -Periods 10
        CAGR5to10Pct = Get-AnnualGrowthRate -Start $p5 -End $p10 -Periods 5
        P10MarketSharePct = [decimal]::Round($outcome.P10Patients / $outcome.MarketP10 * 100, 2)
    }
}
$results | Format-Table -AutoSize
[pscustomobject]@{
    TotalProbability = $totalProbability
    HistoricalFY24ToFY26CAGRPct = Get-AnnualGrowthRate -Start $twoYearsPriorRevenueM -End $baseRevenueM -Periods 2
    HistoricalFY25YoYPct = Get-AnnualGrowthRate -Start $twoYearsPriorRevenueM -End $priorRevenueM -Periods 1
    HistoricalFY26YoYPct = Get-AnnualGrowthRate -Start $priorRevenueM -End $baseRevenueM -Periods 1
    RawApproximateAatdFibrosis = $roughAatdSevereGenotype * $illustrativeFibrosisFraction
    RawExtremePatientsAbroadUKProxy = $approximateAdultsAbroad * $observedExtremeRateUK
    RawExtremePatientsAbroadLowerEuropeProxy = $approximateAdultsAbroad * $alternativePooledExtremeRateEurope
} | Format-List
