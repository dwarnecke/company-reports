# USD millions unless otherwise stated. Signs follow the source for cash-flow changes.
# Sandisk FY26 10-K pp. 59, 61, and Q1 FY27 10-Q pp. 6, 8, 27-30, 43.
# The June 2025 prospectus, pp. F-5 and F-7, supplies FY22 and FY23.
$annual = [ordered]@{
    Revenue = 20248,7355,6663,6086,9754
    GrossProfit = 14472,2212,1072,430,3244
    OperatingIncome = 12389,-1377,-468,-2035,1200
    NetIncome = 11433,-1641,-672,-2143,1064
    DAndA = 149,163,224,448,525
    Capex = 177,204,166,219,410
    SBC = 232,182,149,165,171
    JVLoanOut = 462,333,243,627,809
    JVLoanIn = 187,515,482,641,718
    JVInvestingDistributions = 0,176,0,0,0
    DivestitureProceeds = 25,401,0,0,25
    NanyaPurchase = 970,0,0,0,0
    RDExpense = 1328,1132,1061,1167,1362
    OperatingCashFlow = 11671,84,-309,-713,1151
    InterestExpense = 73,63,40,31,15
}
$firstQuarter = [ordered]@{
    Revenue = 11031,2308
    GrossProfit = 9378,687
    OperatingIncome = 8780,176
    NetIncome = 8101,112
    DAndA = 43,36
    Capex = 54,50
    SBC = 91,53
    JVLoanOut = 151,87
    JVLoanIn = 3,97
    JVInvestingDistributions = 0,0
    DivestitureProceeds = 34,25
    NanyaPurchase = 0,0
    RDExpense = 384,316
    OperatingCashFlow = 6363,488
    InterestExpense = 2,40
}
$wcCashFlow = @(
    @(-3640,-619,109,60,10,460,1374,1217,-129),
    @(-100,-160,93,-23,-1,21,25,-11,-224),
    @(-395,314,32,21,-30,99,-38,17,-106),
    @(750,-277,-124,-23,-104,-56,31),
    @(-165,-56,39,-78,160,-31,-469),
    @(-1877,-318,197,89,-24,-215,97,287,14),
    @(-125,172,30,86,-65,35,25,-3,135)
)
$taxPayableChanges = 1370,0,0,0,0,403,-40
$split = [decimal]8
$latestBasic = [decimal]142289365
$latestAwardUnits = [decimal]5700000
$fy25Basic = [decimal]146000000
$fy26Basic = [decimal]146000000
$q1BalanceSheetBasic = [decimal]144000000
$quarterDilutedWeighted = [decimal]154000000
$q4BuybackShares = [decimal]2836275
$q4AveragePaid = [decimal]1600
$q1BuybackParts = @(1851864,1298505)
$q1BuybackPrices = @([decimal]'1551.37',[decimal]'1638.10')

function Get-DecimalSum($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}

if ((Get-DecimalSum @(5,7,-2)) -ne 10 -or [decimal]121 / 100 -ne [decimal]'1.21') { throw 'Arithmetic check failed' }
foreach ($key in $annual.Keys) {
    $fy = $annual[$key]
    $q = $firstQuarter[$key]
    $ltm = [decimal]$fy[0] + [decimal]$q[0] - [decimal]$q[1]
    Write-Output ("{0}: {1} | {2}" -f $key, $ltm, ($fy -join ' | '))
}
$wc = foreach ($period in $wcCashFlow) { -(Get-DecimalSum $period) }
$wcAll = for ($i=0; $i -lt $wc.Count; $i++) { $wc[$i] - [decimal]$taxPayableChanges[$i] }
Write-Output ("Non-tax WC investment: {0} | {1}" -f ($wc[0]+$wc[5]-$wc[6]), ($wc[0..4] -join ' | '))
Write-Output ("All WC changes on cash flow statement (excludes separately placed FY25 parent accrued-interest settlement): {0} | {1}" -f ($wcAll[0]+$wcAll[5]-$wcAll[6]), ($wcAll[0..4] -join ' | '))
$q1BuybackCash = [decimal]$q1BuybackParts[0]*$q1BuybackPrices[0] + [decimal]$q1BuybackParts[1]*$q1BuybackPrices[1]
Write-Output ("Latest basic / indicative fully diluted: {0} / {1}" -f ($latestBasic*$split), (($latestBasic+$latestAwardUnits)*$split))
Write-Output ("Quarter diluted weighted average: {0}" -f ($quarterDilutedWeighted*$split))
Write-Output ("Historical FY25/FY26 basic (rounded as filed): {0} / {1}" -f ($fy25Basic*$split), ($fy26Basic*$split))
Write-Output ("FY26 / Q1 split-adjusted shares repurchased: {0} / {1}" -f ($q4BuybackShares*$split), ((Get-DecimalSum $q1BuybackParts)*$split))
Write-Output ("FY26 / Q1 split-adjusted average buyback consideration per share: {0:N2} / {1:N2}" -f ($q4AveragePaid/$split), ($q1BuybackCash/(Get-DecimalSum $q1BuybackParts)/$split))
Write-Output ("FY26 / LTM EBIT to GAAP interest: {0:N1} / {1:N1}" -f ([decimal]12389/73), ([decimal]20993/35))
Write-Output ("Q1 balance sheet basic (rounded as filed): {0}" -f ($q1BalanceSheetBasic*$split))
Write-Output ("Nanya unrealized mark / cost appreciation: {0:P2}" -f ([decimal]2289/970-1))
Write-Output ("FY22-FY25 cumulative CFO less gross owned capex and net JV funding, USD millions: {0}" -f ([decimal]1151-713-309+84-410-219-166-204-91+14+239+358))


