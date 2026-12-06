# Aurora Innovation (AUR) - Stage 06 final independent review
# All monetary figures are USD millions except per-share amounts.
# Inputs are restated; this script imports no earlier calculation script.

$ErrorActionPreference = 'Stop'
function D([string]$Value) { [decimal]$Value }
function MinD([decimal]$A,[decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function Floor0([decimal]$A) { if ($A -lt 0) { D '0' } else { $A } }

$sanity=((D '7')+(D '3'))/(D '2')
if($sanity-ne(D '5')){throw 'Decimal arithmetic sanity check failed'}

# Reported TTM baseline: FY2025 + 9M2026 - 9M2025.
$baseline=[ordered]@{
 Revenue=@((D '3'),(D '6'),(D '2'))
 NetIncome=@((D '-816'),(D '-727'),(D '-610'))
 DA=@((D '30'),(D '18'),(D '17'))
 Capex=@((D '31'),(D '92'),(D '23'))
 WCInvestment=@((D '-58'),(D '0'),(D '-40'))
 SBC=@((D '188'),(D '160'),(D '140'))
}
$ttm=[ordered]@{}
foreach($key in $baseline.Keys){$v=$baseline[$key];$ttm[$key]=$v[0]+$v[1]-$v[2]}
$ttmOwnerCash=$ttm.NetIncome+$ttm.DA-$ttm.Capex-$ttm.WCInvestment

# Common final inputs.
$valuationDate=[datetime]'2026-11-09'
$r=D '0.0929';$taxRate=D '0.21';$nolOffset=D '0.80';$openingNol=D '2688'
$priorRevenue=D '7';$openingIC=D '1785';$shares=D '2134.447857'
$grossShares=D '2211.447857';$optionShares=D '77';$optionStrike=D '2.26'
$excessAssets=D '0';$oldExcessAssets=D '34'
$probability=[ordered]@{O1=D '0.28';O2=D '0.37';O3=D '0.25';O4=D '0.10'}
$probabilitySum=D '0';foreach($p in $probability.Values){$probabilitySum+=$p}

function New-Case {
 param([string]$ID,[decimal[]]$Revenue,[decimal[]]$GM,[decimal[]]$Rnd,[decimal[]]$Sga,
       [decimal[]]$DA,[decimal[]]$Capex,[decimal]$WCRatio,[decimal]$TerminalGrowth,
       [decimal]$OpeningCapital,[decimal]$Excess,[bool]$CorrectTerminal)
 $rows=@();$nol=$openingNol;$previousRevenue=$priorRevenue;$ic=$OpeningCapital
 $pvExplicit=D '0';$factor=D '1'
 for($i=0;$i-lt 10;$i++){
  $ebit=$Revenue[$i]*$GM[$i]-$Rnd[$i]-$Sga[$i]
  $tax=D '0'
  if($ebit-lt 0){$nol+=-$ebit}elseif($ebit-gt 0){$used=MinD $nol ($ebit*$nolOffset);$tax=($ebit-$used)*$taxRate;$nol-=$used}
  $ni=$ebit-$tax;$wc=($Revenue[$i]-$previousRevenue)*$WCRatio
  $netInvestment=$Capex[$i]-$DA[$i]+$wc;$ownerCash=$ni+$DA[$i]-$Capex[$i]-$wc
  $ic+=$netInvestment;$factor*=((D '1')+$r);$pv=$ownerCash/$factor;$pvExplicit+=$pv
  $rows+=[pscustomobject]@{Period=$i+1;Revenue=$Revenue[$i];GM=$GM[$i];EBIT=$ebit;Tax=$tax;NI=$ni;DA=$DA[$i];Capex=$Capex[$i];WC=$wc;NetInvestment=$netInvestment;OwnerCash=$ownerCash;IC=$ic;Factor=$factor;PV=$pv;NOL=$nol}
  $previousRevenue=$Revenue[$i]
 }
 $p10=$rows[9];$terminalRevenue=$p10.Revenue*((D '1')+$TerminalGrowth)
 $terminalNopat=D '0';$terminalNetInvestment=D '0';$terminalOwnerCash=D '0';$terminalValue=D '0';$pvTerminal=D '0'
 if($TerminalGrowth-gt 0){
  $terminalEbit=$terminalRevenue*($p10.GM-$Rnd[9]/$p10.Revenue-$Sga[9]/$p10.Revenue)
  $terminalNopat=$terminalEbit*((D '1')-$taxRate);$p10Nopat=$p10.EBIT*((D '1')-$taxRate)
  if($CorrectTerminal){$terminalNetInvestment=$TerminalGrowth*$terminalNopat/$r}else{$terminalNetInvestment=$TerminalGrowth*$p10Nopat/$r}
  $terminalOwnerCash=$terminalNopat-$terminalNetInvestment
  $terminalValue=$terminalOwnerCash/($r-$TerminalGrowth);$pvTerminal=$terminalValue/$factor
 }
 $unfloored=$pvExplicit+$pvTerminal+$Excess
 [pscustomobject]@{ID=$ID;Rows=$rows;PVExplicit=$pvExplicit;TerminalRevenue=$terminalRevenue;TerminalNopat=$terminalNopat;TerminalNetInvestment=$terminalNetInvestment;TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;Unfloored=$unfloored;Equity=(Floor0 $unfloored)}
}

# Original operating drivers retained after Refute.
$o1Revenue=@((D '190.3125'),(D '1000'),(D '2600'),(D '5000'),(D '5650'),(D '5950'),(D '6100'),(D '6250'),(D '6350'),(D '6500'))
$o1GM=@((D '0'),(D '0.30'),(D '0.45'),(D '0.45'),(D '0.48'),(D '0.50'),(D '0.51'),(D '0.51'),(D '0.505'),(D '0.50'))
$o1Rnd=@((D '800'),(D '820'),(D '800'),(D '800'),(D '790'),(D '785'),(D '780'),(D '775'),(D '770'),(D '770'))
$o1Sga=@((D '180'),(D '200'),(D '250'),(D '400'),(D '420'),(D '440'),(D '450'),(D '460'),(D '470'),(D '480'))
$o1DA=@((D '35'),(D '70'),(D '90'),(D '100'),(D '105'),(D '110'),(D '115'),(D '120'),(D '125'),(D '130'))
$o1Capex=@((D '179'),(D '50'),(D '40'),(D '50'),(D '100'),(D '160'),(D '230'),(D '310'),(D '400'),(D '475'))

$o2Revenue=@((D '138.8471503546511627906976743'),(D '266'),(D '507.5'),(D '943.75'),(D '1262.5'),(D '1475'),(D '1602.5'),(D '1687.5'),(D '1761.875'),(D '1825.625'))
$o2GM=@((D '-0.20'),(D '0.10'),(D '0.30'),(D '0.40'),(D '0.38'),(D '0.36'),(D '0.35'),(D '0.34'),(D '0.335'),(D '0.33'))
$o2Rnd=@((D '780'),(D '600'),(D '400'),(D '300'),(D '260'),(D '240'),(D '230'),(D '225'),(D '220'),(D '220'))
$o2Sga=@((D '145'),(D '150'),(D '150'),(D '130'),(D '140'),(D '150'),(D '155'),(D '160'),(D '165'),(D '175'))
$o2DA=@((D '30'),(D '50'),(D '65'),(D '80'),(D '85'),(D '90'),(D '95'),(D '90'),(D '80'),(D '72'))
$o2Capex=@((D '179'),(D '150'),(D '120'),(D '100'),(D '90'),(D '85'),(D '90'),(D '95'),(D '105'),(D '110'))

$o3Revenue=@((D '61.6960670029556650246305410'),(D '55'),(D '50'),(D '45'),(D '43'),(D '45'),(D '47'),(D '49'),(D '50'),(D '50.5'))
$o3GM=@((D '-0.20'),(D '0'),(D '0.20'),(D '0.50'),(D '0.60'),(D '0.65'),(D '0.68'),(D '0.69'),(D '0.70'),(D '0.70'))
$o3Rnd=@((D '650'),(D '350'),(D '150'),(D '60'),(D '40'),(D '30'),(D '27'),(D '25'),(D '25.2'),(D '25.35'))
$o3Sga=@((D '120'),(D '80'),(D '50'),(D '30'),(D '20'),(D '18'),(D '17'),(D '16'),(D '15'),(D '15'))
$o3DA=@((D '25'),(D '30'),(D '20'),(D '10'),(D '5'),(D '4'),(D '3'),(D '2.5'),(D '2.5'),(D '2.5'))
$o3Capex=@((D '80'),(D '20'),(D '10'),(D '5'),(D '2'),(D '1'),(D '1'),(D '1'),(D '1'),(D '1'))

# Re-derive the Refute O1 no-moat fade from the unchanged P1-P4 schedule.
$baseForP4=New-Case O1 $o1Revenue $o1GM $o1Rnd $o1Sga $o1DA $o1Capex (D '0.02') (D '0.02') (D '1762') $oldExcessAssets $true
$correctedP4IC=$baseForP4.Rows[3].IC+(D '23')
$capitalRevenueRatio=$correctedP4IC/$o1Revenue[3]
$correctedCapex=[decimal[]]$o1Capex.Clone();$previousIC=$correctedP4IC
for($i=4;$i-lt 10;$i++){$targetIC=$capitalRevenueRatio*$o1Revenue[$i];$wc=($o1Revenue[$i]-$o1Revenue[$i-1])*(D '0.02');$correctedCapex[$i]=$o1DA[$i]+($targetIC-$previousIC)-$wc;$previousIC=$targetIC}
$p10IC=$previousIC;$terminalRevenue=$o1Revenue[9]*(D '1.02')
$terminalRnd=$terminalRevenue*($o1Rnd[9]/$o1Revenue[9]);$terminalSga=$terminalRevenue*($o1Sga[9]/$o1Revenue[9])
$terminalEbitTarget=$r*$p10IC/((D '1')-$taxRate);$terminalGMTarget=($terminalEbitTarget+$terminalRnd+$terminalSga)/$terminalRevenue
$correctedGM=[decimal[]]$o1GM.Clone();$fadeStep=($o1GM[3]-$terminalGMTarget)/(D '6')
for($i=4;$i-lt 10;$i++){$correctedGM[$i]=$o1GM[3]-$fadeStep*(D (($i-3).ToString()))}

# Final independent recomputation.
$o1=New-Case O1 $o1Revenue $correctedGM $o1Rnd $o1Sga $o1DA $correctedCapex (D '0.02') (D '0.02') $openingIC $excessAssets $true
$o2=New-Case O2 $o2Revenue $o2GM $o2Rnd $o2Sga $o2DA $o2Capex (D '0.02') (D '0.02') (D '1762') $excessAssets $true
$o3=New-Case O3 $o3Revenue $o3GM $o3Rnd $o3Sga $o3DA $o3Capex (D '0.01') (D '0') (D '1762') $excessAssets $true
$discount1=(D '1')+$r;$discount2=$discount1*$discount1
$o4Pv=(D '-930')/$discount1+(D '-520')/$discount2

$o1PreOption=$o1.Equity/$shares
if($o1PreOption-gt$optionStrike){throw 'Review result unexpectedly makes options dilutive'}
$values=[ordered]@{O1=$o1PreOption;O2=(Floor0 $o2.Unfloored)/$shares;O3=(Floor0 $o3.Unfloored)/$shares;O4=(Floor0 $o4Pv)/$shares}
$unfloored=[ordered]@{O1=$o1.Unfloored/$shares;O2=$o2.Unfloored/$shares;O3=$o3.Unfloored/$shares;O4=$o4Pv/$shares}
$weighted=D '0';foreach($id in $values.Keys){$weighted+=$probability[$id]*$values[$id]}

# Expected exact values recorded by Refute; tolerance is far below one cent.
$expected=[ordered]@{O1=D '1.0416472071065871694765802236';O2=D '0';O3=D '0';O4=D '0'}
$tolerance=D '0.000000001';$allMatch=$true
foreach($id in $values.Keys){if([math]::Abs([double]($values[$id]-$expected[$id]))-gt[double]$tolerance){$allMatch=$false}}

# Replay R1-R5 sequentially.
$originalO1=New-Case O1 $o1Revenue $o1GM $o1Rnd $o1Sga $o1DA $o1Capex (D '0.02') (D '0.02') (D '1762') $oldExcessAssets $false
$formulaO1=New-Case O1 $o1Revenue $o1GM $o1Rnd $o1Sga $o1DA $o1Capex (D '0.02') (D '0.02') (D '1762') $oldExcessAssets $true

# No-moat state before R3 uses opening IC 1762 and P4 IC/revenue from that case.
$p4Old=$formulaO1.Rows[3].IC;$ratioOld=$p4Old/$o1Revenue[3];$capexOld=[decimal[]]$o1Capex.Clone();$prevOld=$p4Old
for($i=4;$i-lt 10;$i++){$target=$ratioOld*$o1Revenue[$i];$wc=($o1Revenue[$i]-$o1Revenue[$i-1])*(D '0.02');$capexOld[$i]=$o1DA[$i]+($target-$prevOld)-$wc;$prevOld=$target}
$termEbitOld=$r*$prevOld/((D '1')-$taxRate);$termGMOld=($termEbitOld+$terminalRnd+$terminalSga)/$terminalRevenue
$gmOld=[decimal[]]$o1GM.Clone();$stepOld=($o1GM[3]-$termGMOld)/(D '6');for($i=4;$i-lt 10;$i++){$gmOld[$i]=$o1GM[3]-$stepOld*(D (($i-3).ToString()))}
$noMoatOld=New-Case O1 $o1Revenue $gmOld $o1Rnd $o1Sga $o1DA $capexOld (D '0.02') (D '0.02') (D '1762') $oldExcessAssets $true
$icCorrect=New-Case O1 $o1Revenue $correctedGM $o1Rnd $o1Sga $o1DA $correctedCapex (D '0.02') (D '0.02') $openingIC $oldExcessAssets $true
$cashCorrect=New-Case O1 $o1Revenue $correctedGM $o1Rnd $o1Sga $o1DA $correctedCapex (D '0.02') (D '0.02') $openingIC $excessAssets $true
$seq=[ordered]@{
 Before=$originalO1.Equity/$grossShares
 R1=$formulaO1.Equity/$grossShares
 R2=$noMoatOld.Equity/$grossShares
 R3=$icCorrect.Equity/$grossShares
 R4=$cashCorrect.Equity/$grossShares
 R5=$values.O1
}

# Final table rounded to cents, and the exact JSON that will be emitted.
$table=[ordered]@{O1=D '1.04';O2=D '0.00';O3=D '0.00';O4=D '0.00'}
$tableWeighted=D '0';foreach($id in $table.Keys){$tableWeighted+=$probability[$id]*$table[$id]}
$json=@'
[
  {"id":"O1","name":"DaaS Platform","description":"Binding repeat fleet orders create a predominantly customer-owned per-mile platform while OEM and hardware industrialization shift vehicle capital away from Aurora.","probability":0.28,"fair_value":1.04},
  {"id":"O2","name":"Hybrid Operator","description":"Aurora remains commercially active but retains material fleet, terminal, support, financing or operating responsibility as customer ownership scales slowly.","probability":0.37,"fair_value":0.00},
  {"id":"O3","name":"Technology Retreat","description":"Aurora remains solvent but failed scaled economics or adoption lead it to curtail deployment, license or sell technology, serve a niche, or wind down the program.","probability":0.25,"fair_value":0.00},
  {"id":"O4","name":"Capital Failure","description":"Continuing negative owner cash exhausts acceptable financing and leads to restructuring, liquidation or a distressed sale with zero modeled common recovery.","probability":0.10,"fair_value":0.00}
]
'@
$parsed=$json|ConvertFrom-Json
if($parsed.Count-ne 4){throw 'JSON outcome count mismatch'}
$ids=@($parsed|ForEach-Object{$_.id});if(($ids|Select-Object -Unique).Count-ne 4){throw 'JSON IDs are not unique'}
$jsonProb=D '0';$jsonWeighted=D '0'
foreach($item in $parsed){
 if($item.probability-isnot [double] -and $item.probability-isnot [decimal] -and $item.probability-isnot [int]){throw 'JSON probability is not numeric'}
 if($item.fair_value-isnot [double] -and $item.fair_value-isnot [decimal] -and $item.fair_value-isnot [int]){throw 'JSON fair value is not numeric'}
 $jsonProb+=D ($item.probability.ToString([Globalization.CultureInfo]::InvariantCulture))
 $jsonWeighted+=(D ($item.probability.ToString([Globalization.CultureInfo]::InvariantCulture)))*(D ($item.fair_value.ToString([Globalization.CultureInfo]::InvariantCulture)))
 if((D ($item.fair_value.ToString([Globalization.CultureInfo]::InvariantCulture)))-ne$table[$item.id]){throw 'JSON/table fair value mismatch'}
}
if($jsonProb-ne(D '1')){throw 'JSON probability sum mismatch'}
if([math]::Round([double]$jsonWeighted,2)-ne[math]::Round([double]$weighted,2)){throw 'JSON/exact weighted value mismatch to cent'}

Write-Output "Decimal sanity=$sanity; valuation date=$($valuationDate.ToString('yyyy-MM-dd')); probability sum=$probabilitySum"
Write-Output "TTM: revenue=$($ttm.Revenue); NI=$($ttm.NetIncome); DA=$($ttm.DA); capex=$($ttm.Capex); WC=$($ttm.WCInvestment); SBC=$($ttm.SBC); owner cash=$ttmOwnerCash"
Write-Output "Final outcome recomputation"
Write-Output ("O1 explicitPV={0}; terminalNOPAT={1}; terminalNetInvestment={2}; TV={3}; PVTV={4}; unfloored/share={5}; final/share={6}" -f $o1.PVExplicit,$o1.TerminalNopat,$o1.TerminalNetInvestment,$o1.TerminalValue,$o1.PVTerminal,$unfloored.O1,$values.O1)
Write-Output ("O2 explicitPV={0}; TV={1}; PVTV={2}; unfloored/share={3}; final/share={4}" -f $o2.PVExplicit,$o2.TerminalValue,$o2.PVTerminal,$unfloored.O2,$values.O2)
Write-Output ("O3 explicitPV={0}; TV={1}; unfloored/share={2}; final/share={3}" -f $o3.PVExplicit,$o3.TerminalValue,$unfloored.O3,$values.O3)
Write-Output ("O4 PV={0}; unfloored/share={1}; final/share={2}" -f $o4Pv,$unfloored.O4,$values.O4)
Write-Output "All exact values match Refute within tolerance=$allMatch; weighted exact=$weighted; rounded=$([math]::Round([double]$weighted,2))"
Write-Output "Sequential replay and effects"
Write-Output ("Before={0}; R1={1}; effect={2}" -f $seq.Before,$seq.R1,($seq.R1-$seq.Before))
Write-Output ("R2={0}; effect={1}" -f $seq.R2,($seq.R2-$seq.R1))
Write-Output ("R3={0}; effect={1}" -f $seq.R3,($seq.R3-$seq.R2))
Write-Output ("R4={0}; effect={1}" -f $seq.R4,($seq.R4-$seq.R3))
Write-Output ("R5={0}; effect={1}" -f $seq.R5,($seq.R5-$seq.R4))
Write-Output "Table weighted=$tableWeighted; JSON probability sum=$jsonProb; JSON weighted=$jsonWeighted; JSON parse/unique/numeric/table checks=PASS"
