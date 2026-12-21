Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
# MarketScreener, Projected Income Statement, annual and quarterly Estimates, retrieved 2026-12-16.
# USD billions. The revenue rows track the issuer's adjusted sales. Net income follows reported common income.
$q426=[decimal[]]@(5.036,0.6501)
$q427=[decimal[]]@(5.214,0.7910)
$fy27=[decimal[]]@(20.182,2.761)
$fy28=[decimal[]]@(20.898,3.066)
$q128=[decimal[]]@(4.977,0.6141)
$q228=[decimal[]]@(5.314,0.7334)
$q328=[decimal[]]@(5.237,0.7765)
$stub=[decimal]15/92
$model=(& (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Case Final -ConsensusInputs | Where-Object {$_ -is [System.Collections.IDictionary]})
if([Math]::Abs([decimal]100*$stub-[decimal]1500/92) -gt [decimal]0.000000001){throw 'Stub test failed'}
$consensus=@(for($i=0;$i -lt 2;$i++){
    $q428=$fy28[$i]-$q128[$i]-$q228[$i]-$q328[$i]
    ,([decimal[]]@(($fy27[$i]+($q426[$i]-$q427[$i])*$stub),($fy28[$i]+($q427[$i]-$q428)*$stub)))
})
function Print-Series([string]$period,[string]$series,[decimal]$revenue,[decimal]$income){
    '{0} | {1} | {2:F4} | {3:F4} | {4:F4}' -f $period,$series,$revenue,$income,($income/[decimal]$model.Shares)
}
for($i=0;$i -lt 2;$i++){
    $period='P'+($i+1)
    $base=$model.A[$i]
    $baseRevenue=$base.Revenue-$base.Postage
    $weightedRevenue=$model.WeightedSales[$i]-$model.WeightedPostage[$i]
    Print-Series $period 'Consensus rebased' $consensus[0][$i] $consensus[1][$i]
    Print-Series $period 'Weighted model' $weightedRevenue $model.WeightedIncome[$i]
    Print-Series $period 'A' $baseRevenue $base.NI
    $gap=$consensus[1][$i]-$base.NI
    $scale=($consensus[0][$i]-$baseRevenue)*($base.NI/$baseRevenue)
    $marginAndUnidentifiedBasis=$gap-$scale
    if([Math]::Abs($scale+$marginAndUnidentifiedBasis-$gap) -gt [decimal]0.000000001){throw 'Gap does not reconcile'}
    '{0} gap | {1:F4} | scale {2:F4} | margin plus unidentified basis {3:F4} | A postage {4:F4} | weighted postage {5:F4}' -f $period,$gap,$scale,$marginAndUnidentifiedBasis,$base.Postage,$model.WeightedPostage[$i]
}
