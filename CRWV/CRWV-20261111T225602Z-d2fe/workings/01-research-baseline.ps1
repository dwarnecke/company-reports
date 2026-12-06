$ErrorActionPreference = 'Stop'

# CoreWeave research-stage calculations. Monetary inputs are USD millions.
# Source periods: FY 2025, nine months ended 2026-09-30, and nine months ended 2025-09-30.

[decimal]$known = 1 + 2
if ($known -ne 3) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "DECIMAL SELF-TEST: 1 + 2 = $known"

$baseline = [ordered]@{
    Revenue = @([decimal]5131, [decimal]8314, [decimal]3559)
    NetIncomeAttributableCommonDiluted = @([decimal]-1223, [decimal]-2075, [decimal]-771)
    DepreciationAndAmortization = @([decimal]2454, [decimal]4429, [decimal]1633)
    CashCapitalExpenditures = @([decimal]10309, [decimal]23558, [decimal]6249)
    WorkingCapitalCashEffect = @([decimal]632, [decimal]1623, [decimal]-215)
    StockBasedCompensation = @([decimal]630, [decimal]478, [decimal]473)
    OperatingIncome = @([decimal]-46, [decimal]14, [decimal]44)
    CostOfRevenue = @([decimal]1453, [decimal]2778, [decimal]944)
}

Write-Output "`nTTM BRIDGE: FY2025 + 9M2026 - 9M2025"
$ttm = @{}
foreach ($line in $baseline.Keys) {
    [decimal]$fy = $baseline[$line][0]
    [decimal]$cy = $baseline[$line][1]
    [decimal]$py = $baseline[$line][2]
    [decimal]$result = $fy + $cy - $py
    $ttm[$line] = $result
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line, $fy, $cy, $py, $result)
}
[decimal]$ttmWorkingCapitalInvestment = -$ttm.WorkingCapitalCashEffect
Write-Output ("TTM working-capital investment (cash use positive): -({0}) = {1}" -f $ttm.WorkingCapitalCashEffect, $ttmWorkingCapitalInvestment)

$wcComponents = [ordered]@{
    FY2025 = @([decimal]-2749, [decimal]-784, [decimal]253, [decimal]4174, [decimal]-262)
    NineMonths2026 = @([decimal]-1134, [decimal]-1053, [decimal]613, [decimal]3492, [decimal]-295)
    NineMonths2025 = @([decimal]-1253, [decimal]-516, [decimal]333, [decimal]1402, [decimal]-181)
}
Write-Output "`nWORKING-CAPITAL CASH-EFFECT RECHECK"
foreach ($period in $wcComponents.Keys) {
    [decimal]$sum = 0
    foreach ($v in $wcComponents[$period]) { $sum += $v }
    Write-Output ("{0}: components {1}; sum = {2}" -f $period, ($wcComponents[$period] -join ', '), $sum)
}

$history = [ordered]@{
    '2022' = [ordered]@{Revenue=[decimal]15.830; CostRevenue=[decimal]12.122; OperatingIncome=[decimal]-22.880; NetIncome=[decimal]-31.055; DA=[decimal]11.695; Capex=[decimal]72.404; WCInvestment=[decimal]-7.905; SBC=[decimal]1.490}
    '2023' = [ordered]@{Revenue=[decimal]228.943; CostRevenue=[decimal]68.780; OperatingIncome=[decimal]-14.451; NetIncome=[decimal]-593.748; DA=[decimal]103.210; Capex=[decimal]2943.130; WCInvestment=[decimal]-1700.697; SBC=[decimal]15.154}
    '2024' = [ordered]@{Revenue=[decimal]1915.426; CostRevenue=[decimal]493.350; OperatingIncome=[decimal]324.358; NetIncome=[decimal]-863.448; DA=[decimal]863.413; Capex=[decimal]8702.078; WCInvestment=[decimal]-1677.884; SBC=[decimal]31.487}
    '2025' = [ordered]@{Revenue=[decimal]5131; CostRevenue=[decimal]1453; OperatingIncome=[decimal]-46; NetIncome=[decimal]-1167; DA=[decimal]2454; Capex=[decimal]10309; WCInvestment=[decimal]-632; SBC=[decimal]630}
    'TTM'  = [ordered]@{Revenue=$ttm.Revenue; CostRevenue=$ttm.CostOfRevenue; OperatingIncome=$ttm.OperatingIncome; NetIncome=$ttm.NetIncomeAttributableCommonDiluted; DA=$ttm.DepreciationAndAmortization; Capex=$ttm.CashCapitalExpenditures; WCInvestment=$ttmWorkingCapitalInvestment; SBC=$ttm.StockBasedCompensation}
}
Write-Output "`nHISTORY AND RATIOS"
foreach ($year in $history.Keys) {
    $h = $history[$year]
    [decimal]$grossMargin = (($h.Revenue - $h.CostRevenue) / $h.Revenue) * 100
    [decimal]$operatingMargin = ($h.OperatingIncome / $h.Revenue) * 100
    [decimal]$netMargin = ($h.NetIncome / $h.Revenue) * 100
    [decimal]$daRatio = ($h.DA / $h.Revenue) * 100
    [decimal]$capexRatio = ($h.Capex / $h.Revenue) * 100
    [decimal]$wcRatio = ($h.WCInvestment / $h.Revenue) * 100
    [decimal]$sbcRatio = ($h.SBC / $h.Revenue) * 100
    Write-Output ("{0}: gross={1:N2}%; operating={2:N2}%; net={3:N2}%; D&A/revenue={4:N2}%; capex/revenue={5:N2}%; WC investment/revenue={6:N2}%; SBC/revenue={7:N2}%" -f $year,$grossMargin,$operatingMargin,$netMargin,$daRatio,$capexRatio,$wcRatio,$sbcRatio)
}

[decimal]$sharesOutstanding = 551536602
[decimal]$options = 23641274
[decimal]$rsus2019 = 14221812
[decimal]$rsus2025 = 15106561
[decimal]$warrants = 11864667
[decimal]$dilutiveSecurities = $options + $rsus2019 + $rsus2025 + $warrants
[decimal]$grossDilutedShares = $sharesOutstanding + $dilutiveSecurities
Write-Output "`nSHARES"
Write-Output ("Potentially dilutive securities: {0} + {1} + {2} + {3} = {4}" -f $options,$rsus2019,$rsus2025,$warrants,$dilutiveSecurities)
Write-Output ("Gross diluted shares: {0} + {1} = {2}" -f $sharesOutstanding,$dilutiveSecurities,$grossDilutedShares)

[decimal]$unrestrictedCash = 4122
[decimal]$marketableSecurities = 62
[decimal]$minimumOperatingCash = 2000
[decimal]$excessAssets = $unrestrictedCash + $marketableSecurities - $minimumOperatingCash
[decimal]$debt = 46873
[decimal]$netDebtAfterExcessAssets = $debt - $excessAssets
Write-Output "`nBALANCE SHEET"
Write-Output ("Excess cash and marketable securities: {0} + {1} - {2} = {3}" -f $unrestrictedCash,$marketableSecurities,$minimumOperatingCash,$excessAssets)
Write-Output ("Debt less excess assets: {0} - {1} = {2}" -f $debt,$excessAssets,$netDebtAfterExcessAssets)

[decimal]$fyNetBorrowing = 11829 - 3399
[decimal]$nineMonths2026NetBorrowing = 27048 - 7563
[decimal]$nineMonths2025NetBorrowing = 7517 - 2979
[decimal]$ttmNetBorrowing = $fyNetBorrowing + $nineMonths2026NetBorrowing - $nineMonths2025NetBorrowing
Write-Output "`nNET BORROWING"
Write-Output ("FY2025: 11,829 - 3,399 = {0}" -f $fyNetBorrowing)
Write-Output ("9M2026: 27,048 - 7,563 = {0}" -f $nineMonths2026NetBorrowing)
Write-Output ("9M2025: 7,517 - 2,979 = {0}" -f $nineMonths2025NetBorrowing)
Write-Output ("TTM: {0} + {1} - {2} = {3}" -f $fyNetBorrowing,$nineMonths2026NetBorrowing,$nineMonths2025NetBorrowing,$ttmNetBorrowing)

[decimal]$fyAcquisitionCosts = 58
[decimal]$nineMonths2026AcquisitionCosts = 2
[decimal]$nineMonths2025AcquisitionCosts = 47
[decimal]$ttmAcquisitionCosts = $fyAcquisitionCosts + $nineMonths2026AcquisitionCosts - $nineMonths2025AcquisitionCosts
Write-Output "`nNONRECURRING ACQUISITION COSTS"
Write-Output ("TTM: {0} + {1} - {2} = {3}" -f $fyAcquisitionCosts,$nineMonths2026AcquisitionCosts,$nineMonths2025AcquisitionCosts,$ttmAcquisitionCosts)

# Published segment economics for the principal hyperscale competitors. These are
# not like-for-like with CoreWeave: Google Cloud includes Workspace; Microsoft
# Intelligent Cloud includes server products; AWS is the closest disclosed segment.
$rivals = [ordered]@{
    AWS2025 = [ordered]@{Revenue=[decimal]128725; OperatingIncome=[decimal]45606}
    GoogleCloud2025 = [ordered]@{Revenue=[decimal]58705; OperatingIncome=[decimal]13910}
    MicrosoftIntelligentCloudFY2026 = [ordered]@{Revenue=[decimal]137791; OperatingIncome=[decimal]56972}
}
Write-Output "`nRIVAL DISCLOSED SEGMENT ECONOMICS"
foreach ($rival in $rivals.Keys) {
    [decimal]$margin = ($rivals[$rival].OperatingIncome / $rivals[$rival].Revenue) * 100
    Write-Output ("{0}: operating income {1:N0} / revenue {2:N0} = {3:N2}%" -f $rival,$rivals[$rival].OperatingIncome,$rivals[$rival].Revenue,$margin)
}

# This is only a bridge from reported inputs, not normalized owner cash flow:
# other reinvestment is incomplete and non-cash equipment additions are excluded.
[decimal]$preOtherReinvestmentOwnerCashBridge = $ttm.NetIncomeAttributableCommonDiluted + $ttm.DepreciationAndAmortization - $ttm.CashCapitalExpenditures - $ttmWorkingCapitalInvestment + $ttmNetBorrowing
Write-Output "`nUNNORMALIZED OWNER-CASH BRIDGE BEFORE OTHER REINVESTMENT"
Write-Output ("{0} + {1} - {2} - ({3}) + {4} = {5}" -f $ttm.NetIncomeAttributableCommonDiluted,$ttm.DepreciationAndAmortization,$ttm.CashCapitalExpenditures,$ttmWorkingCapitalInvestment,$ttmNetBorrowing,$preOtherReinvestmentOwnerCashBridge)
