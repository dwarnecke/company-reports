# Historical filing inputs in USD millions, FY2019 through FY2022, except shares and local sales indices.
$historicRevenue = [decimal[]]@(2296.3,3973.5,7069,10537)
$historicOperatingProfit = [decimal[]]@(-153.2,127.7,441,1034)
$revenue2023Original = [decimal]14473
$operatingProfit2023Original = [decimal]1823
$revenue2023Recast = [decimal]15107
$operatingProfit2023Recast = [decimal]2207
$oneOffBrazil2023 = [decimal]351
$tradeReceivables = [decimal[]]@(0.507,-12.069,26,71)
$cardReceivables = [decimal[]]@(29.315,521.979,1063,1084)
$prepaid = [decimal[]]@(17.956,-16.204,0,0)
$inventory = [decimal[]]@(4.148,106.981,142,-114)
$otherAssets = [decimal[]]@(49.390,113.819,188,87)
$tradePayables = [decimal[]]@(143.495,584.281,380,449)
$otherLiabilities = [decimal[]]@(45.452,-34.586,-79,-82)
$buybackCash2023 = [decimal]356000000
$programShares2023 = [decimal]278917
$chileOnline2021 = [decimal]9083
$chileOnline2023 = [decimal]7589
$brazilAprilNominalIndex = [decimal]83
$brazilAprilVolumeIndex = [decimal]83.2
$shortFinancialDebt = [decimal]6909
$longFinancialDebt = [decimal]6281
$currentLeaseDebt = [decimal]599
$longLeaseDebt = [decimal]2365
$availableCashInvestments = [decimal]8126
$mainLiquidity = [decimal]6902
$minimumRevolverLiquidity = [decimal]600
$creditGross2025 = [decimal]12508
$creditGrossSep2026 = [decimal]17884
$creditNetSep2026 = [decimal]13040
$afcf2025 = [decimal]1481
$afcfYtd2026 = [decimal]443
$afcfYtd2025 = [decimal]718
$segmentRevenue2025 = [decimal[]]@(15201,6475,5962,1255)
$segmentContribution2025 = [decimal[]]@(2075,1171,2481,176)
$segmentRevenueQ32026 = [decimal[]]@(6001,2429,1818,502)
$segmentContributionQ32026 = [decimal[]]@(479,346,613,45)
$segmentRevenueQ32025 = [decimal[]]@(4009,1651,1441,308)
$segmentContributionQ32025 = [decimal[]]@(475,305,572,43)
$unitMerchandise2025 = [decimal]65037
$buyers2025 = [decimal]121
$commerceRevenue2025 = [decimal]16294
$commerceServices2025 = [decimal]12750
$fintechRevenueQ32026 = [decimal]4609
$fintechMAUQ32026 = [decimal]93

if (([decimal]121/[decimal]100) -ne [decimal]1.21) { throw 'Decimal arithmetic check failed' }
$historicMargin = for ($i = 0; $i -lt 4; $i++) {
    100*$historicOperatingProfit[$i]/$historicRevenue[$i]
}
$historicWorkingCapital = for ($i = 0; $i -lt 4; $i++) {
    $tradeReceivables[$i]+$cardReceivables[$i]+$prepaid[$i]+$inventory[$i]+$otherAssets[$i]-$tradePayables[$i]-$otherLiabilities[$i]
}
$companyMargin2023Original = 100*$operatingProfit2023Original/$revenue2023Original
"Historical operating margins FY19–22: $historicMargin; FY23 old basis $companyMargin2023Original"
"Historical working capital FY19–22 USDm: $historicWorkingCapital"
"Consolidated 2019–20 and 2021–23 mean margins: $([decimal]::Round(($historicMargin[0]+$historicMargin[1])/2,2))%, $([decimal]::Round(($historicMargin[2]+$historicMargin[3]+$companyMargin2023Original)/3,2))%"
"Chile online peak-to-trough decline: $([decimal]::Round(100*($chileOnline2023/$chileOnline2021-1),2))%"
"Brazil nominal sales per unit volume index April movement: $([decimal]::Round(100*($brazilAprilNominalIndex/$brazilAprilVolumeIndex-1),2))%"
"FY23 recast operating margin with disclosed charge added back: $([decimal]::Round(100*($operatingProfit2023Recast+$oneOffBrazil2023)/$revenue2023Recast,2))%"
"2023 approximate cash spent per program share: $([decimal]::Round($buybackCash2023/$programShares2023,2))"
"Gross debt including operating leases: $($shortFinancialDebt+$longFinancialDebt+$currentLeaseDebt+$longLeaseDebt); issuer net debt: $($shortFinancialDebt+$longFinancialDebt+$currentLeaseDebt+$longLeaseDebt-$availableCashInvestments)"
"Indicative revolver liquidity headroom using MD&A main liquidity: $($mainLiquidity-$minimumRevolverLiquidity)"
"Gross loan growth since year end and net-to-gross: $([decimal]::Round(100*($creditGrossSep2026/$creditGross2025-1),2))%, $([decimal]::Round(100*$creditNetSep2026/$creditGrossSep2026,2))%"
"TTM company adjusted FCF $($afcf2025+$afcfYtd2026-$afcfYtd2025)"
"Gross dated commerce GMV per buyer $([decimal]::Round($unitMerchandise2025/$buyers2025,2)); commerce revenue per buyer $([decimal]::Round($commerceRevenue2025/$buyers2025,2)); commerce service revenue / blended GMV $([decimal]::Round(100*$commerceServices2025/$unitMerchandise2025,2))%"
"Q3 fintech total revenue per quarter-end active user per month $([decimal]::Round($fintechRevenueQ32026/$fintechMAUQ32026/3,2))"
for ($i = 0; $i -lt 4; $i++) {
    "Segment $i contribution percentages FY25, Q3'25, Q3'26: $([decimal]::Round(100*$segmentContribution2025[$i]/$segmentRevenue2025[$i],2)), $([decimal]::Round(100*$segmentContributionQ32025[$i]/$segmentRevenueQ32025[$i],2)), $([decimal]::Round(100*$segmentContributionQ32026[$i]/$segmentRevenueQ32026[$i],2))"
}

