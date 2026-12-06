$ErrorActionPreference = 'Stop'

# META Stage 01 Research calculations. All financial inputs are USD millions
# unless explicitly stated. Inputs come from Meta's 2025 Form 10-K, 2026 Q3
# Form 10-Q, 2023 Form 10-K, and October/November 2026 securities filings.

# Known-answer decimal arithmetic test required by the analytical policy.
$known = ([decimal]100 / [decimal]4)
if ($known -ne [decimal]25) { throw "Decimal arithmetic test failed" }
"Known test: 100 / 4 = {0}" -f $known

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function WorkingCapitalInvestment(
    [decimal]$AccountsReceivableCashFlow,
    [decimal]$PrepaidsCashFlow,
    [decimal]$AccountsPayableCashFlow,
    [decimal]$PartnerPayableCashFlow,
    [decimal]$AccruedCurrentLiabilitiesCashFlow
) {
    # Cash-flow-statement changes are cash effects; investment is the inverse.
    return -($AccountsReceivableCashFlow + $PrepaidsCashFlow +
        $AccountsPayableCashFlow + $PartnerPayableCashFlow +
        $AccruedCurrentLiabilitiesCashFlow)
}

$annual = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]117929; OperatingIncome=[decimal]46753; NetIncome=[decimal]39370; DA=[decimal]7967; Capex=[decimal]18567; AR=[decimal]-3110; Prepaid=[decimal]-1750; AP=[decimal]1436; Partner=[decimal]-12; Accrued=[decimal]3544; SBC=[decimal]9164; Buybacks=[decimal]44537; DilutedShares=[decimal]2859; RLLoss=[decimal]-10193 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]116609; OperatingIncome=[decimal]28944; NetIncome=[decimal]23200; DA=[decimal]8686; Capex=[decimal]31186; AR=[decimal]231; Prepaid=[decimal]162; AP=[decimal]210; Partner=[decimal]90; Accrued=[decimal]4210; SBC=[decimal]11992; Buybacks=[decimal]27956; DilutedShares=[decimal]2702; RLLoss=[decimal]-13717 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]134902; OperatingIncome=[decimal]46751; NetIncome=[decimal]39098; DA=[decimal]11178; Capex=[decimal]27045; AR=[decimal]-2399; Prepaid=[decimal]559; AP=[decimal]51; Partner=[decimal]-271; Accrued=[decimal]5352; SBC=[decimal]14027; Buybacks=[decimal]19774; DilutedShares=[decimal]2629; RLLoss=[decimal]-16120 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]164501; OperatingIncome=[decimal]69380; NetIncome=[decimal]62360; DA=[decimal]15498; Capex=[decimal]37256; AR=[decimal]-1485; Prepaid=[decimal]-698; AP=[decimal]373; Partner=[decimal]0; Accrued=[decimal]323; SBC=[decimal]16690; Buybacks=[decimal]29754; DilutedShares=[decimal]2614; RLLoss=[decimal]-17729 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]200966; OperatingIncome=[decimal]83276; NetIncome=[decimal]60458; DA=[decimal]18616; Capex=[decimal]69691; AR=[decimal]-1815; Prepaid=[decimal]-89; AP=[decimal]-14; Partner=[decimal]0; Accrued=[decimal]1077; SBC=[decimal]20427; Buybacks=[decimal]26264; DilutedShares=[decimal]2574; RLLoss=[decimal]-19193 }
)

"`nAnnual history and derived ratios:"
"Year | Revenue | Op margin | Net margin | D&A/revenue | Capex/revenue | WC investment | WC/revenue | SBC/revenue"
foreach ($row in $annual) {
    $wc = WorkingCapitalInvestment $row.AR $row.Prepaid $row.AP $row.Partner $row.Accrued
    "{0} | {1:N0} | {2:N2}% | {3:N2}% | {4:N2}% | {5:N2}% | {6:N0} | {7:N2}% | {8:N2}%" -f `
        $row.Year, $row.Revenue, (Pct $row.OperatingIncome $row.Revenue),
        (Pct $row.NetIncome $row.Revenue), (Pct $row.DA $row.Revenue),
        (Pct $row.Capex $row.Revenue), $wc, (Pct $wc $row.Revenue),
        (Pct $row.SBC $row.Revenue)
}

# TTM = latest fiscal year + current YTD - comparable prior YTD.
$fy2025 = [ordered]@{ Revenue=[decimal]200966; NetIncome=[decimal]60458; DA=[decimal]18616; Capex=[decimal]69691; OperatingIncome=[decimal]83276; SBC=[decimal]20427 }
$ytd2026 = [ordered]@{ Revenue=[decimal]181712; NetIncome=[decimal]52481; DA=[decimal]19509; Capex=[decimal]83055; OperatingIncome=[decimal]54635; SBC=[decimal]21053 }
$ytd2025 = [ordered]@{ Revenue=[decimal]141073; NetIncome=[decimal]37690; DA=[decimal]13205; Capex=[decimal]48308; OperatingIncome=[decimal]58531; SBC=[decimal]14537 }

$wcFY2025 = WorkingCapitalInvestment -1815 -89 -14 0 1077
$wcYTD2026 = WorkingCapitalInvestment -3272 -4166 1242 0 7602
$wcYTD2025 = WorkingCapitalInvestment 660 -348 -637 0 -2883

$ttm = [ordered]@{}
foreach ($key in $fy2025.Keys) {
    $ttm[$key] = [decimal]$fy2025[$key] + [decimal]$ytd2026[$key] - [decimal]$ytd2025[$key]
}
$ttm.WCInvestment = $wcFY2025 + $wcYTD2026 - $wcYTD2025

"`nTTM bridge:"
"Line | FY2025 | 9M2026 | 9M2025 | TTM"
foreach ($key in @('Revenue','NetIncome','DA','Capex','OperatingIncome','SBC')) {
    "{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0}" -f $key, $fy2025[$key], $ytd2026[$key], $ytd2025[$key], $ttm[$key]
}
"WCInvestment | {0:N0} | {1:N0} | {2:N0} | {3:N0}" -f $wcFY2025, $wcYTD2026, $wcYTD2025, $ttm.WCInvestment
"TTM ratios: op margin {0:N2}%; net margin {1:N2}%; D&A {2:N2}%; capex {3:N2}%; WC {4:N2}%; SBC {5:N2}%" -f `
    (Pct $ttm.OperatingIncome $ttm.Revenue), (Pct $ttm.NetIncome $ttm.Revenue),
    (Pct $ttm.DA $ttm.Revenue), (Pct $ttm.Capex $ttm.Revenue),
    (Pct $ttm.WCInvestment $ttm.Revenue), (Pct $ttm.SBC $ttm.Revenue)

# Owner-cash-flow bridge. In addition to capex, identified reinvestment includes
# cash acquisitions, non-marketable investments, and held-for-sale data-center
# assets, net of distributions from the data-center venture. Marketable-security
# purchases are excluded because those securities are separately valued assets.
$preOtherReinvestmentOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment
$ttmNonMarketableInvestments = [decimal]18330 + [decimal]2544 - [decimal]18260
$ttmHeldForSaleAssets = [decimal]2432 + [decimal]1612 - [decimal]1797
$ttmAcquisitions = [decimal]4231 + [decimal]584 - [decimal]815
$ttmVentureDistributions = [decimal]2554 + [decimal]1037 - [decimal]0
$ttmOtherReinvestment = $ttmNonMarketableInvestments + $ttmHeldForSaleAssets + $ttmAcquisitions - $ttmVentureDistributions
$preFinancingOwnerCash = $preOtherReinvestmentOwnerCash - $ttmOtherReinvestment
$ttmNetBorrowing = ([decimal]29906 - [decimal]2524) + ([decimal]24910 - [decimal]2769) - ([decimal]0 - [decimal]1770)
$ownerCashAfterNetBorrowing = $preFinancingOwnerCash + $ttmNetBorrowing
"TTM capex less D&A = {0:N0}" -f ($ttm.Capex - $ttm.DA)
"TTM owner cash before other reinvestment and financing = {0:N0}" -f $preOtherReinvestmentOwnerCash
"TTM identified other reinvestment = non-market equity {0:N0} + held-for-sale assets {1:N0} + acquisitions {2:N0} - venture distributions {3:N0} = {4:N0}" -f `
    $ttmNonMarketableInvestments, $ttmHeldForSaleAssets, $ttmAcquisitions, $ttmVentureDistributions, $ttmOtherReinvestment
"TTM owner cash before financing = {0:N0}; net borrowing = {1:N0}; owner cash after net borrowing = {2:N0}" -f `
    $preFinancingOwnerCash, $ttmNetBorrowing, $ownerCashAfterNetBorrowing

# Latest annual segment economics.
$foaRevenue2025 = [decimal]198759
$foaOp2025 = [decimal]102469
$rlRevenue2025 = [decimal]2207
$rlOp2025 = [decimal]-19193
"`n2025 segment margins: FoA {0:N2}%; RL {1:N2}%" -f (Pct $foaOp2025 $foaRevenue2025), (Pct $rlOp2025 $rlRevenue2025)
"2025 FoA share of revenue = {0:N2}%; 9M2026 FoA share of revenue = {1:N2}%" -f `
    (Pct $foaRevenue2025 ([decimal]200966)), (Pct ([decimal]180436) ([decimal]181712))

# Balance sheet and excess liquidity judgment.
$cash = [decimal]11222
$marketable = [decimal]71227
$minimumOperatingLiquidity = [decimal]40000
$reportedExcessLiquidity = $cash + $marketable - $minimumOperatingLiquidity
$restrictedCash = [decimal]597 + [decimal]12535
"Reported 2026-09-30 cash + marketable securities = {0:N0}; minimum operating liquidity judgment = {1:N0}; excess = {2:N0}; restricted cash excluded = {3:N0}" -f `
    ($cash + $marketable), $minimumOperatingLiquidity, $reportedExcessLiquidity, $restrictedCash

# Post-quarter financings through the valuation date; proceeds are not added to
# reported excess cash because cash uses since September 30 are not disclosed.
$usdDebtAtSep30Face = [decimal]84000
$newUsdDebt = [decimal]15000
$newEurDebt = [decimal]9000
$preferredProceedsInitialBeforeExpenses = [decimal]12458.375
$preferredNetOverAllotment = [decimal]1869
$preferredShares = [decimal]14.375
$maxConversionRate = [decimal]1.6
$minConversionRate = [decimal]1.362
"Debt face at valuation date = USD {0:N0}m plus EUR {1:N0}m" -f ($usdDebtAtSep30Face + $newUsdDebt), $newEurDebt
"Mandatory-convertible proceeds before issuer expenses = {0:N3}; common equivalents = {1:N3}m to {2:N3}m" -f `
    ($preferredProceedsInitialBeforeExpenses + $preferredNetOverAllotment),
    ($preferredShares * $minConversionRate), ($preferredShares * $maxConversionRate)

# Best-supported pre-Class-C-dividend diluted and committed share count.
$latestDilutedWeightedAverage = [decimal]2573
$forwardShares = [decimal]46
$maxPreferredCommonEquivalents = $preferredShares * $maxConversionRate
$dilutedCommitted = $latestDilutedWeightedAverage + $forwardShares + $maxPreferredCommonEquivalents
"Diluted and committed shares (pre-dividend, maximum contractual conversion) = {0:N3}m + {1:N3}m + {2:N3}m = {3:N3}m" -f `
    $latestDilutedWeightedAverage, $forwardShares, $maxPreferredCommonEquivalents, $dilutedCommitted

# Capital-allocation record.
$fiveYearBuybacks = [decimal]0
$fiveYearRLLoss = [decimal]0
foreach ($row in $annual) {
    $fiveYearBuybacks += $row.Buybacks
    $fiveYearRLLoss += $row.RLLoss
}
$rlLoss9M2026 = [decimal]-12775
"`nFive-year 2021-2025 buybacks = {0:N0}" -f $fiveYearBuybacks
"Cumulative RL operating loss 2021-2025 = {0:N0}; through 9M2026 = {1:N0}" -f $fiveYearRLLoss, ($fiveYearRLLoss + $rlLoss9M2026)
"Diluted-share reduction 2021 to 2025 = {0:N2}%" -f ([decimal]100 * ([decimal]2859 - [decimal]2574) / [decimal]2859)

# One-off arithmetic.
$restructuring2023 = [decimal]1197 + [decimal]2255
$legalAccrual = [decimal]11577 + [decimal]8304
"2023 restructuring charges = 1,197 + 2,255 = {0:N0}" -f $restructuring2023
"2026-09-30 legal accruals = 11,577 current + 8,304 non-current = {0:N0}" -f $legalAccrual
