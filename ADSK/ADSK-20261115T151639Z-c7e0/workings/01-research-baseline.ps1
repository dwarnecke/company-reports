$ErrorActionPreference = 'Stop'

# ADSK research-stage calculation bridge.
# All monetary inputs are USD millions except per-share amounts and ratios.
# Filing inputs are stated here so later stages can alter and rerun them.

# Small known calculation test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }

$fy = @(
    [pscustomobject]@{ Year='FY2022'; Revenue=[decimal]4386; OperatingIncome=[decimal]618; NetIncome=[decimal]497; DA=[decimal]148; Capex=[decimal]56; WorkingCapitalInvestment=[decimal]-217; SBC=[decimal]559 },
    [pscustomobject]@{ Year='FY2023'; Revenue=[decimal]5005; OperatingIncome=[decimal]989; NetIncome=[decimal]823; DA=[decimal]150; Capex=[decimal]40; WorkingCapitalInvestment=[decimal]-692; SBC=[decimal]660 },
    [pscustomobject]@{ Year='FY2024'; Revenue=[decimal]5497; OperatingIncome=[decimal]1128; NetIncome=[decimal]906; DA=[decimal]139; Capex=[decimal]31; WorkingCapitalInvestment=[decimal]451; SBC=[decimal]703 },
    [pscustomobject]@{ Year='FY2025'; Revenue=[decimal]6131; OperatingIncome=[decimal]1354; NetIncome=[decimal]1112; DA=[decimal]180; Capex=[decimal]40; WorkingCapitalInvestment=[decimal]458; SBC=[decimal]686 },
    [pscustomobject]@{ Year='FY2026'; Revenue=[decimal]7206; OperatingIncome=[decimal]1578; NetIncome=[decimal]1124; DA=[decimal]195; Capex=[decimal]43; WorkingCapitalInvestment=[decimal]501; SBC=[decimal]788 }
)

# Latest fiscal year + current YTD - prior-year YTD.
$bridge = @(
    [pscustomobject]@{ Line='Revenue'; LatestFY=[decimal]7206; CurrentYTD=[decimal]3980; PriorYTD=[decimal]3396 },
    [pscustomobject]@{ Line='Net income'; LatestFY=[decimal]1124; CurrentYTD=[decimal]983; PriorYTD=[decimal]465 },
    [pscustomobject]@{ Line='D&A'; LatestFY=[decimal]195; CurrentYTD=[decimal]101; PriorYTD=[decimal]95 },
    [pscustomobject]@{ Line='Capital expenditures'; LatestFY=[decimal]43; CurrentYTD=[decimal]31; PriorYTD=[decimal]17 },
    [pscustomobject]@{ Line='Working-capital investment'; LatestFY=[decimal]501; CurrentYTD=[decimal]310; PriorYTD=[decimal]326 },
    [pscustomobject]@{ Line='Stock-based compensation'; LatestFY=[decimal]788; CurrentYTD=[decimal]339; PriorYTD=[decimal]421 },
    [pscustomobject]@{ Line='Operating income'; LatestFY=[decimal]1578; CurrentYTD=[decimal]1140; PriorYTD=[decimal]677 },
    [pscustomobject]@{ Line='Restructuring charges'; LatestFY=[decimal]216; CurrentYTD=[decimal]29; PriorYTD=[decimal]111 }
)

# Recheck YTD working-capital cash effects from cash-flow-statement components.
# A negative cash effect is a positive investment.
$wcCurrentCashEffect = [decimal]753 - [decimal]253 - [decimal]408 - [decimal]434 + [decimal]32
$wcPriorCashEffect = [decimal]476 - [decimal]539 + [decimal]17 - [decimal]287 + [decimal]7
if ($wcCurrentCashEffect -ne [decimal]-310) { throw 'Current YTD working-capital recheck failed.' }
if ($wcPriorCashEffect -ne [decimal]-326) { throw 'Prior YTD working-capital recheck failed.' }

Write-Output 'DECIMAL SELF-TEST'
Write-Output ("2 + 3 = {0}" -f $known)

Write-Output "`nTRAILING-TWELVE-MONTH BRIDGE (USD millions)"
$ttmByLine = @{}
$ttmOutput = foreach ($row in $bridge) {
    $ttm = $row.LatestFY + $row.CurrentYTD - $row.PriorYTD
    $ttmByLine[$row.Line] = $ttm
    [pscustomobject]@{
        Line = $row.Line
        LatestFY = $row.LatestFY
        CurrentYTD = $row.CurrentYTD
        PriorYTD = $row.PriorYTD
        TTM = $ttm
    }
}
$ttmOutput | Format-Table -AutoSize

$ttmRevenue = [decimal]$ttmByLine['Revenue']
$ttmRawOwnerCashBeforeOtherReinvestment = [decimal]$ttmByLine['Net income'] + [decimal]$ttmByLine['D&A'] - [decimal]$ttmByLine['Capital expenditures'] - [decimal]$ttmByLine['Working-capital investment']

Write-Output "`nTTM CHECKS"
[pscustomobject]@{
    OperatingMarginPct = [math]::Round(([decimal]$ttmByLine['Operating income'] / $ttmRevenue) * 100, 3)
    NetMarginPct = [math]::Round(([decimal]$ttmByLine['Net income'] / $ttmRevenue) * 100, 3)
    RawOwnerCashBeforeOtherReinvestmentAndNetBorrowing = $ttmRawOwnerCashBeforeOtherReinvestment
    CurrentYTDWorkingCapitalCashEffect = $wcCurrentCashEffect
    PriorYTDWorkingCapitalCashEffect = $wcPriorCashEffect
} | Format-List

$latestCoverShares = [decimal]209
$h1DilutiveIncrement = [decimal]212 - [decimal]211
$valuationDilutedShareEstimate = $latestCoverShares + $h1DilutiveIncrement
Write-Output "`nVALUATION-DATE SHARE ESTIMATE (millions)"
[pscustomobject]@{
    CoverSharesAt2026_08_21 = $latestCoverShares
    H1WeightedDilutedLessBasic = $h1DilutiveIncrement
    EstimatedDilutedShares = $valuationDilutedShareEstimate
} | Format-List

Write-Output "`nFIVE-YEAR HISTORY AND RATIOS"
$historyOutput = $fy | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        OpMarginPct = [math]::Round(($_.OperatingIncome / $_.Revenue) * 100, 3)
        NetMarginPct = [math]::Round(($_.NetIncome / $_.Revenue) * 100, 3)
        DAPct = [math]::Round(($_.DA / $_.Revenue) * 100, 3)
        CapexPct = [math]::Round(($_.Capex / $_.Revenue) * 100, 3)
        WCInvestmentPct = [math]::Round(($_.WorkingCapitalInvestment / $_.Revenue) * 100, 3)
        SBCPct = [math]::Round(($_.SBC / $_.Revenue) * 100, 3)
    }
}
$historyOutput | Format-Table -AutoSize

# Mechanical policy bridge. Intangible purchases are identified reinvestment.
# Strategic-investment purchases are not deducted here because their carrying-value
# asset is stated separately below; this avoids counting them twice.
$ttmIntangiblePurchases = [decimal]33 + [decimal]16 - [decimal]14
$ttmNetBorrowing = ([decimal]499 - [decimal]300) + ([decimal]993 - [decimal]0) - ([decimal]499 - [decimal]300)
$ttmOwnerCashAfterIdentifiedReinvestmentAndNetBorrowing = $ttmRawOwnerCashBeforeOtherReinvestment - $ttmIntangiblePurchases + $ttmNetBorrowing
Write-Output "`nMECHANICAL OWNER-CASH BRIDGE (unnormalized; USD millions)"
[pscustomobject]@{
    NetIncome = [decimal]$ttmByLine['Net income']
    PlusDA = [decimal]$ttmByLine['D&A']
    LessCapex = [decimal]$ttmByLine['Capital expenditures']
    LessWorkingCapitalInvestment = [decimal]$ttmByLine['Working-capital investment']
    LessIntangiblePurchases = $ttmIntangiblePurchases
    PlusNetBorrowing = $ttmNetBorrowing
    MechanicalOwnerCash = $ttmOwnerCashAfterIdentifiedReinvestmentAndNetBorrowing
} | Format-List

# Post-quarter MaintainX funding bridge. The September notes refinanced the term loan,
# so refinancing has no net principal effect on this liquidity bridge.
$julyCash = [decimal]4098
$julyCurrentMarketable = [decimal]57
$julyLongTermMarketable = [decimal]202
$maintainXConsiderationNetCash = [decimal]3530
$termBorrowing = [decimal]1000
$minimumOperatingLiquidity = [decimal]1500
$strategicInvestmentsCarryingValue = [decimal]392
$postDealLiquid = $julyCash + $julyCurrentMarketable + $julyLongTermMarketable + $termBorrowing - $maintainXConsiderationNetCash
$excessLiquid = $postDealLiquid - $minimumOperatingLiquidity

Write-Output "`nPOST-DEAL LIQUIDITY (approximate; USD millions)"
[pscustomobject]@{
    JulyCashAndMarketable = $julyCash + $julyCurrentMarketable + $julyLongTermMarketable
    TermBorrowing = $termBorrowing
    MaintainXConsiderationNetCash = $maintainXConsiderationNetCash
    ApproximatePostDealLiquid = $postDealLiquid
    MinimumOperatingLiquidityJudgment = $minimumOperatingLiquidity
    ApproximateExcessLiquid = $excessLiquid
    StrategicInvestmentsSeparatelyValued = $strategicInvestmentsCarryingValue
} | Format-List

$debt = @(
    [pscustomobject]@{ Instrument='Commercial paper'; Principal=[decimal]1000; Maturity='within 364 days of July 2026' },
    [pscustomobject]@{ Instrument='3.50% senior notes'; Principal=[decimal]500; Maturity='2027-06-15' },
    [pscustomobject]@{ Instrument='5.05% senior notes'; Principal=[decimal]500; Maturity='2029-09' },
    [pscustomobject]@{ Instrument='2.85% senior notes'; Principal=[decimal]500; Maturity='2030-01-15' },
    [pscustomobject]@{ Instrument='2.40% senior notes'; Principal=[decimal]1000; Maturity='2031-12-15' },
    [pscustomobject]@{ Instrument='5.65% senior notes'; Principal=[decimal]500; Maturity='2033-09' },
    [pscustomobject]@{ Instrument='5.30% senior notes'; Principal=[decimal]500; Maturity='2035-06-15' }
)
$grossDebt = ($debt | Measure-Object -Property Principal -Sum).Sum
Write-Output "`nPOST-REFINANCING DEBT (USD millions)"
$debt | Format-Table -AutoSize
Write-Output ("Gross debt = {0}" -f $grossDebt)
Write-Output ("Approximate net debt after post-deal liquid assets = {0}" -f ($grossDebt - $postDealLiquid))

# Capital-allocation totals and share-count effects.
$fiveYearBuybacks = [decimal]1079 + [decimal]1101 + [decimal]795 + [decimal]852 + [decimal]1402
$fiveYearSBC = [decimal]559 + [decimal]660 + [decimal]703 + [decimal]686 + [decimal]788
$acquisitionSpendThroughMaintainX = [decimal]1250 + [decimal]96 + [decimal]70 + [decimal]825 + [decimal]0 + [decimal]55 + [decimal]3530
Write-Output "`nCAPITAL ALLOCATION CHECKS (USD millions)"
[pscustomobject]@{
    FiveYearBuybacks = $fiveYearBuybacks
    FiveYearSBCExpense = $fiveYearSBC
    BuybacksLessSBCExpense = $fiveYearBuybacks - $fiveYearSBC
    AcquisitionSpendFY2022ThroughMaintainX = $acquisitionSpendThroughMaintainX
    FY2022DilutedWeightedShares = [decimal]222
    FY2026DilutedWeightedShares = [decimal]215
    LatestCoverShares = [decimal]209
} | Format-List

# Comparable-company margins are company-wide and not market shares.
$comparables = @(
    [pscustomobject]@{ Company='Autodesk'; Revenue=[decimal]7206; OperatingIncome=[decimal]1578 },
    [pscustomobject]@{ Company='Bentley Systems'; Revenue=[decimal]1501.8; OperatingIncome=[decimal]362.6 },
    [pscustomobject]@{ Company='Procore'; Revenue=[decimal]1322.5; OperatingIncome=[decimal]-124.3 },
    [pscustomobject]@{ Company='PTC'; Revenue=[decimal]2739.2; OperatingIncome=[decimal]982.385 },
    [pscustomobject]@{ Company='Dassault Systemes (EUR)'; Revenue=[decimal]6240; OperatingIncome=[decimal]1350 }
)
Write-Output "`nCOMPANY-WIDE COMPARABLE ECONOMICS"
$comparables | ForEach-Object {
    [pscustomobject]@{
        Company=$_.Company
        Revenue=$_.Revenue
        OperatingIncome=$_.OperatingIncome
        OperatingMarginPct=[math]::Round(($_.OperatingIncome / $_.Revenue) * 100, 3)
    }
} | Format-Table -AutoSize

$products = @(
    [pscustomobject]@{ ProductFamily='AECO'; Revenue=[decimal]3583 },
    [pscustomobject]@{ ProductFamily='AutoCAD and AutoCAD LT'; Revenue=[decimal]1787 },
    [pscustomobject]@{ ProductFamily='Manufacturing'; Revenue=[decimal]1379 },
    [pscustomobject]@{ ProductFamily='Media and Entertainment'; Revenue=[decimal]332 },
    [pscustomobject]@{ ProductFamily='Other'; Revenue=[decimal]125 }
)
Write-Output "`nFY2026 AUTODESK PRODUCT-FAMILY MIX"
$products | ForEach-Object {
    [pscustomobject]@{
        ProductFamily=$_.ProductFamily
        Revenue=$_.Revenue
        RevenueSharePct=[math]::Round(($_.Revenue / [decimal]7206) * 100, 3)
    }
} | Format-Table -AutoSize

Write-Output "`nFY2026 REVENUE UNIT-ECONOMICS PROXIES"
[pscustomobject]@{
    SubscriptionAndMaintenancePctRevenue = [math]::Round(([decimal]6776 / [decimal]7206) * 100, 3)
    GrossProfitPerRevenueDollar = [math]::Round([decimal]6556 / [decimal]7206, 4)
    OperatingIncomePerRevenueDollar = [math]::Round([decimal]1578 / [decimal]7206, 4)
    NetIncomePerRevenueDollar = [math]::Round([decimal]1124 / [decimal]7206, 4)
    CapexPerRevenueDollar = [math]::Round([decimal]43 / [decimal]7206, 4)
    SBCPerRevenueDollar = [math]::Round([decimal]788 / [decimal]7206, 4)
} | Format-List

# End-of-period company-level return proxy; not a customer-cohort return.
$fy2026EffectiveTaxRate = [decimal]479 / [decimal]1603
$fy2026Nopat = [decimal]1578 * ([decimal]1 - $fy2026EffectiveTaxRate)
$fy2026Liquid = [decimal]2249 + [decimal]348 + [decimal]376
$fy2026ExcessLiquid = $fy2026Liquid - [decimal]1500
$fy2026AdjustedEndCapital = [decimal]2483 + [decimal]3045 - $fy2026ExcessLiquid - [decimal]346
Write-Output "`nFY2026 END-CAPITAL RETURN PROXY (judgment-dependent)"
[pscustomobject]@{
    EffectiveTaxRatePct = [math]::Round($fy2026EffectiveTaxRate * 100, 3)
    NOPAT = [math]::Round($fy2026Nopat, 1)
    DebtPlusEquity = [decimal]2483 + [decimal]3045
    LessExcessLiquidUsing1500Minimum = $fy2026ExcessLiquid
    LessStrategicInvestments = [decimal]346
    AdjustedEndCapital = $fy2026AdjustedEndCapital
    NOPATReturnOnAdjustedEndCapitalPct = [math]::Round(($fy2026Nopat / $fy2026AdjustedEndCapital) * 100, 3)
} | Format-List
