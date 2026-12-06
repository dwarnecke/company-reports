# Walmart research-stage baseline calculations
# All amounts are USD millions except per-share amounts and ratios.
# Sources: Walmart FY2026 Form 10-K, pp. 52, 56, 63, 77-78;
# Walmart FY2023 Form 10-K, pp. 54, 58, 65; Walmart FY2027 Q2 Form 10-Q, pp. 3, 7.

$knownArithmeticCheck = ([decimal]2 + [decimal]3) * [decimal]4
if ($knownArithmeticCheck -ne [decimal]20) { throw 'Decimal arithmetic check failed.' }
"DECIMAL ARITHMETIC CHECK: (2 + 3) * 4 = $knownArithmeticCheck"

$history = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]572754; NetIncome=[decimal]13673; DA=[decimal]10658; Capex=[decimal]13106; Receivables=[decimal]-1796; Inventory=[decimal]-11764; Payables=[decimal]5520; AccruedLiabilities=[decimal]1404; AccruedTaxes=[decimal]39; SBC=[decimal]1163 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]611289; NetIncome=[decimal]11680; DA=[decimal]10945; Capex=[decimal]16857; Receivables=[decimal]240; Inventory=[decimal]-528; Payables=[decimal]-1425; AccruedLiabilities=[decimal]4393; AccruedTaxes=[decimal]-127; SBC=[decimal]1578 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]648125; NetIncome=[decimal]15511; DA=[decimal]11853; Capex=[decimal]20606; Receivables=[decimal]-797; Inventory=[decimal]2017; Payables=[decimal]2515; AccruedLiabilities=[decimal]-1324; AccruedTaxes=[decimal]-468; SBC=[decimal]2093 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]680985; NetIncome=[decimal]19436; DA=[decimal]12973; Capex=[decimal]23783; Receivables=[decimal]-1106; Inventory=[decimal]-2755; Payables=[decimal]3228; AccruedLiabilities=[decimal]379; AccruedTaxes=[decimal]435; SBC=[decimal]2769 },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]713163; NetIncome=[decimal]21893; DA=[decimal]14203; Capex=[decimal]26642; Receivables=[decimal]-1136; Inventory=[decimal]-1443; Payables=[decimal]1611; AccruedLiabilities=[decimal]1607; AccruedTaxes=[decimal]113; SBC=[decimal]3603 }
)

function Add-Metrics($row) {
    $wcCashContribution = $row.Receivables + $row.Inventory + $row.Payables + $row.AccruedLiabilities + $row.AccruedTaxes
    $wcInvestment = -$wcCashContribution # positive means cash invested; negative means a release
    [pscustomobject]@{
        FY = $row.FY
        Revenue = $row.Revenue
        NetIncomeMarginPct = [math]::Round([double](100 * $row.NetIncome / $row.Revenue), 3)
        DAPctRevenue = [math]::Round([double](100 * $row.DA / $row.Revenue), 3)
        CapexPctRevenue = [math]::Round([double](100 * $row.Capex / $row.Revenue), 3)
        WCInvestment = $wcInvestment
        WCInvestmentPctRevenue = [math]::Round([double](100 * $wcInvestment / $row.Revenue), 3)
        SBCPctRevenue = [math]::Round([double](100 * $row.SBC / $row.Revenue), 3)
    }
}

"FIVE-YEAR HISTORY"
$history | ForEach-Object { Add-Metrics $_ } | Format-Table -AutoSize

$fy26 = [ordered]@{
    Revenue=[decimal]713163; NetIncome=[decimal]21893; DA=[decimal]14203; Capex=[decimal]26642;
    Receivables=[decimal]-1136; Inventory=[decimal]-1443; Payables=[decimal]1611; AccruedLiabilities=[decimal]1607; AccruedTaxes=[decimal]113
}
$ytd27 = [ordered]@{
    Revenue=[decimal]365688; NetIncome=[decimal]11696; DA=[decimal]7746; Capex=[decimal]14181;
    Receivables=[decimal]9; Inventory=[decimal]-2660; Payables=[decimal]1648; AccruedLiabilities=[decimal]-1449; AccruedTaxes=[decimal]-211
}
$ytd26 = [ordered]@{
    Revenue=[decimal]343011; NetIncome=[decimal]11513; DA=[decimal]6856; Capex=[decimal]11409;
    Receivables=[decimal]-405; Inventory=[decimal]-659; Payables=[decimal]1302; AccruedLiabilities=[decimal]-1453; AccruedTaxes=[decimal]66
}

function WC-Investment($period) {
    -($period.Receivables + $period.Inventory + $period.Payables + $period.AccruedLiabilities + $period.AccruedTaxes)
}

$ttm = [ordered]@{
    Revenue = $fy26.Revenue + $ytd27.Revenue - $ytd26.Revenue
    NetIncome = $fy26.NetIncome + $ytd27.NetIncome - $ytd26.NetIncome
    DA = $fy26.DA + $ytd27.DA - $ytd26.DA
    Capex = $fy26.Capex + $ytd27.Capex - $ytd26.Capex
    WCInvestment = (WC-Investment $fy26) + (WC-Investment $ytd27) - (WC-Investment $ytd26)
}

"`nTTM BRIDGE"
[pscustomobject]@{ Line='Revenue'; FY2026=$fy26.Revenue; CurrentYTD=$ytd27.Revenue; PriorYTD=$ytd26.Revenue; TTM=$ttm.Revenue },
[pscustomobject]@{ Line='Net income attributable to Walmart'; FY2026=$fy26.NetIncome; CurrentYTD=$ytd27.NetIncome; PriorYTD=$ytd26.NetIncome; TTM=$ttm.NetIncome },
[pscustomobject]@{ Line='D&A'; FY2026=$fy26.DA; CurrentYTD=$ytd27.DA; PriorYTD=$ytd26.DA; TTM=$ttm.DA },
[pscustomobject]@{ Line='Capex'; FY2026=$fy26.Capex; CurrentYTD=$ytd27.Capex; PriorYTD=$ytd26.Capex; TTM=$ttm.Capex },
[pscustomobject]@{ Line='Working-capital investment'; FY2026=(WC-Investment $fy26); CurrentYTD=(WC-Investment $ytd27); PriorYTD=(WC-Investment $ytd26); TTM=$ttm.WCInvestment } |
    Format-Table -AutoSize

"`nTTM CHECKS"
"Revenue: 713163 + 365688 - 343011 = $($ttm.Revenue)"
"Net income: 21893 + 11696 - 11513 = $($ttm.NetIncome)"
"D&A: 14203 + 7746 - 6856 = $($ttm.DA)"
"Capex: 26642 + 14181 - 11409 = $($ttm.Capex)"
"Working capital: -752 + 2663 - 1149 = $($ttm.WCInvestment)"

$fy26NetBorrowing = [decimal]3523 + [decimal]3983 - [decimal]2625
$ytd27NetBorrowing = [decimal]3923 + [decimal]4230 - [decimal]2303
$ytd26NetBorrowing = [decimal]759 + [decimal]3983 - [decimal]875
$ttmNetBorrowing = $fy26NetBorrowing + $ytd27NetBorrowing - $ytd26NetBorrowing
$identifiedAcquisitionReinvestment = [decimal]53
$rawOwnerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $identifiedAcquisitionReinvestment + $ttmNetBorrowing
"TTM net borrowing: $fy26NetBorrowing + $ytd27NetBorrowing - $ytd26NetBorrowing = $ttmNetBorrowing"
"Mechanical, unnormalized owner cash flow: $($ttm.NetIncome) + $($ttm.DA) - $($ttm.Capex) - $($ttm.WCInvestment) - $identifiedAcquisitionReinvestment + $ttmNetBorrowing = $rawOwnerCashFlow"

$segments = @(
    [pscustomobject]@{ Segment='Walmart U.S.'; Units=[decimal]4611; Revenue=[decimal]485599; OpIncome=[decimal]25158; Capex=[decimal]20157; AssetsCurrent=[decimal]165627; AssetsPrior=[decimal]150006 },
    [pscustomobject]@{ Segment='Walmart International'; Units=[decimal]5743; Revenue=[decimal]131988; OpIncome=[decimal]5103; Capex=[decimal]3197; AssetsCurrent=[decimal]86093; AssetsPrior=[decimal]80016 },
    [pscustomobject]@{ Segment="Sam's Club U.S."; Units=[decimal]601; Revenue=[decimal]95540; OpIncome=[decimal]2442; Capex=[decimal]914; AssetsCurrent=[decimal]17186; AssetsPrior=[decimal]16862 }
)

"`nINDICATIVE SEGMENT UNIT ECONOMICS"
$segments | ForEach-Object {
    $avgAssets = ($_.AssetsCurrent + $_.AssetsPrior) / 2
    [pscustomobject]@{
        Segment=$_.Segment
        RevenuePerUnitUSDm=[math]::Round([double]($_.Revenue/$_.Units),2)
        OpIncomePerUnitUSDm=[math]::Round([double]($_.OpIncome/$_.Units),2)
        CapexPerUnitUSDm=[math]::Round([double]($_.Capex/$_.Units),2)
        OpIncomePctAvgSegmentAssets=[math]::Round([double](100*$_.OpIncome/$avgAssets),2)
    }
} | Format-Table -AutoSize

$capitalAllocation = @(
    [pscustomobject]@{ FY=2022; Capex=[decimal]13106; Dividends=[decimal]6152; Buybacks=[decimal]9787; ShortTermBorrowing=[decimal]193; DebtIssued=[decimal]6945; DebtRepaid=[decimal]13010 },
    [pscustomobject]@{ FY=2023; Capex=[decimal]16857; Dividends=[decimal]6114; Buybacks=[decimal]9920; ShortTermBorrowing=[decimal]-34; DebtIssued=[decimal]5041; DebtRepaid=[decimal]2689 },
    [pscustomobject]@{ FY=2024; Capex=[decimal]20606; Dividends=[decimal]6140; Buybacks=[decimal]2779; ShortTermBorrowing=[decimal]512; DebtIssued=[decimal]4967; DebtRepaid=[decimal]4217 },
    [pscustomobject]@{ FY=2025; Capex=[decimal]23783; Dividends=[decimal]6688; Buybacks=[decimal]4494; ShortTermBorrowing=[decimal]2212; DebtIssued=[decimal]0; DebtRepaid=[decimal]3468 },
    [pscustomobject]@{ FY=2026; Capex=[decimal]26642; Dividends=[decimal]7507; Buybacks=[decimal]8088; ShortTermBorrowing=[decimal]3523; DebtIssued=[decimal]3983; DebtRepaid=[decimal]2625 }
)

"`nFIVE-YEAR CAPITAL ALLOCATION"
$capitalAllocation | ForEach-Object {
    [pscustomobject]@{
        FY=$_.FY; Capex=$_.Capex; Dividends=$_.Dividends; Buybacks=$_.Buybacks;
        NetBorrowing=$_.ShortTermBorrowing+$_.DebtIssued-$_.DebtRepaid
    }
} | Format-Table -AutoSize

$capexSum = ($capitalAllocation | Measure-Object -Property Capex -Sum).Sum
$dividendSum = ($capitalAllocation | Measure-Object -Property Dividends -Sum).Sum
$buybackSum = ($capitalAllocation | Measure-Object -Property Buybacks -Sum).Sum
$netBorrowingSum = ($capitalAllocation | ForEach-Object { $_.ShortTermBorrowing + $_.DebtIssued - $_.DebtRepaid } | Measure-Object -Sum).Sum
"Five-year totals: capex=$capexSum; dividends=$dividendSum; buybacks=$buybackSum; net borrowing=$netBorrowingSum"
$fy22DilutedSplitAdjusted = [decimal]2805 * [decimal]3
$fy26Diluted = [decimal]8022
$dilutedShareReductionPct = [decimal]100 * ($fy22DilutedSplitAdjusted - $fy26Diluted) / $fy22DilutedSplitAdjusted
"Split-adjusted diluted weighted-average shares: FY2022=$fy22DilutedSplitAdjusted; FY2026=$fy26Diluted; reduction=$([math]::Round([double]$dilutedShareReductionPct,2))%"

$revGrowthFactor = [decimal]1
$revGrowthFactor = [decimal]713163 / [decimal]572754
$annualFactor = [math]::Pow([double]$revGrowthFactor, [double](1/4))
"FY2022-FY2026 revenue CAGR=$([math]::Round(100*($annualFactor-1),2))%"

"`nSHARES, BALANCE SHEET, AND OTHER CHECKS"
$coverShares = [decimal]7933.746241
$incrementalDilution = [decimal]24
$supportedDilutedShares = $coverShares + $incrementalDilution
$cash = [decimal]11529
$cashTransferRestricted = [decimal]5000
$minimumOperatingCash = [decimal]8500
$cashAvailableBeforeOperatingMinimum = $cash - $cashTransferRestricted
$excessCash = [math]::Max([double]0, [double]($cashAvailableBeforeOperatingMinimum - $minimumOperatingCash))
$shortTermBorrowing = [decimal]10479
$currentLongTermDebt = [decimal]3470
$noncurrentLongTermDebt = [decimal]36462
$financeLeasesCurrent = [decimal]880
$financeLeasesNoncurrent = [decimal]5952
$investments = [decimal]4867
[pscustomobject]@{
    CoverSharesAug26_2026=$coverShares
    IncrementalDilutionQ2=$incrementalDilution
    SupportedDilutedShares=$supportedDilutedShares
    DebtExFinanceLeases=$shortTermBorrowing+$currentLongTermDebt+$noncurrentLongTermDebt
    FinanceLeases=$financeLeasesCurrent+$financeLeasesNoncurrent
    Cash=$cash
    CashNotFreelyTransferable=$cashTransferRestricted
    MinimumOperatingCashJudgment=$minimumOperatingCash
    ExcessCash=$excessCash
    SeparatelyValuedInvestments=$investments
} | Format-List

$ttmOtherGainLoss = [decimal]-2075 + [decimal]925 - [decimal]-2111
$reorgReported = [decimal]181
$h1TaxMatterReported = [decimal]400 + [decimal]500
"TTM other gains/losses expense: -2075 + 925 - (-2111) = $ttmOtherGainLoss"
"H1 reorganization charge reported in adjusted operating-income reconciliation = $reorgReported"
"H1 certain-tax-matter benefit reported: 400 tax + 500 interest = $h1TaxMatterReported"

"`nCOMPETITOR ECONOMICS CHECKS"
$competitors = @(
    [pscustomobject]@{ Company='Walmart FY2026'; Revenue=[decimal]713163; OperatingIncome=[decimal]29825 },
    [pscustomobject]@{ Company='Costco FY2026'; Revenue=[decimal]303154; OperatingIncome=[decimal]11685 },
    [pscustomobject]@{ Company='Target FY2025'; Revenue=[decimal]104780; OperatingIncome=[decimal]5117 },
    [pscustomobject]@{ Company='Kroger FY2025 GAAP'; Revenue=[decimal]147642; OperatingIncome=[decimal]1890 },
    [pscustomobject]@{ Company='Kroger FY2025 adjusted FIFO'; Revenue=[decimal]147642; OperatingIncome=[decimal]4905 },
    [pscustomobject]@{ Company='Amazon North America 9M2026'; Revenue=[decimal]333172; OperatingIncome=[decimal]26113 },
    [pscustomobject]@{ Company='Amazon International 9M2026'; Revenue=[decimal]125094; OperatingIncome=[decimal]4721 }
)
$competitors | ForEach-Object {
    [pscustomobject]@{ Company=$_.Company; OperatingMarginPct=[math]::Round([double](100*$_.OperatingIncome/$_.Revenue),2) }
} | Format-Table -AutoSize
