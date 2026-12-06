$ErrorActionPreference = 'Stop'
. .\refute_calc.ps1 -Library

function N2([decimal]$x){'{0:N2}' -f $x}
function N3([decimal]$x){'{0:N3}' -f $x}
function P2([decimal]$x){'{0:N2}%' -f ($x*[decimal]100)}

# Refute rejected both O3 margin-tuning edits.  Restore the exact pre-tuning
# vectors preserved in the model-stage patch record, then run the final Waymo
# interest and terminal-RONIC conventions from the underlying drivers.
$cases['O3'].SM=A '0.38,0.34,0.30,0.26,0.23,0.21,0.20,0.20,0.20,0.20'
$cases['O3'].CM=A '0.30,0.30,0.30,0.30,0.31,0.32,0.33,0.34,0.35,0.35'

$expectedInterest=[decimal]126.118*[decimal]0.04 + [decimal]5*([decimal]0.0406202+[decimal]0.0525)
if($interestExpense -ne $expectedInterest){throw 'Final interest convention does not reproduce'}

$audits=@{}
foreach($id in @('O1','O2','O3','O4','O5')){$audits[$id]=Audit-Case $cases[$id]}
$values=@{
 O1=$audits['O1'].Joint
 O2=$audits['O2'].PerShare
 O3=$audits['O3'].Joint
 O4=$audits['O4'].PerShare
 O5=$audits['O5'].PerShare
}
$prob=@{O1=[decimal]0.34;O2=[decimal]0.37;O3=[decimal]0.10;O4=[decimal]0.18;O5=[decimal]0.01}
$probabilitySum=[decimal]0;$weighted=[decimal]0
foreach($id in @('O1','O2','O3','O4','O5')){$probabilitySum+=$prob[$id];$weighted+=$prob[$id]*$values[$id]}

Write-Output 'KNOWN TEST'
Write-Output ('2+2={0}' -f ([decimal]2+[decimal]2))
Write-Output ('Interest=126.118*0.04+5*(0.0406202+0.0525)={0}' -f (N3 $interestExpense))
Write-Output ('Valuation-date excess assets={0}' -f (N3 $excessAssets))
Write-Output 'RECOMPUTATION'
Write-Output 'ID|ComparePS|ReviewPS|PVflows|PVTVafterCap|ExcessAssets|UnflooredAfterCap|RONICbeforeCap|FinalRONIC|Partition'
$compare=@{O1=[decimal]188.57;O2=[decimal]62.59;O3=[decimal]107.16;O4=[decimal]0;O5=[decimal]0}
foreach($id in @('O1','O2','O3','O4','O5')){
 $a=$audits[$id]
 if($id -eq 'O5'){$partition='O5';$pvTvAfter=[decimal]0;$unfloored=$a.Unfloored}
 else{
   if($id -eq 'O1' -or $id -eq 'O3'){$pvTvAfter=($values[$id]*$shares-$a.PV-$excessAssets)}else{$pvTvAfter=$a.PVTV}
   $unfloored=$a.PV+$pvTvAfter+$excessAssets
   if($id -eq 'O1' -or $id -eq 'O3'){$partitionRonic=$r}else{$partitionRonic=$a.Ronic}
   $partitionPlatformHigh=($a.PlatformShareCount -ge 2 -and ($partitionRonic -gt $r -or $a.OwnerMargin3 -ge [decimal]0.18))
   if($a.SearchRetained -and $partitionPlatformHigh){$partition='O1'}
   elseif($a.SearchRetained){$partition='O2'}
   elseif($partitionPlatformHigh){$partition='O3'}else{$partition='O4'}
 }
 if($id -eq 'O1' -or $id -eq 'O3'){$finalRonic=$r}else{$finalRonic=$a.Ronic}
 '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}' -f $id,(N2 $compare[$id]),(N2 $values[$id]),(N3 $a.PV),(N3 $pvTvAfter),(N3 $excessAssets),(N3 $unfloored),(P2 $a.Ronic),(P2 $finalRonic),$partition
 Write-Output ('EXACT|{0}|{1}' -f $id,$values[$id])
}
Write-Output ('ProbabilitySum={0}; WeightedExact={1}; WeightedRounded={2}' -f $probabilitySum,$weighted,(N2 $weighted))

Write-Output 'CHANGED VALUE SCHEDULES (USD billions except per share)'
Write-Output 'ID|PeriodEnd|Revenue|NICommon|DA|Capex|WC|Other|OwnerCash|DiscountFactor|PVOwnerCash'
foreach($id in @('O1','O2','O3')){
 $a=$audits[$id]
 foreach($row in $a.Rows){
   $end=(Get-Date '2026-10-29').AddYears([int]$row.T).ToString('yyyy-MM-dd')
   '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}' -f $id,$end,(N2 $row.Revenue),(N2 $row.NI),(N2 $row.DA),(N2 $row.Capex),(N2 $row.WC),(N2 $row.Other),(N2 $row.Owner),(N3 $row.Factor),(N2 ($row.Owner/$row.Factor))
 }
}

Write-Output 'PARTITION TESTS'
Write-Output 'ID|AvgRealSearchP8P10|SearchMarginCount|PlatformShareCount|OwnerMarginP8P10|SearchRetained|PlatformHigh|Assigned'
foreach($id in @('O1','O2','O3','O4')){
 $a=$audits[$id]
 if($id -eq 'O1' -or $id -eq 'O3'){$partitionRonic=$r}else{$partitionRonic=$a.Ronic}
 $platformHigh=($a.PlatformShareCount -ge 2 -and ($partitionRonic -gt $r -or $a.OwnerMargin3 -ge [decimal]0.18))
 if($a.SearchRetained -and $platformHigh){$assigned='O1'}elseif($a.SearchRetained){$assigned='O2'}elseif($platformHigh){$assigned='O3'}else{$assigned='O4'}
 '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}' -f $id,(N2 $a.AvgReal),$a.MarginCount,$a.PlatformShareCount,(P2 $a.OwnerMargin3),$a.SearchRetained,$platformHigh,$assigned
}

Write-Output 'CHANGE EFFECTS'
$before=@{O1=[decimal]189.00;O2=[decimal]63.01;O3=[decimal]107.59;O4=[decimal]0;O5=[decimal]0}
foreach($id in @('O1','O2','O3','O4','O5')){
 '{0}|Refute={1}|Final={2}|Effect={3}' -f $id,(N2 $before[$id]),(N2 $values[$id]),(N2 ($values[$id]-$before[$id]))
}
$refuteWeighted=[decimal]0.34*[decimal]189+[decimal]0.37*[decimal]63.01+[decimal]0.10*[decimal]107.59
Write-Output ('Weighted|Refute={0}|Final={1}|Effect={2}' -f (N2 $refuteWeighted),(N2 $weighted),(N2 ($weighted-$refuteWeighted)))
