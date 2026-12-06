$ErrorActionPreference = 'Stop'

# Source inputs in USD thousands. Columns are FY25, FY24, FY23, 9M26, 9M25.
$financialInputs = [ordered]@{
    Revenue = @(601799, 436214, 244592, 702248, 422147)
    GrossProfit = @(207181, 116149, 51409, 251140, 138949)
    OperatingIncome = @(-228838, -189801, -177918, -192672, -177796)
    NetIncome = @(-198209, -190175, -182571, -173957, -145287)
    DA = @(43935, 33655, 29744, 57651, 29191)
    Capex = @(156285, 67093, 54707, 84185, 106631)
    Receivables = @(667, -1428, 1452, -68468, -19442)
    ContractAssets = @(2296, -50161, -3501, -60769, 12608)
    Inventory = @(-39885, -12398, -15562, -83731, -25567)
    Prepaids = @(-15460, 7591, -14586, -20501, -17455)
    TradePayables = @(10220, 24800, 15585, 6892, -1634)
    Accruals = @(-1931, 9086, -3275, -280, 2671)
    EmployeeBenefits = @(1523, 5304, 5484, 11875, 43417)
    ContractLiabilities = @(-21606, 76865, 30992, 144485, -9187)
    OtherCurrentLiabilities = @(849, 3249, -7563, 9859, -1358)
    SBC = @(71099, 56816, 53461, 66001, 52894)
    AcquisitionsCashNet = @(132441, 0, 18966, 44271, 132441)
    AcquisitionsStock = @(137653, 838, 2087, 160802, 137653)
    ResearchAndDevelopment = @(270716, 174394, 119054, 261330, 191937)
    SGandA = @(165303, 131556, 110273, 182482, 124808)
    CFO = @(-165521, -48890, -98867, -127254, -100990)
    InterestExpense = @(26489, 26179, 17525, 2178, 21470)
    LaunchRevenue = @(199042, 125376, 71894, 161323, 123159)
    LaunchGrossProfit = @(81270, 34590, 8067, 66082, 45195)
    SystemsRevenue = @(402757, 310838, 172698, 540925, 298988)
    SystemsGrossProfit = @(125911, 81559, 43342, 185058, 93754)
}
$currentLines = @('Receivables', 'ContractAssets', 'Inventory', 'Prepaids', 'TradePayables',
    'Accruals', 'EmployeeBenefits', 'ContractLiabilities', 'OtherCurrentLiabilities')
$coverCommon = [decimal]632020915
$collaredForward = [decimal]7451200
$preferredLastReported = [decimal]40951250
$employeeCommonEquivalents = [decimal]11169834
$noteCommonEquivalents = [decimal]255585

$factor = [decimal]1
foreach ($period in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Decimal present value check failed.' }

$workingCapital = foreach ($column in 0..4) {
    $investment = [decimal]0
    foreach ($line in $currentLines) { $investment -= [decimal]($financialInputs[$line][$column]) }
    $investment
}
$financialInputs['WorkingCapitalInvestment'] = @($workingCapital)
$result = foreach ($line in $financialInputs.Keys) {
    $v = $financialInputs[$line]
    $ttm = [decimal]($v[0]) + [decimal]($v[3]) - [decimal]($v[4])
    [pscustomobject]@{ Line = $line; TTM = $ttm / 1000; FY25 = [decimal]($v[0]) / 1000;
        FY24 = [decimal]($v[1]) / 1000; FY23 = [decimal]($v[2]) / 1000;
        NineMonths26 = [decimal]($v[3]) / 1000; NineMonths25 = [decimal]($v[4]) / 1000 }
}
$result | Format-Table -AutoSize
$economicShares = $coverCommon + $collaredForward + $preferredLastReported
'Diluted with remaining notes kept as debt: {0}' -f ($economicShares + $employeeCommonEquivalents)
'Diluted with remaining notes converted: {0}' -f ($economicShares + $employeeCommonEquivalents + $noteCommonEquivalents)
$ebit = ($result | Where-Object Line -eq 'OperatingIncome').TTM
$interest = ($result | Where-Object Line -eq 'InterestExpense').TTM
'TTM EBIT divided by reported interest expense: {0:N2}' -f ($ebit / $interest)
