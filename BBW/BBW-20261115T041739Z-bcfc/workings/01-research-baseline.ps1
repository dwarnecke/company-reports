# BBW research-stage baseline calculations
# Monetary inputs are USD thousands unless explicitly stated otherwise.

$annual = @(
    [pscustomobject]@{ FiscalYear='FY2021'; Revenue=[decimal]411522; GrossProfit=[decimal]217955; SGA=[decimal]167250; Pretax=[decimal]50710; NetIncome=[decimal]47265; DA=[decimal]12276; Capex=[decimal]8130; SBC=[decimal]2631; Inventory=[decimal]-25126; Receivables=[decimal]-3233; Prepaids=[decimal]-2579; APAccrued=[decimal]9561; GiftCards=[decimal]1917; DeferredRevenue=[decimal]1371 },
    [pscustomobject]@{ FiscalYear='FY2022'; Revenue=[decimal]467937; GrossProfit=[decimal]245872; SGA=[decimal]183929; Pretax=[decimal]61924; NetIncome=[decimal]47985; DA=[decimal]12482; Capex=[decimal]13634; SBC=[decimal]2559; Inventory=[decimal]357; Receivables=[decimal]-3045; Prepaids=[decimal]-6067; APAccrued=[decimal]-335; GiftCards=[decimal]-1485; DeferredRevenue=[decimal]2895 },
    [pscustomobject]@{ FiscalYear='FY2023'; Revenue=[decimal]486114; GrossProfit=[decimal]264392; SGA=[decimal]198992; Pretax=[decimal]66329; NetIncome=[decimal]52805; DA=[decimal]13657; Capex=[decimal]18295; SBC=[decimal]2089; Inventory=[decimal]7102; Receivables=[decimal]5870; Prepaids=[decimal]6776; APAccrued=[decimal]-11083; GiftCards=[decimal]-1310; DeferredRevenue=[decimal]-2987 },
    [pscustomobject]@{ FiscalYear='FY2024'; Revenue=[decimal]496404; GrossProfit=[decimal]272518; SGA=[decimal]206238; Pretax=[decimal]67141; NetIncome=[decimal]51785; DA=[decimal]14772; Capex=[decimal]19317; SBC=[decimal]2175; Inventory=[decimal]-6550; Receivables=[decimal]-7742; Prepaids=[decimal]-750; APAccrued=[decimal]-3480; GiftCards=[decimal]-2298; DeferredRevenue=[decimal]427 },
    [pscustomobject]@{ FiscalYear='FY2025'; Revenue=[decimal]529832; GrossProfit=[decimal]295629; SGA=[decimal]229203; Pretax=[decimal]67227; NetIncome=[decimal]52203; DA=[decimal]14952; Capex=[decimal]25545; SBC=[decimal]2930; Inventory=[decimal]-11317; Receivables=[decimal]-5433; Prepaids=[decimal]3340; APAccrued=[decimal]8021; GiftCards=[decimal]-586; DeferredRevenue=[decimal]1147 }
)

$ttmInput = [ordered]@{
    Revenue = [pscustomobject]@{ FY=[decimal]529832; CYTD=[decimal]240561; PYTD=[decimal]252642 }
    NetIncome = [pscustomobject]@{ FY=[decimal]52203; CYTD=[decimal]27059; PYTD=[decimal]27686 }
    DA = [pscustomobject]@{ FY=[decimal]14952; CYTD=[decimal]8114; PYTD=[decimal]7368 }
    Capex = [pscustomobject]@{ FY=[decimal]25545; CYTD=[decimal]15421; PYTD=[decimal]6328 }
}

$cytdWorkingCapitalCashEffects = @([decimal]881, [decimal]5066, [decimal]-1730, [decimal]-9813, [decimal]-1482, [decimal]-1399)
$pytdWorkingCapitalCashEffects = @([decimal]-11240, [decimal]2928, [decimal]2950, [decimal]3657, [decimal]-1513, [decimal]-83)

$segments = @(
    [pscustomobject]@{ Segment='Direct-to-Consumer'; Revenue25=[decimal]485956; Revenue24=[decimal]460325; Profit25=[decimal]125995; Profit24=[decimal]119049; Assets25=[decimal]249399; DA25=[decimal]10782; Capex25=[decimal]17432 },
    [pscustomobject]@{ Segment='Commercial'; Revenue25=[decimal]38750; Revenue24=[decimal]31387; Profit25=[decimal]20589; Profit24=[decimal]16782; Assets25=[decimal]18419; DA25=[decimal]542; Capex25=[decimal]156 },
    [pscustomobject]@{ Segment='International franchising'; Revenue25=[decimal]5126; Revenue24=[decimal]4692; Profit25=[decimal]1351; Profit24=[decimal]1445; Assets25=[decimal]1548; DA25=[decimal]0; Capex25=[decimal]0 }
)

$sharesOutstandingAt20260908 = [decimal]12319335
$latestQuarterIncrementalDilution = [decimal]11154
$cashAt20260801 = [decimal]13601
$restrictedCashAt20260801 = [decimal]403
$minimumOperatingCashJudgment = [decimal]10000
$tariffPriorYearPretaxBenefit = [decimal]7000
$ytdTaxRate = [decimal]0.238
$cashRepurchases = @([decimal]4358, [decimal]24172, [decimal]20500, [decimal]31266, [decimal]27735, [decimal]17153, [decimal]4200)
$cashDividends = @([decimal]19933, [decimal]292, [decimal]22062, [decimal]11024, [decimal]11533, [decimal]5768)
$sharesAt20220129 = [decimal]16146332
$popMartRevenueRmb000 = [decimal]37120052
$popMartGrossProfitRmb000 = [decimal]26764916

function Percent([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

# Required small known-value check before relying on decimal arithmetic.
$decimalCheck = [decimal]1 / [decimal]8
if ($decimalCheck -ne [decimal]0.125) { throw "Decimal arithmetic check failed" }
"Decimal test: 1 / 8 = {0} (expected 0.125)" -f $decimalCheck

"`nFive-year history and ratios (USD thousands; ratios are percent):"
foreach ($row in $annual) {
    $workingCapitalCashEffect = $row.Inventory + $row.Receivables + $row.Prepaids + $row.APAccrued + $row.GiftCards + $row.DeferredRevenue
    $workingCapitalInvestment = -$workingCapitalCashEffect
    $operatingProxy = $row.GrossProfit - $row.SGA
    [pscustomobject]@{
        FY = $row.FiscalYear
        Revenue = $row.Revenue
        GrossMarginPct = [math]::Round([double](Percent $row.GrossProfit $row.Revenue), 2)
        OperatingProxyMarginPct = [math]::Round([double](Percent $operatingProxy $row.Revenue), 2)
        PretaxMarginPct = [math]::Round([double](Percent $row.Pretax $row.Revenue), 2)
        NetMarginPct = [math]::Round([double](Percent $row.NetIncome $row.Revenue), 2)
        CapexPctRevenue = [math]::Round([double](Percent $row.Capex $row.Revenue), 2)
        DAPctRevenue = [math]::Round([double](Percent $row.DA $row.Revenue), 2)
        WCInvestment = $workingCapitalInvestment
        WCInvestmentPctRevenue = [math]::Round([double](Percent $workingCapitalInvestment $row.Revenue), 2)
        SBCPctRevenue = [math]::Round([double](Percent $row.SBC $row.Revenue), 2)
    } | Format-List
}

"`nTTM bridge (FY2025 + current YTD - prior YTD; USD thousands):"
$ttm = @{}
foreach ($line in $ttmInput.Keys) {
    $inputRow = $ttmInput[$line]
    $result = $inputRow.FY + $inputRow.CYTD - $inputRow.PYTD
    $ttm[$line] = $result
    "{0}: {1} + {2} - {3} = {4}" -f $line, $inputRow.FY, $inputRow.CYTD, $inputRow.PYTD, $result
}

$fy25 = $annual | Where-Object FiscalYear -eq 'FY2025'
$fyWorkingCapitalCashEffect = $fy25.Inventory + $fy25.Receivables + $fy25.Prepaids + $fy25.APAccrued + $fy25.GiftCards + $fy25.DeferredRevenue
$fyWorkingCapitalInvestment = -$fyWorkingCapitalCashEffect
$cytdWorkingCapitalInvestment = -(($cytdWorkingCapitalCashEffects | Measure-Object -Sum).Sum)
$pytdWorkingCapitalInvestment = -(($pytdWorkingCapitalCashEffects | Measure-Object -Sum).Sum)
$ttmWorkingCapitalInvestment = $fyWorkingCapitalInvestment + $cytdWorkingCapitalInvestment - $pytdWorkingCapitalInvestment
"Working-capital investment: {0} + {1} - {2} = {3}" -f $fyWorkingCapitalInvestment, $cytdWorkingCapitalInvestment, $pytdWorkingCapitalInvestment, $ttmWorkingCapitalInvestment

$tariffAfterTaxBenefit = $tariffPriorYearPretaxBenefit * ([decimal]1 - $ytdTaxRate)
$normalizedTtmNetIncome = $ttm.NetIncome - $tariffAfterTaxBenefit
"`nTariff normalization (USD thousands):"
"Prior-year tariff benefit after tax: {0} * (1 - {1}) = {2}" -f $tariffPriorYearPretaxBenefit, $ytdTaxRate, $tariffAfterTaxBenefit
"Normalized TTM net income: {0} - {1} = {2}" -f $ttm.NetIncome, $tariffAfterTaxBenefit, $normalizedTtmNetIncome

$bestSupportedDilutedShares = $sharesOutstandingAt20260908 + $latestQuarterIncrementalDilution
$excessCash = $cashAt20260801 - $minimumOperatingCashJudgment
$ttmDailyRevenue = $ttm.Revenue / [decimal]365
$minimumCashRevenueDays = $minimumOperatingCashJudgment / $ttmDailyRevenue
"`nShares and excess cash judgments:"
"Diluted shares: {0} + {1} = {2}" -f $sharesOutstandingAt20260908, $latestQuarterIncrementalDilution, $bestSupportedDilutedShares
"Excess unrestricted cash: {0} - {1} = {2}; restricted cash excluded: {3}" -f $cashAt20260801, $minimumOperatingCashJudgment, $excessCash, $restrictedCashAt20260801
"Minimum operating cash judgment equals {0:N2} days of TTM revenue ({1} / ({2} / 365))." -f $minimumCashRevenueDays, $minimumOperatingCashJudgment, $ttm.Revenue

"`nFY2025 segment economics (USD thousands):"
foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Segment
        Revenue = $segment.Revenue25
        Contribution = $segment.Profit25
        ContributionMarginPct = [math]::Round([double](Percent $segment.Profit25 $segment.Revenue25), 2)
        ContributionToEndingAssetsPct = [math]::Round([double](Percent $segment.Profit25 $segment.Assets25), 2)
        CapexPctRevenue = [math]::Round([double](Percent $segment.Capex25 $segment.Revenue25), 2)
    } | Format-List
}

$averageCorporateLocations = ([decimal]368 + [decimal]375) / [decimal]2
$dtc = $segments | Where-Object Segment -eq 'Direct-to-Consumer'
$dtcContributionPerAverageCorporateLocation = $dtc.Profit25 / $averageCorporateLocations
"DTC proxy: average corporate locations = {0}; contribution / average corporate location = {1:N1} thousand. This is not four-wall profit because DTC includes e-commerce and other retail." -f $averageCorporateLocations, $dtcContributionPerAverageCorporateLocation

"`nTTM owner-cash-flow bridge inputs before normalization (USD thousands):"
$ownerCashFlowBeforeBorrowing = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttmWorkingCapitalInvestment
"Net income {0} + D&A {1} - capex {2} - working-capital investment {3} = {4}" -f $ttm.NetIncome, $ttm.DA, $ttm.Capex, $ttmWorkingCapitalInvestment, $ownerCashFlowBeforeBorrowing
$normalizedOwnerCashFlowBeforeBorrowing = $normalizedTtmNetIncome + $ttm.DA - $ttm.Capex - $ttmWorkingCapitalInvestment
"Normalized net income {0} + D&A {1} - capex {2} - working-capital investment {3} = {4}" -f $normalizedTtmNetIncome, $ttm.DA, $ttm.Capex, $ttmWorkingCapitalInvestment, $normalizedOwnerCashFlowBeforeBorrowing

$totalCashRepurchases = [decimal](($cashRepurchases | Measure-Object -Sum).Sum)
$totalCashDividends = [decimal](($cashDividends | Measure-Object -Sum).Sum)
$shareReduction = $sharesAt20220129 - $sharesOutstandingAt20260908
$shareReductionPercent = Percent $shareReduction $sharesAt20220129
"`nCapital allocation from FY2021 through latest disclosed post-quarter activity (USD thousands):"
"Cash repurchases: {0}" -f $totalCashRepurchases
"Cash dividends: {0}" -f $totalCashDividends
"Outstanding share reduction: {0} - {1} = {2}, or {3:N2}%" -f $sharesAt20220129, $sharesOutstandingAt20260908, $shareReduction, $shareReductionPercent

$popMartGrossMargin = Percent $popMartGrossProfitRmb000 $popMartRevenueRmb000
"`nCompetitor cross-check:"
"Pop Mart FY2025 gross margin: {0} / {1} = {2:N2}%" -f $popMartGrossProfitRmb000, $popMartRevenueRmb000, $popMartGrossMargin
