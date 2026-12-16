$ErrorActionPreference = 'Stop'

# Quantinuum FY statements and Q3 2026 10-Q. All inputs in USD thousands.
$annual = [ordered]@{
    Revenue = @(30931, 22979); OperatingIncome = @(-199295, -152754)
    NetIncome = @(-192561, -144071); DA = @(29775, 32225)
    Capex = @(65077, 13982); SBC = @(0, 363)
    CashLicense = @(10000, 0); NonCashLicense = @(59952, 0)
    CashAcquisitions = @(0, 0); OperatingCash = @(-160273, -120910)
    NetRD = @(165421, 122242); CostOfRevenue = @(4730, 10807)
    Hardware = @(16526, 0); CloudResearchSupport = @(14780, 23256)
}
$nineMonths = [ordered]@{
    Revenue = @(22285, 23908); OperatingIncome = @(-764992, -133841)
    NetIncome = @(-850964, -139442); DA = @(27868, 22442)
    Capex = @(64705, 61021); SBC = @(484699, 0)
    CashLicense = @(0, 0); NonCashLicense = @(0, 0)
    CashAcquisitions = @(0, 0); OperatingCash = @(-229912, -96859)
    NetRD = @(519433, 117822); CostOfRevenue = @(14618, 3728)
    Hardware = @(0, 16526); CloudResearchSupport = @(22102, 7712)
}
# Signed indirect cash flow rows after changes in operating assets and liabilities.
# Order: trade receivables, related receivables, other current assets, net lease
# investment, other assets, payables, related payables, deferred revenue to
# Honeywell, accrued liabilities, other liabilities.
$workingCashFY25 = @(-258, -98, -6762, 5773, -1161, -5431, 1155, 0, 11746, 585)
$workingCashFY24 = @(-3773, -469, -9306, 0, -399, -5140, -2, -86, 631, 0)
$workingCash9m26 = @(1804, 224, -20836, 4330, -16100, 4864, -1126, 0, 12481, -253)
$workingCash9m25 = @(1769, 424, -1064, 4330, 926, 5718, 76, 0, 7052, 84)
$ipoSbc = [decimal]431651
$cash = [decimal]1936114

$discountFactor = [decimal]1
for ($year = 0; $year -lt 2; $year++) { $discountFactor *= [decimal]1.10 }
$check = [decimal]100 / $discountFactor
if ([decimal]::Round($check, 6) -ne [decimal]82.644628) { throw 'Decimal check failed' }
Write-Output ('Decimal check, 100 / (1.10 x 1.10) = {0:F6}' -f $check)

function Get-CashInvestment($cashChanges) {
    $total = [decimal]0
    foreach ($item in $cashChanges) { $total -= [decimal]$item }
    return $total
}

$annual.WorkingCapitalAndOther = @((Get-CashInvestment $workingCashFY25), (Get-CashInvestment $workingCashFY24))
$nineMonths.WorkingCapitalAndOther = @((Get-CashInvestment $workingCash9m26), (Get-CashInvestment $workingCash9m25))
# Exclude the separately labeled lease investment and other non-current balance rows.
$currentIndexes = @(0, 1, 2, 5, 6, 7, 8)
$annual.WorkingCapital = @((Get-CashInvestment $workingCashFY25[$currentIndexes]), (Get-CashInvestment $workingCashFY24[$currentIndexes]))
$nineMonths.WorkingCapital = @((Get-CashInvestment $workingCash9m26[$currentIndexes]), (Get-CashInvestment $workingCash9m25[$currentIndexes]))
$ttm = @{}
Write-Output 'Line | TTM | FY2025 | FY2024 | 9M2026 | 9M2025 (USDm)'
foreach ($line in $annual.Keys) {
    $latest = [decimal]$annual[$line][0]
    $prior = [decimal]$annual[$line][1]
    $currentYtd = [decimal]$nineMonths[$line][0]
    $priorYtd = [decimal]$nineMonths[$line][1]
    $ttm[$line] = $latest + $currentYtd - $priorYtd
    Write-Output ('{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3}' -f $line, ($ttm[$line] / 1000), ($latest / 1000), ($prior / 1000), ($currentYtd / 1000), ($priorYtd / 1000))
}
$burn = -$ttm.OperatingCash + $ttm.Capex + $ttm.CashLicense
$equivalentRunway = $cash / $burn
Write-Output ('TTM cash use before financing: ${0:F3}m. Static cash-use equivalent: {1:F2} years.' -f ($burn / 1000), $equivalentRunway)
Write-Output ('TTM operating loss after removing IPO SBC only: ${0:F3}m' -f (($ttm.OperatingIncome + $ipoSbc) / 1000))
Write-Output ('Reported nine-month revenue YoY: {0:P2}' -f ([decimal]$nineMonths.Revenue[0] / [decimal]$nineMonths.Revenue[1] - 1))
Write-Output ('FY25 revenue YoY: {0:P2}; 9M cloud, research and support YoY: {1:P2}' -f ([decimal]$annual.Revenue[0] / [decimal]$annual.Revenue[1] - 1), ([decimal]$nineMonths.CloudResearchSupport[0] / [decimal]$nineMonths.CloudResearchSupport[1] - 1))
