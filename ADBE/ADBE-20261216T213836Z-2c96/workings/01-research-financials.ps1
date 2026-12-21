$fy26Base = [decimal]26642
$fy25Base = [decimal]23769
$fy24Base = [decimal]21505
$fy23Base = [decimal]19409
$fy26 = @{ NineMonths = @(582, 1582, 180, 1560, 80, 7646, 6821, 278, -497, 67, -196, 3, 71); Q4 = @(228, 520, 50, 296, -10, 2802, 2024, -129, 235) }
$priorWorkingCapital = @(@(-275,-90,64,180,-45,771), @(143,-616,44,196,68,309), @(-159,-818,-49,146,-11,536))
$repurchaseCash = @(8845,11281,9500,4400)
$repurchaseShares = @(34.2,30.8,17.5,11.5)
$opIncome = @(9428,8706,6741,6650)
$interest = @(260,263,169,113)
$chargesFY26 = @(70,47,92,44)
$adjustedChargesFY24 = @(1007,100,-44)
$q3BasicShares = [decimal]391
$q4RepurchasedShares = [decimal]8.2
$estimatedQ4Issuance = [decimal]1.2
$estimatedNetAwardDilution = [decimal]1

function Add-Decimals($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

if ((Add-Decimals @(0.1, 0.2)) -ne [decimal]0.3) { throw 'Decimal check failed' }
'Decimal check passed: 0.1 + 0.2 = 0.3'
$ytd = $fy26.NineMonths
$q4 = $fy26.Q4
'FY26 D&A, SBC, capex, acquisitions, mixed other purchases net of Q4 sales, CFO and repurchases:'
for ($i = 0; $i -lt 7; $i++) { [decimal]$ytd[$i] + [decimal]$q4[$i] }
'FY26 through FY23 cash working-capital investment, including income-tax payable changes:'
-(Add-Decimals ($ytd[7..12] + $q4[7..8]))
foreach ($period in $priorWorkingCapital) { -(Add-Decimals $period) }
'FY26 through FY23 average cash paid per share delivered and EBIT/interest:'
for ($i = 0; $i -lt 4; $i++) {
    '{0:F2} | {1:F2}x' -f ([decimal]$repurchaseCash[$i] / [decimal]$repurchaseShares[$i]), ([decimal]$opIncome[$i] / [decimal]$interest[$i])
}
'FY26 and FY24 illustrative adjusted EBIT, retaining SBC and acquired-intangible amortization:'
[decimal]$opIncome[0] + (Add-Decimals $chargesFY26)
[decimal]$opIncome[2] + (Add-Decimals $adjustedChargesFY24)
'Cash plus short-term investments, debt carrying value, and net debt ($m):'
$cashAndShortTerm = [decimal]4726 + 1221
$debt = [decimal]1349 + 4743
$cashAndShortTerm
$debt
$debt - $cashAndShortTerm
'Revenue growth FY24, FY25, FY26:'
foreach ($pair in @(@($fy24Base,$fy23Base), @($fy25Base,$fy24Base), @($fy26Base,$fy25Base))) { '{0:P2}' -f ($pair[0] / $pair[1] - 1) }
'Working basic and diluted shares (millions), before unreported activity after fiscal close:'
$basic = $q3BasicShares - $q4RepurchasedShares + $estimatedQ4Issuance
$basic
$basic + $estimatedNetAwardDilution
'FY26 and FY25 subscription gross margins:'
'{0:P2} and {1:P2}' -f (([decimal]25871 - 2440) / 25871), (([decimal]22904 - 2027) / 22904)
'Semrush FY25/24 ending ARR per ending customer, and price / FY25 revenue:'
'{0:F0} / {1:F0} | {2:F2}x' -f ([decimal]471400000 / 108000), ([decimal]411600000 / 117000), ([decimal]1870 / [decimal]443.6)
'FY26 vs FY23 incremental adjusted EBIT / additional revenue:'
'{0:P2}' -f (([decimal]$opIncome[0] + (Add-Decimals $chargesFY26) - $opIncome[3]) / ($fy26Base - $fy23Base))
