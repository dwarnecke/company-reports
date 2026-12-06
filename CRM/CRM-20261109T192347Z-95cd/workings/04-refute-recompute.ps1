Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# CRM refutation-stage independent recomputation. USD millions except per-share amounts.
# The script rebuilds revenue from segment growth drivers; it does not read 03-model-dcf.ps1
# or its output. "Original" reproduces the stated model convention. "Corrected" rolls the
# contract-cost asset and therefore deducts only net contract-cost investment from NI.

$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]0.0486
$impliedERP = [decimal]0.0441
$r = $treasury10Y + $impliedERP
$shares = [decimal]789.6
$debt0 = [decimal]39288
$equity0 = [decimal]38378
$excessCash = [decimal]303
$strategicInvestments = [decimal]11324
$excessAssets = $excessCash + $strategicInvestments
$investedCapital0 = $debt0 + $equity0 - $excessCash - $strategicInvestments
$L = $debt0 / $investedCapital0

$apps0 = [decimal]7193 * [decimal]4
$data0 = [decimal]3618 * [decimal]4
$services0 = [decimal]525 * [decimal]4 + [decimal]36
$revenue0 = $apps0 + $data0 + $services0
$contractAsset0 = [decimal]2074 + [decimal]2870
$contractAssetRevenueRatio = $contractAsset0 / $revenue0

function DA([string]$s) { return @($s.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function PowD([decimal]$b,[int]$n) { $x=[decimal]1; if($n -gt 0){1..$n|ForEach-Object{$x*=$b}}; return $x }
function N([decimal]$x) { '{0:N2}' -f $x }

if (([decimal]10/[decimal]4) -ne [decimal]2.5) { throw 'Decimal arithmetic smoke test failed.' }
if ($r -ne [decimal]0.0927) { throw 'Rate check failed.' }

$commonInterest = DA '0.048,0.05,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525'
$configs = @(
 [pscustomobject]@{ID='O1';Name='Agentic Control';P=[decimal]0.23
  AG=DA '.10,.11,.11,.10,.09,.085,.08,.075,.072,.072';DG=DA '.20,.18,.17,.15,.13,.11,.095,.085,.080,.076';SG=DA '0,.01,.01,.01,.01,.01,.01,.01,.03,.03'
  AR=DA '650,950,1050,1150,1250,1350,1460,1580,1700,1820';AS=DA '5660,0,0,0,0,0,0,0,0,0'
  OM=DA '.21,.225,.24,.255,.27,.285,.295,.305,.315,.325';DP=DA '.082,.078,.073,.068,.063,.058,.054,.051,.048,.045';CP=DA '.015,.015,.015,.015,.015,.015,.015,.015,.015,.015';WP=DA '-.010,-.010,-.009,-.009,-.008,-.008,-.007,-.007,-.006,-.006';KP=DA '.065,.063,.061,.059,.057,.055,.053,.052,.051,.050';TR=DA '.23,.23,.23,.23,.23,.23,.23,.23,.23,.23';IR=$commonInterest
  TG=[decimal]0.05;TOM=[decimal]0.325;TDP=[decimal]0.045;TCP=[decimal]0.015;TWP=-[decimal]0.005;TOP=[decimal]0.055}
 [pscustomobject]@{ID='O2';Name='Workflow Incumbent';P=[decimal]0.45
  AG=DA '.07,.07,.06,.06,.05,.05,.045,.042,.04,.04';DG=DA '.12,.10,.09,.08,.07,.06,.05,.045,.04,.04';SG=DA '0,0,0,0,0,0,0,0,0,0'
  AR=DA '650,900,1000,1080,1160,1240,1320,1400,1470,1540';AS=DA '5660,0,0,0,0,0,0,0,0,0'
  OM=DA '.205,.215,.225,.235,.245,.250,.255,.260,.265,.270';DP=DA '.085,.081,.077,.073,.069,.065,.061,.057,.052,.048';CP=DA '.015,.015,.015,.015,.015,.015,.015,.015,.015,.015';WP=DA '-.008,-.008,-.008,-.007,-.007,-.006,-.006,-.005,-.005,-.005';KP=DA '.063,.062,.060,.058,.057,.056,.055,.053,.052,.050';TR=DA '.23,.23,.23,.23,.23,.23,.23,.23,.23,.23';IR=$commonInterest
  TG=[decimal]0.035;TOM=[decimal]0.270;TDP=[decimal]0.045;TCP=[decimal]0.015;TWP=-[decimal]0.004;TOP=[decimal]0.055}
 [pscustomobject]@{ID='O3';Name='Acquisition Treadmill';P=[decimal]0.18
  AG=DA '.04,.03,.025,.02,.02,.02,.02,.02,.02,.02';DG=DA '.06,.04,.03,.025,.02,.02,.02,.02,.02,.02';SG=DA '-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01,-.01'
  AR=DA '1200,3000,5500,8500,12000,16000,20500,25500,28500,31500';AS=DA '5660,6000,7000,8000,9000,10000,11000,12000,13000,14000'
  OM=DA '.190,.180,.180,.185,.190,.195,.200,.205,.210,.215';DP=DA '.090,.095,.098,.098,.095,.090,.085,.080,.075,.070';CP=DA '.015,.016,.016,.017,.017,.017,.018,.018,.018,.018';WP=DA '-.005,-.005,-.004,-.004,-.003,-.003,-.002,-.002,-.002,-.002';KP=DA '.065,.065,.065,.064,.064,.063,.062,.061,.060,.060';TR=DA '.23,.23,.23,.23,.23,.23,.23,.23,.23,.23';IR=DA '.048,.052,.055,.057,.058,.060,.060,.060,.060,.060'
  TG=[decimal]0.03;TOM=[decimal]0.215;TDP=[decimal]0.065;TCP=[decimal]0.018;TWP=-[decimal]0.002;TOP=[decimal]0.10225}
 [pscustomobject]@{ID='O4';Name='Platform Bypass';P=[decimal]0.12
  AG=DA '.01,0,-.02,-.03,-.04,-.05,-.05,-.04,-.03,-.02';DG=DA '.04,.03,.01,0,-.01,-.02,-.02,-.01,0,.01';SG=DA '-.02,-.02,-.03,-.04,-.05,-.05,-.05,-.04,-.03,-.02'
  AR=DA '800,900,800,700,600,500,400,300,200,100';AS=DA '5660,0,0,0,0,0,0,0,0,0'
  OM=DA '.180,.150,.110,.070,.060,.080,.100,.120,.130,.140';DP=DA '.085,.082,.078,.073,.068,.063,.058,.053,.048,.045';CP=DA '.015,.015,.014,.014,.013,.013,.013,.013,.013,.013';WP=DA '0,.005,.010,.020,.020,.015,.010,.008,.006,.005';KP=DA '.060,.058,.055,.052,.049,.046,.044,.042,.041,.040';TR=DA '.23,.23,.23,.23,.23,.23,.23,.23,.23,.23';IR=$commonInterest
  TG=[decimal]0.01;TOM=[decimal]0.14;TDP=[decimal]0.04;TCP=[decimal]0.015;TWP=[decimal]0.003;TOP=[decimal]0.03355}
)

function BuildOperating($c,[bool]$corrected,[decimal]$rate=$r,[bool]$sustainableTerminal=$false,[bool]$enforceO4Return=$false) {
 $apps=$apps0;$data=$data0;$services=$services0;$priorCore=$revenue0;$priorRevenue=$revenue0;$debt=$debt0
 $factor=[decimal]1;$pv=[decimal]0;$rows=@();$contractAsset=$contractAsset0;$ic=$investedCapital0
 for($i=0;$i -lt 10;$i++){
  $apps*=[decimal]1+$c.AG[$i];$data*=[decimal]1+$c.DG[$i];$services*=[decimal]1+$c.SG[$i]
  $core=$apps+$data+$services;$revenue=$core+$c.AR[$i];$op=$revenue*$c.OM[$i]
  $dnaPct=$c.DP[$i]
  if($sustainableTerminal -and $corrected -and $i -ge 5){
    if($c.ID -eq 'O3'){$targetDnaPct=$c.CP[$i]+[decimal]0.40*$c.AS[$i]/$revenue}else{$targetDnaPct=$c.TCP}
    $fadeWeight=[decimal]($i-4)/[decimal]5
    $dnaPct=$c.DP[4]+$fadeWeight*($targetDnaPct-$c.DP[4])
  }
  $dna=$revenue*$dnaPct;$capex=$revenue*$c.CP[$i];$wc=$revenue*$c.WP[$i]
  $grossContract=$revenue*$c.KP[$i]
  if($corrected){$netContract=$contractAssetRevenueRatio*($revenue-$priorRevenue);$contractAmort=$grossContract-$netContract;$other=$netContract+$c.AS[$i]}
  else{$netContract=$grossContract;$contractAmort=[decimal]0;$other=$grossContract+$c.AS[$i]}
  $openingDebt=$debt;$interest=$openingDebt*$c.IR[$i];$pretax=$op-$interest;$tax=if($pretax -gt 0){$pretax*$c.TR[$i]}else{[decimal]0};$ni=$pretax-$tax
  $netInvestment=$capex-$dna+$wc+$other;$borrow=$L*$netInvestment;$fcfe=$ni+$dna-$capex-$wc-$other+$borrow
  $debt+=$borrow;$ic+=$netInvestment;$contractAsset+=$netContract
  $factor*=[decimal]1+$rate;$pvCash=$fcfe/$factor;$pv+=$pvCash
  $organicGrowth=$core/$priorCore-[decimal]1;$reportedGrowth=$revenue/$priorRevenue-[decimal]1
  $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;Core=$core;Apps=$apps;Data=$data;Acquired=$c.AR[$i];OrganicGrowth=$organicGrowth;ReportedGrowth=$reportedGrowth;OpMargin=$c.OM[$i];NI=$ni;DandA=$dna;Capex=$capex;WC=$wc;GrossContract=$grossContract;ContractAmort=$contractAmort;NetContract=$netContract;AcqSpend=$c.AS[$i];Other=$other;Borrow=$borrow;FCFE=$fcfe;PV=$pvCash;Debt=$debt;IC=$ic;ContractAsset=$contractAsset;NOPAT=$op*([decimal]1-$c.TR[$i])}
  $priorCore=$core;$priorRevenue=$revenue
 }
 $p10=$rows[9];$terminalRevenue=$p10.Revenue*([decimal]1+$c.TG);$top=$terminalRevenue*$c.TOM;$tdna=$terminalRevenue*$c.TDP;$tcapex=$terminalRevenue*$c.TCP;$twc=$terminalRevenue*$c.TWP
 if($corrected){
   $tNetContract=$contractAssetRevenueRatio*($terminalRevenue-$p10.Revenue)
   $nonContractPct=$c.TOP-$c.KP[9];if($nonContractPct -lt 0){$nonContractPct=[decimal]0}
   $terminalNonContract=$terminalRevenue*$nonContractPct
   $tother=$tNetContract+$terminalNonContract
 }else{$tNetContract=$terminalRevenue*$c.KP[9];$tother=$terminalRevenue*$c.TOP}
 if($sustainableTerminal -and $corrected){
   if($c.ID -eq 'O3'){$tdna=$tcapex+[decimal]0.40*$terminalNonContract}else{$tdna=$tcapex}
 }
 if($enforceO4Return -and $sustainableTerminal -and $corrected -and $c.ID -eq 'O4'){
   $terminalNOPATForRule=$top*([decimal]1-$c.TR[9])
   $requiredNetInvestment=$c.TG/$r*$terminalNOPATForRule
   $preRuleNetInvestment=$tcapex-$tdna+$twc+$tother
   if($preRuleNetInvestment -lt $requiredNetInvestment){$tother += $requiredNetInvestment-$preRuleNetInvestment}
 }
 $tinterest=$p10.Debt*$c.IR[9];$tpretax=$top-$tinterest;$ttax=if($tpretax -gt 0){$tpretax*$c.TR[9]}else{[decimal]0};$tni=$tpretax-$ttax
 $tnet=$tcapex-$tdna+$twc+$tother;$tborrow=$L*$tnet;$tfcfe=$tni+$tdna-$tcapex-$twc-$tother+$tborrow
 $tv=$tfcfe/($rate-$c.TG);$pvtv=$tv/$factor;$equity=$pv+$pvtv+$excessAssets;$perShare=$equity/$shares
 $tnopat=$top*([decimal]1-$c.TR[9]);$reinvestRate=$tnet/$tnopat;$incrementalReturn=($tnopat-$p10.NOPAT)/$tnet
 return [pscustomobject]@{ID=$c.ID;Name=$c.Name;P=$c.P;Rows=$rows;PVExplicit=$pv;PVTerminal=$pvtv;Equity=$equity;PerShare=$perShare;TerminalRevenue=$terminalRevenue;TerminalDandA=$tdna;TerminalOther=$tother;TerminalNetInvestment=$tnet;TerminalBorrow=$tborrow;TerminalFCFE=$tfcfe;TerminalReinvestmentRate=$reinvestRate;TerminalIncrementalReturn=$incrementalReturn}
}

function BuildDistress([string]$id,[bool]$corrected,[decimal]$rate=$r){
 if($id -eq 'O5'){$p=[decimal]0.015;$revenues=DA '46300,43000,38000';$margins=DA '.12,.05,-.05';$dnaP=DA '.09,.09,.08';$capexP=DA '.01,.01,.005';$wcP=DA '.02,.03,.04';$otherP=DA '.055,.05,.03';$acq=DA '5660,0,0';$event=3;$wind=[decimal]0}
 else{$p=[decimal]0.005;$revenues=DA '20000';$margins=DA '-.10';$dnaP=DA '.04';$capexP=DA '0';$wcP=DA '.05';$otherP=DA '0';$acq=DA '0';$event=1;$wind=[decimal]-5000}
 $factor=[decimal]1;$pv=[decimal]0;$debt=$debt0;$priorRevenue=$revenue0;$rows=@()
 for($i=0;$i -lt $event;$i++){
  $revenue=$revenues[$i];$op=$revenue*$margins[$i];$dna=$revenue*$dnaP[$i];$capex=$revenue*$capexP[$i];$wc=$revenue*$wcP[$i];$gross=$revenue*$otherP[$i]
  if($corrected){$netContract=$contractAssetRevenueRatio*($revenue-$priorRevenue);$other=$netContract+$acq[$i]}else{$netContract=$gross;$other=$gross+$acq[$i]}
  $interest=$debt*[decimal]0.06;$pretax=$op-$interest;$tax=if($pretax -gt 0){$pretax*[decimal]0.23}else{[decimal]0};$ni=$pretax-$tax
  $netInv=$capex-$dna+$wc+$other;$borrow=if(($i+1 -lt $event)){$L*$netInv}else{[decimal]0};$fcfe=$ni+$dna-$capex-$wc-$other+$borrow;if($i+1 -eq $event){$fcfe+=$wind}
  $debt+=$borrow;$factor*=[decimal]1+$rate;$pvCash=$fcfe/$factor;$pv+=$pvCash;$rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;NI=$ni;DandA=$dna;Capex=$capex;WC=$wc;Other=$other;Borrow=$borrow;FCFE=$fcfe;PV=$pvCash};$priorRevenue=$revenue
 }
 $unfloored=$pv/$shares;$reported=if($unfloored -lt 0){[decimal]0}else{$unfloored};return [pscustomobject]@{ID=$id;P=$p;Rows=$rows;PVExplicit=$pv;Unfloored=$unfloored;PerShare=$reported}
}

function PreFadeOriginal($m,$c){
 $pv=[decimal]0;$factor=[decimal]1
 for($i=0;$i -lt 5;$i++){$factor*=[decimal]1+$r;$pv+=$m.Rows[$i].FCFE/$factor}
 $p5=$m.Rows[4];$revenue=$p5.Revenue;$debt=$p5.Debt;$growth=$p5.ReportedGrowth;$opMargin=$p5.OpMargin;$dnaPct=$p5.DandA/$p5.Revenue;$capexPct=$p5.Capex/$p5.Revenue;$wcPct=$p5.WC/$p5.Revenue;$otherPct=$p5.Other/$p5.Revenue
 for($period=6;$period -le 10;$period++){
  $revenue*=[decimal]1+$growth;$op=$revenue*$opMargin;$dna=$revenue*$dnaPct;$capex=$revenue*$capexPct;$wc=$revenue*$wcPct;$other=$revenue*$otherPct;$interest=$debt*$c.IR[$period-1];$pretax=$op-$interest;$tax=if($pretax -gt 0){$pretax*$c.TR[4]}else{[decimal]0};$ni=$pretax-$tax;$netInv=$capex-$dna+$wc+$other;$borrow=$L*$netInv;$fcfe=$ni+$dna-$capex-$wc-$other+$borrow;$debt+=$borrow;$factor*=[decimal]1+$r;$pv+=$fcfe/$factor
 }
 $revenue*=[decimal]1+$c.TG;$op=$revenue*$opMargin;$dna=$revenue*$dnaPct;$capex=$revenue*$capexPct;$wc=$revenue*$wcPct;$other=$revenue*$otherPct;$interest=$debt*$c.IR[9];$pretax=$op-$interest;$tax=if($pretax -gt 0){$pretax*$c.TR[4]}else{[decimal]0};$ni=$pretax-$tax;$netInv=$capex-$dna+$wc+$other;$borrow=$L*$netInv;$fcfe=$ni+$dna-$capex-$wc-$other+$borrow;$tv=$fcfe/($r-$c.TG)
 return ($pv+$tv/$factor+$excessAssets)/$shares
}

$original=@{};$contractCorrected=@{};$terminalCorrected=@{};$corrected=@{}
foreach($c in $configs){$original[$c.ID]=BuildOperating $c $false;$contractCorrected[$c.ID]=BuildOperating $c $true;$terminalCorrected[$c.ID]=BuildOperating $c $true $r $true $false;$corrected[$c.ID]=BuildOperating $c $true $r $true $true}
foreach($id in @('O5','O6')){$original[$id]=BuildDistress $id $false;$corrected[$id]=BuildDistress $id $true}

$probabilitySum=[decimal]0;$weightedOriginal=[decimal]0;$weightedCorrected=[decimal]0
foreach($c in $configs){$probabilitySum+=$c.P;$weightedOriginal+=$c.P*$original[$c.ID].PerShare;$weightedCorrected+=$c.P*$corrected[$c.ID].PerShare}
$probabilitySum += [decimal]0.015+[decimal]0.005
$weightedOriginal += [decimal]0.015*$original['O5'].PerShare+[decimal]0.005*$original['O6'].PerShare
$weightedCorrected += [decimal]0.015*$corrected['O5'].PerShare+[decimal]0.005*$corrected['O6'].PerShare
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9){throw 'Probability total failed.'}

# Baseline correction: filed TTM amounts.
$ttmRevenue=[decimal]41525+[decimal]22478-[decimal]20065
$ttmNI=[decimal]7457+[decimal]5633-[decimal]3428
$ttmDandA=[decimal]3631+[decimal]1951-[decimal]1660
$ttmCapex=[decimal]594+[decimal]316-[decimal]314
$ttmWC=[decimal]-3562
$ttmGrossContract=[decimal]2811+[decimal]1057-[decimal]771
$ttmContractAmort=[decimal]2197+[decimal]1173-[decimal]1089
$ttmOriginal=$ttmNI+$ttmDandA-$ttmCapex-$ttmWC-$ttmGrossContract
$ttmCorrected=$ttmOriginal+$ttmContractAmort

"SMOKE decimal=2.5 rate=$r probability_sum=$probabilitySum"
"BASELINE revenue=$ttmRevenue NI=$ttmNI DandA=$ttmDandA capex=$ttmCapex WC=$ttmWC gross_contract=$ttmGrossContract contract_amort=$ttmContractAmort original_owner_cash=$ttmOriginal corrected_owner_cash=$ttmCorrected"
"CONTRACT_ASSET opening=$contractAsset0 run_rate_revenue=$revenue0 ratio=$contractAssetRevenueRatio"
foreach($id in @('O1','O2','O3','O4','O5','O6')){
 $o=$original[$id];$c=$corrected[$id];"VALUE $id original=$(N $o.PerShare) corrected=$(N $c.PerShare) effect=$(N ($c.PerShare-$o.PerShare))"
 if($id -in @('O1','O2','O3','O4')){"DETAIL $id contract_only=$(N $contractCorrected[$id].PerShare) terminal_dna=$(N $c.TerminalDandA) pv_explicit=$(N $c.PVExplicit) pv_terminal=$(N $c.PVTerminal) equity=$(N $c.Equity) terminal_revenue=$(N $c.TerminalRevenue) terminal_other=$(N $c.TerminalOther) terminal_net_investment=$(N $c.TerminalNetInvestment) terminal_borrow=$(N $c.TerminalBorrow) terminal_fcfe=$(N $c.TerminalFCFE) reinvestment_rate=$(N ($c.TerminalReinvestmentRate*100))pct incremental_RONIC=$(N ($c.TerminalIncrementalReturn*100))pct"}
 else{"DETAIL $id original_unfloored=$(N $o.Unfloored) corrected_unfloored=$(N $c.Unfloored) corrected_pv=$(N $c.PVExplicit)"}
}
"WEIGHTED original=$(N $weightedOriginal) corrected=$(N $weightedCorrected) effect=$(N ($weightedCorrected-$weightedOriginal))"
$weightedContract=[decimal]0;$weightedTerminal=[decimal]0
foreach($c in $configs){$weightedContract+=$c.P*$contractCorrected[$c.ID].PerShare;$weightedTerminal+=$c.P*$terminalCorrected[$c.ID].PerShare}
"SEQUENTIAL R1_contract_effect_weighted=$(N ($weightedContract-$weightedOriginal)) R3_terminal_DandA_effect_weighted=$(N ($weightedTerminal-$weightedContract)) R4_O4_moat_effect_weighted=$(N ($weightedCorrected-$weightedTerminal))"
foreach($c in $configs){"SEQUENTIAL $($c.ID) R1=$(N ($contractCorrected[$c.ID].PerShare-$original[$c.ID].PerShare)) R3=$(N ($terminalCorrected[$c.ID].PerShare-$contractCorrected[$c.ID].PerShare)) R4=$(N ($corrected[$c.ID].PerShare-$terminalCorrected[$c.ID].PerShare)) prefade_original=$(N (PreFadeOriginal $original[$c.ID] $c))"}

$weightedEquity=[decimal]0
foreach($c in $configs){$weightedEquity+=$c.P*$corrected[$c.ID].Equity}
foreach($id in @('O1','O2','O3','O4')){$shareEffect=$corrected[$id].Equity/([decimal]790.6)-$corrected[$id].Equity/$shares;"SHARE_SENSITIVITY $id effect_per_plus_1m_shares=$(N $shareEffect)"}
$weightedShareEffect=$weightedEquity/[decimal]790.6-$weightedEquity/$shares
"SHARE_SENSITIVITY weighted_effect_per_plus_1m_shares=$(N $weightedShareEffect)"

$o1=$corrected['O1'];$organicGrowthAmount=$o1.Rows[9].Core-$revenue0;$dataGrowthAmount=$o1.Rows[9].Data-$data0;$dataShare=$dataGrowthAmount/$organicGrowthAmount
"O1_PARTITION modeled_data_growth_rate=$(N (($o1.Rows[9].Data/$data0-[decimal]1)*100))pct actual_data_share_of_organic_growth=$(N ($dataShare*100))pct shortfall_to_50=$(N (([decimal]0.5*$organicGrowthAmount)-$dataGrowthAmount))"

foreach($id in @('O1','O2','O3','O4')){
 $m=$corrected[$id];$priorIC=$investedCapital0;$maxError=[decimal]0
 foreach($row in $m.Rows){$expected=$priorIC+$row.Capex-$row.DandA+$row.WC+$row.Other;$err=[math]::Abs([double]($expected-$row.IC));if([decimal]$err -gt $maxError){$maxError=[decimal]$err};$priorIC=$row.IC}
 "BALANCE_CHECK $id max_error=$(N $maxError)"
}
