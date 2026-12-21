$ErrorActionPreference = 'Stop'
# ServiceNow 2025 10-K statements and 2026 Q3 10-Q statements. USD billions.
$year2024 = @{ Equity=[decimal]9.609; Debt=[decimal]1.489; Cash=[decimal]2.304; Marketable=[decimal]7.569; Strategic=[decimal]0.472; EBIT=[decimal]1.364 }
$year2025 = @{ Equity=[decimal]12.964; Debt=[decimal]1.491; Cash=[decimal]3.726; Marketable=[decimal]6.329; Strategic=[decimal]1.542; EBIT=[decimal]1.824 }
$september2026 = @{ Equity=[decimal]13.096; Debt=[decimal]7.524; Cash=[decimal]2.393; Marketable=[decimal]4.568; Strategic=[decimal]2.050; EBIT=[decimal]1.493 }
$cashFloor = [decimal]0.500
$tax = [decimal]0.245
$fy25Pretax = [decimal]2.261
$fy25CashTax = [decimal]0.283
$nineMonthPretax = [decimal]1.481
$nineMonthTaxCash = [decimal]0.198
$adobe = [decimal[]]@(23.769, 6.488, 0.557, 1.942)
$workday = [decimal[]]@(9.552, 2.616, 0.344, 1.626)
$atlassian = [decimal[]]@(6.185, 1.541178, 0.206368)
$nowRevenue = [decimal]15.431
$nowOperatingCosts = [decimal[]]@(5.009, 3.467, 1.308)
$nowFunctionSBC = [decimal[]]@(0.646, 1.008, 0.283)

function Measure-InvestedCapital($Row) { $Row.Equity+$Row.Debt-$Row.Cash-$Row.Marketable+$cashFloor-$Row.Strategic }
if ((Measure-InvestedCapital @{ Equity=10; Debt=5; Cash=3; Marketable=2; Strategic=1 }) -ne [decimal]9.5) { throw 'Capital check failed.' }
$ic2024 = Measure-InvestedCapital $year2024
$ic2025 = Measure-InvestedCapital $year2025
$latestIC = Measure-InvestedCapital $september2026
'Opening capital FY2024 / FY2025 / Sep26: {0:F3} / {1:F3} / {2:F3}' -f $ic2024,$ic2025,$latestIC
'FY2025 after-tax ROIC on average capital: {0:P2}' -f ($year2025.EBIT*(1-$tax)/(($ic2024+$ic2025)/2))
'TTM after-tax ROIC on latest ending capital: {0:P2}' -f ($september2026.EBIT*(1-$tax)/$latestIC)
'FY25 and 9M26 cash taxes as share of reported pretax income: {0:P2} / {1:P2}' -f ($fy25CashTax/$fy25Pretax),($nineMonthTaxCash/$nineMonthPretax)
'Adobe S&M excluding SBC {0:P2}, total SBC {1:P2}' -f (($adobe[1]-$adobe[2])/$adobe[0]),($adobe[3]/$adobe[0])
'Workday S&M excluding SBC {0:P2}, total SBC {1:P2}' -f (($workday[1]-$workday[2])/$workday[0]),($workday[3]/$workday[0])
'NOW TTM non-SBC functional S&M, R&D and G&A: {0:P2} / {1:P2} / {2:P2}' -f (($nowOperatingCosts[0]-$nowFunctionSBC[0])/$nowRevenue),(($nowOperatingCosts[1]-$nowFunctionSBC[1])/$nowRevenue),(($nowOperatingCosts[2]-$nowFunctionSBC[2])/$nowRevenue)
