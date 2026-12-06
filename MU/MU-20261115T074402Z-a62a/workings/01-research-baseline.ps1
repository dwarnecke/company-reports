# Micron Technology (MU) research-stage baseline calculations.
# Dollar inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-answer decimal arithmetic test required by the analytical policy.
[decimal]$known = ([decimal]100 + [decimal]20 - [decimal]5) / [decimal]5
if ($known -ne [decimal]23) { throw "Decimal arithmetic test failed" }
"Known test: (100 + 20 - 5) / 5 = $known"

$history = @(
    [pscustomobject]@{ FY=2022; Revenue=[decimal]30758; GrossProfit=[decimal]13898; OperatingIncome=[decimal]9702; NetIncome=[decimal]8687; DA=[decimal]7116; CapexGross=[decimal]12067; GovCapexProceeds=[decimal]115;  ARCash=[decimal]190;    InventoryCash=[decimal]-2179; APCash=[decimal]334;  OtherCurrentLiabilityCash=[decimal]400;  SBCExpense=[decimal]496;  DebtIssued=[decimal]2000; DebtRepaid=[decimal]2032 }
    [pscustomobject]@{ FY=2023; Revenue=[decimal]15540; GrossProfit=[decimal]-1416; OperatingIncome=[decimal]-5745; NetIncome=[decimal]-5833; DA=[decimal]7756; CapexGross=[decimal]7676;  GovCapexProceeds=[decimal]710;  ARCash=[decimal]2763;   InventoryCash=[decimal]-3555; APCash=[decimal]-1302;OtherCurrentLiabilityCash=[decimal]-817; SBCExpense=[decimal]557;  DebtIssued=[decimal]6716; DebtRepaid=[decimal]761 }
    [pscustomobject]@{ FY=2024; Revenue=[decimal]25111; GrossProfit=[decimal]5613;  OperatingIncome=[decimal]1304; NetIncome=[decimal]778; DA=[decimal]7780; CapexGross=[decimal]8386;  GovCapexProceeds=[decimal]315;  ARCash=[decimal]-3581;  InventoryCash=[decimal]-488;  APCash=[decimal]1915; OtherCurrentLiabilityCash=[decimal]989;  SBCExpense=[decimal]821;  DebtIssued=[decimal]999;  DebtRepaid=[decimal]1897 }
    [pscustomobject]@{ FY=2025; Revenue=[decimal]37378; GrossProfit=[decimal]14873; OperatingIncome=[decimal]9770; NetIncome=[decimal]8539; DA=[decimal]8352; CapexGross=[decimal]15857; GovCapexProceeds=[decimal]2005; ARCash=[decimal]-1776;  InventoryCash=[decimal]520;   APCash=[decimal]862;  OtherCurrentLiabilityCash=[decimal]-272; SBCExpense=[decimal]975;  DebtIssued=[decimal]4430; DebtRepaid=[decimal]4619 }
    [pscustomobject]@{ FY=2026; Revenue=[decimal]133188;GrossProfit=[decimal]107504;OperatingIncome=[decimal]99340;NetIncome=[decimal]84969;DA=[decimal]9503; CapexGross=[decimal]30712; GovCapexProceeds=[decimal]3316; ARCash=[decimal]-25206; InventoryCash=[decimal]-2017; APCash=[decimal]8707; OtherCurrentLiabilityCash=[decimal]3141; SBCExpense=[decimal]1282; DebtIssued=[decimal]0;    DebtRepaid=[decimal]10043 }
)

$computed = foreach ($x in $history) {
    [decimal]$capexNet = $x.CapexGross - $x.GovCapexProceeds
    # Cash-flow-statement convention: asset increases are negative; liability increases positive.
    # Investment is the negative of the four operating working-capital cash-flow lines.
    [decimal]$wcCashEffect = $x.ARCash + $x.InventoryCash + $x.APCash + $x.OtherCurrentLiabilityCash
    [decimal]$wcInvestment = -$wcCashEffect
    [decimal]$netBorrowing = $x.DebtIssued - $x.DebtRepaid
    [pscustomobject]@{
        FY=$x.FY
        Revenue=$x.Revenue
        GrossMarginPct=[math]::Round([decimal]100*$x.GrossProfit/$x.Revenue,2)
        OperatingMarginPct=[math]::Round([decimal]100*$x.OperatingIncome/$x.Revenue,2)
        NetMarginPct=[math]::Round([decimal]100*$x.NetIncome/$x.Revenue,2)
        DAPct=[math]::Round([decimal]100*$x.DA/$x.Revenue,2)
        CapexNet=$capexNet
        CapexNetPct=[math]::Round([decimal]100*$capexNet/$x.Revenue,2)
        WCCashEffect=$wcCashEffect
        WCInvestment=$wcInvestment
        WCInvestmentPct=[math]::Round([decimal]100*$wcInvestment/$x.Revenue,2)
        SBCExpense=$x.SBCExpense
        SBCPct=[math]::Round([decimal]100*$x.SBCExpense/$x.Revenue,2)
        NetBorrowing=$netBorrowing
    }
}

"`nFive-year history and ratios:"
$computed | Format-Table -AutoSize

# Pre-tax operating return on average net PP&E is a unit-capital proxy, not full ROIC.
$ppe = @{
    2022=[decimal]38549
    2023=[decimal]37928
    2024=[decimal]39749
    2025=[decimal]46590
    2026=[decimal]63310
}
"`nPre-tax operating income / average net PP&E proxy:"
$ppeReturns = foreach ($year in 2023..2026) {
    $row = $history | Where-Object FY -eq $year
    [decimal]$averagePPE = ($ppe[$year-1] + $ppe[$year]) / [decimal]2
    [decimal]$returnPct = [decimal]100 * $row.OperatingIncome / $averagePPE
    [pscustomobject]@{ FY=$year; AverageNetPPE=$averagePPE; OperatingIncome=$row.OperatingIncome; ReturnPct=[math]::Round($returnPct,2) }
}
$ppeReturns | Format-Table -AutoSize

# Five-year allocation totals. Buyback/dividend inputs come directly from cash-flow statements.
[decimal]$fiveYearNetCapex = ($computed | Measure-Object CapexNet -Sum).Sum
[decimal]$fiveYearRAndD = 3116 + 3114 + 3430 + 3798 + 5650
[decimal]$fiveYearBuybacks = 2432 + 425 + 300 + 0 + 650
[decimal]$fiveYearDividends = 461 + 504 + 513 + 522 + 610
[decimal]$fiveYearNetBorrowing = ($computed | Measure-Object NetBorrowing -Sum).Sum
"`nFive-year capital allocation totals:"
[pscustomobject]@{
    NetCapex=$fiveYearNetCapex
    RAndDExpense=$fiveYearRAndD
    Buybacks=$fiveYearBuybacks
    Dividends=$fiveYearDividends
    NetBorrowing=$fiveYearNetBorrowing
} | Format-List

# TrendForce Q2 2026 NAND shares derived from its disclosed Samsung revenue/share and peer revenues.
[decimal]$samsungNandRevenue = 23060
[decimal]$samsungNandShare = [decimal]0.293
[decimal]$nandMarketRevenue = $samsungNandRevenue / $samsungNandShare
$nandPeers = [ordered]@{ Samsung=[decimal]23060; SKHynixGroup=[decimal]14270; Micron=[decimal]11850; Kioxia=[decimal]10720; Sandisk=[decimal]8970 }
"`nDerived Q2 2026 NAND revenue shares (TrendForce inputs):"
$nandShares = foreach ($name in $nandPeers.Keys) {
    [pscustomobject]@{ Supplier=$name; Revenue=$nandPeers[$name]; SharePct=[math]::Round([decimal]100*$nandPeers[$name]/$nandMarketRevenue,2) }
}
$nandShares | Format-Table -AutoSize

# At 2026-11-15 there is no post-FY2026 interim filing, so strict TTM equals FY2026.
$fy26 = $history | Where-Object FY -eq 2026
[decimal]$currentYTD = 0
[decimal]$priorYTD = 0
[decimal]$ttmRevenue = $fy26.Revenue + $currentYTD - $priorYTD
[decimal]$ttmNetIncome = $fy26.NetIncome + $currentYTD - $priorYTD
[decimal]$ttmDA = $fy26.DA + $currentYTD - $priorYTD
[decimal]$ttmCapexGross = $fy26.CapexGross + $currentYTD - $priorYTD
[decimal]$ttmGovernmentCapexProceeds = $fy26.GovCapexProceeds + $currentYTD - $priorYTD
[decimal]$ttmCapexNet = ($fy26.CapexGross - $fy26.GovCapexProceeds) + $currentYTD - $priorYTD
[decimal]$ttmWCInvestment = -(($fy26.ARCash + $fy26.InventoryCash + $fy26.APCash + $fy26.OtherCurrentLiabilityCash) + $currentYTD - $priorYTD)
[decimal]$ttmNetBorrowing = $fy26.DebtIssued - $fy26.DebtRepaid
[decimal]$reportedOwnerCashProxy = $ttmNetIncome + $ttmDA - $ttmCapexNet - $ttmWCInvestment + $ttmNetBorrowing
[decimal]$otherIdentifiedReinvestment = 1050 # Purchases of non-marketable equity securities; associated asset is not in excess assets below.
[decimal]$ownerCashAfterOtherReinvestment = $reportedOwnerCashProxy - $otherIdentifiedReinvestment

"`nStrict TTM (FY2026 + 0 current YTD - 0 prior YTD):"
[pscustomobject]@{
    Revenue=$ttmRevenue
    NetIncome=$ttmNetIncome
    DA=$ttmDA
    CapexGross=$ttmCapexGross
    GovernmentCapexProceeds=$ttmGovernmentCapexProceeds
    CapexNet=$ttmCapexNet
    WorkingCapitalInvestment=$ttmWCInvestment
    NetBorrowing=$ttmNetBorrowing
    ReportedOwnerCashProxyBeforeOtherReinvestmentAndNormalization=$reportedOwnerCashProxy
    OtherIdentifiedReinvestment=$otherIdentifiedReinvestment
    ReportedOwnerCashProxyBeforeNormalization=$ownerCashAfterOtherReinvestment
} | Format-List

# Balance-sheet bridge. Cash and marketable investments exclude separately disclosed restricted cash.
[decimal]$cash = 38364
[decimal]$shortTermMarketable = 5070
[decimal]$longTermMarketable = 30019
[decimal]$cashAndMarketable = $cash + $shortTermMarketable + $longTermMarketable
[decimal]$minimumOperatingLiquidity = 12000 # Judgment: approximates FY2025 pre-windfall liquidity and near-term operating/capex scale.
[decimal]$refundableCustomerDeposits = 12747
[decimal]$excessCashAndMarketable = $cashAndMarketable - $minimumOperatingLiquidity - $refundableCustomerDeposits
[decimal]$debtCarryingValue = 5179
[decimal]$netExcessAfterDebt = $excessCashAndMarketable - $debtCarryingValue

"`nExcess-asset bridge:"
[pscustomobject]@{
    CashAndMarketableInvestments=$cashAndMarketable
    LessMinimumOperatingLiquidity=$minimumOperatingLiquidity
    LessRefundableCustomerDeposits=$refundableCustomerDeposits
    ExcessCashAndMarketableInvestments=$excessCashAndMarketable
    LessDebtCarryingValue=$debtCarryingValue
    NetExcessAfterDebt=$netExcessAfterDebt
} | Format-List

# Point-in-time diluted-share proxy: 10-K cover shares plus latest weighted-average incremental dilution.
[decimal]$coverSharesMillions = [decimal]1131.423212
[decimal]$incrementalDilutionMillions = 16
[decimal]$dilutedShareProxyMillions = $coverSharesMillions + $incrementalDilutionMillions
"`nDiluted-share proxy:"
[pscustomobject]@{
    CoverSharesMillions=$coverSharesMillions
    IncrementalDilutionMillions=$incrementalDilutionMillions
    DilutedShareProxyMillions=$dilutedShareProxyMillions
} | Format-List
