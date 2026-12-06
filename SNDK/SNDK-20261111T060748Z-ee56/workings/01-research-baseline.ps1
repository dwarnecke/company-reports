# Sandisk research-stage baseline calculations
# All dollar inputs are USD millions except share data. Historical inputs come
# from Sandisk's FY2026 Form 10-K, Q1 FY2027 Form 10-Q, and 2025 information
# statement; see the research document for source locators.

$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check before material calculations.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw "Decimal arithmetic test failed" }
"Arithmetic check: 1 + 2 = $known (PASS)"

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n/m' }
    return ('{0:N2}%' -f (($numerator / $denominator) * [decimal]100))
}

# Fiscal-year history, oldest to newest.
$history = @(
    [pscustomobject]@{FY='FY2022'; Revenue=[decimal]9754; GrossProfit=[decimal]3244; OperatingIncome=[decimal]1200; NetIncome=[decimal]1064; DA=[decimal]525; Capex=[decimal]410; WCInvestment=[decimal]600; SBC=[decimal]171},
    [pscustomobject]@{FY='FY2023'; Revenue=[decimal]6086; GrossProfit=[decimal]430;  OperatingIncome=[decimal]-2035; NetIncome=[decimal]-2143; DA=[decimal]448; Capex=[decimal]219; WCInvestment=[decimal]-197; SBC=[decimal]165},
    [pscustomobject]@{FY='FY2024'; Revenue=[decimal]6663; GrossProfit=[decimal]1072; OperatingIncome=[decimal]-468; NetIncome=[decimal]-672; DA=[decimal]224; Capex=[decimal]166; WCInvestment=[decimal]86; SBC=[decimal]149},
    [pscustomobject]@{FY='FY2025'; Revenue=[decimal]7355; GrossProfit=[decimal]2212; OperatingIncome=[decimal]-1377; NetIncome=[decimal]-1641; DA=[decimal]163; Capex=[decimal]204; WCInvestment=[decimal]380; SBC=[decimal]182},
    [pscustomobject]@{FY='FY2026'; Revenue=[decimal]20248; GrossProfit=[decimal]14472; OperatingIncome=[decimal]12389; NetIncome=[decimal]11433; DA=[decimal]149; Capex=[decimal]177; WCInvestment=[decimal]-212; SBC=[decimal]232}
)

"`nFive-year history and ratios"
$historyOutput = $history | ForEach-Object {
    [pscustomobject]@{
        FY = $_.FY
        Revenue = $_.Revenue
        GrossMargin = Pct $_.GrossProfit $_.Revenue
        OperatingMargin = Pct $_.OperatingIncome $_.Revenue
        NetMargin = Pct $_.NetIncome $_.Revenue
        'D&A/Revenue' = Pct $_.DA $_.Revenue
        'Capex/Revenue' = Pct $_.Capex $_.Revenue
        'WC investment/Revenue' = Pct $_.WCInvestment $_.Revenue
        'SBC/Revenue' = Pct $_.SBC $_.Revenue
    }
}
$historyOutput | Format-Table -AutoSize

# The company reports one operating segment, but discloses revenue by three end
# markets. "Datacenter" was formerly "Cloud" and "Edge" was formerly "Client."
$endMarkets = @(
    [pscustomobject]@{Period='FY2022'; Datacenter=[decimal]1264; Edge=[decimal]6038; Consumer=[decimal]2452},
    [pscustomobject]@{Period='FY2023'; Datacenter=[decimal]500;  Edge=[decimal]3637; Consumer=[decimal]1949},
    [pscustomobject]@{Period='FY2024'; Datacenter=[decimal]325;  Edge=[decimal]4069; Consumer=[decimal]2269},
    [pscustomobject]@{Period='FY2025'; Datacenter=[decimal]960;  Edge=[decimal]4127; Consumer=[decimal]2268},
    [pscustomobject]@{Period='FY2026'; Datacenter=[decimal]5153; Edge=[decimal]12160; Consumer=[decimal]2935},
    [pscustomobject]@{Period='Q1FY2027'; Datacenter=[decimal]4802; Edge=[decimal]5832; Consumer=[decimal]397}
)

"`nEnd-market revenue and mix"
$endMarketOutput = $endMarkets | ForEach-Object {
    $total = $_.Datacenter + $_.Edge + $_.Consumer
    [pscustomobject]@{
        Period=$_.Period
        Total=$total
        Datacenter=$_.Datacenter
        'DatacenterMix'=(Pct $_.Datacenter $total)
        Edge=$_.Edge
        'EdgeMix'=(Pct $_.Edge $total)
        Consumer=$_.Consumer
        'ConsumerMix'=(Pct $_.Consumer $total)
    }
}
$endMarketOutput | Format-Table -AutoSize

# Working-capital investment: the negative of cash-flow-statement changes in
# trade receivables, inventory, operating payables/accruals, refund liabilities,
# contract liabilities, income taxes payable, and other operating assets and
# liabilities. Positive means a use of cash; negative means a source. This keeps
# the cash-tax timing difference in the owner-cash bridge because net income is
# already after tax. A trade-only subtotal is also shown for the recent periods.
$wc = @{
    FY2022 = -([decimal]-165 + [decimal]-56 + [decimal]39 + [decimal]-78 + [decimal]160 + [decimal]-31 + [decimal]-469)
    FY2023 = -([decimal]750 + [decimal]-277 + [decimal]-124 + [decimal]-23 + [decimal]-104 + [decimal]-56 + [decimal]31)
    FY2024 = -([decimal]-395 + [decimal]314 + [decimal]32 + [decimal]21 + [decimal]-51 + [decimal]99 + [decimal]-106)
    FY2025 = -([decimal]-100 + [decimal]-160 + [decimal]93 + [decimal]-23 + [decimal]-1 + [decimal]21 + [decimal]25 + [decimal]-11 + [decimal]-224)
    FY2026 = -([decimal]-3640 + [decimal]-619 + [decimal]109 + [decimal]60 + [decimal]10 + [decimal]460 + [decimal]1374 + [decimal]1217 + [decimal]1370 + [decimal]-129)
    Q1FY2026 = -([decimal]-125 + [decimal]172 + [decimal]30 + [decimal]86 + [decimal]-65 + [decimal]35 + [decimal]25 + [decimal]-3 + [decimal]-40 + [decimal]135)
    Q1FY2027 = -([decimal]-1877 + [decimal]-318 + [decimal]197 + [decimal]89 + [decimal]-24 + [decimal]-215 + [decimal]97 + [decimal]287 + [decimal]403 + [decimal]14)
}

$tradeWC = @{
    FY2026 = -([decimal]-3640 + [decimal]-619 + [decimal]109 + [decimal]60 + [decimal]10 + [decimal]460 + [decimal]1374 + [decimal]1217 + [decimal]-129)
    Q1FY2026 = -([decimal]-125 + [decimal]172 + [decimal]30 + [decimal]86 + [decimal]-65 + [decimal]35 + [decimal]25 + [decimal]-3 + [decimal]135)
    Q1FY2027 = -([decimal]-1877 + [decimal]-318 + [decimal]197 + [decimal]89 + [decimal]-24 + [decimal]-215 + [decimal]97 + [decimal]287 + [decimal]14)
}

"`nWorking-capital investment reconstruction"
$wc.GetEnumerator() | Sort-Object Name | Format-Table Name,Value -AutoSize
"Recent-period trade working capital excluding income taxes payable"
$tradeWC.GetEnumerator() | Sort-Object Name | Format-Table Name,Value -AutoSize

# TTM = latest fiscal year + current YTD - prior-year YTD.
$fy = [ordered]@{Revenue=[decimal]20248; NetIncome=[decimal]11433; DA=[decimal]149; Capex=[decimal]177; WCInvestment=$wc.FY2026; SBC=[decimal]232}
$current = [ordered]@{Revenue=[decimal]11031; NetIncome=[decimal]8101; DA=[decimal]43; Capex=[decimal]54; WCInvestment=$wc.Q1FY2027; SBC=[decimal]91}
$prior = [ordered]@{Revenue=[decimal]2308; NetIncome=[decimal]112; DA=[decimal]36; Capex=[decimal]50; WCInvestment=$wc.Q1FY2026; SBC=[decimal]53}

"`nTTM bridge"
$ttm = [ordered]@{}
$ttmOutput = @(
foreach ($line in $fy.Keys) {
    $ttm[$line] = [decimal]$fy[$line] + [decimal]$current[$line] - [decimal]$prior[$line]
    [pscustomobject]@{Line=$line; FY2026=$fy[$line]; Q1FY2027=$current[$line]; Q1FY2026=$prior[$line]; TTM=$ttm[$line]}
}
)
$ttmOutput | Format-Table -AutoSize

# Identifiable TTM non-recurring lines for which quarterly placement is known.
# Signs are statement-of-operations expense signs: positive is expense and a
# negative amount is a gain/credit. Legal settlements are excluded here because
# the FY2026 filing does not identify which quarter contained the $93m charge.
$oneOffFY = [ordered]@{NanyaGain=[decimal]-808; DebtExtinguishment=[decimal]46; Separation=[decimal]25; EmployeeTerminationOther=[decimal]-2; DivestitureLoss=[decimal]10; InventoryCharges=[decimal]91; OBBBATaxBenefit=[decimal]-10}
$oneOffCurrent = [ordered]@{NanyaGain=[decimal]-513; DebtExtinguishment=[decimal]0; Separation=[decimal]0; EmployeeTerminationOther=[decimal]0; DivestitureLoss=[decimal]0; InventoryCharges=[decimal]22; OBBBATaxBenefit=[decimal]0}
$oneOffPrior = [ordered]@{NanyaGain=[decimal]0; DebtExtinguishment=[decimal]0; Separation=[decimal]9; EmployeeTerminationOther=[decimal]-3; DivestitureLoss=[decimal]10; InventoryCharges=[decimal]7; OBBBATaxBenefit=[decimal]0}

"`nIdentifiable TTM non-recurring items (expense positive; gain/benefit negative)"
$oneOffOutput = @(
foreach ($line in $oneOffFY.Keys) {
    $value = $oneOffFY[$line] + $oneOffCurrent[$line] - $oneOffPrior[$line]
    [pscustomobject]@{Line=$line; FY2026=$oneOffFY[$line]; Q1FY2027=$oneOffCurrent[$line]; Q1FY2026=$oneOffPrior[$line]; TTM=$value}
}
)
$oneOffOutput | Format-Table -AutoSize

# Other identified operating reinvestment: net cash invested in Flash Ventures
# notes/investments. Nanya is excluded because it is treated as a separately
# valued, temporarily locked investment asset. Net borrowing is new debt less
# repayments.
$fvFY26 = [decimal]462 - [decimal]187
$fvCurrent = [decimal]151 - [decimal]3
$fvPrior = [decimal]87 - [decimal]97
$fvTTM = $fvFY26 + $fvCurrent - $fvPrior

$netBorrowingFY26 = [decimal]0 - [decimal]1900
$netBorrowingCurrent = [decimal]0
$netBorrowingPrior = [decimal]0 - [decimal]500
$netBorrowingTTM = $netBorrowingFY26 + $netBorrowingCurrent - $netBorrowingPrior

$ownerCashUnnormalized = [decimal]$ttm.NetIncome + [decimal]$ttm.DA - [decimal]$ttm.Capex - [decimal]$ttm.WCInvestment - $fvTTM + $netBorrowingTTM

"`nSupplemental owner-cash-flow inputs (unnormalized)"
[pscustomobject]@{
    TTM_NetIncome = $ttm.NetIncome
    Plus_DA = $ttm.DA
    Less_Capex = $ttm.Capex
    Less_WCInvestment = $ttm.WCInvestment
    Less_FV_NetInvestment = $fvTTM
    Plus_NetBorrowing = $netBorrowingTTM
    Unnormalized_OwnerCashFlow = $ownerCashUnnormalized
} | Format-List

# Latest balance-sheet excess assets. Minimum operating cash is a research-stage
# judgment, not a reported figure.
$cashAndEquivalents = [decimal]5136
$shortTermTimeDeposits = [decimal]70
$minimumOperatingCash = [decimal]1500
$excessCash = $cashAndEquivalents + $shortTermTimeDeposits - $minimumOperatingCash
$nanyaFairValue = [decimal]2289

"Latest excess-asset bridge"
[pscustomobject]@{
    CashAndEquivalents = $cashAndEquivalents
    ShortTermTimeDeposits = $shortTermTimeDeposits
    MinimumOperatingCash_Judgment = $minimumOperatingCash
    ExcessCash_Derived = $excessCash
    NanyaInvestment_SeparateAsset = $nanyaFairValue
} | Format-List

# Best-supported diluted count at valuation date: Oct. 26 cover shares plus the
# Q1 incremental diluted effect (154m diluted less 146m basic). Figures are
# pre-Nov. 20, 2026 8-for-1 split.
$coverShares = [decimal]142.289365
$incrementalDilution = [decimal]154 - [decimal]146
$dilutedSharesPreSplit = $coverShares + $incrementalDilution
$dilutedSharesPostSplit = $dilutedSharesPreSplit * [decimal]8

"Diluted share-count bridge (millions)"
[pscustomobject]@{
    CoverShares_PreSplit = $coverShares
    IncrementalDilution = $incrementalDilution
    DilutedShares_PreSplit = $dilutedSharesPreSplit
    DilutedShares_PostSplitEquivalent = $dilutedSharesPostSplit
} | Format-List
