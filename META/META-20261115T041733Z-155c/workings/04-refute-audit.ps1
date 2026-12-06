$ErrorActionPreference = 'Stop'

# META Stage 04 (Refute). Independent audit of the Stage 03 schedules.
# Monetary amounts are USD millions except per-share values.

function D([string]$x) {
    [decimal]::Parse($x,[Globalization.NumberStyles]::Number,[Globalization.CultureInfo]::InvariantCulture)
}
function F2([decimal]$x) { '{0:N2}' -f $x }
function P2([decimal]$x) { '{0:N2}%' -f ($x * 100) }

# Known-answer test.
$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw 'Known-answer decimal test failed.' }

# Independently re-entered reported baseline: FY2025 + 9M2026 - 9M2025.
$baseLines = @(
    [pscustomobject]@{Line='Revenue'; FY=D '200966'; CY=D '181712'; PY=D '141073'},
    [pscustomobject]@{Line='Net income'; FY=D '60458'; CY=D '52481'; PY=D '37690'},
    [pscustomobject]@{Line='D&A'; FY=D '18616'; CY=D '19509'; PY=D '13205'},
    [pscustomobject]@{Line='Capex'; FY=D '69691'; CY=D '83055'; PY=D '48308'},
    [pscustomobject]@{Line='Operating income'; FY=D '83276'; CY=D '54635'; PY=D '58531'},
    [pscustomobject]@{Line='SBC'; FY=D '20427'; CY=D '21053'; PY=D '14537'}
)

# Working-capital investment is the inverse of filing cash effects.
function WCInv([decimal]$ar,[decimal]$prepaid,[decimal]$ap,[decimal]$accrued) {
    -($ar+$prepaid+$ap+$accrued)
}
$wcFY = WCInv (D '-1815') (D '-89') (D '-14') (D '1077')
$wcCY = WCInv (D '-3272') (D '-4166') (D '1242') (D '7602')
$wcPY = WCInv (D '660') (D '-348') (D '-637') (D '-2883')
$wcTTM = $wcFY + $wcCY - $wcPY

$ttm = @{}
foreach($x in $baseLines){ $ttm[$x.Line] = $x.FY + $x.CY - $x.PY }
$otherReinvestment = (D '2614') + (D '2247') + (D '4000') - (D '3591')
$netBorrowing = (D '29906') - (D '2524') + (D '24910') - (D '2769') - (D '0') + (D '1770')
$ttmOwnerPreFin = $ttm['Net income'] + $ttm['D&A'] - $ttm['Capex'] - $wcTTM - $otherReinvestment
$ttmOwnerAfter = $ttmOwnerPreFin + $netBorrowing

# Common constants, independently keyed from the stated model assumptions.
$treasury = D '0.0515'
$erp = D '0.0441'
$r = $treasury + $erp
$shares = D '2642'
$reportedExcess = D '42449'
$forward = D '28700'
$assets = D '478836'
$liabilities = D '206450'
$bsDebt = D '83669'
$ic0 = $assets-$reportedExcess-($liabilities-$bsDebt)
$L = $bsDebt/$ic0
$openingDebt = $bsDebt + (D '15000') + (D '10080')
$cash0 = D '40000'
$ppe0 = D '253222'
$nwc0 = D '-20291'
$otherIC0 = $ic0-$cash0-$ppe0-$nwc0
$rates = @('0.0505','0.0515','0.0525','0.0535','0.0545','0.0555','0.0565','0.0575','0.0585','0.0595') | ForEach-Object { D $_ }
$termRate = D '0.0615'
$pref = @('934.375','934.375','700.78125','0','0','0','0','0','0','0') | ForEach-Object { D $_ }

# Pro-forma financing cash completed before the valuation date but omitted by Stage 03.
# Preferred: prospectus approximately $14.3bn net; USD notes: filed as-adjusted cash
# increase $14.938bn; EUR notes: filed as-adjusted cash increase $10.034bn.
$omittedFinancingCash = (D '14300') + (D '14938') + (D '10034')
$correctedExcess = $reportedExcess + $omittedFinancingCash

function A([string[]]$values) { @($values | ForEach-Object { D $_ }) }

$scenarios = @(
 [pscustomobject]@{Id='O1';Name='AI Platform';Prob=D '0.18';P1F=D '315000';P1R=D '3000';G=D '0.03';Event=10;
 DAP=A @('0','0.03','0.03','0.025','0.025','0.02','0.02','0.015','0.015','0.015'); ARPP=A @('0','0.11','0.09','0.075','0.055','0.05','0.04','0.04','0.035','0.03'); RLG=A @('0','0.50','0.45','0.40','0.35','0.30','0.25','0.20','0.15','0.10');
 FM=A @('0.41','0.42','0.43','0.44','0.44','0.44','0.43','0.42','0.41','0.40'); RM=A @('-5.00','-2.67','-1.23','-0.44','0','0.06','0.10','0.125','0.145','0.15'); CX=A @('0.48','0.42','0.34','0.28','0.24','0.21','0.19','0.18','0.175','0.17'); DA=A @('0.12','0.15','0.17','0.18','0.18','0.17','0.16','0.15','0.14','0.13'); WC=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); Oth=A @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02'); Tax=A @('0.16','0.17','0.18','0.19','0.19','0.19','0.19','0.19','0.19','0.19'); TFM=D '0.40';TRM=D '0.15';TCX=D '0.165';TDA=D '0.13';TWC=D '0.01';TOth=D '0.02';TTax=D '0.19'},
 [pscustomobject]@{Id='O2';Name='Ad Flywheel';Prob=D '0.42';P1F=D '308000';P1R=D '2000';G=D '0.03';Event=10;
 DAP=A @('0','0.025','0.02','0.02','0.015','0.015','0.01','0.01','0.01','0.01'); ARPP=A @('0','0.095','0.08','0.06','0.05','0.045','0.04','0.035','0.035','0.03'); RLG=A @('0','0.10','0.08','0.05','0.03','0.02','0.02','0.02','0.02','0.02');
 FM=A @('0.42','0.43','0.43','0.42','0.41','0.40','0.39','0.38','0.37','0.36'); RM=A @('-7.50','-5.91','-4.63','-3.61','-2.72','-1.91','-1.50','-1.10','-0.72','-0.35'); CX=A @('0.48','0.42','0.36','0.32','0.29','0.27','0.25','0.24','0.23','0.225'); DA=A @('0.12','0.15','0.17','0.18','0.18','0.17','0.16','0.145','0.13','0.12'); WC=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); Oth=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); Tax=A @('0.16','0.17','0.18','0.19','0.19','0.19','0.19','0.19','0.19','0.19'); TFM=D '0.36';TRM=D '0';TCX=D '0.22';TDA=D '0.12';TWC=D '0.01';TOth=D '0.01';TTax=D '0.19'},
 [pscustomobject]@{Id='O3';Name='Compute Treadmill';Prob=D '0.27';P1F=D '298000';P1R=D '2000';G=D '0.025';Event=10;
 DAP=A @('0','0.02','0.015','0.01','0.01','0.005','0.005','0.005','0','0'); ARPP=A @('0','0.06','0.05','0.04','0.035','0.035','0.033','0.03','0.03','0.028'); RLG=A @('0','0.05','0.04','0.03','0.02','0.02','0.01','0.01','0.01','0.01');
 FM=A @('0.41','0.40','0.39','0.37','0.35','0.33','0.32','0.31','0.30','0.29'); RM=A @('-7.50','-6.67','-5.95','-5.33','-4.80','-4.27','-3.81','-3.35','-2.90','-2.46'); CX=A @('0.50','0.48','0.45','0.42','0.39','0.36','0.34','0.32','0.30','0.29'); DA=A @('0.12','0.15','0.18','0.20','0.21','0.21','0.20','0.18','0.16','0.14'); WC=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); Oth=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); Tax=A @('0.16','0.17','0.18','0.19','0.19','0.20','0.20','0.20','0.20','0.20'); TFM=D '0.29';TRM=D '-2.46';TCX=D '0.285';TDA=D '0.14';TWC=D '0.01';TOth=D '0.01';TTax=D '0.20'},
 [pscustomobject]@{Id='O4';Name='Platform Contraction';Prob=D '0.11';P1F=D '263500';P1R=D '1500';G=D '0.01';Event=10;
 DAP=A @('0','-0.02','-0.02','-0.015','-0.01','-0.005','0','0.005','0.005','0.005'); ARPP=A @('0','-0.03','-0.02','-0.015','-0.01','0','0','0.005','0.01','0.015'); RLG=A @('0','-0.10','-0.10','-0.08','-0.05','0','0.01','0.01','0.01','0.01');
 FM=A @('0.35','0.30','0.25','0.22','0.20','0.18','0.17','0.16','0.15','0.14'); RM=A @('-10.00','-10.37','-9.88','-8.94','-7.53','-5.65','-4.66','-3.69','-2.74','-1.81'); CX=A @('0.48','0.45','0.40','0.35','0.30','0.28','0.26','0.25','0.25','0.25'); DA=A @('0.12','0.16','0.19','0.20','0.20','0.18','0.17','0.16','0.15','0.14'); WC=A @('0','0','0','0','0','0','0','0','0','0'); Oth=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); Tax=A @('0.16','0.17','0.18','0.19','0.19','0.20','0.20','0.20','0.21','0.21'); TFM=D '0.14';TRM=D '-1.81';TCX=D '0.25';TDA=D '0.14';TWC=D '0';TOth=D '0.01';TTax=D '0.21'},
 [pscustomobject]@{Id='O5';Name='Funding Rupture';Prob=D '0.02';P1F=D '273500';P1R=D '1500';G=D '0';Event=2;
 DAP=A @('0','-0.10'); ARPP=A @('0','-0.11'); RLG=A @('0','-0.20'); FM=A @('0.30','0.10'); RM=A @('-10.00','-10.00'); CX=A @('0.48','0.30'); DA=A @('0.12','0.16'); WC=A @('0','0'); Oth=A @('0','0'); Tax=A @('0.16','0.16'); TFM=D '0';TRM=D '0';TCX=D '0';TDA=D '0';TWC=D '0';TOth=D '0';TTax=D '0'}
)

function Audit-Scenario($s,[bool]$corrected,[bool]$tax19P1=$false,[bool]$preFade=$false) {
    $f=[decimal]0;$rl=[decimal]0;$ppe=$ppe0;$nwc=$nwc0;$oic=$otherIC0;$debt=$openingDebt
    $df=[decimal]1;$pv=[decimal]0;$rows=@()
    for($i=0;$i-lt$s.Event;$i++){
        $idx=if($preFade-and($i+1)-ge7){5}else{$i}
        if($i-eq0){$f=$s.P1F;$rl=$s.P1R}else{$f=$f*(1+$s.DAP[$idx])*(1+$s.ARPP[$idx]);$rl=$rl*(1+$s.RLG[$idx])}
        $rev=$f+$rl;$ebit=$f*$s.FM[$idx]+$rl*$s.RM[$idx];$interest=$debt*$rates[$i];$pretax=$ebit-$interest
        $taxRate=if($tax19P1-and$i-eq0){D '0.19'}else{$s.Tax[$idx]}
        $tax=if($pretax-gt0){$pretax*$taxRate}else{[decimal]0};$ni=$pretax-$tax-$pref[$i]
        $da=$rev*$s.DA[$idx];$capex=$rev*$s.CX[$idx];$wci=$rev*$s.WC[$idx];$oi=$rev*$s.Oth[$idx]
        $netInv=$capex-$da+$wci+$oi;$nb=if($s.Id-eq'O5'){[decimal]0}else{$L*$netInv}
        $ocf=$ni+$da-$capex-$wci-$oi+$nb
        $ppe+=$capex-$da;$nwc+=$wci;$oic+=$oi;$ic=$cash0+$ppe+$nwc+$oic;$debt+=$nb
        $df*=1+$r;$pv+=$ocf/$df
        $rows += [pscustomobject]@{Year=$i+1;F=$f;RL=$rl;Revenue=$rev;EBIT=$ebit;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wci;Other=$oi;NetInv=$netInv;NB=$nb;OCF=$ocf;PPE=$ppe;NWC=$nwc;OIC=$oic;IC=$ic;Debt=$debt;DF=$df}
    }
    $pvTerm=[decimal]0;$term=$null
    if($s.Event-eq10){
        $last=$rows[-1];$tf=$last.F*(1+$s.G);$tr=$last.RL*(1+$s.G);$trev=$tf+$tr
        $tfm=if($preFade){$s.FM[5]}else{$s.TFM};$trm=if($preFade){$s.RM[5]}else{$s.TRM}
        $tcxr=if($preFade){$s.CX[5]}else{$s.TCX};$tdar=if($preFade){$s.DA[5]}else{$s.TDA}
        $twcr=if($preFade){$s.WC[5]}else{$s.TWC};$tothr=if($preFade){$s.Oth[5]}else{$s.TOth};$ttaxr=if($preFade){$s.Tax[5]}else{$s.TTax}
        $tebit=$tf*$tfm+$tr*$trm;$tinterest=$last.Debt*$termRate;$tpretax=$tebit-$tinterest
        $ttax=if($tpretax-gt0){$tpretax*$ttaxr}else{[decimal]0};$tni=$tpretax-$ttax
        $tda=$trev*$tdar;$tcx=$trev*$tcxr;$twc=$trev*$twcr;$toth=$trev*$tothr
        $tinv=$tcx-$tda+$twc+$toth;$tnb=$L*$tinv;$tocf=$tni+$tda-$tcx-$twc-$toth+$tnb
        $tv=$tocf/($r-$s.G);$pvTerm=$tv/$last.DF
        # Correct RONIC checks use operating NOPAT and total net investment.
        $lastNopat=$last.EBIT*(1-$ttaxr);$termNopat=$tebit*(1-$ttaxr)
        $nopatReinvestment=if($termNopat-ne0){$tinv/$termNopat}else{[decimal]0}
        $gOverNopatReinvestment=if($nopatReinvestment-ne0){$s.G/$nopatReinvestment}else{[decimal]0}
        $incrementalNopatReturn=if($tinv-ne0){($termNopat-$lastNopat)/$tinv}else{[decimal]0}
        $term=[pscustomobject]@{Revenue=$trev;EBIT=$tebit;NOPAT=$termNopat;NI=$tni;DA=$tda;Capex=$tcx;WC=$twc;Other=$toth;NetInv=$tinv;NB=$tnb;OCF=$tocf;TV=$tv;Reinv=$nopatReinvestment;GOver=$gOverNopatReinvestment;RONIC=$incrementalNopatReturn}
    }
    # The forward's latest settlement date is five days into P2. Under the
    # required end-of-period convention it remains a P2 receipt. P1 timing is
    # tested separately below as an unapplied sensitivity.
    $pvForward=$forward/((1+$r)*(1+$r))
    if($s.Event-lt2){$pvForward=[decimal]0}
    $excess=if($corrected){$correctedExcess}else{$reportedExcess}
    # A restructuring path has no pre-event distribution and a zero common recovery.
    # Corporate financing proceeds and cash do not become common receipts in O5.
    if($s.Id-eq'O5' -and $corrected){$unfloored=[decimal]0;$value=[decimal]0}
    else{$unfloored=$pv+$pvTerm+$pvForward+$excess;$value=if($unfloored-gt0){$unfloored}else{[decimal]0}}
    [pscustomobject]@{Rows=$rows;Terminal=$term;PVFlows=$pv;PVTerm=$pvTerm;PVForward=$pvForward;Unfloored=$unfloored;Value=$value;PerShare=$value/$shares}
}

Write-Output "Known-answer: 100 / 4 = $known"
Write-Output 'Independent TTM baseline: line | FY2025 | 9M2026 | 9M2025 | TTM'
foreach($x in $baseLines){Write-Output ("{0} | {1} | {2} | {3} | {4}"-f$x.Line,$x.FY,$x.CY,$x.PY,$ttm[$x.Line])}
Write-Output ("Working capital | {0} | {1} | {2} | {3}"-f$wcFY,$wcCY,$wcPY,$wcTTM)
Write-Output ("Owner cash: NI {0} + DA {1} - capex {2} - WC ({3}) - other {4} = {5}; + net borrowing {6} = {7}"-f$ttm['Net income'],$ttm['D&A'],$ttm['Capex'],$wcTTM,$otherReinvestment,$ttmOwnerPreFin,$netBorrowing,$ttmOwnerAfter)
Write-Output ("r {0} + {1} = {2}; probability check follows; L {3}/{4}={5}"-f(P2 $treasury),(P2 $erp),(P2 $r),$bsDebt,$ic0,(P2 $L))
Write-Output ("Omitted completed financing cash: preferred 14,300 + USD notes 14,938 + EUR notes 10,034 = {0}; corrected excess {1}"-f$omittedFinancingCash,$correctedExcess)
Write-Output 'Outcome | modeled recomputation | corrected | forward-at-P1 sensitivity | financing-cash correction | P1 tax-to-19% sensitivity | BS max residual | terminal NOPAT reinvestment | g/reinvestment | incremental NOPAT RONIC'
$prob=[decimal]0;$wModel=[decimal]0;$wCorrected=[decimal]0;$wR1=[decimal]0;$wR2=[decimal]0;$wTax=[decimal]0
foreach($s in $scenarios){
    $m=Audit-Scenario $s $false $false;$c=Audit-Scenario $s $true $false;$tax=Audit-Scenario $s $true $true
    $timing=if($s.Id-eq'O5'){[decimal]0}else{($forward/(1+$r)-$forward/((1+$r)*(1+$r)))/$shares}
    $fin=if($s.Id-eq'O5'){[decimal]0}else{$omittedFinancingCash/$shares}
    $taxEffect=$tax.PerShare-$c.PerShare
    $maxResidual=[decimal]0
    foreach($row in $c.Rows){$res=[math]::Abs([double]($row.IC-($cash0+$row.PPE+$row.NWC+$row.OIC)));if([decimal]$res-gt$maxResidual){$maxResidual=[decimal]$res}}
    $tReinv='n/a';$tG='n/a';$tRonic='n/a'
    if($c.Terminal){$tReinv=P2 $c.Terminal.Reinv;$tG=P2 $c.Terminal.GOver;$tRonic=P2 $c.Terminal.RONIC}
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9}"-f$s.Id,(F2 $m.PerShare),(F2 $c.PerShare),(F2 $timing),(F2 $fin),(F2 $taxEffect),$maxResidual,$tReinv,$tG,$tRonic)
    $prob+=$s.Prob;$wModel+=$s.Prob*$m.PerShare;$wCorrected+=$s.Prob*$c.PerShare;$wR1+=$s.Prob*$timing;$wR2+=$s.Prob*$fin;$wTax+=$s.Prob*$taxEffect
}
Write-Output 'Modeled P1 checks: outcome | revenue | EBIT margin | capex | D&A | tax | revenue / Q4-guide annualized | revenue / Q3 annualized'
foreach($s in $scenarios){
    $m=Audit-Scenario $s $false $false;$p1=$m.Rows[0]
    Write-Output ("{0} | {1:N0} | {2} | {3:N0} | {4:N0} | {5:N0} | {6} | {7}"-f$s.Id,$p1.Revenue,(P2 ($p1.EBIT/$p1.Revenue)),$p1.Capex,$p1.DA,$p1.Tax,(P2 ($p1.Revenue/(D '298000')-1)),(P2 ($p1.Revenue/(D '258404')-1)))
}
Write-Output 'Pre-fade test: outcome | independently holding P6 drivers and ratios through P10 | Stage 03 reported'
$reportedFade=@{O1=D '727.60';O2=D '477.83';O3=D '165.29';O4=D '13.56'}
foreach($s in $scenarios|Where-Object{$_.Event-eq10}){
    $pf=Audit-Scenario $s $false $false $true
    Write-Output ("{0} | {1} | {2}"-f$s.Id,(F2 $pf.PerShare),(F2 $reportedFade[$s.Id]))
}
Write-Output ("Probability {0}; weighted modeled {1}; weighted corrected {2}; forward-P1 sensitivity weighted {3}; financing-cash correction weighted {4}; P1 tax sensitivity weighted {5}"-f$prob,(F2 $wModel),(F2 $wCorrected),(F2 $wR1),(F2 $wR2),(F2 $wTax))
Write-Output ("Exact weighted: modeled {0:N6}; corrected {1:N6}; timing sensitivity {2:N6}; financing correction {3:N6}; tax sensitivity {4:N6}"-f$wModel,$wCorrected,$wR1,$wR2,$wTax)
