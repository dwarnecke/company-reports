# IREN research-stage baseline calculations
# Units: USD millions, except shares and ratios. Parentheses in filings are entered as negatives.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# TTM inputs: FY2026 + Q1 FY2027 - Q1 FY2026.
$fy26 = [ordered]@{
    Revenue = [decimal]707.007
    NetIncome = [decimal]-702.621
    DA = [decimal]417.729
    CapexPPandE = [decimal]2998.006
    CapexComputerHardware = [decimal]1335.081
    WorkingCapitalCashEffect = [decimal]1824.701
    DeferredRevenueCashEffect = [decimal]1841.662
}
$q1fy27 = [ordered]@{
    Revenue = [decimal]228
    NetIncome = [decimal]-263
    DA = [decimal]148
    CapexPPandE = [decimal]2131
    CapexComputerHardware = [decimal]2693
    WorkingCapitalCashEffect = [decimal]486
    DeferredRevenueCashEffect = [decimal]645
}
$q1fy26 = [ordered]@{
    Revenue = [decimal]240
    NetIncome = [decimal]385
    DA = [decimal]85
    CapexPPandE = [decimal]180
    CapexComputerHardware = [decimal]100
    WorkingCapitalCashEffect = [decimal]240
    DeferredRevenueCashEffect = [decimal]22
}

function Ttm([decimal]$fy, [decimal]$cur, [decimal]$prior) { $fy + $cur - $prior }

$ttmRevenue = Ttm $fy26.Revenue $q1fy27.Revenue $q1fy26.Revenue
$ttmNetIncome = Ttm $fy26.NetIncome $q1fy27.NetIncome $q1fy26.NetIncome
$ttmDA = Ttm $fy26.DA $q1fy27.DA $q1fy26.DA
$fy26Capex = $fy26.CapexPPandE + $fy26.CapexComputerHardware
$q1fy27Capex = $q1fy27.CapexPPandE + $q1fy27.CapexComputerHardware
$q1fy26Capex = $q1fy26.CapexPPandE + $q1fy26.CapexComputerHardware
$ttmCapex = Ttm $fy26Capex $q1fy27Capex $q1fy26Capex
$ttmWcCashEffect = Ttm $fy26.WorkingCapitalCashEffect $q1fy27.WorkingCapitalCashEffect $q1fy26.WorkingCapitalCashEffect
$ttmWcInvestment = -$ttmWcCashEffect
$ttmDeferredRevenueCashEffect = Ttm $fy26.DeferredRevenueCashEffect $q1fy27.DeferredRevenueCashEffect $q1fy26.DeferredRevenueCashEffect

"TTM bridge (USDm)"
"Revenue=$ttmRevenue"
"Net income=$ttmNetIncome"
"D&A=$ttmDA"
"Capex (cash PP&E plus computer hardware)=$ttmCapex"
"Working-capital cash effect=$ttmWcCashEffect"
"Working-capital investment (negative means a cash source)=$ttmWcInvestment"
"Of which deferred-revenue cash effect=$ttmDeferredRevenueCashEffect"
"TTM net margin={0:N2}%" -f (($ttmNetIncome / $ttmRevenue) * 100)
"TTM capex/revenue={0:N2}%" -f (($ttmCapex / $ttmRevenue) * 100)

# Five-year history. FY2022 is IFRS; FY2023-26 are U.S. GAAP.
# Revenue is operating revenue (Bitcoin mining plus AI Cloud), excluding separately reported other income/gains.
# WorkingCapitalInvestment is the negative of the cash-flow effect from operating current assets/liabilities;
# negative amounts are sources of cash. Deferred-tax movements are excluded.
$history = @(
    [pscustomobject]@{ FY=2022; Basis='IFRS'; Revenue=[decimal]59.037; NetIncome=[decimal]-419.770; DA=[decimal]7.741; Capex=[decimal]294.247; WorkingCapitalInvestment=[decimal]-6.966; SBC=[decimal]13.896 },
    [pscustomobject]@{ FY=2023; Basis='US GAAP'; Revenue=[decimal]75.509; NetIncome=[decimal]-171.827; DA=[decimal]30.673; Capex=[decimal]116.064; WorkingCapitalInvestment=[decimal]-6.580; SBC=[decimal]14.356 },
    [pscustomobject]@{ FY=2024; Basis='US GAAP'; Revenue=[decimal]187.192; NetIncome=[decimal]-28.920; DA=[decimal]50.470; Capex=[decimal]479.909; WorkingCapitalInvestment=[decimal]-11.748; SBC=[decimal]23.636 },
    [pscustomobject]@{ FY=2025; Basis='US GAAP'; Revenue=[decimal]501.023; NetIncome=[decimal]86.941; DA=[decimal]181.136; Capex=[decimal]1372.627; WorkingCapitalInvestment=[decimal]5.436; SBC=[decimal]42.642 },
    [pscustomobject]@{ FY=2026; Basis='US GAAP'; Revenue=[decimal]707.007; NetIncome=[decimal]-702.621; DA=[decimal]417.729; Capex=[decimal]4333.087; WorkingCapitalInvestment=[decimal]-1824.701; SBC=[decimal]205.023 }
)

"`nFive-year ratios"
$history | ForEach-Object {
    [pscustomobject]@{
        FY = $_.FY
        Basis = $_.Basis
        Revenue_USDm = $_.Revenue
        NetMargin_pct = [math]::Round([double](($_.NetIncome / $_.Revenue) * 100), 2)
        Capex_to_Revenue_pct = [math]::Round([double](($_.Capex / $_.Revenue) * 100), 2)
        DA_to_Revenue_pct = [math]::Round([double](($_.DA / $_.Revenue) * 100), 2)
        WC_Investment_to_Revenue_pct = [math]::Round([double](($_.WorkingCapitalInvestment / $_.Revenue) * 100), 2)
        SBC_to_Revenue_pct = [math]::Round([double](($_.SBC / $_.Revenue) * 100), 2)
    }
} | Format-Table -AutoSize

# Latest fiscal-year segment economics.
$aiRevenue = [decimal]128.795
$aiCost = [decimal]16.932
$miningRevenue = [decimal]578.212
$miningCost = [decimal]202.774
"`nFY2026 segment gross economics"
"AI Cloud gross profit=$($aiRevenue-$aiCost); gross margin={0:N2}%" -f ((($aiRevenue-$aiCost)/$aiRevenue)*100)
"Bitcoin Mining gross profit=$($miningRevenue-$miningCost); gross margin={0:N2}%" -f ((($miningRevenue-$miningCost)/$miningRevenue)*100)

# Q1 FY2027 unit economics, rounded filing figures.
$btcMinedCurrent = [decimal]402
$btcMinedPrior = [decimal]2039
"`nBitcoin unit economics (USD thousands per Bitcoin, based on rounded USDm filing figures)"
"Q1FY27 revenue/BTC={0:N1}; cash cost of revenue/BTC={1:N1}; segment gross profit/BTC={2:N1}" -f (([decimal]28*1000/$btcMinedCurrent),([decimal]18*1000/$btcMinedCurrent),([decimal]10*1000/$btcMinedCurrent))
"Q1FY26 revenue/BTC={0:N1}; cash cost of revenue/BTC={1:N1}; segment gross profit/BTC={2:N1}" -f (([decimal]233*1000/$btcMinedPrior),([decimal]80*1000/$btcMinedPrior),([decimal]153*1000/$btcMinedPrior))

# Mechanical excess-cash judgment.
$unrestrictedCash = [decimal]3522
$minimumOperatingCash = [decimal]1000
$excessCash = $unrestrictedCash - $minimumOperatingCash
"`nExcess cash judgment (USDm)"
"Unrestricted cash=$unrestrictedCash"
"Minimum operating cash=$minimumOperatingCash"
"Mechanical excess cash=$excessCash"

# Gross fully diluted planning count. This is not a GAAP diluted EPS denominator and must not be combined
# with debt repayment/conversion or capped-call value without avoiding double counting.
$ordinaryShares = [decimal]424357381
$options = [decimal]5050763
$rsus = [decimal]31720097
$nvidiaInvestmentRights = [decimal]30000000
$convertibleShares = [decimal]127225107
$grossDiluted = $ordinaryShares + $options + $rsus + $nvidiaInvestmentRights + $convertibleShares
"`nGross share-count planning bridge"
"Ordinary shares=$ordinaryShares"
"Options=$options"
"RSUs=$rsus"
"NVIDIA investment rights=$nvidiaInvestmentRights"
"Convertible-note shares=$convertibleShares"
"Gross fully diluted planning count=$grossDiluted"

# TTM selected one-offs/fair-value items: FY2026 + Q1FY27 - Q1FY26.
$ttmImpairment = Ttm ([decimal]638.805) ([decimal]2) ([decimal]16)
$ttmDisposalIncome = Ttm ([decimal]-24.908) ([decimal]8) ([decimal]0) # income positive; FY loss is negative
$ttmHfsFairValueIncome = Ttm ([decimal]-110.622) ([decimal]-21) ([decimal]0)
$ttmUnrealizedFinancialIncome = Ttm ([decimal]558.541) ([decimal]-28) ([decimal]665)
$ttmDebtConversionExpense = Ttm ([decimal]111.799) ([decimal]0) ([decimal]0)
"`nTTM selected one-offs/fair-value items (USDm; income positive unless labelled expense)"
"Impairment expense=$ttmImpairment"
"Disposal gain/(loss)=$ttmDisposalIncome"
"Fair-value gain/(loss), assets held for sale=$ttmHfsFairValueIncome"
"Unrealized financial-instrument gain/(loss)=$ttmUnrealizedFinancialIncome"
"Debt-conversion inducement expense=$ttmDebtConversionExpense"
