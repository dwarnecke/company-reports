$ErrorActionPreference = 'Stop'

# Latest available MarketScreener Projected Income Statement, CAD millions.
$fx=1.4371d
$shares=435.572041d
$fyRevenue=@(3430d,3965d,4429d)
$fyNetIncome=@(495.2d,1104d,1355d)
$nineMonthsRevenue=2278.201d
$nineMonthsNetIncome=198.686d
$marketEPS=@(1.04d,2.67d,3.46d)
$baseSales=@(2689.615d,2942.981d)
$baseIncome=@(359.029d,467.588d)
$weightedSales=@(2635.822864d,2851.973240d)
$weightedIncome=@(351.977539d,438.627488d)

function Realign($years,[decimal]$actual9months) {
    return @(
        ((($years[0]-$actual9months)*20d/92d+$years[1]*345d/365d)/$fx),
        (($years[1]*20d/365d+$years[2]*346d/366d)/$fx)
    )
}
if (100d*0.9d*0.9d -ne 81d) { throw 'Decimal check failed.' }
$streetSales=Realign $fyRevenue $nineMonthsRevenue
$streetIncome=Realign $fyNetIncome $nineMonthsNetIncome

'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
for($p=0;$p -lt 2;$p++) {
    '| P{0} | MarketScreener rebased | {1:N2} | {2:N2} | {3:N3} |' -f ($p+1),$streetSales[$p],$streetIncome[$p],($streetIncome[$p]/$shares)
    '| P{0} | Probability-weighted model | {1:N2} | {2:N2} | {3:N3} |' -f ($p+1),$weightedSales[$p],$weightedIncome[$p],($weightedIncome[$p]/$shares)
    '| P{0} | Contracted Fuel | {1:N2} | {2:N2} | {3:N3} |' -f ($p+1),$baseSales[$p],$baseIncome[$p],($baseIncome[$p]/$shares)
}
for($p=0;$p -lt 2;$p++) {
    $gap=$streetIncome[$p]-$baseIncome[$p]
    $scale=($streetSales[$p]-$baseSales[$p])*$baseIncome[$p]/$baseSales[$p]
    'P{0} net gap {1:N4} scale {2:N4} joint unallocated margin and basis {3:N4}' -f ($p+1),$gap,$scale,($gap-$scale)
}
'Implied FY net income/EPS ratios, millions: {0:N2}, {1:N2}, {2:N2}' -f ($fyNetIncome[0]/$marketEPS[0]),($fyNetIncome[1]/$marketEPS[1]),($fyNetIncome[2]/$marketEPS[2])
'Desjardins quoted CAD165 consensus diagnostic ${0:N2} at run FX' -f (165d/$fx)
