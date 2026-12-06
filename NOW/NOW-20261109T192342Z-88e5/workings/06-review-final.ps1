$ErrorActionPreference='Stop'

# Stage 06 independent review of the final ServiceNow outcome model.
# USD millions except per-share values; probabilities and rates are decimals.
function D([string]$x){[decimal]$x}
function A([string[]]$xs){$v=@();foreach($x in $xs){$v+=D $x};$v}
function N([decimal]$x){'{0:N6}' -f $x}

$decimalTest=(D '7')/(D '8')
Write-Output "Decimal test 7/8=$decimalTest"

# Constants and source inputs.
$valuationDate=[datetime]'2026-11-09'
$r=(D '0.0486')+(D '0.0420')
$shares=D '1045.986';$excessAssets=D '7511';$openingDebt=D '7524';$equity=D '13096'
$openingIc=$equity+$openingDebt-$excessAssets;$L=$openingDebt/$openingIc
$openingNwc=D '-4339';$openingLong=$openingIc-$openingNwc
$debtRates=A @('0.042','0.043','0.044','0.046','0.047','0.048','0.049','0.050','0.051','0.051')
$ttmRevenue=(D '13278')+(D '11863')-(D '9710')
$priorComparable=(D '3466')*((D '52')/(D '92'))+(D '11536')+(D '4250')*((D '40')/(D '92'))
$operatingCashInterest=(D '1500')*(((D '69')*(D '4'))/(D '6961'))

$cfg=@(
 [pscustomobject]@{ID='O1';Name='AI Orchestrator';P=D '0.29';g=D '0.03';Q=A @('4600','4750','4950','5150');SG=A @('0.19','0.18','0.175','0.17','0.16','0.13','0.11','0.09','0.07','0.05');Svc=A @('0.030','0.030','0.029','0.028','0.027','0.026','0.025','0.025','0.025','0.025');OM=A @('0.140','0.165','0.190','0.220','0.245','0.265','0.280','0.290','0.300','0.305');DA=A @('0.088','0.078','0.070','0.063','0.057','0.053','0.050','0.048','0.046','0.045');Cap=A @('0.035','0.040','0.045','0.050','0.055','0.058','0.061','0.064','0.067','0.070');Tax=D '0.25';Wc=D '0.25';Imp=A @('0','0','0','0','0.20','0.20','0.20','0.20','0.20','0.20')}
 [pscustomobject]@{ID='O2';Name='Workflow Compounder';P=D '0.40';g=D '0.03';Q=A @('4500','4650','4800','4950');SG=A @('0.14','0.13','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05');Svc=A @('0.029','0.029','0.028','0.028','0.027','0.027','0.026','0.026','0.025','0.025');OM=A @('0.130','0.150','0.170','0.190','0.215','0.225','0.235','0.242','0.248','0.252');DA=A @('0.089','0.080','0.072','0.065','0.059','0.055','0.052','0.049','0.047','0.045');Cap=A @('0.033','0.038','0.043','0.048','0.053','0.057','0.060','0.063','0.066','0.070');Tax=D '0.25';Wc=D '0.25';Imp=A @('0','0','0','0','0','0','0','0','0','0')}
 [pscustomobject]@{ID='O3';Name='Acquisition Overreach';P=D '0.17';g=D '0.025';Q=A @('4400','4500','4600','4700');SG=A @('0.10','0.10','0.09','0.08','0.07','0.07','0.06','0.05','0.045','0.04');Svc=A @('0.032','0.032','0.031','0.030','0.029','0.029','0.028','0.028','0.027','0.027');OM=A @('0.100','0.090','0.080','0.090','0.105','0.115','0.130','0.145','0.170','0.185');DA=A @('0.092','0.088','0.083','0.078','0.072','0.067','0.062','0.058','0.054','0.050');Cap=A @('0.030','0.034','0.039','0.044','0.049','0.054','0.058','0.062','0.066','0.070');Tax=D '0.25';Wc=D '0.22';Imp=A @('0','0.50','1.50','2.50','3.50','3.50','3.50','3.50','3.50','3.50')}
 [pscustomobject]@{ID='O4';Name='Platform Displacement';P=D '0.13';g=D '0.01';Q=A @('4200','4200','4150','4100');SG=A @('0.03','0.03','0.02','0.01','0.00','-0.01','0.00','-0.01','0.00','0.01');Svc=A @('0.030','0.030','0.030','0.029','0.028','0.028','0.027','0.027','0.027','0.027');OM=A @('0.080','0.050','0.010','-0.020','-0.010','0.000','0.010','0.020','0.030','0.045');DA=A @('0.095','0.090','0.085','0.080','0.075','0.070','0.065','0.060','0.055','0.050');Cap=A @('0.025','0.025','0.025','0.025','0.028','0.032','0.037','0.042','0.048','0.055');Tax=D '0.25';Wc=D '0.20';Imp=A @('0','0','1.00','2.00','2.50','2.50','2.50','2.50','2.50','2.50')}
)

function Build([object]$c,[bool]$correctP1,[bool]$cashIncome,[decimal]$lev,[decimal]$debt0,[decimal]$ic0){
 $rows=@();$sub=D '0';$prevRev=$ttmRevenue;$debt=$debt0;$nwc=$openingNwc;$long=$ic0-$openingNwc;$df=D '1';$pv=D '0';$priorImp=D '0'
 $oldP1=((D '4250')+(D '122'))*((D '52')/(D '92'))+$c.Q[0]+$c.Q[1]+$c.Q[2]+$c.Q[3]*((D '40')/(D '92'))
 for($i=0;$i-lt 10;$i++){
  if($i-eq 0){if($correctP1){$sub=$priorComparable*(1+$c.SG[0]);$rev=$sub*(1+$c.Svc[0])}else{$rev=$oldP1;$sub=$rev/(1+$c.Svc[0])}}
  else{$sub=$sub*(1+$c.SG[$i]);$rev=$sub*(1+$c.Svc[$i])}
  $op=$rev*$c.OM[$i];$interestExpense=$debt*$debtRates[$i];$interestIncome=if($cashIncome){$operatingCashInterest}else{D '0'}
  $pretax=$op+$interestIncome-$interestExpense;$tax=if($pretax-gt 0){$pretax*$c.Tax}else{D '0'};$normalizedNi=$pretax-$tax
  $da=$rev*$c.DA[$i];$cap=$rev*$c.Cap[$i];$wc=-$c.Wc*($rev-$prevRev);$netInv=$cap-$da+$wc;$borrow=$lev*$netInv;$owner=$normalizedNi-$netInv+$borrow
  $closeNwc=$nwc+$wc;$closeLong=$long+$cap-$da;$closeIc=$closeNwc+$closeLong;$closeDebt=$debt+$borrow
  $df=$df*(1+$r);$pvFlow=$owner/$df;$pv+=$pvFlow
  $cumImp=$c.Imp[$i]*(D '1000');$incImp=$cumImp-$priorImp
  # Presentation judgment: no tax shield is assumed for a hypothetical future
  # impairment. Normalization adds back the same charge, leaving owner cash intact.
  $reportedOp=$op-$incImp;$reportedNi=$normalizedNi-$incImp
  $rows += [pscustomobject]@{Period=$i+1;End=$valuationDate.AddYears($i+1);Revenue=$rev;Op=$op;ReportedOp=$reportedOp;NormalizedNI=$normalizedNi;ReportedNI=$reportedNi;Impairment=$incImp;DA=$da;Capex=$cap;WC=$wc;NetInv=$netInv;Borrow=$borrow;Owner=$owner;Debt=$closeDebt;IC=$closeIc;DF=$df;PV=$pvFlow}
  $prevRev=$rev;$debt=$closeDebt;$nwc=$closeNwc;$long=$closeLong;$priorImp=$cumImp
 }
 $last=$rows[-1];$termRev=$last.Revenue*(1+$c.g);$termOp=$termRev*$c.OM[9];$termInterest=$last.Debt*$debtRates[9];$termInterestIncome=if($cashIncome){$operatingCashInterest}else{D '0'};$termPretax=$termOp+$termInterestIncome-$termInterest;$termTax=if($termPretax-gt 0){$termPretax*$c.Tax}else{D '0'};$termNi=$termPretax-$termTax
 $termDa=$termRev*$c.DA[9];$termCap=$termRev*$c.Cap[9];$termWc=-$c.Wc*($termRev-$last.Revenue);$termInv=$termCap-$termDa+$termWc;$termBorrow=$lev*$termInv;$termOwner=$termNi-$termInv+$termBorrow
 $pvTerminal=($termOwner/($r-$c.g))/$last.DF;$eq=$pv+$pvTerminal+$excessAssets
 $nopat10=$last.Op*(1-$c.Tax);$nopat11=$termOp*(1-$c.Tax);$ronic=($nopat11-$nopat10)/$termInv
 [pscustomobject]@{Rows=$rows;PVExplicit=$pv;PVTerminal=$pvTerminal;Equity=$eq;Value=$eq/$shares;TermRevenue=$termRev;TermOwner=$termOwner;TermInv=$termInv;Ronic=$ronic}
}

$stage3=@{O1=D '129.921694';O2=D '83.524033';O3=D '47.765897';O4=D '12.060135';O5=D '0'}
$finalPublished=@{O1=D '129.13';O2=D '81.57';O3=D '46.82';O4=D '12.32';O5=D '0'}
$original=@{};$r1=@{};$r2=@{};$final=@{}
$principalDebt=D '7600';$principalIc=$equity+$principalDebt-$excessAssets;$principalL=$principalDebt/$principalIc
foreach($c in $cfg){
 $original[$c.ID]=Build $c $false $false $principalL $principalDebt $principalIc
 $r1[$c.ID]=Build $c $true $false $principalL $principalDebt $principalIc
 $r2[$c.ID]=Build $c $true $true $principalL $principalDebt $principalIc
 $final[$c.ID]=Build $c $true $true $L $openingDebt $openingIc
}

Write-Output "`nCHANGE RECOMPUTATION"
foreach($c in $cfg){$id=$c.ID;Write-Output ('{0}: original={1}; R1={2}; R2={3}; final={4}; R1={5}; R2={6}; R3={7}; vs published-cent={8}' -f $id,(N $original[$id].Value),(N $r1[$id].Value),(N $r2[$id].Value),(N $final[$id].Value),(N ($r1[$id].Value-$original[$id].Value)),(N ($r2[$id].Value-$r1[$id].Value)),(N ($final[$id].Value-$r2[$id].Value)),(N ($final[$id].Value-$finalPublished[$id])))}
$weightedOriginal=D '0';$weightedR1=D '0';$weightedR2=D '0';$weightedFinal=D '0'
foreach($c in $cfg){$weightedOriginal+=$c.P*$original[$c.ID].Value;$weightedR1+=$c.P*$r1[$c.ID].Value;$weightedR2+=$c.P*$r2[$c.ID].Value;$weightedFinal+=$c.P*$final[$c.ID].Value}
Write-Output ('Weighted: original={0}; R1={1}; R2={2}; final={3}; R1 effect={4}; R2 effect={5}; R3 effect={6}' -f (N $weightedOriginal),(N $weightedR1),(N $weightedR2),(N $weightedFinal),(N ($weightedR1-$weightedOriginal)),(N ($weightedR2-$weightedR1)),(N ($weightedFinal-$weightedR2)))

Write-Output "`nCHANGED SCHEDULES"
foreach($c in $cfg){
 $x=$final[$c.ID];Write-Output "`n$($c.ID) $($c.Name)"
 Write-Output '| P | End | Revenue | Normalized NI | Owner cash | Debt | IC | DF | PV owner cash |'
 Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|'
 foreach($z in $x.Rows){Write-Output ('| {0} | {1:yyyy-MM-dd} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N8} | {8:N3} |' -f $z.Period,$z.End,$z.Revenue,$z.NormalizedNI,$z.Owner,$z.Debt,$z.IC,$z.DF,$z.PV)}
 Write-Output ('Terminal: revenue={0:N3}; owner cash={1:N3}; net investment={2:N3}; PV explicit={3:N3}; PV terminal={4:N3}; equity={5:N3}; value={6:N8}; marginal RONIC={7:P6}' -f $x.TermRevenue,$x.TermOwner,$x.TermInv,$x.PVExplicit,$x.PVTerminal,$x.Equity,$x.Value,$x.Ronic)
}

Write-Output "`nIMPAIRMENT PRESENTATION FIX"
foreach($c in $cfg){foreach($z in $final[$c.ID].Rows){if($z.Impairment-ne 0){Write-Output ('{0} P{1}: impairment={2:N3}; op reported={3:N3}; op normalized={4:N3}; NI reported={5:N3}; NI normalized={6:N3}; owner cash={7:N3}' -f $c.ID,$z.Period,$z.Impairment,$z.ReportedOp,$z.Op,$z.ReportedNI,$z.NormalizedNI,$z.Owner)}}}

# Final table and JSON validation use the displayed, two-decimal values.
$finalRows=@(
 [pscustomobject]@{id='O1';name='AI Orchestrator';description='ServiceNow becomes the governed execution layer for enterprise AI while consumption revenue and embedded workflows expand owner cash.';probability=D '0.29';fair_value=D '129.13'}
 [pscustomobject]@{id='O2';name='Workflow Compounder';description='The installed workflow franchise compounds through switching costs and multi-product adoption without a transformative AI revenue inflection.';probability=D '0.40';fair_value=D '81.57'}
 [pscustomobject]@{id='O3';name='Acquisition Overreach';description='The core franchise remains sticky, but acquired security, identity and employee-experience assets under-earn their purchase prices and suppress owner cash.';probability=D '0.17';fair_value=D '46.82'}
 [pscustomobject]@{id='O4';name='Platform Displacement';description='Competitive suites, AI substitution or a trust rupture overcome switching costs and cause sustained migration and weak owner cash.';probability=D '0.13';fair_value=D '12.32'}
 [pscustomobject]@{id='O5';name='Capital Distress';description='Operating deterioration and a liability or refinancing shock cause default, restructuring or liquidation with zero representative recovery for current common equity.';probability=D '0.01';fair_value=D '0.00'}
)
$probSum=D '0';$weighted=D '0';foreach($x in $finalRows){$probSum+=$x.probability;$weighted+=$x.probability*$x.fair_value}
$json=$finalRows|ConvertTo-Json -Depth 4
$parsed=$json|ConvertFrom-Json
$uniqueIds=(@($parsed.id|Sort-Object -Unique).Count -eq @($parsed).Count)
$numeric=$true;foreach($x in $parsed){if($x.probability -isnot [ValueType] -or $x.fair_value -isnot [ValueType]){$numeric=$false}}
$jsonProb=D '0';$jsonWeighted=D '0';foreach($x in $parsed){$jsonProb+=[decimal]$x.probability;$jsonWeighted+=[decimal]$x.probability*[decimal]$x.fair_value}
$tableMatch=($jsonProb-eq $probSum -and $jsonWeighted-eq $weighted -and @($parsed).Count-eq $finalRows.Count)
Write-Output "`nFINAL VALIDATION"
Write-Output "probability sum=$probSum; weighted from displayed values=$(N $weighted); rounded=$([math]::Round($weighted,2)); unique IDs=$uniqueIds; numeric=$numeric; JSON match=$tableMatch; JSON probability=$jsonProb; JSON weighted=$(N $jsonWeighted)"
Write-Output $json
