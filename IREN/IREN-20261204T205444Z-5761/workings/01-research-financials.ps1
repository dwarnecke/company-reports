# Values in USD millions unless stated. Fiscal figures from FY26 10-K F-7 and F-11.
# September quarters from Q1 FY27 10-Q pp. 9 and 12, reported in whole millions.
$annual = @{
    'Revenue' = @(707.007,501.023,187.192)
    'Operating income' = @(-1046.714,17.327,-27.234)
    'Net income' = @(-702.621,86.941,-28.920)
    'D&A' = @(417.729,181.136,50.470)
    'SBC' = @(205.023,42.642,23.636)
    'Site and other PP&E' = @(2998.006,573.456,141.855)
    'Computer hardware' = @(1335.081,799.171,338.054)
    'Purchased intangibles' = @(107.573,0,0)
    'Acquisitions, net cash out' = @(92.483,0,0)
    'Investment deposits, gross' = @(213.623,19.502,18.600)
    'Operating cash flow' = @(2100.418,245.886,52.219)
    'Customer deferred-revenue inflow' = @(1841.662,-1.674,2.558)
    'Finance expense' = @(59.251,11.045,0.098)
}
$quarter = @{
    'Revenue' = @(228,240)
    'Operating income' = @(-186,-76)
    'Net income' = @(-263,385)
    'D&A' = @(148,85)
    'SBC' = @(106,72)
    'Site and other PP&E' = @(2131,180)
    'Computer hardware' = @(2693,100)
    'Purchased intangibles' = @(65,0)
    'Acquisitions, net cash out' = @(-13,0)
    'Investment deposits, gross' = @(337,0)
    'Operating cash flow' = @(529,142)
    'Customer deferred-revenue inflow' = @(645,22)
    'Finance expense' = @(73,9)
}
# Signed operating cash changes: receivables, other assets, trade/accrued payables,
# other operating liabilities, and operating prepayments/deposits.
$workingCapitalAnnual = @(
    @(-29.434,0.494,38.017,49.506,-67.727),
    @(-9.656,0,16.689,2.718,-22.227),
    @(-5.588,0,10.072,0.409,2.940)
)
$workingCapitalQuarter = @(
    @(-205,4,-11,53,-1),
    @(-13,0,3,49,-12)
)
$segmentAI = @(@(128.795,16.394),@(16.932,1.319))
$segmentMining = @(@(578.212,484.629),@(202.774,157.673))
$latestOrdinary = 424357381
$options = 5050763
$rsus = 31720097
$nvidiaRights = 30000000
$convertShares = 127225107
$priorOrdinary = 258103209
$unrestrictedCash = 3522
$principal = 10041
$financeLeases = 311
$priorFiscalEquity = 1817.488
$latestFiscalEquity = 4185.613
$priorQuarterOperatingIncome = -186
$priorQuarterContractualInterest = 48
$priorQuarterFinanceExpense = 73

$ErrorActionPreference = 'Stop'
if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed' }
$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]'1.1' }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Discount factor check failed' }

function Sum-CashItems($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}

$annual['Working-capital investment'] = @($workingCapitalAnnual | ForEach-Object { -(Sum-CashItems $_) })
$quarter['Working-capital investment'] = @($workingCapitalQuarter | ForEach-Object { -(Sum-CashItems $_) })
foreach ($series in @($annual,$quarter)) {
    $series['Cash PP&E capex'] = @(for ($i = 0; $i -lt $series['Site and other PP&E'].Count; $i++) {
        [decimal]$series['Site and other PP&E'][$i] + [decimal]$series['Computer hardware'][$i]
    })
}
$result = foreach ($line in ($annual.Keys | Sort-Object)) {
    $ttm = [decimal]$annual[$line][0] + [decimal]$quarter[$line][0] - [decimal]$quarter[$line][1]
    [pscustomobject]@{Line=$line; TTM=$ttm; FY26=$annual[$line][0]; FY25=$annual[$line][1]; FY24=$annual[$line][2]}
}
$result | Format-Table -AutoSize
"AI segment gross profit FY26/FY25: $([decimal]$segmentAI[0][0]-[decimal]$segmentAI[1][0]), $([decimal]$segmentAI[0][1]-[decimal]$segmentAI[1][1])"
"Mining segment gross profit FY26/FY25: $([decimal]$segmentMining[0][0]-[decimal]$segmentMining[1][0]), $([decimal]$segmentMining[0][1]-[decimal]$segmentMining[1][1])"
"Employee-award gross shares: $($latestOrdinary + $options + $rsus)"
"All-in gross contingent shares: $($latestOrdinary + $options + $rsus + $nvidiaRights + $convertShares)"
"Basic growth since FY25 close (%): $([decimal]100 * ([decimal]$latestOrdinary / [decimal]$priorOrdinary - 1))"
"Principal less unrestricted cash, plus finance leases (USDm): $($principal + $financeLeases - $unrestrictedCash)"
"Q1 FY27 EBIT / contractual interest and total finance expense: $([decimal]$priorQuarterOperatingIncome / $priorQuarterContractualInterest), $([decimal]$priorQuarterOperatingIncome / $priorQuarterFinanceExpense)"
"FY26 reported ROE on average equity (%): $([decimal]100 * [decimal]$annual['Net income'][0] / (([decimal]$priorFiscalEquity + [decimal]$latestFiscalEquity) / 2))"

# Original cash prepayment for the Citi forward-linked shares.
$forwardCosts = @([decimal]73717000,[decimal]92500000)
$forwardShares = @(5701203,8817900)
"Forward weighted payment per underlying share: $(($forwardCosts[0] + $forwardCosts[1]) / ($forwardShares[0] + $forwardShares[1]))"
