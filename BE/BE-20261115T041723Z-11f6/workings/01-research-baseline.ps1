$ErrorActionPreference = 'Stop'

# Bloom Energy research-stage calculations. Monetary inputs are USD millions
# unless explicitly identified as shares. Source locators are documented in the
# accompanying research report.

# Decimal arithmetic check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal test (2 + 3): $known"

function Ratio([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [decimal]100 * $Numerator / $Denominator
}

function WorkingCapitalInvestment(
    [decimal]$AccountsReceivable,
    [decimal]$ContractAssets,
    [decimal]$Inventory,
    [decimal]$DeferredCost,
    [decimal]$CustomerFinancingReceivable,
    [decimal]$PrepaidAndOtherCurrentAssets,
    [decimal]$AccountsPayable,
    [decimal]$AccruedWarranty,
    [decimal]$AccruedExpenses,
    [decimal]$DeferredRevenue
) {
    # Cash-flow statement signs are preserved. The investment is the negative
    # of the aggregate operating-current-working-capital cash effect.
    $cashEffect = $AccountsReceivable + $ContractAssets + $Inventory +
        $DeferredCost + $CustomerFinancingReceivable +
        $PrepaidAndOtherCurrentAssets + $AccountsPayable + $AccruedWarranty +
        $AccruedExpenses + $DeferredRevenue
    return -$cashEffect
}

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]972.176; GrossProfit=[decimal]197.581; OperatingIncome=[decimal]-114.502; NetIncomeCommon=[decimal]-164.473; DA=[decimal]53.454; Capex=[decimal]49.810; SBC=[decimal]73.274; WC=WorkingCapitalInvestment 8.608 -21.874 -0.885 17.567 5.428 1.520 13.017 1.481 -2.144 -22.677 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]1199.125; GrossProfit=[decimal]148.288; OperatingIncome=[decimal]-260.992; NetIncomeCommon=[decimal]-301.708; DA=[decimal]61.608; Capex=[decimal]116.823; SBC=[decimal]112.259; WC=WorkingCapitalInvestment -162.864 -21.525 -124.878 -24.282 2.510 -17.590 86.498 5.586 43.243 35.156 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]1333.470; GrossProfit=[decimal]197.794; OperatingIncome=[decimal]-208.907; NetIncomeCommon=[decimal]-302.116; DA=[decimal]62.609; Capex=[decimal]83.739; SBC=[decimal]84.480; WC=WorkingCapitalInvestment -89.888 5.361 -231.689 1.655 0 -5.754 -29.080 1.994 -13.785 -42.635 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]1473.856; GrossProfit=[decimal]404.648; OperatingIncome=[decimal]22.909; NetIncomeCommon=[decimal]-29.227; DA=[decimal]53.048; Capex=[decimal]58.852; SBC=[decimal]82.995; WC=WorkingCapitalInvestment 7.133 -103.796 -44.527 -13.070 0 3.790 -36.629 -2.767 8.662 139.868 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]2023.994; GrossProfit=[decimal]587.400; OperatingIncome=[decimal]72.802; NetIncomeCommon=[decimal]-88.434; DA=[decimal]50.566; Capex=[decimal]56.759; SBC=[decimal]145.015; WC=WorkingCapitalInvestment -35.525 -96.024 -119.212 27.172 0 -3.601 110.911 3.454 80.337 -142.605 }
)

Write-Output "`nFive-year history and ratios:"
@($history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        GrossMarginPct = [math]::Round((Ratio $_.GrossProfit $_.Revenue), 3)
        OperatingMarginPct = [math]::Round((Ratio $_.OperatingIncome $_.Revenue), 3)
        NetMarginPct = [math]::Round((Ratio $_.NetIncomeCommon $_.Revenue), 3)
        DA_PctRevenue = [math]::Round((Ratio $_.DA $_.Revenue), 3)
        Capex_PctRevenue = [math]::Round((Ratio $_.Capex $_.Revenue), 3)
        WCInvestment = $_.WC
        WCInvestment_PctRevenue = [math]::Round((Ratio $_.WC $_.Revenue), 3)
        SBC_PctRevenue = [math]::Round((Ratio $_.SBC $_.Revenue), 3)
    }
}) | Format-Table -AutoSize

$fy = [pscustomobject]@{
    Revenue=[decimal]2023.994; NetIncomeCommon=[decimal]-88.434;
    DA=[decimal]50.566; Capex=[decimal]56.759; SBC=[decimal]145.015;
    WC=WorkingCapitalInvestment -35.525 -96.024 -119.212 27.172 0 -3.601 110.911 3.454 80.337 -142.605
}
$cytd = [pscustomobject]@{
    Revenue=[decimal]3052.256; NetIncomeCommon=[decimal]517.214;
    DA=[decimal]40.830; Capex=[decimal]231.310; SBC=[decimal]173.515;
    WC=WorkingCapitalInvestment -264.825 -618.002 -285.458 -82.697 0 -128.439 285.086 50.254 248.149 610.565
}
$pytd = [pscustomobject]@{
    Revenue=[decimal]1246.311; NetIncomeCommon=[decimal]-89.526;
    DA=[decimal]37.382; Capex=[decimal]33.805; SBC=[decimal]100.532;
    WC=WorkingCapitalInvestment -75.681 -113.722 -179.162 34.409 0 1.461 76.175 -1.877 27.723 -198.100
}

Write-Output "`nTrailing-twelve-month baseline (FY + CYTD - PYTD):"
@(foreach ($line in @('Revenue','NetIncomeCommon','DA','Capex','WC','SBC')) {
    $ttm = $fy.$line + $cytd.$line - $pytd.$line
    [pscustomobject]@{ Line=$line; FY2025=$fy.$line; NineMonths2026=$cytd.$line; NineMonths2025=$pytd.$line; TTM=$ttm }
}) | Format-Table -AutoSize

$streams = @(
    [pscustomobject]@{ Stream='Product'; FYRevenue=[decimal]1531.281; CYTDRevenue=[decimal]2662.371; PYTDRevenue=[decimal]892.794; FYCost=[decimal]992.841; CYTDCost=[decimal]1690.167; PYTDCost=[decimal]588.113 },
    [pscustomobject]@{ Stream='Installation'; FYRevenue=[decimal]204.068; CYTDRevenue=[decimal]161.764; PYTDRevenue=[decimal]136.796; FYCost=[decimal]205.946; CYTDCost=[decimal]176.863; PYTDCost=[decimal]131.460 },
    [pscustomobject]@{ Stream='Service'; FYRevenue=[decimal]228.295; CYTDRevenue=[decimal]198.459; PYTDRevenue=[decimal]166.604; FYCost=[decimal]205.389; CYTDCost=[decimal]165.320; PYTDCost=[decimal]154.100 },
    [pscustomobject]@{ Stream='Electricity'; FYRevenue=[decimal]60.350; CYTDRevenue=[decimal]29.662; PYTDRevenue=[decimal]50.117; FYCost=[decimal]32.418; CYTDCost=[decimal]21.686; PYTDCost=[decimal]25.133 }
)
Write-Output "`nTTM revenue-stream economics:"
@($streams | ForEach-Object {
    $revenue = $_.FYRevenue + $_.CYTDRevenue - $_.PYTDRevenue
    $cost = $_.FYCost + $_.CYTDCost - $_.PYTDCost
    $grossProfit = $revenue - $cost
    [pscustomobject]@{ Stream=$_.Stream; Revenue=$revenue; Cost=$cost; GrossProfit=$grossProfit; GrossMarginPct=[math]::Round((Ratio $grossProfit $revenue),3) }
}) | Format-Table -AutoSize

$unrestrictedCash = [decimal]2486.702
$minimumOperatingCash = [decimal]600.000
$excessCash = $unrestrictedCash - $minimumOperatingCash
$debtPrincipal = [decimal]2500.000 + [decimal]22.771 + [decimal]2.950
$financingObligations = [decimal]42.783 + [decimal]142.212
$netDebtLike = $debtPrincipal + $financingObligations - $excessCash
Write-Output "`nBalance-sheet bridge:"
[pscustomobject]@{
    UnrestrictedCash=$unrestrictedCash
    MinimumOperatingCash=$minimumOperatingCash
    ExcessCash=$excessCash
    DebtPrincipal=$debtPrincipal
    FinancingObligations=$financingObligations
    NetDebtLikeAfterExcessCash=$netDebtLike
} | Format-List

$sharesOutstanding = [decimal]295.537217
$options = [decimal]4.979585
$rsuPsu = [decimal]9.319315
$convertibleBasic = [decimal]12.8225 + [decimal]1.0926
$convertibleMaximum = [decimal]19.554 + [decimal]1.4476
$basicConversionFullyIssued = $sharesOutstanding + $options + $rsuPsu + $convertibleBasic
$maximumConversionFullyIssued = $sharesOutstanding + $options + $rsuPsu + $convertibleMaximum
Write-Output "`nShare-count reference points (millions; fully-issued counts are not treasury-stock-method counts):"
[pscustomobject]@{
    September30SharesOutstanding=$sharesOutstanding
    Q3WeightedAverageDiluted=[decimal]324.289
    FullyIssuedWithBasicConversion=$basicConversionFullyIssued
    FullyIssuedWithMaximumMakeWholeConversion=$maximumConversionFullyIssued
} | Format-List

$fiveYearCapex = ($history | Measure-Object -Property Capex -Sum).Sum
$rd = [decimal]103.396 + [decimal]150.606 + [decimal]155.865 + [decimal]148.629 + [decimal]185.993
Write-Output "`nFive-year reinvestment totals:"
[pscustomobject]@{ Capex2021To2025=$fiveYearCapex; ResearchAndDevelopment2021To2025=$rd } | Format-List

# This is a mechanical, unnormalized owner-cash bridge, included only to expose
# the baseline. It is not a forecast input: TTM net income contains the items
# identified in the report, and net borrowing is dominated by the Q4 2025 note.
$ttmNetIncome = [decimal]518.306
$ttmDA = [decimal]54.014
$ttmCapex = [decimal]254.264
$ttmWCInvestment = [decimal]-68.314
$ttmOtherLongTermAssetInvestment = [decimal]11.092 + [decimal]274.668 - [decimal]-1.728
$ttmAffiliateInvestment = [decimal]36.491 + [decimal]26.577 - [decimal]24.570
$ttmNetNoteBorrowing = ([decimal]2500.000 - [decimal]975.945) +
    ([decimal]0 - [decimal]1.347) - ([decimal]0 - [decimal]0)
$ttmNetFinancingObligationBorrowing = ([decimal]0 - [decimal]11.267) +
    ([decimal]0 - [decimal]17.195) - ([decimal]0 - [decimal]8.404)
$ttmNetBorrowing = $ttmNetNoteBorrowing + $ttmNetFinancingObligationBorrowing
$mechanicalOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex -
    $ttmWCInvestment - $ttmOtherLongTermAssetInvestment -
    $ttmAffiliateInvestment + $ttmNetBorrowing
Write-Output "`nMechanical TTM owner-cash bridge (not normalized; USD millions):"
[pscustomobject]@{
    NetIncomeAttributableToCommon=$ttmNetIncome
    PlusDA=$ttmDA
    LessCapex=$ttmCapex
    LessWorkingCapitalInvestment=$ttmWCInvestment
    LessOtherLongTermAssetInvestment=$ttmOtherLongTermAssetInvestment
    LessAffiliateInvestment=$ttmAffiliateInvestment
    PlusNetNoteBorrowing=$ttmNetNoteBorrowing
    PlusNetFinancingObligationBorrowing=$ttmNetFinancingObligationBorrowing
    MechanicalOwnerCash=$mechanicalOwnerCash
} | Format-List

$ttmInterestIncome = [decimal]34.070 + [decimal]63.611 - [decimal]20.468
$ttmOneOffs = [pscustomobject]@{
    DebtConversionInducementExpense=[decimal]66.241
    ConstructionInProgressImpairment=[decimal]12.669
    InventoryAndOtherAssetImpairment=[decimal]21.877 + [decimal]3.143 - [decimal]21.846
    FailedSaleLeasebackGain=[decimal]0.827 + [decimal]22.927 - [decimal]0.827
    # Four reported quarters: Q4'25, Q1'26, Q2'26 and Q3'26.
    RestructuringExpense=[decimal]0.781 + [decimal]0.306 + [decimal]0.848 + [decimal]0.034
    CustomerEquityConsiderationContraRevenue=[decimal]15.947 + [decimal]1.402
    # MD&A reports $37.2 million recognized in cost of product revenue; the
    # note separately says $37.4 million was initially identified as recoverable.
    TariffRefundBenefit=[decimal]37.200
    InterestIncome=$ttmInterestIncome
}
Write-Output "`nTTM normalization flags (signs describe the reported item, not a proposed normalization):"
$ttmOneOffs | Format-List
