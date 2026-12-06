# Apple Inc. (AAPL) research-stage calculations
# Units are USD millions except per-share amounts, shares, percentages and where noted.
# Inputs are transcribed from Apple's FY2022-FY2026 Forms 10-K and the FY2026 Q4 call.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [decimal]::Round(($Numerator / $Denominator) * 100, 2)
}

function Dec([decimal]$Value, [int]$Digits = 2) {
    return [decimal]::Round($Value, $Digits)
}

# Required arithmetic sanity check: build a two-year discount factor with decimal multiplication.
$testFactor = [decimal]1
1..2 | ForEach-Object { $testFactor = $testFactor * ([decimal]1 + [decimal]0.10) }
$testPV = [decimal]100 / $testFactor
if ([decimal]::Round($testPV, 4) -ne [decimal]82.6446) {
    throw "Decimal arithmetic test failed: $testPV"
}

$history = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]394328; GrossProfit=[decimal]170782; OperatingIncome=[decimal]119437; NetIncome=[decimal]99803; DA=[decimal]11104; Capex=[decimal]10708; SBC=[decimal]9038; AR=[decimal]-1823; VendorNTR=[decimal]-7520; Inventory=[decimal]1484; OtherAssets=[decimal]-6499; AP=[decimal]9448; OtherLiabilities=[decimal]6110; RnD=[decimal]26251; Buybacks=[decimal]89402; Dividends=[decimal]14841; DilutedShares=[decimal]16325.819 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]383285; GrossProfit=[decimal]169148; OperatingIncome=[decimal]114301; NetIncome=[decimal]96995; DA=[decimal]11519; Capex=[decimal]10959; SBC=[decimal]10833; AR=[decimal]-1688; VendorNTR=[decimal]1271; Inventory=[decimal]-1618; OtherAssets=[decimal]-5684; AP=[decimal]-1889; OtherLiabilities=[decimal]3031; RnD=[decimal]29915; Buybacks=[decimal]77550; Dividends=[decimal]15025; DilutedShares=[decimal]15812.547 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]391035; GrossProfit=[decimal]180683; OperatingIncome=[decimal]123216; NetIncome=[decimal]93736; DA=[decimal]11445; Capex=[decimal]9447; SBC=[decimal]11688; AR=[decimal]-3788; VendorNTR=[decimal]-1356; Inventory=[decimal]-1046; OtherAssets=[decimal]-11731; AP=[decimal]6020; OtherLiabilities=[decimal]15552; RnD=[decimal]31370; Buybacks=[decimal]94949; Dividends=[decimal]15234; DilutedShares=[decimal]15408.095 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]416161; GrossProfit=[decimal]195201; OperatingIncome=[decimal]133050; NetIncome=[decimal]112010; DA=[decimal]11698; Capex=[decimal]12715; SBC=[decimal]12863; AR=[decimal]-6682; VendorNTR=[decimal]-347; Inventory=[decimal]1400; OtherAssets=[decimal]-9197; AP=[decimal]902; OtherLiabilities=[decimal]-11076; RnD=[decimal]34550; Buybacks=[decimal]90711; Dividends=[decimal]15421; DilutedShares=[decimal]15004.697 },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]478834; GrossProfit=[decimal]233602; OperatingIncome=[decimal]158063; NetIncome=[decimal]132175; DA=[decimal]13423; Capex=[decimal]9041; SBC=[decimal]13789; AR=[decimal]-3994; VendorNTR=[decimal]-6716; Inventory=[decimal]-8905; OtherAssets=[decimal]-21117; AP=[decimal]12171; OtherLiabilities=[decimal]13703; RnD=[decimal]45765; Buybacks=[decimal]86390; Dividends=[decimal]15721; DilutedShares=[decimal]14720.306 }
)

foreach ($row in $history) {
    $row | Add-Member NetOperatingAssetLiabilityCashEffect ($row.AR + $row.VendorNTR + $row.Inventory + $row.OtherAssets + $row.AP + $row.OtherLiabilities)
    $row | Add-Member WorkingCapitalTimingInvestment (-$row.NetOperatingAssetLiabilityCashEffect)
    $row | Add-Member GrossMarginPct (Pct $row.GrossProfit $row.Revenue)
    $row | Add-Member OperatingMarginPct (Pct $row.OperatingIncome $row.Revenue)
    $row | Add-Member NetMarginPct (Pct $row.NetIncome $row.Revenue)
    $row | Add-Member CapexPct (Pct $row.Capex $row.Revenue)
    $row | Add-Member DAPct (Pct $row.DA $row.Revenue)
    $row | Add-Member WorkingCapitalPct (Pct $row.WorkingCapitalTimingInvestment $row.Revenue)
    $row | Add-Member SBCPct (Pct $row.SBC $row.Revenue)
    $row | Add-Member RnDPct (Pct $row.RnD $row.Revenue)
}

# TTM: no post-FY2026 10-Q existed at the valuation date. FY2025 is therefore the roll-forward
# base, and current/prior YTD are the full 52-week FY2026/FY2025 periods.
$ttm = @(
    [pscustomobject]@{ Line='Revenue'; LatestFiscalYearBase=[decimal]416161; CurrentYTD=[decimal]478834; PriorYTD=[decimal]416161 },
    [pscustomobject]@{ Line='Net income'; LatestFiscalYearBase=[decimal]112010; CurrentYTD=[decimal]132175; PriorYTD=[decimal]112010 },
    [pscustomobject]@{ Line='D&A'; LatestFiscalYearBase=[decimal]11698; CurrentYTD=[decimal]13423; PriorYTD=[decimal]11698 },
    [pscustomobject]@{ Line='Capex'; LatestFiscalYearBase=[decimal]12715; CurrentYTD=[decimal]9041; PriorYTD=[decimal]12715 },
    [pscustomobject]@{ Line='Working-capital/timing investment'; LatestFiscalYearBase=[decimal]25000; CurrentYTD=[decimal]14858; PriorYTD=[decimal]25000 }
)
foreach ($row in $ttm) {
    $row | Add-Member TTM ($row.LatestFiscalYearBase + $row.CurrentYTD - $row.PriorYTD)
    if ($row.TTM -ne $row.CurrentYTD) { throw "TTM recheck failed for $($row.Line)" }
}

$products = @(
    [pscustomobject]@{ FY=2022; iPhone=[decimal]205489; Mac=[decimal]40177; iPad=[decimal]29292; WearablesHomeAccessories=[decimal]41241; Services=[decimal]78129 },
    [pscustomobject]@{ FY=2023; iPhone=[decimal]200583; Mac=[decimal]29357; iPad=[decimal]28300; WearablesHomeAccessories=[decimal]39845; Services=[decimal]85200 },
    [pscustomobject]@{ FY=2024; iPhone=[decimal]201183; Mac=[decimal]29984; iPad=[decimal]26694; WearablesHomeAccessories=[decimal]37005; Services=[decimal]96169 },
    [pscustomobject]@{ FY=2025; iPhone=[decimal]209586; Mac=[decimal]33708; iPad=[decimal]28023; WearablesHomeAccessories=[decimal]35686; Services=[decimal]109158 },
    [pscustomobject]@{ FY=2026; iPhone=[decimal]254098; Mac=[decimal]37929; iPad=[decimal]27929; WearablesHomeAccessories=[decimal]35577; Services=[decimal]123301 }
)
foreach ($row in $products) {
    $row | Add-Member Total ($row.iPhone + $row.Mac + $row.iPad + $row.WearablesHomeAccessories + $row.Services)
    $row | Add-Member ServicesMixPct (Pct $row.Services $row.Total)
    $expected = ($history | Where-Object FY -eq $row.FY).Revenue
    if ($row.Total -ne $expected) { throw "Product revenue does not reconcile in FY$($row.FY)" }
}

$geography = @(
    [pscustomobject]@{ FY=2022; Americas=[decimal]169658; Europe=[decimal]95118; GreaterChina=[decimal]74200; Japan=[decimal]25977; RestAsiaPacific=[decimal]29375 },
    [pscustomobject]@{ FY=2023; Americas=[decimal]162560; Europe=[decimal]94294; GreaterChina=[decimal]72559; Japan=[decimal]24257; RestAsiaPacific=[decimal]29615 },
    [pscustomobject]@{ FY=2024; Americas=[decimal]167045; Europe=[decimal]101328; GreaterChina=[decimal]66952; Japan=[decimal]25052; RestAsiaPacific=[decimal]30658 },
    [pscustomobject]@{ FY=2025; Americas=[decimal]178353; Europe=[decimal]111032; GreaterChina=[decimal]64377; Japan=[decimal]28703; RestAsiaPacific=[decimal]33696 },
    [pscustomobject]@{ FY=2026; Americas=[decimal]198083; Europe=[decimal]127604; GreaterChina=[decimal]82378; Japan=[decimal]30908; RestAsiaPacific=[decimal]39861 }
)
foreach ($row in $geography) {
    $row | Add-Member Total ($row.Americas + $row.Europe + $row.GreaterChina + $row.Japan + $row.RestAsiaPacific)
    if ($row.Total -ne ($history | Where-Object FY -eq $row.FY).Revenue) { throw "Geography does not reconcile in FY$($row.FY)" }
}

# Quantified non-recurring income-statement items.
$normalized2024NI = [decimal]93736 + [decimal]10246 # add back State Aid tax charge
$normalized2025NI = [decimal]112010 - [decimal]486  # remove State Aid tax benefit
$q4TariffPretaxEstimate = [decimal]114500 * [decimal]0.01 # call said about 1 ppt of Q4 GM
$q4TariffAfterTaxEstimate = [decimal]14590.553 * [decimal]0.05 # call said about $0.05 Q4 EPS; use valuation-date diluted proxy

# FY2026 owner-cash bridge required by policy. SBC remains an expense and is not added back.
$reportedNI = [decimal]132175
$da2026 = [decimal]13423
$capex2026 = [decimal]9041
$wcInvestment2026 = [decimal]14858
$netBorrowing2026 = -([decimal]12396 + [decimal]5911) # term repayments + net CP reduction; no debt issuance
$otherInvestingNetOutflow = [decimal]2389 # filing gives no composition; sensitivity, not identified reinvestment
$ownerCashBeforeUnidentifiedOtherInvesting = $reportedNI + $da2026 - $capex2026 - $wcInvestment2026 + $netBorrowing2026
$ownerCashIfAllOtherInvestingIsReinvestment = $ownerCashBeforeUnidentifiedOtherInvesting - $otherInvestingNetOutflow

# Cash, securities, debt and shares at FY2026/year-end or latest stated date.
$cashAndEquivalents = [decimal]36305
$currentMarketableSecurities = [decimal]20417
$noncurrentMarketableSecurities = [decimal]80213
$cashAndMarketable = $cashAndEquivalents + $currentMarketableSecurities + $noncurrentMarketableSecurities
$minimumOperatingCashJudgment = [decimal]30000
$excessCashAndSecurities = $cashAndMarketable - $minimumOperatingCashJudgment
$commercialPaper = [decimal]1997
$termDebtCarrying = [decimal]78114
$totalDebtCarrying = $commercialPaper + $termDebtCarrying
$netExcessAssetsAfterDebt = $excessCashAndSecurities - $totalDebtCarrying
$coverShares = [decimal]14532.182
$gaapIncrementalDilution = [decimal]58.371
$valuationDilutedShares = $coverShares + $gaapIncrementalDilution

# Unit-economics bounds, using >2.5 billion active devices. These are upper bounds because the
# installed-base disclosure is rounded down, is an ending balance, and includes multiple devices per user.
$activeDevicesMillionsFloor = [decimal]2500
$servicesRevenuePerDeviceUpperBound = [decimal]123301 / $activeDevicesMillionsFloor
$servicesGrossProfitPerDeviceUpperBound = [decimal]93943 / $activeDevicesMillionsFloor
$productGrossMarginPct = Pct ([decimal]139659) ([decimal]355533)
$servicesGrossMarginPct = Pct ([decimal]93943) ([decimal]123301)

# Capital allocation and a reported-capital return proxy.
$totalBuybacks = ($history | Measure-Object Buybacks -Sum).Sum
$totalDividends = ($history | Measure-Object Dividends -Sum).Sum
$totalCapex = ($history | Measure-Object Capex -Sum).Sum
$totalRnD = ($history | Measure-Object RnD -Sum).Sum
$dilutedShareDeclinePct = Pct (($history[0].DilutedShares - $history[4].DilutedShares)) $history[0].DilutedShares
$fy2025Debt = [decimal]98657
$fy2025Equity = [decimal]73733
$fy2025CashAndMarketable = [decimal]132420
$fy2025ExcessCash = $fy2025CashAndMarketable - $minimumOperatingCashJudgment
$fy2025InvestedCapital = $fy2025Debt + $fy2025Equity - $fy2025ExcessCash
$fy2026Equity = [decimal]112093
$fy2026InvestedCapital = $totalDebtCarrying + $fy2026Equity - $excessCashAndSecurities
$averageInvestedCapital = ($fy2025InvestedCapital + $fy2026InvestedCapital) / [decimal]2
$fy2026NOPATProxy = [decimal]158063 * ([decimal]1 - [decimal]0.17)
$reportedCapitalROICProxyPct = Pct $fy2026NOPATProxy $averageInvestedCapital

Write-Output "Arithmetic sanity check: PV of 100 in two years at 10% = $([decimal]::Round($testPV,4)) (expected 82.6446)"
Write-Output ""
Write-Output "TTM roll-forward (USD millions)"
$ttm | Format-Table Line,LatestFiscalYearBase,CurrentYTD,PriorYTD,TTM -AutoSize | Out-String | Write-Output
Write-Output "Five-year ratios and working-capital/timing reconciliation"
$history | Select-Object FY,Revenue,GrossMarginPct,OperatingMarginPct,NetMarginPct,CapexPct,DAPct,WorkingCapitalTimingInvestment,WorkingCapitalPct,SBCPct,RnDPct | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "Cash-flow operating asset/liability components (cash inflow positive)"
$history | Select-Object FY,AR,VendorNTR,Inventory,OtherAssets,AP,OtherLiabilities,NetOperatingAssetLiabilityCashEffect,WorkingCapitalTimingInvestment | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "Product/service revenue history (USD millions)"
$products | Format-Table FY,iPhone,Mac,iPad,WearablesHomeAccessories,Services,Total,ServicesMixPct -AutoSize | Out-String | Write-Output
Write-Output "Geographic revenue history (USD millions)"
$geography | Format-Table FY,Americas,Europe,GreaterChina,Japan,RestAsiaPacific,Total -AutoSize | Out-String | Write-Output
Write-Output "One-offs: FY2024 normalized NI = $normalized2024NI; FY2025 normalized NI = $normalized2025NI"
Write-Output "FY2026 Q4 tariff-refund estimates only: pretax about $q4TariffPretaxEstimate; after-tax about $([decimal]::Round($q4TariffAfterTaxEstimate,1))"
Write-Output "Owner cash before unidentified other investing = $ownerCashBeforeUnidentifiedOtherInvesting"
Write-Output "Owner cash sensitivity if all net other investing is reinvestment = $ownerCashIfAllOtherInvestingIsReinvestment"
Write-Output "Cash + marketable securities = $cashAndMarketable; minimum operating cash judgment = $minimumOperatingCashJudgment; excess = $excessCashAndSecurities"
Write-Output "Debt carrying value = $totalDebtCarrying; excess assets net of debt = $netExcessAssetsAfterDebt"
Write-Output "Valuation diluted shares = $valuationDilutedShares million ($coverShares cover shares + $gaapIncrementalDilution GAAP incremental dilution)"
Write-Output "Product GM = $productGrossMarginPct%; services GM = $servicesGrossMarginPct%"
Write-Output "Services revenue/device upper bound = $([decimal]::Round($servicesRevenuePerDeviceUpperBound,2)); services GP/device upper bound = $([decimal]::Round($servicesGrossProfitPerDeviceUpperBound,2))"
Write-Output "FY2022-FY2026 totals: buybacks $totalBuybacks; dividends $totalDividends; capex $totalCapex; R&D $totalRnD"
Write-Output "Diluted weighted-average shares fell $dilutedShareDeclinePct% from FY2022 to FY2026"
Write-Output "Reported-capital ROIC proxy: FY2025 capital $fy2025InvestedCapital; FY2026 capital $fy2026InvestedCapital; average $averageInvestedCapital; NOPAT $fy2026NOPATProxy; ROIC $reportedCapitalROICProxyPct%"
