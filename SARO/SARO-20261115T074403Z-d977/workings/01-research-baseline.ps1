# StandardAero (SARO) research-stage baseline calculations
# Source units are USD millions unless otherwise stated.
# Fiscal-year inputs: StandardAero 2025 Form 10-K and 2024 Form 10-K.
# 2021-2023 inputs: StandardAero 2024 registration statement audited statements.
# Interim inputs: StandardAero Form 10-Q for the nine months ended 2026-09-30.

$ErrorActionPreference = 'Stop'

# Known-result decimal arithmetic test required by the analytical policy.
$arithmeticTest = (([decimal]100 + [decimal]20) / [decimal]2)
if ($arithmeticTest -ne [decimal]60) { throw 'Decimal arithmetic smoke test failed.' }

$history = @(
    [pscustomobject]@{ Year = '2021'; Revenue = [decimal]3479.886; CostRevenue = [decimal]3063.411; OperatingIncome = [decimal]157.664; NetIncomeCommon = [decimal]-30.712; DA = [decimal]196.357; Capex = [decimal]36.568; PurchasedIntangibles = [decimal]29.152; SBC = [decimal]0; AR = [decimal]66.748; ContractAssets = [decimal]-175.609; Inventory = [decimal]-113.563; Prepaids = [decimal]29.077; APAccrued = [decimal]97.626; ContractLiabilities = [decimal]82.547 },
    [pscustomobject]@{ Year = '2022'; Revenue = [decimal]4150.478; CostRevenue = [decimal]3604.782; OperatingIncome = [decimal]262.632; NetIncomeCommon = [decimal]-21.000; DA = [decimal]195.223; Capex = [decimal]41.240; PurchasedIntangibles = [decimal]2.975; SBC = [decimal]0; AR = [decimal]-101.957; ContractAssets = [decimal]-79.733; Inventory = [decimal]-53.052; Prepaids = [decimal]-26.825; APAccrued = [decimal]95.060; ContractLiabilities = [decimal]4.439 },
    [pscustomobject]@{ Year = '2023'; Revenue = [decimal]4563.284; CostRevenue = [decimal]3927.965; OperatingIncome = [decimal]337.358; NetIncomeCommon = [decimal]-35.061; DA = [decimal]197.104; Capex = [decimal]55.129; PurchasedIntangibles = [decimal]30.180; SBC = [decimal]0; AR = [decimal]18.714; ContractAssets = [decimal]-130.101; Inventory = [decimal]-91.245; Prepaids = [decimal]26.262; APAccrued = [decimal]-25.743; ContractLiabilities = [decimal]137.353 },
    [pscustomobject]@{ Year = '2024'; Revenue = [decimal]5237.161; CostRevenue = [decimal]4483.019; OperatingIncome = [decimal]403.219; NetIncomeCommon = [decimal]10.974; DA = [decimal]187.080; Capex = [decimal]102.935; PurchasedIntangibles = [decimal]20.250; SBC = [decimal]17.376; AR = [decimal]-58.268; ContractAssets = [decimal]-92.368; Inventory = [decimal]-138.008; Prepaids = [decimal]5.231; APAccrued = [decimal]104.375; ContractLiabilities = [decimal]43.169 },
    [pscustomobject]@{ Year = '2025'; Revenue = [decimal]6062.513; CostRevenue = [decimal]5165.060; OperatingIncome = [decimal]551.069; NetIncomeCommon = [decimal]277.417; DA = [decimal]193.664; Capex = [decimal]82.408; PurchasedIntangibles = [decimal]30.403; SBC = [decimal]13.237; AR = [decimal]-73.722; ContractAssets = [decimal]-156.503; Inventory = [decimal]19.327; Prepaids = [decimal]-15.816; APAccrued = [decimal]41.385; ContractLiabilities = [decimal]11.296 }
)

$fy2025 = [ordered]@{ Revenue = [decimal]6062.513; NetIncome = [decimal]277.417; DA = [decimal]193.664; Capex = [decimal]82.408; WCInvestment = [decimal]174.033; PurchasedIntangibles = [decimal]30.403; SBC = [decimal]13.237; DebtProceeds = [decimal]715.000; DebtRepayments = [decimal]738.449; LongTermAgreementRepayments = [decimal]2.058; OperatingIncome = [decimal]551.069; PretaxIncome = [decimal]376.852; IncomeTax = [decimal]99.435 }
$ytd2026 = [ordered]@{ Revenue = [decimal]4783.999; NetIncome = [decimal]270.007; DA = [decimal]147.193; Capex = [decimal]67.343; WCInvestment = [decimal]336.675; PurchasedIntangibles = [decimal]180.595; SBC = [decimal]15.743; DebtProceeds = [decimal]455.000; DebtRepayments = [decimal]202.613; LongTermAgreementRepayments = [decimal]1.340; OperatingIncome = [decimal]472.645; PretaxIncome = [decimal]352.712; IncomeTax = [decimal]82.705 }
$ytd2025 = [ordered]@{ Revenue = [decimal]4462.493; NetIncome = [decimal]198.776; DA = [decimal]145.329; Capex = [decimal]66.733; WCInvestment = [decimal]342.757; PurchasedIntangibles = [decimal]30.000; SBC = [decimal]10.017; DebtProceeds = [decimal]545.000; DebtRepayments = [decimal]452.573; LongTermAgreementRepayments = [decimal]1.503; OperatingIncome = [decimal]401.835; PretaxIncome = [decimal]269.643; IncomeTax = [decimal]70.867 }

function Get-Ttm([string]$name) {
    return ([decimal]$fy2025[$name] + [decimal]$ytd2026[$name] - [decimal]$ytd2025[$name])
}

function Get-NetBorrowing($period) {
    return ([decimal]$period.DebtProceeds - [decimal]$period.DebtRepayments - [decimal]$period.LongTermAgreementRepayments)
}

function Get-Percent([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return [decimal]0 }
    return ($numerator / $denominator * [decimal]100)
}

$ttmRevenue = Get-Ttm 'Revenue'
$ttmNetIncome = Get-Ttm 'NetIncome'
$ttmDA = Get-Ttm 'DA'
$ttmCapex = Get-Ttm 'Capex'
$ttmWCInvestment = Get-Ttm 'WCInvestment'
$ttmPurchasedIntangibles = Get-Ttm 'PurchasedIntangibles'
$ttmSBC = Get-Ttm 'SBC'
$ttmOperatingIncome = Get-Ttm 'OperatingIncome'
$ttmPretaxIncome = Get-Ttm 'PretaxIncome'
$ttmIncomeTax = Get-Ttm 'IncomeTax'
$ttmNetBorrowing = (Get-NetBorrowing $fy2025) + (Get-NetBorrowing $ytd2026) - (Get-NetBorrowing $ytd2025)
$ttmOwnerCashPreFinancing = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmPurchasedIntangibles
$ttmOwnerCashAfterNetBorrowing = $ttmOwnerCashPreFinancing + $ttmNetBorrowing

$ttmRow = [pscustomobject]@{
    Year = 'TTM 2026-09-30'; Revenue = $ttmRevenue; CostRevenue = ([decimal]5165.060 + [decimal]4013.943 - [decimal]3785.429); OperatingIncome = $ttmOperatingIncome; NetIncomeCommon = $ttmNetIncome; DA = $ttmDA; Capex = $ttmCapex; PurchasedIntangibles = $ttmPurchasedIntangibles; SBC = $ttmSBC; WCInvestment = $ttmWCInvestment
}

$shareCover = [decimal]328.231433
$restrictedAwards = [decimal]5.823554
$q3Dilution = [decimal]331.051 - [decimal]324.960
$derivedDilutedShares = $shareCover - $restrictedAwards + $q3Dilution

$grossDebt = [decimal]2499.233
$cash = [decimal]191.329
$minimumOperatingCash = [decimal]100.000
$excessCash = $cash - $minimumOperatingCash
$debtNetOfExcessCash = $grossDebt - $excessCash

$operatingWorkingCapital = ([decimal]912.770 + [decimal]1335.587 + [decimal]752.715 + [decimal]34.251) - ([decimal]802.342 + [decimal]97.470 + [decimal]90.511 + [decimal]375.485)
$equity = [decimal]2801.163
$pointEndInvestedCapital = $grossDebt + $equity - $cash
$taxRate = $ttmIncomeTax / $ttmPretaxIncome
$nopat = $ttmOperatingIncome * ([decimal]1 - $taxRate)
$rawRoic = Get-Percent $nopat $pointEndInvestedCapital

Write-Output ('Arithmetic test: (100 + 20) / 2 = {0:N3}' -f $arithmeticTest)
Write-Output ''
Write-Output 'TTM bridge (USD millions)'
@('Revenue','NetIncome','DA','Capex','WCInvestment','PurchasedIntangibles','SBC') | ForEach-Object {
    [pscustomobject]@{
        Line = $_
        FY2025 = $fy2025[$_]
        YTD2026 = $ytd2026[$_]
        YTD2025 = $ytd2025[$_]
        TTM = (Get-Ttm $_)
        Recheck = ((Get-Ttm $_) - $fy2025[$_] - $ytd2026[$_] + $ytd2025[$_])
    }
} | Format-Table -AutoSize

Write-Output 'Historical ratios'
$ratioRows = foreach ($row in $history) {
    $wcInvestment = -($row.AR + $row.ContractAssets + $row.Inventory + $row.Prepaids + $row.APAccrued + $row.ContractLiabilities)
    [pscustomobject]@{
        Period = $row.Year
        GrossMarginPct = Get-Percent ($row.Revenue - $row.CostRevenue) $row.Revenue
        OperatingMarginPct = Get-Percent $row.OperatingIncome $row.Revenue
        NetMarginPct = Get-Percent $row.NetIncomeCommon $row.Revenue
        DAPctRevenue = Get-Percent $row.DA $row.Revenue
        CapexPctRevenue = Get-Percent $row.Capex $row.Revenue
        WCInvestment = $wcInvestment
        WCInvestmentPctRevenue = Get-Percent $wcInvestment $row.Revenue
        PurchasedIntangiblesPctRevenue = Get-Percent $row.PurchasedIntangibles $row.Revenue
        SBCPctRevenue = Get-Percent $row.SBC $row.Revenue
    }
}
$ratioRows += [pscustomobject]@{
    Period = $ttmRow.Year
    GrossMarginPct = Get-Percent ($ttmRow.Revenue - $ttmRow.CostRevenue) $ttmRow.Revenue
    OperatingMarginPct = Get-Percent $ttmRow.OperatingIncome $ttmRow.Revenue
    NetMarginPct = Get-Percent $ttmRow.NetIncomeCommon $ttmRow.Revenue
    DAPctRevenue = Get-Percent $ttmRow.DA $ttmRow.Revenue
    CapexPctRevenue = Get-Percent $ttmRow.Capex $ttmRow.Revenue
    WCInvestment = $ttmRow.WCInvestment
    WCInvestmentPctRevenue = Get-Percent $ttmRow.WCInvestment $ttmRow.Revenue
    PurchasedIntangiblesPctRevenue = Get-Percent $ttmRow.PurchasedIntangibles $ttmRow.Revenue
    SBCPctRevenue = Get-Percent $ttmRow.SBC $ttmRow.Revenue
}
$ratioRows | ForEach-Object {
    [pscustomobject]@{
        Period = $_.Period
        GrossMarginPct = [math]::Round($_.GrossMarginPct, 2)
        OperatingMarginPct = [math]::Round($_.OperatingMarginPct, 2)
        NetMarginPct = [math]::Round($_.NetMarginPct, 2)
        DAPctRevenue = [math]::Round($_.DAPctRevenue, 2)
        CapexPctRevenue = [math]::Round($_.CapexPctRevenue, 2)
        WCInvestment = [math]::Round($_.WCInvestment, 3)
        WCInvestmentPctRevenue = [math]::Round($_.WCInvestmentPctRevenue, 2)
        PurchasedIntangiblesPctRevenue = [math]::Round($_.PurchasedIntangiblesPctRevenue, 2)
        SBCPctRevenue = [math]::Round($_.SBCPctRevenue, 2)
    }
} | Format-Table -AutoSize

Write-Output 'Owner cash bridge (USD millions)'
[pscustomobject]@{
    NetIncomeCommon = $ttmNetIncome
    PlusDA = $ttmDA
    LessCapex = $ttmCapex
    LessWCInvestment = $ttmWCInvestment
    LessOtherReinvestmentPurchasedIntangibles = $ttmPurchasedIntangibles
    OwnerCashPreFinancing = $ttmOwnerCashPreFinancing
    PlusNetBorrowing = $ttmNetBorrowing
    OwnerCashAfterNetBorrowing = $ttmOwnerCashAfterNetBorrowing
} | Format-List

Write-Output 'Balance-sheet and share calculations'
[pscustomobject]@{
    CoverSharesAt2026_10_30 = $shareCover
    LessRestrictedAwardsInCoverShares = $restrictedAwards
    PlusQ3DilutiveIncrement = $q3Dilution
    DerivedDilutedShares = $derivedDilutedShares
    GrossDebt = $grossDebt
    Cash = $cash
    MinimumOperatingCashJudgment = $minimumOperatingCash
    ExcessCash = $excessCash
    DebtNetOfExcessCash = $debtNetOfExcessCash
    OperatingWorkingCapital = $operatingWorkingCapital
    OperatingWorkingCapitalPctRevenue = Get-Percent $operatingWorkingCapital $ttmRevenue
    PointEndInvestedCapital = $pointEndInvestedCapital
    TtmEffectiveTaxRatePct = Get-Percent $ttmIncomeTax $ttmPretaxIncome
    TtmOperatingNOPAT = $nopat
    RawPointEndROICPct = $rawRoic
} | Format-List

Write-Output 'Segment calculations (USD millions)'
$engineRevenue2025 = [decimal]5353.953
$engineRevenue2024 = [decimal]4644.739
$engineEbitda2025 = [decimal]706.883
$engineEbitda2024 = [decimal]610.906
$crsRevenue2025 = [decimal]708.560
$crsRevenue2024 = [decimal]592.422
$crsEbitda2025 = [decimal]202.704
$crsEbitda2024 = [decimal]154.734
@(
    [pscustomobject]@{ Segment = 'Engine Services'; Revenue2025 = $engineRevenue2025; Revenue2024 = $engineRevenue2024; SegmentAdjustedEBITDA2025 = $engineEbitda2025; SegmentAdjustedEBITDA2024 = $engineEbitda2024; Margin2025Pct = Get-Percent $engineEbitda2025 $engineRevenue2025; Margin2024Pct = Get-Percent $engineEbitda2024 $engineRevenue2024 },
    [pscustomobject]@{ Segment = 'Component Repair Services'; Revenue2025 = $crsRevenue2025; Revenue2024 = $crsRevenue2024; SegmentAdjustedEBITDA2025 = $crsEbitda2025; SegmentAdjustedEBITDA2024 = $crsEbitda2024; Margin2025Pct = Get-Percent $crsEbitda2025 $crsRevenue2025; Margin2024Pct = Get-Percent $crsEbitda2024 $crsRevenue2024 },
    [pscustomobject]@{ Segment = 'Corporate / unallocated'; Revenue2025 = [decimal]0; Revenue2024 = [decimal]0; SegmentAdjustedEBITDA2025 = [decimal]-101.414; SegmentAdjustedEBITDA2024 = [decimal]-75.108; Margin2025Pct = [decimal]0; Margin2024Pct = [decimal]0 }
) | ForEach-Object {
    [pscustomobject]@{
        Segment = $_.Segment
        Revenue2025 = $_.Revenue2025
        Revenue2024 = $_.Revenue2024
        SegmentAdjustedEBITDA2025 = $_.SegmentAdjustedEBITDA2025
        SegmentAdjustedEBITDA2024 = $_.SegmentAdjustedEBITDA2024
        Margin2025Pct = [math]::Round($_.Margin2025Pct, 2)
        Margin2024Pct = [math]::Round($_.Margin2024Pct, 2)
    }
} | Format-Table -AutoSize

Write-Output 'Potential one-offs: TTM construction (USD millions; SBC shown but not normalized)'
$oneOffs = @(
    [pscustomobject]@{ Line = 'Business transformation'; FY2025 = [decimal]26.028; YTD2026 = [decimal]10.320; YTD2025 = [decimal]21.433 },
    [pscustomobject]@{ Line = 'Stock compensation'; FY2025 = [decimal]13.237; YTD2026 = [decimal]15.743; YTD2025 = [decimal]10.017 },
    [pscustomobject]@{ Line = 'Integration and severance'; FY2025 = [decimal]5.601; YTD2026 = [decimal]0.801; YTD2025 = [decimal]4.631 },
    [pscustomobject]@{ Line = 'Other company adjustments'; FY2025 = [decimal]13.820; YTD2026 = [decimal]11.275; YTD2025 = [decimal]15.179 }
)
$oneOffs | ForEach-Object {
    [pscustomobject]@{
        Line = $_.Line
        FY2025 = $_.FY2025
        YTD2026 = $_.YTD2026
        YTD2025 = $_.YTD2025
        TTM = $_.FY2025 + $_.YTD2026 - $_.YTD2025
    }
} | Format-Table -AutoSize

Write-Output 'Guidance midpoints and implied Q4 revenue (USD millions)'
$guidanceLow = [decimal]6525
$guidanceHigh = [decimal]6645
$guidanceMid = ($guidanceLow + $guidanceHigh) / [decimal]2
[pscustomobject]@{
    FY2026RevenueLow = $guidanceLow
    FY2026RevenueHigh = $guidanceHigh
    FY2026RevenueMidpoint = $guidanceMid
    ImpliedQ4RevenueAtLow = $guidanceLow - $ytd2026.Revenue
    ImpliedQ4RevenueAtMidpoint = $guidanceMid - $ytd2026.Revenue
    ImpliedQ4RevenueAtHigh = $guidanceHigh - $ytd2026.Revenue
} | Format-List

Write-Output 'Unit-economics and scale proxies'
$customerCountApprox = [decimal]5000
$employeeCountApprox = [decimal]8000
$openWorkOrderRevenue = [decimal]1537.4
$openWorkOrderCosts = [decimal]1366.4
$consolidatedRevenueIncrease = [decimal]6062.513 - [decimal]5237.161
$consolidatedAdjustedEbitdaIncrease = [decimal]808.173 - [decimal]690.532
$segmentRevenueIncrease = ($engineRevenue2025 + $crsRevenue2025) - ($engineRevenue2024 + $crsRevenue2024)
$segmentAdjustedEbitdaIncrease = ($engineEbitda2025 + $crsEbitda2025) - ($engineEbitda2024 + $crsEbitda2024)
[pscustomobject]@{
    FY2025RevenuePerApproxCustomer = [decimal]6062.513 / $customerCountApprox
    FY2025RevenuePerApproxEmployee = [decimal]6062.513 / $employeeCountApprox
    OpenWorkOrderRevenue = $openWorkOrderRevenue
    OpenWorkOrderAccumulatedCost = $openWorkOrderCosts
    OpenWorkOrderImpliedGrossProfit = $openWorkOrderRevenue - $openWorkOrderCosts
    OpenWorkOrderImpliedGrossMarginPct = Get-Percent ($openWorkOrderRevenue - $openWorkOrderCosts) $openWorkOrderRevenue
    ConsolidatedIncrementalAdjustedEBITDAMargin2025Pct = Get-Percent $consolidatedAdjustedEbitdaIncrease $consolidatedRevenueIncrease
    PreCorporateSegmentIncrementalAdjustedEBITDAMargin2025Pct = Get-Percent $segmentAdjustedEbitdaIncrease $segmentRevenueIncrease
} | Format-List
