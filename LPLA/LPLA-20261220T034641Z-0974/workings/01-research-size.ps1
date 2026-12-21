$ErrorActionPreference = 'Stop'

# Company filings and monthly activity, USD billions unless stated otherwise.
$ttmRevenue = 20.401557
$fy2020Revenue = 5.871640
$fy2025Revenue = 16.989479
$companyAssets = 2.5187 # USD trillions, November 2026 reported
$fy2020Assets = 0.9031
$fy2025Assets = 2.3705
$cerulli2025 = 42.7 # USD trillions, professionally managed retail pool
$cerulli2025Growth = 0.161
$marketToday = 45.0 # Judgment, approximate as-of December 2026
$marketGrowth = 0.055 # Judgment, nominal annual growth over the whole cycle
$fundsRateLongRun = 0.034 # Federal Reserve December 2026 SEP median, context only
$novemberCashShareInputs = @{ BankSweepBn = 55.9; TotalCashBn = 58.9 }
$scenarios = @(
    @{ Id = 'A1'; Name = 'Platform Compounding'; Probability = 0.50d; Revenue5 = 29; Revenue10 = 41; AssetShare10 = 0.066 },
    @{ Id = 'A2'; Name = 'Succession Expansion'; Probability = 0.20d; Revenue5 = 34; Revenue10 = 56; AssetShare10 = 0.090 },
    @{ Id = 'A3'; Name = 'Portability Break'; Probability = 0.15d; Revenue5 = 24; Revenue10 = 31; AssetShare10 = 0.053 },
    @{ Id = 'A4'; Name = 'Sweep Repricing'; Probability = 0.10d; Revenue5 = 28; Revenue10 = 39; AssetShare10 = 0.066 },
    @{ Id = 'A5'; Name = 'Integration Fracture'; Probability = 0.04d; Revenue5 = 26; Revenue10 = 37; AssetShare10 = 0.060 },
    @{ Id = 'A6'; Name = 'Forced Restructuring'; Probability = 0.01d }
)

$probability = [decimal]0
foreach ($scenario in $scenarios) {
    $weight = $scenario.Probability
    if ($weight -lt 0.01d -or ($weight -ge 0.10d -and $weight % 0.05d -ne 0)) {
        throw "Probability rule violated by $($scenario.Id)."
    }
    $probability += $weight
}
if ($probability -ne 1.00d) { throw "Probabilities sum to $probability." }

$market10 = $marketToday * [math]::Pow(1 + $marketGrowth,10)
'Industry 2024 ${0:N2}T; reported 2025 ${1:N2}T; today ${2:N2}T; P10 ${3:N2}T' -f ($cerulli2025 / (1 + $cerulli2025Growth)),$cerulli2025,$marketToday,$market10
'Current company proxy share {0:P2}; current annual gross revenue intensity {1:N1} bp' -f ($companyAssets / $marketToday),($ttmRevenue / ($companyAssets * 1000) * 10000)
'FY2020-FY2025 revenue CAGR {0:P2}; client assets CAGR {1:P2}; TTM growth versus FY2025 {2:P2} (overlapping periods)' -f ([math]::Pow($fy2025Revenue/$fy2020Revenue,1/5)-1),([math]::Pow($fy2025Assets/$fy2020Assets,1/5)-1),($ttmRevenue/$fy2025Revenue-1)
foreach ($scenario in $scenarios) {
    if (-not $scenario.ContainsKey('Revenue10')) {
        '{0} | {1} | {2:P0} | no going-concern revenue' -f $scenario.Id,$scenario.Name,$scenario.Probability
        continue
    }
    $cagr5 = [math]::Pow($scenario.Revenue5 / $ttmRevenue,1/5) - 1
    $cagr10 = [math]::Pow($scenario.Revenue10 / $ttmRevenue,1/10) - 1
    $cagrAfter5 = [math]::Pow($scenario.Revenue10 / $scenario.Revenue5,1/5) - 1
    $assets10 = $market10 * $scenario.AssetShare10
    $grossRevenueIntensity = $scenario.Revenue10 / ($assets10 * 1000) * 10000
    '{0} | {1} | {2:P0} | P5 ${3}B | P10 ${4}B | P10 AUA ${5:N2}T | share {6:P1} | P10 gross revenue intensity {7:N1} bp | CAGR to P5 {8:P1}; to P10 {9:P1}; P5-P10 {10:P1}' -f $scenario.Id,$scenario.Name,$scenario.Probability,$scenario.Revenue5,$scenario.Revenue10,$assets10,$scenario.AssetShare10,$grossRevenueIntensity,$cagr5,$cagr10,$cagrAfter5
}
'Probability sum {0:N2}' -f $probability

