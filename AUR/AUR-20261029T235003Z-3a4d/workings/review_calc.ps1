$ErrorActionPreference = 'Stop'

# Independent final-review reconstruction from the stated drivers.
# Monetary amounts are $ millions. Every input is decimal.
$r = [decimal]0.0918
$shares = [decimal]2211.447857
$minimumCash = [decimal]500
$openingPPE = [decimal]189
$openingNWC = [decimal]-59
$intangible = [decimal]617
$openingNOL = [decimal]2688
$excess = [decimal]141 + [decimal]893 - $minimumCash - ([decimal]250 * [decimal]29 / [decimal]92)
$optionProceeds = [decimal]77 * [decimal]2.26

function Factors([decimal]$rate) {
    $out = @(); $factor = [decimal]1
    for ($i=0; $i -lt 10; $i++) {
        $factor = $factor * ([decimal]1 + $rate)
        $out += $factor
    }
    return $out
}

function RebuildOperatingPath($taas,$daas,$gm,$rd,$sga,$da,$capex,[decimal]$wcRate,$restruct) {
    $revenue=@(); $pretax=@(); $tax=@(); $net=@(); $wc=@(); $owner=@(); $ppe=@()
    $priorRevenue=[decimal]7; $nol=$openingNOL; $ppeBalance=$openingPPE
    for ($i=0; $i -lt 10; $i++) {
        $rev=[decimal]$taas[$i]*[decimal]0.4 + [decimal]$daas[$i]*[decimal]0.2125
        $pt=$rev*[decimal]$gm[$i] - [decimal]$rd[$i] - [decimal]$sga[$i] - [decimal]$restruct[$i]
        $cashTax=[decimal]0
        if ($pt -lt 0) {
            $nol = $nol - $pt
        } elseif ($pt -gt 0) {
            $deduction=$pt*[decimal]0.8
            if ($nol -lt $deduction) { $deduction=$nol }
            $nol=$nol-$deduction
            $cashTax=($pt-$deduction)*[decimal]0.21
        }
        $ni=$pt-$cashTax
        $wcInvestment=($rev-$priorRevenue)*$wcRate
        $oc=$ni+[decimal]$da[$i]-[decimal]$capex[$i]-$wcInvestment
        $ppeBalance=$ppeBalance+[decimal]$capex[$i]-[decimal]$da[$i]
        $revenue+=$rev; $pretax+=$pt; $tax+=$cashTax; $net+=$ni
        $wc+=$wcInvestment; $owner+=$oc; $ppe+=$ppeBalance
        $priorRevenue=$rev
    }
    return [pscustomobject]@{Revenue=$revenue;Pretax=$pretax;Tax=$tax;Net=$net;WC=$wc;Owner=$owner;PPE=$ppe;EndingNOL=$nol;GM=$gm;RD=$rd;SGA=$sga;DA=$da;Capex=$capex}
}

function DiscountFlows($flows,[decimal]$rate) {
    $f=Factors $rate; $pv=[decimal]0; $byPeriod=@()
    for ($i=0; $i -lt 10; $i++) {
        $periodPV=[decimal]$flows[$i]/[decimal]$f[$i]
        $byPeriod+=$periodPV; $pv+=$periodPV
    }
    return [pscustomobject]@{PV=$pv;ByPeriod=$byPeriod;Factors=$f}
}

function TerminalFromP10($path,[decimal]$g,[decimal]$wcRate) {
    $rev10=[decimal]$path.Revenue[9]
    $nopat10=[decimal]$path.Net[9]
    $rev11=$rev10*([decimal]1+$g)
    $pretax11=$rev11*[decimal]$path.GM[9]
    $pretax11=$pretax11-$rev11*[decimal]$path.RD[9]/$rev10
    $pretax11=$pretax11-$rev11*[decimal]$path.SGA[9]/$rev10
    $taxRate=[decimal]0.21
    if ([decimal]$path.EndingNOL -gt 0) { $taxRate=[decimal]0.042 }
    $nopat11=$pretax11*([decimal]1-$taxRate)
    $reinvestment=$nopat10*$g/$r
    $wc11=($rev11-$rev10)*$wcRate
    $da11=$rev11*[decimal]$path.DA[9]/$rev10
    $capex11=$da11+$reinvestment-$wc11
    $owner11=$nopat11+$da11-$capex11-$wc11
    $tv=$owner11/($r-$g)
    return [pscustomobject]@{Revenue=$rev11;Pretax=$pretax11;TaxRate=$taxRate;NOPAT=$nopat11;Reinvestment=$reinvestment;WC=$wc11;DA=$da11;Capex=$capex11;Owner=$owner11;TV=$tv}
}

$zero=@([decimal]0)*10

# O1: independently rebuild all explicit cash flows and terminal value.
$o1=RebuildOperatingPath `
    @(300,500,500,500,450,350,250,150,100,50) `
    @(224,1800,5500,11000,18000,26000,34000,40000,44000,45200) `
    @([decimal]0,[decimal]0.25,[decimal]0.42,[decimal]0.50,[decimal]0.55,[decimal]0.57,[decimal]0.56,[decimal]0.54,[decimal]0.52,[decimal]0.50) `
    @(850,880,920,950,980,1000,1100,1225,1325,1400) `
    @(200,225,250,300,350,400,475,550,625,700) `
    @(40,60,80,100,120,140,150,150,140,130) `
    @(178,225,325,425,450,400,350,300,260,245) `
    ([decimal]0.03) $zero
$o1Discount=DiscountFlows $o1.Owner $r
$o1Terminal=TerminalFromP10 $o1 ([decimal]0.005) ([decimal]0.03)
$o1PVTerminal=$o1Terminal.TV/(Factors $r)[9]
$o1BeforeEquity=$o1Discount.PV+$o1PVTerminal+$excess
$o1AfterEquity=$o1BeforeEquity+$optionProceeds
$o1Before=$o1BeforeEquity/$shares
$o1After=$o1AfterEquity/$shares

# O2: PP&E changed, but cash flow and equity value do not depend on opening PP&E.
$o2=RebuildOperatingPath `
    @(300,450,500,500,500,500,500,500,500,500) `
    @(224,250,300,320,350,360,370,380,390,400) `
    @([decimal]0,[decimal]0.10,[decimal]0.20,[decimal]0.28,[decimal]0.32,[decimal]0.35,[decimal]0.35,[decimal]0.34,[decimal]0.33,[decimal]0.32) `
    @(850,650,420,300,210,140,100,80,70,65) `
    @(200,155,105,75,55,40,32,28,26,25) `
    @(40,55,60,60,55,45,35,30,25,22) `
    @(178,130,90,65,50,40,32,27,24,[decimal]22.1) `
    ([decimal]0.02) $zero
$o2Discount=DiscountFlows $o2.Owner $r
$o2Terminal=TerminalFromP10 $o2 ([decimal]0.0025) ([decimal]0.02)
$o2PVTerminal=$o2Terminal.TV/(Factors $r)[9]
$o2Equity=$o2Discount.PV+$o2PVTerminal+$excess
$o2Unfloored=$o2Equity/$shares
$o2Fair=[decimal]0
if ($o2Equity -gt 0) { $o2Fair=$o2Unfloored }

# O3: direct September PP&E changes P3 recovery and therefore the unfloored value.
$o3=RebuildOperatingPath `
    @(150,40,0,0,0,0,0,0,0,0) `
    @([decimal]94.1176470588235294117647059,[decimal]18.8235294117647058823529412,0,0,0,0,0,0,0,0) `
    @([decimal]-0.20,[decimal]-0.50,0,0,0,0,0,0,0,0) `
    @(700,250,30,0,0,0,0,0,0,0) `
    @(170,100,40,0,0,0,0,0,0,0) `
    @(25,20,10,0,0,0,0,0,0,0) `
    @(100,20,0,0,0,0,0,0,0,0) `
    ([decimal]0) @(0,150,100,0,0,0,0,0,0,0)
$o3NewRecovery=$minimumCash+[decimal]0.25*[decimal]$o3.PPE[2]+[decimal]0.15*$intangible
$o3OldRecovery=$minimumCash+[decimal]0.25*([decimal]$o3.PPE[2]+[decimal]5)+[decimal]0.15*$intangible
$o3NewFlows=@(); $o3OldFlows=@()
for ($i=0; $i -lt 10; $i++) {
    $new=[decimal]$o3.Owner[$i]; $old=$new
    if ($i -eq 2) { $new+=$o3NewRecovery; $old+=$o3OldRecovery }
    $o3NewFlows+=$new; $o3OldFlows+=$old
}
$o3NewDiscount=DiscountFlows $o3NewFlows $r
$o3OldDiscount=DiscountFlows $o3OldFlows $r
$o3NewEquity=$o3NewDiscount.PV+$excess
$o3OldEquity=$o3OldDiscount.PV+$excess
$o3NewUnfloored=$o3NewEquity/$shares
$o3OldUnfloored=$o3OldEquity/$shares
$o3Fair=[decimal]0
if ($o3NewEquity -gt 0) { $o3Fair=$o3NewUnfloored }

# O4: PP&E changed, but there is no recovery or terminal value.
$o4=RebuildOperatingPath `
    @(100,0,0,0,0,0,0,0,0,0) `
    @([decimal]94.1176470588235294117647059,0,0,0,0,0,0,0,0,0) `
    @([decimal]-0.50,0,0,0,0,0,0,0,0,0) `
    @(650,0,0,0,0,0,0,0,0,0) `
    @(160,0,0,0,0,0,0,0,0,0) `
    @(25,0,0,0,0,0,0,0,0,0) `
    @(80,0,0,0,0,0,0,0,0,0) `
    ([decimal]0) @(100,0,0,0,0,0,0,0,0,0)
$o4Discount=DiscountFlows $o4.Owner $r
$o4Equity=$o4Discount.PV+$excess
$o4Unfloored=$o4Equity/$shares
$o4Fair=[decimal]0
if ($o4Equity -gt 0) { $o4Fair=$o4Unfloored }

$p1=[decimal]0.44; $p2=[decimal]0.23; $p3=[decimal]0.23; $p4=[decimal]0.10
$probabilityTotal=$p1+$p2+$p3+$p4
$weighted=$p1*$o1After+$p2*$o2Fair+$p3*$o3Fair+$p4*$o4Fair
$weightedBefore=$p1*$o1Before

"KNOWN=$([decimal]1/[decimal]4)"
"INPUT r=$r excess=$excess shares=$shares options=$optionProceeds probability=$probabilityTotal"
"O1 before=$o1Before after=$o1After delta=$($o1After-$o1Before) weighted_delta=$($p1*($o1After-$o1Before))"
"O1 pv_explicit=$($o1Discount.PV) terminal=$($o1Terminal.TV) pv_terminal=$o1PVTerminal equity_before=$o1BeforeEquity equity_after=$o1AfterEquity"
"O1 terminal_revenue=$($o1Terminal.Revenue) terminal_nopat=$($o1Terminal.NOPAT) terminal_reinvestment=$($o1Terminal.Reinvestment) terminal_owner=$($o1Terminal.Owner)"
for ($i=0; $i -lt 10; $i++) {
    "O1_P$($i+1) revenue=$($o1.Revenue[$i]) net=$($o1.Net[$i]) da=$($o1.DA[$i]) capex=$($o1.Capex[$i]) wc=$($o1.WC[$i]) owner=$($o1.Owner[$i]) factor=$($o1Discount.Factors[$i]) pv=$($o1Discount.ByPeriod[$i]) ppe=$($o1.PPE[$i])"
}
"O2 equity=$o2Equity unfloored=$o2Unfloored fair=$o2Fair pv_explicit=$($o2Discount.PV) pv_terminal=$o2PVTerminal ppe=$($o2.PPE -join ',')"
"O3 old_recovery=$o3OldRecovery new_recovery=$o3NewRecovery old_unfloored=$o3OldUnfloored new_unfloored=$o3NewUnfloored delta=$($o3NewUnfloored-$o3OldUnfloored) fair=$o3Fair"
for ($i=0; $i -lt 3; $i++) {
    "O3_P$($i+1) revenue=$($o3.Revenue[$i]) net=$($o3.Net[$i]) owner=$($o3.Owner[$i]) ppe=$($o3.PPE[$i]) recovery=$($(if($i-eq2){$o3NewRecovery}else{[decimal]0})) total=$($o3NewFlows[$i]) factor=$($o3NewDiscount.Factors[$i]) pv=$($o3NewDiscount.ByPeriod[$i])"
}
"O4 equity=$o4Equity unfloored=$o4Unfloored fair=$o4Fair pv_explicit=$($o4Discount.PV) ppe_p1=$($o4.PPE[0])"
"WEIGHTED before=$weightedBefore after=$weighted rounded=$('{0:F2}' -f $weighted)"
