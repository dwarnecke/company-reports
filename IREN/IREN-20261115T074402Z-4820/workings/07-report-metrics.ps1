Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs copied from the saved analysis. USD millions except per-share data.
[decimal]$aiRevenue2026 = 128.795
[decimal]$aiRevenue2025 = 16.394
[decimal]$miningRevenue2026 = 578.212
[decimal]$miningRevenue2025 = 484.629
[decimal]$totalRevenue2026 = 707.007
[decimal]$consolidatedOperatingLoss = -1046.714
[decimal]$aiGrossProfit = 111.863
[decimal]$miningGrossProfit = 375.438

[decimal]$pPlatform = 0.32
[decimal]$vPlatform = 63.94
[decimal]$pHarvest = 0.38
[decimal]$vHarvest = 4.08
[decimal]$pRenewal = 0.15
[decimal]$vRenewal = 0
[decimal]$pBreach = 0.10
[decimal]$vBreach = 0
[decimal]$pRestructuring = 0.05
[decimal]$vRestructuring = 0
[decimal]$quote = 18.17

$decimalTest = ([decimal]5 + [decimal]5) / [decimal]2
if ($decimalTest -ne 5) { throw 'Decimal arithmetic test failed' }

$aiShare = $aiRevenue2026 / $totalRevenue2026
$miningShare = $miningRevenue2026 / $totalRevenue2026
$aiGrowth = $aiRevenue2026 / $aiRevenue2025 - 1
$miningGrowth = $miningRevenue2026 / $miningRevenue2025 - 1
$unallocatedOperatingCosts = $consolidatedOperatingLoss - $aiGrossProfit - $miningGrossProfit
$weightedValue = $pPlatform*$vPlatform + $pHarvest*$vHarvest + $pRenewal*$vRenewal + $pBreach*$vBreach + $pRestructuring*$vRestructuring
$probabilityTotal = $pPlatform+$pHarvest+$pRenewal+$pBreach+$pRestructuring
$quoteGap = $weightedValue - $quote
$quoteGapPercent = $quoteGap / $quote

"Decimal test=$decimalTest"
"AI revenue share=$([math]::Round($aiShare*100,1))% growth=$([math]::Round($aiGrowth*100,1))%"
"Mining revenue share=$([math]::Round($miningShare*100,1))% growth=$([math]::Round($miningGrowth*100,1))%"
"Unallocated operating costs=$unallocatedOperatingCosts"
"Probability total=$probabilityTotal weighted value=$weightedValue"
"Quote=$quote gap=$quoteGap gapPercent=$([math]::Round($quoteGapPercent*100,1))%"
