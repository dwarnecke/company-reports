# All inputs are USD millions except shares (millions) and stated percentages.
$ErrorActionPreference = 'Stop'
[decimal]$testFactor = 1
1..2 | ForEach-Object { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne 100) { throw 'Decimal arithmetic check failed' }

# Columns: FY25, FY24, FY23, nine months FY26, nine months FY25.
$inputs = [ordered]@{
    Revenue = @(63887,51574,35819,71089,45872)
    EBIT = @(25484,13463,16207,35306,17976)
    NetIncome = @(23126,5895,14082,29747,14608)
    Depreciation = @(574,593,502,484,426)
    IntangibleAndROUAmortization = @(8201,9417,3333,6047,6116)
    Capex = @(623,548,452,1013,386)
    ARCash = @(-2717,2327,-187,-6544,-2066)
    InventoryCash = @(-510,150,27,-2253,-420)
    APCash = @(-118,121,209,2313,-236)
    EmployeeAccrualCash = @(300,78,-279,-619,-110)
    OtherCurrentCash = @(-1837,-5323,-628,-2893,-1028)
    OtherLongTermCash = @(-3618,-1990,-785,1036,-2295)
    SBC = @(7568,5741,2171,6287,5373)
    CashAcquisitionsNet = @(0,25978,53,0,0)
    BusinessSaleProceeds = @(300,3485,0,0,300)
    InvestmentPurchases = @(597,175,346,756,261)
    InvestmentSales = @(248,156,228,320,147)
    ResearchExpense = @(10977,9310,5253,8855,7996)
    CashOperations = @(27537,19962,18085,32950,19834)
    InterestExpense = @(3210,3953,1622,2355,2449)
    RepurchaseCash = @(2450,7176,5824,8450,2450)
}
[decimal]$dealPrice = 79648
[decimal]$eucSale = 3485
[decimal]$increasedSoftwareOpexProfit = 20765 - 5639
$series = @{}
foreach ($name in $inputs.Keys) { $series[$name] = [decimal[]]$inputs[$name] }
$series['DA'] = [decimal[]](0..4 | ForEach-Object {
    $series.Depreciation[$_] + $series.IntangibleAndROUAmortization[$_]
})
$series['CurrentWCInvestment'] = [decimal[]](0..4 | ForEach-Object {
    -($series.ARCash[$_] + $series.InventoryCash[$_] + $series.APCash[$_] +
      $series.EmployeeAccrualCash[$_] + $series.OtherCurrentCash[$_])
})
$series['NetInvestmentPurchases'] = [decimal[]](0..4 | ForEach-Object {
    $series.InvestmentPurchases[$_] - $series.InvestmentSales[$_]
})
foreach ($name in (@($inputs.Keys) + @('DA','CurrentWCInvestment','NetInvestmentPurchases'))) {
    $row = $series[$name]
    [pscustomobject]@{
        Line = $name
        TTM = $row[0]+$row[3]-$row[4]
        FY25 = $row[0]
        FY24 = $row[1]
        FY23 = $row[2]
        NineMonths26 = $row[3]
        NineMonths25 = $row[4]
    } | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
$ttmEbit = $series.EBIT[0] + $series.EBIT[3] - $series.EBIT[4]
$ttmInterest = $series.InterestExpense[0] + $series.InterestExpense[3] - $series.InterestExpense[4]
'TTM interest coverage: {0:N2}x' -f ($ttmEbit / $ttmInterest)
'FY25 interest coverage: {0:N2}x' -f ($series.EBIT[0] / $series.InterestExpense[0])
'VMware rough incremental pretax segment earnings yield: {0:P1}' -f ($increasedSoftwareOpexProfit / ($dealPrice - $eucSale))
'9M26 repurchases per reported rounded share: {0:N2}' -f ([decimal]8450 / 25)
'FY25 repurchases per reported rounded share: {0:N2}' -f ([decimal]2450 / 16)
'9M26 gross purchases of financial investments including short term: 756'
'Decimal check: 121 / (1.1 x 1.1) = 100'
'FY24 repurchases per reported rounded share: {0:N2}' -f ([decimal]7176 / 67)
'FY23 repurchases per reported rounded share: {0:N2}' -f ([decimal]5824 / 91)
'Program repurchases since FY23, USD millions: {0:N0}' -f ([decimal]5824 + 7176 + 2450 + 8450)
'Program shares retired since FY23, millions: {0:N0}' -f ([decimal]91 + 67 + 16 + 25)
'TTM semiconductor revenue, USD millions: {0:N0}' -f ([decimal]36858 + 48363 - 25786)
'TTM software revenue, USD millions: {0:N0}' -f ([decimal]27029 + 22726 - 20086)
'Q3 FY26 non-AI semiconductor implied revenue, USD millions: {0:N0}' -f ([decimal]20839 - 16700)
'TTM CFO less capex and economic SBC, USD millions: {0:N0}' -f ([decimal]40653 - 1250 - 8482)


