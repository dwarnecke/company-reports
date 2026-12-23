$ErrorActionPreference = 'Stop'

# RingCentral 2025 10-K pp. 68, 71 and Q3 2026 10-Q pp. 6, 10. All inputs in USD millions.
# Column order is FY25, FY24, FY23, 9M26, 9M25. Charges and cash uses are generally positive.
$series = [ordered]@{
    'Revenue' = @(2515.142, 2400.395, 2202.429, 1977.253, 1871.109)
    'Operating income' = @(120.551, 2.670, -198.811, 154.199, 78.110)
    'Net income' = @(43.391, -58.288, -165.240, 639.433, 20.424)
    'D&A' = @(222.603, 222.609, 233.940, 170.598, 166.402)
    'Cash PP&E capex' = @(30.104, 24.994, 23.513, 24.127, 22.113)
    'Cash internal-use software' = @(57.110, 55.534, 52.227, 48.640, 42.242)
    'Cash paid for acquisitions, net' = @(20.754, 26.291, 14.709, 7.929, 20.754)
    'Purchases of intangibles and long-term investments' = @(0, 2.540, 0, 0, 0)
    'Cash paid for contingent consideration' = @(0, 10.345, 3.567, 4.889, 0)
    'SBC expense' = @(269.658, 339.059, 426.679, 176.446, 206.049)
    'Deferred/prepaid commissions cash-flow use' = @(111.563, 130.730, 156.734, 84.493, 78.136)
    'Commission amortization' = @(163.550, 162.552, 138.134, 117.761, 123.003)
    'Operating asset write-down' = @(11.440, 0, 0, 0, 11.440)
    'Debt extinguishment loss / (gain)' = @(4.988, 0, -53.400, 14.722, 4.988)
    'Deferred tax allowance release (benefit)' = @(0, 0, 0, 544.861, 0)
    'Operating cash flow' = @(617.427, 483.276, 399.662, 550.369, 468.438)
    'Interest expense' = @(60.279, 64.995, 35.997, 50.611, 46.521)
    'Cash interest, net of swap' = @(54.021, 59.045, 16.629, 58.361, 49.617)
    'Cash income taxes' = @(12.435, 17.752, 10.940, 12.661, 10.295)
    'Cash paid for common repurchases' = @(334.446, 322.356, 311.088, 192.973, 199.036)
}
# Cash flow statement signs for AR, prepaid/other, AP, accrued/other, deferred revenue.
$workingCapitalChanges = @(
    @(-13.815, -18.963, 4.100, 10.462, 6.746),
    @(-30.481, 19.811, -29.793, -37.433, 19.592),
    @(-57.819, 14.492, -21.213, 9.101, 17.681),
    @(-1.531, -2.944, -2.420, 23.942, 26.838),
    @(-7.298, -1.196, 12.500, -4.852, -0.298)
)
# Historical bookings/revenue and operating results, FY20 to FY22 Form 10-K for FY22.
$oldRevenue = @(1183.657, 1594.754, 1988.330)
$oldEbit = @(-113.239, -301.786, -649.475)
$oldWriteDown = 283.689
$subscriptionRevenue = @(2426.879, 2297.192, 2100.329, 1909.759, 1804.661)
$otherRevenue = @(88.263, 103.203, 102.100, 67.494, 66.448)
$subscriptionCosts = @(616.190, 593.294, 557.050, 474.753, 457.821)
$otherCosts = @(107.043, 112.213, 107.241, 71.119, 81.905)
$quarterEbit = 53.886
$quarterRevenue = 676.043
# Year-end capital FY23 to FY25. Debt and cash from 2024/2025 10-Ks.
$capitalDebt = @(1560.391, 1540.391, 1261.315)
$capitalCommonBook = @(-502.569, -550.919, -588.119)
$capitalPreferredBook = 199.449
$capitalCash = @(222.195, 242.811, 132.564)
$capitalDeferredTax = @(0.601, 4.216, 2.070)
$illustrativeTax = 0.25
# 2025 10-K Note 11, Q3 10-Q Notes 5, 10, 11 and 13, November 2026 DEF 14A.
$shareHistory = @(93.467, 90.718, 85.199, 84.449)
$annualRepurchasedShares = @(10.066, 9.600, 11.798)
$interimRepurchasedShares = 5.224
$classA = 74.562363
$classB = 9.754538
$incentiveIncrement = 3.085
$grossAwards = 4.877
$preferredConversion = 0.742900
$preferredLiquidation = 200.0
$quarterAvgDiluted = 87.687
$q3GrossDebt = 1016.890
$q3Cash = 110.118
$restrictedCash = 8.400
$revolver = 305.000
$octLoanPayment = 20.000
$octNotesRedemption = 25.000
$maturities = @(12.224, 48.901, 48.901, 48.901, 857.963)
$deferredTaxAsset = 546.912
$swapDesignated = 285.0

function Get-Trailing([double[]]$Values) { $Values[0] + $Values[3] - $Values[4] }
function Format-Amounts([double[]]$Values) { ($Values | ForEach-Object { '{0:N3}' -f $_ }) -join ' | ' }

$series['Working capital investment (ex commissions and leases)'] = @(
    foreach ($column in $workingCapitalChanges) { -($column | Measure-Object -Sum).Sum }
)
$series['Capex incl internal-use software'] = @(for ($i = 0; $i -lt 5; $i++) {
    $series['Cash PP&E capex'][$i] + $series['Cash internal-use software'][$i]
})
$series['OCF less total capex'] = @(for ($i = 0; $i -lt 5; $i++) {
    $series['Operating cash flow'][$i] - $series['Capex incl internal-use software'][$i]
})
$series['OCF less total capex and expensed SBC'] = @(for ($i = 0; $i -lt 5; $i++) {
    $series['OCF less total capex'][$i] - $series['SBC expense'][$i]
})
$series['Net income ex allowance release'] = @(for ($i = 0; $i -lt 5; $i++) {
    $series['Net income'][$i] - $series['Deferred tax allowance release (benefit)'][$i]
})

'USD millions | TTM Sep26 | FY25 | FY24 | FY23 | 9M26 | 9M25'
foreach ($item in $series.GetEnumerator()) {
    "{0} | {1}" -f $item.Key, (Format-Amounts (@((Get-Trailing $item.Value)) + $item.Value))
}
$rev = $series['Revenue']
$ebit = $series['Operating income']
$ttmEbit = Get-Trailing $ebit
$ttmRevenue = Get-Trailing $rev
$debtAfterOctober = $q3GrossDebt - $octLoanPayment - $octNotesRedemption
$availableCash = $q3Cash - $restrictedCash
$capital = @(for ($i = 0; $i -lt 3; $i++) {
    $capitalDebt[$i] + $capitalCommonBook[$i] + $capitalPreferredBook - $capitalCash[$i] - $capitalDeferredTax[$i]
})
'Revenue yoy FY24/FY25/9M26: {0:P2}, {1:P2}, {2:P2}' -f ($rev[1]/$rev[2]-1),($rev[0]/$rev[1]-1),($rev[3]/$rev[4]-1)
'Operating margins FY20 to FY22: {0:P2}, {1:P2}, {2:P2}. FY22 excluding write-down: {3:P2}' -f ($oldEbit[0]/$oldRevenue[0]),($oldEbit[1]/$oldRevenue[1]),($oldEbit[2]/$oldRevenue[2]),(($oldEbit[2]+$oldWriteDown)/$oldRevenue[2])
'Operating margins FY23 to FY25, TTM, Q3: {0:P2}, {1:P2}, {2:P2}, {3:P2}, {4:P2}' -f ($ebit[2]/$rev[2]),($ebit[1]/$rev[1]),($ebit[0]/$rev[0]),($ttmEbit/$ttmRevenue),($quarterEbit/$quarterRevenue)
'FY25/FY24 subscription GP and other GP: {0}' -f (Format-Amounts @(($subscriptionRevenue[0]-$subscriptionCosts[0]),($subscriptionRevenue[1]-$subscriptionCosts[1]),($otherRevenue[0]-$otherCosts[0]),($otherRevenue[1]-$otherCosts[1])))
'Capital FY23/FY24/FY25: {0}' -f (Format-Amounts $capital)
'FY24/FY25 accounting ROIC after illustrative tax: {0:P2}, {1:P2}' -f (($ebit[1]*(1-$illustrativeTax))/(($capital[0]+$capital[1])/2)),(($ebit[0]*(1-$illustrativeTax))/(($capital[1]+$capital[2])/2))
'Reported and cash TTM EBIT/interest: {0:N2}x, {1:N2}x' -f ($ttmEbit/(Get-Trailing $series['Interest expense'])),($ttmEbit/(Get-Trailing $series['Cash interest, net of swap']))
'Q3 free cash, undrawn revolver, combined liquidity and net principal: {0}' -f (Format-Amounts @($availableCash,$revolver,($availableCash+$revolver),($q3GrossDebt-$availableCash)))
'October debt after announced redemption, Q3 cash pro forma for stated principal only: {0}' -f (Format-Amounts @($debtAfterOctober,($availableCash-$octLoanPayment-$octNotesRedemption)))
'Q3 dated maturities: {0}' -f (Format-Amounts $maturities)
'November basic, diluted common, mechanically as-converted, gross awards plus basic, reported Q3 average diluted: {0}' -f (Format-Amounts @(($classA+$classB),($classA+$classB+$incentiveIncrement),($classA+$classB+$incentiveIncrement+$preferredConversion),($classA+$classB+$grossAwards),$quarterAvgDiluted))
'Historical share count FY23/FY24/FY25/Sep26: {0}' -f (Format-Amounts $shareHistory)
$cashBuybacks = $series['Cash paid for common repurchases']
'Aggregate cash repurchases FY23 through 9M26: {0:N3}; shares repurchased: {1:N3} million' -f ($cashBuybacks[0]+$cashBuybacks[1]+$cashBuybacks[2]+$cashBuybacks[3]),((($annualRepurchasedShares | Measure-Object -Sum).Sum)+$interimRepurchasedShares)
'Common share reduction FY23 end to latest reported: {0:P2}; 9M26 gross debt reduction: {1:N3}' -f (1-($classA+$classB)/$shareHistory[0]),($capitalDebt[2]-$q3GrossDebt)
