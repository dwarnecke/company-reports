$ErrorActionPreference = 'Stop'
# USD billions for company revenue and volume. Market spending is USD trillions.
$grossBase = 4.924
$grossFY23 = 2.565
$grossFY25 = 4.180
$netFY23 = .940
$netFY25 = 1.981
$currentVolume = 237
$gpr2025AppsAmount = 10.6
$gpr2025AppsShare = .37
$gpr2025Ecommerce = 7.6
$gpr2030AppsAmount = 15.6
$gpr2030AppsShare = .46
$gpr2030Ecommerce = 11
$marketAfter2030Growth = .04
$outcomes = @(
    [pscustomobject]@{ID='A';Probability=.45;Rev5=8.0;Rev10=12.0;EquivVolume10=625},
    [pscustomobject]@{ID='B';Probability=.20;Rev5=10.0;Rev10=17.5;EquivVolume10=930},
    [pscustomobject]@{ID='C';Probability=.15;Rev5=6.3;Rev10=8.2;EquivVolume10=440},
    [pscustomobject]@{ID='D';Probability=.10;Rev5=7.2;Rev10=10.6;EquivVolume10=575},
    [pscustomobject]@{ID='E';Probability=.07;Rev5=6.7;Rev10=8.9;EquivVolume10=620},
    [pscustomobject]@{ID='F';Probability=.03;Rev5=$null;Rev10=$null;EquivVolume10=$null}
)
$market2025 = $gpr2025AppsAmount/$gpr2025AppsShare+$gpr2025Ecommerce
$market2030 = $gpr2030AppsAmount/$gpr2030AppsShare+$gpr2030Ecommerce
$marketHistoricalForecastCagr = [Math]::Pow($market2030/$market2025,1/5)-1
$marketNow = $market2025*(1+$marketHistoricalForecastCagr)
$market2036 = $market2030*[Math]::Pow(1+$marketAfter2030Growth,6)
$probabilitySum = [decimal]0
foreach ($item in $outcomes) { $probabilitySum += [decimal]$item.Probability }
if ($probabilitySum -ne 1) { throw "Outcome probabilities sum to $probabilitySum" }
[pscustomobject]@{
    ProbabilitySum=$probabilitySum;Market2025=$market2025;Market2026=$marketNow;Market2030=$market2030;Market2036=$market2036
    MarketCagrTo2030=$marketHistoricalForecastCagr;MarketCagr2026To2036=[Math]::Pow($market2036/$marketNow,1/10)-1
    TodayVolumeShare=$currentVolume/(1000*$marketNow);HistoricalGrossCagr=[Math]::Pow($grossFY25/$grossFY23,1/2)-1
    HistoricalNetCagr=[Math]::Pow($netFY25/$netFY23,1/2)-1
} | Format-List
$outcomes | Where-Object { $null -ne $_.Rev10 } | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID;P=$_.Probability;Revenue5=$_.Rev5;Revenue10=$_.Rev10;VolumeEquivalent10=$_.EquivVolume10
        Cagr0to5=('{0:P1}' -f ([Math]::Pow($_.Rev5/$grossBase,1/5)-1))
        Cagr5to10=('{0:P1}' -f ([Math]::Pow($_.Rev10/$_.Rev5,1/5)-1))
        Cagr0to10=('{0:P1}' -f ([Math]::Pow($_.Rev10/$grossBase,1/10)-1))
        VolumeShare10=('{0:P2}' -f ($_.EquivVolume10/(1000*$market2036)))
    }
} | Format-Table -AutoSize
