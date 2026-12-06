# NTLA research-stage baseline calculations
# All financial-statement inputs are USD thousands unless explicitly stated.
# Sources: Intellia 2025 Form 10-K, 2026 Q3 Form 10-Q, and 2022 Form 10-K.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n.m.' }
    return ('{0:N2}%' -f (($numerator / $denominator) * 100))
}

# Required arithmetic sanity check.
$known = ([decimal]10 + [decimal]5 - [decimal]3) / [decimal]4
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output ('SANITY CHECK: (10 + 5 - 3) / 4 = {0}' -f $known)

# TTM = latest fiscal year + current YTD - prior-year YTD.
$fy2025 = [ordered]@{
    Revenue = [decimal]67671
    NetIncome = [decimal]-412694
    DandA = [decimal]9767
    Capex = [decimal]1129
    WorkingCapitalInvestment = [decimal]54698
    SBC = [decimal]80219
}
$ytd2026 = [ordered]@{
    Revenue = [decimal]29870
    NetIncome = [decimal]-330350
    DandA = [decimal]6207
    Capex = [decimal]2776
    WorkingCapitalInvestment = [decimal]28769
    SBC = [decimal]45950
}
$ytd2025 = [ordered]@{
    Revenue = [decimal]44654
    NetIncome = [decimal]-316908
    DandA = [decimal]7387
    Capex = [decimal]1003
    WorkingCapitalInvestment = [decimal]49596
    SBC = [decimal]63480
}

Write-Output "`nTTM BRIDGE (USD 000)"
foreach ($line in $fy2025.Keys) {
    $ttm = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
    $q42025 = $fy2025[$line] - $ytd2025[$line]
    $independentCheck = $q42025 + $ytd2026[$line]
    if ($independentCheck -ne $ttm) { throw "TTM recheck failed for $line" }
    Write-Output ('{0,-28} FY25 {1,10:N0} + 9M26 {2,10:N0} - 9M25 {3,10:N0} = TTM {4,10:N0}' -f
        $line, $fy2025[$line], $ytd2026[$line], $ytd2025[$line], $ttm)
    Write-Output ('{0,-28} recheck: Q4-25 {1,10:N0} + 9M26 {2,10:N0} = {3,10:N0}' -f
        '', $q42025, $ytd2026[$line], $independentCheck)
}

# Working-capital investment is the negative of cash-flow-statement cash effects
# for A/R, prepaid/current assets, A/P, accrued expenses and deferred revenue.
# ROU assets, lease liabilities and other non-current assets are excluded.
$wc = [ordered]@{
    '2021' = @([decimal]99, [decimal]-9798, [decimal]529, [decimal]17260, [decimal]-31355)
    '2022' = @([decimal]-1737, [decimal]-2160, [decimal]-4584, [decimal]15924, [decimal]-63464)
    '2023' = @([decimal]-32688, [decimal]-27168, [decimal]2522, [decimal]6024, [decimal]-2778)
    '2024' = @([decimal]27939, [decimal]5184, [decimal]6800, [decimal]-10383, [decimal]-22076)
    '2025' = @([decimal]-951, [decimal]-26352, [decimal]5987, [decimal]-5271, [decimal]-28111)
    '9M25' = @([decimal]-2533, [decimal]-17662, [decimal]-972, [decimal]-14298, [decimal]-14131)
    '9M26' = @([decimal]1969, [decimal]-11188, [decimal]-9167, [decimal]-3093, [decimal]-7290)
}

Write-Output "`nWORKING-CAPITAL RECONCILIATION (USD 000)"
foreach ($period in $wc.Keys) {
    [decimal]$cashEffect = 0
    foreach ($component in $wc[$period]) { $cashEffect += $component }
    $investment = -$cashEffect
    Write-Output ('{0,-5} cash effect {1,10:N0}; investment {2,10:N0}' -f $period, $cashEffect, $investment)
}

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]33053; OperatingIncome=[decimal]-267850; NetIncome=[decimal]-267892; DandA=[decimal]6891; Capex=[decimal]12756; WCInvestment=[decimal]23265; SBC=[decimal]47009; RnD=[decimal]229807},
    [pscustomobject]@{Year=2022; Revenue=[decimal]52121; OperatingIncome=[decimal]-458164; NetIncome=[decimal]-474186; DandA=[decimal]7572; Capex=[decimal]13558; WCInvestment=[decimal]56021; SBC=[decimal]91400; RnD=[decimal]419979},
    [pscustomobject]@{Year=2023; Revenue=[decimal]36275; OperatingIncome=[decimal]-515291; NetIncome=[decimal]-481192; DandA=[decimal]8976; Capex=[decimal]13985; WCInvestment=[decimal]54088; SBC=[decimal]134050; RnD=[decimal]435069},
    [pscustomobject]@{Year=2024; Revenue=[decimal]57877; OperatingIncome=[decimal]-534263; NetIncome=[decimal]-519021; DandA=[decimal]10285; Capex=[decimal]5778; WCInvestment=[decimal]-7464; SBC=[decimal]154273; RnD=[decimal]466311},
    [pscustomobject]@{Year=2025; Revenue=[decimal]67671; OperatingIncome=[decimal]-440990; NetIncome=[decimal]-412694; DandA=[decimal]9767; Capex=[decimal]1129; WCInvestment=[decimal]54698; SBC=[decimal]80219; RnD=[decimal]388861}
)

Write-Output "`nFIVE-YEAR HISTORY AND RATIOS (USD 000)"
Write-Output 'Year  Revenue   OpMargin    D&A/Rev  Capex/Rev  WCInv/Rev   SBC/Rev'
foreach ($row in $history) {
    Write-Output ('{0} {1,8:N0} {2,10} {3,10} {4,10} {5,10} {6,10}' -f
        $row.Year, $row.Revenue, (Pct $row.OperatingIncome $row.Revenue),
        (Pct $row.DandA $row.Revenue), (Pct $row.Capex $row.Revenue),
        (Pct $row.WCInvestment $row.Revenue), (Pct $row.SBC $row.Revenue))
}

[decimal]$cumulativeRnD = 0
foreach ($row in $history) { $cumulativeRnD += $row.RnD }
Write-Output ('Cumulative R&D, 2021-2025: {0:N0}' -f $cumulativeRnD)

# Customer concentration and public competitor economics.
$regeneron2025 = [decimal]20800 + [decimal]31900 - [decimal]200 + [decimal]1900
$regeneron9m26 = [decimal]5800 + [decimal]21800
$biocrystProductRevenue9m26 = [decimal]481209
$biocrystProductCost9m26 = [decimal]10791
$bridgebioProductRevenue9m26 = [decimal]656382
$bridgebioCogs9m26 = [decimal]30577
$alnylamProductRevenue9m26 = [decimal]3500182
$alnylamCogs9m26 = [decimal]867531
Write-Output "`nCUSTOMER CONCENTRATION AND RIVAL PRODUCT ECONOMICS"
Write-Output ('Regeneron share of 2025 collaboration revenue: {0} ({1:N0} / {2:N0})' -f (Pct $regeneron2025 $fy2025.Revenue), $regeneron2025, $fy2025.Revenue)
Write-Output ('Regeneron share of 9M26 collaboration revenue: {0} ({1:N0} / {2:N0})' -f (Pct $regeneron9m26 $ytd2026.Revenue), $regeneron9m26, $ytd2026.Revenue)
Write-Output ('BioCryst product gross margin proxy, 9M26: {0}' -f (Pct ($biocrystProductRevenue9m26 - $biocrystProductCost9m26) $biocrystProductRevenue9m26))
Write-Output ('BridgeBio product gross margin, 9M26: {0}' -f (Pct ($bridgebioProductRevenue9m26 - $bridgebioCogs9m26) $bridgebioProductRevenue9m26))
Write-Output ('Alnylam product gross margin, 9M26: {0}' -f (Pct ($alnylamProductRevenue9m26 - $alnylamCogs9m26) $alnylamProductRevenue9m26))

# Balance-sheet and dilution calculations.
$cash = [decimal]156098
$currentMarketable = [decimal]318012
$nonCurrentMarketable = [decimal]140697
$unrestrictedLiquidity = $cash + $currentMarketable + $nonCurrentMarketable
$minimumOperatingLiquidity = [decimal]200000 # judgment: about six months of current operating cash use
$excessLiquidity = $unrestrictedLiquidity - $minimumOperatingLiquidity
$kyvernaInvestment = [decimal]7982
$otherEquityInvestments = [decimal]3515
$separateInvestments = $kyvernaInvestment + $otherEquityInvestments
$totalExcessAssets = $excessLiquidity + $separateInvestments
$restrictedCash = [decimal]15404
$debtPrincipal = [decimal]75000
$maturityExitFeeRate = [decimal]0.0475
$maturityExitFee = $debtPrincipal * $maturityExitFeeRate
$debtCashObligation = $debtPrincipal + $maturityExitFee

Write-Output "`nBALANCE SHEET (USD 000)"
Write-Output ('Unrestricted cash and marketable securities: {0:N0}' -f $unrestrictedLiquidity)
Write-Output ('Minimum operating liquidity (judgment): {0:N0}' -f $minimumOperatingLiquidity)
Write-Output ('Excess unrestricted liquidity: {0:N0}' -f $excessLiquidity)
Write-Output ('Separately valued equity investments: {0:N0}' -f $separateInvestments)
Write-Output ('Total excess assets before debt: {0:N0}' -f $totalExcessAssets)
Write-Output ('Restricted cash excluded: {0:N0}' -f $restrictedCash)
Write-Output ('Debt principal due 2031: {0:N0}' -f $debtPrincipal)
Write-Output ('4.75% maturity exit fee: {0:N0}' -f $maturityExitFee)
Write-Output ('Debt cash obligation at maturity, before interest: {0:N0}' -f $debtCashObligation)
$monthlyOperatingCashUse9m26 = [decimal]285889 / [decimal]9
Write-Output ('9M26 average monthly operating cash use: {0:N0}' -f $monthlyOperatingCashUse9m26)
Write-Output ('Minimum liquidity in months of 9M26 use: {0:N2}' -f ($minimumOperatingLiquidity / $monthlyOperatingCashUse9m26))

$coverShares = [decimal]140358512
$unvestedRsu = [decimal]6298156
$options = [decimal]5700490
$psuAtTarget = [decimal]352662
$psuMaximumIncrement = $psuAtTarget * [decimal]1.5 # maximum delivery is 250% of target
$baseDilutedShares = $coverShares + $unvestedRsu
$rsuMaximumShares = $baseDilutedShares + $psuMaximumIncrement
$allOptionUpperBound = $rsuMaximumShares + $options
$shares2021 = [decimal]74485883
$shareIncrease = (($coverShares / $shares2021) - [decimal]1) * [decimal]100

Write-Output "`nSHARES"
Write-Output ('Cover shares at 2026-10-30: {0:N0}' -f $coverShares)
Write-Output ('Plus unvested RSUs at 2026-09-30: {0:N0}' -f $unvestedRsu)
Write-Output ('Base diluted count: {0:N0}' -f $baseDilutedShares)
Write-Output ('RSU/PSU maximum count: {0:N0}' -f $rsuMaximumShares)
Write-Output ('RSU/PSU maximum plus every option: {0:N0}' -f $allOptionUpperBound)
Write-Output ('Cover-share increase from 2021-12-31: {0:N2}%' -f $shareIncrease)

# Discrete TTM items identified from filing notes. Positive values increase income.
$ttmKnownOneOffs = [ordered]@{
    SparingVisionTerminationRevenue = [decimal]9000
    Q42025NetFairValueInvestmentLoss = [decimal]-3552
    ROUAssetImpairment = [decimal]-3600
    PPELossQ42025 = [decimal]-527
    NetFairValueInvestmentLoss9m26 = [decimal]-10961
    PPEGain9m26 = [decimal]68
}
[decimal]$ttmNetKnownOneOffEffect = 0
foreach ($item in $ttmKnownOneOffs.Values) { $ttmNetKnownOneOffEffect += $item }
Write-Output "`nKNOWN DISCRETE TTM P&L ITEMS (USD 000; positive increases income)"
foreach ($item in $ttmKnownOneOffs.GetEnumerator()) {
    Write-Output ('{0,-40} {1,10:N0}' -f $item.Key, $item.Value)
}
Write-Output ('Net known effect on reported pre-tax income {0,10:N0}' -f $ttmNetKnownOneOffEffect)

# Mechanical reported owner-cash bridge, before normalization and before any
# separately identified other reinvestment. This is not a forecast.
$ttmNetIncome = $fy2025.NetIncome + $ytd2026.NetIncome - $ytd2025.NetIncome
$ttmDandA = $fy2025.DandA + $ytd2026.DandA - $ytd2025.DandA
$ttmCapex = $fy2025.Capex + $ytd2026.Capex - $ytd2025.Capex
$ttmWc = $fy2025.WorkingCapitalInvestment + $ytd2026.WorkingCapitalInvestment - $ytd2025.WorkingCapitalInvestment
$ttmNetBorrowing = [decimal]75000
$reportedOwnerCashBeforeNormalization = $ttmNetIncome + $ttmDandA - $ttmCapex - $ttmWc + $ttmNetBorrowing
Write-Output "`nMECHANICAL TTM OWNER-CASH BRIDGE (USD 000; not normalized)"
Write-Output ('Net income {0:N0} + D&A {1:N0} - capex {2:N0} - WC investment {3:N0} + net borrowing {4:N0} = {5:N0}' -f
    $ttmNetIncome, $ttmDandA, $ttmCapex, $ttmWc, $ttmNetBorrowing, $reportedOwnerCashBeforeNormalization)
