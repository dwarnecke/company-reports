# Tesla research-stage calculations. Monetary inputs are USD millions unless stated.
# Primary inputs: Tesla 2021-2025 Forms 10-K and Q3 2026 Form 10-Q.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [decimal]100 * $Numerator / $Denominator
}

function Line([string]$Name, [decimal]$FY25, [decimal]$YTD26, [decimal]$YTD25) {
    $ttm = $FY25 + $YTD26 - $YTD25
    [pscustomobject]@{ Line=$Name; FY2025=$FY25; YTD2026=$YTD26; YTD2025=$YTD25; TTM=$ttm }
}

Write-Output 'Known decimal arithmetic check: 10 / 4'
[decimal]$knownA = 10
[decimal]$knownB = 4
Write-Output ($knownA / $knownB)

# Cash-flow working-capital investment is the negative of the sum of the six
# operating-asset/liability reconciliation lines. A negative investment is a release/source.
$wcSourceFY25 = [decimal](-261 - 630 - 25 - 3181 + 4376 + 363)
$wcSourceYTD26 = [decimal](-188 - 1976 + 300 - 2846 + 7332 + 1746)
$wcSourceYTD25 = [decimal](-306 - 416 + 54 - 2280 + 2979 + 825)

$baseline = @(
    Line 'Revenue' 94827 78669 69926
    Line 'Net income attributable to common stockholders' 3794 2378 2954
    Line 'Depreciation, amortization and impairment' 6148 5061 4505
    Line 'Capital expenditures' 8527 13014 6134
    Line 'Working-capital investment' (-$wcSourceFY25) (-$wcSourceYTD26) (-$wcSourceYTD25)
    Line 'Stock-based compensation expense' 2825 3346 1871
    Line 'Debt proceeds' 5586 5834 4232
    Line 'Debt repayments' 5546 4954 4798
)

Write-Output "`nBaseline bridge (USD millions)"
$baseline | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
Write-Output "Working-capital cash source: FY25=$wcSourceFY25; YTD26=$wcSourceYTD26; YTD25=$wcSourceYTD25; TTM=$($wcSourceFY25 + $wcSourceYTD26 - $wcSourceYTD25)"
Write-Output "TTM net borrowing=$((5586-5546)+(5834-4954)-(4232-4798))"

# The cash capex line excludes finance-lease assets. For an owner-cash bridge,
# include the TTM finance-lease asset addition in capex and in borrowing, and
# include TTM finance-lease principal repayments. This leaves only the $82m
# principal repayment as the incremental cash effect versus reported cash capex.
[decimal]$financeLeaseAssetAdditionsTTM = 0 + 98 - 0
[decimal]$financeLeasePrincipalRepaymentsTTM = 104 + 63 - 85
[decimal]$reportedDebtNetBorrowingTTM = (5586 - 5546) + (5834 - 4954) - (4232 - 4798)
[decimal]$ownerCapexTTM = 15407 + $financeLeaseAssetAdditionsTTM
[decimal]$ownerNetBorrowingTTM = $reportedDebtNetBorrowingTTM + $financeLeaseAssetAdditionsTTM - $financeLeasePrincipalRepaymentsTTM
[decimal]$ownerCashFlowBeforeOtherReinvestmentTTM = 3218 + 6704 - $ownerCapexTTM - (-4154) + $ownerNetBorrowingTTM
Write-Output "Owner-cash bridge: NI=3218 + D&A=6704 - capex incl. finance-lease assets=$ownerCapexTTM - WC investment=-4154 + net borrowing incl. finance leases=$ownerNetBorrowingTTM = $ownerCashFlowBeforeOtherReinvestmentTTM"

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]53823; GrossProfit=[decimal]13606; OperatingIncome=[decimal]6523; NetIncome=[decimal]5519; DA=[decimal]2911; Capex=[decimal]6482; WCInvestment=[decimal]-667; SBC=[decimal]2121; AutoServicesRevenue=[decimal]51034; AutoServicesGP=[decimal]13735; EnergyRevenue=[decimal]2789; EnergyGP=[decimal]-129}
    [pscustomobject]@{Year=2022; Revenue=[decimal]81462; GrossProfit=[decimal]20853; OperatingIncome=[decimal]13656; NetIncome=[decimal]12556; DA=[decimal]3747; Capex=[decimal]7158; WCInvestment=[decimal]3712; SBC=[decimal]1560; AutoServicesRevenue=[decimal]77553; AutoServicesGP=[decimal]20565; EnergyRevenue=[decimal]3909; EnergyGP=[decimal]288}
    [pscustomobject]@{Year=2023; Revenue=[decimal]96773; GrossProfit=[decimal]17660; OperatingIncome=[decimal]8891; NetIncome=[decimal]14997; DA=[decimal]4667; Capex=[decimal]8899; WCInvestment=[decimal]2248; SBC=[decimal]1812; AutoServicesRevenue=[decimal]90738; AutoServicesGP=[decimal]16519; EnergyRevenue=[decimal]6035; EnergyGP=[decimal]1141}
    [pscustomobject]@{Year=2024; Revenue=[decimal]97690; GrossProfit=[decimal]17450; OperatingIncome=[decimal]7076; NetIncome=[decimal]7091; DA=[decimal]5368; Capex=[decimal]11342; WCInvestment=[decimal]-81; SBC=[decimal]1999; AutoServicesRevenue=[decimal]87604; AutoServicesGP=[decimal]14810; EnergyRevenue=[decimal]10086; EnergyGP=[decimal]2640}
    [pscustomobject]@{Year=2025; Revenue=[decimal]94827; GrossProfit=[decimal]17094; OperatingIncome=[decimal]4355; NetIncome=[decimal]3794; DA=[decimal]6148; Capex=[decimal]8527; WCInvestment=[decimal]-642; SBC=[decimal]2825; AutoServicesRevenue=[decimal]82056; AutoServicesGP=[decimal]13292; EnergyRevenue=[decimal]12771; EnergyGP=[decimal]3802}
)

Write-Output "`nFive-year ratios (% of revenue unless segment margin)"
$history | ForEach-Object {
    [pscustomobject]@{
        Year=$_.Year
        GrossMargin=[math]::Round([double](Pct $_.GrossProfit $_.Revenue),2)
        OperatingMargin=[math]::Round([double](Pct $_.OperatingIncome $_.Revenue),2)
        NetMargin=[math]::Round([double](Pct $_.NetIncome $_.Revenue),2)
        CapexRatio=[math]::Round([double](Pct $_.Capex $_.Revenue),2)
        DARatio=[math]::Round([double](Pct $_.DA $_.Revenue),2)
        WCInvestmentRatio=[math]::Round([double](Pct $_.WCInvestment $_.Revenue),2)
        SBCRatio=[math]::Round([double](Pct $_.SBC $_.Revenue),2)
        AutoServicesMargin=[math]::Round([double](Pct $_.AutoServicesGP $_.AutoServicesRevenue),2)
        EnergyMargin=[math]::Round([double](Pct $_.EnergyGP $_.EnergyRevenue),2)
    }
} | Format-Table -AutoSize | Out-String -Width 200 | Write-Output

# TTM segment bridge.
$ttmRevenue = [decimal](94827 + 78669 - 69926)
$ttmGrossProfit = [decimal](17094 + 14965 - 12085)
$ttmOperatingIncome = [decimal](4355 + 2057 - 2946)
$ttmAutoServicesRevenue = [decimal](82056 + 70241 - 60992)
$ttmAutoServicesGP = [decimal](13292 + 12419 - 9381)
$ttmEnergyRevenue = [decimal](12771 + 8428 - 8934)
$ttmEnergyGP = [decimal](3802 + 2546 - 2704)
Write-Output "`nTTM margins"
[pscustomobject]@{
    Revenue=$ttmRevenue
    GrossProfit=$ttmGrossProfit
    GrossMarginPct=[math]::Round([double](Pct $ttmGrossProfit $ttmRevenue),2)
    OperatingIncome=$ttmOperatingIncome
    OperatingMarginPct=[math]::Round([double](Pct $ttmOperatingIncome $ttmRevenue),2)
    AutoServicesMarginPct=[math]::Round([double](Pct $ttmAutoServicesGP $ttmAutoServicesRevenue),2)
    EnergyMarginPct=[math]::Round([double](Pct $ttmEnergyGP $ttmEnergyRevenue),2)
} | Format-List | Out-String | Write-Output

# Approximate unit economics. Delivery counts include leased vehicles, so vehicle
# sales revenue/cost per delivery is an analytical proxy rather than an accounting unit measure.
[decimal]$deliveries2025 = 1636129
[decimal]$deliveriesTTM = 418227 + 358023 + 480126 + 486532
[decimal]$autoSalesRevenue2025 = 65821
[decimal]$autoSalesCost2025 = 56267
[decimal]$autoSalesRevenueTTM = 65821 + 55573 - 49071
[decimal]$autoSalesCostTTM = 56267 + 46052 - 42393
[decimal]$autoTariffRefund = 260
[decimal]$storage2025GWh = 46.7
[decimal]$storageTTMGWh = 14.2 + 36.0
[decimal]$energyTariffRevenueRefund = 339
[decimal]$energyTariffCostRefund = 526

Write-Output "`nApproximate vehicle unit economics (USD per delivery)"
@(
    [pscustomobject]@{Period='2025'; Deliveries=$deliveries2025; RevenuePerDelivery=$autoSalesRevenue2025*1000000/$deliveries2025; CostPerDelivery=$autoSalesCost2025*1000000/$deliveries2025; GrossProfitPerDelivery=($autoSalesRevenue2025-$autoSalesCost2025)*1000000/$deliveries2025; GrossMarginPct=Pct ($autoSalesRevenue2025-$autoSalesCost2025) $autoSalesRevenue2025}
    [pscustomobject]@{Period='TTM reported'; Deliveries=$deliveriesTTM; RevenuePerDelivery=$autoSalesRevenueTTM*1000000/$deliveriesTTM; CostPerDelivery=$autoSalesCostTTM*1000000/$deliveriesTTM; GrossProfitPerDelivery=($autoSalesRevenueTTM-$autoSalesCostTTM)*1000000/$deliveriesTTM; GrossMarginPct=Pct ($autoSalesRevenueTTM-$autoSalesCostTTM) $autoSalesRevenueTTM}
    [pscustomobject]@{Period='TTM refund-neutral'; Deliveries=$deliveriesTTM; RevenuePerDelivery=$autoSalesRevenueTTM*1000000/$deliveriesTTM; CostPerDelivery=($autoSalesCostTTM+$autoTariffRefund)*1000000/$deliveriesTTM; GrossProfitPerDelivery=($autoSalesRevenueTTM-$autoSalesCostTTM-$autoTariffRefund)*1000000/$deliveriesTTM; GrossMarginPct=Pct ($autoSalesRevenueTTM-$autoSalesCostTTM-$autoTariffRefund) $autoSalesRevenueTTM}
) | ForEach-Object {
    $_.RevenuePerDelivery=[math]::Round([double]$_.RevenuePerDelivery,0)
    $_.CostPerDelivery=[math]::Round([double]$_.CostPerDelivery,0)
    $_.GrossProfitPerDelivery=[math]::Round([double]$_.GrossProfitPerDelivery,0)
    $_.GrossMarginPct=[math]::Round([double]$_.GrossMarginPct,2)
    $_
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output "`nEnergy unit economics (USD millions per GWh)"
@(
    [pscustomobject]@{Period='2025'; GWh=$storage2025GWh; Revenue=$history[4].EnergyRevenue; Cost=$history[4].EnergyRevenue-$history[4].EnergyGP}
    [pscustomobject]@{Period='TTM reported'; GWh=$storageTTMGWh; Revenue=$ttmEnergyRevenue; Cost=$ttmEnergyRevenue-$ttmEnergyGP}
    [pscustomobject]@{Period='TTM refund-neutral'; GWh=$storageTTMGWh; Revenue=$ttmEnergyRevenue+$energyTariffRevenueRefund; Cost=($ttmEnergyRevenue-$ttmEnergyGP)+$energyTariffCostRefund}
) | ForEach-Object {
    $gp = $_.Revenue - $_.Cost
    [pscustomobject]@{
        Period=$_.Period; GWh=$_.GWh
        RevenuePerGWh=[math]::Round([double]($_.Revenue/$_.GWh),2)
        CostPerGWh=[math]::Round([double]($_.Cost/$_.GWh),2)
        GrossProfitPerGWh=[math]::Round([double]($gp/$_.GWh),2)
        GrossMarginPct=[math]::Round([double](Pct $gp $_.Revenue),2)
    }
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

# Balance-sheet and share-count judgments.
[decimal]$cash = 17853
[decimal]$shortTermInvestments = 27594
[decimal]$restrictedShortTermInvestments = 231
[decimal]$minimumOperatingLiquidity = 15000
[decimal]$excessLiquidAssets = $cash + $shortTermInvestments - $restrictedShortTermInvestments - $minimumOperatingLiquidity
[decimal]$coverShares = 3952757946
[decimal]$antiDilutiveAwards = 17000000
[decimal]$valuationShares = $coverShares + $antiDilutiveAwards

Write-Output "`nBalance sheet and share-count calculations"
[pscustomobject]@{
    Cash=$cash
    ShortTermInvestments=$shortTermInvestments
    LessRestrictedInvestments=$restrictedShortTermInvestments
    LessMinimumOperatingLiquidity=$minimumOperatingLiquidity
    ExcessLiquidAssets=$excessLiquidAssets
    CoverShares=$coverShares
    PlusAntiDilutiveAwards=$antiDilutiveAwards
    ValuationShares=$valuationShares
} | Format-List | Out-String | Write-Output

Write-Output "Five-year capex total=$((($history | Measure-Object -Property Capex -Sum).Sum))"
Write-Output "Five-year R&D total=$((2593+3075+3969+4540+6411))"

Write-Output "`nSelected competitor and related-party comparisons"
[pscustomobject]@{
    BYD2025GrossMarginPct=[math]::Round([double](Pct 142659.797 803964.958),2)
    BYD2025NetMarginPct=[math]::Round([double](Pct 32619.022 803964.958),2)
    Volkswagen2025OperatingMarginPct=[math]::Round([double](Pct 8.9 321.9),2)
    Tesla2025OperatingMarginPct=[math]::Round([double](Pct 4355 94827),2)
    SpaceXShareOfNineMonthEnergyRevenuePct=[math]::Round([double](Pct 626 8428),2)
} | Format-List | Out-String | Write-Output
