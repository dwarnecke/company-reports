$ErrorActionPreference = 'Stop'
# Filed revenue and EBIT in USD millions. Each row is an annual observation.
$cycles = [ordered]@{
    GreatRecession = @(
        @{ Year = 2008; Revenue = 6479; Ebit = -614; Impairment = 1521; Capex = 1202 }
        @{ Year = 2009; Revenue = 6755; Ebit = -979; Impairment = 2163; Capex = 1134 }
        @{ Year = 2010; Revenue = 7059; Ebit = 1024; Impairment = 0; Capex = 0 }
    )
    Pandemic = @(
        @{ Year = 2019; Revenue = 45764; Ebit = 6511; Impairment = 0; Capex = 7195 }
        @{ Year = 2020; Revenue = 48097; Ebit = 8405; Impairment = 0; Capex = 7415 }
        @{ Year = 2021; Revenue = 51682; Ebit = 10526; Impairment = 0; Capex = 7635 }
    )
    Election = @(
        @{ Year = 2024; Revenue = 55085; Ebit = 13118; Impairment = 0; Capex = 11269 }
        @{ Year = 2025; Revenue = 54774; Ebit = 12908; Impairment = 0; Capex = 11659 }
    )
}
$advertising = @{
    Charter = @(1780, 1468)
    Comcast2008 = @(1709, 1444)
    ComcastPandemic = @(607, 428)
}
$pandemicQuarter = @(
    @{ Revenue = 11347; Ebit = 1541; Capex = 1597 }
    @{ Revenue = 11696; Ebit = 1969; Capex = 1877 }
)
$advertisingNow = 487 # Q3 2026 combined, USD millions
$combinedQuarterRevenue = 16505
$adShock = 0.37 # Historical Q2 2020 Charter year-over-year decline, used as a one-quarter stress.
$variableContribution = 0.60 # Judgment used only to express the historical-size ad shock.
$baseEbitMargin = 3013 / 16505
$nextStressSales = $advertisingNow * $adShock

foreach ($name in $cycles.Keys) {
    $reported = @()
    $adjusted = @()
    foreach ($obs in $cycles[$name]) {
        $reported += $obs.Ebit / $obs.Revenue
        $adjusted += ($obs.Ebit + $obs.Impairment) / $obs.Revenue
        '{0} {1} EBIT margin {2:P2}, excluding franchise impairment {3:P2}' -f $name, $obs.Year, $reported[-1], $adjusted[-1]
    }
    '{0} arithmetic period averages: reported {1:P2}, adjusted {2:P2}' -f $name, ($reported | Measure-Object -Average).Average, ($adjusted | Measure-Object -Average).Average
}
foreach ($name in $advertising.Keys) {
    '{0} advertising revenue change {1:P2}' -f $name, ($advertising[$name][1]/$advertising[$name][0]-1)
}
foreach ($obs in $pandemicQuarter) {
    'Pandemic matched-quarter actual EBIT margin {0:P2}' -f ($obs.Ebit/$obs.Revenue)
}
$stressedMargin = ($baseEbitMargin*$combinedQuarterRevenue-$nextStressSales*$variableContribution) / ($combinedQuarterRevenue-$nextStressSales)
'One-quarter historical-size stress: sales decline {0:N0}m, lost sales as share of group revenue {1:P2}, illustrative quarter margin change {2:N2}pp' -f $nextStressSales, ($nextStressSales/$combinedQuarterRevenue), (100*($stressedMargin-$baseEbitMargin))
