$ErrorActionPreference = 'Stop'

# YUMC Research-stage baseline calculations. All monetary inputs are US$ millions
# and come from the 2025 Form 10-K and the 2026 Q3 Form 10-Q unless stated.

# Sanity test requested by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity test failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

# TTM inputs: FY 2025 + nine months ended 9/30/26 - nine months ended 9/30/25.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]11797, [decimal]9886, [decimal]8974)
    NetIncomeAttributable = @([decimal]929, [decimal]864, [decimal]789)
    DepreciationAndAmortization = @([decimal]448, [decimal]358, [decimal]333)
    CapitalExpenditures = @([decimal]626, [decimal]417, [decimal]385)
    ShareBasedCompensation = @([decimal]42, [decimal]33, [decimal]32)
    OperatingProfit = @([decimal]1290, [decimal]1246, [decimal]1103)
    ClosuresAndImpairment = @([decimal]37, [decimal]16, [decimal]22)
    InvestmentLoss = @([decimal]24, [decimal]12, [decimal]25)
    NetBorrowing = @([decimal]-100, [decimal]1510, [decimal]-100)
    PizzaHutBrandAcquisition = @([decimal]0, [decimal]1202, [decimal]0)
}

# Working-capital cash-flow effects exclude income taxes, lease liabilities and
# 'other'. A positive cash-flow effect is a working-capital release, so reported
# working-capital investment is its negative.
$fy25WcCashEffect = [decimal]-11 + [decimal]-14 + [decimal]-51 + [decimal]-33
$ytd26WcCashEffect = [decimal]-19 + [decimal]22 + [decimal]69 + [decimal]21
$ytd25WcCashEffect = [decimal]-5 + [decimal]25 + [decimal]-19 + [decimal]-9
$fy25WcInvestment = -$fy25WcCashEffect
$ytd26WcInvestment = -$ytd26WcCashEffect
$ytd25WcInvestment = -$ytd25WcCashEffect
$ttmWcInvestment = Ttm $fy25WcInvestment $ytd26WcInvestment $ytd25WcInvestment

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm[$line] = Ttm $v[0] $v[1] $v[2]
}
$ttm['WorkingCapitalInvestment'] = $ttmWcInvestment

# Five-year filed history.
$history = @(
    [ordered]@{ Year=2021; Revenue=[decimal]9853; OperatingProfit=[decimal]1386; NetIncome=[decimal]990; DA=[decimal]516; Capex=[decimal]689; SBC=[decimal]41; WcCashEffect=([decimal]-5+[decimal]-16+[decimal]-72+[decimal]118) },
    [ordered]@{ Year=2022; Revenue=[decimal]9569; OperatingProfit=[decimal]629; NetIncome=[decimal]442; DA=[decimal]602; Capex=[decimal]679; SBC=[decimal]42; WcCashEffect=([decimal]-1+[decimal]-19+[decimal]207+[decimal]16) },
    [ordered]@{ Year=2023; Revenue=[decimal]10978; OperatingProfit=[decimal]1106; NetIncome=[decimal]827; DA=[decimal]453; Capex=[decimal]710; SBC=[decimal]64; WcCashEffect=([decimal]-6+[decimal]-19+[decimal]-35+[decimal]84) },
    [ordered]@{ Year=2024; Revenue=[decimal]11303; OperatingProfit=[decimal]1162; NetIncome=[decimal]911; DA=[decimal]476; Capex=[decimal]705; SBC=[decimal]41; WcCashEffect=([decimal]-9+[decimal]8+[decimal]-27+[decimal]-3) },
    [ordered]@{ Year=2025; Revenue=[decimal]11797; OperatingProfit=[decimal]1290; NetIncome=[decimal]929; DA=[decimal]448; Capex=[decimal]626; SBC=[decimal]42; WcCashEffect=$fy25WcCashEffect }
)

# Owner cash flow is intentionally calculated without adding back SBC.
$ownerCashBeforeOtherReinvestment = $ttm.NetIncomeAttributable + $ttm.DepreciationAndAmortization - $ttm.CapitalExpenditures - $ttm.WorkingCapitalInvestment
$reportedOwnerCashAfterPizzaHutAndBorrowing = $ownerCashBeforeOtherReinvestment - $ttm.PizzaHutBrandAcquisition + $ttm.NetBorrowing

# Balance-sheet and share inputs at the latest reported/date-specific points.
$cash = [decimal]535
$shortInvestments = [decimal]1132
$longDepositsAndNotes = [decimal]670
$restrictedDeposits = [decimal]21
$minimumOperatingCashJudgment = [decimal]500
$debt = [decimal]1549
$cashLikeAvailable = $cash + $shortInvestments + $longDepositsAndNotes - $restrictedDeposits
$excessCashLike = $cashLikeAvailable - $minimumOperatingCashJudgment
$netExcessCashAfterDebt = $excessCashLike - $debt

$coverShares = [decimal]336.860181
$incrementalDilution = [decimal]1
$valuationShares = $coverShares + $incrementalDilution

# 2025 unit economics. Average store count is the simple mean of year-end 2024
# and 2025 company-owned units. Segment asset returns are GAAP operating profit
# divided by the simple average of reported segment assets, not a full ROIC.
$kfcAvgCompanyStores = ([decimal]10187 + [decimal]11032) / [decimal]2
$phAvgCompanyStores = ([decimal]3525 + [decimal]3830) / [decimal]2
$kfcSalesPerAvgStore = [decimal]8717 / $kfcAvgCompanyStores
$phSalesPerAvgStore = [decimal]2282 / $phAvgCompanyStores
$kfcRestaurantProfitPerAvgStore = [decimal]1514 / $kfcAvgCompanyStores
$phRestaurantProfitPerAvgStore = [decimal]292 / $phAvgCompanyStores
$kfcSegmentAssetReturn = [decimal]1285 / (([decimal]5334 + [decimal]5560) / [decimal]2)
$phSegmentAssetReturn = [decimal]183 / (([decimal]914 + [decimal]952) / [decimal]2)

# Capital allocation and one-off cross-checks.
$capitalAllocation2023To2025 = [ordered]@{
    CapitalExpenditures = [decimal]710 + [decimal]705 + [decimal]626
    ShareRepurchasesCashFlow = [decimal]613 + [decimal]1249 + [decimal]1144
    CashDividends = [decimal]216 + [decimal]248 + [decimal]353
}
$ttmMeituanLoss = Ttm ([decimal]26) ([decimal]18) ([decimal]26)
$pizzaHutCashPriceTo2024OperatingProfit = [decimal]1202 / [decimal]153

'DECIMAL TEST: 2 + 3 = ' + $known
''
'TTM (FY 2025 + 9M26 - 9M25), US$mm'
foreach ($line in $ttm.Keys) {
    '{0,-32} {1,12:N3}' -f $line, $ttm[$line]
}
'TTM operating margin              {0,12:N3}%' -f (Pct $ttm.OperatingProfit $ttm.Revenue)
'TTM net margin                    {0,12:N3}%' -f (Pct $ttm.NetIncomeAttributable $ttm.Revenue)
'TTM SBC / revenue                 {0,12:N3}%' -f (Pct $ttm.ShareBasedCompensation $ttm.Revenue)
''
'WORKING CAPITAL RECHECK, US$mm (investment positive = cash use)'
'FY25 cash effect={0:N0}; investment={1:N0}' -f $fy25WcCashEffect,$fy25WcInvestment
'9M26 cash effect={0:N0}; investment={1:N0}' -f $ytd26WcCashEffect,$ytd26WcInvestment
'9M25 cash effect={0:N0}; investment={1:N0}' -f $ytd25WcCashEffect,$ytd25WcInvestment
'TTM investment = {0} + ({1}) - ({2}) = {3:N0}' -f $fy25WcInvestment,$ytd26WcInvestment,$ytd25WcInvestment,$ttmWcInvestment
''
'FIVE-YEAR HISTORY'
'Year Revenue OpMargin NetMargin Capex/Rev DA/Rev WCInv WCInv/Rev SBC/Rev'
foreach ($h in $history) {
    $wcInvestment = -$h.WcCashEffect
    '{0} {1,7:N0} {2,8:N2}% {3,8:N2}% {4,9:N2}% {5,6:N2}% {6,5:N0} {7,8:N2}% {8,7:N2}%' -f `
        $h.Year,$h.Revenue,(Pct $h.OperatingProfit $h.Revenue),(Pct $h.NetIncome $h.Revenue),` 
        (Pct $h.Capex $h.Revenue),(Pct $h.DA $h.Revenue),$wcInvestment,(Pct $wcInvestment $h.Revenue),(Pct $h.SBC $h.Revenue)
}
''
'OWNER CASH FLOW, TTM US$mm'
'Net income attributable                         {0,10:N0}' -f $ttm.NetIncomeAttributable
'+ D&A                                           {0,10:N0}' -f $ttm.DepreciationAndAmortization
'- capex                                         {0,10:N0}' -f $ttm.CapitalExpenditures
'- working-capital investment                    {0,10:N0}' -f $ttm.WorkingCapitalInvestment
'= before other reinvestment / borrowing         {0,10:N0}' -f $ownerCashBeforeOtherReinvestment
'- Pizza Hut brand acquisition                   {0,10:N0}' -f $ttm.PizzaHutBrandAcquisition
'+ net borrowing                                 {0,10:N0}' -f $ttm.NetBorrowing
'= reported after acquisition and financing      {0,10:N0}' -f $reportedOwnerCashAfterPizzaHutAndBorrowing
''
'EXCESS ASSETS AND SHARES'
'Available cash-like assets                      {0,10:N0}' -f $cashLikeAvailable
'- minimum operating cash (judgment)             {0,10:N0}' -f $minimumOperatingCashJudgment
'= excess cash-like assets                       {0,10:N0}' -f $excessCashLike
'- debt                                          {0,10:N0}' -f $debt
'= net excess cash after debt                    {0,10:N0}' -f $netExcessCashAfterDebt
'Cover shares (10/30/26, mm)                     {0,10:N3}' -f $coverShares
'+ incremental dilution (Q3 run-rate, mm)        {0,10:N3}' -f $incrementalDilution
'= valuation diluted shares (mm)                 {0,10:N3}' -f $valuationShares
''
'2025 UNIT ECONOMICS (US$mm per average company-owned store)'
'KFC sales / average store                       {0,10:N3}' -f $kfcSalesPerAvgStore
'KFC restaurant profit / average store           {0,10:N3}' -f $kfcRestaurantProfitPerAvgStore
'Pizza Hut sales / average store                 {0,10:N3}' -f $phSalesPerAvgStore
'Pizza Hut restaurant profit / average store     {0,10:N3}' -f $phRestaurantProfitPerAvgStore
'KFC operating profit / average segment assets   {0,10:N2}%' -f ([decimal]100*$kfcSegmentAssetReturn)
'Pizza Hut OP / average segment assets           {0,10:N2}%' -f ([decimal]100*$phSegmentAssetReturn)
''
'CAPITAL ALLOCATION / ONE-OFF CHECKS'
'2023-25 capex, US$mm                            {0,10:N0}' -f $capitalAllocation2023To2025.CapitalExpenditures
'2023-25 share repurchases, cash flow, US$mm     {0,10:N0}' -f $capitalAllocation2023To2025.ShareRepurchasesCashFlow
'2023-25 cash dividends, US$mm                   {0,10:N0}' -f $capitalAllocation2023To2025.CashDividends
'TTM Meituan mark-to-market loss, US$mm          {0,10:N0}' -f $ttmMeituanLoss
'PH cash purchase / 2024 PH operating profit     {0,10:N2}x' -f $pizzaHutCashPriceTo2024OperatingProfit
