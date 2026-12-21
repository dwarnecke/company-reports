$ErrorActionPreference = 'Stop'

# USD billions. Historical anchors from ServiceNow's 2025 10-K and Q3 2026 10-Q.
$fy23Revenue = 8.971
$fy25Revenue = 13.278
$nineMonth26Revenue = 11.863
$nineMonth25Revenue = 9.710
# Gartner October 2026 worldwide IT forecast, Table 1.
$worldSoftware = 1464
$worldPurchasedITServices = 1557
# Analyst estimates of relevant shares and net internal work, without double
# counting outsourced work included in purchased IT services.
$relevantSoftwareFraction = 0.17
$relevantServicesFraction = 0.04
$internalLaborBudget = 90
$marketRoundingIncrement = 25
# BLS occupational handbook, employment and median pay in 2025.
$usHelpdeskWorkers = 750600
$usHelpdeskAnnualWage = 61860
$usCustomerServiceWorkers = 2700000
$usCustomerServiceHourlyWage = 21.53
$annualHoursIllustrative = 2080
# Rough revenue, market budget and probability judgments as of December 19, 2026.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.45; Year5 = 33; Year10 = 52; Market10 = 750 }
    @{ Id = 'B'; Probability = [decimal]0.25; Year5 = 42; Year10 = 75; Market10 = 875 }
    @{ Id = 'C'; Probability = [decimal]0.15; Year5 = 19; Year10 = 20; Market10 = 650 }
    @{ Id = 'D'; Probability = [decimal]0.10; Year5 = 31; Year10 = 48; Market10 = 750 }
    @{ Id = 'E'; Probability = [decimal]0.04; Year5 = 31; Year10 = 50; Market10 = 750 }
    @{ Id = 'F'; Probability = [decimal]0.01; Year5 = $null; Year10 = $null; Market10 = 750 }
)

$revenueToday = $fy25Revenue + $nineMonth26Revenue - $nineMonth25Revenue
$marketRaw = $worldSoftware * $relevantSoftwareFraction +
             $worldPurchasedITServices * $relevantServicesFraction + $internalLaborBudget
$marketToday = [math]::Round($marketRaw / $marketRoundingIncrement) * $marketRoundingIncrement
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $p = $outcome.Probability
    if ($p -lt 0.01 -or ($p % 0.01) -ne 0 -or ($p -ge 0.10 -and ($p % 0.05) -ne 0)) {
        throw "Invalid probability for outcome $($outcome.Id)"
    }
    $probabilitySum += $p
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities must sum to one.' }

[pscustomobject]@{
    ProbabilitySum = $probabilitySum
    TTMRevenue = $revenueToday
    MarketSoftwareBudget = $worldSoftware * $relevantSoftwareFraction
    MarketPurchasedITServicesBudget = $worldPurchasedITServices * $relevantServicesFraction
    MarketInternalLaborBudget = $internalLaborBudget
    GrossUSHelpdeskWageProxy = $usHelpdeskWorkers * $usHelpdeskAnnualWage / 1e9
    GrossUSCustomerServiceWageProxy = $usCustomerServiceWorkers * $usCustomerServiceHourlyWage * $annualHoursIllustrative / 1e9
    MarketToday = $marketToday
    ShareTodayPct = 100 * $revenueToday / $marketToday
    FY23ToFY25CagrPct = 100 * ([math]::Pow($fy25Revenue / $fy23Revenue, 1/2) - 1)
    YtdGrowthPct = 100 * ($nineMonth26Revenue / $nineMonth25Revenue - 1)
} | Format-List

$results = foreach ($outcome in $outcomes) {
    $marketCagr = 100 * ([math]::Pow($outcome.Market10 / $marketToday, 1/10) - 1)
    if ($null -eq $outcome.Year5) {
        [pscustomobject]@{ Id = $outcome.Id; Probability = $outcome.Probability; P10Market = $outcome.Market10; MarketCagrPct = [math]::Round($marketCagr,1) }
        continue
    }
    [pscustomobject]@{
        Id = $outcome.Id
        Probability = $outcome.Probability
        P5Revenue = $outcome.Year5
        P10Revenue = $outcome.Year10
        P10Market = $outcome.Market10
        P10SharePct = [math]::Round(100 * $outcome.Year10 / $outcome.Market10, 1)
        P0To5CagrPct = [math]::Round(100 * ([math]::Pow($outcome.Year5 / $revenueToday, 1/5) - 1), 1)
        P5To10CagrPct = [math]::Round(100 * ([math]::Pow($outcome.Year10 / $outcome.Year5, 1/5) - 1), 1)
        P0To10CagrPct = [math]::Round(100 * ([math]::Pow($outcome.Year10 / $revenueToday, 1/10) - 1), 1)
        MarketCagrPct = [math]::Round($marketCagr, 1)
    }
}
$results | Format-Table -AutoSize
