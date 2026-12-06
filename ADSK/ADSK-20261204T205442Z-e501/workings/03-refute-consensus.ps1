$ErrorActionPreference = 'Stop'
# MarketScreener ADSK Calendar, Quarterly and Annual Results, read 2026-12-04.
# Quarter keys identify fiscal year ending January 31. All figures USD millions.
$rev = @{
    '27Q4'=[decimal]2229; '28Q1'=[decimal]2160; '28Q2'=[decimal]2267; '28Q3'=[decimal]2363; '28Q4'=[decimal]2446
    '29Q1'=[decimal]2376; '29Q2'=[decimal]2492; '29Q3'=[decimal]2588
}
$net = @{
    '27Q4'=[decimal]578; '28Q1'=[decimal]460; '28Q2'=[decimal]501; '28Q3'=[decimal]526; '28Q4'=[decimal]564
    '29Q1'=[decimal]552; '29Q2'=[decimal]599; '29Q3'=[decimal]620
}
$revFY29=[decimal]10171
$netFY29=[decimal]2424
$filedQ4Release=[decimal]163
$shares=[decimal]209
$start=[datetime]'2026-12-04'
$ends=@([datetime]'2027-12-04',[datetime]'2028-12-04')
$observed=@(27,28,29)
$weights=@{A=[decimal]0.59;B=[decimal]0.25;C=[decimal]0.15}
$forecast=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-forecasts.csv')
function D2([decimal]$value){ [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero) }
if ((D2 ([decimal]100/[decimal]1.1/[decimal]1.1)) -ne [decimal]82.64) {throw 'Decimal check failed'}
$rev['29Q4']=$revFY29-$rev['29Q1']-$rev['29Q2']-$rev['29Q3']
$net['29Q4']=$netFY29-$net['29Q1']-$net['29Q2']-$net['29Q3']
$startStub = [decimal](([datetime]'2027-01-31'-$start).Days) / [decimal](([datetime]'2027-01-31'-[datetime]'2026-10-31').Days)
$lastStub=[decimal]1-$startStub
$covered=$weights.A+$weights.B+$weights.C
$results = foreach($period in 1..2){
    $prior=$observed[$period-1]
    $current=$observed[$period]
    $prefix="P$period"
    $base=$forecast | Where-Object ID -eq 'A'
    $aRev=[decimal]$base."${prefix}Rev"
    $aNI=[decimal]$base."${prefix}Net"
    $weightedRev=[decimal]0
    $weightedNI=[decimal]0
    foreach($outcome in $forecast){
        $weightedRev+=$weights[$outcome.ID]*[decimal]$outcome."${prefix}Rev"
        $weightedNI+=$weights[$outcome.ID]*[decimal]$outcome."${prefix}Net"
    }
    $cRev=$startStub*$rev["${prior}Q4"]+$rev["${current}Q1"]+$rev["${current}Q2"]+$rev["${current}Q3"]+$lastStub*$rev["${current}Q4"]
    $cNI=$startStub*$net["${prior}Q4"]+$net["${current}Q1"]+$net["${current}Q2"]+$net["${current}Q3"]+$lastStub*$net["${current}Q4"]
    $scale=($cRev-$aRev)*$aNI/$aRev
    $gap=$cNI-$aNI
    [pscustomobject]@{
        Period=$prefix;End=$ends[$period-1].ToString('yyyy-MM-dd')
        ConsensusRevenue=(D2 $cRev);ConsensusNI=(D2 $cNI);ConsensusEPS=(D2 ($cNI/$shares))
        WeightedRevenue=(D2 ($weightedRev/$covered));WeightedNI=(D2 ($weightedNI/$covered));WeightedEPS=(D2 ($weightedNI/$covered/$shares))
        UnconditionalSubtotalRev=(D2 $weightedRev);UnconditionalSubtotalNI=(D2 $weightedNI);UnconditionalSubtotalEPS=(D2 ($weightedNI/$shares))
        ARevenue=(D2 $aRev);ANI=(D2 $aNI);AEPS=(D2 ($aNI/$shares))
        Gap=(D2 $gap);Scale=(D2 $scale);BasisPlusMargin=(D2 ($gap-$scale))
    }
}
$taxStub=$startStub*$filedQ4Release
$coverage= [decimal]5505.716396 / ([decimal]2249.380838 + [decimal]237.668458)
$recreatedGrossMargin=([decimal]6556+5585-4765)/[decimal]8097
$results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$results | Format-List
"FY29Q4 implied: revenue $($rev['29Q4']), net $($net['29Q4']). Stub $startStub + $lastStub. Company expected reserve-release pro-rata indicator $(D2 $taxStub)."
"TTM GAAP gross margin $(D2 (100*$recreatedGrossMargin))%. P10 C principal debt to GAAP EBITDA $(D2 $coverage)x."
