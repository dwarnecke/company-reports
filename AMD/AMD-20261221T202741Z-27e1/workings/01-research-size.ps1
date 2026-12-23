# US$ billions. AMD consolidated and Data Center TTM use the September 2026 10-Q and FY25 10-K.
$CurrentAmd = 45.436
$HistoricalAmd = 22.680
$HistoricalAmdYears = 2.75
$FY2021Amd = 16.434
$FY2025Amd = 34.639
$CurrentAmdDataCenter = 26.419
$FY2023AmdDataCenter = 6.496
$Idc2026ServerSystemSpending = 782.327
$ServerComputeAndNetworkContent = 0.55 # Judgment. Removes non-addressable system value.
$MarketRounding = 10
$Scenarios = @(
    @{ ID='A'; Probability=.40d; P5=170; P10=245; DC10=212; Market10=1250 },
    @{ ID='B'; Probability=.20d; P5=265; P10=420; DC10=375; Market10=1700 },
    @{ ID='C'; Probability=.15d; P5=105; P10=145; DC10=114; Market10=1050 },
    @{ ID='D'; Probability=.10d; P5=125; P10=155; DC10=128; Market10=1250 },
    @{ ID='E'; Probability=.09d; P5=85; P10=110; DC10=86; Market10=900 },
    @{ ID='F'; Probability=.05d; P5=65; P10=110; DC10=86; Market10=1150 },
    @{ ID='G'; Probability=.01d }
)

function Get-Cagr([double]$Start,[double]$End,[double]$Years) { [math]::Pow($End/$Start,1/$Years)-1 }

$ProbabilitySum = [decimal]0
foreach ($scenario in $Scenarios) { $ProbabilitySum += [decimal]$scenario.Probability }
if ($ProbabilitySum -ne 1) { throw "Probabilities sum to $ProbabilitySum" }
$MarketNow = [math]::Round($Idc2026ServerSystemSpending * $ServerComputeAndNetworkContent / $MarketRounding) * $MarketRounding
$Size = @(
    '| ID | Period-5 revenue (J) | Period-10 revenue (J) | Main market today to period 10 (J) | AMD share today to period 10 (D on J) | Yearly growth from today to period 5 / period 10, then market to period 10 (D on J) |'
    '|---|---:|---:|---:|---:|---|'
)
foreach ($scenario in $Scenarios) {
    if ($null -eq $scenario.P5) { $Size += '| G | n/a | n/a | n/a | n/a | Restructuring |'; continue }
    $Size += '| {0} | {1:N0} | {2:N0} | {3:N0} to {4:N0} | {5:P1} to {6:P1} | {7:P1} / {8:P1}, market {9:P1} |' -f $scenario.ID,$scenario.P5,$scenario.P10,$MarketNow,$scenario.Market10,($CurrentAmdDataCenter/$MarketNow),($scenario.DC10/$scenario.Market10),(Get-Cagr $CurrentAmd $scenario.P5 5),(Get-Cagr $CurrentAmd $scenario.P10 10),(Get-Cagr $MarketNow $scenario.Market10 10)
    '{0} period-10: Data Center {1:N0}; rest of AMD {2:N0}' -f $scenario.ID,$scenario.DC10,($scenario.P10-$scenario.DC10)
}
$Size | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '01-research-size-calculated.md')
$Size
'Consolidated FY23-to-TTM CAGR {0:P1}; FY21-to-FY25 CAGR {1:P1}; Data Center FY23-to-TTM CAGR {2:P1}; probabilities {3:N2}' -f (Get-Cagr $HistoricalAmd $CurrentAmd $HistoricalAmdYears),(Get-Cagr $FY2021Amd $FY2025Amd 4),(Get-Cagr $FY2023AmdDataCenter $CurrentAmdDataCenter $HistoricalAmdYears),$ProbabilitySum
