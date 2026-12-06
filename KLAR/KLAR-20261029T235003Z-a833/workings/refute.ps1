param([string]$View = 'Summary')

# Independent refute-stage checks. USD millions except per-share amounts.
# Uses decimal arithmetic and repeated multiplication for discount factors.

function D([string]$x) { [decimal]$x }
function F2([decimal]$x) { $x.ToString('N2') }
function FP([decimal]$x) { ($x * 100).ToString('N2') + '%' }

[decimal]$r = D '0.0918'
[decimal]$shares = D '379.360221'
[decimal]$oldExcess = D '1260'
# 2025 disclosed CET1 less binding requirement plus 5% CET1-covered P2 guidance times RWA.
[decimal]$capitalSupportedExcess = (D '1583') - (((D '0.086') + (D '0.050')) * (D '10062'))
[decimal]$excessAfterTaxIncome = $capitalSupportedExcess * (D '0.0498') * ((D '1')-(D '0.25'))
[decimal]$excessIncomeDoubleCountPV = $excessAfterTaxIncome / $r

# TTM baseline: FY25 + H1-26 - H1-25.
$ttm = @{
  Revenue = (D '3509') + (D '2054') - (D '1524')
  CommonNI = (D '-294') + (D '-1') - (D '-153')
  DA = (D '125') + (D '44') - (D '77')
  Capex = (D '30') + (D '16') - (D '14')
  WC = (D '1602') + (D '666') - (D '-1835')
  Other = D '279'
}
$ttm.OwnerCash = $ttm.CommonNI + $ttm.DA - $ttm.Capex - $ttm.WC - $ttm.Other

[decimal]$q4Gmv = (D '150000') - (D '33700') - (D '36648') - (D '35500')
[decimal]$q4Revenue = (D '4120') - (D '2054') - (D '960')
[decimal]$q4Tmd = (D '1635') - (D '389') - (D '446') - (D '350')
[decimal]$q4Aoi = (D '290') - (D '68') - (D '91') - (D '10')
[decimal]$oldQ4Fraction = (D '64') / (D '92')
[decimal]$q4Fraction = (D '63') / (D '92')
[decimal]$fy27Fraction = (D '302') / (D '365')

$inputs = @{
  O1=@{P=D '0.27'; OldEquity=D '9604.3'; OldPerShare=D '25.32'; Factor=D '1'; FY27GMV=D '172500'; Takes=@((D '0.0180'),(D '0.0085'),(D '0.0013')); Costs=@((D '0.0062'),(D '0.0050'),(D '0.0046')); Opex=D '0.340'; DA=D '0.022'; SBC=D '0.033'; Res=D '0.002'; Capex=D '0.012'; WC=D '0.015'; Other=D '0.020'; G=D '0.0275'; OldRonic=D '0.0950'; P10Growth=@((D '0.14'),(D '0.13'),(D '0.12'),(D '0.10'),(D '0.08'),(D '0.065'),(D '0.05'),(D '0.04'),(D '0.035')); P10Rates=@((D '0.0176'),(D '0.0085'),(D '0.0008'),(D '0.0050'),(D '0.0039'),(D '0.0034'),(D '0.335'),(D '0.020'),(D '0.020'),(D '0'))}
  O2=@{P=D '0.45'; OldEquity=D '4336.7'; OldPerShare=D '11.43'; Factor=D '1'; FY27GMV=D '165000'; Takes=@((D '0.0178'),(D '0.0082'),(D '0.0012')); Costs=@((D '0.0064'),(D '0.0053'),(D '0.0047')); Opex=D '0.340'; DA=D '0.022'; SBC=D '0.033'; Res=D '0.002'; Capex=D '0.010'; WC=D '0.008'; Other=D '0.022'; G=D '0.0250'; OldRonic=$r; P10Growth=@((D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.0275')); P10Rates=@((D '0.0172'),(D '0.0080'),(D '0.0008'),(D '0.0058'),(D '0.0050'),(D '0.0042'),(D '0.290'),(D '0.020'),(D '0.022'),(D '0'))}
  O3=@{P=D '0.17'; OldEquity=D '-754.1'; OldPerShare=D '-1.99'; Factor=D '1'; FY27GMV=D '135000'; Takes=@((D '0.0175'),(D '0.0090'),(D '0.0011')); Costs=@((D '0.0065'),(D '0.0120'),(D '0.0050')); Opex=D '0.270'; DA=D '0.023'; SBC=D '0.035'; Res=D '0.010'; Capex=D '0.008'; WC=D '-0.010'; Other=D '0.030'; G=D '0.0150'; OldRonic=$r; P10Growth=@((D '-0.12'),(D '-0.05'),(D '0'),(D '0.02'),(D '0.03'),(D '0.03'),(D '0.025'),(D '0.02'),(D '0.0175')); P10Rates=@((D '0.0162'),(D '0.0082'),(D '0.0011'),(D '0.0060'),(D '0.0055'),(D '0.0048'),(D '0.290'),(D '0.018'),(D '0.025'),(D '0'))}
  O4=@{P=D '0.08'; OldEquity=D '-422.8'; OldPerShare=D '-1.11'; Factor=D '0.90'; FY27GMV=D '120000'; Takes=@((D '0.0170'),(D '0.0095'),(D '0.0014')); Costs=@((D '0.0075'),(D '0.0060'),(D '0.0050')); Opex=D '0.350'; DA=D '0.022'; SBC=D '0.033'; Res=D '0.020'; Capex=D '0.007'; WC=D '-0.010'; Other=D '0.012'; G=D '-0.0100'; OldRonic=D '0'; P10Growth=@(); P10Rates=@()}
  O5=@{P=D '0.03'; OldEquity=D '-6879.8'; OldPerShare=D '-18.14'; Factor=D '0.85'; FY27GMV=D '100000'; Takes=@((D '0.0165'),(D '0.0100'),(D '0.0015')); Costs=@((D '0.0080'),(D '0.0180'),(D '0.0080')); Opex=D '0.300'; DA=D '0.020'; SBC=D '0.030'; Res=D '0.030'; Capex=D '0.005'; WC=D '0.030'; Other=D '0.040'; G=D '0'; OldRonic=D '0'; P10Growth=@(); P10Rates=@()}
}

$revenueSeries = @{
  O1=@((D '0'),(D '5536'),(D '6301'),(D '7057'),(D '7707'),(D '8235'),(D '8707'),(D '9075'),(D '9369'),(D '9625.7'))
  O2=@((D '0'),(D '4940'),(D '5296'),(D '5666'),(D '5939'),(D '6213'),(D '6388'),(D '6587'),(D '6758'),(D '6944.2'))
  O3=@((D '0'),(D '3384'),(D '3119'),(D '3095'),(D '3145'),(D '3227'),(D '3311'),(D '3381'),(D '3448'),(D '3494.9'))
  O4=@((D '0'),(D '3038'),(D '2713'),(D '2483'),(D '2337'),(D '2240'),(D '2169'),(D '2110'),(D '2072'),(D '2042.5'))
  O5=@((D '0'),(D '1769'),(D '637'))
}

function Sum3($a) { [decimal]$a[0] + [decimal]$a[1] + [decimal]$a[2] }

function Original-P1($o) {
  [decimal]$gmv = ($q4Gmv * $oldQ4Fraction * $o.Factor) + ($o.FY27GMV * $fy27Fraction)
  [decimal]$rev = $gmv * (Sum3 $o.Takes)
  [decimal]$tmd = $rev - ($gmv * (Sum3 $o.Costs))
  [decimal]$aoi = $tmd - ($rev * $o.Opex)
  [decimal]$da = $rev * $o.DA
  [decimal]$sbc = $rev * $o.SBC
  [decimal]$res = $rev * $o.Res
  [decimal]$op = $aoi - $da - $sbc - $res
  [decimal]$tax = $rev * (D '0.004')
  if (($op * (D '0.25')) -gt $tax) { $tax = $op * (D '0.25') }
  [decimal]$common = $op - $tax - ($rev * (D '0.002'))
  [decimal]$ocf = $common + $da - ($rev*$o.Capex) - ($rev*$o.WC) - ($rev*$o.Other)
  @{Revenue=$rev; AOI=$aoi; DA=$da; Capex=$rev*$o.Capex; Tax=$tax; CommonNI=$common; OwnerCash=$ocf}
}

function Corrected-P1($o) {
  [decimal]$fyRevAnnual = $o.FY27GMV * (Sum3 $o.Takes)
  [decimal]$rev = ($q4Revenue * $q4Fraction * $o.Factor) + ($fyRevAnnual * $fy27Fraction)
  [decimal]$fyTmdAnnual = $fyRevAnnual - ($o.FY27GMV * (Sum3 $o.Costs))
  [decimal]$fyAoiAnnual = $fyTmdAnnual - ($fyRevAnnual * $o.Opex)
  [decimal]$aoi = ($q4Aoi * $q4Fraction * $o.Factor) + ($fyAoiAnnual * $fy27Fraction)
  [decimal]$da = ((D '23') * $q4Fraction * $o.Factor) + (($fyRevAnnual*$o.DA)*$fy27Fraction)
  [decimal]$sbc = ((D '37') * $q4Fraction * $o.Factor) + (($fyRevAnnual*$o.SBC)*$fy27Fraction)
  [decimal]$res = ((D '4') * $q4Fraction * $o.Factor) + (($fyRevAnnual*$o.Res)*$fy27Fraction)
  [decimal]$capex = ((D '8') * $q4Fraction * $o.Factor) + (($fyRevAnnual*$o.Capex)*$fy27Fraction)
  [decimal]$op = $aoi - $da - $sbc - $res
  [decimal]$tax = $rev * (D '0.004')
  if (($op * (D '0.25')) -gt $tax) { $tax = $op * (D '0.25') }
  [decimal]$common = $op - $tax - ($rev * (D '0.002'))
  [decimal]$ocf = $common + $da - $capex - ($rev*$o.WC) - ($rev*$o.Other)
  @{Revenue=$rev; AOI=$aoi; DA=$da; Capex=$capex; Tax=$tax; CommonNI=$common; OwnerCash=$ocf}
}

function Terminal-Data($id,$o) {
  if ($id -eq 'O4' -or $id -eq 'O5') { return @{OldTV=D '0'; MoatTV=D '0'; NopatTV=D '0'; DF=D '0'} }
  [decimal]$gmv = ($q4Gmv * $oldQ4Fraction * $o.Factor) + ($o.FY27GMV * $fy27Fraction)
  foreach ($growth in $o.P10Growth) { $gmv = $gmv * ((D '1') + $growth) }
  $z=$o.P10Rates
  [decimal]$rev=$gmv*($z[0]+$z[1]+$z[2])
  [decimal]$tmd=$rev-($gmv*($z[3]+$z[4]+$z[5]))
  [decimal]$aoi=$tmd-($rev*$z[6])
  [decimal]$op=$aoi-($rev*$z[7])-($rev*$z[8])-($rev*$z[9])
  [decimal]$tax=$rev*(D '0.004'); if (($op*(D '0.25')) -gt $tax) {$tax=$op*(D '0.25')}
  [decimal]$nci=$rev*(D '0.002')
  [decimal]$common=$op-$tax-$nci
  [decimal]$nopat=$op-$tax
  [decimal]$oldReinv=$common*$o.G/$o.OldRonic
  [decimal]$oldOcf=$common-$oldReinv
  [decimal]$oldTV=$oldOcf*((D '1')+$o.G)/($r-$o.G)
  # Isolate the unproven O1 premium: NI-based reinvestment, but RONIC = r.
  [decimal]$moatReinv=$common*$o.G/$r
  [decimal]$moatTV=($common-$moatReinv)*((D '1')+$o.G)/($r-$o.G)
  # Correct terminal reinvestment uses NOPAT.
  [decimal]$nopatReinv=$nopat*$o.G/$r
  [decimal]$nopatTV=($common-$nopatReinv)*((D '1')+$o.G)/($r-$o.G)
  [decimal]$df=D '1'; 1..10 | ForEach-Object { $df=$df*((D '1')+$r) }
  @{Revenue=$rev; CommonNI=$common; NOPAT=$nopat; OldTV=$oldTV; MoatTV=$moatTV; NopatTV=$nopatTV; DF=$df; OldReinv=$oldReinv; NopatReinv=$nopatReinv}
}

function Nci-Correction($id,$o,[decimal]$correctedP1Revenue) {
  $series=$revenueSeries[$id]
  $series[0]=$correctedP1Revenue
  [decimal]$df=D '1'; [decimal]$pv=D '0'
  foreach($rev in $series){$df=$df*((D '1')+$r);$pv=$pv+(($rev*(D '0.002')-(D '21'))/$df)}
  if($id -ne 'O5'){
    [decimal]$deltaTerminal=($series[$series.Count-1]*(D '0.002'))-(D '21')
    $pv=$pv+($deltaTerminal*((D '1')+$o.G)/($r-$o.G))/$df
  }
  $pv
}

$rows=@()
[decimal]$weightedOld=D '0'; [decimal]$weightedNew=D '0'
foreach($id in @('O1','O2','O3','O4','O5')) {
  $o=$inputs[$id]; $orig=Original-P1 $o; $corr=Corrected-P1 $o; $term=Terminal-Data $id $o
  [decimal]$p1DeltaPV=($corr.OwnerCash-$orig.OwnerCash)/((D '1')+$r)
  [decimal]$moatDeltaPV=($term.MoatTV-$term.OldTV); if ($term.DF -ne 0) {$moatDeltaPV=$moatDeltaPV/$term.DF}
  [decimal]$nopatDeltaPV=($term.NopatTV-$term.MoatTV); if ($term.DF -ne 0) {$nopatDeltaPV=$nopatDeltaPV/$term.DF}
  [decimal]$excessDelta=D '0'; if($id -ne 'O5') {$excessDelta=$capitalSupportedExcess-$oldExcess}
  [decimal]$incomeDelta=D '0'; if($id -ne 'O5') {$incomeDelta=-$excessIncomeDoubleCountPV}
  [decimal]$nciDelta=Nci-Correction $id $o $corr.Revenue
  [decimal]$newEquity=$o.OldEquity+$p1DeltaPV+$moatDeltaPV+$nopatDeltaPV+$excessDelta+$incomeDelta+$nciDelta
  [decimal]$newUnfloored=$newEquity/$shares
  [decimal]$newReported=$newUnfloored; if($newReported -lt 0){$newReported=D '0'}
  [decimal]$oldReported=$o.OldEquity/$shares; if($oldReported -lt 0){$oldReported=D '0'}
  $weightedOld += $oldReported*$o.P
  $weightedNew += $newReported*$o.P
  $rows += ,@{ID=$id;P=$o.P;Orig=$orig;Corr=$corr;Term=$term;P1DeltaPV=$p1DeltaPV;MoatDeltaPV=$moatDeltaPV;NopatDeltaPV=$nopatDeltaPV;ExcessDelta=$excessDelta;IncomeDelta=$incomeDelta;NciDelta=$nciDelta;OldEquity=$o.OldEquity;NewEquity=$newEquity;OldReported=$oldReported;NewUnfloored=$newUnfloored;NewReported=$newReported}
}

if($View -eq 'Summary') {
  "KNOWN_TEST="+((D '1')+(D '2'))
  "TTM Revenue=$($ttm.Revenue) CommonNI=$($ttm.CommonNI) DA=$($ttm.DA) Capex=$($ttm.Capex) WC=$($ttm.WC) Other=$($ttm.Other) OwnerCash=$($ttm.OwnerCash)"
  "Q4 GMV=$q4Gmv Revenue=$q4Revenue TMD=$q4Tmd AOI=$q4Aoi"
  "CAPITAL_SUPPORTED_EXCESS="+(F2 $capitalSupportedExcess)
  "EXCESS_AFTER_TAX_INCOME="+(F2 $excessAfterTaxIncome)+" DOUBLE_COUNT_PV="+(F2 $excessIncomeDoubleCountPV)
  foreach($x in $rows){
    [decimal]$finalP1Ocf=$x.Corr.OwnerCash+(($x.Corr.Revenue*(D '0.002'))-(D '21'))
    "$($x.ID)|P1 oldRev="+(F2 $x.Orig.Revenue)+" correctedRev="+(F2 $x.Corr.Revenue)+" correctedAOI="+(F2 $x.Corr.AOI)+" correctedDA="+(F2 $x.Corr.DA)+" correctedCapex="+(F2 $x.Corr.Capex)+" correctedTax="+(F2 $x.Corr.Tax)+" oldOCF="+(F2 $x.Orig.OwnerCash)+" correctedOCF="+(F2 $finalP1Ocf)+" P1dPV="+(F2 $x.P1DeltaPV)+" P1dPS="+(F2 ($x.P1DeltaPV/$shares))+"|oldTV="+(F2 $x.Term.OldTV)+" moatTV="+(F2 $x.Term.MoatTV)+" nopatTV="+(F2 $x.Term.NopatTV)+" moatdPV="+(F2 $x.MoatDeltaPV)+" moatdPS="+(F2 ($x.MoatDeltaPV/$shares))+" nopatdPV="+(F2 $x.NopatDeltaPV)+" nopatdPS="+(F2 ($x.NopatDeltaPV/$shares))+"|excessd="+(F2 $x.ExcessDelta)+" excessdPS="+(F2 ($x.ExcessDelta/$shares))+" incomedPS="+(F2 ($x.IncomeDelta/$shares))+" ncidPS="+(F2 ($x.NciDelta/$shares))+"|old="+(F2 $x.OldReported)+" corrected="+(F2 $x.NewReported)+" unfloored="+(F2 $x.NewUnfloored)
  }
  "WEIGHTED old="+(F2 $weightedOld)+" corrected="+(F2 $weightedNew)+" delta="+(F2 ($weightedNew-$weightedOld))
  "PROB_SUM="+(($inputs.O1.P+$inputs.O2.P+$inputs.O3.P+$inputs.O4.P+$inputs.O5.P).ToString('N2'))
}
