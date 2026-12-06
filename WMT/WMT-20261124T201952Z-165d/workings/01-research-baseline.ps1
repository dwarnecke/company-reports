$ErrorActionPreference = 'Stop'

# Walmart research-stage baseline calculations.
# All monetary inputs and outputs are USD millions unless stated otherwise.
# TTM bridge: FY2026 - nine months ended 2025-10-31 + nine months ended 2026-10-31.

# Small known decimal-arithmetic check required by the run policy.
[decimal]$checkLeft = 2
[decimal]$checkRight = 3
[decimal]$checkResult = $checkLeft + $checkRight
if ($checkResult -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

# Income statement inputs.
[decimal]$fy26Revenue = 713163
[decimal]$nineMonthFy26Revenue = 522507
[decimal]$nineMonthFy27Revenue = 554523
[decimal]$fy26OperatingIncome = 29825
[decimal]$nineMonthFy26OperatingIncome = 21117
[decimal]$nineMonthFy27OperatingIncome = 24646
[decimal]$fy26NetIncome = 22270
[decimal]$nineMonthFy26NetIncome = 17878
[decimal]$nineMonthFy27NetIncome = 17114
[decimal]$fy26OtherGainsLosses = -2075
[decimal]$nineMonthFy26OtherGainsLosses = -4192
[decimal]$nineMonthFy27OtherGainsLosses = 1266
[decimal]$fy26AdjustedEps = 2.64
[decimal]$nineMonthFy26AdjustedEps = 1.91
[decimal]$nineMonthFy27AdjustedEps = 2.12

# Cash-flow inputs.
[decimal]$fy26DA = 14203
[decimal]$nineMonthFy26DA = 10462
[decimal]$nineMonthFy27DA = 11763
[decimal]$fy26Capex = 26642
[decimal]$nineMonthFy26Capex = 18627
[decimal]$nineMonthFy27Capex = 22621
[decimal]$fy26Acquisitions = 53
[decimal]$nineMonthFy26Acquisitions = 44
[decimal]$nineMonthFy27Acquisitions = 998

# Cash-flow statement working-capital effects. Positive values are cash inflows.
# Core operating WC includes receivables, inventory, accounts payable and accrued liabilities.
# Accrued income taxes are shown separately because valuation conventions differ on inclusion.
[decimal]$fy26CoreWcCashEffect = -1136 - 1443 + 1611 + 1607
[decimal]$nineMonthFy26CoreWcCashEffect = -2128 - 8221 + 7277 + 894
[decimal]$nineMonthFy27CoreWcCashEffect = -1749 - 11898 + 8842 + 1179
[decimal]$fy26TaxWcCashEffect = 113
[decimal]$nineMonthFy26TaxWcCashEffect = 127
[decimal]$nineMonthFy27TaxWcCashEffect = -283

# Fiscal-year working-capital effects used for the baseline table.
[decimal]$fy25CoreWcCashEffect = -1106 - 2755 + 3228 + 379
[decimal]$fy24CoreWcCashEffect = -797 + 2017 + 2515 - 1324

# TTM calculations.
[decimal]$ttmRevenue = $fy26Revenue - $nineMonthFy26Revenue + $nineMonthFy27Revenue
[decimal]$ttmOperatingIncome = $fy26OperatingIncome - $nineMonthFy26OperatingIncome + $nineMonthFy27OperatingIncome
[decimal]$ttmNetIncome = $fy26NetIncome - $nineMonthFy26NetIncome + $nineMonthFy27NetIncome
[decimal]$ttmOtherGainsLosses = $fy26OtherGainsLosses - $nineMonthFy26OtherGainsLosses + $nineMonthFy27OtherGainsLosses
[decimal]$ttmApproxAdjustedEps = $fy26AdjustedEps - $nineMonthFy26AdjustedEps + $nineMonthFy27AdjustedEps
[decimal]$ttmDA = $fy26DA - $nineMonthFy26DA + $nineMonthFy27DA
[decimal]$ttmCapex = $fy26Capex - $nineMonthFy26Capex + $nineMonthFy27Capex
[decimal]$ttmAcquisitions = $fy26Acquisitions - $nineMonthFy26Acquisitions + $nineMonthFy27Acquisitions
[decimal]$ttmCoreWcCashEffect = $fy26CoreWcCashEffect - $nineMonthFy26CoreWcCashEffect + $nineMonthFy27CoreWcCashEffect
[decimal]$ttmTaxWcCashEffect = $fy26TaxWcCashEffect - $nineMonthFy26TaxWcCashEffect + $nineMonthFy27TaxWcCashEffect

# Positive working-capital investment means a cash use; negative means a cash release.
[decimal]$ttmCoreWcInvestment = -$ttmCoreWcCashEffect
[decimal]$ttmWcInvestmentIncludingTax = -($ttmCoreWcCashEffect + $ttmTaxWcCashEffect)
[decimal]$fy26CoreWcInvestment = -$fy26CoreWcCashEffect
[decimal]$fy25CoreWcInvestment = -$fy25CoreWcCashEffect
[decimal]$fy24CoreWcInvestment = -$fy24CoreWcCashEffect

# Management-defined adjusted operating-income bridge.
[decimal]$fy26OperatingAddbacks = 722 + 285 + 150
[decimal]$nineMonthFy26OperatingAddbacks = 722 + 285 + 150
[decimal]$nineMonthFy27OperatingAddbacks = 126 + 55
[decimal]$ttmOperatingAddbacks = $fy26OperatingAddbacks - $nineMonthFy26OperatingAddbacks + $nineMonthFy27OperatingAddbacks
[decimal]$ttmAdjustedOperatingIncome = $ttmOperatingIncome + $ttmOperatingAddbacks

# Segment unit-economics inputs (FY2026).
[decimal]$usUnits = 4611
[decimal]$usRevenue = 485599
[decimal]$usCostOfSales = 350360
[decimal]$usOperatingExpense = 110081
[decimal]$usOperatingIncome = 25158
[decimal]$usNetSales = 482975
[decimal]$usGrocerySales = 285482
[decimal]$usEcommerceSales = 99600
[decimal]$internationalUnits = 5743
[decimal]$internationalRevenue = 131988
[decimal]$internationalCostOfSales = 102576
[decimal]$internationalOperatingExpense = 24309
[decimal]$internationalOperatingIncome = 5103
[decimal]$internationalNetSales = 130423
[decimal]$internationalEcommerceSales = 35800
[decimal]$samsUnits = 601
[decimal]$samsRevenue = 95540
[decimal]$samsCostOfSales = 82459
[decimal]$samsOperatingExpense = 10639
[decimal]$samsOperatingIncome = 2442
[decimal]$samsNetSales = 93015
[decimal]$samsGrocerySales = 64706
[decimal]$samsEcommerceSales = 15000
[decimal]$weeklyCustomersMillions = 280
[decimal]$weeks = 52

function Show-MoneyBridge {
    param([string]$Name, [decimal]$Value)
    '{0}: ${1:N0} million' -f $Name, $Value
}

'Decimal check: {0} + {1} = {2}' -f $checkLeft, $checkRight, $checkResult
Show-MoneyBridge 'TTM total revenue' $ttmRevenue
Show-MoneyBridge 'TTM operating income' $ttmOperatingIncome
Show-MoneyBridge 'TTM consolidated net income' $ttmNetIncome
Show-MoneyBridge 'TTM other (gains) and losses (positive = loss)' $ttmOtherGainsLosses
'Approximate TTM management-adjusted EPS bridge: ${0:N2}' -f $ttmApproxAdjustedEps
Show-MoneyBridge 'TTM depreciation and amortization' $ttmDA
Show-MoneyBridge 'TTM capital expenditures' $ttmCapex
Show-MoneyBridge 'TTM core operating working-capital investment (positive = use of cash)' $ttmCoreWcInvestment
Show-MoneyBridge 'TTM working-capital investment including accrued income taxes' $ttmWcInvestmentIncludingTax
Show-MoneyBridge 'TTM business acquisitions' $ttmAcquisitions
Show-MoneyBridge 'TTM management-adjusted operating income' $ttmAdjustedOperatingIncome
Show-MoneyBridge 'FY2026 core working-capital investment (negative = release of cash)' $fy26CoreWcInvestment
Show-MoneyBridge 'FY2025 core working-capital investment (negative = release of cash)' $fy25CoreWcInvestment
Show-MoneyBridge 'FY2024 core working-capital investment (negative = release of cash)' $fy24CoreWcInvestment

'Walmart U.S. FY2026 revenue per ending unit: ${0:N2} million' -f ($usRevenue / $usUnits)
'Walmart U.S. FY2026 cost and operating expense per ending unit: ${0:N2} million' -f (($usCostOfSales + $usOperatingExpense) / $usUnits)
'Walmart U.S. FY2026 operating income per ending unit: ${0:N2} million' -f ($usOperatingIncome / $usUnits)
'International FY2026 revenue per ending unit: ${0:N2} million' -f ($internationalRevenue / $internationalUnits)
'International FY2026 cost and operating expense per ending unit: ${0:N2} million' -f (($internationalCostOfSales + $internationalOperatingExpense) / $internationalUnits)
'International FY2026 operating income per ending unit: ${0:N2} million' -f ($internationalOperatingIncome / $internationalUnits)
"Sam's Club U.S. FY2026 revenue per ending club: `${0:N2} million" -f ($samsRevenue / $samsUnits)
"Sam's Club U.S. FY2026 cost and operating expense per ending club: `${0:N2} million" -f (($samsCostOfSales + $samsOperatingExpense) / $samsUnits)
"Sam's Club U.S. FY2026 operating income per ending club: `${0:N2} million" -f ($samsOperatingIncome / $samsUnits)
'Approximate FY2026 net sales per weekly customer visit: ${0:N2}' -f (($fy26Revenue - 6750) / ($weeklyCustomersMillions * $weeks))
'Walmart U.S. grocery share of FY2026 net sales: {0:N1}%' -f (($usGrocerySales / $usNetSales) * 100)
'Walmart U.S. eCommerce share of FY2026 net sales: {0:N1}%' -f (($usEcommerceSales / $usNetSales) * 100)
'International eCommerce share of FY2026 net sales: {0:N1}%' -f (($internationalEcommerceSales / $internationalNetSales) * 100)
"Sam's Club U.S. grocery share of FY2026 net sales: {0:N1}%" -f (($samsGrocerySales / $samsNetSales) * 100)
"Sam's Club U.S. eCommerce share of FY2026 net sales: {0:N1}%" -f (($samsEcommerceSales / $samsNetSales) * 100)
