$ErrorActionPreference = 'Stop'

# All monetary amounts are $ millions; all arithmetic inputs are decimal.
$r = [decimal]0.0918
$shares = [decimal]2211.447857
$sepLiquid = [decimal]1034
$minimumCash = [decimal]500
$elapsedQ4CashUse = [decimal]250 * [decimal]29 / [decimal]92
$valuationDateExcess = $sepLiquid - $elapsedQ4CashUse - $minimumCash
$openingPPE = [decimal]164 + ([decimal]92 - [decimal]56) - ([decimal]18 - [decimal]12)
$openingNWC = [decimal]-59
$openingIntangible = [decimal]617
$openingFederalNOL = [decimal]2688

$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function Get-DiscountFactors([decimal]$rate) {
    $answer = @()
    $factor = [decimal]1
    for ($i = 0; $i -lt 10; $i++) {
        $factor = $factor * ([decimal]1 + $rate)
        $answer += $factor
    }
    return $answer
}

function Get-TaxSchedule($pretax) {
    $tax = @(); $net = @(); $nolEnd = @()
    $nol = $openingFederalNOL
    for ($i = 0; $i -lt 10; $i++) {
        $p = [decimal]$pretax[$i]
        $t = [decimal]0
        if ($p -lt 0) {
            $nol = $nol - $p
        } elseif ($p -gt 0) {
            $maxDeduction = $p * [decimal]0.80
            $deduction = $maxDeduction
            if ($nol -lt $maxDeduction) { $deduction = $nol }
            $nol = $nol - $deduction
            $t = ($p - $deduction) * [decimal]0.21
        }
        $tax += $t
        $net += ($p - $t)
        $nolEnd += $nol
    }
    return [pscustomobject]@{Tax=$tax; Net=$net; NOL=$nolEnd}
}

function New-OperatingSchedule($id,$taas,$daas,$grossMargin,$rd,$sga,$sbc,$da,$capex,[decimal]$wcRate,$restructuring) {
    $revenue=@(); $cost=@(); $grossProfit=@(); $operating=@(); $wc=@(); $ppe=@(); $nwc=@(); $ic=@()
    $priorRevenue=[decimal]7; $ppeBalance=$openingPPE; $nwcBalance=$openingNWC
    for ($i=0; $i -lt 10; $i++) {
        $rev = [decimal]$taas[$i] * [decimal]0.4 + [decimal]$daas[$i] * [decimal]0.2125
        $gp = $rev * [decimal]$grossMargin[$i]
        $cor = $rev - $gp
        $op = $gp - [decimal]$rd[$i] - [decimal]$sga[$i] - [decimal]$restructuring[$i]
        $wci = ($rev - $priorRevenue) * $wcRate
        $ppeBalance = $ppeBalance + [decimal]$capex[$i] - [decimal]$da[$i]
        $nwcBalance = $nwcBalance + $wci
        $revenue += $rev; $cost += $cor; $grossProfit += $gp; $operating += $op; $wc += $wci
        $ppe += $ppeBalance; $nwc += $nwcBalance
        $ic += ($minimumCash + $ppeBalance + $nwcBalance + $openingIntangible)
        $priorRevenue = $rev
    }
    $taxResult = Get-TaxSchedule $operating
    $ownerCash=@(); $ownerFunding=@(); $cashAvailable=@()
    for ($i=0; $i -lt 10; $i++) {
        $oc = [decimal]$taxResult.Net[$i] + [decimal]$da[$i] - [decimal]$capex[$i] - [decimal]$wc[$i]
        $ownerCash += $oc
        if ($oc -lt 0) { $ownerFunding += (-$oc); $cashAvailable += [decimal]0 }
        else { $ownerFunding += [decimal]0; $cashAvailable += $oc }
    }
    return [pscustomobject]@{
        ID=$id; TaaS=$taas; DaaS=$daas; Revenue=$revenue; Cost=$cost; GrossProfit=$grossProfit;
        GrossMargin=$grossMargin; RD=$rd; SGA=$sga; SBC=$sbc; Restructuring=$restructuring;
        Operating=$operating; Tax=$taxResult.Tax; Net=$taxResult.Net; NOL=$taxResult.NOL;
        DA=$da; Capex=$capex; WC=$wc; OwnerCash=$ownerCash; Funding=$ownerFunding;
        CashAvailable=$cashAvailable; Cash=@($minimumCash)*10; PPE=$ppe; NWC=$nwc; InvestedCapital=$ic
    }
}

function Get-Terminal($schedule,[decimal]$g,[decimal]$rate,[decimal]$wcRate) {
    $i=9
    $rev10=[decimal]$schedule.Revenue[$i]
    $nopat10=[decimal]$schedule.Net[$i]
    $rev11=$rev10*([decimal]1+$g)
    $gm=[decimal]$schedule.GrossMargin[$i]
    $rdRatio=[decimal]$schedule.RD[$i]/$rev10
    $sgaRatio=[decimal]$schedule.SGA[$i]/$rev10
    $daRatio=[decimal]$schedule.DA[$i]/$rev10
    $pretax11=$rev11*$gm-$rev11*$rdRatio-$rev11*$sgaRatio
    $terminalTaxRate=[decimal]0.21
    if (([decimal]$schedule.NOL[9] -gt 0) -and ($pretax11 -gt 0)) { $terminalTaxRate=[decimal]0.042 }
    $tax11=$pretax11*$terminalTaxRate
    $nopat11=$pretax11-$tax11
    $reinvestment=$nopat10*$g/$rate
    $wc11=($rev11-$rev10)*$wcRate
    $da11=$rev11*$daRatio
    $capex11=$da11+$reinvestment-$wc11
    $owner11=$nopat11+$da11-$capex11-$wc11
    $reinvestmentRate=$reinvestment/$nopat10
    $ronic1=$g/$reinvestmentRate
    $ronic2=($nopat11-$nopat10)/$reinvestment
    $tv=$owner11/($rate-$g)
    return [pscustomobject]@{Growth=$g; Revenue=$rev11; Pretax=$pretax11; Tax=$tax11; NOPAT=$nopat11; DA=$da11; Capex=$capex11; WC=$wc11; Reinvestment=$reinvestment; ReinvestmentRate=$reinvestmentRate; RONIC1=$ronic1; RONIC2=$ronic2; OwnerCash=$owner11; TV=$tv}
}

function Get-Valuation($schedule,$terminal,[decimal]$rate,$extraFlow) {
    $factors=Get-DiscountFactors $rate
    $pvFlows=[decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $flow=[decimal]$schedule.OwnerCash[$i]+[decimal]$extraFlow[$i]
        $pvFlows += $flow/[decimal]$factors[$i]
    }
    $pvTerminal=[decimal]0
    if ($null -ne $terminal) { $pvTerminal=[decimal]$terminal.OwnerCash/($rate-[decimal]$terminal.Growth)/[decimal]$factors[9] }
    $unfloored=$pvFlows+$pvTerminal+$valuationDateExcess
    $floored=$unfloored
    if ($floored -lt 0) { $floored=[decimal]0 }
    return [pscustomobject]@{PVFlows=$pvFlows; PVTerminal=$pvTerminal; Excess=$valuationDateExcess; Unfloored=$unfloored; Floored=$floored; PerShare=$floored/$shares; UnflooredPerShare=$unfloored/$shares}
}

$zero=@([decimal]0)*10

# O1 OEM Platform
$o1TaaS=@(300,500,500,500,450,350,250,150,100,50)
$o1DaaS=@(224,1800,5500,11000,18000,26000,34000,40000,44000,45200)
$o1GM=@([decimal]0,[decimal]0.25,[decimal]0.42,[decimal]0.50,[decimal]0.55,[decimal]0.57,[decimal]0.56,[decimal]0.54,[decimal]0.52,[decimal]0.50)
$o1RD=@(850,880,920,950,980,1000,1100,1225,1325,1400)
$o1SGA=@(200,225,250,300,350,400,475,550,625,700)
$o1SBC=@(220,230,240,250,260,260,250,240,230,220)
$o1DA=@(40,60,80,100,120,140,150,150,140,130)
$o1Capex=@(178,225,325,425,450,400,350,300,260,245)
$o1=New-OperatingSchedule 'O1' $o1TaaS $o1DaaS $o1GM $o1RD $o1SGA $o1SBC $o1DA $o1Capex ([decimal]0.03) $zero
$o1Terminal=Get-Terminal $o1 ([decimal]0.005) $r ([decimal]0.03)
$o1Value=Get-Valuation $o1 $o1Terminal $r $zero

# O2 Corridor Hybrid
$o2TaaS=@(300,450,500,500,500,500,500,500,500,500)
$o2DaaS=@(224,250,300,320,350,360,370,380,390,400)
$o2GM=@([decimal]0,[decimal]0.10,[decimal]0.20,[decimal]0.28,[decimal]0.32,[decimal]0.35,[decimal]0.35,[decimal]0.34,[decimal]0.33,[decimal]0.32)
$o2RD=@(850,650,420,300,210,140,100,80,70,65)
$o2SGA=@(200,155,105,75,55,40,32,28,26,25)
$o2SBC=@(220,180,140,100,80,70,60,55,50,45)
$o2DA=@(40,55,60,60,55,45,35,30,25,22)
$o2Capex=@(178,130,90,65,50,40,32,27,24,[decimal]22.1)
$o2=New-OperatingSchedule 'O2' $o2TaaS $o2DaaS $o2GM $o2RD $o2SGA $o2SBC $o2DA $o2Capex ([decimal]0.02) $zero
$o2Terminal=Get-Terminal $o2 ([decimal]0.0025) $r ([decimal]0.02)
$o2Value=Get-Valuation $o2 $o2Terminal $r $zero

# O3 Solvent Retreat; the durable decision occurs in P2 and is confirmed in P3.
$o3TaaS=@(150,40,0,0,0,0,0,0,0,0)
$o3DaaS=@([decimal]94.1176470588235294117647059,[decimal]18.8235294117647058823529412,0,0,0,0,0,0,0,0)
$o3GM=@([decimal]-0.20,[decimal]-0.50,0,0,0,0,0,0,0,0)
$o3RD=@(700,250,30,0,0,0,0,0,0,0)
$o3SGA=@(170,100,40,0,0,0,0,0,0,0)
$o3SBC=@(180,80,20,0,0,0,0,0,0,0)
$o3DA=@(25,20,10,0,0,0,0,0,0,0)
$o3Capex=@(100,20,0,0,0,0,0,0,0,0)
$o3Restruct=@(0,150,100,0,0,0,0,0,0,0)
$o3=New-OperatingSchedule 'O3' $o3TaaS $o3DaaS $o3GM $o3RD $o3SGA $o3SBC $o3DA $o3Capex ([decimal]0) $o3Restruct
$o3Recovery=@(0,0,0,0,0,0,0,0,0,0)
$o3Recovery[2]=$minimumCash+([decimal]0.25*[decimal]$o3.PPE[2])+([decimal]0.15*$openingIntangible)
$o3Value=Get-Valuation $o3 $null $r $o3Recovery

# O4 Funding Failure; formal common impairment occurs during P1.
$o4TaaS=@(100,0,0,0,0,0,0,0,0,0)
$o4DaaS=@([decimal]94.1176470588235294117647059,0,0,0,0,0,0,0,0,0)
$o4GM=@([decimal]-0.50,0,0,0,0,0,0,0,0,0)
$o4RD=@(650,0,0,0,0,0,0,0,0,0)
$o4SGA=@(160,0,0,0,0,0,0,0,0,0)
$o4SBC=@(180,0,0,0,0,0,0,0,0,0)
$o4DA=@(25,0,0,0,0,0,0,0,0,0)
$o4Capex=@(80,0,0,0,0,0,0,0,0,0)
$o4Restruct=@(100,0,0,0,0,0,0,0,0,0)
$o4=New-OperatingSchedule 'O4' $o4TaaS $o4DaaS $o4GM $o4RD $o4SGA $o4SBC $o4DA $o4Capex ([decimal]0) $o4Restruct
for($i=0;$i -lt 10;$i++) { $o4.Funding[$i]=[decimal]0 }
$o4Value=Get-Valuation $o4 $null $r $zero

# Pre-fade O1 sensitivity: retain P6 operating and capital ratios for P7-P10 and terminal.
$heldGM=@($o1GM[0],$o1GM[1],$o1GM[2],$o1GM[3],$o1GM[4],$o1GM[5],$o1GM[5],$o1GM[5],$o1GM[5],$o1GM[5])
$heldRD=@(); $heldSGA=@(); $heldDA=@(); $heldCapex=@()
$p6Rev=[decimal]$o1.Revenue[5]
for($i=0;$i -lt 10;$i++) {
    if($i -le 5) { $heldRD += $o1RD[$i]; $heldSGA += $o1SGA[$i]; $heldDA += $o1DA[$i]; $heldCapex += $o1Capex[$i] }
    else {
        $rev=[decimal]$o1.Revenue[$i]
        $heldRD += $rev*[decimal]$o1RD[5]/$p6Rev
        $heldSGA += $rev*[decimal]$o1SGA[5]/$p6Rev
        $heldDA += $rev*[decimal]$o1DA[5]/$p6Rev
        $heldCapex += $rev*[decimal]$o1Capex[5]/$p6Rev
    }
}
$o1Held=New-OperatingSchedule 'O1-held' $o1TaaS $o1DaaS $heldGM $heldRD $heldSGA $o1SBC $heldDA $heldCapex ([decimal]0.03) $zero
$rev10=[decimal]$o1Held.Revenue[9]; $rev11=$rev10*[decimal]1.005
$gm=[decimal]$heldGM[9]; $rdRatio=[decimal]$heldRD[9]/$rev10; $sgaRatio=[decimal]$heldSGA[9]/$rev10; $daRatio=[decimal]$heldDA[9]/$rev10; $capexRatio=[decimal]$heldCapex[9]/$rev10
$pretax11=$rev11*$gm-$rev11*$rdRatio-$rev11*$sgaRatio; $tax11=$pretax11*[decimal]0.21; $net11=$pretax11-$tax11
$da11=$rev11*$daRatio; $capex11=$rev11*$capexRatio; $wc11=($rev11-$rev10)*[decimal]0.03; $owner11=$net11+$da11-$capex11-$wc11
$o1HeldTerminal=[pscustomobject]@{Growth=[decimal]0.005;OwnerCash=$owner11}
$o1HeldValue=Get-Valuation $o1Held $o1HeldTerminal $r $zero

# Pre-fade O2 sensitivity: retain P6 ratios. They remain loss-making, so a
# rational continuing-business terminal value is zero rather than a negative perpetuity.
$o2HeldGM=@($o2GM[0],$o2GM[1],$o2GM[2],$o2GM[3],$o2GM[4],$o2GM[5],$o2GM[5],$o2GM[5],$o2GM[5],$o2GM[5])
$o2HeldRD=@(); $o2HeldSGA=@(); $o2HeldDA=@(); $o2HeldCapex=@(); $o2p6Rev=[decimal]$o2.Revenue[5]
for($i=0;$i -lt 10;$i++) {
    if($i -le 5) { $o2HeldRD += $o2RD[$i]; $o2HeldSGA += $o2SGA[$i]; $o2HeldDA += $o2DA[$i]; $o2HeldCapex += $o2Capex[$i] }
    else {
        $rev=[decimal]$o2.Revenue[$i]
        $o2HeldRD += $rev*[decimal]$o2RD[5]/$o2p6Rev
        $o2HeldSGA += $rev*[decimal]$o2SGA[5]/$o2p6Rev
        $o2HeldDA += $rev*[decimal]$o2DA[5]/$o2p6Rev
        $o2HeldCapex += $rev*[decimal]$o2Capex[5]/$o2p6Rev
    }
}
$o2Held=New-OperatingSchedule 'O2-held' $o2TaaS $o2DaaS $o2HeldGM $o2HeldRD $o2HeldSGA $o2SBC $o2HeldDA $o2HeldCapex ([decimal]0.02) $zero
$o2HeldValue=Get-Valuation $o2Held $null $r $zero

# Rate sensitivities hold operating and terminal cash flows fixed.
function Get-RateSensitivity($schedule,$terminal,[decimal]$g,$extra) {
    $out=@()
    foreach($rate in @([decimal]0.0818,[decimal]0.0918,[decimal]0.1018)) {
        $termForRate=$null
        if($null -ne $terminal) { $termForRate=[pscustomobject]@{Growth=$g;OwnerCash=[decimal]$terminal.OwnerCash} }
        $v=Get-Valuation $schedule $termForRate $rate $extra
        $out += [pscustomobject]@{Rate=$rate;Unfloored=$v.Unfloored;PerShare=$v.PerShare;UnflooredPerShare=$v.UnflooredPerShare}
    }
    return $out
}

$o1Rates=Get-RateSensitivity $o1 $o1Terminal ([decimal]0.005) $zero
$o2Rates=Get-RateSensitivity $o2 $o2Terminal ([decimal]0.0025) $zero
$o3Rates=Get-RateSensitivity $o3 $null ([decimal]0) $o3Recovery
$o4Rates=Get-RateSensitivity $o4 $null ([decimal]0) $zero

function Show-Schedule($s) {
    "SCHEDULE $($s.ID)"
    for($i=0;$i -lt 10;$i++) {
        [pscustomobject]@{
            P=$i+1; Date=$dates[$i]; TaaS=$s.TaaS[$i]; DaaS=$s.DaaS[$i]; Revenue=$s.Revenue[$i]; Cost=$s.Cost[$i];
            GP=$s.GrossProfit[$i]; RD=$s.RD[$i]; SGA=$s.SGA[$i]; Restruct=$s.Restructuring[$i]; OpIncome=$s.Operating[$i];
            Tax=$s.Tax[$i]; NetIncome=$s.Net[$i]; SBC=$s.SBC[$i]; DA=$s.DA[$i]; Capex=$s.Capex[$i]; WC=$s.WC[$i];
            OwnerCash=$s.OwnerCash[$i]; Funding=$s.Funding[$i]; Cash=$s.Cash[$i]; PPE=$s.PPE[$i]; NWC=$s.NWC[$i]; IC=$s.InvestedCapital[$i]
        } | Format-List
    }
}

"CHECK 1/4=$([decimal]1/[decimal]4)"
"TIMING elapsedQ4CashUse=$elapsedQ4CashUse valuationDateExcess=$valuationDateExcess openingPPE=$openingPPE"
Show-Schedule $o1
"O1 TERMINAL"; $o1Terminal | Format-List
"O1 VALUE"; $o1Value | Format-List
"O1 HELD VALUE"; $o1HeldValue | Format-List
"O1 RATE"; $o1Rates | Format-Table -AutoSize
Show-Schedule $o2
"O2 TERMINAL"; $o2Terminal | Format-List
"O2 VALUE"; $o2Value | Format-List
"O2 RATE"; $o2Rates | Format-Table -AutoSize
Show-Schedule $o3
"O3 RECOVERY=$($o3Recovery[2])"; "O3 VALUE"; $o3Value | Format-List; "O3 RATE"; $o3Rates | Format-Table -AutoSize
Show-Schedule $o4
"O4 VALUE"; $o4Value | Format-List; "O4 RATE"; $o4Rates | Format-Table -AutoSize
$weighted=[decimal]0.44*$o1Value.PerShare+[decimal]0.23*$o2Value.PerShare+[decimal]0.23*$o3Value.PerShare+[decimal]0.10*$o4Value.PerShare
"WEIGHTED PER SHARE=$weighted"
"PROB SUM=$([decimal]0.44+[decimal]0.23+[decimal]0.23+[decimal]0.10)"
"SUMMARY O1_TERM Rev=$($o1Terminal.Revenue) NOPAT=$($o1Terminal.NOPAT) DA=$($o1Terminal.DA) Capex=$($o1Terminal.Capex) WC=$($o1Terminal.WC) Reinv=$($o1Terminal.Reinvestment) ReinvRate=$($o1Terminal.ReinvestmentRate) RONIC1=$($o1Terminal.RONIC1) RONIC2=$($o1Terminal.RONIC2) OCF=$($o1Terminal.OwnerCash)"
"SUMMARY O2_TERM Rev=$($o2Terminal.Revenue) NOPAT=$($o2Terminal.NOPAT) DA=$($o2Terminal.DA) Capex=$($o2Terminal.Capex) WC=$($o2Terminal.WC) Reinv=$($o2Terminal.Reinvestment) ReinvRate=$($o2Terminal.ReinvestmentRate) RONIC1=$($o2Terminal.RONIC1) RONIC2=$($o2Terminal.RONIC2) OCF=$($o2Terminal.OwnerCash)"
"SUMMARY VALUES O1=$($o1Value.PerShare) O1Held=$($o1HeldValue.PerShare) O2=$($o2Value.PerShare) O2Unfloored=$($o2Value.UnflooredPerShare) O2Held=$($o2HeldValue.PerShare) O2HeldUnfloored=$($o2HeldValue.UnflooredPerShare) O3=$($o3Value.PerShare) O3Unfloored=$($o3Value.UnflooredPerShare) O4=$($o4Value.PerShare) O4Unfloored=$($o4Value.UnflooredPerShare) Weighted=$weighted"
foreach($x in $o1Rates){ "SUMMARY RATE O1 r=$($x.Rate) ps=$($x.PerShare) unfloored=$($x.UnflooredPerShare)" }
foreach($x in $o2Rates){ "SUMMARY RATE O2 r=$($x.Rate) ps=$($x.PerShare) unfloored=$($x.UnflooredPerShare)" }
foreach($x in $o3Rates){ "SUMMARY RATE O3 r=$($x.Rate) ps=$($x.PerShare) unfloored=$($x.UnflooredPerShare)" }
foreach($x in $o4Rates){ "SUMMARY RATE O4 r=$($x.Rate) ps=$($x.PerShare) unfloored=$($x.UnflooredPerShare)" }
