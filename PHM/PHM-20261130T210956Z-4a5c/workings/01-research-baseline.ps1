$ErrorActionPreference = 'Stop'

# Filing inputs in USD thousands. Costs are positive magnitudes; cash-flow changes retain filed signs.
# Sources: PulteGroup FY2025, FY2023, FY2022 and FY2020 Forms 10-K and September 2026 Form 10-Q.
$filed = @'
Period,Revenue,HomeCost,LandOtherCost,FinancialServicesCost,SGA,Pretax,NetIncome,DA,Capex,SBC,InventoryCash,MortgageCash,OtherAssetsCash,OperatingLiabilitiesCash,CFO,JVInvestment,JVCapitalReturned,Acquisitions,HomeInterestCapitalized,HomeInterestReleased
FY2025,17311953,12341421,166041,231887,1573928,2911321,2218730,112507,122716,54823,-213372,15917,-293904,-239713,1871249,15744,63743,,104479,122112
FY2024,17946950,12311766,189893,224086,1321276,4005879,3083262,89162,118545,54690,-787475,-113327,-489623,-286460,1680794,16037,9179,,112416,111534
FY2023,16061578,11030206,124607,187280,1312642,3449267,2602372,80824,92201,48200,-354016,160934,-290631,-196884,2196762,23403,3265,,126040,124224
FY2022,16002979,10867879,119906,180696,1381222,3439558,2617317,70918,112661,42989,-2256690,266310,-140761,-104759,668466,64701,21704,10400,,
FY2021,13736995,9652074,134013,168486,1208698,2509845,1946320,69953,72781,36745,-1266398,-382813,-159906,640685,1004021,101591,53927,10400,,
FY2020,11036082,8004823,77626,175481,1011442,1728694,1406839,66081,58354,32843,2988,-56732,-46307,201649,1784342,753,27939,83251,,
FY2019,10212957,7628700,56098,130770,1044337,1339576,1016700,53999,58119,28368,-237741,-48261,-16668,140984,1076002,9515,214,163724,,
9M2026,11365375,8258644,100322,181306,1160497,1697041,1294726,76626,78221,44718,-1149355,179718,-127060,244207,636966,45773,21564,,85874,81979
9M2025,12701205,8968112,129504,173478,1184472,2256082,1717115,75549,91401,43221,-635860,143516,-203007,-161132,1100122,9171,45669,,78360,86756
'@ | ConvertFrom-Csv

$quarterEndNotes = [decimal]1808896
$quarterEndMortgageDebt = [decimal]383245
$quarterEndCash = [decimal]1369902
$quarterEndMortgageLoans = [decimal]433947
$latestBasicShares = [decimal]184086754
$latestQuarterIncrementalDilutedShares = [decimal]1205000
$millionsDivisor = [decimal]1000

# Known checks before using the same operations on the filings.
if (([decimal]1000 + [decimal]750 - [decimal]800) / $millionsDivisor -ne [decimal]0.95) {
    throw 'Known calculation failed.'
}
if (-([decimal]-60 + [decimal]-15 + [decimal]25) -ne [decimal]50) {
    throw 'Working-capital sign check failed.'
}

$inputs = [ordered]@{}
foreach ($row in $filed) {
    $values = [ordered]@{}
    foreach ($field in $row.PSObject.Properties) {
        if ($field.Name -eq 'Period') { continue }
        if ($field.Value -ne '') { $values[$field.Name] = [decimal]$field.Value }
    }
    $inputs[$row.Period] = $values
}

$trailing = [ordered]@{}
foreach ($metric in $inputs.FY2025.Keys) {
    $trailing[$metric] = $inputs.FY2025[$metric] + $inputs['9M2026'][$metric] - $inputs['9M2025'][$metric]
}
$inputs['TTM'] = $trailing

foreach ($period in 'TTM','FY2025','FY2024','FY2023','FY2022','FY2021','FY2020','FY2019','9M2026','9M2025') {
    $data = $inputs[$period]
    $operatingIncome = $data.Revenue - $data.HomeCost - $data.LandOtherCost - $data.FinancialServicesCost - $data.SGA
    $workingCapitalExMortgage = -($data.InventoryCash + $data.OtherAssetsCash + $data.OperatingLiabilitiesCash)
    $workingCapital = $workingCapitalExMortgage - $data.MortgageCash
    $results = [ordered]@{
        Revenue = $data.Revenue
        OperatingIncomeProxy = $operatingIncome
        Pretax = $data.Pretax
        NetIncome = $data.NetIncome
        DA = $data.DA
        Capex = $data.Capex
        SBC = $data.SBC
        InventoryInvestment = -$data.InventoryCash
        MortgageLoanInvestment = -$data.MortgageCash
        OtherAssetsInvestment = -$data.OtherAssetsCash
        OperatingLiabilitiesInvestment = -$data.OperatingLiabilitiesCash
        WorkingCapitalInvestmentExMortgage = $workingCapitalExMortgage
        TotalWorkingCapitalInvestment = $workingCapital
        CFO = $data.CFO
        JVInvestment = $data.JVInvestment
        JVCapitalReturned = $data.JVCapitalReturned
        Acquisitions = $data.Acquisitions
        HomeInterestCapitalized = $data.HomeInterestCapitalized
        HomeInterestReleased = $data.HomeInterestReleased
    }
    Write-Output "$period (USD millions)"
    foreach ($name in $results.Keys) {
        if ($null -ne $results[$name]) { '{0,-36} {1,12:N3}' -f $name, ($results[$name] / $millionsDivisor) }
    }
}

Write-Output 'Balance sheet and shares'
'Gross consolidated debt ($m)         {0:N3}' -f (($quarterEndNotes + $quarterEndMortgageDebt) / $millionsDivisor)
'Cash less homebuilding notes ($m)    {0:N3}' -f (($quarterEndCash - $quarterEndNotes) / $millionsDivisor)
'Mortgage loans less warehouse ($m)   {0:N3}' -f (($quarterEndMortgageLoans - $quarterEndMortgageDebt) / $millionsDivisor)
'Estimated diluted common shares      {0:N0}' -f ($latestBasicShares + $latestQuarterIncrementalDilutedShares)
