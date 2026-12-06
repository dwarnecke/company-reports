# AAPL research-stage baseline calculations
# Valuation date: 2026-11-14
# Units: USD millions except shares, per-share amounts and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known-value test required by the analytical policy.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic self-test failed.' }

# Apple fiscal-year inputs from FY2026 and FY2024 Forms 10-K.
$years = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]394328; GrossProfit=[decimal]170782; OperatingIncome=[decimal]119437; NetIncome=[decimal]99803; DA=[decimal]11104; Capex=[decimal]10708; SBC=[decimal]9038; AR=[decimal]-1823; VendorReceivables=[decimal]-7520; Inventory=[decimal]1484; OtherAssets=[decimal]-6499; AP=[decimal]9448; OtherLiabilities=[decimal]6110; Buybacks=[decimal]89402; Dividends=[decimal]14841; TermIssuance=[decimal]5465; TermRepayment=[decimal]-9543; CommercialPaper=[decimal]3955; RAndD=[decimal]26251; DilutedShares=[decimal]16325.819 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]383285; GrossProfit=[decimal]169148; OperatingIncome=[decimal]114301; NetIncome=[decimal]96995; DA=[decimal]11519; Capex=[decimal]10959; SBC=[decimal]10833; AR=[decimal]-1688; VendorReceivables=[decimal]1271; Inventory=[decimal]-1618; OtherAssets=[decimal]-5684; AP=[decimal]-1889; OtherLiabilities=[decimal]3031; Buybacks=[decimal]77550; Dividends=[decimal]15025; TermIssuance=[decimal]5228; TermRepayment=[decimal]-11151; CommercialPaper=[decimal]-3978; RAndD=[decimal]29915; DilutedShares=[decimal]15812.547 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]391035; GrossProfit=[decimal]180683; OperatingIncome=[decimal]123216; NetIncome=[decimal]93736; DA=[decimal]11445; Capex=[decimal]9447; SBC=[decimal]11688; AR=[decimal]-3788; VendorReceivables=[decimal]-1356; Inventory=[decimal]-1046; OtherAssets=[decimal]-11731; AP=[decimal]6020; OtherLiabilities=[decimal]15552; Buybacks=[decimal]94949; Dividends=[decimal]15234; TermIssuance=[decimal]0; TermRepayment=[decimal]-9958; CommercialPaper=[decimal]3960; RAndD=[decimal]31370; DilutedShares=[decimal]15408.095 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]416161; GrossProfit=[decimal]195201; OperatingIncome=[decimal]133050; NetIncome=[decimal]112010; DA=[decimal]11698; Capex=[decimal]12715; SBC=[decimal]12863; AR=[decimal]-6682; VendorReceivables=[decimal]-347; Inventory=[decimal]1400; OtherAssets=[decimal]-9197; AP=[decimal]902; OtherLiabilities=[decimal]-11076; Buybacks=[decimal]90711; Dividends=[decimal]15421; TermIssuance=[decimal]4481; TermRepayment=[decimal]-10932; CommercialPaper=[decimal]-2032; RAndD=[decimal]34550; DilutedShares=[decimal]15004.697 },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]478834; GrossProfit=[decimal]233602; OperatingIncome=[decimal]158063; NetIncome=[decimal]132175; DA=[decimal]13423; Capex=[decimal]9041; SBC=[decimal]13789; AR=[decimal]-3994; VendorReceivables=[decimal]-6716; Inventory=[decimal]-8905; OtherAssets=[decimal]-21117; AP=[decimal]12171; OtherLiabilities=[decimal]13703; Buybacks=[decimal]86390; Dividends=[decimal]15721; TermIssuance=[decimal]0; TermRepayment=[decimal]-12396; CommercialPaper=[decimal]-5911; RAndD=[decimal]45765; DilutedShares=[decimal]14720.306 }
)

foreach ($y in $years) {
    # Cash-flow statement signs: positive is a cash source. Investment is the inverse.
    $y | Add-Member -NotePropertyName WorkingCapitalCashEffect -NotePropertyValue ($y.AR + $y.VendorReceivables + $y.Inventory + $y.OtherAssets + $y.AP + $y.OtherLiabilities)
    $y | Add-Member -NotePropertyName WorkingCapitalInvestment -NotePropertyValue (-($y.AR + $y.VendorReceivables + $y.Inventory + $y.OtherAssets + $y.AP + $y.OtherLiabilities))
    $y | Add-Member -NotePropertyName NetBorrowing -NotePropertyValue ($y.TermIssuance + $y.TermRepayment + $y.CommercialPaper)
}

# TTM formula: latest FY + current YTD - prior-year YTD. There is no post-FY2026
# interim filing at the valuation date, so both matching YTD amounts are zero.
$latest = $years | Where-Object FY -eq 2026
$ttm = [ordered]@{
    Revenue = $latest.Revenue + [decimal]0 - [decimal]0
    NetIncome = $latest.NetIncome + [decimal]0 - [decimal]0
    DA = $latest.DA + [decimal]0 - [decimal]0
    Capex = $latest.Capex + [decimal]0 - [decimal]0
    WorkingCapitalInvestment = $latest.WorkingCapitalInvestment + [decimal]0 - [decimal]0
}

# Valuation-date diluted share estimate: cover-page common shares plus the FY2026
# fourth-quarter incremental dilution (quarterly diluted less quarterly basic WASO).
$coverShares = [decimal]14532.182
$q4BasicShares = [decimal]14570.195
$q4DilutedShares = [decimal]14630.318
$incrementalDilution = $q4DilutedShares - $q4BasicShares
$valuationDilutedShares = $coverShares + $incrementalDilution

# Cash/investments and debt at FY2026.
$cash = [decimal]36305
$currentMarketable = [decimal]20417
$nonCurrentMarketable = [decimal]80213
$cashAndMarketable = $cash + $currentMarketable + $nonCurrentMarketable
$minimumOperatingLiquidity = [decimal]30000 # judgment
$excessAssets = $cashAndMarketable - $minimumOperatingLiquidity
$debtPrincipal = [decimal]1997 + [decimal]906 + [decimal]9894 + [decimal]67878 # CP + current notes/other + current term + LT term principal
$debtCarrying = [decimal]1997 + [decimal]9906 + [decimal]68208
$netExcessAfterDebtPrincipal = $excessAssets - $debtPrincipal

# Subsequent event: $7.5bn senior unsecured notes were issued for cash on 2026-11-09.
# With no disclosed use of proceeds through the valuation date, pro forma debt and cash
# each rise by the same amount, leaving net excess assets unchanged before issuance costs.
$postYearEndNotes = [decimal]7500
$proFormaDebtPrincipal = $debtPrincipal + $postYearEndNotes
$proFormaCashAndMarketable = $cashAndMarketable + $postYearEndNotes
$proFormaExcessAssets = $proFormaCashAndMarketable - $minimumOperatingLiquidity
$proFormaNetExcessAfterDebt = $proFormaExcessAssets - $proFormaDebtPrincipal

# One-off tariff-refund estimates based on Apple's disclosed ~2pp Q3 and ~1pp Q4
# gross-margin benefits, plus $0.11 Q3 and $0.05 Q4 EPS benefits.
$q3Revenue = [decimal]109417
$q3DilutedShares = [decimal]14714.676
$q4Revenue = [decimal]114477
$q3TariffPretaxEstimate = $q3Revenue * [decimal]0.02
$q4TariffPretaxEstimate = $q4Revenue * [decimal]0.01
$tariffPretaxEstimate = $q3TariffPretaxEstimate + $q4TariffPretaxEstimate
$q3TariffAfterTaxEstimate = $q3DilutedShares * [decimal]0.11
$q4TariffAfterTaxEstimate = $q4DilutedShares * [decimal]0.05
$tariffAfterTaxEstimate = $q3TariffAfterTaxEstimate + $q4TariffAfterTaxEstimate

# Owner cash flow exactly follows the policy bridge. No SBC add-back. No unidentified
# “other investing” amount is treated as reinvestment without transaction detail.
$ownerCashFlowReported = $latest.NetIncome + $latest.DA - $latest.Capex - $latest.WorkingCapitalInvestment + $latest.NetBorrowing
$ownerCashFlowExTariffRefund = $ownerCashFlowReported - $tariffAfterTaxEstimate

# Illustrative current ROIC. This is sensitive to the judgmental $30bn cash floor.
$equity2026 = [decimal]112093
$equity2025 = [decimal]73733
$cashInvestments2025 = [decimal]132420
$debtCarrying2025 = [decimal]98657
$investedCapital2026 = $equity2026 + $debtCarrying - $excessAssets
$investedCapital2025 = $equity2025 + $debtCarrying2025 - ($cashInvestments2025 - $minimumOperatingLiquidity)
$averageInvestedCapital = ($investedCapital2025 + $investedCapital2026) / [decimal]2
$normalizedTaxRate = [decimal]0.17
$nopat = $latest.OperatingIncome * ([decimal]1 - $normalizedTaxRate)
$roic = $nopat / $averageInvestedCapital
$normalizedNopat = ($latest.OperatingIncome - $tariffPretaxEstimate) * ([decimal]1 - $normalizedTaxRate)
$normalizedRoic = $normalizedNopat / $averageInvestedCapital

# Scale intensity proxies, not true unit economics.
$activeDevicesFloor = [decimal]2500 # millions; company says more than 2.5bn
$paidSubscriptionsFloor = [decimal]1500 # millions; company says more than 1.5bn
$servicesRevenue = [decimal]123301
$servicesRevenuePerDeviceUpperBound = $servicesRevenue / $activeDevicesFloor
$servicesRevenuePerSubscriptionUpperBound = $servicesRevenue / $paidSubscriptionsFloor
$iphoneRevenue = [decimal]254098
$macRevenue = [decimal]37929
$ipadRevenue = [decimal]27929
$wearablesRevenue = [decimal]35577
$servicesGrossProfit = [decimal]93943
$productGrossProfit = [decimal]139659
$usRevenue = [decimal]167746
$chinaRevenue = [decimal]82378
$monthlyCashOperatingCost = ([decimal]245232 + [decimal]75539) / [decimal]12
$operatingLiquidityMonths = $minimumOperatingLiquidity / $monthlyCashOperatingCost

Write-Output 'DECIMAL SELF-TEST'
Write-Output ("1 + 2 = {0}" -f $known)

Write-Output "`nTTM BASELINE (USD millions)"
Write-Output 'Line | Latest FY | Current YTD | Prior YTD | TTM'
foreach ($line in $ttm.Keys) {
    Write-Output ("{0} | {1:N0} | 0 | 0 | {2:N0}" -f $line, $latest.$line, $ttm[$line])
}

Write-Output "`nFIVE-YEAR HISTORY"
Write-Output 'FY | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue | WC investment | Net borrowing'
foreach ($y in $years) {
    Write-Output ("{0} | {1:P2} | {2:P2} | {3:P2} | {4:P2} | {5:P2} | {6:P2} | {7:P2} | {8:N0} | {9:N0}" -f $y.FY, ($y.GrossProfit/$y.Revenue), ($y.OperatingIncome/$y.Revenue), ($y.NetIncome/$y.Revenue), ($y.Capex/$y.Revenue), ($y.DA/$y.Revenue), ($y.WorkingCapitalInvestment/$y.Revenue), ($y.SBC/$y.Revenue), $y.WorkingCapitalInvestment, $y.NetBorrowing)
}

$sumBuybacks = ($years | Measure-Object Buybacks -Sum).Sum
$sumDividends = ($years | Measure-Object Dividends -Sum).Sum
$sumCapex = ($years | Measure-Object Capex -Sum).Sum
$sumRAndD = ($years | Measure-Object RAndD -Sum).Sum
$sumNetBorrowing = ($years | Measure-Object NetBorrowing -Sum).Sum
$netIncomeGrowth = ($latest.NetIncome / ($years | Where-Object FY -eq 2022).NetIncome) - [decimal]1
$dilutedShareChange = ($latest.DilutedShares / ($years | Where-Object FY -eq 2022).DilutedShares) - [decimal]1
Write-Output "`nCAPITAL ALLOCATION, FY2022-FY2026 (USD millions)"
Write-Output ("Buybacks={0:N0}; Dividends={1:N0}; Capex={2:N0}; R&D expense={3:N0}; Net borrowing={4:N0}" -f $sumBuybacks, $sumDividends, $sumCapex, $sumRAndD, $sumNetBorrowing)
Write-Output ("Net income growth FY2022-FY2026={0:P2}; diluted WASO change={1:P2}" -f $netIncomeGrowth, $dilutedShareChange)

Write-Output "`nSHARES, BALANCE SHEET AND OWNER CASH FLOW"
Write-Output ("Incremental Q4 dilution={0:N3}m; valuation-date diluted count={1:N3}m" -f $incrementalDilution, $valuationDilutedShares)
Write-Output ("Cash and marketable securities={0:N0}; operating-liquidity floor={1:N0}; excess assets={2:N0}" -f $cashAndMarketable, $minimumOperatingLiquidity, $excessAssets)
Write-Output ("Debt principal={0:N0}; debt carrying value={1:N0}; excess assets less debt principal={2:N0}" -f $debtPrincipal, $debtCarrying, $netExcessAfterDebtPrincipal)
Write-Output ("Pro forma for Nov. 9 notes: cash/investments={0:N0}; excess assets={1:N0}; debt principal={2:N0}; net excess={3:N0}" -f $proFormaCashAndMarketable, $proFormaExcessAssets, $proFormaDebtPrincipal, $proFormaNetExcessAfterDebt)
Write-Output ("Pro forma principal maturities incl. CP: 2027={0:N0}; 2028={1:N0}; 2029={2:N0}; 2030={3:N0}; 2031={4:N0}; thereafter={5:N0}" -f ([decimal]9991+[decimal]1997), ([decimal]9300+[decimal]1500), ([decimal]5175+[decimal]1750), [decimal]4956, ([decimal]3750+[decimal]1000), ([decimal]45506+[decimal]1250+[decimal]2000))
Write-Output (('$30bn liquidity floor equals {0:N2} months of FY2026 cash operating costs') -f $operatingLiquidityMonths)
Write-Output ("Tariff refund Q3: pretax gross-margin estimate={0:N2}; after-tax EPS estimate={1:N2}" -f $q3TariffPretaxEstimate, $q3TariffAfterTaxEstimate)
Write-Output ("Tariff refund Q4: pretax gross-margin estimate={0:N2}; after-tax EPS estimate={1:N2}" -f $q4TariffPretaxEstimate, $q4TariffAfterTaxEstimate)
Write-Output ("Tariff refund FY total: pretax gross-margin estimate={0:N2}; after-tax EPS estimate={1:N2}" -f $tariffPretaxEstimate, $tariffAfterTaxEstimate)
Write-Output ("Owner cash flow, reported bridge={0:N2}; excluding estimated after-tax tariff refund={1:N2}" -f $ownerCashFlowReported, $ownerCashFlowExTariffRefund)

Write-Output "`nUNIT-ECONOMIC PROXIES AND ROIC"
Write-Output ("Revenue mix: iPhone={0:P2}; Mac={1:P2}; iPad={2:P2}; Wearables/Home/Accessories={3:P2}; Services={4:P2}" -f ($iphoneRevenue/$latest.Revenue), ($macRevenue/$latest.Revenue), ($ipadRevenue/$latest.Revenue), ($wearablesRevenue/$latest.Revenue), ($servicesRevenue/$latest.Revenue))
Write-Output ("Gross-profit mix: Products={0:P2}; Services={1:P2}; U.S. revenue={2:P2}; China revenue={3:P2}" -f ($productGrossProfit/$latest.GrossProfit), ($servicesGrossProfit/$latest.GrossProfit), ($usRevenue/$latest.Revenue), ($chinaRevenue/$latest.Revenue))
Write-Output (('Services revenue / >2.5bn active devices: upper bound ${0:N2} per device') -f $servicesRevenuePerDeviceUpperBound)
Write-Output (('Services revenue / >1.5bn paid subscriptions: upper bound ${0:N2} per subscription') -f $servicesRevenuePerSubscriptionUpperBound)
Write-Output ("Invested capital 2025={0:N2}; 2026={1:N2}; average={2:N2}; reported NOPAT at 17%={3:N2}; ROIC={4:P2}" -f $investedCapital2025, $investedCapital2026, $averageInvestedCapital, $nopat, $roic)
Write-Output ("Ex-refund NOPAT at 17%={0:N2}; ex-refund ROIC={1:P2}" -f $normalizedNopat, $normalizedRoic)
