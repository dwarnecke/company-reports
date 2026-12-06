# TSLA research-stage reproducible calculations
# Units: USD millions except shares (millions), deliveries (units), GWh, and per-unit figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test: 100 * 1.10 * 1.10 = 121.00
[decimal]$testFactor = 1
1..2 | ForEach-Object { $testFactor = $testFactor * [decimal]1.10 }
[decimal]$testResult = [decimal]100 * $testFactor
if ($testResult -ne [decimal]121) { throw "Decimal arithmetic test failed: $testResult" }

# Five-year history, sourced from Tesla 2025 and 2023 Forms 10-K and audited updates.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]53823; GrossProfit=[decimal]13606; OperatingIncome=[decimal]6523; CommonNI=[decimal]5519; DA=[decimal]2911; Capex=[decimal]6514; SBC=[decimal]2121; AutoRevenue=[decimal]51034; AutoGrossProfit=[decimal]13735; EnergyRevenue=[decimal]2789; EnergyGrossProfit=[decimal]-129; Deliveries=[decimal]936222; LeaseDeliveries=[decimal]60912; StorageGWh=[decimal]4.0; AR=[decimal]-130; Inventory=[decimal]-1709; OperatingLeaseVehicles=[decimal]-2114; PrepaidOther=[decimal]-1540; APAccrued=[decimal]5367; DeferredRevenue=[decimal]793 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]81462; GrossProfit=[decimal]20853; OperatingIncome=[decimal]13656; CommonNI=[decimal]12556; DA=[decimal]3747; Capex=[decimal]7163; SBC=[decimal]1560; AutoRevenue=[decimal]77553; AutoGrossProfit=[decimal]20565; EnergyRevenue=[decimal]3909; EnergyGrossProfit=[decimal]288; Deliveries=[decimal]1313851; LeaseDeliveries=[decimal]47582; StorageGWh=[decimal]6.5; AR=[decimal]-1124; Inventory=[decimal]-6465; OperatingLeaseVehicles=[decimal]-1570; PrepaidOther=[decimal]-3713; APAccrued=[decimal]8029; DeferredRevenue=[decimal]1131 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]96773; GrossProfit=[decimal]17660; OperatingIncome=[decimal]8891; CommonNI=[decimal]14997; DA=[decimal]4667; Capex=[decimal]8899; SBC=[decimal]1812; AutoRevenue=[decimal]90738; AutoGrossProfit=[decimal]16519; EnergyRevenue=[decimal]6035; EnergyGrossProfit=[decimal]1141; Deliveries=[decimal]1808581; LeaseDeliveries=[decimal]72226; StorageGWh=[decimal]14.7; AR=[decimal]-586; Inventory=[decimal]-1195; OperatingLeaseVehicles=[decimal]-1952; PrepaidOther=[decimal]-2652; APAccrued=[decimal]2605; DeferredRevenue=[decimal]1532 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]97690; GrossProfit=[decimal]17450; OperatingIncome=[decimal]7076; CommonNI=[decimal]7091; DA=[decimal]5368; Capex=[decimal]11342; SBC=[decimal]1999; AutoRevenue=[decimal]87604; AutoGrossProfit=[decimal]14810; EnergyRevenue=[decimal]10086; EnergyGrossProfit=[decimal]2640; Deliveries=[decimal]1789226; LeaseDeliveries=[decimal]60003; StorageGWh=[decimal]31.4; AR=[decimal]-1083; Inventory=[decimal]937; OperatingLeaseVehicles=[decimal]-590; PrepaidOther=[decimal]-3273; APAccrued=[decimal]3588; DeferredRevenue=[decimal]502 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]94827; GrossProfit=[decimal]17094; OperatingIncome=[decimal]4355; CommonNI=[decimal]3794; DA=[decimal]6148; Capex=[decimal]8527; SBC=[decimal]2825; AutoRevenue=[decimal]82056; AutoGrossProfit=[decimal]13292; EnergyRevenue=[decimal]12771; EnergyGrossProfit=[decimal]3802; Deliveries=[decimal]1636129; LeaseDeliveries=[decimal]41617; StorageGWh=[decimal]46.7; AR=[decimal]-261; Inventory=[decimal]-630; OperatingLeaseVehicles=[decimal]-25; PrepaidOther=[decimal]-3181; APAccrued=[decimal]4376; DeferredRevenue=[decimal]363 }
)

# Automotive-sales proxy inputs. Revenue/cost exclude regulatory credits and leasing.
$autoSales = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]44125; Cost=[decimal]32415; CashDeliveries=[decimal](936222-60912) },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]67210; Cost=[decimal]49599; CashDeliveries=[decimal](1313851-47582) },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]78509; Cost=[decimal]65121; CashDeliveries=[decimal](1808581-72226) },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]72480; Cost=[decimal]61870; CashDeliveries=[decimal](1789226-60003) },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]65821; Cost=[decimal]56267; CashDeliveries=[decimal](1636129-41617) }
)

# TTM bridge: FY2025 + 9M2026 - 9M2025.
$fy = [ordered]@{ Revenue=[decimal]94827; CommonNI=[decimal]3794; DA=[decimal]6148; Capex=[decimal]8527; SBC=[decimal]2825; AR=[decimal]-261; Inventory=[decimal]-630; OperatingLeaseVehicles=[decimal]-25; PrepaidOther=[decimal]-3181; APAccrued=[decimal]4376; DeferredRevenue=[decimal]363; DebtIssued=[decimal]5586; DebtRepaid=[decimal]5546 }
$cy = [ordered]@{ Revenue=[decimal]78669; CommonNI=[decimal]2378; DA=[decimal]5061; Capex=[decimal]13014; SBC=[decimal]3346; AR=[decimal]-188; Inventory=[decimal]-1976; OperatingLeaseVehicles=[decimal]300; PrepaidOther=[decimal]-2846; APAccrued=[decimal]7332; DeferredRevenue=[decimal]1746; DebtIssued=[decimal]5834; DebtRepaid=[decimal]4954 }
$py = [ordered]@{ Revenue=[decimal]69926; CommonNI=[decimal]2954; DA=[decimal]4505; Capex=[decimal]6134; SBC=[decimal]1871; AR=[decimal]-306; Inventory=[decimal]-416; OperatingLeaseVehicles=[decimal]54; PrepaidOther=[decimal]-2280; APAccrued=[decimal]2979; DeferredRevenue=[decimal]825; DebtIssued=[decimal]4232; DebtRepaid=[decimal]4798 }

function Get-WCCashEffect($p) {
    return [decimal]($p.AR + $p.Inventory + $p.OperatingLeaseVehicles + $p.PrepaidOther + $p.APAccrued + $p.DeferredRevenue)
}

$ttm = [ordered]@{}
foreach ($key in @('Revenue','CommonNI','DA','Capex','SBC')) { $ttm[$key] = [decimal]($fy[$key] + $cy[$key] - $py[$key]) }
[decimal]$fyWCCash = Get-WCCashEffect ([pscustomobject]$fy)
[decimal]$cyWCCash = Get-WCCashEffect ([pscustomobject]$cy)
[decimal]$pyWCCash = Get-WCCashEffect ([pscustomobject]$py)
[decimal]$ttmWCCash = $fyWCCash + $cyWCCash - $pyWCCash
[decimal]$fyNetBorrowing = $fy.DebtIssued - $fy.DebtRepaid
[decimal]$cyNetBorrowing = $cy.DebtIssued - $cy.DebtRepaid
[decimal]$pyNetBorrowing = $py.DebtIssued - $py.DebtRepaid
[decimal]$ttmNetBorrowing = $fyNetBorrowing + $cyNetBorrowing - $pyNetBorrowing
[decimal]$rawTTMOwnerCashFlow = $ttm.CommonNI + $ttm.DA - $ttm.Capex - (-$ttmWCCash) + $ttmNetBorrowing
[decimal]$ttmAutoServicesRevenue = [decimal]82056 + [decimal]70241 - [decimal]60992
[decimal]$ttmEnergyRevenue = [decimal]12771 + [decimal]8428 - [decimal]8934

# Balance-sheet and share inputs at 2026-09-30.
[decimal]$cashAndShortInvestments = 45447
[decimal]$insuranceRestrictedInvestments = 231
[decimal]$minimumOperatingCash = 10000 # Analyst judgment, not company guidance.
[decimal]$accessibleCashAndInvestments = $cashAndShortInvestments - $insuranceRestrictedInvestments
[decimal]$excessCashAndInvestments = $accessibleCashAndInvestments - $minimumOperatingCash
[decimal]$restrictedCash = 1153
[decimal]$spaceXInvestment = 2865
[decimal]$digitalAssets = 962
[decimal]$debtCarryingAmount = 9267
[decimal]$financeLeaseLiability = 256
[decimal]$sharesOutstanding = 3953
[decimal]$q3BasicWeightedShares = 3240
[decimal]$incrementalDilutiveAwards = 301
[decimal]$baselineDilutedShares = $q3BasicWeightedShares + $incrementalDilutiveAwards
[decimal]$unearned2025CEORestrictedShares = [decimal]423.744
$liquidityHistory = @(
    [pscustomobject]@{ Date='2021-12-31'; CashAndShortInvestments=[decimal]17707 },
    [pscustomobject]@{ Date='2022-12-31'; CashAndShortInvestments=[decimal]22185 },
    [pscustomobject]@{ Date='2023-12-31'; CashAndShortInvestments=[decimal]29094 },
    [pscustomobject]@{ Date='2024-12-31'; CashAndShortInvestments=[decimal]36563 },
    [pscustomobject]@{ Date='2025-12-31'; CashAndShortInvestments=[decimal]44059 },
    [pscustomobject]@{ Date='2026-09-30'; CashAndShortInvestments=[decimal]45447 }
)

Write-Output "DECIMAL TEST"
Write-Output ("100 * 1.10 * 1.10 = {0:N2}" -f $testResult)

Write-Output "`nTTM BASELINE (USD millions)"
$baseline = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=$fy.Revenue; NineM2026=$cy.Revenue; NineM2025=$py.Revenue; TTM=$ttm.Revenue },
    [pscustomobject]@{ Line='Net income attributable to common'; FY2025=$fy.CommonNI; NineM2026=$cy.CommonNI; NineM2025=$py.CommonNI; TTM=$ttm.CommonNI },
    [pscustomobject]@{ Line='D&A and impairment'; FY2025=$fy.DA; NineM2026=$cy.DA; NineM2025=$py.DA; TTM=$ttm.DA },
    [pscustomobject]@{ Line='Capex'; FY2025=$fy.Capex; NineM2026=$cy.Capex; NineM2025=$py.Capex; TTM=$ttm.Capex },
    [pscustomobject]@{ Line='Working-capital investment (negative = source)'; FY2025=-$fyWCCash; NineM2026=-$cyWCCash; NineM2025=-$pyWCCash; TTM=-$ttmWCCash },
    [pscustomobject]@{ Line='SBC expense (not added back to owner cash flow)'; FY2025=$fy.SBC; NineM2026=$cy.SBC; NineM2025=$py.SBC; TTM=$ttm.SBC },
    [pscustomobject]@{ Line='Net borrowing'; FY2025=$fyNetBorrowing; NineM2026=$cyNetBorrowing; NineM2025=$pyNetBorrowing; TTM=$ttmNetBorrowing }
)
$baseline | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output ("Raw, unnormalized TTM owner cash flow = NI {0} + D&A {1} - capex {2} - WC investment ({3}) + net borrowing {4} = {5}" -f $ttm.CommonNI,$ttm.DA,$ttm.Capex,(-$ttmWCCash),$ttmNetBorrowing,$rawTTMOwnerCashFlow)

Write-Output "FIVE-YEAR RATIOS"
$historyOutput = foreach ($h in $history) {
    [decimal]$wcCash = $h.AR + $h.Inventory + $h.OperatingLeaseVehicles + $h.PrepaidOther + $h.APAccrued + $h.DeferredRevenue
    [decimal]$wcInvestment = -$wcCash
    [pscustomobject]@{
        Year=$h.Year
        GrossMarginPct=[math]::Round([double](100*$h.GrossProfit/$h.Revenue),2)
        OperatingMarginPct=[math]::Round([double](100*$h.OperatingIncome/$h.Revenue),2)
        NetMarginPct=[math]::Round([double](100*$h.CommonNI/$h.Revenue),2)
        AutoSegmentGrossMarginPct=[math]::Round([double](100*$h.AutoGrossProfit/$h.AutoRevenue),2)
        EnergyGrossMarginPct=[math]::Round([double](100*$h.EnergyGrossProfit/$h.EnergyRevenue),2)
        CapexPctRevenue=[math]::Round([double](100*$h.Capex/$h.Revenue),2)
        DAPctRevenue=[math]::Round([double](100*$h.DA/$h.Revenue),2)
        WCInvestmentPctRevenue=[math]::Round([double](100*$wcInvestment/$h.Revenue),2)
        SBCPctRevenue=[math]::Round([double](100*$h.SBC/$h.Revenue),2)
    }
}
$historyOutput | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

Write-Output "AUTOMOTIVE-SALES UNIT PROXY"
$autoOutput = foreach ($a in $autoSales) {
    [pscustomobject]@{
        Year=$a.Year
        CashDeliveryProxy=[int]$a.CashDeliveries
        RevenuePerCashDeliveryUSD=[math]::Round([double](1000000*$a.Revenue/$a.CashDeliveries),0)
        CostPerCashDeliveryUSD=[math]::Round([double](1000000*$a.Cost/$a.CashDeliveries),0)
        GrossProfitPerCashDeliveryUSD=[math]::Round([double](1000000*($a.Revenue-$a.Cost)/$a.CashDeliveries),0)
    }
}
$autoOutput | Format-Table -AutoSize | Out-String -Width 200 | Write-Output

Write-Output "ENERGY DEPLOYMENT UNIT PROXY"
$energyOutput = foreach ($h in $history) {
    [pscustomobject]@{
        Year=$h.Year
        GWh=$h.StorageGWh
        RevenuePerGWhUSDm=[math]::Round([double]($h.EnergyRevenue/$h.StorageGWh),2)
        GrossProfitPerGWhUSDm=[math]::Round([double]($h.EnergyGrossProfit/$h.StorageGWh),2)
    }
}
$energyOutput | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

Write-Output "BALANCE SHEET AND SHARES (USD millions / million shares)"
[pscustomobject]@{
    AccessibleCashAndShortInvestments=$accessibleCashAndInvestments
    MinimumOperatingCashJudgment=$minimumOperatingCash
    ExcessCashAndShortInvestments=$excessCashAndInvestments
    RestrictedCashExcluded=$restrictedCash
    SpaceXInvestmentSeparatelyValued=$spaceXInvestment
    DigitalAssetsSeparatelyValued=$digitalAssets
    TotalExcessAndSeparatelyValuedAssets=($excessCashAndInvestments+$spaceXInvestment+$digitalAssets)
    DebtCarryingAmount=$debtCarryingAmount
    FinanceLeaseLiability=$financeLeaseLiability
    LegalSharesOutstandingIncludingUnearnedRestrictedStock=$sharesOutstanding
    Q3BasicWeightedShares=$q3BasicWeightedShares
    IncrementalDilutiveAwardsIncludedInQ3EPS=$incrementalDilutiveAwards
    BaselineDilutedShares=$baselineDilutedShares
    Unearned2025CEORestrictedSharesExcludedFromBaseline=$unearned2025CEORestrictedShares
} | Format-List | Out-String -Width 200 | Write-Output

Write-Output "LIQUIDITY HISTORY AND OPERATING-CASH JUDGMENT (USD millions)"
$liquidityHistory | Format-Table -AutoSize | Out-String -Width 120 | Write-Output
[pscustomobject]@{
    TTMRevenuePerMonth=($ttm.Revenue/[decimal]12)
    MinimumOperatingCash=$minimumOperatingCash
    MonthsOfTTMRevenueCovered=($minimumOperatingCash/($ttm.Revenue/[decimal]12))
    MinimumVersusLowestFiveYearCashPct=(100*$minimumOperatingCash/[decimal]17707)
} | Format-List | Out-String -Width 160 | Write-Output

Write-Output "TTM IDENTIFIED NON-RECURRING / NON-OPERATING ITEMS (USD millions; income positive)"
[pscustomobject]@{
    RestructuringExpense=-([decimal]494-[decimal]332)
    IEEPATariffRefundNetPretaxBenefit=([decimal]526+[decimal]260-[decimal]339)
    CaliforniaDeferredTaxValuationAllowanceRelease=[decimal]274
    SpaceXUnrealizedGain=[decimal]863
    DigitalAssetFairValueLoss=-([decimal]68+[decimal]46-([decimal]-239))
    InventoryAndCommitmentWriteDown=-([decimal]362+[decimal]230-[decimal]313)
    ForeignExchangeUnrealizedLoss=-([decimal]452+[decimal]901-[decimal]160)
} | Format-List | Out-String -Width 200 | Write-Output

Write-Output "OTHER DERIVED RESEARCH CHECKS"
[decimal]$fiveYearCapex = ($history | ForEach-Object { $_.Capex } | Measure-Object -Sum).Sum
[pscustomobject]@{
    FiveYearCapexUSDm=$fiveYearCapex
    Deliveries2023To2025ChangePct=(100*([decimal]1636129/[decimal]1808581-[decimal]1))
    Tesla2025DeliveryShareOfApprox13mGlobalBEVPct=(100*[decimal]1636129/[decimal]13000000)
    IEAReportedModelYPlusModel3GlobalBEVSharePct=([decimal]8+[decimal]3.6)
    BYD2025GrossMarginPct=(100*[decimal]142660/[decimal]803965)
    BYD2025NetMarginPct=(100*[decimal]32619/[decimal]803965)
    SpaceXShareOfSeptember2026AccountsReceivablePct=(100*[decimal]729/[decimal]4636)
    SpaceXNineMonthMegapackGrossMarginPct=(100*([decimal]626-[decimal]478)/[decimal]626)
    WarrantyPreexistingChangeToCostsIncurredPct=(100*[decimal]1514/[decimal]1614)
    UnearnedCEO2025AwardVsBaselineDilutedSharesPct=(100*[decimal]423.744/$baselineDilutedShares)
    TTMAutomotiveAndServicesRevenueUSDm=$ttmAutoServicesRevenue
    TTMEnergyRevenueUSDm=$ttmEnergyRevenue
    TTMEnergyRevenueSharePct=(100*$ttmEnergyRevenue/$ttm.Revenue)
} | Format-List | Out-String -Width 180 | Write-Output
