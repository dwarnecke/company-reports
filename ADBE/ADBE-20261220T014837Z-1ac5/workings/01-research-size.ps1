$ErrorActionPreference = 'Stop'
# USD billions. Today base pools and growth rates are research judgments.
# Revenue is Adobe FY2026 exhibit 99.1 and FY2025 Form 10-K.
$currentRevenue = 26.642
$historicalRevenue = [ordered]@{ FY2023 = 19.409; FY2024 = 21.505; FY2025 = 23.769; FY2026 = 26.642 }
$marketPools = [ordered]@{
    Creativity = @{ Tools = 45; LegacySubstitutes = 20 }
    Productivity = @{ Tools = 30; LegacySubstitutes = 20 }
    CXO = @{ Tools = 70; LegacySubstitutes = 25 }
}
$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]0.45; Year5 = 37; Year10 = 51; Growth = @(0.05,0.06,0.07) }
    @{ ID = 'B'; Probability = [decimal]0.20; Year5 = 45; Year10 = 73; Growth = @(0.08,0.07,0.09) }
    @{ ID = 'C'; Probability = [decimal]0.20; Year5 = 29; Year10 = 36; Growth = @(0.02,0.06,0.07) }
    @{ ID = 'D'; Probability = [decimal]0.10; Year5 = 31; Year10 = 38; Growth = @(0.05,0.06,0.07) }
    @{ ID = 'E'; Probability = [decimal]0.04; Year5 = 33; Year10 = 44; Growth = @(0.03,0.06,0.06) }
    @{ ID = 'F'; Probability = [decimal]0.01 }
)

function Get-Cagr($start, $end, $years) {
    [math]::Pow($end / $start, 1.0 / $years) - 1
}

$totalProbability = [decimal]0
foreach ($o in $outcomes) { $totalProbability += $o.Probability }
if ($totalProbability -ne 1) { throw 'Scenario probabilities must sum to one.' }
'Probability sum: {0:F2}' -f $totalProbability

$marketToday = 0
foreach ($pool in $marketPools.Values) { $marketToday += $pool.Tools + $pool.LegacySubstitutes }
'Historic revenue growth FY24 {0:P1}; FY25 {1:P1}; FY26 {2:P1}; FY23 to FY26 {3:P1}' -f (Get-Cagr $historicalRevenue.FY2023 $historicalRevenue.FY2024 1),(Get-Cagr $historicalRevenue.FY2024 $historicalRevenue.FY2025 1),(Get-Cagr $historicalRevenue.FY2025 $historicalRevenue.FY2026 1),(Get-Cagr $historicalRevenue.FY2023 $currentRevenue 3)
$size = foreach ($o in $outcomes) {
    if (-not $o.ContainsKey('Year10')) { continue }
    $market10 = 0
    $poolIndex = 0
    foreach ($pool in $marketPools.Values) {
        $market10 += ($pool.Tools + $pool.LegacySubstitutes) * [math]::Pow(1 + $o.Growth[$poolIndex], 10)
        $poolIndex++
    }
    [pscustomobject]@{
        ID = $o.ID; Probability = $o.Probability; Revenue5 = $o.Year5; Revenue10 = $o.Year10
        MarketToday = $marketToday; Market10 = [math]::Round($market10, 1)
        ShareToday = '{0:P1}' -f ($currentRevenue / $marketToday)
        Share10 = '{0:P1}' -f ($o.Year10 / $market10)
        CAGR0to5 = '{0:P1}' -f (Get-Cagr $currentRevenue $o.Year5 5)
        CAGR5to10 = '{0:P1}' -f (Get-Cagr $o.Year5 $o.Year10 5)
        CAGR0to10 = '{0:P1}' -f (Get-Cagr $currentRevenue $o.Year10 10)
    } 
}
$size | Format-Table -Property * -AutoSize | Out-String -Width 200 | Write-Output
