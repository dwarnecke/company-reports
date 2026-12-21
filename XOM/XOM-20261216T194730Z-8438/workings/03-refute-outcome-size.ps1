$ErrorActionPreference = 'Stop'
$realBrent = [decimal]62
$currentBrent = [decimal]83.33
$ieaDemand2027 = [decimal]104.4
$ieaDemandRebound = [decimal]2.2
$todayEvDisplacement = [decimal]2.3
$period10Demand = [decimal]105
$period10EvDisplacement = [decimal]10
$todayProductSales = [decimal]5.694
$period10ProductSales = [decimal]5.84
$salesTTM = [decimal]388.232
$engine = "$PSScriptRoot/03-refute-independent.ps1"
$g = & $engine -Through 3 -Mode SummaryObjects | Where-Object {$_.ID -eq 'G' -and $_.PSObject.Properties['P10']}

function Find-Cagr([decimal]$initial,[decimal]$end,[int]$periods){
    $low=[decimal]0; $high=[decimal]2
    for($iteration=0; $iteration -lt 60; $iteration++){
        $growth=($low+$high)/2
        $projected=$initial
        for($year=0; $year -lt $periods; $year++){$projected*=$growth}
        if($projected -gt $end){$high=$growth} else {$low=$growth}
    }
    ($low+$high)/2-1
}
if([decimal]::Round((Find-Cagr 100 121 2),8) -ne [decimal]0.1){throw 'CAGR check'}
$currentDemand=$ieaDemand2027-$ieaDemandRebound
[pscustomobject]@{
    TodayLiquids=$currentDemand; TodayPlusEV=$currentDemand+$todayEvDisplacement
    TodayTrillions=$currentDemand*$currentBrent*365/1000000
    TodayShare=$todayProductSales/$currentDemand; TodayExpandedShare=$todayProductSales/($currentDemand+$todayEvDisplacement)
    P10Liquids=$period10Demand; P10PlusEV=$period10Demand+$period10EvDisplacement
    P10Trillions=$period10Demand*$realBrent*365/1000000
    P10Share=$period10ProductSales/$period10Demand; P10ExpandedShare=$period10ProductSales/($period10Demand+$period10EvDisplacement)
    P5Cagr=(Find-Cagr $salesTTM $g.P5 5); P10Cagr=(Find-Cagr $salesTTM $g.P10 10)
    P5ThroughP10=(Find-Cagr $g.P5 $g.P10 5)
} | Format-List
