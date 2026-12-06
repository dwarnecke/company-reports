$ErrorActionPreference = 'Stop'

# MarketScreener Analyst Forecasts, annual and quarterly, read 2026-12-04.
# Figures are rounded to USD millions. Quarterly shares implement the seasonality.
$annualRevenue = [decimal[]]@(3717,4160,4666)
$annualIncome = [decimal[]]@(1116,1223,1416)
$knownNineMonthRevenue = [decimal]2764.347
$knownNineMonthIncome = [decimal]838.874
$fy28QuarterRevenue = [decimal[]]@(993.9,1035,1067,1067)
$fy28QuarterIncome = [decimal[]]@(300.9,312.1,326.9,321.9)
$asOf = [datetime]'2026-12-04'
$q4Days = [decimal]92
$remainingQuarter = [decimal]58/$q4Days
$shares = [decimal]167.650
$rate = [decimal]0.097
$grossOtherIncomeNineMonths = [decimal]223.259
$referenceTaxRate = [decimal]0.24
$cases = [ordered]@{A=[decimal]0.55;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.09}
$correctedExcess = [decimal]7438.050935

function Get-Sum($numbers) {
    $sum = [decimal]0
    foreach ($number in $numbers) { $sum += [decimal]$number }
    $sum
}
function Rebase-Period($annual,[decimal]$nineMonths,$quarters) {
    $fourthQuarterShare = $quarters[-1]/(Get-Sum $quarters)
    $fy27Q4 = $annual[0]-$nineMonths
    $fy28Q4 = $annual[1]*$fourthQuarterShare
    $fy29Q4 = $annual[2]*$fourthQuarterShare
    @(
        $annual[1]+$remainingQuarter*($fy27Q4-$fy28Q4)
        $annual[2]+$remainingQuarter*($fy28Q4-$fy29Q4)
    )
}
$consRevenue = Rebase-Period $annualRevenue $knownNineMonthRevenue $fy28QuarterRevenue
$consNI = Rebase-Period $annualIncome $knownNineMonthIncome $fy28QuarterIncome
$ledgers = @{}
foreach($id in $cases.Keys) { $ledgers[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-check.csv")) }
foreach ($i in 0..1) {
    $aRev = [decimal]$ledgers.A[$i].Revenue
    $aNI = [decimal]$ledgers.A[$i].NI
    $weightedRev = Get-Sum @(foreach ($id in $cases.Keys) {$cases[$id]*[decimal]$ledgers[$id][$i].Revenue})
    $weightedNI = Get-Sum @(foreach ($id in $cases.Keys) {$cases[$id]*[decimal]$ledgers[$id][$i].NI})
    $scale = ($consRevenue[$i]-$aRev)*$aNI/$aRev
    '{0} consensus {1:F2} rev {2:F2} net {3:F2} EPS, A {4:F2} rev {5:F2} net {6:F2} EPS, weighted contribution {7:F2} rev {8:F2} net {9:F2} EPS, conditional {10:F2}/{11:F2}/{12:F2}, gaps {13:F2} rev {14:F2} net {15:F2} scale {16:F2} basis+margin' -f
        ($i+1),$consRevenue[$i],$consNI[$i],($consNI[$i]/$shares),$aRev,$aNI,($aNI/$shares),
        $weightedRev,$weightedNI,($weightedNI/$shares),($weightedRev/[decimal]0.99),($weightedNI/[decimal]0.99),($weightedNI/([decimal]0.99*$shares)),
        ($consRevenue[$i]-$aRev),($consNI[$i]-$aNI),$scale,($consNI[$i]-$aNI-$scale)
}
'Historical annualized net other income after normalized tax (illustration, not forecast) {0:F2}' -f ($grossOtherIncomeNineMonths*4/3*(1-$referenceTaxRate))

# Henry Fund report, 20 April 2026, pp. 8, 20-21, same basis as their
# published SBC-expensed DCF. Restore the source's implied terminal cash flow,
# change the discount rate, and change the value date, excess and share bridge.
$henryAnnualFlows = [decimal[]]@(958.1,981.7,1141.9,1307.9,1483.6,1668.3,1852.7,2041.8,2226.8,2410.2)
$henryEndValue = [decimal]33981.6
$henryDiscount = [decimal]0.0977
$henryGrowth = [decimal]0.025
$baseDate = [datetime]'2027-01-31'
function Annual-Factor([decimal]$ratePerDay) {
    $factor = [decimal]1
    for ($i=0; $i -lt 365; $i++) { $factor *= 1+$ratePerDay }
    $factor
}
$floor = [decimal]0
$ceiling = $rate/[decimal]365
for ($i=0; $i -lt 75; $i++) {
    $mid = ($floor+$ceiling)/2
    if ((Annual-Factor $mid) -gt (1+$rate)) { $ceiling=$mid } else { $floor=$mid }
}
$dayFactor = 1+($floor+$ceiling)/2
if ([math]::Abs((Annual-Factor ($dayFactor-1))-(1+$rate)) -gt [decimal]0.000000000000001) { throw 'Daily accrual check failed' }
$henryFlowPV = [decimal]0
$henryTerminalPV = [decimal]0
for ($i=0; $i -lt $henryAnnualFlows.Count; $i++) {
    $days = ($baseDate.AddYears($i)-$asOf).Days
    $discount = [decimal]1
    for ($n=0; $n -lt $days; $n++) { $discount *= $dayFactor }
    $flow = $henryAnnualFlows[$i]
    if ($i -eq 0) { $flow *= [decimal]58/365 }
    if ($i -eq $henryAnnualFlows.Count-1) {
        $henryTerminalPV = $henryEndValue*($henryDiscount-$henryGrowth)/($rate-$henryGrowth)/$discount
    }
    $henryFlowPV += $flow/$discount
}
'Henry partial rebasing: PV of explicit cash {0:F2}, PV of terminal {1:F2}, value per share {2:F2}' -f
    $henryFlowPV,$henryTerminalPV,(($henryFlowPV+$henryTerminalPV+$correctedExcess)/$shares)

