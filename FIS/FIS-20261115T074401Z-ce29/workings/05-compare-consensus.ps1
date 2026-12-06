# FIS compare-stage calculations. USD millions except EPS and per-share values.
# Reuses the independently rebuilt and corrected refute-stage schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function RoundCompare([decimal]$x,[int]$n=2) { [math]::Round($x,$n) }

if ((Dec '10')/(Dec '4') -ne (Dec '2.5')) { throw 'Decimal test failed' }

# MarketScreener consensus, retrieved 2026-11-15. Annual December periods.
$consensus=[ordered]@{
 Y2026=[ordered]@{Revenue=Dec '13471';NetIncome=Dec '2933'}
 Y2027=[ordered]@{Revenue=Dec '13592';NetIncome=Dec '1445'}
 Y2028=[ordered]@{Revenue=Dec '13956';NetIncome=Dec '1854'}
}

# Actual nine months ended September 2026 from FIS's September 2026 Form 10-Q.
$actualYtd26=[ordered]@{Revenue=Dec '10126';NetIncome=Dec '2954'}
$q4Remaining=(Dec '46')/(Dec '92')
$y2027ThroughNov15=(Dec '319')/(Dec '365')
$y2027AfterNov15=(Dec '46')/(Dec '365')
$y2028ThroughNov15=(Dec '320')/(Dec '366')

$consP1=[ordered]@{
 Revenue=($consensus.Y2026.Revenue-$actualYtd26.Revenue)*$q4Remaining+$consensus.Y2027.Revenue*$y2027ThroughNov15
 NetIncome=($consensus.Y2026.NetIncome-$actualYtd26.NetIncome)*$q4Remaining+$consensus.Y2027.NetIncome*$y2027ThroughNov15
}
$consP2=[ordered]@{
 Revenue=$consensus.Y2027.Revenue*$y2027AfterNov15+$consensus.Y2028.Revenue*$y2028ThroughNov15
 NetIncome=$consensus.Y2027.NetIncome*$y2027AfterNov15+$consensus.Y2028.NetIncome*$y2028ThroughNov15
}

function WeightedModelPeriod([int]$index) {
 $rev=Dec '0';$ni=Dec '0'
 foreach($id in $cases.Keys){
  $rev+=$cases[$id].Prob*$corrected[$id].Rows[$index].Rev
  $ni+=$cases[$id].Prob*$corrected[$id].Rows[$index].NI
 }
 [pscustomobject]@{Revenue=$rev;NetIncome=$ni;EPS=$ni/$shares}
}

$modelP1=WeightedModelPeriod 0
$modelP2=WeightedModelPeriod 1
$o3P1=$corrected.O3.Rows[0]
$o3P2=$corrected.O3.Rows[1]

function GapParts([System.Collections.IDictionary]$outside,$modelRow) {
 $gap=$outside.NetIncome-$modelRow.NI
 # Both series are presented on a GAAP net-income basis and EPS is rebased to the same shares.
 # No named basis difference can be quantified from the aggregator, so basis is zero for this diagnostic.
 $basis=Dec '0'
 $modelMargin=$modelRow.NI/$modelRow.Rev
 $scale=($outside.Revenue-$modelRow.Rev)*$modelMargin
 $margin=$gap-$basis-$scale
 if([math]::Abs([double](($basis+$scale+$margin)-$gap)) -gt 0.000001){throw 'Gap does not add'}
 [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;ModelMargin=$modelMargin}
}

$gapP1=GapParts $consP1 $o3P1
$gapP2=GapParts $consP2 $o3P2

$baseWeighted=Dec '0'
foreach($id in $cases.Keys){$baseWeighted+=$cases[$id].Prob*$corrected[$id].PerShare}

# MCH Analysis publishes a 9.0% WACC and approximately 0.51 billion diluted shares.
# Change one convention at a time from the corrected model; neither diagnostic is applied.
$savedRate=$r
$r=Dec '.09'
$rateWeighted=Dec '0'
foreach($id in $cases.Keys){
 $v=Calc $id $cases[$id] $operatingIc $correctL $true
 $rateWeighted+=$cases[$id].Prob*$v.PerShare
}
$r=$savedRate

$outsideShares=Dec '510'
$shareWeighted=Dec '0'
foreach($id in $cases.Keys){
 $unfloored=$corrected[$id].Equity/$outsideShares
 $per=if($unfloored-lt 0){Dec '0'}else{$unfloored}
 $shareWeighted+=$cases[$id].Prob*$per
}

# Replace only the corrected model's Gordon terminal value with MCH's disclosed 5x
# terminal-FCF convention, retaining the ten-year horizon and all operating paths.
$multipleWeighted=Dec '0';$terminalMultiple=Dec '5'
foreach($id in $cases.Keys){
 if($id -eq 'O6'){$per=$corrected[$id].PerShare}
 else{
  $pvMultiple=($corrected[$id].Terminal.OCF*$terminalMultiple)/(DF $r 10)
  $equity=$corrected[$id].ExplicitPV+$pvMultiple+$excess
  $per=if(($equity/$shares)-lt 0){Dec '0'}else{$equity/$shares}
 }
 $multipleWeighted+=$cases[$id].Prob*$per
}

"DECIMAL TEST | $((Dec '10')/(Dec '4'))"
"CONSENSUS ANNUAL | 2026 Rev $($consensus.Y2026.Revenue) NI $($consensus.Y2026.NetIncome) | 2027 Rev $($consensus.Y2027.Revenue) NI $($consensus.Y2027.NetIncome) | 2028 Rev $($consensus.Y2028.Revenue) NI $($consensus.Y2028.NetIncome)"
"CONSENSUS P1 | Rev $(RoundCompare $consP1.Revenue 1) | NI $(RoundCompare $consP1.NetIncome 1) | EPS $(RoundCompare ($consP1.NetIncome/$shares) 2)"
"CONSENSUS P2 | Rev $(RoundCompare $consP2.Revenue 1) | NI $(RoundCompare $consP2.NetIncome 1) | EPS $(RoundCompare ($consP2.NetIncome/$shares) 2)"
"WEIGHTED P1 | Rev $(RoundCompare $modelP1.Revenue 1) | NI $(RoundCompare $modelP1.NetIncome 1) | EPS $(RoundCompare $modelP1.EPS 2)"
"WEIGHTED P2 | Rev $(RoundCompare $modelP2.Revenue 1) | NI $(RoundCompare $modelP2.NetIncome 1) | EPS $(RoundCompare $modelP2.EPS 2)"
"O3 P1 | Rev $(RoundCompare $o3P1.Rev 1) | NI $(RoundCompare $o3P1.NI 1) | EPS $(RoundCompare ($o3P1.NI/$shares) 2) | margin $(RoundCompare (($o3P1.NI/$o3P1.Rev)*100) 2)%"
"O3 P2 | Rev $(RoundCompare $o3P2.Rev 1) | NI $(RoundCompare $o3P2.NI 1) | EPS $(RoundCompare ($o3P2.NI/$shares) 2) | margin $(RoundCompare (($o3P2.NI/$o3P2.Rev)*100) 2)%"
"GAP P1 | NI $(RoundCompare $gapP1.Gap 1) | Basis $(RoundCompare $gapP1.Basis 1) | Scale $(RoundCompare $gapP1.Scale 1) | Margin $(RoundCompare $gapP1.Margin 1)"
"GAP P2 | NI $(RoundCompare $gapP2.Gap 1) | Basis $(RoundCompare $gapP2.Basis 1) | Scale $(RoundCompare $gapP2.Scale 1) | Margin $(RoundCompare $gapP2.Margin 1)"
"BRIDGE BASE | $(RoundCompare $baseWeighted 4)"
"BRIDGE RATE 9.00% | $(RoundCompare $rateWeighted 4) | effect $(RoundCompare ($rateWeighted-$baseWeighted) 4)"
"BRIDGE SHARES 510M | $(RoundCompare $shareWeighted 4) | effect $(RoundCompare ($shareWeighted-$baseWeighted) 4)"
"BRIDGE TERMINAL 5X | $(RoundCompare $multipleWeighted 4) | effect $(RoundCompare ($multipleWeighted-$baseWeighted) 4)"
