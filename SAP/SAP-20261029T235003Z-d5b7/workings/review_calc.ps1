# Independent final-review rebuild. No earlier calculation script is imported.
# Every amount is System.Decimal; discount factors use repeated multiplication.
$test=[decimal]7*[decimal]8
Write-Output "Known decimal test: 7 * 8 = $test"

function DA([object[]]$x){$a=@();foreach($v in $x){$a += [decimal]$v};return $a}
function N2([decimal]$x){'{0:N2}' -f $x}
function N4([decimal]$x){'{0:N4}' -f $x}

$r=[decimal]0.0918; $shares=[decimal]1157; $debt=[decimal]8550
$baseRevenue=[decimal]39387; $baseNwc=$baseRevenue*[decimal]0.01
$fy26cc=[decimal]36800*([decimal]1+[decimal]0.106)
$reported9m=[decimal]29703; $cc9m=[decimal]30300
$q4Weight=[decimal]63/[decimal]92; $fy27Weight=[decimal]302/[decimal]365
$stub=([decimal]10000-[decimal]7968)*[decimal]29/[decimal]92
$liquidExcess=[decimal]5763+$stub
$equityPortfolio=[decimal]6574+[decimal]142
$correctedExcess=$liquidExcess+$equityPortfolio
$baseSeg=@{ERP=[decimal]21523;OtherCloud=[decimal]2998;Support=[decimal]9898;License=[decimal]847;Services=[decimal]4121}
$segNames=@('ERP','OtherCloud','Support','License','Services')
$ends=@('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

$c=@{}
$c.O1=@{
 Name='Autonomous Expansion';P=[decimal]0.180;Fy27=[decimal]0.119;G=[decimal]0.025;Tax=[decimal]0.29
 P1=@{ERP=[decimal]0.27;OtherCloud=[decimal]0.35;Support=[decimal]-0.09;License=[decimal]-0.25;Services=[decimal]-0.04}
 ERP=DA @(0.20,0.17,0.14,0.12,0.10,0.08,0.07,0.06,0.05);OtherCloud=DA @(0.30,0.27,0.24,0.20,0.17,0.14,0.12,0.10,0.08);Support=DA @(-0.10,-0.11,-0.12,-0.13,-0.14,-0.14,-0.13,-0.12,-0.10);License=DA @(-0.30,-0.30,-0.28,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12);Services=DA @(-0.02,-0.01,0,0.01,0.02,0.02,0.02,0.02,0.02)
 Margin=DA @(0.300,0.315,0.330,0.345,0.360,0.370,0.375,0.380,0.380,0.380);DA=DA @(0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022);Capex=DA @(0.024,0.024,0.024,0.024,0.024,0.023,0.023,0.023,0.022,0.022);Other=DA @(0.025,0.025,0.024,0.023,0.022,0.020,0.018,0.017,0.016,0.015);Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006);Nwc=DA @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01);DebtRate=DA @(0.060,0.058,0.056,0.055,0.054,0.054,0.054,0.054,0.054,0.054)
}
$c.O2=@{
 Name='Cloud Conversion';P=[decimal]0.490;Fy27=[decimal]0.108;G=[decimal]0.0225;Tax=[decimal]0.29
 P1=@{ERP=[decimal]0.25;OtherCloud=[decimal]0.15;Support=[decimal]-0.09;License=[decimal]-0.25;Services=[decimal]-0.04}
 ERP=DA @(0.17,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04);OtherCloud=DA @(0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.04,0.03);Support=DA @(-0.11,-0.12,-0.13,-0.14,-0.14,-0.13,-0.12,-0.10,-0.08);License=DA @(-0.30,-0.30,-0.28,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12);Services=DA @(-0.03,-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01)
 Margin=DA @(0.295,0.305,0.315,0.325,0.330,0.335,0.340,0.345,0.350,0.355);DA=DA @(0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022);Capex=DA @(0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022);Other=DA @(0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.010,0.011,0.012);Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006);Nwc=DA @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01);DebtRate=DA @(0.060,0.058,0.056,0.055,0.054,0.054,0.054,0.054,0.054,0.054)
}
$c.O3=@{
 Name='Deferred Estate';P=[decimal]0.220;Fy27=[decimal]0.050;G=[decimal]0.015;Tax=[decimal]0.29
 P1=@{ERP=[decimal]0.18;OtherCloud=[decimal]0.05;Support=[decimal]-0.04;License=[decimal]-0.15;Services=[decimal]-0.03}
 ERP=DA @(0.07,0.05,0.04,0.03,0.02,0.02,0.02,0.02,0.02);OtherCloud=DA @(0.03,0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01);Support=DA @(-0.03,-0.03,-0.03,-0.04,-0.04,-0.04,-0.03,-0.03,-0.02);License=DA @(-0.15,-0.15,-0.12,-0.10,-0.08,-0.07,-0.06,-0.05,-0.04);Services=DA @(-0.02,-0.01,0,0,0,0,0,0,0)
 Margin=DA @(0.280,0.275,0.270,0.265,0.260,0.255,0.255,0.250,0.250,0.250);DA=DA @(0.032,0.032,0.031,0.031,0.030,0.029,0.028,0.027,0.026,0.025);Capex=DA @(0.020,0.020,0.021,0.022,0.023,0.024,0.025,0.025,0.025,0.025);Other=DA @(0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008);Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007);Nwc=DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005);DebtRate=DA @(0.060,0.060,0.061,0.062,0.063,0.064,0.065,0.065,0.065,0.065)
}
$c.O4=@{
 Name='Core Displacement';P=[decimal]0.105;Fy27=[decimal]-0.030;G=[decimal]0;Tax=[decimal]0.29
 P1=@{ERP=[decimal]0.05;OtherCloud=[decimal]0;Support=[decimal]-0.10;License=[decimal]-0.25;Services=[decimal]-0.06}
 ERP=DA @(-0.01,-0.03,-0.05,-0.06,-0.06,-0.05,-0.04,-0.02,-0.015);OtherCloud=DA @(0,-0.02,-0.04,-0.05,-0.05,-0.04,-0.03,-0.015,-0.01);Support=DA @(-0.12,-0.12,-0.12,-0.10,-0.08,-0.07,-0.06,-0.03,-0.02);License=DA @(-0.25,-0.22,-0.20,-0.18,-0.16,-0.14,-0.12,-0.07,-0.05);Services=DA @(-0.05,-0.05,-0.05,-0.04,-0.03,-0.02,-0.02,0,0)
 Margin=DA @(0.220,0.180,0.120,0.060,0.020,-0.020,-0.010,0.010,0.030,0.050);DA=DA @(0.033,0.034,0.035,0.036,0.036,0.035,0.034,0.033,0.032,0.031);Capex=DA @(0.018,0.018,0.020,0.022,0.024,0.025,0.025,0.024,0.023,0.022);Other=DA @(0.020,0.025,0.030,0.025,0.020,0.015,0.010,0.008,0.005,0.003);Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007);Nwc=DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005);DebtRate=DA @(0.070,0.072,0.075,0.078,0.080,0.082,0.085,0.087,0.089,0.090)
}

function Build-Case([string]$id,[decimal]$nineMonth,[decimal]$excess){
 $o=$c[$id];$q4=$fy26cc-$nineMonth;$fy27=$fy26cc*([decimal]1+$o.Fy27)
 $p1=$q4*$q4Weight+$fy27*$fy27Weight
 $raw=@{};$rawTotal=[decimal]0
 foreach($s in $segNames){$raw[$s]=$baseSeg[$s]*([decimal]1+$o.P1[$s]);$rawTotal+=$raw[$s]}
 $scale=$p1/$rawTotal;$seg=@{}
 foreach($s in $segNames){$seg[$s]=@($raw[$s]*$scale);for($t=1;$t -lt 10;$t++){$seg[$s]+=$seg[$s][$t-1]*([decimal]1+$o[$s][$t-1])}}
 $priorNwc=$baseNwc;$df=[decimal]1;$pvFlows=[decimal]0;$rows=@()
 for($t=0;$t -lt 10;$t++){
  $rev=[decimal]0;foreach($s in $segNames){$rev+=$seg[$s][$t]}
  $ebit=$rev*$o.Margin[$t];$pbt=$ebit-$debt*$o.DebtRate[$t]-[decimal]50
  if($pbt -gt 0){$tax=$pbt*$o.Tax}else{$tax=[decimal]0};$pat=$pbt-$tax
  if($pat -gt 0){$nci=$pat*[decimal]0.01}else{$nci=[decimal]0};$ni=$pat-$nci
  $nwc=$rev*$o.Nwc[$t];$wc=$nwc-$priorNwc
  $ocf=$ni+$rev*$o.DA[$t]-$rev*$o.Capex[$t]-$wc-$rev*$o.Lease[$t]-$rev*$o.Other[$t]
  $core=$seg.ERP[$t]+$seg.OtherCloud[$t]+$seg.Support[$t]
  $legacyShare=($seg.Support[$t]+$seg.License[$t])/$rev
  $df=$df*([decimal]1+$r);$pv=$ocf/$df;$pvFlows+=$pv
  $rows+=@{End=$ends[$t];Revenue=$rev;NI=$ni;OCF=$ocf;DF=$df;PV=$pv;NWC=$nwc;Core=$core;LegacyShare=$legacyShare}
  $priorNwc=$nwc
 }
 $rev11=$rows[9].Revenue*([decimal]1+$o.G);$pbt11=$rev11*$o.Margin[9]-$debt*$o.DebtRate[9]-[decimal]50
 if($pbt11 -gt 0){$tax11=$pbt11*$o.Tax}else{$tax11=[decimal]0};$pat11=$pbt11-$tax11
 if($pat11 -gt 0){$nci11=$pat11*[decimal]0.01}else{$nci11=[decimal]0};$ni11=$pat11-$nci11
 $nwc11=$rev11*$o.Nwc[9];$ocf11=$ni11+$rev11*$o.DA[9]-$rev11*$o.Capex[9]-($nwc11-$rows[9].NWC)-$rev11*$o.Lease[9]-$rev11*$o.Other[9]
 $tv=$ocf11/($r-$o.G);$pvTv=$tv/$df;$equity=$pvFlows+$pvTv+$excess
 return @{Rows=$rows;P1=$p1;PVFlows=$pvFlows;Rev11=$rev11;NI11=$ni11;OCF11=$ocf11;TV=$tv;PVTV=$pvTv;Excess=$excess;Equity=$equity;Value=$equity/$shares}
}

function Build-O5([decimal]$excess,[bool]$includeRescue){
 $revs=DA @(39500,33575,25181.25);$margins=DA @(0.15,0,-0.25);$priorNwc=$baseNwc;$df=[decimal]1;$pv=[decimal]0;$rows=@()
 for($t=0;$t -lt 3;$t++){
  $rev=$revs[$t];$debtRate=[decimal]0.08+[decimal]0.01*[decimal]$t
  $daRate=[decimal]0.035+[decimal]0.005*[decimal]$t
  $otherRate=[decimal]0.03+[decimal]0.02*[decimal]$t
  $pbt=$rev*$margins[$t]-$debt*$debtRate-[decimal]50
  if($pbt -gt 0){$tax=$pbt*[decimal]0.25}else{$tax=[decimal]0};$ni=$pbt-$tax
  $nwc=$rev*[decimal]0.005;$wc=$nwc-$priorNwc
  $cf=$ni+$rev*$daRate-$rev*[decimal]0.02-$wc-$rev*[decimal]0.007-$rev*$otherRate
  $df=$df*([decimal]1+$r);$pvFlow=$cf/$df;$pv+=$pvFlow
  $rows+=@{End=$ends[$t];Revenue=$rev;NI=$ni;OCF=$cf;DF=$df;PV=$pvFlow};$priorNwc=$nwc
 }
 $df=$df*([decimal]1+$r);$rescuePv=[decimal]0
 if($includeRescue){$rescuePv=[decimal]-5000/$df;$pv+=$rescuePv}
 $unfloored=$pv+$excess;if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
 return @{Rows=$rows;PVFlows=$pv;RescuePV=$rescuePv;Excess=$excess;Unfloored=$unfloored/$shares;Value=$equity/$shares}
}

$original=@{};$assetStep=@{};$final=@{}
foreach($id in @('O1','O2','O3','O4')){
 $original[$id]=Build-Case $id $reported9m $liquidExcess
 $assetStep[$id]=Build-Case $id $reported9m $correctedExcess
 $final[$id]=Build-Case $id $cc9m $correctedExcess
}
$original.O5=Build-O5 $liquidExcess $true
$assetStep.O5=Build-O5 $correctedExcess $true
$final.O5=Build-O5 $correctedExcess $false

$weightedOriginal=[decimal]0;$weightedAsset=[decimal]0;$weightedFinal=[decimal]0;$probSum=[decimal]0
$currencyEffect=[decimal]0
foreach($id in @('O1','O2','O3','O4')){
 $probSum+=$c[$id].P
 $weightedOriginal+=$c[$id].P*$original[$id].Value
 $weightedAsset+=$c[$id].P*$assetStep[$id].Value
 $weightedFinal+=$c[$id].P*$final[$id].Value
 $currencyEffect+=$c[$id].P*($final[$id].Value-$assetStep[$id].Value)
}
$probSum += [decimal]0.005
$weightedOriginal += [decimal]0.005*$original.O5.Value
$weightedAsset += [decimal]0.005*$assetStep.O5.Value
$weightedFinal += [decimal]0.005*$final.O5.Value
$rescueEffect=[decimal]0.005*($final.O5.Value-$assetStep.O5.Value)

Write-Output ("Baseline|FY26cc={0}|Q4cc={1}|stub={2}|liquidExcess={3}|equityPortfolio={4}|correctedExcess={5}" -f (N4 $fy26cc),(N4 ($fy26cc-$cc9m)),(N4 $stub),(N4 $liquidExcess),(N4 $equityPortfolio),(N4 $correctedExcess))
foreach($id in @('O1','O2','O3','O4')){
 $z=$final[$id];Write-Output "SCHEDULE $id $($c[$id].Name)"
 Write-Output 'End|Revenue|NI common|Owner cash|Discount factor|PV owner cash'
 foreach($row in $z.Rows){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $row.End,(N2 $row.Revenue),(N2 $row.NI),(N2 $row.OCF),(N4 $row.DF),(N2 $row.PV))}
 Write-Output ("Terminal|Revenue11={0}|NI11={1}|OCF11={2}|TV={3}|PVTV={4}|PVflows={5}|Excess={6}|Equity={7}|Value={8}" -f (N2 $z.Rev11),(N2 $z.NI11),(N2 $z.OCF11),(N2 $z.TV),(N2 $z.PVTV),(N2 $z.PVFlows),(N2 $z.Excess),(N2 $z.Equity),(N4 $z.Value))
}
Write-Output 'SCHEDULE O5 Capital Failure'
Write-Output 'End|Revenue|NI common|Owner cash|Discount factor|PV owner cash'
foreach($row in $final.O5.Rows){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $row.End,(N2 $row.Revenue),(N2 $row.NI),(N2 $row.OCF),(N4 $row.DF),(N2 $row.PV))}
Write-Output ("Terminal|PVflows={0}|RescuePV={1}|Excess={2}|Unfloored/share={3}|Value={4}" -f (N2 $final.O5.PVFlows),(N2 $final.O5.RescuePV),(N2 $final.O5.Excess),(N4 $final.O5.Unfloored),(N4 $final.O5.Value))
Write-Output 'RECONCILIATION'
foreach($id in @('O1','O2','O3','O4','O5')){Write-Output ("{0}|Original={1}|AssetStep={2}|Final={3}|AssetEffect={4}|SecondEffect={5}" -f $id,(N4 $original[$id].Value),(N4 $assetStep[$id].Value),(N4 $final[$id].Value),(N4 ($assetStep[$id].Value-$original[$id].Value)),(N4 ($final[$id].Value-$assetStep[$id].Value)))}
Write-Output ("ProbabilitySum={0}|WeightedOriginal={1}|WeightedAsset={2}|WeightedFinal={3}|AssetWeightedEffect={4}|CurrencyWeightedEffect={5}|RescueWeightedEffect={6}" -f $probSum,(N4 $weightedOriginal),(N4 $weightedAsset),(N4 $weightedFinal),(N4 ($weightedAsset-$weightedOriginal)),(N4 $currencyEffect),(N4 $rescueEffect))
Write-Output ("PARTITION|O1_AI_P7=15.0%|O1_AI_P10=18.0%|O1_OCF_P7={0}|O1_OCF_P10={1}" -f (N2 $final.O1.Rows[6].OCF),(N2 $final.O1.Rows[9].OCF))
Write-Output ("PARTITION|O2_AI_P10=9.0%|O2_Estate_P10=3.0%|O2_Core_P9={0}|O2_Core_P10={1}" -f (N2 $final.O2.Rows[8].Core),(N2 $final.O2.Rows[9].Core))
Write-Output ("PARTITION|O3_Estate_P7=35.0%|O3_Estate_P10=20.0%|O3_Legacy_P7={0}|O3_Legacy_P10={1}" -f (N4 $final.O3.Rows[6].LegacyShare),(N4 $final.O3.Rows[9].LegacyShare))
Write-Output ("PARTITION|O4_Core_P3={0}|O4_Core_P4={1}|O4_Core_P5={2}|P5Below34419={3}" -f (N2 $final.O4.Rows[2].Core),(N2 $final.O4.Rows[3].Core),(N2 $final.O4.Rows[4].Core),($final.O4.Rows[4].Core -lt [decimal]34419))
$roundedTable=@{O1=[decimal]215.96;O2=[decimal]164.53;O3=[decimal]88.40;O4=[decimal]18.97;O5=[decimal]6.79}
$roundedWeighted=[decimal]0
foreach($id in @('O1','O2','O3','O4')){$roundedWeighted+=$c[$id].P*$roundedTable[$id]}
$roundedWeighted += [decimal]0.005*$roundedTable.O5
Write-Output ("WeightedFromRoundedTable={0}" -f (N4 $roundedWeighted))
