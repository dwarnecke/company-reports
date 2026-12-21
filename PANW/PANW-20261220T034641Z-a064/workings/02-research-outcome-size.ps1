$ErrorActionPreference = 'Stop'

# Revenues and worldwide market sizes in USD billions. Reported values are from
# PANW FY26 10-K, FY27 Q1 10-Q and IDC's published Worldwide Security Spending Guide.
$fy2024Revenue = 8.027
$fy2025Revenue = 9.221
$fy2026Revenue = 11.480
$priorQuarterRevenue = 2.474
$latestQuarterRevenue = 3.445
$fy2025ProFormaRevenue = 10.486
$fy2026ProFormaRevenue = 12.312
$idcCurrentMarket = 310.42
$idc2027Market = 361.9
$idc2027Growth = 0.124
$idc2030Market = 512.9
$zscalerAnnouncedEnterpriseValue = 43.9
$zscalerArr = 3.9
$monitoringAllowance = 9.58
$marketPeriod10 = 800
$aiMarketPeriod10 = 950
$outcomes = @(
    @{ ID='A'; Probability=0.45; Year5=27; Year10=51; Market10=$marketPeriod10 }
    @{ ID='B'; Probability=0.20; Year5=34; Year10=76; Market10=$aiMarketPeriod10 }
    @{ ID='C'; Probability=0.20; Year5=19; Year10=27; Market10=$marketPeriod10 }
    @{ ID='D'; Probability=0.09; Year5=21; Year10=35; Market10=$marketPeriod10 }
    @{ ID='E'; Probability=0.05; Year5=16; Year10=24; Market10=$marketPeriod10 }
    @{ ID='F'; Probability=0.01; Year5=$null; Year10=$null; Market10=$marketPeriod10 }
)

function Get-CagrPercent([double] $start, [double] $end, [int] $years) {
    return 100 * ([math]::Pow($end / $start, 1 / $years) - 1)
}

$ttmRevenue = $fy2026Revenue + $latestQuarterRevenue - $priorQuarterRevenue
$currentMarket = $idcCurrentMarket + $monitoringAllowance
$probability = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
if ([math]::Abs($probability - 1.0) -gt 0.00000001) { throw 'Probabilities must sum to 1.' }
'Probability sum: {0:N2}' -f $probability
'TTM revenue: {0:N3}; comparison FY25/FY26 growth: {1:N1}% / {2:N1}%' -f $ttmRevenue,(Get-CagrPercent $fy2024Revenue $fy2025Revenue 1),(Get-CagrPercent $fy2025Revenue $fy2026Revenue 1)
'FY25 to FY26 pro forma growth: {0:N1}%; latest quarter year-over-year: {1:N1}%' -f (Get-CagrPercent $fy2025ProFormaRevenue $fy2026ProFormaRevenue 1),(Get-CagrPercent $priorQuarterRevenue $latestQuarterRevenue 1)
'Current market: {0:N0}; current sales penetration proxy: {1:N2}%' -f $currentMarket,(100 * $ttmRevenue / $currentMarket)
'Alternative IDC-implied 2026 from its 2027 series: {0:N1}' -f ($idc2027Market/(1+$idc2027Growth))
'Announced Zscaler transaction EV / ARR: {0:N1}x' -f ($zscalerAnnouncedEnterpriseValue/$zscalerArr)
'Period 10 market growth including monitoring, A/C/D/E and B: {0:N1}% and {1:N1}%' -f (Get-CagrPercent $currentMarket $marketPeriod10 10),(Get-CagrPercent $currentMarket $aiMarketPeriod10 10)
'Published security-only 2030 anchor to broad market, A/C/D/E and B: {0:N1}% and {1:N1}%' -f (Get-CagrPercent $idc2030Market $marketPeriod10 6),(Get-CagrPercent $idc2030Market $aiMarketPeriod10 6)

$results = foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Year5) {
        [pscustomobject]@{ ID=$outcome.ID; Probability=$outcome.Probability; Revenue5='n/a'; Revenue10='n/a'; Market10=$outcome.Market10; Share10Pct='n/a'; CAGR1to5Pct='n/a'; CAGR6to10Pct='n/a'; CAGR1to10Pct='n/a' }
        continue
    }
    [pscustomobject]@{
        ID=$outcome.ID
        Probability=$outcome.Probability
        Revenue5=$outcome.Year5
        Revenue10=$outcome.Year10
        Market10=$outcome.Market10
        Share10Pct=[math]::Round(100*$outcome.Year10/$outcome.Market10,2)
        CAGR1to5Pct=[math]::Round((Get-CagrPercent $ttmRevenue $outcome.Year5 5),1)
        CAGR6to10Pct=[math]::Round((Get-CagrPercent $outcome.Year5 $outcome.Year10 5),1)
        CAGR1to10Pct=[math]::Round((Get-CagrPercent $ttmRevenue $outcome.Year10 10),1)
    }
}
$results | Format-Table -AutoSize | Out-String -Width 180
