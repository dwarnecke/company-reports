$ErrorActionPreference = 'Stop'

# All dollar inputs are USD. Company revenue inputs are in billions.
$trailingRevenue = 0.805831
$fiscal2024Revenue = 0.572931
$fiscal2026Revenue = 0.728992
$annualBroadMarket2025 = 28.37 # Grand View Research, Supply Chain Management Market (2025-2030).
$annualBroadMarket2030 = 48.59
$adjacentSoftwareShare = 0.50 # Judgment: portion relevant to Descartes workflows.
$softwareGrowthAfter2030 = 0.06 # Judgment.
$usWages = @(
    @{ Employment = 97670; MeanAnnualWage = 57230 }
    @{ Employment = 202810; MeanAnnualWage = 54740 }
    @{ Employment = 816870; MeanAnnualWage = 46810 }
    @{ Employment = 251040; MeanAnnualWage = 89730 }
)
$eligibleLegacyLaborShare = 0.25 # Judgment: addressable tasks, including spreadsheet-based work.
$usShareOfGlobalLegacySpend = 0.40 # Judgment.
$netLegacySpendGrowth = 0.025 # Judgment: nominal growth after automation.
$probabilities = [ordered]@{ DG1 = 0.45; DG2 = 0.20; DG3 = 0.15; DG4 = 0.15; DG5 = 0.04; DG6 = 0.01 }
$goingConcernSizes = [ordered]@{
    DG1 = @(1.35, 2.00)
    DG2 = @(1.60, 2.80)
    DG3 = @(1.02, 1.36)
    DG4 = @(0.99, 1.18)
    DG5 = @(0.85, 1.20)
}

function Get-Cagr($initial, $ending, $years) {
    [Math]::Pow($ending / $initial, (1 / $years)) - 1
}

if ([Math]::Abs(($probabilities.Values | Measure-Object -Sum).Sum - 1) -gt 0.000001) {
    throw 'The research probabilities must sum to 1.'
}
$usOccupationalWages = ($usWages | ForEach-Object { [long]$_.Employment * $_.MeanAnnualWage } |
    Measure-Object -Sum).Sum / 1e9
$legacyToday = $usOccupationalWages * $eligibleLegacyLaborShare / $usShareOfGlobalLegacySpend
$legacyYear10 = $legacyToday * [Math]::Pow(1 + $netLegacySpendGrowth, 10)
$softwareTo2030Cagr = Get-Cagr $annualBroadMarket2025 $annualBroadMarket2030 5
$softwareToday = $annualBroadMarket2025 * (1 + $softwareTo2030Cagr) * $adjacentSoftwareShare
$softwareYear10 = $annualBroadMarket2030 * [Math]::Pow(1 + $softwareGrowthAfter2030, 6) * $adjacentSoftwareShare
$marketToday = $legacyToday + $softwareToday
$marketYear10 = $legacyYear10 + $softwareYear10
'Gross US occupational wage base: USD {0:0.0}bn' -f $usOccupationalWages
'Legacy spend today and year 10: USD {0:0.0}bn and {1:0.0}bn' -f $legacyToday, $legacyYear10
'Software spend today and year 10: USD {0:0.0}bn and {1:0.0}bn' -f $softwareToday, $softwareYear10
'Combined today and year 10: USD {0:0.0}bn and {1:0.0}bn; CAGR {2:P1}' -f
    $marketToday, $marketYear10, (Get-Cagr $marketToday $marketYear10 10)
'Actual FY24-FY26 revenue CAGR: {0:P1}' -f (Get-Cagr $fiscal2024Revenue $fiscal2026Revenue 2)
'Current broad-market share proxy: {0:P2}' -f ($trailingRevenue / $marketToday)
foreach ($scenario in $goingConcernSizes.GetEnumerator()) {
    $year5 = $scenario.Value[0]
    $year10 = $scenario.Value[1]
    '{0} | probability {1:0.00} | revenue {2:0.00} and {3:0.00} | P0-5 CAGR {4:P1} | P5-10 CAGR {5:P1} | P0-10 CAGR {6:P1} | P10 share {7:P2}' -f
        $scenario.Key, $probabilities[$scenario.Key], $year5, $year10, (Get-Cagr $trailingRevenue $year5 5),
        (Get-Cagr $year5 $year10 5), (Get-Cagr $trailingRevenue $year10 10), ($year10 / $marketYear10)
}
'DG6 | probability {0:0.00} | no going-concern endpoint' -f $probabilities['DG6']
