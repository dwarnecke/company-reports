$ErrorActionPreference='Stop'
$sc=Import-Csv -LiteralPath '02-model-schedules.csv'
$owner = Import-Csv -LiteralPath '03-refute-independent-values.csv'
$shares=[decimal]14.592305
$cltSales=[decimal]509.0;$cltGM=[decimal]0.491;$decSales=[decimal]143.756*[decimal]1.085;$decGM=[decimal]0.455
$cltEquity=[decimal]2461.7
if([decimal]50*[decimal]0.20 -ne 10){throw 'Decimal calculation check failed'}
"CLT remaining 3 quarters GM at Apple December midpoint $(($cltSales*$cltGM-$decSales*$decGM)/($cltSales-$decSales)); share-count-only diagnostic $($cltEquity/$shares)"
foreach($case in 'A','B','C','D','E','F','G'){
    $r=$sc|Where-Object ID -eq $case
    $start=$r[4]; $end=$r[9]
    $minCF=($r.OwnerCF|ForEach-Object {[decimal]$_}|Measure-Object -Minimum).Minimum
    $incremental=([decimal]$end.EBIT-[decimal]$start.EBIT)/([decimal]$end.Revenue-[decimal]$start.Revenue)
    $gm=([decimal]$end.ProductGross)/([decimal]$end.Revenue-[decimal]$end.Services)
    $v=$owner|Where-Object ID -eq $case
    "$case P5 EBIT=$($start.EBIT) P10 EBIT=$($end.EBIT) P10 margin=$($end.Margin) incr EBIT/sales=$incremental P10 product GM=$gm min owner CF=$minCF P10 term reinvestment=$($v.TermInvestment)"
}
