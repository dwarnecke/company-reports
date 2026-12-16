$ErrorActionPreference = 'Stop'
# Financials in USD millions, shares in millions. Inputs: LKQ FY25 10-K and Sep 26 10-Q.
$financials = [ordered]@{
    'Revenue, continuing' = @(13651,13823,13269,10196,10339)
    'Operating income' = @(993,1145,1324,495,840)
    'Net income, consolidated' = @(608,693,938,188,542)
    'Net income attributable to LKQ' = @(607,690,936,189,541)
    'Continuing income attributable to LKQ' = @(596,666,932,187,521)
    'D&A, continuing incl cost of sales' = @(409,392,303,305,303)
    'D&A, cash flow statement' = @(418,406,319,305,312)
    'Capex, continuing' = @(211,298,322,130,155)
    'Capex, cash flow statement' = @(216,311,358,130,160)
    'SBC, cash flow statement' = @(34,30,40,27,27)
    'Acquisition cash investment' = @(-1,49,2225,37,-2)
    'CFO' = @(1063,1121,1356,466,733)
    'Impairment of goodwill and operating net assets' = @(52,0,0,111,0)
    'Restructuring and transaction costs, statement line' = @(42,135,65,71,33)
    'Gross interest expense' = @(224,238,191,164,170)
    'Segment EBITDA' = @(1509,1687,1707,992,1188)
}
# Signed CFO changes: receivables, inventories, other assets, payable, other liabilities.
$workingCapital = @(
    @(-16,-49,-13,156,-75), @(-2,-253,-59,251,17), @(5,71,-23,-5,37),
    @(-238,99,-25,-143,83), @(-212,54,-6,-44,3)
)
$cash = [decimal]319
$grossDebt = [decimal]3743
$undrawnAvailability = [decimal]1339
$basicShares = [decimal]252.398077
$incrementalDilution = [decimal]0.3
$ceoSignOnRsus = [decimal]0.588958
$repurchases = @(@(3000,72), @(159,4.5), @(161,4.5), @(83,3.1))
# Shareholders' capital including NCI, at Sep 26, Dec 25 and Dec 24. 2026 interest and EBIT are TTM.
$equity = @(6318,6561,6032)
$carryingDebt = @(3717,3663,4162)
$cashBalances = @(319,319,234)
$normalizedTax = [decimal]0.25

function Get-Trailing([decimal]$year, [decimal]$currentYtd, [decimal]$priorYtd) {
    $year + $currentYtd - $priorYtd
}
if ((Get-Trailing 100 80 70) -ne 110) { throw 'Trailing period check failed.' }
if ((([decimal]100 / [decimal]1.1) / [decimal]1.1) -ne ([decimal]100 / [decimal]1.21)) {
    throw 'Decimal arithmetic check failed.'
}
$financials['Working capital investment'] = @(
    foreach ($period in $workingCapital) {
        $cashChange = [decimal]0
        foreach ($value in $period) { $cashChange += [decimal]$value }
        -$cashChange
    }
)
'Line | TTM | FY25 | FY24 | FY23 | 9M26 | 9M25'
foreach ($line in $financials.Keys) {
    $v = $financials[$line]
    $ttm = Get-Trailing $v[0] $v[3] $v[4]
    "$line | $ttm | $($v -join ' | ')"
}
"Gross debt less cash: $($grossDebt - $cash)"
"Available liquidity: $($cash + $undrawnAvailability)"
"Point-in-time diluted shares estimate: $($basicShares + $incrementalDilution + $ceoSignOnRsus)"
$operation = $financials['Operating income']
$interest = $financials['Gross interest expense']
$ttmOperating = Get-Trailing $operation[0] $operation[3] $operation[4]
$ttmInterest = Get-Trailing $interest[0] $interest[3] $interest[4]
'TTM GAAP EBIT / gross interest: {0:F2}' -f ($ttmOperating / $ttmInterest)
foreach ($pair in $repurchases) {
    'Average repurchase price: {0:F2}' -f ([decimal]$pair[0] / [decimal]$pair[1])
}
$capital = @(for ($i = 0; $i -lt $equity.Count; $i++) {
    [decimal]$equity[$i] + [decimal]$carryingDebt[$i] - [decimal]$cashBalances[$i]
})
'FY25 GAAP ROIC proxy: {0:P2}' -f ([decimal]$operation[0] * (1-$normalizedTax) / (($capital[1]+$capital[2])/2))
'TTM GAAP ROIC proxy: {0:P2}' -f ($ttmOperating * (1-$normalizedTax) / (($capital[0]+$capital[1])/2))


