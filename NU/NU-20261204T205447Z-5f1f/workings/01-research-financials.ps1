# Nu Holdings consolidated IFRS, raw inputs in US$ thousands.
# Columns are FY2025, FY2024, FY2023, 9M2026, 9M2025.
# 2025 Form 20-F F-7, F-14–15 and 3Q26 Form 6-K pp. 5, 11–12.
$lines = [ordered]@{
    Revenue = @(15774741,11517075,8028976,16301539,11088875)
    Interest = @(13434683,9631043,6439712,14039202,9438357)
    Fees = @(2340058,1886032,1589264,2262337,1650518)
    FundingCost = @(4578680,2834859,2036925,4397430,3201904)
    Transactions = @(366183,260324,215930,387085,241789)
    CreditLoss = @(4204876,3168983,2285218,4868715,2963219)
    GrossProfit = @(6625002,5252909,3490903,6648309,4681963)
    NetOpex = @(2752894,2457711,1951825,3093358,1887914)
    Pretax = @(3868419,2795198,1539078,3540912,2790724)
    NetIncome = @(2871672,1972112,1030530,3024078,1976873)
    ParentNetIncome = @(2868892,1972112,1030530,3023091,1976514)
    DA = @(97968,77128,62895,120553,69962)
    TangibleCapex = @(7215,5418,20243,38847,6949)
    CashIntangibles = @(333554,169572,156760,305881,271213)
    SBC = @(271845,272382,212551,330852,208571)
    AcquisitionCash = @(1539,5637,0,0,0)
    AcquisitionShares = @(2467,75308,0,1167,1583)
    AssociateInvestment = @(0,99365,0,4957,0)
    CashFromOperations = @(3500464,2399044,1266189,-1049562,2669433)
}
# Cash-flow statement changes, with filed signs. Investment is minus the sum.
$balances = @(
    ,@(-4812896,-2552241,699076,-4874138,-3643301)
    ,@(-12445835,-5873063,-7878307,-11659724,-8605990)
    ,@(-10306930,-7024003,-3577534,-9893393,-7706230)
    ,@(406251,385192,-1136488,555299,401170)
    ,@(-2749819,805963,-4540463,-686307,-1340493)
    ,@(-828600,369190,-60982,-897811,-780969)
    ,@(12861282,5910612,7664820,5591089,9347544)
    ,@(4132411,-528511,2818592,3207093,2436827)
    ,@(5791,3750,25935,12766,36215)
    ,@(2659676,1111830,1279987,2009086,2490960)
)
$ceoNewAward = [decimal]13577733
$buybackCashThousands = [decimal]500393
$repurchased = [decimal]40659600
$basicLatest = [decimal]4838534315
$q3DilutiveComp = [decimal]44299000
$q3DilutiveAcquisitions = [decimal]2108000
$check = [decimal]100 * [decimal]1.10 * [decimal]1.10
if ($check -ne [decimal]121) { throw 'Decimal arithmetic check failed.' }

$lines['OperatingIncome'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$lines.GrossProfit[$i] - [decimal]$lines.NetOpex[$i]
})
$lines['WorkingCapitalInvestment'] = @(for ($i=0; $i -lt 5; $i++) {
    $investment = [decimal]0
    foreach ($balance in $balances) { $investment -= [decimal]$balance[$i] }
    $investment
})
$lines['TotalCashCapex'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$lines.TangibleCapex[$i] + [decimal]$lines.CashIntangibles[$i]
})
$lines['OperatingMarginPct'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]100 * [decimal]$lines.OperatingIncome[$i] / [decimal]$lines.Revenue[$i]
})
'| Line | LTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($name in $lines.Keys) {
    $v = $lines[$name]
    $ltm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    $scale = [decimal]1000
    if ($name -eq 'OperatingMarginPct') {
        $profit = $lines.OperatingIncome
        $revenue = $lines.Revenue
        $ltm = [decimal]100 * ($profit[0] + $profit[3] - $profit[4]) / ($revenue[0] + $revenue[3] - $revenue[4])
        $scale = [decimal]1
    }
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $name,($ltm/$scale),([decimal]$v[0]/$scale),([decimal]$v[1]/$scale),([decimal]$v[2]/$scale)
}
'Latest basic shares plus Q3 average dilutive increments = {0:N0}' -f ($basicLatest + $q3DilutiveComp + $q3DilutiveAcquisitions)
'Average all-in repurchase cost per share = {0:N4}' -f ($buybackCashThousands * [decimal]1000 / $repurchased)
'9M2026 gross pre-tax borrowing interest coverage proxy = {0:N2}' -f (([decimal]3540912 + [decimal]351487) / [decimal]351487)



'Pro forma share count with full new CEO award = {0:N0}' -f ($basicLatest + $q3DilutiveComp + $q3DilutiveAcquisitions + $ceoNewAward)

# Further capital and operating measures, sources as cited in the research.
$fy2024Equity = [decimal]7647076
$fy2025Equity = [decimal]11321562
$fy2025NetIncome = [decimal]2871672
$yearEndBasic = [decimal]4855673632
$employeeRepurchaseCash = [decimal]4607000
$employeeRepurchaseShares = [decimal]1221858
$brazilCustomerLinkedRevenue = [decimal]11038313
$totalCustomerLinkedRevenue = [decimal]12083766
$q3IfrsRevenue = [decimal]5820364
$q3ManagementRevenue = [decimal]6258500
$q3ManagementMonthlyArpac = [decimal]17.7
'FY2025 ROE using two FY-end balances = {0:P2}' -f ($fy2025NetIncome / (($fy2024Equity + $fy2025Equity) / [decimal]2))
'Basic shares change since December 2025 = {0:P2}' -f ($basicLatest / $yearEndBasic - [decimal]1)
'FY2021 contractual repurchase price = {0:N2}' -f ($employeeRepurchaseCash / $employeeRepurchaseShares)
'Brazil share of FY2025 customer-linked revenue = {0:P1}' -f ($brazilCustomerLinkedRevenue / $totalCustomerLinkedRevenue)
'Q3 IFRS annualized gross ARPAC proxy = {0:N0}' -f ($q3IfrsRevenue / $q3ManagementRevenue * $q3ManagementMonthlyArpac * [decimal]12)

