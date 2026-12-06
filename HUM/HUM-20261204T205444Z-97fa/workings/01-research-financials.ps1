$annual2025 = [ordered]@{ Revenue=129664; OperatingIncome=2704; NetIncome=1203; AttributableIncome=1188; IncomeStatementDA=698; CashFlowDA=824; NetCapex=523; SBC=241; Acquisitions=81; InvestmentIncome=1006; Interest=631; CFO=921 }
$annual2024 = [ordered]@{ Revenue=117761; OperatingIncome=2562; NetIncome=1214; AttributableIncome=1207; IncomeStatementDA=839; CashFlowDA=968; NetCapex=568; SBC=207; Acquisitions=89; InvestmentIncome=1226; Interest=660; CFO=2966 }
$annual2023 = [ordered]@{ Revenue=106374; OperatingIncome=4013; NetIncome=2484; AttributableIncome=2489; IncomeStatementDA=779; CashFlowDA=917; NetCapex=794; SBC=175; Acquisitions=233; InvestmentIncome=1069; Interest=493; CFO=3981 }
$nineMonths2026 = [ordered]@{ Revenue=121670; OperatingIncome=3189; NetIncome=2038; AttributableIncome=2042; IncomeStatementDA=480; CashFlowDA=569; NetCapex=390; SBC=183; Acquisitions=1007; InvestmentIncome=844; Interest=607; CFO=5383 }
$nineMonths2025 = [ordered]@{ Revenue=97149; OperatingIncome=3512; NetIncome=1979; AttributableIncome=1984; IncomeStatementDA=534; CashFlowDA=630; NetCapex=344; SBC=193; Acquisitions=5; InvestmentIncome=874; Interest=485; CFO=2573 }

# Cash flow changes in receivables, other assets, benefits payable, other liabilities,
# unearned revenue, and other net. Cash investment is the opposite sign.
$annual2025WC = @(-570, -2173, -472, 1322, 96, 0)
$annual2024WC = @(-669, 1003, 199, -373, -6, 108)
$annual2023WC = @(-337, -1318, 915, 841, -20, 113)
$nineMonths2026WC = @(439, -1274, 3160, 221, -86, 17)
$nineMonths2025WC = @(16, -1374, -351, 1317, 5, 27)
$insuranceOperating2025 = [decimal]1664
$insuranceOperating2024 = [decimal]1289
$centerWellOperating2025 = [decimal]1339
$centerWellOperating2024 = [decimal]1329
$insuranceExternal2025 = [decimal]123842
$insuranceExternal2024 = [decimal]113070
$centerWellExternal2025 = [decimal]4816
$centerWellExternal2024 = [decimal]3465
$endShares = [decimal]120103250
$q3Diluted = [decimal]121828000
$q3Basic = [decimal]120094000

$ErrorActionPreference = 'Stop'
$check = [decimal]1
foreach ($period in 1..2) { $check /= [decimal]'1.25' }
if ($check -ne [decimal]'0.64') { throw 'Decimal check failed.' }
'Known decimal test: 0.64'
function Get-WorkingCapitalInvestment($cashChanges) {
    $cashSource = [decimal]0
    foreach ($item in $cashChanges) { $cashSource += [decimal]$item }
    return -$cashSource
}
$annual2025['WorkingCapitalInvestment'] = Get-WorkingCapitalInvestment $annual2025WC
$annual2024['WorkingCapitalInvestment'] = Get-WorkingCapitalInvestment $annual2024WC
$annual2023['WorkingCapitalInvestment'] = Get-WorkingCapitalInvestment $annual2023WC
$nineMonths2026['WorkingCapitalInvestment'] = Get-WorkingCapitalInvestment $nineMonths2026WC
$nineMonths2025['WorkingCapitalInvestment'] = Get-WorkingCapitalInvestment $nineMonths2025WC
$ttm = [ordered]@{}
foreach ($line in $annual2025.Keys) {
    $ttm[$line] = [decimal]$annual2025[$line] + [decimal]$nineMonths2026[$line] - [decimal]$nineMonths2025[$line]
    '{0} | {1} | {2} | {3} | {4} (9M26 {5}; 9M25 {6})' -f $line, $ttm[$line], $annual2025[$line], $annual2024[$line], $annual2023[$line], $nineMonths2026[$line], $nineMonths2025[$line]
}
'Reported TTM operating interest coverage: {0:N2}x' -f ($ttm.OperatingIncome / $ttm.Interest)
'TTM coverage excluding all investment income: {0:N2}x' -f (($ttm.OperatingIncome - $ttm.InvestmentIncome) / $ttm.Interest)
'Corporate revenue FY25, FY24: {0}, {1}' -f ($annual2025.Revenue - $insuranceExternal2025 - $centerWellExternal2025), ($annual2024.Revenue - $insuranceExternal2024 - $centerWellExternal2024)
'Corporate and elimination operating income FY25, FY24: {0}, {1}' -f ($annual2025.OperatingIncome - $insuranceOperating2025 - $centerWellOperating2025), ($annual2024.OperatingIncome - $insuranceOperating2024 - $centerWellOperating2024)
'Point-in-time diluted share estimate: {0:N0}' -f ($endShares + $q3Diluted - $q3Basic)
