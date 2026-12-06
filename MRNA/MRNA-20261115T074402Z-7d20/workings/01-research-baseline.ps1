# Moderna (MRNA) research-stage baseline calculations
# All monetary inputs are USD millions and are transcribed from SEC filings.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic smoke test.
$known = [decimal]1.00 + [decimal]2.00
if ($known -ne [decimal]3.00) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output ("Decimal smoke test: 1.00 + 2.00 = {0:N2}" -f $known)

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]18471; ProductSales=[decimal]17675; CostOfSales=[decimal]2617; OperatingIncome=[decimal]13296; NetIncome=[decimal]12202; DA=[decimal]232; Capex=[decimal]284; SBC=[decimal]142; AR=[decimal]-1784; Prepaids=[decimal]-489; Inventory=[decimal]-1394; AP=[decimal]204; Accrued=[decimal]989; DeferredRevenue=[decimal]2824; OtherLiabilities=[decimal]123 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]19263; ProductSales=[decimal]18435; CostOfSales=[decimal]5416; OperatingIncome=[decimal]9420; NetIncome=[decimal]8362; DA=[decimal]348; Capex=[decimal]400; SBC=[decimal]226; AR=[decimal]1790; Prepaids=[decimal]-1699; Inventory=[decimal]492; AP=[decimal]240; Accrued=[decimal]612; DeferredRevenue=[decimal]-4157; OtherLiabilities=[decimal]88 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6848; ProductSales=[decimal]6671; CostOfSales=[decimal]4693; OperatingIncome=[decimal]-4239; NetIncome=[decimal]-4714; DA=[decimal]621; Capex=[decimal]707; SBC=[decimal]305; AR=[decimal]493; Prepaids=[decimal]1802; Inventory=[decimal]747; AP=[decimal]13; Accrued=[decimal]-340; DeferredRevenue=[decimal]-2060; OtherLiabilities=[decimal]88 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]3236; ProductSales=[decimal]3109; CostOfSales=[decimal]1464; OperatingIncome=[decimal]-3945; NetIncome=[decimal]-3561; DA=[decimal]189; Capex=[decimal]1051; SBC=[decimal]429; AR=[decimal]534; Prepaids=[decimal]145; Inventory=[decimal]83; AP=[decimal]-69; Accrued=[decimal]-385; DeferredRevenue=[decimal]-439; OtherLiabilities=[decimal]78 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]1944; ProductSales=[decimal]1818; CostOfSales=[decimal]868; OperatingIncome=[decimal]-3074; NetIncome=[decimal]-2822; DA=[decimal]215; Capex=[decimal]192; SBC=[decimal]483; AR=[decimal]156; Prepaids=[decimal]153; Inventory=[decimal]-34; AP=[decimal]-92; Accrued=[decimal]-2; DeferredRevenue=[decimal]41; OtherLiabilities=[decimal]-6 }
)

function Get-WCInvestment([object]$row) {
    # Cash-flow statement signs are cash-flow effects. Investment is their negative.
    $cashFlowEffect = $row.AR + $row.Prepaids + $row.Inventory + $row.AP + $row.Accrued + $row.DeferredRevenue + $row.OtherLiabilities
    return -$cashFlowEffect
}

Write-Output "`nFive-year history and ratios:"
foreach ($row in $history) {
    $wcInvestment = Get-WCInvestment $row
    $grossMargin = ($row.Revenue - $row.CostOfSales) / $row.Revenue
    $productGrossMargin = ($row.ProductSales - $row.CostOfSales) / $row.ProductSales
    $operatingMargin = $row.OperatingIncome / $row.Revenue
    $netMargin = $row.NetIncome / $row.Revenue
    [pscustomobject]@{
        Year = $row.Year
        Revenue = $row.Revenue
        GrossMarginPct = [decimal]::Round($grossMargin * 100, 2)
        ProductGrossMarginPct = [decimal]::Round($productGrossMargin * 100, 2)
        OperatingMarginPct = [decimal]::Round($operatingMargin * 100, 2)
        NetMarginPct = [decimal]::Round($netMargin * 100, 2)
        CapexPctRevenue = [decimal]::Round(($row.Capex / $row.Revenue) * 100, 2)
        DAPctRevenue = [decimal]::Round(($row.DA / $row.Revenue) * 100, 2)
        WCInvestment = $wcInvestment
        WCInvestmentPctRevenue = [decimal]::Round(($wcInvestment / $row.Revenue) * 100, 2)
        SBCPctRevenue = [decimal]::Round(($row.SBC / $row.Revenue) * 100, 2)
    } | Format-Table -AutoSize | Out-String | Write-Output
}

$fy2025 = [pscustomobject]@{ Revenue=[decimal]1944; NetIncome=[decimal]-2822; DA=[decimal]215; Capex=[decimal]192; WCInvestment=(Get-WCInvestment $history[4]) }
$ytd2026row = [pscustomobject]@{ AR=[decimal]-1184; Prepaids=[decimal]-28; Inventory=[decimal]-159; AP=[decimal]-32; Accrued=[decimal]35; DeferredRevenue=[decimal]160; OtherLiabilities=[decimal]-79 }
$ytd2025row = [pscustomobject]@{ AR=[decimal]-703; Prepaids=[decimal]-84; Inventory=[decimal]-213; AP=[decimal]-114; Accrued=[decimal]-196; DeferredRevenue=[decimal]108; OtherLiabilities=[decimal]-137 }
$ytd2026 = [pscustomobject]@{ Revenue=[decimal]1847; NetIncome=[decimal]-1963; DA=[decimal]190; Capex=[decimal]146; WCInvestment=(Get-WCInvestment $ytd2026row) }
$ytd2025 = [pscustomobject]@{ Revenue=[decimal]1266; NetIncome=[decimal]-1996; DA=[decimal]148; Capex=[decimal]153; WCInvestment=(Get-WCInvestment $ytd2025row) }

Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025):"
$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncome','DA','Capex','WCInvestment')) {
    $ttm[$line] = $fy2025.$line + $ytd2026.$line - $ytd2025.$line
    [pscustomobject]@{
        Line = $line
        FY2025 = $fy2025.$line
        NineMonths2026 = $ytd2026.$line
        NineMonths2025 = $ytd2025.$line
        TTM = $ttm[$line]
    } | Format-Table -AutoSize | Out-String | Write-Output
}

# Reported TTM cost of sales and normalization of the identified $890m settlement charge.
$ttmCostOfSales = [decimal]868 + [decimal]1366 - [decimal]416
$reportedTtmGrossMargin = ($ttm.Revenue - $ttmCostOfSales) / $ttm.Revenue
$normalizedTtmCostOfSalesSettlementOnly = $ttmCostOfSales - [decimal]890
$normalizedTtmGrossMarginSettlementOnly = ($ttm.Revenue - $normalizedTtmCostOfSalesSettlementOnly) / $ttm.Revenue

Write-Output "`nTTM margin check:"
[pscustomobject]@{
    TTMRevenue = $ttm.Revenue
    TTMCostOfSalesReported = $ttmCostOfSales
    ReportedGrossMarginPct = [decimal]::Round($reportedTtmGrossMargin * 100, 2)
    IdentifiedSettlementCharge = [decimal]890
    CostOfSalesExSettlement = $normalizedTtmCostOfSalesSettlementOnly
    GrossMarginExSettlementPct = [decimal]::Round($normalizedTtmGrossMarginSettlementOnly * 100, 2)
} | Format-List | Out-String | Write-Output

# Cash generation cross-check and owner-cash-flow bridge. New borrowing is shown
# separately because it funds the business but is not operating performance.
$fy2025CFO = [decimal]-1873
$ytd2026CFO = [decimal]-2715
$ytd2025CFO = [decimal]-2803
$ttmCFO = $fy2025CFO + $ytd2026CFO - $ytd2025CFO
$ttmOperatingAndCapexBurn = -($ttmCFO - $ttm.Capex)
$newDebtPrincipal = [decimal]3600
$financeLeaseRepayments = [decimal]18 + [decimal]17 - [decimal]6
$netBorrowing = $newDebtPrincipal - $financeLeaseRepayments
$ownerCashFlowBeforeBorrowing = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment
$ownerCashFlowAfterBorrowing = $ownerCashFlowBeforeBorrowing + $netBorrowing
$settlementOnlyNormalizedBeforeBorrowing = $ownerCashFlowBeforeBorrowing + [decimal]890

Write-Output "`nTTM cash-generation and owner-cash-flow cross-check:"
[pscustomobject]@{
    TTMCFO = $ttmCFO
    TTMCFOlessCapex = $ttmCFO - $ttm.Capex
    OperatingAndCapexBurn = $ttmOperatingAndCapexBurn
    OwnerCashFlowBeforeNetBorrowing = $ownerCashFlowBeforeBorrowing
    NewDebtPrincipal = $newDebtPrincipal
    FinanceLeaseRepayments = $financeLeaseRepayments
    NetBorrowing = $netBorrowing
    OwnerCashFlowAfterNetBorrowing = $ownerCashFlowAfterBorrowing
    SettlementOnlyNormalizedBeforeBorrowing = $settlementOnlyNormalizedBeforeBorrowing
} | Format-List | Out-String | Write-Output

# A narrow FY2025 product-gross-margin normalization removes only separately
# identified inventory write-down and unutilized-capacity/wind-down charges.
$fy2025InventoryWriteDown = [decimal]291
$fy2025UnutilizedAndWindDown = [decimal]93
$fy2025CostOfSalesExIdentifiedCharges = [decimal]868 - $fy2025InventoryWriteDown - $fy2025UnutilizedAndWindDown
$fy2025ProductGrossMarginExIdentifiedCharges = ([decimal]1818 - $fy2025CostOfSalesExIdentifiedCharges) / [decimal]1818
Write-Output "`nFY2025 product margin normalization check:"
[pscustomobject]@{
    ProductSales = [decimal]1818
    ReportedCostOfSales = [decimal]868
    InventoryWriteDown = $fy2025InventoryWriteDown
    UnutilizedAndWindDown = $fy2025UnutilizedAndWindDown
    CostOfSalesExIdentifiedCharges = $fy2025CostOfSalesExIdentifiedCharges
    ProductGrossMarginExIdentifiedChargesPct = [decimal]::Round($fy2025ProductGrossMarginExIdentifiedCharges * 100, 2)
} | Format-List | Out-String | Write-Output

# Capital-allocation and gross-to-net checks used in the company investigation.
$fiveYearRAndD = [decimal]1991 + [decimal]3295 + [decimal]4845 + [decimal]4543 + [decimal]3132
$fiveYearCapex = ($history | ForEach-Object { $_.Capex } | Measure-Object -Sum).Sum
$fiveYearNetIncome = ($history | ForEach-Object { $_.NetIncome } | Measure-Object -Sum).Sum
$repurchases2021To2023 = [decimal]857 + [decimal]3329 + [decimal]1153
$fy2025GrossProductSales = [decimal]3304
$fy2025ProductSalesProvision = [decimal]1486
$fy2025NetProductSales = [decimal]1818

Write-Output "`nCapital allocation and FY2025 gross-to-net checks:"
[pscustomobject]@{
    FiveYearRAndD = $fiveYearRAndD
    FiveYearCapex = $fiveYearCapex
    FiveYearNetIncome = $fiveYearNetIncome
    Repurchases2021To2023 = $repurchases2021To2023
    FY2025GrossProductSales = $fy2025GrossProductSales
    FY2025ProductSalesProvision = $fy2025ProductSalesProvision
    FY2025ProvisionPctGross = [decimal]::Round(($fy2025ProductSalesProvision / $fy2025GrossProductSales) * 100, 2)
    FY2025NetPctGross = [decimal]::Round(($fy2025NetProductSales / $fy2025GrossProductSales) * 100, 2)
} | Format-List | Out-String | Write-Output

# Latest balance-sheet financial assets and debt.
$cashAndInvestments = [decimal]1195 + [decimal]3976 + [decimal]2805
$termLoanPrincipal = [decimal]600
$convertiblePrincipal = [decimal]3000
$totalDebtPrincipal = $termLoanPrincipal + $convertiblePrincipal
$financeLeaseLiability = [decimal]27
$minimumOperatingCash = [decimal]4000  # Research-stage judgment; about two years of current operating/capex burn.
$excessFinancialAssets = $cashAndInvestments - $minimumOperatingCash
$netExcessAssetsAfterDebtAndFinanceLease = $excessFinancialAssets - $totalDebtPrincipal - $financeLeaseLiability

Write-Output "`nBalance-sheet bridge:"
[pscustomobject]@{
    CashAndInvestments = $cashAndInvestments
    MinimumOperatingCashJudgment = $minimumOperatingCash
    ExcessFinancialAssets = $excessFinancialAssets
    DebtPrincipal = $totalDebtPrincipal
    FinanceLeaseLiability = $financeLeaseLiability
    NetExcessAssetsAfterDebtAndFinanceLease = $netExcessAssetsAfterDebtAndFinanceLease
} | Format-List | Out-String | Write-Output

# 2026 revenue guidance translated from growth on 2025 revenue.
$guidanceLow = [decimal]1944 * ([decimal]1 + [decimal]0.15)
$guidanceHigh = [decimal]1944 * ([decimal]1 + [decimal]0.25)
Write-Output "`n2026 revenue guidance translation:"
[pscustomobject]@{
    FY2025Revenue = [decimal]1944
    GrowthLowPct = [decimal]15
    GrowthHighPct = [decimal]25
    RevenueLow = [decimal]::Round($guidanceLow, 1)
    RevenueHigh = [decimal]::Round($guidanceHigh, 1)
} | Format-List | Out-String | Write-Output
