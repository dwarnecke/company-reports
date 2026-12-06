$ErrorActionPreference = 'Stop'

# Independent refutation calculations. Monetary amounts are $ millions and
# every numeric input is converted to decimal before arithmetic.
$treasury10 = [decimal]0.0498
$erp = [decimal]0.0420
$r = $treasury10 + $erp
$shares = [decimal]2211.447857
$liquid = [decimal]141 + [decimal]893
$minimumCash = [decimal]500
$elapsedCashUse = [decimal]250 * [decimal]29 / [decimal]92
$excess = $liquid - $minimumCash - $elapsedCashUse
$openingPPE = [decimal]189 # directly reported at September 30, 2026
$openingNWC = [decimal]-59
$openingIntangible = [decimal]617

# Rebuild TTM from filed FY + YTD - prior YTD inputs.
$ttmRevenue = [decimal]3 + [decimal]6 - [decimal]2
$ttmNetIncome = [decimal]-816 + [decimal]-727 - [decimal]-610
$ttmDA = [decimal]30 + [decimal]18 - [decimal]17
$ttmCapex = [decimal]31 + [decimal]92 - [decimal]23
$fy25WC = -([decimal]-9 + [decimal]67)
$ytd26WC = -([decimal]-2 + [decimal]2)
$ytd25WC = -([decimal]-6 + [decimal]46)
$ttmWC = $fy25WC + $ytd26WC - $ytd25WC
$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWC

function Get-Factors([decimal]$rate) {
    $factors=@(); $f=[decimal]1
    for($i=0;$i -lt 10;$i++) { $f=$f*([decimal]1+$rate); $factors += $f }
    return $factors
}

function Get-Taxes($pretax,[decimal]$openingNOL) {
    $tax=@(); $net=@(); $nol=$openingNOL
    for($i=0;$i -lt 10;$i++) {
        $p=[decimal]$pretax[$i]; $t=[decimal]0
        if($p -lt 0) { $nol=$nol-$p }
        elseif($p -gt 0) {
            $deduct=$p*[decimal]0.80
            if($nol -lt $deduct) { $deduct=$nol }
            $nol=$nol-$deduct
            $t=($p-$deduct)*[decimal]0.21
        }
        $tax += $t; $net += ($p-$t)
    }
    return [pscustomobject]@{Tax=$tax;Net=$net;EndingNOL=$nol}
}

function Build-Path($taas,$daas,$gm,$rd,$sga,$da,$capex,[decimal]$wcRate,$restruct,[decimal]$openingNOL) {
    $rev=@();$pretax=@();$wc=@();$ppe=@();$nwc=@();$ic=@()
    $priorRev=[decimal]7;$ppeBal=$openingPPE;$nwcBal=$openingNWC
    for($i=0;$i -lt 10;$i++) {
        $revenue=[decimal]$taas[$i]*[decimal]0.4+[decimal]$daas[$i]*[decimal]0.2125
        $pt=$revenue*[decimal]$gm[$i]-[decimal]$rd[$i]-[decimal]$sga[$i]-[decimal]$restruct[$i]
        $wci=($revenue-$priorRev)*$wcRate
        $ppeBal=$ppeBal+[decimal]$capex[$i]-[decimal]$da[$i]
        $nwcBal=$nwcBal+$wci
        $rev+=$revenue;$pretax+=$pt;$wc+=$wci;$ppe+=$ppeBal;$nwc+=$nwcBal
        $ic+=($minimumCash+$ppeBal+$nwcBal+$openingIntangible)
        $priorRev=$revenue
    }
    $tx=Get-Taxes $pretax $openingNOL
    $ocf=@();$balanceError=@();$priorIC=$minimumCash+$openingPPE+$openingNWC+$openingIntangible
    for($i=0;$i -lt 10;$i++) {
        $oc=[decimal]$tx.Net[$i]+[decimal]$da[$i]-[decimal]$capex[$i]-[decimal]$wc[$i]
        $ocf+=$oc
        $fund=[decimal]0;$distribution=[decimal]0
        if($oc -lt 0){$fund=-$oc}else{$distribution=$oc}
        $equityRoll=$priorIC+$fund+[decimal]$tx.Net[$i]-$distribution
        $balanceError+=([decimal]$ic[$i]-$equityRoll)
        $priorIC=[decimal]$ic[$i]
    }
    return [pscustomobject]@{Revenue=$rev;Pretax=$pretax;Tax=$tx.Tax;Net=$tx.Net;DA=$da;Capex=$capex;WC=$wc;OwnerCash=$ocf;PPE=$ppe;NWC=$nwc;IC=$ic;BalanceError=$balanceError;EndingNOL=$tx.EndingNOL;GM=$gm;RD=$rd;SGA=$sga}
}

function Get-Terminal($path,[decimal]$g,[decimal]$wcRate,[decimal]$rate) {
    $rev10=[decimal]$path.Revenue[9];$nopat10=[decimal]$path.Net[9]
    $rev11=$rev10*([decimal]1+$g)
    $pt11=$rev11*[decimal]$path.GM[9]-$rev11*[decimal]$path.RD[9]/$rev10-$rev11*[decimal]$path.SGA[9]/$rev10
    $taxRate=[decimal]0.21
    if($path.EndingNOL -gt 0){$taxRate=[decimal]0.042}
    $nopat11=$pt11*([decimal]1-$taxRate)
    $reinvestment=$nopat10*$g/$rate
    $wc11=($rev11-$rev10)*$wcRate
    $da11=$rev11*[decimal]$path.DA[9]/$rev10
    $capex11=$da11+$reinvestment-$wc11
    $owner11=$nopat11+$da11-$capex11-$wc11
    if($reinvestment -eq 0){throw "terminal reinvestment zero rev10=$rev10 nopat10=$nopat10 g=$g rate=$rate"}
    return [pscustomobject]@{Growth=$g;Revenue=$rev11;NOPAT=$nopat11;Reinvestment=$reinvestment;OwnerCash=$owner11;TV=$owner11/($rate-$g);RONIC=($nopat11-$nopat10)/$reinvestment}
}

function Get-Value($path,$terminal,$extra,[decimal]$rate,[decimal]$extraTimeZero) {
    $factors=Get-Factors $rate;$pv=[decimal]0
    for($i=0;$i -lt 10;$i++){$pv+=([decimal]$path.OwnerCash[$i]+[decimal]$extra[$i])/[decimal]$factors[$i]}
    $pvt=[decimal]0
    if($null-ne$terminal){$pvt=[decimal]$terminal.TV/[decimal]$factors[9]}
    $unfloored=$pv+$pvt+$excess+$extraTimeZero
    $floored=$unfloored;if($floored-lt0){$floored=[decimal]0}
    return [pscustomobject]@{PVFlows=$pv;PVTerminal=$pvt;Unfloored=$unfloored;PerShare=$floored/$shares;UnflooredPerShare=$unfloored/$shares}
}

$z=@([decimal]0)*10
$openingNOL=[decimal]2688

$o1T=@(300,500,500,500,450,350,250,150,100,50)
$o1D=@(224,1800,5500,11000,18000,26000,34000,40000,44000,45200)
$o1GM=@([decimal]0,[decimal]0.25,[decimal]0.42,[decimal]0.50,[decimal]0.55,[decimal]0.57,[decimal]0.56,[decimal]0.54,[decimal]0.52,[decimal]0.50)
$o1RD=@(850,880,920,950,980,1000,1100,1225,1325,1400)
$o1SGA=@(200,225,250,300,350,400,475,550,625,700)
$o1DA=@(40,60,80,100,120,140,150,150,140,130)
$o1Capex=@(178,225,325,425,450,400,350,300,260,245)
$o1=Build-Path $o1T $o1D $o1GM $o1RD $o1SGA $o1DA $o1Capex ([decimal]0.03) $z $openingNOL
$o1Term=Get-Terminal $o1 ([decimal]0.005) ([decimal]0.03) $r
$o1Raw=Get-Value $o1 $o1Term $z $r ([decimal]0)
$optionProceeds=[decimal]77*[decimal]2.26
$o1Corrected=Get-Value $o1 $o1Term $z $r $optionProceeds

$o2T=@(300,450,500,500,500,500,500,500,500,500)
$o2D=@(224,250,300,320,350,360,370,380,390,400)
$o2GM=@([decimal]0,[decimal]0.10,[decimal]0.20,[decimal]0.28,[decimal]0.32,[decimal]0.35,[decimal]0.35,[decimal]0.34,[decimal]0.33,[decimal]0.32)
$o2RD=@(850,650,420,300,210,140,100,80,70,65)
$o2SGA=@(200,155,105,75,55,40,32,28,26,25)
$o2DA=@(40,55,60,60,55,45,35,30,25,22)
$o2Capex=@(178,130,90,65,50,40,32,27,24,[decimal]22.1)
$o2=Build-Path $o2T $o2D $o2GM $o2RD $o2SGA $o2DA $o2Capex ([decimal]0.02) $z $openingNOL
$o2Term=Get-Terminal $o2 ([decimal]0.0025) ([decimal]0.02) $r
$o2Value=Get-Value $o2 $o2Term $z $r ([decimal]0)

$o3T=@(150,40,0,0,0,0,0,0,0,0)
$o3D=@([decimal]94.1176470588235294117647059,[decimal]18.8235294117647058823529412,0,0,0,0,0,0,0,0)
$o3GM=@([decimal]-0.20,[decimal]-0.50,0,0,0,0,0,0,0,0)
$o3RD=@(700,250,30,0,0,0,0,0,0,0);$o3SGA=@(170,100,40,0,0,0,0,0,0,0)
$o3DA=@(25,20,10,0,0,0,0,0,0,0);$o3Capex=@(100,20,0,0,0,0,0,0,0,0);$o3Res=@(0,150,100,0,0,0,0,0,0,0)
$o3=Build-Path $o3T $o3D $o3GM $o3RD $o3SGA $o3DA $o3Capex ([decimal]0) $o3Res $openingNOL
$o3Recovery=@([decimal]0)*10
$o3Recovery[2]=$minimumCash+[decimal]0.25*[decimal]$o3.PPE[2]+[decimal]0.15*$openingIntangible
$o3Value=Get-Value $o3 $null $o3Recovery $r ([decimal]0)

$o4T=@(100,0,0,0,0,0,0,0,0,0);$o4D=@([decimal]94.1176470588235294117647059,0,0,0,0,0,0,0,0,0)
$o4GM=@([decimal]-0.50,0,0,0,0,0,0,0,0,0);$o4RD=@(650,0,0,0,0,0,0,0,0,0);$o4SGA=@(160,0,0,0,0,0,0,0,0,0)
$o4DA=@(25,0,0,0,0,0,0,0,0,0);$o4Capex=@(80,0,0,0,0,0,0,0,0,0);$o4Res=@(100,0,0,0,0,0,0,0,0,0)
$o4=Build-Path $o4T $o4D $o4GM $o4RD $o4SGA $o4DA $o4Capex ([decimal]0) $o4Res $openingNOL
$o4Value=Get-Value $o4 $null $z $r ([decimal]0)

# Independently rebuild the model's requested pre-fade test: retain P6 gross
# margin and all P6 operating/capital ratios through P10 and the terminal year.
$heldGM=@($o1GM[0],$o1GM[1],$o1GM[2],$o1GM[3],$o1GM[4],$o1GM[5],$o1GM[5],$o1GM[5],$o1GM[5],$o1GM[5])
$heldRD=@();$heldSGA=@();$heldDA=@();$heldCapex=@();$p6Rev=[decimal]$o1.Revenue[5]
for($i=0;$i -lt 10;$i++) {
    if($i -le 5){$heldRD+=$o1RD[$i];$heldSGA+=$o1SGA[$i];$heldDA+=$o1DA[$i];$heldCapex+=$o1Capex[$i]}
    else{
        $rev=[decimal]$o1.Revenue[$i]
        $heldRD+=$rev*[decimal]$o1RD[5]/$p6Rev
        $heldSGA+=$rev*[decimal]$o1SGA[5]/$p6Rev
        $heldDA+=$rev*[decimal]$o1DA[5]/$p6Rev
        $heldCapex+=$rev*[decimal]$o1Capex[5]/$p6Rev
    }
}
$o1Held=Build-Path $o1T $o1D $heldGM $heldRD $heldSGA $heldDA $heldCapex ([decimal]0.03) $z $openingNOL
$heldRev10=[decimal]$o1Held.Revenue[9];$heldRev11=$heldRev10*[decimal]1.005
$heldPretax11=$heldRev11*[decimal]$heldGM[9]-$heldRev11*[decimal]$heldRD[9]/$heldRev10-$heldRev11*[decimal]$heldSGA[9]/$heldRev10
$heldNet11=$heldPretax11*([decimal]1-[decimal]0.21)
$heldDA11=$heldRev11*[decimal]$heldDA[9]/$heldRev10
$heldCapex11=$heldRev11*[decimal]$heldCapex[9]/$heldRev10
$heldWC11=($heldRev11-$heldRev10)*[decimal]0.03
$heldOwner11=$heldNet11+$heldDA11-$heldCapex11-$heldWC11
$heldTerminal=[pscustomobject]@{TV=$heldOwner11/($r-[decimal]0.005)}
$heldRaw=Get-Value $o1Held $heldTerminal $z $r ([decimal]0
)
$heldCorrected=Get-Value $o1Held $heldTerminal $z $r $optionProceeds

$o2HeldGM=@($o2GM[0],$o2GM[1],$o2GM[2],$o2GM[3],$o2GM[4],$o2GM[5],$o2GM[5],$o2GM[5],$o2GM[5],$o2GM[5])
$o2HeldRD=@();$o2HeldSGA=@();$o2HeldDA=@();$o2HeldCapex=@();$o2p6Rev=[decimal]$o2.Revenue[5]
for($i=0;$i -lt 10;$i++) {
    if($i -le 5){$o2HeldRD+=$o2RD[$i];$o2HeldSGA+=$o2SGA[$i];$o2HeldDA+=$o2DA[$i];$o2HeldCapex+=$o2Capex[$i]}
    else{
        $rev=[decimal]$o2.Revenue[$i]
        $o2HeldRD+=$rev*[decimal]$o2RD[5]/$o2p6Rev
        $o2HeldSGA+=$rev*[decimal]$o2SGA[5]/$o2p6Rev
        $o2HeldDA+=$rev*[decimal]$o2DA[5]/$o2p6Rev
        $o2HeldCapex+=$rev*[decimal]$o2Capex[5]/$o2p6Rev
    }
}
$o2Held=Build-Path $o2T $o2D $o2HeldGM $o2HeldRD $o2HeldSGA $o2HeldDA $o2HeldCapex ([decimal]0.02) $z $openingNOL
$o2HeldValue=Get-Value $o2Held $null $z $r ([decimal]0)

# Bound the unsupported O3 recovery marks from zero through 100% of the cash,
# PP&E and intangible balances represented by the model.
$o3ZeroRecovery=@([decimal]0)*10
$o3FullRecovery=@([decimal]0)*10
$o3FullRecovery[2]=$minimumCash+[decimal]$o3.PPE[2]+$openingIntangible
$o3ZeroValue=Get-Value $o3 $null $o3ZeroRecovery $r ([decimal]0)
$o3FullValue=Get-Value $o3 $null $o3FullRecovery $r ([decimal]0)

# Joint, not-applied sensitivity: reclassify the three non-exclusive/expiring
# advantages and stress the O1 post-P5 GM, while using 9M26 book loss as a
# proxy for additional opening NOL. These overlap and are not additive.
$stressGM=@([decimal]0,[decimal]0.25,[decimal]0.42,[decimal]0.50,[decimal]0.55,[decimal]0.50,[decimal]0.45,[decimal]0.40,[decimal]0.35,[decimal]0.32)
$stress=Build-Path $o1T $o1D $stressGM $o1RD $o1SGA $o1DA $o1Capex ([decimal]0.03) $z ($openingNOL+[decimal]727)
$stressTerm=Get-Terminal $stress ([decimal]0.005) ([decimal]0.03) $r
$stressValue=Get-Value $stress $stressTerm $z $r $optionProceeds

# Applied moat-expiry correction. The AUMOVIO agreement ends March 31, 2031,
# inside P5. Starting in P6, the first full post-expiry period, cap positive
# incremental NOPAT at r times net reinvestment; retain any lower modeled
# NOPAT. This is an estimate because renewal/substitute terms are undisclosed.
$fadeOwner=@();$fadeNopat=@();$priorCorrected=[decimal]0
for($i=0;$i -lt 10;$i++){
    $modeled=[decimal]$o1.Net[$i]
    if($i -lt 5){$corrected=$modeled}
    else{
        $netReinvestment=[decimal]$o1.Capex[$i]-[decimal]$o1.DA[$i]+[decimal]$o1.WC[$i]
        $allowed=$priorCorrected
        if($netReinvestment -gt 0){$allowed=$priorCorrected+$r*$netReinvestment}
        if($modeled -lt $allowed){$corrected=$modeled}else{$corrected=$allowed}
    }
    $fadeNopat+=$corrected
    $fadeOwner+=($corrected+[decimal]$o1.DA[$i]-[decimal]$o1.Capex[$i]-[decimal]$o1.WC[$i])
    $priorCorrected=$corrected
}
$fadePath=[pscustomobject]@{OwnerCash=$fadeOwner}
$fadeNopat10=[decimal]$fadeNopat[9]
$fadeNopat11=$fadeNopat10*([decimal]1+[decimal]0.005)
$fadeReinvestment=($fadeNopat11-$fadeNopat10)/$r
$fadeOwner11=$fadeNopat11-$fadeReinvestment
$fadeTerminal=[pscustomobject]@{TV=$fadeOwner11/($r-[decimal]0.005)}
$o1MoatFadeRaw=Get-Value $fadePath $fadeTerminal $z $r ([decimal]0)
$o1MoatFadeWithOptions=Get-Value $fadePath $fadeTerminal $z $r $optionProceeds

$weighted=[decimal]0.44*$o1Corrected.PerShare+[decimal]0.23*$o2Value.PerShare+[decimal]0.23*$o3Value.PerShare+[decimal]0.10*$o4Value.PerShare
$weightedStress=[decimal]0.44*$stressValue.PerShare
$maxBalanceError=[decimal]0
foreach($p in @($o1,$o2,$o3,$o4)){foreach($e in $p.BalanceError){if($e-lt0){$a=-[decimal]$e}else{$a=[decimal]$e};if($a-gt$maxBalanceError){$maxBalanceError=$a}}}
$o1Ronic=@();$priorNopat=[decimal]0
for($i=0;$i -lt 10;$i++){
    $reinv=[decimal]$o1.Capex[$i]-[decimal]$o1.DA[$i]+[decimal]$o1.WC[$i]
    if($reinv-ne0){$o1Ronic+=([decimal]$o1.Net[$i]-$priorNopat)/$reinv}else{$o1Ronic+=$null}
    $priorNopat=[decimal]$o1.Net[$i]
}

"CHECK known=$([decimal]1/[decimal]4)"
"BASELINE revenue=$ttmRevenue net=$ttmNetIncome da=$ttmDA capex=$ttmCapex wc=$ttmWC owner=$ttmOwnerCash"
"RATE treasury=$treasury10 erp=$erp r=$r PROB=$([decimal]0.44+[decimal]0.23+[decimal]0.23+[decimal]0.10)"
"TIMING excess=$excess openingPPE=$openingPPE optionProceeds=$optionProceeds"
"O1 raw=$($o1Raw.PerShare) raw_equity=$($o1Raw.Unfloored) corrected=$($o1Corrected.PerShare) corrected_equity=$($o1Corrected.Unfloored) pvflows=$($o1Corrected.PVFlows) pvterm=$($o1Corrected.PVTerminal) termRONIC=$($o1Term.RONIC)"
"O2 floored=$($o2Value.PerShare) equity=$($o2Value.Unfloored) unfloored=$($o2Value.UnflooredPerShare) pvflows=$($o2Value.PVFlows) pvterm=$($o2Value.PVTerminal)"
"O3 recovery=$($o3Recovery[2]) floored=$($o3Value.PerShare) equity=$($o3Value.Unfloored) unfloored=$($o3Value.UnflooredPerShare) pvflows=$($o3Value.PVFlows)"
"O4 floored=$($o4Value.PerShare) equity=$($o4Value.Unfloored) unfloored=$($o4Value.UnflooredPerShare) pvflows=$($o4Value.PVFlows)"
"WEIGHTED=$weighted BALANCE_ERROR_MAX=$maxBalanceError"
"FADE O1_raw=$($heldRaw.PerShare) O1_corrected=$($heldCorrected.PerShare) O2=$($o2HeldValue.PerShare) O2_unfloored=$($o2HeldValue.UnflooredPerShare)"
"O3_RECOVERY_BOUND zero=$($o3ZeroValue.PerShare) zero_unfloored=$($o3ZeroValue.UnflooredPerShare) full_recovery=$($o3FullRecovery[2]) full=$($o3FullValue.PerShare) full_unfloored=$($o3FullValue.UnflooredPerShare) weighted_full=$([decimal]0.23*$o3FullValue.PerShare)"
"O1_RONIC P1=$($o1Ronic[0]) P2=$($o1Ronic[1]) P3=$($o1Ronic[2]) P4=$($o1Ronic[3]) P5=$($o1Ronic[4]) P6=$($o1Ronic[5]) P7=$($o1Ronic[6]) P8=$($o1Ronic[7]) P9=$($o1Ronic[8]) P10=$($o1Ronic[9])"
"MOAT_FADE raw=$($o1MoatFadeRaw.PerShare) with_options=$($o1MoatFadeWithOptions.PerShare) weighted_raw=$([decimal]0.44*$o1MoatFadeRaw.PerShare) weighted_with_options=$([decimal]0.44*$o1MoatFadeWithOptions.PerShare) P5_NOPAT=$($fadeNopat[4]) P6=$($fadeNopat[5]) P7=$($fadeNopat[6]) P10=$($fadeNopat[9]) TERM_OCF=$fadeOwner11"
"JOINT_STRESS O1=$($stressValue.PerShare) weighted=$weightedStress"
