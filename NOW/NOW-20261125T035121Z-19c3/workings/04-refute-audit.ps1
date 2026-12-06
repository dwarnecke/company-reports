# Independent refutation-stage audit of ServiceNow valuation as of 2026-11-24.
# Monetary units are USD millions except per-share values. Financial arithmetic
# uses System.Decimal and discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$x) { [decimal[]]$r=@(); foreach($v in $x){$r+=(D $v)}; $r }
function Lin([decimal]$s,[decimal]$e) { [decimal[]]$r=@(); [decimal]$d=($e-$s)/(D '9'); for($i=0;$i-lt 10;$i++){$r+=($s+[decimal]$i*$d)}; $r }
function P([decimal]$x) { '{0:N2}%' -f [decimal]::Round($x*(D '100'),2) }
function N([decimal]$x) { '{0:N2}' -f [decimal]::Round($x,2) }

# Reported and market inputs.
[decimal]$Treasury=D '0.0491'; [decimal]$ERP=D '0.0441'; [decimal]$r=$Treasury+$ERP
[decimal]$baseDiscountRate=$r
[decimal]$g=D '0.0375'; [decimal]$tax=D '0.24'; [decimal]$shares=D '1043.011'
[decimal]$debt0=D '7524'; [decimal]$equity=D '13096'; [decimal]$nonOperatingAssets=D '9011'
[decimal]$investedCapital0=$debt0+$equity-$nonOperatingAssets
[decimal]$L=$debt0/$investedCapital0
[decimal]$minimumCash=((D '15431')-(D '1493')-(D '1267'))/(D '12')
[decimal]$excessAssets=$nonOperatingAssets-$minimumCash
[decimal]$debtRate=((D '1500')*(D '0.0153')+(D '750')*(D '0.0468')+(D '600')*(D '0.05')+(D '650')*(D '0.0536')+(D '1250')*(D '0.0568')+(D '750')*(D '0.0657')+(D '2100')*(D '0.0405'))/(D '7600')

# Baseline and true TTM average-capital ROIC check.
[decimal]$ttmRevenue=(D '13278')+(D '11863')-(D '9710')
[decimal]$ttmOperatingIncome=(D '1824')+(D '1050')-(D '1381')
[decimal]$ttmNetIncome=(D '1748')+(D '1044')-(D '1347')
[decimal]$ttmDA=(D '738')+(D '1055')-(D '526')
[decimal]$ttmCapex=(D '868')+(D '346')-(D '630')
[decimal]$ttmSBC=(D '1955')+(D '1846')-(D '1461')
[decimal]$ttmWC=(D '428')
[decimal]$sep25IC=(D '1491')+(D '11301')-(D '2725')-(D '2686')-(D '4266')-(D '1508')
[decimal]$ttmNOPAT=$ttmOperatingIncome*((D '1')-$tax)
[decimal]$trueAverageROIC=$ttmNOPAT/(($sep25IC+$investedCapital0)/(D '2'))

# Normalized annual working-capital investment: equal-weighted FY2023-FY2025
# investment as a share of revenue. This replaces unsupported balance-sheet-ratio
# cash releases in the corrected model.
[decimal]$normalizedWCRate=(((D '101')/(D '8971'))+((D '65')/(D '10984'))+((D '-29')/(D '13278')))/(D '3')

[decimal]$fy26Sub=(D '11536')+(D '4250'); [decimal]$fy26Svc=(D '327')+(D '120')
[decimal]$exitSub=(D '4250')*(D '4'); [decimal]$exitSvc=(D '120')*(D '4')
[decimal]$stub26=(D '37')/(D '365'); [decimal]$stub27=(D '328')/(D '365')
[decimal[]]$depShare=A @('0.45','0.48','0.52','0.56','0.60','0.65','0.70','0.75','0.80','0.80')

$cases=@(
 [pscustomobject]@{ID='W1';Name='Control-layer winner';Prob=D '0.30';FY27Sub=D '0.20';FY27Svc=D '0.12';
  SubG=A @('0','0.19','0.18','0.16','0.14','0.12','0.10','0.08','0.06','0.05');SvcG=A @('0','0.12','0.10','0.08','0.06','0.05','0.04','0.04','0.04','0.04');
  SubGM=A @('0.765','0.780','0.795','0.805','0.815','0.822','0.828','0.832','0.835','0.835');SvcGM=A @('-0.30','-0.20','-0.10','-0.02','0.03','0.06','0.08','0.10','0.10','0.10');
  OpEx=A @('0.568','0.556','0.542','0.527','0.512','0.503','0.495','0.486','0.480','0.475');
  DA=A @('0.085','0.080','0.075','0.070','0.065','0.060','0.055','0.050','0.045','0.042');Capex=A @('0.045','0.045','0.043','0.041','0.039','0.037','0.036','0.035','0.035','0.035');Other=A @('0.030','0.030','0.025','0.020','0.018','0.015','0.012','0.010','0.010','0.010');Special=A @('0','0','0','0','0','0','0','0','0','0');
  AR=Lin (D '0.144') (D '0.135');DC=Lin (D '0.114') (D '0.100');Pre=Lin (D '0.0675') (D '0.055');AP=Lin (D '0.015') (D '0.014');Acc=Lin (D '0.114') (D '0.095');DR=Lin (D '0.501') (D '0.470');R=D '0.18';PF=4},
 [pscustomobject]@{ID='W2';Name='Embedded incumbent';Prob=D '0.45';FY27Sub=D '0.17';FY27Svc=D '0.08';
  SubG=A @('0','0.15','0.13','0.11','0.09','0.08','0.065','0.055','0.045','0.038');SvcG=A @('0','0.08','0.07','0.06','0.05','0.04','0.035','0.035','0.035','0.035');
  SubGM=A @('0.760','0.770','0.780','0.790','0.798','0.805','0.810','0.812','0.815','0.815');SvcGM=A @('-0.35','-0.25','-0.15','-0.05','0.00','0.03','0.05','0.05','0.05','0.05');
  OpEx=A @('0.585','0.578','0.569','0.560','0.552','0.543','0.537','0.528','0.520','0.520');
  DA=A @('0.085','0.080','0.074','0.068','0.062','0.057','0.052','0.048','0.044','0.042');Capex=A @('0.040','0.040','0.039','0.038','0.037','0.036','0.035','0.035','0.035','0.035');Other=A @('0.015','0.015','0.014','0.013','0.012','0.011','0.010','0.010','0.010','0.010');Special=A @('0','0','0','0','0','0','0','0','0','0');
  AR=Lin (D '0.144') (D '0.140');DC=Lin (D '0.114') (D '0.100');Pre=Lin (D '0.0675') (D '0.055');AP=Lin (D '0.015') (D '0.014');Acc=Lin (D '0.114') (D '0.095');DR=Lin (D '0.501') (D '0.450');R=D '0.14';PF=4},
 [pscustomobject]@{ID='W3';Name='Bundled bypass';Prob=D '0.15';FY27Sub=D '0.10';FY27Svc=D '0.00';
  SubG=A @('0','0.05','0.01','-0.03','-0.02','0.00','0.01','0.02','0.025','0.030');SvcG=A @('0','0.00','-0.02','-0.05','-0.03','0.00','0.01','0.02','0.025','0.030');
  SubGM=A @('0.740','0.740','0.730','0.710','0.700','0.700','0.710','0.720','0.730','0.735');SvcGM=A @('-0.50','-0.50','-0.55','-0.60','-0.60','-0.50','-0.40','-0.30','-0.20','-0.20');
  OpEx=A @('0.625','0.635','0.648','0.670','0.680','0.670','0.648','0.630','0.602','0.585');
  DA=A @('0.085','0.085','0.080','0.075','0.070','0.060','0.050','0.045','0.040','0.038');Capex=A @('0.035','0.035','0.033','0.030','0.028','0.027','0.027','0.028','0.029','0.030');Other=A @('0.005','0.005','0','0','0','0','0','0','0','0');Special=A @('0','0','0','0','0','0','0','0','0','0');
  AR=Lin (D '0.145') (D '0.170');DC=Lin (D '0.110') (D '0.080');Pre=Lin (D '0.067') (D '0.050');AP=Lin (D '0.015') (D '0.013');Acc=Lin (D '0.110') (D '0.090');DR=Lin (D '0.485') (D '0.350');R=$r;PF=4},
 [pscustomobject]@{ID='W4';Name='Public-trust break';Prob=D '0.07';FY27Sub=D '0.04';FY27Svc=D '-0.10';
  SubG=A @('0','-0.03','0.02','0.06','0.08','0.08','0.07','0.06','0.05','0.04');SvcG=A @('0','-0.05','0.00','0.03','0.05','0.05','0.05','0.04','0.04','0.035');
  SubGM=A @('0.720','0.700','0.710','0.730','0.750','0.760','0.770','0.780','0.785','0.790');SvcGM=A @('-0.60','-0.70','-0.60','-0.50','-0.30','-0.15','-0.05','0.00','0.00','0.00');
  OpEx=A @('0.690','0.730','0.700','0.660','0.625','0.595','0.578','0.560','0.544','0.538');
  DA=A @('0.085','0.085','0.080','0.074','0.068','0.062','0.057','0.052','0.047','0.044');Capex=A @('0.040','0.040','0.038','0.037','0.036','0.035','0.035','0.035','0.035','0.035');Other=A @('0.010','0.010','0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005');Special=A @('1000','500','0','0','0','0','0','0','0','0');
  AR=Lin (D '0.150') (D '0.160');DC=Lin (D '0.105') (D '0.090');Pre=Lin (D '0.067') (D '0.052');AP=Lin (D '0.015') (D '0.014');Acc=Lin (D '0.115') (D '0.100');DR=Lin (D '0.470') (D '0.420');R=D '0.14';PF=4}
)

# Period-10 invested capital printed by the model's operating balance sheets.
# Comparing these values with opening capital plus cumulative forecast net
# investment tests whether those balance sheets roll through owner cash flow.
$modeledP10IC=@{
 'W1'=D '2317.951013272659726089593521'
 'W2'=D '5124.847497525070332499690768'
 'W3'=D '8284.546637704684435962108481'
 'W4'=D '6997.191884170884758378208095'
}

function RunCase($c,[decimal]$rate,[bool]$borrow,[bool]$prefade,[bool]$normalizeWC,[bool]$capDA) {
 [decimal[]]$sub=@();[decimal[]]$svc=@();[decimal[]]$rev=@();[decimal[]]$margin=@();[decimal[]]$ni=@();[decimal[]]$da=@();[decimal[]]$capex=@();[decimal[]]$wc=@();[decimal[]]$other=@();[decimal[]]$netInv=@();[decimal[]]$netBorrow=@();[decimal[]]$ocf=@();[decimal[]]$debt=@();[decimal[]]$ic=@();[decimal[]]$intangibleBalance=@();[decimal[]]$terminalCheck=@()
 [decimal]$fy27s=$fy26Sub*((D '1')+$c.FY27Sub);[decimal]$fy27v=$fy26Svc*((D '1')+$c.FY27Svc)
 $sub+=($exitSub*$stub26+$fy27s*$stub27);$svc+=($exitSvc*$stub26+$fy27v*$stub27)
 for($i=1;$i-lt 10;$i++){$sub+=($sub[$i-1]*((D '1')+$c.SubG[$i]));$svc+=($svc[$i-1]*((D '1')+$c.SvcG[$i]))}
 for($i=0;$i-lt 10;$i++){$rev+=($sub[$i]+$svc[$i])}
 [decimal]$openingDebt=$debt0;[decimal]$priorNWC=(D '2222')+(D '1764')+(D '1042')-(D '231')-(D '1760')-(D '7733');[decimal]$intang=D '3594';[decimal]$runningIC=$investedCapital0
 [decimal]$pvExplicit=0;[decimal]$df=1;[decimal]$step=(D '1')/((D '1')+$rate)
 for($i=0;$i-lt 10;$i++){
   [int]$j=$i;if($prefade -and $i -gt $c.PF){$j=$c.PF}
   [decimal]$gp=$sub[$i]*$c.SubGM[$j]+$svc[$i]*$c.SvcGM[$j]
   [decimal]$ebit=$gp-$rev[$i]*$c.OpEx[$j];$margin+=($ebit/$rev[$i])
   [decimal]$targetDA=$rev[$i]*$c.DA[$j];[decimal]$thisOther=$rev[$i]*$c.Other[$i]
   [decimal]$thisDA=$targetDA
   if($capDA){
     [decimal]$dep=$targetDA*$depShare[$j];[decimal]$targetAmort=$targetDA-$dep;[decimal]$available=$intang+(D '0.25')*$thisOther;[decimal]$amort=$targetAmort;if($amort -gt $available){$amort=$available};$thisDA=$dep+$amort;$intang=$available-$amort
   } else {
     [decimal]$amort=$targetDA*((D '1')-$depShare[$j]);$intang=$intang+(D '0.25')*$thisOther-$amort;if($intang-lt 0){$intang=0}
   }
   [decimal]$thisCapex=$rev[$i]*$c.Capex[$j]
   [decimal]$thisWC=0
   if($normalizeWC){$thisWC=$rev[$i]*$normalizedWCRate}
   else {[decimal]$nwc=$rev[$i]*($c.AR[$j]+$c.DC[$j]+$c.Pre[$j]-$c.AP[$j]-$c.Acc[$j]-$c.DR[$j]);$thisWC=$nwc-$priorNWC;$priorNWC=$nwc}
   [decimal]$interest=$openingDebt*$debtRate;[decimal]$taxable=$ebit-$interest;[decimal]$thisTax=0;if($taxable-gt 0){$thisTax=$taxable*$tax}
   [decimal]$thisNI=$ebit-$interest-$c.Special[$i]-$thisTax
   [decimal]$thisNetInv=$thisCapex-$thisDA+$thisWC+$thisOther;[decimal]$thisBorrow=0;if($borrow){$thisBorrow=$L*$thisNetInv};if(($openingDebt+$thisBorrow)-lt 0){$thisBorrow=-$openingDebt}
   [decimal]$endDebt=$openingDebt+$thisBorrow;[decimal]$thisOCF=$thisNI-$thisNetInv+$thisBorrow
   $runningIC+=$thisNetInv
   $ni+=$thisNI;$da+=$thisDA;$capex+=$thisCapex;$wc+=$thisWC;$other+=$thisOther;$netInv+=$thisNetInv;$netBorrow+=$thisBorrow;$ocf+=$thisOCF;$debt+=$endDebt;$ic+=$runningIC;$intangibleBalance+=$intang
   $df*=$step;$pvExplicit+=$thisOCF*$df;$openingDebt=$endDebt
 }
 [decimal]$returnOnCapital=$c.R
 if($c.ID-eq'W3'){$returnOnCapital=$rate}
 elseif($rate-ne$baseDiscountRate){$returnOnCapital=$c.R+($rate-$baseDiscountRate)}
 [decimal]$rev11=$rev[9]*((D '1')+$g);[decimal]$ebit11=$rev11*$margin[9];[decimal]$nopat11=$ebit11*((D '1')-$tax);[decimal]$interest11=$debt[9]*$debtRate;[decimal]$tax11=0;if(($ebit11-$interest11)-gt 0){$tax11=($ebit11-$interest11)*$tax};[decimal]$ni11=$ebit11-$interest11-$tax11
 [decimal]$netInv11=($g/$returnOnCapital)*$nopat11;[decimal]$borrow11=0;if($borrow){$borrow11=$L*$netInv11};[decimal]$ocf11=$ni11-$netInv11+$borrow11;[decimal]$tv=$ocf11/($rate-$g);[decimal]$pvTv=$tv*$df;[decimal]$eq=$pvExplicit+$pvTv+$excessAssets;if($eq-lt 0){$eq=0}
 return [pscustomobject]@{ID=$c.ID;Value=$eq/$shares;EquityValue=$eq;PVExplicit=$pvExplicit;PVTerminal=$pvTv;Revenue=$rev;Margin=$margin;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInv;NetBorrowing=$netBorrow;OCF=$ocf;Debt=$debt;InvestedCapital=$ic;IntangibleBalance=$intangibleBalance;R=$returnOnCapital;NOPAT11=$nopat11;NI11=$ni11;NetInvestment11=$netInv11;OwnerCF11=$ocf11;TerminalFormulaCheck=$netInv11-(($g/$returnOnCapital)*$nopat11);TV=$tv}
}

# Small repeated-multiplication check.
[decimal]$known=1;[decimal]$knownStep=(D '1')/(D '1.10');$known*=$knownStep;$known*=$knownStep
Write-Output ('KNOWN {0:N8}' -f [decimal]::Round($known,8))
Write-Output ('BASELINE rev={0}; opinc={1}; netinc={2}; DA={3}; capex={4}; WC={5}; SBC={6}; Sep25IC={7}; Sep26IC={8}; true_avg_ROIC={9}' -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDA,$ttmCapex,$ttmWC,$ttmSBC,$sep25IC,$investedCapital0,(P $trueAverageROIC))
Write-Output ('MARKET r={0}; probability_sum={1}; normalized_WC_rate={2}' -f (P $r),(P (($cases|ForEach-Object{$_.Prob}|Measure-Object -Sum).Sum+(D '0.03'))),(P $normalizedWCRate))

$original=@{};$afterWC=@{};$corrected=@{};$sens=@{}
[decimal]$weightedOriginal=0;[decimal]$weightedAfterWC=0;[decimal]$weightedCorrected=0
foreach($c in $cases){
 $o=RunCase $c $r $true $false $false $false
 $w=RunCase $c $r $true $false $true $false
 $x=RunCase $c $r $true $false $true $true
 $original[$c.ID]=$o;$afterWC[$c.ID]=$w;$corrected[$c.ID]=$x
 $minus=RunCase $c ($r-(D '0.01')) $true $false $true $true
 $plus=RunCase $c ($r+(D '0.01')) $true $false $true $true
 $nob=RunCase $c $r $false $false $true $true
 $pf=RunCase $c $r $true $true $true $true
 $sens[$c.ID]=[pscustomobject]@{Minus=$minus.Value;Plus=$plus.Value;NoBorrow=$nob.Value;PreFade=$pf.Value}
 $weightedOriginal+=$c.Prob*$o.Value;$weightedAfterWC+=$c.Prob*$w.Value;$weightedCorrected+=$c.Prob*$x.Value
 [decimal]$sumInv=0;foreach($v in $x.NetInvestment){$sumInv+=$v};[decimal]$rollCheck=$x.InvestedCapital[9]-$investedCapital0-$sumInv
 [decimal]$sumOriginalInv=0;foreach($v in $o.NetInvestment){$sumOriginalInv+=$v}
 [decimal]$sourceRollGap=$modeledP10IC[$c.ID]-$investedCapital0-$sumOriginalInv
 [int]$firstZero=0;for($i=0;$i-lt 10;$i++){if($o.IntangibleBalance[$i]-eq 0 -and $firstZero-eq 0){$firstZero=$i+1}}
 Write-Output ('CASE {0} original={1}; after_WC={2}; corrected={3}; WC_diff={4}; DA_diff={5}; P1rev={6}; terminal_check={7}; source_BS_roll_gap={8}; corrected_roll_check={9}; original_intangibles_zero_P={10}; sens={11}/{12}/{13}/{14}' -f $c.ID,(N $o.Value),(N $w.Value),(N $x.Value),(N ($w.Value-$o.Value)),(N ($x.Value-$w.Value)),(N $x.Revenue[0]),$x.TerminalFormulaCheck,(N $sourceRollGap),$rollCheck,$firstZero,(N $minus.Value),(N $plus.Value),(N $nob.Value),(N $pf.Value))
 Write-Output ('DCF {0} pv_explicit={1}; pv_terminal={2}; excess_assets={3}; equity={4}; P11_NOPAT={5}; P11_NI={6}; P11_net_investment={7}; P11_owner_CF={8}; R={9}' -f $c.ID,(N $x.PVExplicit),(N $x.PVTerminal),(N $excessAssets),(N $x.EquityValue),(N $x.NOPAT11),(N $x.NI11),(N $x.NetInvestment11),(N $x.OwnerCF11),(P $x.R))
}
Write-Output ('WEIGHTED original={0}; after_WC={1}; corrected={2}; WC_diff={3}; DA_diff={4}; total_diff={5}' -f (N $weightedOriginal),(N $weightedAfterWC),(N $weightedCorrected),(N ($weightedAfterWC-$weightedOriginal)),(N ($weightedCorrected-$weightedAfterWC)),(N ($weightedCorrected-$weightedOriginal)))
