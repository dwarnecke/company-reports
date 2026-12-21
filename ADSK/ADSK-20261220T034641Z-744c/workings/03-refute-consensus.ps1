$ErrorActionPreference = 'Stop'

# MarketScreener Autodesk Finances, annual and quarter rows, retrieved Dec 20, 2026.
# Company source for one-off tax and strategic gain is Q3 FY27 guidance.
$currentShares = 209.0
$fullFY29 = @{ Sales=10168.0; NetIncome=2412.0 }
$quarterSales = @{ FY27Q4=2229.0; FY28=@(2158.0,2266.0,2363.0,2445.0); FY29First3=@(2376.0,2492.0,2588.0) }
$quarterNI = @{ FY27Q4=576.6; FY28=@(457.7,499.6,526.0,561.1); FY29First3=@(552.1,598.6,619.6) }
$cashIndependentTaxItem = 163.0
$strategicGainEPS = .12
$taxRateForGain = .24
$previousQ4Stub = 43.0/92
$nextQ4Included = 49.0/92
$guruBaselineFcfPerShare = 13.333
$guruFirstTenGrowth = .086
$guruSecondTenGrowth = .04
$guruPublishedRate = .12
$runRate = .096

function Total($values) { ($values | Measure-Object -Sum).Sum }

function Calendarize($q4Old, $nextFirstThree, $q4End) {
    $q4Old*$previousQ4Stub + (Total $nextFirstThree) + $q4End*$nextQ4Included
}

$summary = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-summary.csv') | Where-Object { $_.ID -ne 'E' })
$goingConcernWeight = Total ($summary | ForEach-Object { [double]$_.Weight })
$fiscal29Q4Sales = $fullFY29.Sales-(Total $quarterSales.FY29First3)
$fiscal29Q4NI = $fullFY29.NetIncome-(Total $quarterNI.FY29First3)
$runSales = @(
    (Calendarize $quarterSales.FY27Q4 $quarterSales.FY28[0..2] $quarterSales.FY28[3]),
    (Calendarize $quarterSales.FY28[3] $quarterSales.FY29First3 $fiscal29Q4Sales)
)
$runNI = @(
    (Calendarize $quarterNI.FY27Q4 $quarterNI.FY28[0..2] $quarterNI.FY28[3]),
    (Calendarize $quarterNI.FY28[3] $quarterNI.FY29First3 $fiscal29Q4NI)
)
$stubOneOff = ($cashIndependentTaxItem+$strategicGainEPS*$currentShares*(1-$taxRateForGain))*$previousQ4Stub
$centralCase = $summary | Where-Object {$_.ID -eq 'A'}
$consensus = for($i=0;$i -lt 2;$i++) {
    $period = $i+1
    $salesKey = 'P{0}Sales' -f $period
    $netIncomeKey = 'P{0}NI' -f $period
    $weightedSales = (Total ($summary | ForEach-Object {[double]$_.Weight*[double]$_.$salesKey}))/$goingConcernWeight
    $weightedNI = (Total ($summary | ForEach-Object {[double]$_.Weight*[double]$_.$netIncomeKey}))/$goingConcernWeight
    [pscustomobject]@{Period=$period; Series='MarketScreener GAAP net income'; Revenue=$runSales[$i]; NetIncome=$runNI[$i]; EPS=$runNI[$i]/$currentShares}
    $stripOneOff = $runNI[$i]-$stubOneOff*[int]($period -eq 1)
    if($period -eq 1) { [pscustomobject]@{Period=$period; Series='Consensus less disclosed tax benefit and estimated strategic gain'; Revenue=$runSales[$i]; NetIncome=$stripOneOff; EPS=$stripOneOff/$currentShares} }
    [pscustomobject]@{Period=$period; Series='Model weighted among going concerns'; Revenue=$weightedSales; NetIncome=$weightedNI; EPS=$weightedNI/$currentShares}
    [pscustomobject]@{Period=$period; Series='Model A'; Revenue=[double]$centralCase.$salesKey; NetIncome=[double]$centralCase.$netIncomeKey; EPS=[double]$centralCase.$netIncomeKey/$currentShares}
}
$consensus | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation

function Guru-Recompute($rate) {
    $fcf = $guruBaselineFcfPerShare
    $pv = 0.0
    for($year=1;$year -le 20;$year++) {
        $stageGrowth = $guruFirstTenGrowth
        if($year -gt 10) { $stageGrowth = $guruSecondTenGrowth }
        $fcf *= 1+$stageGrowth
        $pv += $fcf/[math]::Pow(1+$rate,$year)
    }
    $pv
}

'FY29 Q4 residual sales {0:N1}; net income {1:N1}. P1 estimated tax/gain strip {2:N1}.' -f $fiscal29Q4Sales,$fiscal29Q4NI,$stubOneOff
'GuruFocus arithmetic at source 12%: {0:N2}; with only this run rate substituted: {1:N2}.' -f (Guru-Recompute $guruPublishedRate),(Guru-Recompute $runRate)
$consensus | Format-Table Period,Series,@{n='Revenue';e={'{0:N1}' -f $_.Revenue}},@{n='NetIncome';e={'{0:N1}' -f $_.NetIncome}},@{n='EPS';e={'{0:N2}' -f $_.EPS}}
