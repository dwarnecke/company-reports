$ErrorActionPreference = 'Stop'

# Reproducibility check for decimal arithmetic.
$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4) { throw 'Decimal arithmetic check failed.' }

# All monetary inputs are USD millions unless stated otherwise.
# Fiscal-year inputs come from Moderna's filed consolidated statements of operations
# and cash flows. Working-capital investment is the negative of the sum of the
# operating-asset and operating-liability change lines in the cash-flow statement.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]18471; OperatingIncome=[decimal]13296; NetIncome=[decimal]12202; DA=[decimal]232; Capex=[decimal]284; SBC=[decimal]142; WorkingCapitalCashEffect=[decimal]1308 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]19263; OperatingIncome=[decimal]9420;  NetIncome=[decimal]8362;  DA=[decimal]348; Capex=[decimal]400; SBC=[decimal]226; WorkingCapitalCashEffect=[decimal]-3455 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6848;  OperatingIncome=[decimal]-4239; NetIncome=[decimal]-4714; DA=[decimal]621; Capex=[decimal]707; SBC=[decimal]305; WorkingCapitalCashEffect=[decimal]689 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]3236;  OperatingIncome=[decimal]-3945; NetIncome=[decimal]-3561; DA=[decimal]189; Capex=[decimal]1051;SBC=[decimal]429; WorkingCapitalCashEffect=[decimal]-78 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]1944;  OperatingIncome=[decimal]-3074; NetIncome=[decimal]-2822; DA=[decimal]215; Capex=[decimal]192; SBC=[decimal]483; WorkingCapitalCashEffect=[decimal]233 }
)

# Recalculate the cash-flow-statement working-capital subtotals from their filed lines.
$wc2021 = -1784-489-1394-58+204+989+2824+876+17+123
$wc2022 = 1790-1699+492+21+240+612-4157-828-14+88
$wc2023 = 493+1802+747-605+13-340-2060+551+88
$wc2024 = 534+145+83-53-69-385-439+28+78
$wc2025 = 156+153-34+38-92-2+41-21-6
$wc9m2026 = -1184-28-159+31-32+35+160-23-79
$wc9m2025 = -703-84-213+28-114-196+108-15-137

if ($wc2021 -ne 1308 -or $wc2022 -ne -3455 -or $wc2023 -ne 689 -or $wc2024 -ne -78 -or $wc2025 -ne 233 -or $wc9m2026 -ne -1279 -or $wc9m2025 -ne -1326) {
    throw 'Working-capital subtotal check failed.'
}

Write-Output 'FIVE-YEAR HISTORY AND RATIOS'
$history | ForEach-Object {
    $wcInvestment = -$_.WorkingCapitalCashEffect
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        OperatingMarginPct = [math]::Round([double](100 * $_.OperatingIncome / $_.Revenue), 1)
        NetMarginPct = [math]::Round([double](100 * $_.NetIncome / $_.Revenue), 1)
        DAPctRevenue = [math]::Round([double](100 * $_.DA / $_.Revenue), 1)
        CapexPctRevenue = [math]::Round([double](100 * $_.Capex / $_.Revenue), 1)
        WCInvestment = $wcInvestment
        WCInvestmentPctRevenue = [math]::Round([double](100 * $wcInvestment / $_.Revenue), 1)
        SBCPctRevenue = [math]::Round([double](100 * $_.SBC / $_.Revenue), 1)
    }
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

# TTM = FY2025 + nine months ended September 30, 2026 - nine months ended September 30, 2025.
$fy = [ordered]@{ Revenue=[decimal]1944; NetIncome=[decimal]-2822; DA=[decimal]215; Capex=[decimal]192; SBC=[decimal]483; WCInvestment=[decimal]-233; Intangibles=[decimal]10 }
$cy = [ordered]@{ Revenue=[decimal]1847; NetIncome=[decimal]-1963; DA=[decimal]190; Capex=[decimal]146; SBC=[decimal]351; WCInvestment=[decimal]1279; Intangibles=[decimal]74 }
$py = [ordered]@{ Revenue=[decimal]1266; NetIncome=[decimal]-1996; DA=[decimal]148; Capex=[decimal]153; SBC=[decimal]370; WCInvestment=[decimal]1326; Intangibles=[decimal]10 }

Write-Output 'TTM BRIDGE'
$ttm = [ordered]@{}
$ttmRows = @()
foreach ($line in $fy.Keys) {
    $ttm[$line] = $fy[$line] + $cy[$line] - $py[$line]
    $ttmRows += [pscustomobject]@{ Line=$line; FY2025=$fy[$line]; NineMonths2026=$cy[$line]; NineMonths2025=$py[$line]; TTM=$ttm[$line] }
}
$ttmRows | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

$netBorrowing = [decimal]3600
$ownerCashBeforeBorrowing = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttm.Intangibles
$ownerCashAfterBorrowing = $ownerCashBeforeBorrowing + $netBorrowing
Write-Output ('Owner cash before net borrowing = {0}' -f $ownerCashBeforeBorrowing)
Write-Output ('Net borrowing = {0}' -f $netBorrowing)
Write-Output ('Owner cash after net borrowing = {0}' -f $ownerCashAfterBorrowing)

# Derived ranges from management's November 2026 full-year guidance.
$revenueGuideLow = [decimal]1944 * ([decimal]1 + [decimal]0.15)
$revenueGuideHigh = [decimal]1944 * ([decimal]1 + [decimal]0.25)
$impliedQ4RevenueLow = $revenueGuideLow - [decimal]1847
$impliedQ4RevenueHigh = $revenueGuideHigh - [decimal]1847
Write-Output '2026 REVENUE GUIDANCE DERIVATION'
[pscustomobject]@{
    FY2025Revenue=$fy.Revenue
    GrowthLowPct=15
    GrowthHighPct=25
    FY2026RevenueLow=$revenueGuideLow
    FY2026RevenueHigh=$revenueGuideHigh
    ImpliedQ4RevenueLow=$impliedQ4RevenueLow
    ImpliedQ4RevenueHigh=$impliedQ4RevenueHigh
} | Format-List | Out-String | Write-Output

# TTM product economics and reported operating margin.
$productRevenue = [decimal]1818 + [decimal]1719 - [decimal]1172
$grossProductSales = [decimal]3304 + [decimal]3069 - [decimal]2251
$salesProvisions = [decimal]1486 + [decimal]1350 - [decimal]1079
$costOfSales = [decimal]868 + [decimal]1366 - [decimal]416
$arbutusSettlementExpense = [decimal]890
$costExSettlement = $costOfSales - $arbutusSettlementExpense
$operatingLoss = [decimal]-3074 + [decimal]-2073 - [decimal]-2217
$inventoryWriteDown = [decimal]291 + [decimal]133 - [decimal]147
$unutilizedCapacityAndWindDown = [decimal]93 + [decimal]54 - [decimal]50
$firmPurchaseLosses = [decimal]24 + [decimal]0 - [decimal]24
$costExIdentifiedCharges = $costOfSales - $arbutusSettlementExpense - $inventoryWriteDown - $unutilizedCapacityAndWindDown - $firmPurchaseLosses
Write-Output 'TTM PRODUCT ECONOMICS'
[pscustomobject]@{
    GrossProductSales=$grossProductSales
    SalesProvisions=$salesProvisions
    NetProductSales=$productRevenue
    GrossToNetLeakagePct=[math]::Round([double](100*$salesProvisions/$grossProductSales),1)
    ReportedCostOfSales=$costOfSales
    ReportedProductGrossMarginPct=[math]::Round([double](100*($productRevenue-$costOfSales)/$productRevenue),1)
    SettlementExpense=$arbutusSettlementExpense
    CostOfSalesExSettlement=$costExSettlement
    ProductGrossMarginExSettlementPct=[math]::Round([double](100*($productRevenue-$costExSettlement)/$productRevenue),1)
    InventoryWriteDown=$inventoryWriteDown
    UnutilizedCapacityAndWindDown=$unutilizedCapacityAndWindDown
    FirmPurchaseLosses=$firmPurchaseLosses
    CostOfSalesExIdentifiedCharges=$costExIdentifiedCharges
    ProductGrossMarginExIdentifiedChargesPct=[math]::Round([double](100*($productRevenue-$costExIdentifiedCharges)/$productRevenue),1)
    OperatingLoss=$operatingLoss
    OperatingMarginPct=[math]::Round([double](100*$operatingLoss/$ttm.Revenue),1)
} | Format-List | Out-String -Width 160 | Write-Output

# Liquidity and claims at September 30, 2026.
$cashAndInvestments = [decimal]1195 + [decimal]3976 + [decimal]2805
$restrictedCash = [decimal]1
$minimumOperatingBalance = [decimal]2500 # Judgment, not a sourced fact.
$excessAssets = $cashAndInvestments - $restrictedCash - $minimumOperatingBalance
$debtPrincipal = [decimal]600 + [decimal]3000
$netExcessAfterDebt = $excessAssets - $debtPrincipal
Write-Output 'LIQUIDITY JUDGMENT'
[pscustomobject]@{ CashAndInvestments=$cashAndInvestments; RestrictedCash=$restrictedCash; MinimumOperatingBalance=$minimumOperatingBalance; ExcessAssets=$excessAssets; DebtPrincipal=$debtPrincipal; NetExcessAfterDebt=$netExcessAfterDebt } | Format-List | Out-String | Write-Output

# Diluted share-count judgment in millions: latest cover shares plus latest profitable
# quarter's treasury-stock-method equity dilution. The 0% notes remain debt because
# the latest filing says conversion conditions were not met; counting both note
# principal and conversion shares would double-count the claim. Full conversion is
# shown only as a sensitivity.
$coverShares = [decimal]404.620975
$equityDilution = [decimal]24
$convertibleShares = [decimal]3000 / [decimal]210.58
$selectedDilutedShares = $coverShares + $equityDilution
$fullyConvertedShares = $selectedDilutedShares + $convertibleShares
Write-Output 'DILUTED SHARE COUNT JUDGMENT (MILLIONS)'
[pscustomobject]@{ CoverShares=$coverShares; EquityDilution=$equityDilution; SelectedDilutedShares=[math]::Round([double]$selectedDilutedShares,3); ConvertibleSharesSensitivity=[math]::Round([double]$convertibleShares,3); FullyConvertedSensitivity=[math]::Round([double]$fullyConvertedShares,3) } | Format-List | Out-String | Write-Output

# Capital-allocation aggregates, 2021-2025.
$fiveYearRD = [decimal]1991 + [decimal]3295 + [decimal]4845 + [decimal]4543 + [decimal]3132
$fiveYearCapex = ($history | Measure-Object -Property Capex -Sum).Sum
$repurchases = [decimal]857 + [decimal]3329 + [decimal]1153
Write-Output '2021-2025 CAPITAL ALLOCATION'
[pscustomobject]@{ RD=$fiveYearRD; Capex=$fiveYearCapex; ShareRepurchases=$repurchases } | Format-List | Out-String | Write-Output
