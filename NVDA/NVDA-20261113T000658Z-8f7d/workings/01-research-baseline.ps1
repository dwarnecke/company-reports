# NVIDIA research-stage baseline calculations
# All monetary inputs are USD millions; shares are millions.
# Primary inputs: NVIDIA FY2026 and FY2024 Forms 10-K and FY2027 Q2 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-value arithmetic check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal arithmetic test: 2 + 3 = $known (PASS)"

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return [decimal]100 * $Numerator / $Denominator
}

# Fiscal-year history. Working-capital investment is the sign-reversed sum of
# cash-flow-statement changes in operating assets and liabilities, so a cash
# outflow/investment is shown as positive.
$history = @(
    [pscustomobject]@{ FY='FY2022'; Revenue=[decimal]26914; GrossProfit=[decimal]17475; OperatingIncome=[decimal]10041; NetIncome=[decimal]9752;  Capex=[decimal]976;  DA=[decimal]1174; WCInvestment=[decimal]3363;  SBC=[decimal]2004 },
    [pscustomobject]@{ FY='FY2023'; Revenue=[decimal]26974; GrossProfit=[decimal]15356; OperatingIncome=[decimal]4224;  NetIncome=[decimal]4368;  Capex=[decimal]1833; DA=[decimal]1544; WCInvestment=[decimal]2207;  SBC=[decimal]2710 },
    [pscustomobject]@{ FY='FY2024'; Revenue=[decimal]60922; GrossProfit=[decimal]44301; OperatingIncome=[decimal]32972; NetIncome=[decimal]29760; Capex=[decimal]1069; DA=[decimal]1508; WCInvestment=[decimal]3722;  SBC=[decimal]3549 },
    [pscustomobject]@{ FY='FY2025'; Revenue=[decimal]130497;GrossProfit=[decimal]97858; OperatingIncome=[decimal]81453; NetIncome=[decimal]72880; Capex=[decimal]3236; DA=[decimal]1864; WCInvestment=[decimal]9383;  SBC=[decimal]4737 },
    [pscustomobject]@{ FY='FY2026'; Revenue=[decimal]215938;GrossProfit=[decimal]153463;OperatingIncome=[decimal]130387;NetIncome=[decimal]120067;Capex=[decimal]6042; DA=[decimal]2843; WCInvestment=[decimal]15949; SBC=[decimal]6386 }
)

Write-Output "`nFive-year history and ratios"
$history | ForEach-Object {
    [pscustomobject]@{
        FY = $_.FY
        Revenue = $_.Revenue
        GrossMarginPct = [math]::Round([double](Pct $_.GrossProfit $_.Revenue), 2)
        OperatingMarginPct = [math]::Round([double](Pct $_.OperatingIncome $_.Revenue), 2)
        NetMarginPct = [math]::Round([double](Pct $_.NetIncome $_.Revenue), 2)
        CapexPctRevenue = [math]::Round([double](Pct $_.Capex $_.Revenue), 2)
        DAPctRevenue = [math]::Round([double](Pct $_.DA $_.Revenue), 2)
        WCInvestmentPctRevenue = [math]::Round([double](Pct $_.WCInvestment $_.Revenue), 2)
        SBCPctRevenue = [math]::Round([double](Pct $_.SBC $_.Revenue), 2)
    }
} | Format-Table -AutoSize

# TTM = FY2026 + current H1 FY2027 - prior H1 FY2026.
$fy = [ordered]@{
    Revenue=[decimal]215938; GrossProfit=[decimal]153463; OperatingIncome=[decimal]130387
    NetIncome=[decimal]120067; DA=[decimal]2843; Capex=[decimal]6042
    WCCashEffect=[decimal]-15949; SBC=[decimal]6386; DebtIssued=[decimal]0; DebtRepaid=[decimal]0
}
$currentYtd = [ordered]@{
    Revenue=[decimal]177837; GrossProfit=[decimal]133299; OperatingIncome=[decimal]117270
    NetIncome=[decimal]118010; DA=[decimal]2124; Capex=[decimal]4434
    WCCashEffect=[decimal]-27164; SBC=[decimal]3954; DebtIssued=[decimal]24896; DebtRepaid=[decimal]0
}
$priorYtd = [ordered]@{
    Revenue=[decimal]90805; GrossProfit=[decimal]60521; OperatingIncome=[decimal]50078
    NetIncome=[decimal]45197; DA=[decimal]1280; Capex=[decimal]3122
    WCCashEffect=[decimal]-2368; SBC=[decimal]3099; DebtIssued=[decimal]0; DebtRepaid=[decimal]0
}

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) {
    $ttm[$key] = [decimal]$fy[$key] + [decimal]$currentYtd[$key] - [decimal]$priorYtd[$key]
}
$ttmWCInvestment = -[decimal]$ttm.WCCashEffect
$ttmNetBorrowing = [decimal]$ttm.DebtIssued - [decimal]$ttm.DebtRepaid

Write-Output "`nTTM bridge inputs"
foreach ($line in @('Revenue','NetIncome','DA','Capex','SBC')) {
    [pscustomobject]@{
        Line = $line
        LatestFY = $fy[$line]
        CurrentYTD = $currentYtd[$line]
        PriorYTD = $priorYtd[$line]
        TTM = $ttm[$line]
    }
}
[pscustomobject]@{
    Line = 'WorkingCapitalInvestment'
    LatestFY = -$fy.WCCashEffect
    CurrentYTD = -$currentYtd.WCCashEffect
    PriorYTD = -$priorYtd.WCCashEffect
    TTM = $ttmWCInvestment
} | Format-Table -AutoSize

Write-Output "`nTTM margins and reinvestment ratios"
[pscustomobject]@{
    GrossMarginPct = [math]::Round([double](Pct $ttm.GrossProfit $ttm.Revenue), 2)
    OperatingMarginPct = [math]::Round([double](Pct $ttm.OperatingIncome $ttm.Revenue), 2)
    NetMarginPct = [math]::Round([double](Pct $ttm.NetIncome $ttm.Revenue), 2)
    CapexPctRevenue = [math]::Round([double](Pct $ttm.Capex $ttm.Revenue), 2)
    DAPctRevenue = [math]::Round([double](Pct $ttm.DA $ttm.Revenue), 2)
    WCInvestmentPctRevenue = [math]::Round([double](Pct $ttmWCInvestment $ttm.Revenue), 2)
    SBCPctRevenue = [math]::Round([double](Pct $ttm.SBC $ttm.Revenue), 2)
    NetBorrowing = $ttmNetBorrowing
} | Format-List

Write-Output "`nTTM economics per `$100 revenue"
[pscustomobject]@{
    Revenue = [decimal]100
    GrossProfit = [math]::Round([double](Pct $ttm.GrossProfit $ttm.Revenue), 2)
    OperatingIncome = [math]::Round([double](Pct $ttm.OperatingIncome $ttm.Revenue), 2)
    NetIncome = [math]::Round([double](Pct $ttm.NetIncome $ttm.Revenue), 2)
    DA = [math]::Round([double](Pct $ttm.DA $ttm.Revenue), 2)
    Capex = [math]::Round([double](Pct $ttm.Capex $ttm.Revenue), 2)
    WorkingCapitalInvestment = [math]::Round([double](Pct $ttmWCInvestment $ttm.Revenue), 2)
    SBCExpense = [math]::Round([double](Pct $ttm.SBC $ttm.Revenue), 2)
} | Format-List

# Incremental operating economics.
$fyRevenueDelta = [decimal]215938 - [decimal]130497
$fyConsolidatedOpDelta = [decimal]130387 - [decimal]81453
$fySegmentOpDelta = [decimal]139297 - [decimal]87960
$h1RevenueDelta = [decimal]177837 - [decimal]90805
$h1ConsolidatedOpDelta = [decimal]117270 - [decimal]50078
$h1SegmentOpDelta = [decimal]122871 - [decimal]54299
$h1AdjustedOpDelta = $h1ConsolidatedOpDelta - [decimal]4500 # removes H20 non-recurrence benefit

Write-Output "`nIncremental margins"
[pscustomobject]@{
    Period='FY2026 vs FY2025'; RevenueDelta=$fyRevenueDelta
    ConsolidatedOpIncomeDelta=$fyConsolidatedOpDelta
    ConsolidatedIncrementalMarginPct=[math]::Round([double](Pct $fyConsolidatedOpDelta $fyRevenueDelta),2)
    SegmentIncrementalMarginPct=[math]::Round([double](Pct $fySegmentOpDelta $fyRevenueDelta),2)
} , [pscustomobject]@{
    Period='H1 FY2027 vs H1 FY2026'; RevenueDelta=$h1RevenueDelta
    ConsolidatedOpIncomeDelta=$h1ConsolidatedOpDelta
    ConsolidatedIncrementalMarginPct=[math]::Round([double](Pct $h1ConsolidatedOpDelta $h1RevenueDelta),2)
    SegmentIncrementalMarginPct=[math]::Round([double](Pct $h1SegmentOpDelta $h1RevenueDelta),2)
} , [pscustomobject]@{
    Period='H1 adjusted for $4.5bn H20 nonrecurrence'; RevenueDelta=$h1RevenueDelta
    ConsolidatedOpIncomeDelta=$h1AdjustedOpDelta
    ConsolidatedIncrementalMarginPct=[math]::Round([double](Pct $h1AdjustedOpDelta $h1RevenueDelta),2)
    SegmentIncrementalMarginPct=$null
} | Format-Table -AutoSize

# TTM volatile/identified items.
$ttmEquityGains = [decimal]8918 + [decimal]23707 - [decimal]2073
$ttmAcquisitionCosts = [decimal]527 + [decimal]469 - [decimal]263
$ttmNetInventoryProvision = ([decimal]7200-[decimal]1500) + ([decimal]2100-[decimal]280) - ([decimal]6300-[decimal]937)
$ttmEquityImpairments = [decimal]101 + [decimal]150 - [decimal]18

Write-Output "`nTTM identified volatile/one-off items"
[pscustomobject]@{ Item='Equity-security gains, net'; Amount=$ttmEquityGains },
[pscustomobject]@{ Item='Acquisition-related and other costs'; Amount=$ttmAcquisitionCosts },
[pscustomobject]@{ Item='Net inventory/excess-purchase provisions'; Amount=$ttmNetInventoryProvision },
[pscustomobject]@{ Item='Impairments/unrealized losses within net equity gains'; Amount=$ttmEquityImpairments },
[pscustomobject]@{ Item='H200 export-control charge (included in inventory provisions)'; Amount=[decimal]400 } |
    Format-Table -AutoSize

# Provisional owner-cash bridge using reported (not yet normalized) net income.
# Equity-security purchases are excluded from operating reinvestment because the
# resulting securities are separately valued non-operating assets. Groq license
# cash and acquisitions support the operating business and are included once as
# other identified reinvestment.
$ttmGroqLicenseCash = [decimal]13000 + [decimal]2944 - [decimal]0
$ttmAcquisitionCash = [decimal]1535 + [decimal]298 - [decimal]677
$reportedOwnerCashBeforeNormalization = [decimal]$ttm.NetIncome + [decimal]$ttm.DA -
    [decimal]$ttm.Capex - $ttmWCInvestment - $ttmGroqLicenseCash - $ttmAcquisitionCash +
    $ttmNetBorrowing

Write-Output "`nProvisional TTM owner-cash bridge (reported NI; before normalization)"
[pscustomobject]@{
    ReportedNetIncome=$ttm.NetIncome
    PlusDA=$ttm.DA
    LessCapex=-$ttm.Capex
    LessWorkingCapitalInvestment=-$ttmWCInvestment
    LessGroqLicenseCash=-$ttmGroqLicenseCash
    LessAcquisitionCash=-$ttmAcquisitionCash
    PlusNetBorrowing=$ttmNetBorrowing
    ReportedOwnerCashBeforeNormalization=$reportedOwnerCashBeforeNormalization
} | Format-List

# Latest liquidity and dilution judgments.
$cashAndDebtSecurities = [decimal]22443 + [decimal]34143
$minimumOperatingLiquidity = [decimal]10000
$excessCashAndDebtSecurities = $cashAndDebtSecurities - $minimumOperatingLiquidity
$unrestrictedMarketableEquity = [decimal]42783 - [decimal]36900
$immediatelyAccessibleExcessAssets = $excessCashAndDebtSecurities + $unrestrictedMarketableEquity
$dilutedShareCount = [decimal]24100 + [decimal]95

Write-Output "`nBalance-sheet and share-count derivations"
[pscustomobject]@{
    CashAndMarketableDebtSecurities=$cashAndDebtSecurities
    MinimumOperatingLiquidityJudgment=$minimumOperatingLiquidity
    ExcessCashAndDebtSecurities=$excessCashAndDebtSecurities
    MarketableEquitySecurities=[decimal]42783
    ShortTermLockedMarketableEquity=[decimal]36900
    UnrestrictedMarketableEquity=$unrestrictedMarketableEquity
    ImmediatelyAccessibleExcessAssets=$immediatelyAccessibleExcessAssets
    DebtPrincipal=[decimal]33500
    CoverSharesAt2026_08_21=[decimal]24100
    Q2DilutiveAwards=[decimal]95
    ValuationDilutedSharesJudgment=$dilutedShareCount
} | Format-List

# Cash capital allocation. H1 FY2027 dividends reflect a rise to $0.25 per
# quarterly share; employee-tax withholding on vested awards is separate.
$fiveYearBuybacks = [decimal]0 + [decimal]10039 + [decimal]9533 + [decimal]33706 + [decimal]40086
$fiveYearDividends = [decimal]399 + [decimal]398 + [decimal]395 + [decimal]834 + [decimal]974
$fiveYearCapex = [decimal]976 + [decimal]1833 + [decimal]1069 + [decimal]3236 + [decimal]6042

Write-Output "`nCapital-allocation totals"
[pscustomobject]@{
    FY2022ToFY2026Buybacks=$fiveYearBuybacks
    FY2022ToFY2026Dividends=$fiveYearDividends
    FY2022ToFY2026Capex=$fiveYearCapex
    H1FY2027Buybacks=[decimal]39044
    H1FY2027Dividends=[decimal]6290
    H1FY2027EmployeeTaxWithholding=[decimal]4531
    H1FY2027DebtIssuanceNet=[decimal]24896
} | Format-List
