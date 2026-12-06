$ErrorActionPreference = 'Stop'

# Cadence 2025 Form 10-K (0000813672-26-000016), Items 7-8 and Notes 3, 6, 7, 8, 18, 21.
# Cadence Q3 2026 Form 10-Q (0000813672-26-000121), Part I, Items 1-2 and Notes 2, 3, 5, 6, 11, 15, 17.
# Dollar inputs are in thousands; share inputs are in thousands of common shares.
# Cash-flow changes retain filed signs. Outlay lines are entered as positive uses.
$inputs = @'
Line,FY25,FY24,FY23,YTD26,YTD25
Revenue,5296759,4641264,4089986,4691982,3856645
ProductAndMaintenanceRevenue,4821589,4213509,3834359,4266901,3489063
ServicesRevenue,475170,427755,255627,425081,367582
ProductAndMaintenanceCost,518673,436600,331760,502362,374672
ServicesCost,203576,210902,103281,187123,158823
OperatingIncome,1492042,1350763,1251225,1310360,1028707
ResearchAndDevelopmentExpense,1768772,1549093,1441796,1577251,1304190
PretaxIncome,1522043,1395819,1281926,1346672,1029082
IncomeTaxProvision,413155,340335,240782,354189,308330
CashIncomeTaxesNetOfRefunds,247367,510000,253700,448605,198770
NetIncome,1108888,1055484,1041144,992483,720752
DepreciationAndAmortization,227828,196935,145292,320159,163269
AcquiredIntangibleAmortization,105332,90449,61970,210741,75103
StockCompensation,455175,391219,325611,429836,342011
ReceivablesCashChange,-274894,-180287,-11748,-84285,-90666
InventoriesCashChange,-91029,-82771,-65895,-172927,-60858
PrepaidAndOtherCashChange,43382,-81529,39015,39812,-14834
OtherAssetsCashChange,-18569,11866,-45784,-38982,5811
PayablesAndAccrualsCashChange,184897,33676,5415,-263024,-23237
DeferredRevenueCashChange,69411,66478,-21583,148835,44456
OtherLongTermLiabilitiesCashChange,13551,23592,1802,7295,14546
OperatingCashFlow,1728781,1260551,1349176,1414436,1175286
CapitalExpenditure,141871,142542,102337,163254,100830
PurchasedIntangibles,0,0,166,6975,0
BusinessCombinationsNetCash,429538,737574,198351,2143429,250695
AcquisitionTransactionExpense,30500,14600,12100,10900,23000
EquityRepurchaseCash,925034,550026,700134,800025,725025
EquityAwardTaxWithholdingCash,169842,237737,136396,195608,148130
ContingentLiabilityExpense,128545,8322,0,0,128545
RestructuringExpense,29194,23765,11013,41802,27332
DivestitureAndInvestmentGain,69089,49593,34602,88611,22135
ChinaRevenue,679971,573096,679538,680715,505113
'@ | ConvertFrom-Csv

$shareInputs = [ordered]@{
    BasicAtSeptemberEnd2026 = [decimal]274379
    Q3WeightedBasic2026 = [decimal]273748
    Q3WeightedDiluted2026 = [decimal]275278
}
$debtPrincipal = [decimal[]]@(500000, 1000000, 1000000, 150000)
$debtCarryingValues = [decimal[]]@(498809, 993748, 990685, 150000)
$debtFairValues = [decimal[]]@(496300, 968900, 922700, 150000)
$quarterEndCash = [decimal]1452020
$grossHexagonConsideration = [decimal]3123931
$hexagonAcquiredCash = [decimal]154600
$proFormaRevenue26 = [decimal]4755577
$proFormaRevenue25 = [decimal]4073228
$proFormaNetIncome26 = [decimal]978842
$proFormaNetIncome25 = [decimal]666787
$quarterBacklogMillions = [decimal]8200
$customerSelectionCommitmentsMillions = [decimal]900
$nextTwelveMonthsShare = [decimal]'0.58'
$followingTwoYearsShare = [decimal]'0.40'
$fy25CategoryShare = [ordered]@{
    CoreEDA = [decimal]'0.70'
    SemiconductorIP = [decimal]'0.14'
    SystemDesignAndAnalysis = [decimal]'0.16'
}
$fy24CategoryShare = [ordered]@{
    CoreEDA = [decimal]'0.71'
    SemiconductorIP = [decimal]'0.13'
    SystemDesignAndAnalysis = [decimal]'0.16'
}
$ytd26CategoryShare = [ordered]@{
    CoreEDA = [decimal]'0.69'
    SemiconductorIP = [decimal]'0.15'
    SystemDesignAndAnalysis = [decimal]'0.16'
}
$ytd25CategoryShare = [ordered]@{
    CoreEDA = [decimal]'0.71'
    SemiconductorIP = [decimal]'0.14'
    SystemDesignAndAnalysis = [decimal]'0.15'
}
$quarterRevenue26 = [decimal]1633311
$quarterRevenue25 = [decimal]1338838
$quarterOperatingIncome26 = [decimal]428716
$quarterOperatingIncome25 = [decimal]425390
# SEMI / ESD Alliance industry releases for Q3 2025 through Q2 2026, in $m.
$industryQuarterSales = [decimal[]]@('5566.4', '5466.3', '5747.8', '5710.8')
$thousand = [decimal]1000
$hundred = [decimal]100

function Get-DecimalSum([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

# Check both summation and repeated decimal multiplication before using the inputs.
$factor = [decimal]1
foreach ($period in 1..2) { $factor *= [decimal]'1.10' }
if (([decimal]100 * $factor) -ne [decimal]121 -or
    (Get-DecimalSum @([decimal]'0.1', [decimal]'0.2')) -ne [decimal]'0.3') {
    throw 'Known decimal calculation failed.'
}
Write-Output 'Known decimal calculations passed.'

$periods = 'TTM', 'FY25', 'FY24', 'FY23', 'YTD26', 'YTD25'
$baseline = [ordered]@{}
foreach ($inputRow in $inputs) {
    $values = [ordered]@{}
    foreach ($period in $periods[1..5]) {
        $values[$period] = [decimal]$inputRow.$period
    }
    $values['TTM'] = $values['FY25'] + $values['YTD26'] - $values['YTD25']
    $baseline[$inputRow.Line] = $values
}

$derivedLines = 'OperatingWorkingCapitalInvestment', 'TotalOperatingAssetLiabilityInvestment',
    'OperatingIncomeBeforeContingentCharge', 'OperatingMarginPct', 'OperatingMarginBeforeContingentChargePct',
    'EffectiveTaxRatePct', 'RDShareOfSalesPct', 'SBCShareOfSalesPct',
    'GrossMarginPct', 'ProductAndMaintenanceGrossMarginPct', 'ServicesGrossMarginPct',
    'CashFlowAfterCapex', 'CashFlowAfterCapexAndSBC', 'OtherDA', 'ChinaRevenueSharePct'
foreach ($line in $derivedLines) { $baseline[$line] = [ordered]@{} }

foreach ($period in $periods) {
    $revenue = $baseline.Revenue[$period]
    $workingCapitalRows = 'ReceivablesCashChange', 'InventoriesCashChange', 'PrepaidAndOtherCashChange',
        'PayablesAndAccrualsCashChange', 'DeferredRevenueCashChange'
    $operatingAssetLiabilityRows = $workingCapitalRows + @('OtherAssetsCashChange', 'OtherLongTermLiabilitiesCashChange')
    $baseline.OperatingWorkingCapitalInvestment[$period] = -(Get-DecimalSum @(
        foreach ($line in $workingCapitalRows) { $baseline[$line][$period] }
    ))
    $baseline.TotalOperatingAssetLiabilityInvestment[$period] = -(Get-DecimalSum @(
        foreach ($line in $operatingAssetLiabilityRows) { $baseline[$line][$period] }
    ))
    $baseline.OperatingIncomeBeforeContingentCharge[$period] = $baseline.OperatingIncome[$period] + $baseline.ContingentLiabilityExpense[$period]
    $baseline.OperatingMarginPct[$period] = $hundred * $baseline.OperatingIncome[$period] / $revenue
    $baseline.OperatingMarginBeforeContingentChargePct[$period] = $hundred * $baseline.OperatingIncomeBeforeContingentCharge[$period] / $revenue
    $baseline.EffectiveTaxRatePct[$period] = $hundred * $baseline.IncomeTaxProvision[$period] / $baseline.PretaxIncome[$period]
    $baseline.RDShareOfSalesPct[$period] = $hundred * $baseline.ResearchAndDevelopmentExpense[$period] / $revenue
    $baseline.SBCShareOfSalesPct[$period] = $hundred * $baseline.StockCompensation[$period] / $revenue
    $totalGrossProfit = $revenue - $baseline.ProductAndMaintenanceCost[$period] - $baseline.ServicesCost[$period]
    $baseline.GrossMarginPct[$period] = $hundred * $totalGrossProfit / $revenue
    $baseline.ProductAndMaintenanceGrossMarginPct[$period] = $hundred * (1 - $baseline.ProductAndMaintenanceCost[$period] / $baseline.ProductAndMaintenanceRevenue[$period])
    $baseline.ServicesGrossMarginPct[$period] = $hundred * (1 - $baseline.ServicesCost[$period] / $baseline.ServicesRevenue[$period])
    $baseline.CashFlowAfterCapex[$period] = $baseline.OperatingCashFlow[$period] - $baseline.CapitalExpenditure[$period]
    $baseline.CashFlowAfterCapexAndSBC[$period] = $baseline.CashFlowAfterCapex[$period] - $baseline.StockCompensation[$period]
    $baseline.OtherDA[$period] = $baseline.DepreciationAndAmortization[$period] - $baseline.AcquiredIntangibleAmortization[$period]
    $baseline.ChinaRevenueSharePct[$period] = $hundred * $baseline.ChinaRevenue[$period] / $revenue
}

$report = foreach ($line in $baseline.Keys) {
    $row = [ordered]@{ Line = $line }
    foreach ($period in $periods) {
        $value = $baseline[$line][$period]
        if ($line -notlike '*Pct') { $value /= $thousand }
        $row[$period] = '{0:N3}' -f $value
    }
    [pscustomobject]$row
}
$report | Format-Table -AutoSize | Out-String -Width 150 | Write-Output

$categoryReport = foreach ($category in $fy25CategoryShare.Keys) {
    $fy25Estimate = $baseline.Revenue.FY25 * $fy25CategoryShare[$category] / $thousand
    $fy24Estimate = $baseline.Revenue.FY24 * $fy24CategoryShare[$category] / $thousand
    $ytd26Estimate = $baseline.Revenue.YTD26 * $ytd26CategoryShare[$category] / $thousand
    $ytd25Estimate = $baseline.Revenue.YTD25 * $ytd25CategoryShare[$category] / $thousand
    [pscustomobject]@{
        Category = $category
        FY25 = '{0:N1}' -f $fy25Estimate
        FY24 = '{0:N1}' -f $fy24Estimate
        FY25GrowthPct = '{0:N1}' -f ($hundred * ($fy25Estimate / $fy24Estimate - 1))
        YTD26 = '{0:N1}' -f $ytd26Estimate
        YTD25 = '{0:N1}' -f $ytd25Estimate
        YTD26GrowthPct = '{0:N1}' -f ($hundred * ($ytd26Estimate / $ytd25Estimate - 1))
    }
}
$categoryReport | Format-Table -AutoSize | Out-String -Width 150 | Write-Output

$principal = Get-DecimalSum $debtPrincipal
$carryingDebt = Get-DecimalSum $debtCarryingValues
$fairValueDebt = Get-DecimalSum $debtFairValues
$shareProxy = $shareInputs.BasicAtSeptemberEnd2026 + $shareInputs.Q3WeightedDiluted2026 - $shareInputs.Q3WeightedBasic2026
$hexagonPrecloseRevenue = $proFormaRevenue26 - $baseline.Revenue.YTD26
$specifiedBacklog = $quarterBacklogMillions - $customerSelectionCommitmentsMillions
'Gross and carrying debt ($m): {0:N3} / {1:N3}' -f ($principal / $thousand), ($carryingDebt / $thousand)
'Net debt at principal, cash equivalents only ($m): {0:N3}' -f (($principal - $quarterEndCash) / $thousand)
'Debt at September 30 fair value, including revolver ($m): {0:N1}' -f ($fairValueDebt / $thousand)
'Diluted share count proxy (million shares): {0:N3}' -f ($shareProxy / $thousand)
'Hexagon price net of acquired cash, including stock ($m): {0:N3}' -f (($grossHexagonConsideration - $hexagonAcquiredCash) / $thousand)
'Hexagon pro forma YTD26 revenue adjustment ($m): {0:N3}' -f ($hexagonPrecloseRevenue / $thousand)
'Combined pro forma YTD26 revenue and net income growth: {0:P2} / {1:P2}' -f ($proFormaRevenue26 / $proFormaRevenue25 - 1), ($proFormaNetIncome26 / $proFormaNetIncome25 - 1)
'Reported YTD26 and FY25 revenue growth: {0:P2} / {1:P2}' -f ($baseline.Revenue.YTD26 / $baseline.Revenue.YTD25 - 1), ($baseline.Revenue.FY25 / $baseline.Revenue.FY24 - 1)
'Q3 GAAP operating margin 2026 / 2025: {0:P2} / {1:P2}' -f ($quarterOperatingIncome26 / $quarterRevenue26), ($quarterOperatingIncome25 / $quarterRevenue25)
'Specified backlog next 12 / months 13-36 / later ($m): {0:N0} / {1:N0} / {2:N0}' -f ($specifiedBacklog * $nextTwelveMonthsShare), ($specifiedBacklog * $followingTwoYearsShare), ($specifiedBacklog * (1 - $nextTwelveMonthsShare - $followingTwoYearsShare))
'ESD Alliance last four reported quarters through June 2026 ($m): {0:N1}' -f (Get-DecimalSum $industryQuarterSales)
