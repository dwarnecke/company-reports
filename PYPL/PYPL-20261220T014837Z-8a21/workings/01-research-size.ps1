$ErrorActionPreference = 'Stop'

# Billions of USD. Historical revenue from PayPal's FY2025 10-K and 3Q2026 10-Q.
$revenue2023 = 29.771
$revenue2024 = 31.797
$revenue2025 = 33.172
$nineMonthsRevenue2025 = 24.496
$nineMonthsRevenue2026 = 25.619
# 4Q25, 1Q26, 2Q26, 3Q26. Source: PayPal 3Q26 earnings presentation, slide 14.
$quarterlyTPV = 475.135, 463.955, 486.448, 487.138
$quarterlyP2P = 109.810, 108.643, 115.198, 116.058
# Trillions of USD. Worldpay Global Payments Report 2026, payment terms pp. 152-155.
$worldpay2025Online = 7.6
$worldpay2025POS = 28.5
$worldpayOnlineGrowth = 0.075
$worldpayPOSGrowth = 0.034
$worldpay2030Online = 11.0
$worldpay2030POS = 33.7
# Research judgments after Worldpay's horizon, and outcome middle cases.
$post2030OnlineGrowth = 0.05
$post2030POSGrowth = 0.03
$cases = @(
    @{ Id = 'A'; Probability = 0.35d; Revenue5 = 45; Revenue10 = 58; CommerceTPV10 = 2.72 },
    @{ Id = 'B'; Probability = 0.20d; Revenue5 = 52; Revenue10 = 75; CommerceTPV10 = 3.30 },
    @{ Id = 'C'; Probability = 0.15d; Revenue5 = 48; Revenue10 = 64; CommerceTPV10 = 2.93 },
    @{ Id = 'D'; Probability = 0.15d; Revenue5 = 34; Revenue10 = 37; CommerceTPV10 = 2.20 },
    @{ Id = 'E'; Probability = 0.05d; Revenue5 = 44; Revenue10 = 54; CommerceTPV10 = 2.65 },
    @{ Id = 'F'; Probability = 0.09d; Revenue5 = 39; Revenue10 = 46; CommerceTPV10 = 2.55 },
    @{ Id = 'G'; Probability = 0.01d; Revenue5 = $null; Revenue10 = $null; CommerceTPV10 = $null }
)

$revenueToday = $revenue2025 + $nineMonthsRevenue2026 - $nineMonthsRevenue2025
$tpvToday = ($quarterlyTPV | Measure-Object -Sum).Sum
$p2pToday = ($quarterlyP2P | Measure-Object -Sum).Sum
$commerceToday = ($tpvToday - $p2pToday) / 1000
$marketToday = $worldpay2025Online * (1 + $worldpayOnlineGrowth) + $worldpay2025POS * (1 + $worldpayPOSGrowth)
$market10 = $worldpay2030Online * [math]::Pow(1 + $post2030OnlineGrowth, 6) + $worldpay2030POS * [math]::Pow(1 + $post2030POSGrowth, 6)
$sumOfProbabilities = 0d
foreach ($case in $cases) {
    $sumOfProbabilities += $case.Probability
    if ($case.Probability -lt 0.01d -or ($case.Probability -ge 0.10d -and $case.Probability % 0.05d -ne 0d)) {
        throw "Invalid probability for outcome $($case.Id)."
    }
}
if ($sumOfProbabilities -ne 1d) { throw 'Outcome probabilities must sum to one.' }

[pscustomobject][ordered]@{
    HistoricalRevenueCAGR2023To2025Pct = 100 * ([math]::Pow($revenue2025 / $revenue2023, 0.5) - 1)
    HistoricalRevenueGrowthFY2024Pct = 100 * ($revenue2024 / $revenue2023 - 1)
    HistoricalRevenueGrowthFY2025Pct = 100 * ($revenue2025 / $revenue2024 - 1)
    HistoricalRevenueGrowth9M2026Pct = 100 * ($nineMonthsRevenue2026 / $nineMonthsRevenue2025 - 1)
    LTMRevenueUSD_Bn = $revenueToday
    LTMTPVUSD_Bn = $tpvToday
    LTMP2PUSD_Bn = $p2pToday
    LTMCommerceProxyUSD_Tn = $commerceToday
    CurrentMarketUSD_Tn = $marketToday
    P10MarketUSD_Tn = $market10
    CurrentShareProxyPct = 100 * $commerceToday / $marketToday
    MarketGrowthCAGRPct = 100 * ([math]::Pow($market10 / $marketToday, 0.1) - 1)
    SumProbability = $sumOfProbabilities
} | Format-List

$caseResults = foreach ($case in $cases) {
    if ($null -eq $case.Revenue5) { continue }
    [pscustomobject][ordered]@{
        Id = $case.Id
        Probability = $case.Probability
        Revenue5USD_Bn = $case.Revenue5
        Revenue10USD_Bn = $case.Revenue10
        GrowthThroughP5Pct = [math]::Round(100 * ([math]::Pow($case.Revenue5 / $revenueToday, 0.2) - 1), 2)
        GrowthP6ThroughP10Pct = [math]::Round(100 * ([math]::Pow($case.Revenue10 / $case.Revenue5, 0.2) - 1), 2)
        GrowthThroughP10Pct = [math]::Round(100 * ([math]::Pow($case.Revenue10 / $revenueToday, 0.1) - 1), 2)
        P10CommerceProxyUSD_Tn = $case.CommerceTPV10
        P10ShareProxyPct = [math]::Round(100 * $case.CommerceTPV10 / $market10, 2)
    }
}
$caseResults | Format-Table -AutoSize | Out-String -Width 220
