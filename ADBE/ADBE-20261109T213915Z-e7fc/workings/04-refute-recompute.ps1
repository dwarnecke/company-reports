# Adobe Inc. (ADBE) refute-stage independent recomputation
# Units: USD millions except per-share values, shares (millions), and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function DF([decimal]$rate,[int]$n) {
    $a=@(); [decimal]$f=1
    foreach($i in 1..$n){$f*=(1+$rate);$a+=(1/$f)}
    return ,$a
}
function Eq([string]$label,[decimal]$actual,[decimal]$expected){
    if($actual-ne$expected){throw "$label actual=$actual expected=$expected"}
}
function Near([string]$label,[decimal]$actual,[decimal]$expected,[decimal]$tolerance){
    if([math]::Abs($actual-$expected)-gt$tolerance){throw "$label actual=$actual expected=$expected tolerance=$tolerance"}
}

# Required known arithmetic check.
Eq 'known arithmetic' ((D '100')+(D '25')-(D '10')) (D '115')
Write-Output 'Known arithmetic: 100 + 25 - 10 = 115 (PASS)'

# Independently re-derived trailing inputs.
$ttmRevenue=(D '23769')+(D '19776')-(D '17575')
$ttmNetIncome=(D '7130')+(D '5428')-(D '5274')
$ttmDA=(D '818')+(D '582')-(D '634')
$ttmCapex=(D '179')+(D '180')-(D '145')
$ttmWC=(D '-605')+(D '274')-(D '136')
$ttmSBC=(D '1942')+(D '1582')-(D '1453')
Eq 'TTM revenue' $ttmRevenue (D '25970')
Eq 'TTM net income' $ttmNetIncome (D '7284')
Eq 'TTM D&A' $ttmDA (D '766')
Eq 'TTM capex' $ttmCapex (D '214')
Eq 'TTM working-capital investment' $ttmWC (D '-467')
Eq 'TTM SBC' $ttmSBC (D '2071')
Write-Output "TTM: revenue=$ttmRevenue; NI=$ttmNetIncome; DA=$ttmDA; capex=$ttmCapex; WC investment=$ttmWC; SBC=$ttmSBC"

$valuationDate=[datetime]'2026-11-09'
$shares=D '389.7'; $excessAssets=D '2299'; $openingDebt=D '6363'; $bookEquity=D '11764'
$oldIC=$bookEquity+$openingDebt-(D '2639')
$correctIC=$bookEquity+$openingDebt-$excessAssets
$oldL=$openingDebt/$oldIC; $correctL=$openingDebt/$correctIC
$oldR=(D '0.0486')+(D '0.0441'); $correctR=(D '0.0488')+(D '0.0441')
Eq 'old IC' $oldIC (D '15488'); Eq 'correct IC' $correctIC (D '15828')
Eq 'old r' $oldR (D '0.0927'); Eq 'correct r' $correctR (D '0.0929')
Write-Output ("Constants: old r={0:P6}; corrected r={1:P6}; old IC={2}; corrected IC={3}; old L={4:P8}; corrected L={5:P8}" -f $oldR,$correctR,$oldIC,$correctIC,$oldL,$correctL)

$openCM=D '17822'; $openBP=D '7258'; $openOther=D '890'; $openRevenue=$openCM+$openBP+$openOther
Eq 'opening revenue' $openRevenue (D '25970')
$interest=@('0.042','0.045','0.048','0.050','0.050','0.050','0.050','0.050','0.050','0.050')|%{D $_}
$tax=@('0.225','0.226','0.227','0.228','0.229','0.230','0.230','0.230','0.230','0.230')|%{D $_}

function DecArray([string]$s){return ,($s.Split(',')|%{D $_})}
$paths=[ordered]@{
 A=[ordered]@{Name='AI Platform';P=D '0.270';CG=DecArray '0.120,0.130,0.130,0.120,0.100,0.090,0.080,0.070,0.060,0.050';DG=DecArray '0.150,0.140,0.130,0.120,0.100,0.090,0.080,0.070,0.060,0.050';OG=DecArray '0.000,0.000,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010';OM=DecArray '0.355,0.370,0.382,0.390,0.398,0.402,0.404,0.402,0.400,0.398';DA=DecArray '0.030,0.029,0.028,0.027,0.026,0.026,0.025,0.025,0.025,0.025';CX=DecArray '0.012,0.013,0.014,0.015,0.015,0.015,0.014,0.014,0.013,0.013';OR=DecArray '0.006,0.008,0.010,0.012,0.012,0.011,0.010,0.009,0.008,0.007';AI=DecArray '0.050,0.080,0.110,0.140,0.170,0.200,0.230,0.250,0.270,0.280';g=D '0.030';ronic='r'}
 B=[ordered]@{Name='Workflow Franchise';P=D '0.460';CG=DecArray '0.090,0.090,0.080,0.080,0.070,0.060,0.055,0.050,0.045,0.040';DG=DecArray '0.110,0.100,0.090,0.080,0.070,0.060,0.055,0.050,0.045,0.040';OG=DecArray '-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020';OM=DecArray '0.352,0.360,0.367,0.372,0.375,0.375,0.372,0.369,0.366,0.363';DA=DecArray '0.030,0.029,0.028,0.027,0.027,0.027,0.027,0.027,0.027,0.027';CX=DecArray '0.010,0.011,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012';OR=DecArray '0.004,0.005,0.006,0.007,0.007,0.007,0.006,0.006,0.005,0.005';AI=DecArray '0.040,0.050,0.060,0.070,0.080,0.090,0.100,0.100,0.110,0.110';g=D '0.030';ronic='r'}
 C=[ordered]@{Name='Professional Erosion';P=D '0.150';CG=DecArray '0.030,0.000,-0.040,-0.050,-0.040,-0.020,0.000,0.010,0.020,0.030';DG=DecArray '0.120,0.100,0.090,0.080,0.070,0.060,0.050,0.050,0.040,0.040';OG=DecArray '-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030';OM=DecArray '0.330,0.315,0.295,0.275,0.270,0.270,0.275,0.280,0.285,0.290';DA=DecArray '0.030,0.030,0.031,0.032,0.032,0.032,0.031,0.031,0.030,0.030';CX=DecArray '0.010,0.010,0.011,0.011,0.011,0.011,0.011,0.011,0.011,0.011';OR=DecArray '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003';AI=DecArray '0.040,0.050,0.050,0.050,0.050,0.050,0.050,0.050,0.050,0.050';g=D '0.025';ronic='r'}
 D=[ordered]@{Name='Document Displacement';P=D '0.055';CG=DecArray '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.035,0.035';DG=DecArray '0.030,0.000,-0.050,-0.060,-0.050,-0.020,0.000,0.010,0.020,0.030';OG=DecArray '-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030';OM=DecArray '0.340,0.325,0.310,0.295,0.290,0.292,0.296,0.300,0.305,0.310';DA=DecArray '0.030,0.030,0.030,0.031,0.031,0.031,0.030,0.030,0.030,0.030';CX=DecArray '0.010,0.010,0.010,0.011,0.011,0.011,0.011,0.011,0.011,0.011';OR=DecArray '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003';AI=DecArray '0.040,0.050,0.060,0.060,0.070,0.070,0.080,0.080,0.080,0.080';g=D '0.025';ronic='r'}
 E=[ordered]@{Name='Dual Displacement';P=D '0.060';CG=DecArray '0.000,-0.040,-0.060,-0.060,-0.040,-0.020,-0.010,0.000,0.010,0.010';DG=DecArray '0.000,-0.050,-0.080,-0.070,-0.050,-0.030,-0.010,0.000,0.010,0.010';OG=DecArray '-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050';OM=DecArray '0.280,0.240,0.200,0.170,0.150,0.150,0.155,0.160,0.170,0.180';DA=DecArray '0.032,0.034,0.036,0.038,0.040,0.040,0.040,0.039,0.038,0.037';CX=DecArray '0.009,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008';OR=DecArray '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002';AI=DecArray '0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030';g=D '0.010';ronic='0.070'}
}
$restoredOR=@{A=D '0.015';B=D '0.010';C=D '0.005';D=D '0.005';E=D '0.000'}

function X($path,[string]$field,[int]$i,[bool]$hold){
    if($hold-and$i-ge 5){return [decimal]$path[$field][4]}
    return [decimal]$path[$field][$i]
}

function Run([string]$id,[decimal]$rate,[decimal]$ic,[decimal]$lev,[bool]$restoreOR,[bool]$componentP1,[bool]$hold=$false,[bool]$zeroBorrow=$false){
 $p=$paths[$id];$dfs=DF $rate 10;$rows=@();[decimal]$cm=$openCM;[decimal]$bp=$openBP;[decimal]$other=$openOther
 [decimal]$priorRev=$openRevenue;[decimal]$debt=$openingDebt;[decimal]$capital=$ic;[decimal]$pv=0
 [decimal]$cmPeak=$openCM;[decimal]$bpPeak=$openBP;[int]$cmStreak=0;[int]$bpStreak=0;[int]$cmTrig=0;[int]$bpTrig=0
 foreach($i in 0..9){
  $cg=X $p CG $i $hold;$dg=X $p DG $i $hold;$og=X $p OG $i $hold;$om=X $p OM $i $hold;$dap=X $p DA $i $hold;$cxp=X $p CX $i $hold
  $orp=if($restoreOR){$restoredOR[$id]}else{X $p OR $i $hold}
  if($i-eq 0-and$componentP1){
   # 18/91 of guided Q4 plus a 347-day annualized Q4 base with one-half the annual path change.
   $cm=(D '4680')*(D '18')/(D '91')+(D '4680')*4*(D '347')/(D '365')*(1+$cg/2)
   $bp=(D '1940')*(D '18')/(D '91')+(D '1940')*4*(D '347')/(D '365')*(1+$dg/2)
   $other=(D '205')*(D '18')/(D '91')+(D '205')*4*(D '347')/(D '365')*(1+$og/2)
  } else {$cm*=(1+$cg);$bp*=(1+$dg);$other*=(1+$og)}
  [decimal]$rev=$cm+$bp+$other;[decimal]$oi=$rev*$om;[decimal]$int=$debt*$interest[$i];[decimal]$pretax=$oi-$int
  [decimal]$taxCash=if($pretax-gt 0){$pretax*$tax[$i]}else{0};[decimal]$ni=$pretax-$taxCash
  [decimal]$da=$rev*$dap;[decimal]$capex=$rev*$cxp;[decimal]$wc=(D '-0.10')*($rev-$priorRev);[decimal]$or=$rev*$orp
  [decimal]$netInv=$capex-$da+$wc+$or;[decimal]$borrow=if($zeroBorrow){0}else{$lev*$netInv}
  [decimal]$ocf=$ni+$da-$capex-$wc-$or+$borrow;$capital+=$netInv;$debt+=$borrow;[decimal]$equity=$capital-$debt
  Near "balance $id P$($i+1)" ($debt+$equity) $capital (D '0.000000000001')
  [decimal]$pvcf=$ocf*$dfs[$i];$pv+=$pvcf
  if($cg-lt 0){$cmStreak++}else{$cmStreak=0};if($dg-lt 0){$bpStreak++}else{$bpStreak=0}
  if($cm-gt$cmPeak){$cmPeak=$cm};if($bp-gt$bpPeak){$bpPeak=$bp}
  [int]$cmCause=if(($id-eq'C'-or$id-eq'E')-and$i-ge2){1}else{0};[int]$bpCause=if(($id-eq'D'-or$id-eq'E')-and$i-ge2){1}else{0}
  if($cmStreak-ge2-and$cmCause){$cmTrig=1};if($bpStreak-ge2-and$bpCause){$bpTrig=1}
  [int]$cmTest=if($cmTrig-and$cm-lt$cmPeak){1}else{0};[int]$bpTest=if($bpTrig-and$bp-lt$bpPeak){1}else{0}
  [int]$aiTest=if($id-eq'A'-and$i-ge4-and$p.AI[$i]-ge(D '0.15')-and$ocf/$rev-ge(D '0.30')){1}else{0}
  $rows+=[pscustomobject]@{Period=$i+1;End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');CM=$cm;BP=$bp;Other=$other;Revenue=$rev;Growth=$rev/$priorRev-1;OM=$om;OI=$oi;Interest=$int;Tax=$taxCash;NI=$ni;DA=$da;Capex=$capex;WC=$wc;OtherReinv=$or;NetInv=$netInv;Borrow=$borrow;OCF=$ocf;OCFMargin=$ocf/$rev;IC=$capital;Debt=$debt;Equity=$equity;DF=$dfs[$i];PV=$pvcf;CMTest=$cmTest;BPTest=$bpTest;AITest=$aiTest}
  $priorRev=$rev
 }
 $last=$rows[-1];[decimal]$g=$p.g;[decimal]$ronic=if($p.ronic-eq'r'){$rate}else{D $p.ronic}
 [decimal]$termRev=$last.Revenue*(1+$g);[decimal]$termOI=$termRev*$last.OM;[decimal]$baseNopat=$last.OI*(1-$tax[9]);[decimal]$rr=$g/$ronic;[decimal]$termNetInv=$baseNopat*$rr
 [decimal]$termDA=$termRev*($last.DA/$last.Revenue);[decimal]$termCapex=$termRev*($last.Capex/$last.Revenue);[decimal]$termWC=(D '-0.10')*($termRev-$last.Revenue)
 [decimal]$termOR=$termNetInv-($termCapex-$termDA+$termWC);[decimal]$termInterest=$last.Debt*(D '0.050');[decimal]$termPretax=$termOI-$termInterest
 [decimal]$termTax=if($termPretax-gt0){$termPretax*$tax[9]}else{0};[decimal]$termNI=$termPretax-$termTax;[decimal]$termBorrow=if($zeroBorrow){0}else{$lev*$termNetInv}
 [decimal]$termOCF=$termNI+$termDA-$termCapex-$termWC-$termOR+$termBorrow;[decimal]$tv=$termOCF/($rate-$g);[decimal]$pvTV=$tv*$dfs[9]
 [decimal]$eq=$pv+$pvTV+$excessAssets;[decimal]$per=$eq/$shares
 [decimal]$bsRonic=(($termOI*(1-$tax[9]))-($last.OI*(1-$tax[9])))/$termNetInv
 return [pscustomobject]@{ID=$id;Name=$p.Name;P=$p.P;Rows=$rows;PVCF=$pv;TermRevenue=$termRev;TermDA=$termDA;TermCapex=$termCapex;TermWC=$termWC;TermOR=$termOR;TermNetInv=$termNetInv;TermBorrow=$termBorrow;TermOCF=$termOCF;RR=$rr;Ronic=$ronic;BSRonic=$bsRonic;PVTV=$pvTV;Equity=$eq;Per=$per}
}

function Set-Results([string]$name,[decimal]$rate,[decimal]$ic,[decimal]$lev,[bool]$restore,[bool]$component){
 $o=[ordered]@{};foreach($id in $paths.Keys){$o[$id]=Run $id $rate $ic $lev $restore $component}
 [decimal]$weighted=0;foreach($id in $paths.Keys){$weighted+=$o[$id].P*$o[$id].Per}
 return [pscustomobject]@{Name=$name;Outcomes=$o;Weighted=$weighted}
}

$s0=Set-Results 'Modeled' $oldR $oldIC $oldL $false $false
$s1=Set-Results 'R1 rate' $correctR $oldIC $oldL $false $false
$s2=Set-Results 'R2 Topaz IC' $correctR $correctIC $correctL $false $false
$s3=Set-Results 'R3 reinvestment' $correctR $correctIC $correctL $true $false
$s4=Set-Results 'R4 period-one' $correctR $correctIC $correctL $true $true

$published=@{A=D '496.58';B=D '371.23';C=D '205.72';D=D '234.19';E=D '94.26'}
foreach($id in $paths.Keys){if([math]::Abs([double]($s0.Outcomes[$id].Per-$published[$id]))-gt0.01){throw "failed reproduction $id"}}
[decimal]$probSum=D '0.005';foreach($id in $paths.Keys){$probSum+=$paths[$id].P};Eq 'probability sum' $probSum (D '1.000')

Write-Output "`nCorrection waterfall (per share; each effect is sequential):"
foreach($id in $paths.Keys){
 $v0=$s0.Outcomes[$id].Per;$v1=$s1.Outcomes[$id].Per;$v2=$s2.Outcomes[$id].Per;$v3=$s3.Outcomes[$id].Per;$v4=$s4.Outcomes[$id].Per
 Write-Output ("{0}: modeled={1:N6}; R1={2:N6} ({3:+0.000000;-0.000000;0.000000}); R2={4:N6} ({5:+0.000000;-0.000000;0.000000}); R3={6:N6} ({7:+0.000000;-0.000000;0.000000}); R4={8:N6} ({9:+0.000000;-0.000000;0.000000}); total={10:+0.000000;-0.000000;0.000000}" -f $id,$v0,$v1,($v1-$v0),$v2,($v2-$v1),$v3,($v3-$v2),$v4,($v4-$v3),($v4-$v0))
}
Write-Output ("Weighted: modeled={0:N6}; R1={1:N6} ({2:+0.000000;-0.000000;0.000000}); R2={3:N6} ({4:+0.000000;-0.000000;0.000000}); R3={5:N6} ({6:+0.000000;-0.000000;0.000000}); R4={7:N6} ({8:+0.000000;-0.000000;0.000000}); total={9:+0.000000;-0.000000;0.000000}" -f $s0.Weighted,$s1.Weighted,($s1.Weighted-$s0.Weighted),$s2.Weighted,($s2.Weighted-$s1.Weighted),$s3.Weighted,($s3.Weighted-$s2.Weighted),$s4.Weighted,($s4.Weighted-$s3.Weighted),($s4.Weighted-$s0.Weighted))

Write-Output "`nFinal corrected diagnostics:"
foreach($id in $paths.Keys){
 $x=$s4.Outcomes[$id];$nb=Run $id $correctR $correctIC $correctL $true $true $false $true;$fade=Run $id $correctR $correctIC $correctL $true $true $true $false
 $p1=$x.Rows[0];$p5=$x.Rows[4];$p10=$x.Rows[9]
 Write-Output ("{0}: value={1:N6}; no-borrow={2:N6}; hold-P5={3:N6}; P1 rev={4:N2}; OM={5:P2}; capex={6:N2}; DA={7:N2}; tax rate={8:P2}; P5 OCF margin={9:P4}; P10={10:P4}" -f $id,$x.Per,$nb.Per,$fade.Per,$p1.Revenue,$p1.OM,$p1.Capex,$p1.DA,$tax[0],$p5.OCFMargin,$p10.OCFMargin)
 Write-Output ("  PV explicit={0:N2}; PV terminal={1:N2}; terminal rev={2:N2}; DA={3:N2}; capex={4:N2}; WC={5:N2}; other reinv={6:N2}; net inv={7:N2}; borrow={8:N2}; OCF={9:N2}; RR={10:P4}; g/RR={11:P4}; BS RONIC={12:P4}; end IC={13:N2}; debt={14:N2}; equity={15:N2}; tests CM/BP/AI={16}/{17}/{18}" -f $x.PVCF,$x.PVTV,$x.TermRevenue,$x.TermDA,$x.TermCapex,$x.TermWC,$x.TermOR,$x.TermNetInv,$x.TermBorrow,$x.TermOCF,$x.RR,$x.Ronic,$x.BSRonic,$p10.IC,$p10.Debt,$p10.Equity,$p10.CMTest,$p10.BPTest,$p10.AITest)
 Write-Output ("  P1 bridge NI={0:N2} + DA={1:N2} - capex={2:N2} - WC={3:N2} - other={4:N2} + borrow={5:N2} = OCF {6:N2}" -f $p1.NI,$p1.DA,$p1.Capex,$p1.WC,$p1.OtherReinv,$p1.Borrow,$p1.OCF)
}

# Failure path: only the discount rate changes; the common-equity floor remains binding.
$fdf=DF $correctR 2;$fUnfloored=((D '-2000')*$fdf[0]+(D '-1000')*$fdf[1])/$shares
Write-Output ("F: corrected unfloored/share={0:N6}; reported/final after floor=0.00" -f $fUnfloored)
Write-Output ("Probability sum={0:N9}; final weighted={1:N6}" -f $probSum,$s4.Weighted)

Write-Output "`nCorrected annual core schedules:"
foreach($id in $paths.Keys){
 Write-Output "OUTCOME $id"
 foreach($z in $s4.Outcomes[$id].Rows){
  Write-Output ("P{0} {1} CM={2:N2} BP={3:N2} Rev={4:N2} NI={5:N2} DA={6:N2} Capex={7:N2} WC={8:N2} Other={9:N2} Borrow={10:N2} OCF={11:N2} IC={12:N2} Debt={13:N2} P/D/A={14}/{15}/{16}" -f $z.Period,$z.End,$z.CM,$z.BP,$z.Revenue,$z.NI,$z.DA,$z.Capex,$z.WC,$z.OtherReinv,$z.Borrow,$z.OCF,$z.IC,$z.Debt,$z.CMTest,$z.BPTest,$z.AITest)
 }
}
