# Revenue and commercial-payment volume in USD billions, market size in USD trillions.
$trailingGrossRevenue = [decimal]4.924
$historicRevenue2023 = [decimal]2.565
$historicRevenue2022 = [decimal]1.9936
$historicRevenue2025 = [decimal]4.180
$historicProForma2025 = [decimal]4.468
$historicProForma2024 = [decimal]3.857
$ttmVolume = [decimal]237
$inStore2025 = [decimal]28.5
$ecommerce2025 = [decimal]7.6
$inStoreOneYearGrowth = [decimal]1.034
$ecommerceOneYearGrowth = [decimal]1.075
$inStore2030 = [decimal]33.7
$ecommerce2030 = [decimal]11
$marketGrowthAfter2030 = [decimal]1.04
$acquiringObservedDrawdown = [decimal]0.09
$refundObservedDrawdown = [decimal]0.91
$scenarios = @(
    @{ ID='A'; Probability=[decimal]0.50; P5=@(6.0,0.65,0.75); P10=@(8.9,0.9,1.0); MarketShareGrossYield=[decimal]0.0135 },
    @{ ID='B'; Probability=[decimal]0.25; P5=@(7.6,0.75,0.85); P10=@(13.0,1.1,1.3); MarketShareGrossYield=[decimal]0.0140 },
    @{ ID='C'; Probability=[decimal]0.15; P5=@(4.65,0.55,0.50); P10=@(5.6,0.7,0.6); MarketShareGrossYield=[decimal]0.0120 },
    @{ ID='D'; Probability=[decimal]0.07; P5=@(5.95,0.20,0.65); P10=@(8.65,0.15,0.80); MarketShareGrossYield=[decimal]0.0135 },
    @{ ID='E'; Probability=[decimal]0.03 }
)

function Get-Cagr {
    param([decimal]$Start, [decimal]$End, [int]$Years)
    $low = [decimal]0
    $high = [decimal]1 + ($End / $Start)
    foreach ($iteration in 1..60) {
        $candidate = ($high + $low) / 2
        $cumulative = $Start
        foreach ($year in 1..$Years) { $cumulative *= $candidate }
        if ($cumulative -gt $End) { $high = $candidate } else { $low = $candidate }
    }
    return (($high + $low) / 2 - 1)
}
$cagrCheck = [decimal]::Round((Get-Cagr -Start 100 -End 121 -Years 2), 8)
if ($cagrCheck -ne [decimal]0.1) { throw 'CAGR arithmetic check failed.' }
Write-Output "Decimal arithmetic check: 100 to 121 in two years is $($cagrCheck * 100)%"
$marketToday = $inStore2025 * $inStoreOneYearGrowth + $ecommerce2025 * $ecommerceOneYearGrowth
$marketP10 = $inStore2030 + $ecommerce2030
foreach ($year in 2031..2036) { $marketP10 *= $marketGrowthAfter2030 }
$probabilityTotal = [decimal]0
foreach ($scenario in $scenarios) { $probabilityTotal += $scenario.Probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
[pscustomobject]@{
    ProbabilityTotal=$probabilityTotal
    MerchantSpend2026Trillions=$marketToday
    MerchantSpend2036Trillions=$marketP10
    TrackedCurrentVolumeSharePercent=$ttmVolume/($marketToday*1000)*100
    GrossRevenue2023To2025CagrPct=(Get-Cagr $historicRevenue2023 $historicRevenue2025 2)*100
    GrossRevenue2022ToTtmApproxCagrPct=(Get-Cagr $historicRevenue2022 $trailingGrossRevenue 4)*100
    ProFormaGrossRevenueGrowth2025Pct=($historicProForma2025/$historicProForma2024-1)*100
} | Format-List
$scenarios | Where-Object { $_.ContainsKey('P10') } | ForEach-Object {
    $scenario = $_
    $p5 = [decimal]0
    $p10 = [decimal]0
    foreach ($revenueLine in $scenario.P5) { $p5 += [decimal]$revenueLine }
    foreach ($revenueLine in $scenario.P10) { $p10 += [decimal]$revenueLine }
    $volume = [decimal]$scenario.P10[0] / $scenario.MarketShareGrossYield
    [pscustomobject]@{
        ID=$scenario.ID; Probability=$scenario.Probability; P5=$p5; P10=$p10
        P0ToP5Pct=[decimal]::Round((Get-Cagr $trailingGrossRevenue $p5 5)*100, 2)
        P0ToP10Pct=[decimal]::Round((Get-Cagr $trailingGrossRevenue $p10 10)*100, 2)
        P5ToP10Pct=[decimal]::Round((Get-Cagr $p5 $p10 5)*100, 2)
        P10VolumeBillions=[decimal]::Round($volume, 1)
        P10SharePct=[decimal]::Round($volume/($marketP10*1000)*100, 2)
        P5ScaleHistoricalShockLossBillions=[decimal]::Round([decimal]$scenario.P5[0]*$acquiringObservedDrawdown+[decimal]$scenario.P5[1]*$refundObservedDrawdown, 2)
    }
} | Format-Table -AutoSize


