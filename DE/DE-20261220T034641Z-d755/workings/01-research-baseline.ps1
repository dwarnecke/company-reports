$recent = @(
    @{ Year=2024; Revenue=51716; EquipmentSales=44759; SegmentProfit=9039; FinancialProfit=889; CorporateCost=286; CashReceivables=421; CashInventory=788; CashPayables=-1040; EquipmentReceivables=-13; EquipmentInventory=1011; EquipmentPayables=-1429; NetIncome=7100; EquityOpen=21785; EquityClose=22836; EquipmentAssets=19963 },
    @{ Year=2025; Revenue=45684; EquipmentSales=38917; SegmentProfit=6020; FinancialProfit=1114; CorporateCost=233; CashReceivables=1084; CashInventory=-275; CashPayables=-251; EquipmentReceivables=-91; EquipmentInventory=-138; EquipmentPayables=-617; NetIncome=5027; EquityOpen=22836; EquityClose=25950; EquipmentAssets=20566 },
    @{ Year=2026; Revenue=47704; EquipmentSales=41292; SegmentProfit=6151; FinancialProfit=1129; CorporateCost=241; CashReceivables=-389; CashInventory=-362; CashPayables=85; EquipmentReceivables=-375; EquipmentInventory=-223; EquipmentPayables=216; NetIncome=4860; EquityOpen=25950; EquityClose=28248; EquipmentAssets=21374 }
)
$latestBasicShares = 269615382
$annualDilutionMillions = 0.8
$equipmentInterest = 388
$financialInterest = 2650
$groupInterest = 2849
$groupPretax = 6397
$financialPretax = 1107
$financialEquityOpen = 7069
$financialEquityClose = 7077
$financialNetIncome = 885
$groupCash = 7211
$groupSecurities = 1324
$unusedCredit = 6500
$nextYearBorrowings = 18100
$equipmentCash = 5180
$equipmentSecurities = 153
$equipmentDebt = @(475, 1, 8840)
$groupEquity = 28255
$groupAccumulatedOci = -3327
$financialDebt = @(14627, 5502, 31772)
$financialNetReceivables = @(43451, 5667)
$financialNetLeases = 7441
$leasePurchases = @(3162, 2868, 2684)
$leaseProceeds = @(1929, 1917, 1977)
$loanPurchases = @(28816, 26340, 25989)
$loanCollections = @(25162, 26480, 26216)
$new2023Equipment = 55565
$new2023Ag = 40770
$new2026Ag = 27421
$new2023Ppa = 26790
$new2026Ppa = 15682
$latest = $recent[-1]

$recent | ForEach-Object {
    $equipmentProfit = $_.SegmentProfit - $_.FinancialProfit
    [pscustomobject]@{
        Year = $_.Year
        OperatingProfitProxy = $_.SegmentProfit - $_.CorporateCost
        WorkingCapitalInvestment = -($_.CashReceivables + $_.CashInventory + $_.CashPayables)
        EquipmentWorkingCapitalInvestment = -($_.EquipmentReceivables + $_.EquipmentInventory + $_.EquipmentPayables)
        EquipmentOperatingProfit = $equipmentProfit
        EquipmentMarginPct = [math]::Round(100 * $equipmentProfit / $_.EquipmentSales, 2)
        EquipmentSegmentProfitToClosingAssetsPct = [math]::Round(100 * $equipmentProfit / $_.EquipmentAssets, 2)
        GroupROEPct = [math]::Round(200 * $_.NetIncome / ($_.EquityOpen + $_.EquityClose), 2)
    }
} | Format-Table -AutoSize

[pscustomobject]@{
    EstimatedPointInTimeDilutedSharesMillions = $latestBasicShares / 1e6 + $annualDilutionMillions
    EquipmentCoverageAfterCorporateCost = [math]::Round(($latest.SegmentProfit - $latest.FinancialProfit - $latest.CorporateCost) / $equipmentInterest, 2)
    FinancialCoverageProxy = [math]::Round(1 + $financialPretax / $financialInterest, 2)
    GroupCoverageProxy = [math]::Round(1 + $groupPretax / $groupInterest, 2)
    FinancialROEPct = [math]::Round(200 * $financialNetIncome / ($financialEquityOpen + $financialEquityClose), 2)
    EquipmentDebt = ($equipmentDebt | Measure-Object -Sum).Sum
    EquipmentCovenantDebtToCapitalPct = [math]::Round(100 * ($equipmentDebt | Measure-Object -Sum).Sum / (($equipmentDebt | Measure-Object -Sum).Sum + $groupEquity - $groupAccumulatedOci), 2)
    EquipmentNetDebtBeforeIntercompanyAdjustment = ($equipmentDebt | Measure-Object -Sum).Sum - $equipmentCash - $equipmentSecurities
    FinancialDebt = ($financialDebt | Measure-Object -Sum).Sum
    GroupDebt = (($equipmentDebt + $financialDebt) | Measure-Object -Sum).Sum
    FinancialNetReceivablesAndLeases = ($financialNetReceivables | Measure-Object -Sum).Sum + $financialNetLeases
    GroupCashSecuritiesAndUnusedCredit = $groupCash + $groupSecurities + $unusedCredit
    UncoveredNextYearBorrowingsBeforeOperatingCollections = $nextYearBorrowings - $groupCash - $groupSecurities - $unusedCredit
    Post2023EquipmentSalesDeclinePct = [math]::Round(100 * (1 - $latest.EquipmentSales / $new2023Equipment), 2)
    Post2023AgricultureSalesDeclinePct = [math]::Round(100 * (1 - $new2026Ag / $new2023Ag), 2)
    Post2023PpaSalesDeclinePct = [math]::Round(100 * (1 - $new2026Ppa / $new2023Ppa), 2)
} | Format-List

for ($i = 0; $i -lt $recent.Count; $i++) {
    [pscustomobject]@{
        Year = $recent[$i].Year
        NetOperatingLeasePurchases = $leasePurchases[$i] - $leaseProceeds[$i]
        NetLoanPurchases = $loanPurchases[$i] - $loanCollections[$i]
    }
}
