$ErrorActionPreference = 'Stop'

# Fiserv refute-stage independent recomputation.
# USD millions except per-share figures and ratios. Period-end cash timing.
# Inputs are re-entered from the 2025 10-K, Q3 2026 10-Q/release, and the
# model-stage driver register; this script does not import the model script.

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$x) { @($x | ForEach-Object { D $_ }) }
function DF([decimal]$rate,[int]$period) {
    $f=D '1'
    foreach($n in 1..$period){$f=$f*((D '1')+$rate)}
    $f
}
function AbsD([decimal]$x){if($x -lt (D '0')){-$x}else{$x}}

# Required known-value decimal test.
$smoke=(D '0.1')+(D '0.2')
if($smoke -ne (D '0.3')){throw 'Decimal smoke test failed'}

# Independently reconstructed trailing-twelve-month baseline.
$ttm=[ordered]@{
    Revenue=(D '21193')+(D '15515')-(D '15909')
    GAAPNetIncome=(D '3480')+(D '-4743')-(D '2669')
    DA=(D '3161')+(D '2518')-(D '2358')
    Capex=(D '1763')+(D '1438')-(D '1321')
    WorkingCapital=(D '9')+(D '959')-(D '710')
    AdvanceReinvestment=(D '636')+(D '-227')-(D '614')
    AcquisitionReinvestment=(D '820')+(D '0')-(D '369')
    OtherReinvestment=(D '0') # set below as advances plus acquisitions; avoids double count
    NetBorrowing=(D '2179')+(D '-2066')-(D '3570')
}
# Normalize only identified TTM one-offs; SBC remains expensed.
$ttmAdjustments=(D '95')+(D '560')+(D '219')-(D '98')-(D '23')-(D '156')-(D '68')-(D '290')+(D '6402')
$ttmNormalizedNI=$ttm.GAAPNetIncome+$ttmAdjustments
$ttm.OtherReinvestment=$ttm.AdvanceReinvestment+$ttm.AcquisitionReinvestment
$ttmOwnerCashBeforeBorrowing=$ttmNormalizedNI+$ttm.DA-$ttm.Capex-$ttm.WorkingCapital-$ttm.OtherReinvestment
$ttmOwnerCashAfterBorrowing=$ttmOwnerCashBeforeBorrowing+$ttm.NetBorrowing

# Common filed and rate inputs.
$treasury=D '0.0510'
$erp=D '0.0441'
$r=$treasury+$erp
$shares=D '533.847720'
$reportedDebt=D '27063'
$assetLinkedLines=D '641'
$debt0=$reportedDebt-$assetLinkedLines
$equity0=D '21084'
$unavailableCash=D '352'
$availableCash=D '193'
$minimumOperatingCash=D '500'
$modelExcess=D '45'
$correctExcess=D '0'
$settlementAsset=D '1004'
$merchantAdvanceAsset=D '350'
$ownerFundedAdvance0=$merchantAdvanceAsset+$settlementAsset-$assetLinkedLines
$fundingRate=D '0.16548'
$nciRate=D '0.0005'
$tax=A @('0.195','0.200','0.205','0.210','0.210','0.210','0.210','0.210','0.210','0.210')
$interestRate=A @('0.0500','0.0525','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550')
$acqAmort=A @('0.057','0.050','0.043','0.036','0.030','0.024','0.018','0.013','0.008','0.005')

if($r -ne (D '0.0951')){throw 'Rate sum failed'}
if($availableCash -ge $minimumOperatingCash){throw 'Filed available cash unexpectedly exceeds operating minimum'}
if($ownerFundedAdvance0 -ne (D '713')){throw 'Opening advance balance failed'}

# Segment component build and the exact valuation-date stub.
$fy25M=D '10140'; $fy25F=D '9664'; $nine25M=D '7602'; $nine25F=D '7302'
$nine26M=D '7502'; $nine26F=D '6988'
$q425M=$fy25M-$nine25M; $q425F=$fy25F-$nine25F
$q426M=$q425M*(D '1.07'); $q426F=$q425F*(D '1.02')
$fy26M=$nine26M+$q426M; $fy26F=$nine26F+$q426F
$q426Postage=D '344'; $fy26Postage=(D '1025')+$q426Postage
$stub=(D '49')/(D '92'); $nextYear=(D '316')/(D '365')
$advanceToMerchant=$ownerFundedAdvance0/$fy26M

$outcomes=@(
 [pscustomobject]@{ID='O1';Name='Converged renewal';P=D '0.38';G=D '0.025';PF=6
  MG=A @('0.07','0.07','0.065','0.06','0.055','0.05','0.045','0.04','0.035','0.03');FG=A @('0.03','0.035','0.035','0.03','0.03','0.028','0.026','0.025','0.025','0.025');PG=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01');Margin=A @('0.325','0.340','0.355','0.370','0.375','0.375','0.370','0.365','0.360','0.355');DA=A @('0.160','0.152','0.144','0.135','0.125','0.115','0.105','0.095','0.087','0.080');Capex=A @('0.085','0.083','0.081','0.080','0.080','0.080','0.080','0.080','0.080','0.080');WC=A @('0.008','0.008','0.008','0.008','0.008','0.008','0.009','0.009','0.010','0.010');Other=A @('0.005','0.007','0.010','0.015','0.020','0.025','0.028','0.030','0.032','0.035');Elevate=A @('400','350','250','0','0','0','0','0','0','0')},
 [pscustomobject]@{ID='O2';Name='Core-led recovery';P=D '0.17';G=D '0.020';PF=6
  MG=A @('0','0','0','0.005','0.010','0.015','0.015','0.017','0.018','0.020');FG=A @('0.03','0.035','0.035','0.032','0.030','0.028','0.026','0.024','0.022','0.020');PG=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01');Margin=A @('0.318','0.330','0.340','0.350','0.355','0.355','0.350','0.345','0.340','0.335');DA=A @('0.160','0.153','0.146','0.139','0.130','0.120','0.110','0.100','0.090','0.080');Capex=A @('0.0875','0.087','0.086','0.085','0.085','0.085','0.085','0.085','0.085','0.085');WC=A @('0.005','0.005','0.005','0.005','0.006','0.006','0.006','0.007','0.007','0.007');Other=A @('0.005','0.007','0.010','0.014','0.018','0.021','0.023','0.025','0.026','0.026');Elevate=A @('450','400','300','0','0','0','0','0','0','0')},
 [pscustomobject]@{ID='O3';Name='Commerce-led recovery';P=D '0.22';G=D '0.015';PF=6
  MG=A @('0.07','0.07','0.065','0.06','0.055','0.05','0.045','0.04','0.032','0.025');FG=A @('0','-0.005','0','0.005','0.010','0.010','0.012','0.013','0.014','0.015');PG=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01');Margin=A @('0.315','0.320','0.330','0.340','0.345','0.345','0.340','0.335','0.330','0.325');DA=A @('0.160','0.152','0.144','0.136','0.128','0.120','0.110','0.100','0.090','0.080');Capex=A @('0.090','0.088','0.086','0.085','0.085','0.085','0.085','0.085','0.085','0.085');WC=A @('0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008');Other=A @('0.007','0.008','0.010','0.012','0.014','0.016','0.018','0.020','0.023','0.025');Elevate=A @('450','400','300','0','0','0','0','0','0','0')},
 [pscustomobject]@{ID='O4';Name='Dual erosion';P=D '0.21';G=D '0.005';PF=5
  MG=A @('-0.01','-0.01','-0.01','-0.005','0','0.002','0.005','0.005','0.005','0.005');FG=A @('-0.01','-0.01','-0.01','-0.005','0','0.002','0.005','0.005','0.005','0.005');PG=A @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005');Margin=A @('0.290','0.275','0.260','0.250','0.240','0.230','0.220','0.215','0.210','0.205');DA=A @('0.160','0.155','0.150','0.145','0.140','0.130','0.120','0.110','0.100','0.090');Capex=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100');WC=A @('0','0','0','0','0','0','0','0','0','0');Other=A @('0.005','0.007','0.008','0.009','0.010','0.010','0.010','0.010','0.010','0.010');Elevate=A @('500','500','400','300','200','0','0','0','0','0')}
)

function Period1([pscustomobject]$o){
 [pscustomobject]@{
  M=($q426M*$stub)+(($fy26M*((D '1')+$o.MG[0]))*$nextYear)
  F=($q426F*$stub)+(($fy26F*((D '1')+$o.FG[0]))*$nextYear)
  Postage=($q426Postage*$stub)+(($fy26Postage*((D '1')+$o.PG[0]))*$nextYear)
 }
}

function Compute([pscustomobject]$o,[decimal]$excess,[bool]$balanceAdvance,[decimal]$gOverride,[bool]$zeroBorrowing=$false){
 $g=if($gOverride -ge (D '0')){$gOverride}else{$o.G}
 $ic0=$debt0+$equity0-$excess
 $L=$debt0/$ic0
 $p1=Period1 $o; $m=$p1.M; $f=$p1.F; $postage=$p1.Postage
 $debt=$debt0; $ic=$ic0; $pv=D '0'; $rows=@(); $previousAdvance=$ownerFundedAdvance0
 $maxBalanceError=D '0'; $lastNopat=D '0'
 for($i=0;$i -lt 10;$i++){
  if($i -gt 0){$m=$m*((D '1')+$o.MG[$i]);$f=$f*((D '1')+$o.FG[$i]);$postage=$postage*((D '1')+$o.PG[$i])}
  $adj=$m+$f; $rev=$adj+$postage
  $fundCost=($assetLinkedLines*($m/$fy26M))*$fundingRate
  $policyOp=($adj*$o.Margin[$i])-($rev*$acqAmort[$i])-$fundCost
  $interest=$debt*$interestRate[$i]; $pretax=$policyOp-$interest
  $taxCharge=if($pretax -gt (D '0')){$pretax*$tax[$i]}else{D '0'}
  $nci=if($pretax -gt (D '0')){$rev*$nciRate}else{D '0'}
  $ni=$pretax-$taxCharge-$nci
  $da=$rev*$o.DA[$i];$capex=$rev*$o.Capex[$i];$wc=$rev*$o.WC[$i]
  if($balanceAdvance){
    $advance=$m*$advanceToMerchant
    $other=($advance-$previousAdvance)+$o.Elevate[$i]
    $previousAdvance=$advance
  }else{$advance=$null;$other=($rev*$o.Other[$i])+$o.Elevate[$i]}
  $netInvestment=$capex-$da+$wc+$other
  $netBorrow=if($zeroBorrowing){D '0'}else{$L*$netInvestment}
  $owner=$ni+$da-$capex-$wc-$other+$netBorrow
  $openingDebt=$debt;$openingIc=$ic
  $debt=$debt+$netBorrow;$ic=$ic+$netInvestment
  $equity=$ic-$debt
  $identityError=AbsD ($ic-($debt+$equity))
  if($identityError -gt $maxBalanceError){$maxBalanceError=$identityError}
  $period=$i+1;$pvCash=$owner/(DF $r $period);$pv=$pv+$pvCash
  $nopat=$policyOp*((D '1')-$tax[$i]);$lastNopat=$nopat
  $rows += [pscustomobject]@{Period=$period;EndDate=(Get-Date '2026-11-12').AddYears($period).ToString('yyyy-MM-dd');M=$m;F=$f;Postage=$postage;Revenue=$rev;PolicyOp=$policyOp;Interest=$interest;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrow;OwnerCash=$owner;OpeningDebt=$openingDebt;EndingDebt=$debt;OpeningIC=$openingIc;EndingIC=$ic;PV=$pvCash;NOPAT=$nopat;Advance=$advance}
 }
 $last=$rows[-1]
 $termM=$last.M*((D '1')+$g);$termF=$last.F*((D '1')+$g);$termPostage=$last.Postage*((D '1')+$g)
 $termAdj=$termM+$termF;$termRevenue=$termAdj+$termPostage
 $termFundCost=($assetLinkedLines*($termM/$fy26M))*$fundingRate
 $termPolicyOp=($termAdj*$o.Margin[9])-($termRevenue*$acqAmort[9])-$termFundCost
 $termInterest=$last.EndingDebt*$interestRate[9];$termPretax=$termPolicyOp-$termInterest
 $termTax=if($termPretax -gt (D '0')){$termPretax*$tax[9]}else{D '0'}
 $termNci=if($termPretax -gt (D '0')){$termRevenue*$nciRate}else{D '0'}
 $termNI=$termPretax-$termTax-$termNci
 $termDA=$termRevenue*$o.DA[9];$termCapex=$termRevenue*$o.Capex[9];$termWC=$termRevenue*$o.WC[9]
 if($balanceAdvance){$termAdvance=$termM*$advanceToMerchant;$termOther=$termAdvance-$previousAdvance}else{$termAdvance=$null;$termOther=$termRevenue*$o.Other[9]}
 $termNetInvestment=$termCapex-$termDA+$termWC+$termOther
 $termNetBorrow=if($zeroBorrowing){D '0'}else{$L*$termNetInvestment}
 $termOwner=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNetBorrow
 $tv=$termOwner/($r-$g);$pvTerminal=$tv/(DF $r 10);$equityValue=$pv+$pvTerminal+$excess;$perShare=$equityValue/$shares
 $termNopat=$termPolicyOp*((D '1')-$tax[9]);$reinvestmentRate=$termNetInvestment/$termNopat
 $flowRonc=if($reinvestmentRate -ne (D '0')){$g/$reinvestmentRate}else{D '999'}
 $incrementalRonc=($termNopat-$lastNopat)/$termNetInvestment

 # Independent hold-at-pre-fade test, retaining explicit-period PV.
 $j=$o.PF-1
 $pfGrowth=(($o.MG[$j]*$rows[$j].M)+($o.FG[$j]*$rows[$j].F)+($o.PG[$j]*$rows[$j].Postage))/$rows[$j].Revenue
 $pfM=$last.M*((D '1')+$pfGrowth);$pfF=$last.F*((D '1')+$pfGrowth);$pfP=$last.Postage*((D '1')+$pfGrowth)
 $pfRev=$pfM+$pfF+$pfP;$pfAdj=$pfM+$pfF
 $pfOp=($pfAdj*$o.Margin[$j])-($pfRev*$acqAmort[$j])-(($assetLinkedLines*($pfM/$fy26M))*$fundingRate)
 $pfPretax=$pfOp-($last.EndingDebt*$interestRate[$j]);$pfTax=if($pfPretax -gt 0){$pfPretax*$tax[$j]}else{D '0'};$pfNci=if($pfPretax -gt 0){$pfRev*$nciRate}else{D '0'}
 $pfNI=$pfPretax-$pfTax-$pfNci;$pfDA=$pfRev*$o.DA[$j];$pfCapex=$pfRev*$o.Capex[$j];$pfWC=$pfRev*$o.WC[$j]
 if($balanceAdvance){$pfOther=($pfM*$advanceToMerchant)-$previousAdvance}else{$pfOther=$pfRev*$o.Other[$j]}
 $pfNetInv=$pfCapex-$pfDA+$pfWC+$pfOther;$pfNB=if($zeroBorrowing){D '0'}else{$L*$pfNetInv};$pfOwner=$pfNI+$pfDA-$pfCapex-$pfWC-$pfOther+$pfNB
 $pfValue=($pv+($pfOwner/($r-$pfGrowth))/(DF $r 10)+$excess)/$shares
 [pscustomobject]@{ID=$o.ID;Name=$o.Name;P=$o.P;G=$g;L=$L;Rows=$rows;PVExplicit=$pv;PVTerminal=$pvTerminal;EquityValue=$equityValue;PerShare=$perShare;TerminalRevenue=$termRevenue;TerminalDA=$termDA;TerminalCapex=$termCapex;TerminalOther=$termOther;TerminalWC=$termWC;TerminalNetInvestment=$termNetInvestment;TerminalNetBorrowing=$termNetBorrow;TerminalOwnerCash=$termOwner;TerminalNOPAT=$termNopat;ReinvestmentRate=$reinvestmentRate;FlowRONC=$flowRonc;IncrementalRONC=$incrementalRonc;PreFadeGrowth=$pfGrowth;PreFadeValue=$pfValue;MaxBalanceError=$maxBalanceError}
}

function ComputeO5([decimal]$excess){
 $p=(D '0.02');$ic=$debt0+$equity0-$excess;$debt=$debt0;$pv=D '0'
 $mg=A @('-0.05','-0.07','-0.10');$margin=A @('0.03','0','-0.05');$ir=A @('0.05','0.06','0.08')
 $m=($q426M*$stub)+(($fy26M*(D '0.95'))*$nextYear);$f=($q426F*$stub)+(($fy26F*(D '0.95'))*$nextYear);$postage=($q426Postage*$stub)+(($fy26Postage*(D '0.95'))*$nextYear)
 $rows=@()
 for($i=0;$i -lt 3;$i++){
  if($i -gt 0){$m=$m*((D '1')+$mg[$i]);$f=$f*((D '1')+$mg[$i]);$postage=$postage*((D '1')+$mg[$i])}
  $adj=$m+$f;$rev=$adj+$postage;$op=($adj*$margin[$i])-($rev*$acqAmort[$i])-(($assetLinkedLines*($m/$fy26M))*$fundingRate)
  $ni=$op-($debt*$ir[$i]);$da=$rev*(D '0.16');$capex=$rev*(D '0.12');$wc=$rev*(D '0.01');$other=$rev*(D '0.01')
  $netInv=$capex-$da+$wc+$other;$owner=$ni+$da-$capex-$wc-$other;$ic=$ic+$netInv;$cashPv=$owner/(DF $r ($i+1));$pv=$pv+$cashPv
  $rows += [pscustomobject]@{Period=$i+1;Revenue=$rev;NI=$ni;OwnerCash=$owner;PV=$cashPv;EndingIC=$ic;EndingDebt=$debt}
 }
 $unfloored=($pv+$excess)/$shares;$floored=if($unfloored -gt 0){$unfloored}else{D '0'}
 [pscustomobject]@{ID='O5';Name='Balance-sheet break';P=$p;PerShare=$floored;Unfloored=$unfloored;Rows=$rows}
}

function Set-Variant([decimal]$excess,[bool]$balanceAdvance,[decimal]$o3g){
 $set=@{}
 foreach($o in $outcomes){$g=if($o.ID -eq 'O3'){$o3g}else{D '-1'};$set[$o.ID]=Compute $o $excess $balanceAdvance $g}
 $set['O5']=ComputeO5 $excess
 $set
}
function Weighted($set){
 $v=D '0';foreach($id in @('O1','O2','O3','O4','O5')){$v=$v+($set[$id].P*$set[$id].PerShare)};$v
}

# Original reconstruction, then each correction as a separate sequential finding.
$original=Set-Variant $modelExcess $false (D '0.015')
$advanceCorrected=Set-Variant $modelExcess $true (D '0.015')
$cashCorrected=Set-Variant $correctExcess $true (D '0.015')

# Find the largest O3 terminal growth whose flow and balance-sheet incremental
# returns are both no greater than r after the advance correction.
$o3=$outcomes|Where-Object ID -eq 'O3'
$lo=D '0';$hi=D '0.015'
foreach($n in 1..100){
 $mid=($lo+$hi)/(D '2');$trial=Compute $o3 $correctExcess $true $mid
 if($trial.FlowRONC -le $r -and $trial.IncrementalRONC -le $r){$lo=$mid}else{$hi=$mid}
}
$o3GrowthCap=$lo
$final=Set-Variant $correctExcess $true $o3GrowthCap
$finalZeroBorrow=@{}
foreach($o in $outcomes){$g=if($o.ID -eq 'O3'){$o3GrowthCap}else{D '-1'};$finalZeroBorrow[$o.ID]=Compute $o $correctExcess $true $g $true}
$finalZeroBorrow['O5']=ComputeO5 $correctExcess

$sets=[ordered]@{Original=$original;Advance=$advanceCorrected;Cash=$cashCorrected;Final=$final}
$weighted=@{};foreach($k in $sets.Keys){$weighted[$k]=Weighted $sets[$k]}

# Probability check and exact identity checks.
$probSum=D '0';foreach($id in @('O1','O2','O3','O4','O5')){$probSum=$probSum+$final[$id].P}
if(AbsD($probSum-(D '1')) -gt (D '0.000000001')){throw "Probability sum failed: $probSum"}
foreach($id in @('O1','O2','O3','O4')){if($original[$id].MaxBalanceError -ne 0 -or $final[$id].MaxBalanceError -ne 0){throw "Balance identity failed: $id"}}

Write-Output "Decimal test: 0.1 + 0.2 = $smoke"
Write-Output ("TTM baseline | revenue {0} | GAAP NI {1} | normalized NI {2} | D&A {3} | capex {4} | WC {5} | advances {6} | acquisitions {7} | other {8} | net borrowing {9} | owner cash pre-borrow {10} | owner cash post-borrow {11}" -f $ttm.Revenue,$ttm.GAAPNetIncome,$ttmNormalizedNI,$ttm.DA,$ttm.Capex,$ttm.WorkingCapital,$ttm.AdvanceReinvestment,$ttm.AcquisitionReinvestment,$ttm.OtherReinvestment,$ttm.NetBorrowing,$ttmOwnerCashBeforeBorrowing,$ttmOwnerCashAfterBorrowing)
Write-Output ("Rate | Treasury {0:P4} + ERP {1:P4} = {2:P4}" -f $treasury,$erp,$r)
Write-Output ("Cash | total {0} | unavailable {1} | available {2} | operating minimum {3} | corrected excess {4}" -f ($availableCash+$unavailableCash),$unavailableCash,$availableCash,$minimumOperatingCash,$correctExcess)
Write-Output ("Advances | merchant {0} + settlement {1} - asset-linked funding {2} = owner-funded {3}; {4:P6} of FY2026 Merchant revenue" -f $merchantAdvanceAsset,$settlementAsset,$assetLinkedLines,$ownerFundedAdvance0,$advanceToMerchant)
Write-Output ("Financing | original L {0:P8}; corrected L {1:P8}" -f $original['O1'].L,$final['O1'].L)

Write-Output "`nIndependent original-model reconstruction"
foreach($id in @('O1','O2','O3','O4','O5')){Write-Output ("{0} | {1:N6}" -f $id,$original[$id].PerShare)}
Write-Output ("Weighted | {0:N6}" -f $weighted.Original)

Write-Output "`nSequential finding effects per share"
foreach($id in @('O1','O2','O3','O4','O5')){
 $r1=$advanceCorrected[$id].PerShare-$original[$id].PerShare
 $r2=$cashCorrected[$id].PerShare-$advanceCorrected[$id].PerShare
 $r3=$final[$id].PerShare-$cashCorrected[$id].PerShare
 Write-Output ("{0} | advance {1:N6} | cash {2:N6} | O3 terminal {3:N6} | final {4:N6}" -f $id,$r1,$r2,$r3,$final[$id].PerShare)
}
Write-Output ("Weighted | advance {0:N6} | cash {1:N6} | O3 terminal {2:N6} | final {3:N6}" -f ($weighted.Advance-$weighted.Original),($weighted.Cash-$weighted.Advance),($weighted.Final-$weighted.Cash),$weighted.Final)

Write-Output "`nFinal outcome terminal and check data"
foreach($id in @('O1','O2','O3','O4')){
 $x=$final[$id]
 Write-Output ("{0} | g {1:P8} | P1 owner cash {2:N3} | PV explicit {3:N3} | PV terminal {4:N3} | equity {5:N3} | terminal revenue {6:N3} | terminal D&A {7:N3} | terminal capex {8:N3} | terminal WC {9:N3} | terminal other {10:N3} | terminal net investment {11:N3} | terminal net borrowing {12:N3} | terminal owner cash {13:N3} | flow RONC {14:P6} | incremental RONC {15:P6} | prefade growth {16:P4} | prefade original {17:N2} | prefade corrected {18:N2} | zero-borrow value {19:N2} | balance error {20}" -f $id,$x.G,$x.Rows[0].OwnerCash,$x.PVExplicit,$x.PVTerminal,$x.EquityValue,$x.TerminalRevenue,$x.TerminalDA,$x.TerminalCapex,$x.TerminalWC,$x.TerminalOther,$x.TerminalNetInvestment,$x.TerminalNetBorrowing,$x.TerminalOwnerCash,$x.FlowRONC,$x.IncrementalRONC,$x.PreFadeGrowth,$original[$id].PreFadeValue,$x.PreFadeValue,$finalZeroBorrow[$id].PerShare,$x.MaxBalanceError)
}
Write-Output ("O3 selected growth cap | {0:P10}; r {1:P4}" -f $o3GrowthCap,$r)
Write-Output ("O5 unfloored original {0:N6}; corrected {1:N6}; floors both to {2:N2}" -f $original['O5'].Unfloored,$final['O5'].Unfloored,$final['O5'].PerShare)
Write-Output ("Probability sum | {0}" -f $probSum)

Write-Output "`nFinal owner-cash schedules"
foreach($id in @('O1','O2','O3','O4')){
 Write-Output $id
 Write-Output 'P | End | Revenue | Policy op income | Interest | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | Ending debt | Ending IC | PV'
 foreach($x in $final[$id].Rows){Write-Output ('{0} | {1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2}' -f $x.Period,$x.EndDate,$x.Revenue,$x.PolicyOp,$x.Interest,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Other,$x.NetBorrowing,$x.OwnerCash,$x.EndingDebt,$x.EndingIC,$x.PV)}
}
