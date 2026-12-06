# Sandisk research-stage baseline calculations
# Currency inputs are USD millions; share inputs are millions.

$ErrorActionPreference = 'Stop'

# Required known-value arithmetic check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic self-test failed" }
Write-Output "Decimal arithmetic self-test: 2 + 3 = $known (PASS)"

# TTM = latest fiscal year + current YTD - prior-year YTD.
$fy2026 = [ordered]@{
    Revenue = [decimal]20248
    NetIncome = [decimal]11433
    DA = [decimal]149
    Capex = [decimal]177
    WorkingCapitalCashFlow = [decimal](-212)
    SBC = [decimal]232
}
$q1fy2027 = [ordered]@{
    Revenue = [decimal]11031
    NetIncome = [decimal]8101
    DA = [decimal]43
    Capex = [decimal]54
    WorkingCapitalCashFlow = [decimal](-1347)
    SBC = [decimal]91
}
$q1fy2026 = [ordered]@{
    Revenue = [decimal]2308
    NetIncome = [decimal]112
    DA = [decimal]36
    Capex = [decimal]50
    WorkingCapitalCashFlow = [decimal]250
    SBC = [decimal]53
}

$ttmGrossProfit = [decimal]14472 + [decimal]9378 - [decimal]687
$ttmOperatingIncome = [decimal]12389 + [decimal]8780 - [decimal]176
$ttmRevenue = $fy2026.Revenue + $q1fy2027.Revenue - $q1fy2026.Revenue
$ttmGrossMargin = [decimal]100 * $ttmGrossProfit / $ttmRevenue
$ttmOperatingMargin = [decimal]100 * $ttmOperatingIncome / $ttmRevenue
$ttmNetMargin = [decimal]100 * ($fy2026.NetIncome + $q1fy2027.NetIncome - $q1fy2026.NetIncome) / $ttmRevenue

Write-Output ""
Write-Output "TTM reconciliation (USD millions)"
foreach ($line in $fy2026.Keys) {
    $ttm = $fy2026[$line] + $q1fy2027[$line] - $q1fy2026[$line]
    if ($line -eq 'WorkingCapitalCashFlow') {
        $investment = -$ttm
        Write-Output ("{0}: {1} + {2} - {3} = {4} cash-flow contribution; working-capital investment = {5}" -f $line,$fy2026[$line],$q1fy2027[$line],$q1fy2026[$line],$ttm,$investment)
    } else {
        Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line,$fy2026[$line],$q1fy2027[$line],$q1fy2026[$line],$ttm)
    }
}
Write-Output ("TTM margins: gross profit {0}, margin {1:N2}%; operating income {2}, margin {3:N2}%; net margin {4:N2}%" -f $ttmGrossProfit,$ttmGrossMargin,$ttmOperatingIncome,$ttmOperatingMargin,$ttmNetMargin)

$ttmDatacenter = [decimal]5153 + [decimal]4802 - [decimal]269
$ttmEdge = [decimal]12160 + [decimal]5832 - [decimal]1387
$ttmConsumer = [decimal]2935 + [decimal]397 - [decimal]652
Write-Output ("TTM end markets: Datacenter {0}; Edge {1}; Consumer {2}; total {3}" -f $ttmDatacenter,$ttmEdge,$ttmConsumer,($ttmDatacenter + $ttmEdge + $ttmConsumer))
Write-Output ("TTM end-market mix: Datacenter {0:N2}%; Edge {1:N2}%; Consumer {2:N2}%" -f ([decimal]100*$ttmDatacenter/$ttmRevenue),([decimal]100*$ttmEdge/$ttmRevenue),([decimal]100*$ttmConsumer/$ttmRevenue))

# Selected TTM unusual items, using the same FY + current YTD - prior YTD bridge.
$ttmInventoryCharges = [decimal]91 + [decimal]22 - [decimal]7
$ttmSeparationCosts = [decimal]25 + [decimal]0 - [decimal]9
$ttmTerminationAndOther = [decimal](-2) + [decimal]0 - [decimal](-3)
$ttmDivestitureLoss = [decimal]10 + [decimal]0 - [decimal]10
$ttmEquitySecuritiesGain = [decimal]808 + [decimal]513 - [decimal]0
$ttmDebtExtinguishmentLoss = [decimal]46
Write-Output ("TTM selected unusual items: inventory charges {0}; separation costs {1}; termination/other expense {2}; divestiture loss {3}; equity-securities gain {4}; debt-extinguishment loss {5}" -f $ttmInventoryCharges,$ttmSeparationCosts,$ttmTerminationAndOther,$ttmDivestitureLoss,$ttmEquitySecuritiesGain,$ttmDebtExtinguishmentLoss)

# Fiscal-year history. WorkingCapitalCashFlow is the signed sum of filed changes
# in operating assets and liabilities: positive is a cash source; negative is a use.
$history = @(
    [ordered]@{Year='FY2026'; Revenue=[decimal]20248; GrossProfit=[decimal]14472; OperatingIncome=[decimal]12389; NetIncome=[decimal]11433; DA=[decimal]149; Capex=[decimal]177; WorkingCapitalCashFlow=[decimal](-212); SBC=[decimal]232},
    [ordered]@{Year='FY2025'; Revenue=[decimal]7355; GrossProfit=[decimal]2212; OperatingIncome=[decimal](-1377); NetIncome=[decimal](-1641); DA=[decimal]163; Capex=[decimal]204; WorkingCapitalCashFlow=[decimal](-380); SBC=[decimal]182},
    [ordered]@{Year='FY2024'; Revenue=[decimal]6663; GrossProfit=[decimal]1072; OperatingIncome=[decimal](-468); NetIncome=[decimal](-672); DA=[decimal]224; Capex=[decimal]166; WorkingCapitalCashFlow=[decimal](-86); SBC=[decimal]149},
    [ordered]@{Year='FY2023'; Revenue=[decimal]6086; GrossProfit=[decimal]430; OperatingIncome=[decimal](-2035); NetIncome=[decimal](-2143); DA=[decimal]448; Capex=[decimal]219; WorkingCapitalCashFlow=[decimal]197; SBC=[decimal]165},
    [ordered]@{Year='FY2022'; Revenue=[decimal]9754; GrossProfit=[decimal]3244; OperatingIncome=[decimal]1200; NetIncome=[decimal]1064; DA=[decimal]525; Capex=[decimal]410; WorkingCapitalCashFlow=[decimal](-600); SBC=[decimal]171}
)

Write-Output ""
Write-Output "History ratios (% of revenue)"
foreach ($row in $history) {
    $grossMargin = [decimal]100 * $row.GrossProfit / $row.Revenue
    $operatingMargin = [decimal]100 * $row.OperatingIncome / $row.Revenue
    $netMargin = [decimal]100 * $row.NetIncome / $row.Revenue
    $daRatio = [decimal]100 * $row.DA / $row.Revenue
    $capexRatio = [decimal]100 * $row.Capex / $row.Revenue
    $wcInvestmentRatio = [decimal]100 * (-$row.WorkingCapitalCashFlow) / $row.Revenue
    $sbcRatio = [decimal]100 * $row.SBC / $row.Revenue
    Write-Output ("{0}: gross={1:N2}; operating={2:N2}; net={3:N2}; D&A={4:N2}; capex={5:N2}; WC investment={6:N2}; SBC={7:N2}" -f $row.Year,$grossMargin,$operatingMargin,$netMargin,$daRatio,$capexRatio,$wcInvestmentRatio,$sbcRatio)
}

# Liquidity and share-count calculations at the valuation date.
$cash = [decimal]5136
$shortTermInvestments = [decimal]70
$minimumCoreOperatingCash = [decimal]1500
$refundableCustomerDeposits = [decimal]1597
$excessBeforeRefundDeposits = $cash + $shortTermInvestments - $minimumCoreOperatingCash
$unencumberedExcessLiquidAssets = $excessBeforeRefundDeposits - $refundableCustomerDeposits
$coverShares = [decimal]142.289365
$guidedDilutedShares = [decimal]151
$impliedDilution = $guidedDilutedShares - $coverShares
$postSplitDilutedShares = $guidedDilutedShares * [decimal]8

Write-Output ""
Write-Output ("Excess before refundable customer deposits: cash {0} + short-term deposits {1} - minimum core operating cash {2} = {3}" -f $cash,$shortTermInvestments,$minimumCoreOperatingCash,$excessBeforeRefundDeposits)
Write-Output ("Unencumbered excess liquid assets: {0} - refundable customer deposits {1} = {2}" -f $excessBeforeRefundDeposits,$refundableCustomerDeposits,$unencumberedExcessLiquidAssets)
Write-Output ("Diluted shares: Q2 guidance {0}; cover shares {1}; implied dilution {2}; post-8-for-1 equivalent {3}" -f $guidedDilutedShares,$coverShares,$impliedDilution,$postSplitDilutedShares)

# Illustrative owner-cash bridge from filed TTM data, before normalization.
$ttmNetIncome = $fy2026.NetIncome + $q1fy2027.NetIncome - $q1fy2026.NetIncome
$ttmDA = $fy2026.DA + $q1fy2027.DA - $q1fy2026.DA
$ttmCapex = $fy2026.Capex + $q1fy2027.Capex - $q1fy2026.Capex
$ttmWorkingCapitalInvestment = -($fy2026.WorkingCapitalCashFlow + $q1fy2027.WorkingCapitalCashFlow - $q1fy2026.WorkingCapitalCashFlow)
$fy2026NetBorrowing = [decimal](-1900)
$q1fy2027NetBorrowing = [decimal]0
$q1fy2026NetBorrowing = [decimal](-500)
$ttmNetBorrowing = $fy2026NetBorrowing + $q1fy2027NetBorrowing - $q1fy2026NetBorrowing
$ttmOwnerCashBeforeOtherReinvestment = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment + $ttmNetBorrowing

# Net cash advanced through Flash Ventures notes is economic manufacturing
# reinvestment outside reported purchases of property, plant and equipment.
$fy2026FlashNetFunding = [decimal]462 - [decimal]187
$q1fy2027FlashNetFunding = [decimal]151 - [decimal]3
$q1fy2026FlashNetFunding = [decimal]87 - [decimal]97
$ttmFlashNetFunding = $fy2026FlashNetFunding + $q1fy2027FlashNetFunding - $q1fy2026FlashNetFunding
$ttmOwnerCashAfterFlashFunding = $ttmOwnerCashBeforeOtherReinvestment - $ttmFlashNetFunding

Write-Output ""
Write-Output ("TTM net borrowing: FY2026 {0} + current YTD {1} - prior YTD {2} = {3}" -f $fy2026NetBorrowing,$q1fy2027NetBorrowing,$q1fy2026NetBorrowing,$ttmNetBorrowing)
Write-Output ("Unnormalized TTM owner-cash subtotal before other reinvestment: NI {0} + D&A {1} - capex {2} - WC investment {3} + net borrowing {4} = {5}" -f $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWorkingCapitalInvestment,$ttmNetBorrowing,$ttmOwnerCashBeforeOtherReinvestment)
Write-Output ("TTM Flash Ventures net note funding: FY2026 {0} + current YTD {1} - prior YTD {2} = {3}" -f $fy2026FlashNetFunding,$q1fy2027FlashNetFunding,$q1fy2026FlashNetFunding,$ttmFlashNetFunding)
Write-Output ("Unnormalized TTM owner cash after identified Flash Ventures reinvestment: {0} - {1} = {2}" -f $ttmOwnerCashBeforeOtherReinvestment,$ttmFlashNetFunding,$ttmOwnerCashAfterFlashFunding)
Write-Output "Note: this remains unnormalized and is not a valuation input; the Nanya investment is excluded because it is a separately valued asset."
