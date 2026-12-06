$ErrorActionPreference = 'Stop'

# USD thousands except per-share inputs and actual share counts.
# FY2025 Form 10-K, Item 8. Q3 2026 Form 10-Q, Part I Item 1 and Note 13.
$Annual = [ordered]@{
    Revenue = @('5142733','5377526','9617203')
    OperatingIncome = @('-367084','-1776545','251881')
    NetIncome = @('-465210','-1135477','1670543')
    ParentNetIncome = @('-510628','-1179449','1573476')
    CommonNetIncome = @('-677378','-1316096','1573476')
    DepreciationAmortization = @('658678','588638','429944')
    Capex = @('589801','1680529','2154542')
    StockCompensation = @('36627','33062','38957')
    Acquisitions = @('0','0','426228')
    EquityInvestments = @('239','270','1200')
    ExpensedResearch = @('51398','86720','85725')
    OperatingCashFlow = @('1282267','687876','1326583')
    AffiliateDividends = @('93739','358933','2000862')
    InterestExpense = @('207651','165619','116072')
    AffiliateEquityIncome = @('243744','715433','1854082')
}
$NineMonths = @{
    Revenue = @('4725141','3714702')
    OperatingIncome = @('834610','-149698')
    NetIncome = @('1144856','-63450')
    ParentNetIncome = @('1095805','-96449')
    CommonNetIncome = @('970747','-221512')
    DepreciationAmortization = @('482010','494968')
    Capex = @('250781','434416')
    StockCompensation = @('25295','27281')
    Acquisitions = @('0','0')
    EquityInvestments = @('178','180')
    ExpensedResearch = @('21010','39217')
    OperatingCashFlow = @('1462037','893782')
    AffiliateDividends = @('368414','89048')
    InterestExpense = @('91848','149875')
    AffiliateEquityIncome = @('453207','203184')
}
$AnnualWorkingCapitalCashFlow = @(
    ,@('47315','212351','4027','144208','-16063','-36753')
    ,@('555218','1055036','244987','-462839','-399398','-140099')
    ,@('-350655','-353564','-171870','-315220','31809','253518')
)
$NineMonthWorkingCapitalCashFlow = @('-135859','46478')
$BasicShares = [decimal]118009849
$CompensationShares = [decimal]536000
$PreferredShares = [decimal]2299769
$PreferredRatios = @([decimal]'7.618',[decimal]'9.140')
$BuybackAmount = [decimal]500000000
$BuybackShares = [decimal]5262654

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed.' }

$Annual.WorkingCapitalInvestment = foreach ($YearInputs in $AnnualWorkingCapitalCashFlow) {
    $Total = [decimal]0
    foreach ($Amount in $YearInputs) { $Total -= [decimal]$Amount }
    $Total
}
$NineMonths.WorkingCapitalInvestment = @(-[decimal]$NineMonthWorkingCapitalCashFlow[0], -[decimal]$NineMonthWorkingCapitalCashFlow[1])
$Trailing = @{}
'Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 ($m)'
foreach ($Line in $Annual.Keys) {
    $Amounts = $Annual[$Line]
    $Recent = $NineMonths[$Line]
    $Trailing[$Line] = [decimal]$Amounts[0] + [decimal]$Recent[0] - [decimal]$Recent[1]
    '{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $Line, ($Trailing[$Line] / 1000), ([decimal]$Amounts[0] / 1000), ([decimal]$Amounts[1] / 1000), ([decimal]$Amounts[2] / 1000)
}
'TTM operating profit / interest and financing expense: {0:N2}x' -f ($Trailing.OperatingIncome / $Trailing.InterestExpense)
'2018 average buyback price: {0:N2}' -f ($BuybackAmount / $BuybackShares)
foreach ($Ratio in @($PreferredRatios[0], (($PreferredRatios[0]+$PreferredRatios[1])/2), $PreferredRatios[1])) {
    'Pro forma diluted shares, millions at conversion ratio {0}: {1:N3}' -f $Ratio, (($BasicShares + $CompensationShares + $PreferredShares * $Ratio) / 1000000)
}


[decimal]$CumulativeCashFlow = 0
[decimal]$CumulativeCapex = 0
foreach ($YearIndex in (0..2)) {
    $CumulativeCashFlow += [decimal]$Annual.OperatingCashFlow[$YearIndex]
    $CumulativeCapex += [decimal]$Annual.Capex[$YearIndex]
}
'FY2023–2025 cash from operations minus reported capex: {0:N3}m' -f (($CumulativeCashFlow - $CumulativeCapex) / 1000)
