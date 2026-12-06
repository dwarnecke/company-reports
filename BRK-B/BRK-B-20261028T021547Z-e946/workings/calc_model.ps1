$ErrorActionPreference = 'Stop'

# All monetary amounts are USD millions. All calculations use Decimal and
# discount factors are built by repeated multiplication (no exponent method).
$r = [decimal]0.0919
$sharesM = [decimal]2140.710161
$excess = [decimal]322430
$debt = [decimal]128599
$openingIC = [decimal]554079
$openingPPandE = [decimal]244500
$openingNWC = [decimal]18674
$openingCash = [decimal]30000
$openingOther = $openingIC - $openingPPandE - $openingNWC - $openingCash
$wcRate = [decimal]0.05
$dates = @('2027-10-27','2028-10-27','2029-10-27','2030-10-27','2031-10-27','2032-10-27','2033-10-27','2034-10-27','2035-10-27','2036-10-27')
$segments = @('Insurance','BNSF','BHE','Manufacturing','ServiceRetail','CorpElim')
$openingRevenue = @{
  Insurance=[decimal]97516; BNSF=[decimal]24639; BHE=[decimal]26919;
  Manufacturing=[decimal]82992; ServiceRetail=[decimal]142807; CorpElim=[decimal]-1393
}

function DArr([string]$s) {
  $out = @()
  foreach ($v in ($s -split ',')) { $out += [decimal]$v }
  return ,$out
}

function Scenario([string]$id,[string]$name,[decimal]$prob,[decimal]$g,
  [hashtable]$growth,[hashtable]$margin,[decimal[]]$corpNI,
  [decimal[]]$da,[decimal[]]$cap,[decimal[]]$other,[decimal[]]$tax) {
  return @{Id=$id;Name=$name;Prob=$prob;G=$g;Growth=$growth;Margin=$margin;
    CorpNI=$corpNI;DA=$da;Cap=$cap;Other=$other;Tax=$tax}
}

$taxCommon = DArr '0.200,0.201,0.202,0.203,0.204,0.205,0.206,0.207,0.208,0.210'
$corpCommon = DArr '-350,-300,-250,-200,-150,-100,-50,0,50,100'

$scenarios = @()

$scenarios += Scenario 'O1' 'Capital fracture' ([decimal]0.01) ([decimal]0) @{
  Insurance=DArr '0.01,-0.35,-1,0,0,0,0,0,0,0'; BNSF=DArr '0.04,-0.20,-1,0,0,0,0,0,0,0';
  BHE=DArr '0.03,-0.20,-1,0,0,0,0,0,0,0'; Manufacturing=DArr '0.05,-0.25,-1,0,0,0,0,0,0,0';
  ServiceRetail=DArr '0.077,-0.25,-1,0,0,0,0,0,0,0'; CorpElim=DArr '0,0,-1,0,0,0,0,0,0,0'
} @{
  Insurance=DArr '0.12,-0.55,0,0,0,0,0,0,0,0'; BNSF=DArr '0.23,-0.35,0,0,0,0,0,0,0,0';
  BHE=DArr '0.15,-0.40,0,0,0,0,0,0,0,0'; Manufacturing=DArr '0.13,-0.45,0,0,0,0,0,0,0,0';
  ServiceRetail=DArr '0.028,-0.20,0,0,0,0,0,0,0,0'
} (DArr '-350,-50000,0,0,0,0,0,0,0,0') (DArr '0.038,0.02,0,0,0,0,0,0,0,0') (DArr '0.059,0.01,0,0,0,0,0,0,0,0') (DArr '0,0,0,0,0,0,0,0,0,0') (DArr '0.20,0,0,0,0,0,0,0,0,0')

$scenarios += Scenario 'O2' 'Insurance erosion' ([decimal]0.09) ([decimal]0.025) @{
  Insurance=DArr '-0.01,-0.02,-0.03,-0.02,0,0.01,0.01,0.02,0.02,0.025'; BNSF=DArr '0.055,0.035,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.025';
  BHE=DArr '0.04,0.04,0.04,0.035,0.035,0.035,0.03,0.03,0.03,0.025'; Manufacturing=DArr '0.06,0.035,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.025';
  ServiceRetail=DArr '0.077,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.025'; CorpElim=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
} @{
  Insurance=DArr '0.08,0.03,-0.02,-0.03,-0.02,0,0.02,0.03,0.04,0.05'; BNSF=DArr '0.235,0.236,0.235,0.233,0.232,0.230,0.228,0.226,0.225,0.223';
  BHE=DArr '0.155,0.156,0.157,0.157,0.157,0.156,0.156,0.155,0.155,0.154'; Manufacturing=DArr '0.132,0.133,0.133,0.132,0.131,0.130,0.130,0.129,0.128,0.127';
  ServiceRetail=DArr '0.028,0.029,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
} $corpCommon (DArr '0.0378,0.0377,0.0375,0.0374,0.0373,0.0372,0.0371,0.0370,0.0369,0.0368') (DArr '0.058,0.0575,0.057,0.0565,0.056,0.0555,0.055,0.0545,0.054,0.0535') (DArr '1000,1000,1000,1000,1000,1000,1000,0,0,0') $taxCommon

$scenarios += Scenario 'O3' 'Utility compact break' ([decimal]0.07) ([decimal]0.02) @{
  Insurance=DArr '0.02,0.02,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.02'; BNSF=DArr '0.055,0.035,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.02';
  BHE=DArr '0.02,0,-0.05,-0.05,-0.02,0,0.01,0.01,0.02,0.02'; Manufacturing=DArr '0.06,0.035,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.02';
  ServiceRetail=DArr '0.077,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.02'; CorpElim=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
} @{
  Insurance=DArr '0.125,0.124,0.123,0.122,0.121,0.120,0.120,0.120,0.120,0.120'; BNSF=DArr '0.235,0.237,0.238,0.236,0.234,0.232,0.231,0.230,0.229,0.228';
  BHE=DArr '0.12,0.05,-0.03,-0.05,-0.02,0.02,0.05,0.07,0.08,0.09'; Manufacturing=DArr '0.132,0.133,0.134,0.134,0.133,0.132,0.131,0.130,0.130,0.129';
  ServiceRetail=DArr '0.028,0.030,0.031,0.031,0.031,0.031,0.031,0.031,0.031,0.031'
} $corpCommon (DArr '0.0378,0.0376,0.0372,0.0368,0.0365,0.0362,0.036,0.0358,0.0356,0.0355') (DArr '0.059,0.057,0.050,0.048,0.047,0.047,0.047,0.047,0.047,0.047') (DArr '1000,1000,1000,1000,1000,1000,1000,0,0,0') $taxCommon

$scenarios += Scenario 'O4' 'Rail displacement' ([decimal]0.05) ([decimal]0.0225) @{
  Insurance=DArr '0.02,0.02,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.0225'; BNSF=DArr '0.02,-0.02,-0.03,-0.02,0,0.01,0.01,0.02,0.02,0.0225';
  BHE=DArr '0.04,0.04,0.04,0.035,0.035,0.035,0.03,0.03,0.03,0.0225'; Manufacturing=DArr '0.06,0.035,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.0225';
  ServiceRetail=DArr '0.077,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.0225'; CorpElim=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
} @{
  Insurance=DArr '0.125,0.124,0.123,0.122,0.121,0.120,0.120,0.120,0.120,0.120'; BNSF=DArr '0.20,0.18,0.17,0.17,0.18,0.18,0.19,0.19,0.20,0.20';
  BHE=DArr '0.155,0.157,0.158,0.158,0.158,0.158,0.157,0.157,0.156,0.156'; Manufacturing=DArr '0.132,0.133,0.134,0.134,0.133,0.132,0.131,0.130,0.130,0.129';
  ServiceRetail=DArr '0.028,0.030,0.031,0.031,0.031,0.031,0.031,0.031,0.031,0.031'
} $corpCommon (DArr '0.0378,0.0377,0.0376,0.0375,0.0374,0.0373,0.0372,0.0371,0.0370,0.0369') (DArr '0.058,0.0575,0.057,0.0565,0.056,0.0555,0.055,0.0545,0.054,0.0535') (DArr '1000,1000,1000,1000,1000,1000,1000,0,0,0') $taxCommon

$scenarios += Scenario 'O5' 'Deployment drag' ([decimal]0.13) ([decimal]0.0275) @{
  Insurance=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.0225,0.025,0.025,0.0275'; BNSF=DArr '0.055,0.035,0.03,0.03,0.03,0.03,0.03,0.0275,0.0275,0.0275';
  BHE=DArr '0.04,0.04,0.04,0.04,0.035,0.035,0.03,0.0275,0.0275,0.0275'; Manufacturing=DArr '0.06,0.05,0.045,0.04,0.035,0.03,0.03,0.0275,0.0275,0.0275';
  ServiceRetail=DArr '0.077,0.05,0.045,0.04,0.035,0.03,0.03,0.0275,0.0275,0.0275'; CorpElim=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
} @{
  Insurance=DArr '0.12,0.118,0.115,0.112,0.11,0.108,0.105,0.103,0.102,0.10'; BNSF=DArr '0.23,0.23,0.228,0.225,0.223,0.222,0.22,0.22,0.22,0.22';
  BHE=DArr '0.15,0.15,0.148,0.146,0.145,0.143,0.142,0.14,0.14,0.14'; Manufacturing=DArr '0.13,0.128,0.125,0.122,0.12,0.117,0.115,0.112,0.11,0.11';
  ServiceRetail=DArr '0.027,0.028,0.028,0.028,0.027,0.027,0.026,0.026,0.025,0.025'
} (DArr '-400,-500,-700,-900,-1100,-1300,-1500,-1600,-1500,-1400') (DArr '0.038,0.038,0.038,0.0378,0.0376,0.0374,0.0372,0.037,0.0368,0.0366') (DArr '0.061,0.061,0.0605,0.060,0.0595,0.059,0.058,0.057,0.056,0.055') (DArr '7093,7093,7093,7093,7093,7093,7093,0,0,0') $taxCommon

$scenarios += Scenario 'O6' 'Productive renewal' ([decimal]0.24) ([decimal]0.03) @{
  Insurance=DArr '0.025,0.035,0.04,0.04,0.04,0.04,0.035,0.035,0.03,0.03'; BNSF=DArr '0.07,0.055,0.05,0.05,0.045,0.04,0.04,0.035,0.03,0.03';
  BHE=DArr '0.05,0.05,0.05,0.05,0.05,0.045,0.04,0.035,0.03,0.03'; Manufacturing=DArr '0.065,0.06,0.055,0.05,0.05,0.045,0.04,0.035,0.03,0.03';
  ServiceRetail=DArr '0.08,0.06,0.055,0.05,0.05,0.045,0.04,0.035,0.03,0.03'; CorpElim=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
} @{
  Insurance=DArr '0.13,0.132,0.135,0.138,0.14,0.142,0.144,0.147,0.149,0.150'; BNSF=DArr '0.24,0.245,0.25,0.255,0.258,0.26,0.262,0.266,0.268,0.270';
  BHE=DArr '0.16,0.163,0.166,0.17,0.173,0.176,0.178,0.183,0.187,0.190'; Manufacturing=DArr '0.135,0.138,0.142,0.145,0.147,0.149,0.15,0.157,0.165,0.170';
  ServiceRetail=DArr '0.03,0.032,0.034,0.036,0.037,0.038,0.039,0.043,0.046,0.047'
} (DArr '-300,-200,-100,0,100,200,300,400,500,600') (DArr '0.038,0.0382,0.0384,0.0384,0.0384,0.0383,0.0382,0.038,0.0378,0.0376') (DArr '0.061,0.061,0.0605,0.060,0.0595,0.059,0.0585,0.058,0.0575,0.057') (DArr '7093,7093,7093,7093,7093,7093,7093,0,0,0') $taxCommon

$scenarios += Scenario 'O7' 'Disciplined continuity' ([decimal]0.41) ([decimal]0.03) @{
  Insurance=DArr '0.02,0.02,0.025,0.03,0.03,0.03,0.03,0.03,0.03,0.03'; BNSF=DArr '0.065,0.04,0.035,0.035,0.03,0.03,0.03,0.03,0.03,0.03';
  BHE=DArr '0.04,0.04,0.04,0.04,0.04,0.035,0.035,0.035,0.03,0.03'; Manufacturing=DArr '0.06,0.04,0.035,0.035,0.03,0.03,0.03,0.03,0.03,0.03';
  ServiceRetail=DArr '0.077,0.035,0.032,0.032,0.03,0.03,0.03,0.03,0.03,0.03'; CorpElim=DArr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
} @{
  Insurance=DArr '0.125,0.124,0.123,0.122,0.121,0.12,0.12,0.12,0.12,0.12'; BNSF=DArr '0.235,0.237,0.238,0.237,0.235,0.233,0.232,0.231,0.23,0.23';
  BHE=DArr '0.155,0.157,0.158,0.159,0.159,0.159,0.158,0.158,0.157,0.157'; Manufacturing=DArr '0.132,0.133,0.134,0.135,0.135,0.134,0.133,0.132,0.131,0.13';
  ServiceRetail=DArr '0.028,0.03,0.031,0.032,0.032,0.032,0.032,0.032,0.032,0.032'
} $corpCommon (DArr '0.038,0.0379,0.0378,0.0377,0.0376,0.0375,0.0374,0.0373,0.0372,0.0371') (DArr '0.0595,0.059,0.0585,0.058,0.0575,0.057,0.0565,0.056,0.0555,0.0542') (DArr '2000,2000,2000,2000,2000,2000,2000,0,0,0') $taxCommon

function Build-Model($s) {
  $rev = @{}; $segNI = @{}
  foreach ($seg in $segments) { $rev[$seg] = @(); if ($seg -ne 'CorpElim') { $segNI[$seg] = @() } }
  $totalRev=@();$ni=@();$ebt=@();$tax=@();$da=@();$cap=@();$wc=@();$other=@();$ocf=@();$df=@();$pv=@()
  $pp=@();$nwc=@();$otherBS=@();$ic=@();$opEq=@()
  $prevTotal = [decimal]0
  foreach ($seg in $segments) { $prevTotal += $openingRevenue[$seg] }
  $prevPP=$openingPPandE;$prevNWC=$openingNWC;$prevOther=$openingOther;$prevIC=$openingIC
  $factor=[decimal]1
  for ($i=0;$i -lt 10;$i++) {
    $tr=[decimal]0
    foreach ($seg in $segments) {
      $prior = if ($i -eq 0) { $openingRevenue[$seg] } else { $rev[$seg][$i-1] }
      $v = $prior * ([decimal]1 + $s.Growth[$seg][$i])
      $rev[$seg] += $v; $tr += $v
      if ($seg -ne 'CorpElim') { $segNI[$seg] += ($v * $s.Margin[$seg][$i]) }
    }
    $n=[decimal]$s.CorpNI[$i]
    foreach ($seg in @('Insurance','BNSF','BHE','Manufacturing','ServiceRetail')) { $n += $segNI[$seg][$i] }
    $e = if (([decimal]1-$s.Tax[$i]) -ne 0) { $n / ([decimal]1-$s.Tax[$i]) } else { $n }
    $tx=$e-$n
    $d=$tr*$s.DA[$i];$c=$tr*$s.Cap[$i]
    $w=($tr-$prevTotal)*$wcRate
    $o=[decimal]$s.Other[$i]
    $flow=$n+$d-$c-$w-$o
    $factor=$factor*([decimal]1+$r);$disc=[decimal]1/$factor
    $present=$flow*$disc
    $prevPP=$prevPP+$c-$d;$prevNWC=$prevNWC+$w;$prevOther=$prevOther+$o;$prevIC=$openingCash+$prevPP+$prevNWC+$prevOther
    $totalRev+=$tr;$ni+=$n;$ebt+=$e;$tax+=$tx;$da+=$d;$cap+=$c;$wc+=$w;$other+=$o;$ocf+=$flow;$df+=$disc;$pv+=$present
    $pp+=$prevPP;$nwc+=$prevNWC;$otherBS+=$prevOther;$ic+=$prevIC;$opEq+=($prevIC-$debt)
    $prevTotal=$tr
  }
  $pvFlows=[decimal]0;foreach($v in $pv){$pvFlows+=$v}
  if ($s.Id -eq 'O1') {
    $tv=[decimal]0;$pvTV=[decimal]0;$unfloored=[decimal]-50000;$equity=[decimal]0;$perShare=[decimal]0
    $low=[decimal]0;$high=[decimal]0;$prefade=[decimal]0;$reinv=[decimal]0;$rr=[decimal]0;$ronic=[decimal]0;$bsRonic=[decimal]0
  } else {
    $tv=$ocf[9]*([decimal]1+$s.G)/($r-$s.G);$pvTV=$tv*$df[9]
    $unfloored=$pvFlows+$pvTV+$excess;$equity=if($unfloored -lt 0){[decimal]0}else{$unfloored};$perShare=$equity/$sharesM
    $reinv=$cap[9]-$da[9]+$wc[9]+$other[9];$rr=$reinv/$ni[9];$ronic=$s.G/$rr
    $bsRonic=($ni[9]*$s.G)/($ic[9]-$ic[8])
    $m7=$ni[6]/$totalRev[6]
    $preOCF=$totalRev[9]*$m7 + $totalRev[9]*$s.DA[6] - $totalRev[9]*$s.Cap[6] - ($totalRev[9]*$s.G*$wcRate)
    $preTV=$preOCF*([decimal]1+$s.G)/($r-$s.G)
    $prefade=($pvFlows+$preTV*$df[9]+$excess)/$sharesM
    $rlow=$r-[decimal]0.01;$rhigh=$r+[decimal]0.01
    $facL=[decimal]1;$facH=[decimal]1;$pvL=[decimal]0;$pvH=[decimal]0
    for($i=0;$i -lt 10;$i++){$facL=$facL*([decimal]1+$rlow);$facH=$facH*([decimal]1+$rhigh);$pvL+=$ocf[$i]/$facL;$pvH+=$ocf[$i]/$facH}
    $tvL=$ocf[9]*([decimal]1+$s.G)/($rlow-$s.G);$tvH=$ocf[9]*([decimal]1+$s.G)/($rhigh-$s.G)
    $low=($pvL+$tvL/$facL+$excess)/$sharesM;$high=($pvH+$tvH/$facH+$excess)/$sharesM
  }
  return @{S=$s;Rev=$rev;SegNI=$segNI;TotalRev=$totalRev;NI=$ni;EBT=$ebt;Tax=$tax;DA=$da;Cap=$cap;WC=$wc;Other=$other;OCF=$ocf;DF=$df;PV=$pv;
    PP=$pp;NWC=$nwc;OtherBS=$otherBS;IC=$ic;OpEq=$opEq;PVFlows=$pvFlows;TV=$tv;PVTV=$pvTV;Unfloored=$unfloored;Equity=$equity;PerShare=$perShare;
    LowRate=$low;HighRate=$high;PreFade=$prefade;Reinvest=$reinv;RR=$rr;RONIC=$ronic;BSRONIC=$bsRonic}
}

$models=@();foreach($s in $scenarios){$models+=,(Build-Model $s)}

function F1($v){ return ('{0:F1}' -f $v) }
function F2($v){ return ('{0:F2}' -f $v) }
function P1($v){ return ('{0:F1}%' -f ($v*[decimal]100)) }
function Row([string]$label,$arr){$line='| '+$label+' |';foreach($v in $arr){$line+=' '+(F1 $v)+' |'};return $line}

'VALUATION SUMMARY'
'|ID|Name|Prob|PV flows|PV terminal|Excess assets|Unfloored equity|Per B|r-100bp|r+100bp|Pre-fade ratios|Terminal reinvest|Reinvest rate|Implied RONIC|BS RONIC|'
'|--|--|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
$weighted=[decimal]0
foreach($m in $models){$s=$m.S;$weighted+=$s.Prob*$m.PerShare;'|'+$s.Id+'|'+$s.Name+'|'+(P1 $s.Prob)+'|'+(F1 $m.PVFlows)+'|'+(F1 $m.PVTV)+'|'+(F1 $(if($s.Id -eq 'O1'){0}else{$excess}))+'|'+(F1 $m.Unfloored)+'|'+(F2 $m.PerShare)+'|'+(F2 $m.LowRate)+'|'+(F2 $m.HighRate)+'|'+(F2 $m.PreFade)+'|'+(F1 $m.Reinvest)+'|'+(P1 $m.RR)+'|'+(P1 $m.RONIC)+'|'+(P1 $m.BSRONIC)+'|'}
'Weighted per B='+ (F2 $weighted)

foreach($m in $models){
  $s=$m.S
  ''
  '### '+$s.Id+' '+$s.Name
  '|Segment revenue|'+($dates -join '|')+'|'
  '|--|'+(('---:|'*10))
  foreach($seg in $segments){Row $seg $m.Rev[$seg]}
  Row 'Total revenue' $m.TotalRev
  '|Income and owner cash|'+($dates -join '|')+'|'
  '|--|'+(('---:|'*10))
  Row 'Pre-tax income' $m.EBT
  Row 'Tax expense' $m.Tax
  Row 'Net income to common' $m.NI
  Row 'D&A' $m.DA
  Row 'Capex' $m.Cap
  Row 'Working-capital investment' $m.WC
  Row 'Other reinvestment' $m.Other
  Row 'Owner cash flow' $m.OCF
  Row 'Discount factor' $m.DF
  Row 'PV owner cash' $m.PV
  '|Operating balance sheet|'+($dates -join '|')+'|'
  '|--|'+(('---:|'*10))
  Row 'Minimum operating cash' (@($openingCash)*10)
  Row 'Net PP&E and lease assets' $m.PP
  Row 'Operating NWC' $m.NWC
  Row 'Other op assets net liabilities' $m.OtherBS
  Row 'Invested capital' $m.IC
  Row 'Debt (refinanced)' (@($debt)*10)
  Row 'Operating common equity' $m.OpEq
}

'P1 COMPARISON'
'|ID|Revenue|NI margin|Capex|D&A|Tax|2027 implied annual rate|'
'|--|--:|--:|--:|--:|--:|--:|'
foreach($m in $models){$annual27=($m.TotalRev[0]-([decimal]0.25*[decimal]396025))/[decimal]0.75;'|'+$m.S.Id+'|'+(F1 $m.TotalRev[0])+'|'+(P1 ($m.NI[0]/$m.TotalRev[0]))+'|'+(F1 $m.Cap[0])+'|'+(F1 $m.DA[0])+'|'+(F1 $m.Tax[0])+'|'+(F1 $annual27)+'|'}
