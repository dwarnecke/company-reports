param(
    [ValidateRange(0,3)][int]$Through = 3,
    [ValidateSet('Summary','Objects','SummaryObjects')][string]$Mode = 'Summary'
)
$ErrorActionPreference='Stop'
# USD billions and billion shares unless indicated. Independently entered drivers.
$d = [decimal]1
$rf = [decimal]0.0484
$erp = [decimal]0.0462
$discountRate = $rf+$erp
$ltg = [decimal]0.02
$newCapitalWithRights = [decimal]0.116
$owner = [decimal]0.97
$cashSept = [decimal]12.153
$debtSept = [decimal]34.250
$equitySept = [decimal]265.789
$minimumCash = [decimal]7
$debtShare = $debtSept/($debtSept+$equitySept-($cashSept-$minimumCash))
$stamp = 77*$d/92
$buybacks = [decimal]4.9*$stamp
$diluted = [decimal]4.125092554-$buybacks/[decimal]155.87
# Face, price per thousand, coupon, US 30/360 days to the reported settlement.
$tender = @(
 @(0.128679,896.86,0.019,99),
 @(0.097790,892.94,0.0215,129),
 @(0.705413,957.85,0.03482,65),
 @(0.832675,872.59,0.04227,65)
)
$tenderDebt=[decimal]0; $tenderOut=[decimal]0
foreach ($line in $tender) {
    $face=[decimal]$line[0]
    $tenderDebt+=$face
    $tenderOut+=$face*([decimal]$line[1]/1000+[decimal]$line[2]*[decimal]$line[3]/360)
}
$cashFlowInputs = [decimal[]]@(19,7.8,1,4.365,0.5)
$payCash = $cashFlowInputs[4]*$stamp
$payDebt = $payCash
if ($Through -ge 1) {
  # The transaction replaces the unallocated Q4 debt repayment estimate.
  $payCash=$tenderOut
  $payDebt=$tenderDebt
}
$cashDate=$cashSept+($cashFlowInputs[0]-$cashFlowInputs[1]-$cashFlowInputs[2])*$stamp-$buybacks-$payCash-$cashFlowInputs[3]
$debtDate=$debtSept-$payDebt
$excess=$cashDate-$minimumCash
$openPpe=[decimal]296.955*$owner+[decimal]0.6*$stamp
$wSept=[decimal]66.533+[decimal]24.802+[decimal]4.137-[decimal]78.642-[decimal]7.044
$openWc=$wSept*$owner+$stamp
$openCap=$equitySept+$debtSept-($cashSept-$minimumCash)+[decimal]2.6*$stamp
$openOther=$openCap-$openWc-$openPpe
$paths=[ordered]@{
 A=@{
   Oil=@(85,58,36,63,72,77,73,69,72,72); Boe=@(5,5.20,5.02,5.35,5.48,5.54,5.57,5.58,5.60,5.61); Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.82,5.83)
   Crack=0; Gas=0; Chem=0; Tax=.29; Lift=0; Fade=-1.15; P=.50; Rights=$true}
 B=@{
   Oil=@(85,48,27.5,47,55,59,55,51,55,55); Boe=@(5,5.12,4.82,5.08,5.10,5.06,5.01,4.97,4.95,4.94); Fuel=@(5.68,5.27,4.83,5.12,5.06,5.01,4.96,4.92,4.89,4.87)
   Crack=-1.7; Gas=-.65; Chem=-12; Tax=.27; Lift=-.75; Fade=-3.2; P=.20; Rights=$true}
 C=@{
   Oil=@(85,72,46,79,92,98,93,87,92,92); Boe=@(5,5.23,5.03,5.40,5.53,5.65,5.72,5.77,5.79,5.80); Fuel=@(5.68,5.48,5.09,5.72,5.83,5.88,5.91,5.94,5.97,5.98)
   Crack=.7; Gas=.75; Chem=6; Tax=.31; Lift=1.15; Fade=.55; P=.20; Rights=$true}
 D=@{
   Oil=@(85,58,36,63,72,77,73,69,72,72); Boe=@(5,5.20,4.99,5.18,5.24,5.27,5.30,5.31,5.33,5.34); Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.82,5.83)
   Crack=0; Gas=0; Chem=0; Tax=.30; Lift=.15; Fade=-.78; P=.07; Rights=$false}
 E=@{
   Oil=@(85,58,36,63,72,77,73,69,72,72); Boe=@(5,5.20,5.02,5.35,5.48,5.54,5.57,5.58,5.60,5.61); Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.82,5.83)
   Crack=0; Gas=0; Chem=0; Tax=.29; Lift=0; Fade=-1.15; P=.02; Rights=$true}
 F=@{P=.01;Rights=$false}
}
if ($Through -ge 2) {
    $paths.A.P=[decimal]0.40
    $paths.G=@{
      Oil=@(85,52,31,55,62,66,63,59,62,62); Boe=@(5,5.18,4.95,5.27,5.38,5.42,5.45,5.45,5.46,5.47)
      Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.83,5.84)
      Crack=-.6; Gas=-.15; Chem=0; Tax=.28; Lift=-.25; Fade=-1.65; P=.10; Rights=$true}
}
$refinerCycle=[decimal[]]@(0,-2,-7,1,0,0,0,0,0,0)
$winterCrackPremium=[decimal]7*90/365 # One winter retained at the existing stub premium.
$plantCycle=[decimal[]]@(-25,-45,-100,-20,0,0,0,0,0,0)
$chems=[decimal[]]@(21.9,21,19.7,22.1,23,23.5,24,24.4,24.7,25)
$capTiming=[decimal[]]@(-5.4,-3.5,-8.3,-6.7,-3,-1.2,.5,.45,.4,.4)
$lossRamp=[decimal[]]@(0,0,.10,.55,.85,1,1,1,1,1)
$pSales=[decimal[]]@(0,0,.1,.55,1,1.8,2.7,3.6,4.4,5)
$pCapital=[decimal[]]@(.10,.22,.60,1.15,1.55,1.50,1.45,1.15,.90,.70)

function Compound([decimal]$rate,[int]$n) {
  [decimal]$result=1
  for($j=0;$j -lt $n;$j++){ $result=$result*(1+$rate) }
  return $result
}

function Production([string]$code,[int]$p,[bool]$stub=$false) {
    $a=$paths[$code]; $j=$p-1
    [decimal]$ramp=1
    if ($p -lt 4) { $ramp=$d*$j/3 }
    $f=Compound $ltg $p
    $b=[decimal]$a.Oil[$j]; $boe=[decimal]$a.Boe[$j]; $fuel=[decimal]$a.Fuel[$j]
    if ($p -eq 1) { $b=$b/[decimal]1.02 }
    $gasAdj=[decimal]$a.Gas*$ramp+$refinerCycle[$j]/10
    $crack=[decimal]18+[decimal]$a.Crack*$ramp+$refinerCycle[$j]
    if ($Through -ge 3 -and $p -eq 1 -and -not $stub) {$crack+=$winterCrackPremium}
    $chem=$chems[$j]+[decimal]$a.Chem*$ramp/10
    $special=[decimal]7.91*(Compound .014 $j)
    if ($p -eq 3) { $special*=[decimal]0.96 }
    if ($stub) {
       $b=[decimal]100; $boe=[decimal]4.72; $fuel=[decimal]5.7; $gasAdj=[decimal]0.3
       $crack=[decimal]25; $chem=[decimal]21.75; $special=[decimal]7.85; $f=$d
    }

    $us=[decimal]0.425+[decimal]0.025*$ramp
    $lng=[decimal]0.18+[decimal]0.055*$ramp
    $gas=$us*([decimal]2.8+[decimal]0.80*$gasAdj)+(1-$us-$lng)*([decimal]5.1+[decimal]1.12*$gasAdj)+
         $lng*([decimal]6.55+[decimal]1.25*$gasAdj+($b-72)*[decimal]0.025)
    $volume=$boe*[decimal]0.365
    $production=$volume*$f*([decimal]0.705*[decimal]0.84*$b+[decimal]0.295*6*$gas)
    $upRev=[decimal]0.387*($production+(17+($b-[decimal]69.14)*[decimal]0.15)*$f)
    $upDD=$volume*$f*([decimal]12.9+[decimal]0.3*$ramp)
    $levySlope=[math]::Max([decimal]0,$b-72)*[decimal]0.00035
    $upEbit=$production*(1-[decimal]0.025-$levySlope)-$upDD-$volume*$f*([decimal]13.25+[decimal]$a.Lift*$ramp)-
        ([decimal]3.4+[decimal]0.38*$boe)*$f
    if ($code -eq 'D') { $upEbit-=2*$lossRamp[$j]*$f }

    $run=[decimal]0.71*$fuel
    $mix1=[decimal]0.41-[decimal]0.03*$ramp
    if ($code -eq 'B') { $mix1-=[decimal]0.035*$ramp }
    $mix2=[decimal]0.32+[decimal]0.017*$ramp
    $mix3=[decimal]0.07+[decimal]0.023*$ramp
    $mix4=1-$mix1-$mix2-$mix3
    $fuelPrice=$b*($mix1*[decimal]0.98+$mix2*[decimal]1.02+$mix3*[decimal]1.05+$mix4*[decimal]0.70)+
       50*$mix1+58*$mix2+56*$mix3+57*$mix4
    $fuelRev=$fuel*[decimal]0.365*$fuelPrice*$f
    $fuelDD=$run*[decimal]0.365*[decimal]1.25*$f
    $fuelEbit=(($run*($crack-[decimal]4.10)+($fuel-$run)*[decimal]4.20-$fuel*[decimal]1.55)*[decimal]0.365-[decimal]6.40)*$f-$fuelDD

    $chemPx=1042+4*($b-[decimal]69.14)+$plantCycle[$j]+[decimal]$a.Chem*$ramp
    $chemRev=$chem*$chemPx*$f/1000
    $chemDD=$chem*[decimal]0.052*$f
    $feed=675+[decimal]2.5*($b-[decimal]69.14)+12*($gas-[decimal]4.4)
    $chemEbit=($chem*($chemPx-$feed-120)/1000-[decimal]3.4)*$f-$chemDD
    $specialPx=(2281+9*($b-[decimal]69.14))*(Compound .012 $j)
    $specialRev=$special*$specialPx*$f/1000
    $specialDD=$special*[decimal]0.030*$f
    $specialEbit=($special*($specialPx-1590-8*($b-[decimal]69.14))/1000-[decimal]1.40)*$f-$specialDD
    $powerRev=[decimal]0; $pDD=[decimal]0; $powerCap=[decimal]0
    if ($code -eq 'E' -and -not $stub) {
        $powerRev=$pSales[$j]*$f; $pDD=[decimal]0.1*$powerRev; $powerCap=$pCapital[$j]*$f
    }
    $fade=[math]::Max([decimal]0,$d*($p-6)/4)
    $capital=($volume*([decimal]12.9+$fade*[decimal]$a.Fade)+$capTiming[$j]+[decimal]0.1+[decimal]2.4*$ramp+
        [decimal]1.4+[decimal]1.15*$run+[decimal]0.084*$chem+[decimal]0.065*$special+[decimal]0.68)*$f+$powerCap
    $corp=[decimal]-4.55*$f
    return [ordered]@{
      Oil=$b; Boe=$boe; FuelVol=$fuel; UpRev=$upRev; FuelRev=$fuelRev; ChemRev=$chemRev; SpecRev=$specialRev; PowerRev=$powerRev
      UpEbit=$upEbit; FuelEbit=$fuelEbit; ChemEbit=$chemEbit; SpecEbit=$specialEbit; PowerEbit=$powerRev*[decimal]0.26; CorpEbit=$corp
      Sales=$upRev+$fuelRev+$chemRev+$specialRev+$powerRev+[decimal]0.085*$f
      EBIT=$upEbit+$fuelEbit+$chemEbit+$specialEbit+$powerRev*[decimal]0.26+$corp
      DD=$upDD+$fuelDD+$chemDD+$specialDD+$pDD+[decimal]0.92*$f
      Capex=$capital; Other=([decimal]1.55+[decimal]0.30*$ramp)*$f+[decimal]0.04*$powerRev
      TaxRate=[decimal]0.29+([decimal]$a.Tax-[decimal]0.29)*$ramp
    }
}

function Build([string]$id,[decimal]$r,[bool]$noBorrow=$false,[bool]$freeze=$false) {
    $a=$paths[$id]
    if ($id -eq 'F') {
        $raw=(105-112)/$diluted/(Compound $r 5)
        return [pscustomobject]@{ID=$id; P=$a.P; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=@()}
    }
    $ppe=$openPpe; $wc=$openWc; $netOther=$openOther; $debt=$debtDate; $equity=$openCap-$debt
    $initial=Production $id 1 $true
    $pv=[decimal]0; $check=[decimal]0; $termCheck=[decimal]0
    $out=for ($p=1;$p -le 10;$p++){
        $v=Production $id $p
        if($p -eq 1){
            foreach($field in @($v.Keys | Where-Object {$_ -ne 'TaxRate'})){
                $v[$field]=($initial[$field]*15+$v[$field]*350)/365
            }
        }
        $revenue=$v.Sales
        $op=$v.EBIT; $dd=$v.DD*$owner; $capex=$v.Capex*$owner
        $target=$revenue*[decimal]0.027*$owner
        if($p -eq 6){
           $p6=@(($op/$revenue),($dd/$revenue),($capex/$revenue),($target/$revenue))
        }
        if($freeze -and $p -gt 6){
           $op=$revenue*$p6[0]; $dd=$revenue*$p6[1]; $capex=$revenue*$p6[2]; $target=$revenue*$p6[3]
        }
        $rate=[decimal]0.037
        $interest=$debt*$rate
        $tax=[math]::Max([decimal]0,$op-$interest)*$v.TaxRate
        $incl=$op-$interest-$tax
        $minor=[math]::Max([decimal]0,$incl)*(1-$owner)
        $ni=$incl-$minor
        $other=$v.Other*$owner
        $wcInv=$target-$wc
        $ppeChange=$capex-$dd
        $netInv=$ppeChange+$wcInv+$other
        $draw=$netInv*$debtShare
        if($noBorrow){$draw=[decimal]0}
        $ownerCash=$ni+$dd-$capex-$wcInv-$other+$draw
        $ppe+=$ppeChange
        $wc=$target; $netOther+=$other; $debt+=$draw; $equity+=$ni-$ownerCash
        $capital=$ppe+$wc+$netOther
        $residual=$capital-$debt-$equity
        $check=[math]::Max($check,[math]::Abs($residual))
        $pvOne=$ownerCash/(Compound $r $p); $pv+=$pvOne
        [pscustomobject]@{
          ID=$id; Period=$p; Oil=$v.Oil; Boe=$v.Boe; FuelVol=$v.FuelVol; UpRev=$v.UpRev; FuelRev=$v.FuelRev
          ChemRev=$v.ChemRev; SpecRev=$v.SpecRev; PowerRev=$v.PowerRev
          UpEbit=$v.UpEbit; FuelEbit=$v.FuelEbit; ChemEbit=$v.ChemEbit; SpecEbit=$v.SpecEbit; PowerEbit=$v.PowerEbit; CorpEbit=$v.CorpEbit
          Sales=$revenue; EBIT=$op; Margin=$op/$revenue; Interest=$interest; Tax=$tax; NCI=$minor; NI=$ni; DD=$dd; Capex=$capex
          WCInv=$wcInv; OtherInv=$other; NetInv=$netInv; Borrow=$draw; OCF=$ownerCash; PV=$pvOne
          PPE=$ppe; NWC=$wc; Other=$netOther; Capital=$capital; Debt=$debt; Equity=$equity; TaxRate=$v.TaxRate; Balance=$residual
        }
    }
    $last=$out[-1]; $rr=$r
    if($a.Rights){$rr=$newCapitalWithRights}
    $termOp=$last.EBIT*(1+$ltg)
    $termNOPAT=$termOp*(1-$last.TaxRate)*$owner
    $termNI=($termOp-$last.Debt*[decimal]0.037)*(1-$last.TaxRate)*$owner
    $required=$termNOPAT*$ltg/$rr
    $termDraw=$required*$debtShare
    if($noBorrow){$termDraw=[decimal]0}
    $termCf=$termNI-$required+$termDraw
    $pvTail=$termCf/($r-$ltg)/(Compound $r 10)
    $raw=($pv+$pvTail+$excess)/$diluted
    if($check -gt [decimal]0.000000001){throw "Balance residual $id $check"}
    return [pscustomobject]@{
      ID=$id; P=$a.P; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Explicit=$pv; Tail=$pvTail; R=$rr
      TermNOPAT=$termNOPAT; TermNI=$termNI; TermInvest=$required; TermBorrow=$termDraw; TermCF=$termCf
      P1Sales=$out[0].Sales; P1NI=$out[0].NI; P2Sales=$out[1].Sales; P2NI=$out[1].NI
      P5=$out[4].Sales; P10=$last.Sales; EndMargin=$last.Margin
      P10NetInv=$last.NetInv; P1TotalCap=($out[0].Capex+$out[0].OtherInv)/$owner; Balance=$check; Rows=$out}
}

if ((Compound .1 2) -ne [decimal]1.21) { throw 'Compound check' }
$sum=[decimal]0; $weighted=[decimal]0; $printed=[decimal]0; $y1=[decimal]0; $n1=[decimal]0; $y2=[decimal]0; $n2=[decimal]0
foreach($id in $paths.Keys) {
  $base=Build $id $discountRate
  $p=[decimal]$base.P
  $sum+=$p; $weighted+=$p*$base.Value; $printed+=$p*[decimal]::Round($base.Value,2)
  if($id -ne 'F'){
      $y1+=$p*$base.P1Sales; $n1+=$p*$base.P1NI
      $y2+=$p*$base.P2Sales; $n2+=$p*$base.P2NI
  }
  if($Mode -eq 'Objects' -and $id -ne 'F'){ $base.Rows }
  if($Mode -ne 'Objects'){
    $baseSummary=$base | Select-Object * -ExcludeProperty Rows
    $sensitivity=[pscustomobject]@{
      ID=$id; Minus=(Build $id ($discountRate-[decimal]0.01)).Value; Plus=(Build $id ($discountRate+[decimal]0.01)).Value
      NoBorrow=(Build $id $discountRate $true).Value; Freeze=(Build $id $discountRate $false $true).Value
    }
    if($Mode -eq 'SummaryObjects') {$baseSummary; $sensitivity}
    else {$baseSummary | ConvertTo-Json -Compress; $sensitivity | ConvertTo-Json -Compress}
  }
}
if([math]::Abs($sum-1) -gt [decimal]0.000000001){throw 'Probability sum'}
 $groupSummary=[pscustomobject]@{Stage=$Through; Rate=$discountRate; L=$debtShare; Debt=$debtDate; Cash=$cashDate; Excess=$excess
    Shares=$diluted; TenderFace=$tenderDebt; TenderCash=$tenderOut; Weighted=$weighted; RoundedFromRows=[decimal]::Round($printed,2)
    WeightedP1Sales=$y1; WeightedP1NI=$n1; WeightedP2Sales=$y2; WeightedP2NI=$n2
}
if($Mode -eq 'SummaryObjects'){$groupSummary}
if($Mode -eq 'Summary'){$groupSummary | ConvertTo-Json -Compress}

