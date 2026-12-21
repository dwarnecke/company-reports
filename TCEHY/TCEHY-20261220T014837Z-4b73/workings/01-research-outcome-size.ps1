$ErrorActionPreference = 'Stop'

# Current financial base, currency and sampling periods.
$cnyPerUsd = 6.70269
$ttmRevenueCnyBn = 802.950
$fy23RevenueCnyBn = 609.015
$yearsFromFy23ToTtm = 2.75
$ttmDomesticGamesCnyBn = @(38.2, 45.4, 47.3, 47.6)
$ttmInternationalGamesCnyBn = @(21.1, 18.8, 18.6, 18.9)
$ttmMarketingCnyBn = @(41.1, 38.2, 43.6, 43.0)

# Market inputs, sourced unless a judgment is expressly indicated.
$cadpaDomesticGamesCnyBn = 371.419
$cadpaPhysicalTabletopCnyBn = 2.774
$gowerChina2027BoxOfficeUsdBn = 6.4
$gowerChina2027Growth = 0.19
$gowerGlobal2026BoxOfficeUsdBn = 35.7
$newzooGlobalGamesUsdBn = 216.9
$newzooChinaGamesUsdBn = 61.5
$samrH1AdBusinessCnyBn = 1037.38
$omdiaCloudQ4UsdBn = 14.7
$omdiaCloudGrowth = 0.26
$omdiaTencentShare = 0.10
$legacyDedicatedItUsdBn = 26 # Judgment for an approximate wider cloud substitute pool.

# Each row specifies probability, group revenue at P5/P10, market identifiers,
# market size at P10 and a directional company share proxy at P10.
$cases = @(
    [pscustomobject]@{ Id='A'; Probability=0.40; P5=175; P10=240; Market='Domestic'; MarketP10=95; ShareP10=0.44 }
    [pscustomobject]@{ Id='B'; Probability=0.20; P5=210; P10=310; Market='Enterprise'; MarketP10=350; ShareP10=0.13 }
    [pscustomobject]@{ Id='C'; Probability=0.10; P5=150; P10=187; Market='Advertising'; MarketP10=520; ShareP10=0.055 }
    [pscustomobject]@{ Id='D'; Probability=0.08; P5=150; P10=195; Market='International'; MarketP10=280; ShareP10=0.025 }
    [pscustomobject]@{ Id='E'; Probability=0.07; P5=145; P10=175; Market='Advertising'; MarketP10=520; ShareP10=0.06 }
    [pscustomobject]@{ Id='F'; Probability=0.07; P5=158; P10=210; Market='Domestic'; MarketP10=85; ShareP10=0.30 }
    [pscustomobject]@{ Id='G'; Probability=0.02; P5=35; P10=53; Market='International'; MarketP10=280; ShareP10=0.07 }
    [pscustomobject]@{ Id='H'; Probability=0.01; P5=$null; P10=$null; Market=$null; MarketP10=$null; ShareP10=$null }
    [pscustomobject]@{ Id='I'; Probability=0.05; P5=155; P10=203; Market='Global'; MarketP10=385; ShareP10=0.105 }
)

$chinaBoxOffice = $gowerChina2027BoxOfficeUsdBn / (1+$gowerChina2027Growth)
$externalCloudRunRate = $omdiaCloudQ4UsdBn * 4 * (1+$omdiaCloudGrowth)
$markets = @{
    Domestic = ($cadpaDomesticGamesCnyBn+$cadpaPhysicalTabletopCnyBn)/$cnyPerUsd+$chinaBoxOffice
    Enterprise = $externalCloudRunRate+$legacyDedicatedItUsdBn
    Advertising = 2*$samrH1AdBusinessCnyBn/$cnyPerUsd
    International = $newzooGlobalGamesUsdBn-$newzooChinaGamesUsdBn+$gowerGlobal2026BoxOfficeUsdBn-$chinaBoxOffice
    Global = $newzooGlobalGamesUsdBn+$gowerGlobal2026BoxOfficeUsdBn
}
$domesticGaming = ($ttmDomesticGamesCnyBn | Measure-Object -Sum).Sum / $cnyPerUsd
$intlGaming = ($ttmInternationalGamesCnyBn | Measure-Object -Sum).Sum / $cnyPerUsd
$marketing = ($ttmMarketingCnyBn | Measure-Object -Sum).Sum / $cnyPerUsd
$marketNumerators = @{
    Domestic = $domesticGaming
    Enterprise = $externalCloudRunRate*$omdiaTencentShare
    Advertising = $marketing
    International = $intlGaming
    Global = $domesticGaming+$intlGaming
}
$base = $ttmRevenueCnyBn/$cnyPerUsd
function Get-Cagr ($start, $finish, $years) {
    [Math]::Pow($finish/$start, 1/$years)-1
}

[decimal]$probabilityTotal = 0
foreach ($case in $cases) {
    $probability = [decimal]$case.Probability
    $probabilityTotal += $probability
    if ($probability -lt [decimal]0.01 -or ($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0)) {
        throw ('Invalid probability for ' + $case.Id)
    }
}
if ($probabilityTotal -ne 1) { throw 'Probabilities must sum to exactly one.' }
'Probability total: {0:F2}' -f $probabilityTotal
'Historical group revenue annual growth: {0:P1}' -f (Get-Cagr $fy23RevenueCnyBn $ttmRevenueCnyBn $yearsFromFy23ToTtm)
'Current revenue denominators, USD bn:'
foreach ($key in $markets.Keys | Sort-Object) {
    '{0}: market size {1:F2}, Tencent proxy numerator {2:F2}' -f $key,$markets[$key],$marketNumerators[$key]
}
'ID | Probability | P5 | P10 | P0-P5 CAGR | P5-P10 CAGR | Today market | P10 market | Market CAGR | Today share | P10 share'
foreach ($case in $cases) {
    if ($null -eq $case.Market) {
        '{0} | {1:F2} | n/a | n/a' -f $case.Id,$case.Probability
        continue
    }
    $marketToday = $markets[$case.Market]
    '{0} | {1:F2} | {2} | {3} | {4:P1} | {5:P1} | {6:F1} | {7} | {8:P1} | {9:P1} | {10:P1}' -f $case.Id,$case.Probability,$case.P5,$case.P10,(Get-Cagr $base $case.P5 5),(Get-Cagr $case.P5 $case.P10 5),$marketToday,$case.MarketP10,(Get-Cagr $marketToday $case.MarketP10 10),($marketNumerators[$case.Market]/$marketToday),$case.ShareP10
}
