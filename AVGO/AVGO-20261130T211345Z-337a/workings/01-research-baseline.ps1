# Broadcom Inc. research baseline. All money is USD millions and shares are millions.
# Annual: FY2025 Form 10-K, statements of operations and cash flows and Note 13.
# Interim: Q3 FY2026 Form 10-Q, statements of operations and cash flows and Notes 5, 6, 9 and 10.
# Signed cash-flow bridge inputs follow the filings. Positive investment outputs are uses of cash.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$fy25 = [ordered]@{
    Revenue=63887; OperatingIncome=25484; NetIncome=23126; PretaxIncome=22729; IncomeTax=-397; CashIncomeTax=2589
    Depreciation=574; AmortizationIncludingROU=8201; AcquisitionAmortization=8062
    Capex=623; CashFlowSBC=7568; OperatingSBC=7568; ResearchAndDevelopment=10977
    Receivables=-2717; Inventory=-510; Payables=-118; EmployeeLiabilities=300
    OtherCurrent=-1837; OtherLongTerm=-3618; OperatingCashFlow=27537
    AcquisitionsCashNet=0; DivestitureCash=300; RestructuringAndOther=667
    AcquisitionCosts=216; DebtExtinguishment=138; InvestmentsBought=597; InvestmentsSold=248
    SemiRevenue=36858; SemiCostOfRevenue=11740; SemiOperatingIncome=21232
    SoftwareRevenue=27029; SoftwareCostOfRevenue=1902; SoftwareOperatingIncome=20765
}
$fy24 = [ordered]@{
    Revenue=51574; OperatingIncome=13463; NetIncome=5895; PretaxIncome=9916; IncomeTax=3748; CashIncomeTax=3155
    Depreciation=593; AmortizationIncludingROU=9417; AcquisitionAmortization=9267
    Capex=548; CashFlowSBC=5741; OperatingSBC=5670; ResearchAndDevelopment=9310
    Receivables=2327; Inventory=150; Payables=121; EmployeeLiabilities=78
    OtherCurrent=-5323; OtherLongTerm=-1990; OperatingCashFlow=19962
    AcquisitionsCashNet=25978; DivestitureCash=3485; RestructuringAndOther=1787
    AcquisitionCosts=549; DebtExtinguishment=157; InvestmentsBought=175; InvestmentsSold=156
    SemiRevenue=30096; SemiCostOfRevenue=9809; SemiOperatingIncome=16759
    SoftwareRevenue=21478; SoftwareCostOfRevenue=2306; SoftwareOperatingIncome=13977
}
$fy23 = [ordered]@{
    Revenue=35819; OperatingIncome=16207; NetIncome=14082; PretaxIncome=15097; IncomeTax=1015; CashIncomeTax=1782
    Depreciation=502; AmortizationIncludingROU=3333; AcquisitionAmortization=3247
    Capex=452; CashFlowSBC=2171; OperatingSBC=2171; ResearchAndDevelopment=5253
    Receivables=-187; Inventory=27; Payables=209; EmployeeLiabilities=-279
    OtherCurrent=-628; OtherLongTerm=-785; OperatingCashFlow=18085
    AcquisitionsCashNet=53; DivestitureCash=0; RestructuringAndOther=248
    AcquisitionCosts=252; DebtExtinguishment=0; InvestmentsBought=346; InvestmentsSold=228
    SemiRevenue=28182; SemiCostOfRevenue=8447; SemiOperatingIncome=16486
    SoftwareRevenue=7637; SoftwareCostOfRevenue=615; SoftwareOperatingIncome=5639
}
$ytd26 = [ordered]@{
    Revenue=71089; OperatingIncome=35306; NetIncome=29747; PretaxIncome=33600; IncomeTax=3853; CashIncomeTax=2228
    Depreciation=484; AmortizationIncludingROU=6047; AcquisitionAmortization=5942
    Capex=1013; CashFlowSBC=6287; OperatingSBC=6287; ResearchAndDevelopment=8855
    Receivables=-6544; Inventory=-2253; Payables=2313; EmployeeLiabilities=-619
    OtherCurrent=-2893; OtherLongTerm=1036; OperatingCashFlow=32950
    AcquisitionsCashNet=0; DivestitureCash=0; RestructuringAndOther=312
    AcquisitionCosts=2; DebtExtinguishment=161; InvestmentsBought=756; InvestmentsSold=320
    SemiRevenue=48363; SemiCostOfRevenue=15414; SemiOperatingIncome=29554
    SoftwareRevenue=22726; SoftwareCostOfRevenue=1507; SoftwareOperatingIncome=18295
}
$ytd25 = [ordered]@{
    Revenue=45872; OperatingIncome=17976; NetIncome=14608; PretaxIncome=15860; IncomeTax=1252; CashIncomeTax=1834
    Depreciation=426; AmortizationIncludingROU=6116; AcquisitionAmortization=6010
    Capex=386; CashFlowSBC=5373; OperatingSBC=5373; ResearchAndDevelopment=7996
    Receivables=-2066; Inventory=-420; Payables=-236; EmployeeLiabilities=-110
    OtherCurrent=-1028; OtherLongTerm=-2295; OperatingCashFlow=19834
    AcquisitionsCashNet=0; DivestitureCash=300; RestructuringAndOther=513
    AcquisitionCosts=204; DebtExtinguishment=118; InvestmentsBought=261; InvestmentsSold=147
    SemiRevenue=25786; SemiCostOfRevenue=8235; SemiOperatingIncome=14729
    SoftwareRevenue=20086; SoftwareCostOfRevenue=1431; SoftwareOperatingIncome=15347
}
[decimal]$cash = 23975
[decimal]$debtCarrying = 59419
[decimal]$debtPrincipal = 61079
[decimal]$sharesBasic = 4773.629865
[decimal]$quarterAverageBasic = 4766
[decimal]$quarterAverageDiluted = 4887
[decimal]$quarterAI = 16700
[decimal]$quarterSemiRevenue = 20839
[decimal]$quarterTotalRevenue = 29591
[decimal]$rpo = 179200
[decimal]$next12MonthsRpoFraction = 0.25
$debtMaturities = [ordered]@{'FY2026 remainder'=2252; FY2027=0; FY2028=5127; FY2029=2405; FY2030=6406; Thereafter=44889}

[decimal]$knownAnnual = 100
[decimal]$knownNewYtd = 75
[decimal]$knownOldYtd = 60
if (($knownAnnual + $knownNewYtd - $knownOldYtd) -ne [decimal]115) {
    throw 'Known trailing-period calculation failed.'
}
'Known check passed: 100 + 75 - 60 = 115.'

$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) {
    $ttm[$line] = [decimal]$fy25[$line] + [decimal]$ytd26[$line] - [decimal]$ytd25[$line]
}

$periods = [ordered]@{TTM=$ttm; FY2025=$fy25; FY2024=$fy24; FY2023=$fy23; YTD2026=$ytd26; YTD2025=$ytd25}
foreach ($period in $periods.Keys) {
    $d = $periods[$period]
    [decimal]$workingCapital = -([decimal]$d.Receivables + [decimal]$d.Inventory + [decimal]$d.Payables +
        [decimal]$d.EmployeeLiabilities + [decimal]$d.OtherCurrent)
    [decimal]$unallocated = [decimal]$d.SemiOperatingIncome + [decimal]$d.SoftwareOperatingIncome - [decimal]$d.OperatingIncome
    [decimal]$unallocatedDetail = [decimal]$d.OperatingSBC + [decimal]$d.AcquisitionAmortization +
        [decimal]$d.RestructuringAndOther + [decimal]$d.AcquisitionCosts
    if (($unallocated -ne $unallocatedDetail) -or (([decimal]$d.SemiRevenue + [decimal]$d.SoftwareRevenue) -ne $d.Revenue)) {
        throw "Segment reconciliation failed for $period."
    }
    "[$period]"
    foreach ($line in $d.Keys) { '{0}={1}' -f $line, $d[$line] }
    'DA={0}' -f ([decimal]$d.Depreciation + [decimal]$d.AmortizationIncludingROU)
    'WorkingCapitalInvestment={0}' -f $workingCapital
    'WorkingCapitalAndOtherLongTermInvestment={0}' -f ($workingCapital - [decimal]$d.OtherLongTerm)
    'CashFlowFromOperationsLessCapex={0}' -f ([decimal]$d.OperatingCashFlow - [decimal]$d.Capex)
    'NetPurchasesOfInvestments={0}' -f ([decimal]$d.InvestmentsBought - [decimal]$d.InvestmentsSold)
    'GAAPOperatingMargin={0:P2}' -f ([decimal]$d.OperatingIncome / [decimal]$d.Revenue)
    'SemiDirectGrossMargin={0:P2}' -f (([decimal]$d.SemiRevenue - [decimal]$d.SemiCostOfRevenue) / [decimal]$d.SemiRevenue)
    'SoftwareDirectGrossMargin={0:P2}' -f (([decimal]$d.SoftwareRevenue - [decimal]$d.SoftwareCostOfRevenue) / [decimal]$d.SoftwareRevenue)
    'SemiOperatingMargin={0:P2}' -f ([decimal]$d.SemiOperatingIncome / [decimal]$d.SemiRevenue)
    'SoftwareOperatingMargin={0:P2}' -f ([decimal]$d.SoftwareOperatingIncome / [decimal]$d.SoftwareRevenue)
    'UnallocatedExpenses={0}' -f $unallocated
}
[decimal]$totalMaturities = 0
foreach ($bucket in $debtMaturities.Keys) {
    $totalMaturities += [decimal]$debtMaturities[$bucket]
    'Debt {0}={1}' -f $bucket, $debtMaturities[$bucket]
}
if ($totalMaturities -ne $debtPrincipal) { throw 'Principal maturity schedule does not reconcile.' }
'NetPrincipalDebt={0}' -f ($debtPrincipal - $cash)
'NetCarryingDebt={0}' -f ($debtCarrying - $cash)
'DilutedShareProxy={0}' -f ($sharesBasic + $quarterAverageDiluted - $quarterAverageBasic)
'AIShareOfQuarterSemiRevenue={0:P2}' -f ($quarterAI / $quarterSemiRevenue)
'AIShareOfQuarterTotalRevenue={0:P2}' -f ($quarterAI / $quarterTotalRevenue)
'RPOExpectedRevenueInNext12Months={0}' -f ($rpo * $next12MonthsRpoFraction)

