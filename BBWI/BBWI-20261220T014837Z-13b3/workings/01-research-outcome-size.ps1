$ErrorActionPreference = 'Stop'

# USD billions. Market anchor from BBWI July 2021 Investor Meeting slide 12; CY2020 U.S.
$bodyBeauty2020 = 71
$homeFragrance2020 = 11
$handSoap2020 = 5
# BEA nominal U.S. personal-care-products expenditures, series DOPCRC1A027NBEA.
$usPersonalCare2020 = 148.974
$usPersonalCare2025 = 212.512
# Extrapolation judgments for the demand-basket denominator.
$personalCare2026Growth = .045
$homeFragranceGrowthSince2020 = .025
$handSoapGrowthSince2020 = 0
$forwardBasketGrowth = .0375
$baseRevenue = 7.193
$baseUSRevenue = 6.460
$FY2021Revenue = 7.882
$FY2023Revenue = 7.429
$FY2025Revenue = 7.291
$FY2021ToBaseYears = 4.75
$FY2023ToBaseYears = 2.75
$FY2025ToBaseYears = .75
$outcomes = @(
    @{ID='A'; ProbabilityPct=40; P5=7.7; P10=9.3; USMixP10=.88},
    @{ID='B'; ProbabilityPct=20; P5=9.2; P10=13.2; USMixP10=.82},
    @{ID='C'; ProbabilityPct=25; P5=5.8; P10=6.2; USMixP10=.92},
    @{ID='D'; ProbabilityPct=10; P5=6.6; P10=7.6; USMixP10=.90},
    @{ID='E'; ProbabilityPct=5; P5=$null; P10=$null; USMixP10=$null}
)

function Get-AnnualGrowthPct($Start, $End, $Years) {
    [math]::Round(100 * ([math]::Pow($End / $Start, 1 / $Years) - 1), 2)
}

$bodyBeautyToday = $bodyBeauty2020 * ($usPersonalCare2025 / $usPersonalCare2020) * (1 + $personalCare2026Growth)
$homeFragranceToday = $homeFragrance2020 * [math]::Pow(1 + $homeFragranceGrowthSince2020, 6)
$handSoapToday = $handSoap2020 * [math]::Pow(1 + $handSoapGrowthSince2020, 6)
$marketToday = $bodyBeautyToday + $homeFragranceToday + $handSoapToday
$marketP10 = $marketToday * [math]::Pow(1 + $forwardBasketGrowth, 10)
$totalProbabilityPct = 0
foreach ($scenario in $outcomes) {
    $percentagePoints = $scenario.ProbabilityPct
    $totalProbabilityPct += $percentagePoints
    if ($percentagePoints -lt 1 -or (($percentagePoints -ge 10) -and (($percentagePoints % 5) -ne 0))) {
        throw "Invalid probability for outcome $($scenario.ID)."
    }
}
if ($totalProbabilityPct -ne 100) { throw "Outcome probabilities sum to $totalProbabilityPct percent." }

[pscustomobject]@{
    BodyBeautyToday = [math]::Round($bodyBeautyToday,2)
    HomeFragranceToday = [math]::Round($homeFragranceToday,2)
    HandSoapToday = [math]::Round($handSoapToday,2)
    USMarketToday = [math]::Round($marketToday,2)
    USMarketP10 = [math]::Round($marketP10,2)
    BBWIUSReportedShareTodayPct = [math]::Round(100 * $baseUSRevenue / $marketToday,2)
    GrowthFromFY2021Pct = Get-AnnualGrowthPct $FY2021Revenue $baseRevenue $FY2021ToBaseYears
    GrowthFromFY2023Pct = Get-AnnualGrowthPct $FY2023Revenue $baseRevenue $FY2023ToBaseYears
    GrowthFromFY2025Pct = Get-AnnualGrowthPct $FY2025Revenue $baseRevenue $FY2025ToBaseYears
    ProbabilityTotal = $totalProbabilityPct / 100
} | Format-List

$rows = foreach ($scenario in $outcomes) {
    if ($null -eq $scenario.P10) { continue }
    [pscustomobject]@{
        ID = $scenario.ID
        P5 = $scenario.P5
        P10 = $scenario.P10
        GrowthToP5Pct = Get-AnnualGrowthPct $baseRevenue $scenario.P5 5
        GrowthP5ToP10Pct = Get-AnnualGrowthPct $scenario.P5 $scenario.P10 5
        GrowthToP10Pct = Get-AnnualGrowthPct $baseRevenue $scenario.P10 10
        USRevenueP10 = [math]::Round($scenario.USMixP10 * $scenario.P10,2)
        USShareP10Pct = [math]::Round(100 * $scenario.USMixP10 * $scenario.P10 / $marketP10,2)
    }
}
$rows | Format-Table -AutoSize
