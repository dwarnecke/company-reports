param(
    [string]$Mode = "Summary",
    [decimal]$RateOverride = [decimal]0.0925,
    [Nullable[decimal]]$TerminalGrowthOverride = $null,
    [Nullable[decimal]]$TerminalRONICOverride = $null
)

$Known = [decimal]2 + [decimal]3
if ($Known -ne [decimal]5) { throw "Decimal arithmetic test failed" }

$R = $RateOverride
$RateLow = $R - [decimal]0.01
$RateHigh = $R + [decimal]0.01
$ExcessAssets = [decimal]3799
$Shares = [decimal]389.7
$InitialNWC = [decimal]-6730
$InitialPPE = [decimal]1870
$InitialOtherCapital = [decimal]16050
$InitialEconomicIC = [decimal]11190
$InitialNOPAT = [decimal]9271 * ([decimal]1 - [decimal]0.225)
$Debt = [decimal]6363
$Dates = @("2027-10-29","2028-10-29","2029-10-29","2030-10-29","2031-10-29","2032-10-29","2033-10-29","2034-10-29","2035-10-29","2036-10-29")
$BaseSegments = @([decimal]7338,[decimal]11413,[decimal]6450,[decimal]769)

function CAGR([decimal]$EndValue, [decimal]$StartValue, [int]$Years) {
    if ($StartValue -le 0 -or $EndValue -le 0 -or $Years -le 0) { return [decimal]-1 }
    $Low = [decimal]-0.99
    $High = [decimal]2
    1..100 | ForEach-Object {
        $Mid = ($Low + $High) / [decimal]2
        $Factor = [decimal]1
        1..$Years | ForEach-Object { $Factor = $Factor * ([decimal]1 + $Mid) }
        if (($StartValue * $Factor) -lt $EndValue) { $Low = $Mid } else { $High = $Mid }
    }
    return ($Low + $High) / [decimal]2
}

function DF([decimal]$Rate, [int]$Period) {
    $Factor = [decimal]1
    if ($Period -gt 0) { 1..$Period | ForEach-Object { $Factor = $Factor * ([decimal]1 + $Rate) } }
    return [decimal]1 / $Factor
}

function ScenarioData([string]$ID) {
    $H = @{}
    if ($ID -eq "A") {
        $H.Name="AI workflow leader"; $H.Probability=[decimal]0.25; $H.P1=@([decimal]8250,[decimal]12500,[decimal]7650,[decimal]800)
        $H.SegG=@(@(13,12,11,10,8,7,6,5,4),@(12,11,10,9,7,6,5,4,3),@(15,14,12,11,9,8,7,6,5),@(0,-1,-1,-1,-1,-1,-1,-1,-1))
        $H.Price=@(@(4,4,4,4,3.5,3,3,2.5,2.5,2.5),@(5,5,4.5,4,4,3.5,3,2.5,2.5,2.5),@(3,3,3,3,3,3,2.5,2.5,2.5,2.5))
        $H.Gross=@(88.2,88.0,88.2,88.5,88.8,89.0,89.1,89.2,89.3,89.4); $H.Op=@(35,36,37,38,39,39.5,39.5,39.3,39,38.8)
        $H.RD=@(19,19.5,19.5,19,18.5,18,17.5,17.5,17.5,17.5); $H.SBC=@(8,8.1,8.2,8.2,8,7.8,7.5,7.2,7,6.8)
        $H.DA=@(3,3,2.9,2.8,2.7,2.6,2.5,2.5,2.4,2.4); $H.Capex=@(1,1.1,1.2,1.3,1.4,1.4,1.4,1.4,1.4,1.4)
        $H.NWCRatio=@(-25.5,-25.5,-25.3,-25,-24.8,-24.6,-24.4,-24.2,-24,-24); $H.TargetRONIC=@(50,45,40,35,30,25,20,15,13.5,12)
        $H.AI=@(5,8,11,15,19,23,27,30,33,35); $H.GrowthRDFrac=@(70,70,70,65,60,55,50,48,46,45); $H.TerminalG=[decimal]0.03; $H.TerminalRONIC=$R; $H.Substitution=0
    } elseif ($ID -eq "B") {
        $H.Name="Professional utility"; $H.Probability=[decimal]0.45; $H.P1=@([decimal]8000,[decimal]12250,[decimal]7500,[decimal]800)
        $H.SegG=@(@(9,8,7,6,5,4,3.5,3,3),@(8,7,6,5,4,3,2.5,2,2),@(10,9,8,7,6,5,4,3.5,3),@(-1,-1,-1,-1,-1,-1,-1,-1,-1))
        $H.Price=@(@(4,4,4,3.5,3.5,3,3,2.5,2.5,2.5),@(4,4,3.5,3.5,3,3,2.5,2.5,2,2),@(3,3,3,3,3,2.5,2.5,2.5,2.5,2.5))
        $H.Gross=@(88.5,88.4,88.3,88.2,88,87.8,87.6,87.4,87.2,87); $H.Op=@(35.5,35.5,35.5,35.2,35,34.5,34,33.5,33,32.5)
        $H.RD=@(18.5,18.5,18,18,18,17.8,17.5,17.3,17.2,17); $H.SBC=@(8,8,7.9,7.8,7.7,7.6,7.5,7.4,7.3,7.2)
        $H.DA=@(3,2.9,2.8,2.7,2.6,2.5,2.5,2.4,2.4,2.4); $H.Capex=@(0.9,1,1.1,1.1,1.2,1.2,1.2,1.2,1.2,1.2)
        $H.NWCRatio=@(-25.5,-25.3,-25,-24.7,-24.4,-24.1,-23.8,-23.5,-23.2,-23); $H.TargetRONIC=@(45,40,35,30,25,20,16,13,11,10)
        $H.AI=@(3.5,4.5,5.5,6.5,7.5,8,8.5,9,9.5,9.8); $H.GrowthRDFrac=@(65,65,60,55,50,48,45,43,41,40); $H.TerminalG=[decimal]0.0275; $H.TerminalRONIC=$R; $H.Substitution=0
    } elseif ($ID -eq "C") {
        $H.Name="Enterprise rebalance"; $H.Probability=[decimal]0.18; $H.P1=@([decimal]8100,[decimal]11400,[decimal]7700,[decimal]800)
        $H.SegG=@(@(9,8,7,6,5,4,3.5,3,3),@(-1,-1,-1,-1.5,-1.5,-1,-0.5,0,0),@(14,13,11,10,8,7,6,5,4),@(-1,-1,-1,-1,-1,-1,-1,-1,-1))
        $H.Price=@(@(4,4,4,3.5,3.5,3,3,2.5,2.5,2.5),@(2,1,1,0.5,0,0,-0.5,-0.5,-0.5,-0.5),@(3,3,3,3,3,3,2.5,2.5,2.5,2.5))
        $H.Gross=@(88,87.5,87,86.5,86,85.5,85,84.5,84,83.5); $H.Op=@(34,33.5,33,32.5,32,31.5,31,30.5,30,29.5)
        $H.RD=@(18.5,18.5,18.5,18,18,17.8,17.5,17.3,17.2,17); $H.SBC=@(8.2,8.3,8.3,8.2,8,7.8,7.7,7.6,7.5,7.5)
        $H.DA=@(3.1,3,2.9,2.8,2.7,2.6,2.6,2.5,2.5,2.5); $H.Capex=@(1,1.1,1.2,1.3,1.3,1.3,1.3,1.3,1.3,1.3)
        $H.NWCRatio=@(-24.5,-24,-23.5,-23,-22.5,-22,-21.5,-21,-20.5,-20); $H.TargetRONIC=@(35,32,28,24,20,17,14,12,10.5,10)
        $H.AI=@(4,6,8,10,12,14,16,18,20,22); $H.GrowthRDFrac=@(60,60,55,50,45,42,40,38,36,35); $H.TerminalG=[decimal]0.025; $H.TerminalRONIC=$R; $H.Substitution=0
    } elseif ($ID -eq "D") {
        $H.Name="Ecosystem displacement"; $H.Probability=[decimal]0.115; $H.P1=@([decimal]7600,[decimal]11200,[decimal]7100,[decimal]800)
        $H.SegG=@(@(2,0,-3,-4,-5,-6,-4,-2,-1),@(0,-3,-6,-7,-8,-8,-5,-3,-1),@(3,0,-3,-5,-6,-7,-4,-2,-1),@(-3,-4,-5,-6,-7,-8,-5,-3,-1))
        $H.Price=@(@(2,1,0,-1,-1,-2,-2,-2,-2,-2),@(1,0,-1,-2,-2,-3,-3,-3,-3,-3),@(2,1,0,-1,-1,-2,-2,-2,-2,-2))
        $H.Gross=@(87.5,85,82,80,78,76,74,72,70,68); $H.Op=@(32,29,25,22,20,19,18,17,16.5,16)
        $H.RD=@(18,18,17,16,15,14,13,12,11,10); $H.SBC=@(8,8,7.5,7,6.5,6,5.5,5,4.5,4)
        $H.DA=@(3,3,2.9,2.8,2.7,2.5,2.4,2.3,2.2,2); $H.Capex=@(0.8,0.8,0.8,0.7,0.7,0.6,0.6,0.5,0.5,0.5)
        $H.NWCRatio=@(-25,-23,-21,-19,-18,-17,-16.5,-16,-15.5,-15); $H.TargetRONIC=@(12,10,8,7,6,6,6,6,6,6)
        $H.AI=@(3,3.5,4,4,3.5,3,2.5,2,1.5,1); $H.GrowthRDFrac=@(50,45,40,35,30,25,22,20,20,20); $H.TerminalG=[decimal]0.01; $H.TerminalRONIC=[decimal]0.06; $H.Substitution=1
    } else {
        $H.Name="Financial failure"; $H.Probability=[decimal]0.005; $H.P1=@([decimal]7500,[decimal]11200,[decimal]7300,[decimal]800)
        $H.SegG=@(@(-25,-55,-100,0,0,0,0,0,0),@(-25,-55,-100,0,0,0,0,0,0),@(-25,-55,-100,0,0,0,0,0,0),@(-25,-55,-100,0,0,0,0,0,0))
        $H.Price=@(@(1,-10,-20,0,0,0,0,0,0,0),@(1,-10,-20,0,0,0,0,0,0,0),@(1,-10,-20,0,0,0,0,0,0,0),@(1,-10,-20,0,0,0,0,0,0,0))
        $H.Gross=@(87,70,40,0,0,0,0,0,0,0); $H.Op=@(25,-10,-100,0,0,0,0,0,0,0)
        $H.RD=@(18,25,40,0,0,0,0,0,0,0); $H.SBC=@(8,10,20,0,0,0,0,0,0,0)
        $H.DA=@(3,4,6,0,0,0,0,0,0,0); $H.Capex=@(0.8,0.5,0.2,0,0,0,0,0,0,0)
        $H.NWCRatio=@(-23,-10,0,0,0,0,0,0,0,0); $H.TargetRONIC=@(0,0,0,0,0,0,0,0,0,0)
        $H.AI=@(3,2,1,0,0,0,0,0,0,0); $H.GrowthRDFrac=@(0,0,0,0,0,0,0,0,0,0); $H.TerminalG=[decimal]0; $H.TerminalRONIC=[decimal]0; $H.Substitution=0
    }
    $H.Tax=@(22.5,22.5,22.5,23,23,23,23,23,23,23)
    if ($null -ne $TerminalGrowthOverride -and $ID -ne "E") {
        $H.TerminalG = [decimal]$TerminalGrowthOverride
    }
    if ($null -ne $TerminalRONICOverride -and $ID -ne "E") {
        $H.TerminalRONIC = [decimal]$TerminalRONICOverride
    }
    return $H
}

function BuildScenario([string]$ID, [bool]$HoldPreFade) {
    $H = ScenarioData $ID
    $Rows = @()
    $PrevSeg = $BaseSegments
    $PrevNWC = $InitialNWC
    $PrevPPE = $InitialPPE
    $PrevOtherCap = $InitialOtherCapital
    $PrevEconIC = $InitialEconomicIC
    $PrevNOPAT = $InitialNOPAT
    $CumOwner = [decimal]0
    for ($t=0; $t -lt 10; $t++) {
        $Assume = $t
        if ($HoldPreFade -and $t -ge 5) { $Assume = 4 }
        $Seg = @()
        $SegGrowth = @()
        if ($t -eq 0) {
            0..3 | ForEach-Object {
                $Seg += [decimal]$H.P1[$_]
                $SegGrowth += ([decimal]$H.P1[$_] / [decimal]$BaseSegments[$_] - [decimal]1)
            }
        } else {
            $GrowthIndex = $t - 1
            if ($HoldPreFade -and $t -ge 5) { $GrowthIndex = 3 }
            0..3 | ForEach-Object {
                $gSeg = [decimal]$H.SegG[$_][$GrowthIndex] / [decimal]100
                $Seg += [decimal]$PrevSeg[$_] * ([decimal]1 + $gSeg)
                $SegGrowth += $gSeg
            }
        }
        $Revenue = [decimal]0
        $Seg | ForEach-Object { $Revenue = $Revenue + [decimal]$_ }
        $PriorRevenue = [decimal]0
        $PrevSeg | ForEach-Object { $PriorRevenue = $PriorRevenue + [decimal]$_ }
        $RevenueGrowth = if ($PriorRevenue -eq 0) { [decimal]0 } else { $Revenue / $PriorRevenue - [decimal]1 }
        $GrossMargin = [decimal]$H.Gross[$Assume] / [decimal]100
        $OpMargin = [decimal]$H.Op[$Assume] / [decimal]100
        $GrossProfit = $Revenue * $GrossMargin
        $OpIncome = $Revenue * $OpMargin
        $RD = $Revenue * ([decimal]$H.RD[$Assume] / [decimal]100)
        $OtherOpex = $GrossProfit - $OpIncome - $RD
        $Interest = if ($Revenue -gt 0) { [decimal]264 } else { [decimal]0 }
        $Pretax = $OpIncome - $Interest
        $TaxRate = [decimal]$H.Tax[$Assume] / [decimal]100
        $Tax = if ($Pretax -gt 0) { $Pretax * $TaxRate } else { [decimal]0 }
        $NI = $Pretax - $Tax
        $NOPAT = $OpIncome * ([decimal]1 - $TaxRate)
        $DA = $Revenue * ([decimal]$H.DA[$Assume] / [decimal]100)
        $Capex = $Revenue * ([decimal]$H.Capex[$Assume] / [decimal]100)
        $SBC = $Revenue * ([decimal]$H.SBC[$Assume] / [decimal]100)
        $NWC = $Revenue * ([decimal]$H.NWCRatio[$Assume] / [decimal]100)
        $WCInvestment = $NWC - $PrevNWC
        $GrowthRD = $RD * ([decimal]$H.GrowthRDFrac[$Assume] / [decimal]100)
        $ExistingReinvestment = $GrowthRD + $Capex - $DA + $WCInvestment
        $DeltaNOPAT = $NOPAT - $PrevNOPAT
        $TargetReinvestment = [decimal]0
        $TargetRONIC = [decimal]$H.TargetRONIC[$Assume] / [decimal]100
        if ($DeltaNOPAT -gt 0 -and $TargetRONIC -gt 0) { $TargetReinvestment = $DeltaNOPAT / $TargetRONIC }
        $OtherReinvestment = [decimal]0
        if ($TargetReinvestment -gt $ExistingReinvestment) { $OtherReinvestment = $TargetReinvestment - $ExistingReinvestment }
        if ($ID -eq "E") { $OtherReinvestment = [decimal]0 }
        $TotalEconomicReinvestment = $ExistingReinvestment + $OtherReinvestment
        $OwnerCash = $NI + $DA - $Capex - $WCInvestment - $OtherReinvestment
        $OwnerMargin = if ($Revenue -eq 0) { [decimal]0 } else { $OwnerCash / $Revenue }
        $P1Dep = $Revenue * [decimal]0.01
        if ($P1Dep -gt $DA) { $P1Dep = $DA }
        $PPE = $PrevPPE + $Capex - $P1Dep
        $OtherDA = $DA - $P1Dep
        $OtherCap = $PrevOtherCap + $OtherReinvestment - $OtherDA
        $EconIC = $PrevEconIC + $TotalEconomicReinvestment
        $CumOwner = $CumOwner + $OwnerCash
        $Prices = @(); $Volumes = @()
        0..2 | ForEach-Object {
            $price = [decimal]$H.Price[$_][$Assume] / [decimal]100
            $Prices += $price
            $Volumes += (([decimal]1 + [decimal]$SegGrowth[$_]) / ([decimal]1 + $price) - [decimal]1)
        }
        $Rows += ,@{
            P=$t+1; Date=$Dates[$t]; Seg=$Seg; SegGrowth=$SegGrowth; Revenue=$Revenue; RevenueGrowth=$RevenueGrowth; GrossMargin=$GrossMargin; GrossProfit=$GrossProfit;
            RD=$RD; OtherOpex=$OtherOpex; OpMargin=$OpMargin; OpIncome=$OpIncome; Interest=$Interest; TaxRate=$TaxRate; Tax=$Tax; NI=$NI; NOPAT=$NOPAT;
            DA=$DA; Capex=$Capex; SBC=$SBC; NWC=$NWC; WCInvestment=$WCInvestment; GrowthRD=$GrowthRD; OtherReinvestment=$OtherReinvestment;
            TotalEconomicReinvestment=$TotalEconomicReinvestment; OwnerCash=$OwnerCash; OwnerMargin=$OwnerMargin; PPE=$PPE; OtherCapital=$OtherCap; EconomicIC=$EconIC;
            Prices=$Prices; Volumes=$Volumes; AIShare=([decimal]$H.AI[$Assume]/[decimal]100); CumOwner=$CumOwner
        }
        $PrevSeg=$Seg; $PrevNWC=$NWC; $PrevPPE=$PPE; $PrevOtherCap=$OtherCap; $PrevEconIC=$EconIC; $PrevNOPAT=$NOPAT
    }
    $Terminal=@{}
    if ($ID -ne "E") {
        $Last=$Rows[9]
        $Rev11=[decimal]$Last.Revenue*([decimal]1+[decimal]$H.TerminalG)
        $Op11=$Rev11*[decimal]$Last.OpMargin
        $NOPAT11=$Op11*([decimal]1-[decimal]$Last.TaxRate)
        $Pretax11=$Op11-[decimal]264
        $Tax11=if($Pretax11 -gt 0){$Pretax11*[decimal]$Last.TaxRate}else{[decimal]0}
        $NI11=$Pretax11-$Tax11
        $DA11=$Rev11*([decimal]$H.DA[9]/[decimal]100)
        $Capex11=$Rev11*([decimal]$H.Capex[9]/[decimal]100)
        $NWC11=$Rev11*([decimal]$H.NWCRatio[9]/[decimal]100)
        $WC11=$NWC11-[decimal]$Last.NWC
        $RD11=$Rev11*([decimal]$H.RD[9]/[decimal]100)
        $GrowthRD11=$RD11*([decimal]$H.GrowthRDFrac[9]/[decimal]100)
        $ReinvRate=[decimal]$H.TerminalG/[decimal]$H.TerminalRONIC
        $TargetReinv11=$NOPAT11*$ReinvRate
        $Existing11=$GrowthRD11+$Capex11-$DA11+$WC11
        $Other11=if($TargetReinv11 -gt $Existing11){$TargetReinv11-$Existing11}else{[decimal]0}
        $Total11=$Existing11+$Other11
        $Owner11=$NI11+$DA11-$Capex11-$WC11-$Other11
        $NOPAT12=$NOPAT11*([decimal]1+[decimal]$H.TerminalG)
        $BalanceRONIC=if($Total11 -ne 0){($NOPAT12-$NOPAT11)/$Total11}else{[decimal]0}
        $TV=$Owner11/($R-[decimal]$H.TerminalG)
        $Terminal=@{Revenue=$Rev11;OpMargin=$Last.OpMargin;NOPAT=$NOPAT11;NI=$NI11;DA=$DA11;Capex=$Capex11;NWC=$NWC11;WCInvestment=$WC11;GrowthRD=$GrowthRD11;OtherReinvestment=$Other11;TotalReinvestment=$Total11;ReinvestmentRate=($Total11/$NOPAT11);ImpliedRONIC=([decimal]$H.TerminalG/($Total11/$NOPAT11));BalanceRONIC=$BalanceRONIC;OwnerCash=$Owner11;TV=$TV;G=$H.TerminalG}
    } else {
        $Terminal=@{Revenue=[decimal]0;OwnerCash=[decimal]0;TV=[decimal]0;G=[decimal]0;ReinvestmentRate=[decimal]0;ImpliedRONIC=[decimal]0;BalanceRONIC=[decimal]0}
    }
    $PV10=[decimal]0
    foreach($row in $Rows){$PV10=$PV10+[decimal]$row.OwnerCash*(DF $R $row.P)}
    $PVTV=[decimal]$Terminal.TV*(DF $R 10)
    $Unfloored=$PV10+$PVTV+$ExcessAssets
    $Equity=if($Unfloored -gt 0){$Unfloored}else{[decimal]0}
    $Value=$Equity/$Shares
    $RateValues=@{}
    foreach($rate in @($RateLow,$R,$RateHigh)){
        $pv=[decimal]0
        foreach($row in $Rows){$pv=$pv+[decimal]$row.OwnerCash*(DF $rate $row.P)}
        if($ID -ne "E"){
            $tvAtRate=[decimal]$Terminal.OwnerCash/($rate-[decimal]$H.TerminalG)
            $pv=$pv+$tvAtRate*(DF $rate 10)
        }
        $pv=$pv+$ExcessAssets
        if($pv -lt 0){$pv=[decimal]0}
        $RateValues["$rate"]=$pv/$Shares
    }
    return @{H=$H;Rows=$Rows;Terminal=$Terminal;PV10=$PV10;PVTV=$PVTV;Unfloored=$Unfloored;Equity=$Equity;Value=$Value;RateValues=$RateValues}
}

function F([decimal]$x,[int]$n=1){ return ("{0:N$($n)}" -f $x) }
function Pct([decimal]$x,[int]$n=1){ return ("{0:N$($n)}%" -f ($x*[decimal]100)) }

$IDs=@("A","B","C","D","E")
$Models=@{}
foreach($id in $IDs){$Models[$id]=BuildScenario $id $false}

if($Mode -eq "History"){
    "TEST|2+3=$Known"
    "Year|Revenue|OpMargin|DA/Rev|Capex/Rev|WCInv/Rev|SBC/Rev|TaxRate"
    $hist=@(
        @(2021,15785,5802,788,348,-292,1090,883,5705),
        @(2022,17606,6098,856,442,-336,1440,1252,6008),
        @(2023,19409,6650,872,360,355,1718,1371,6799),
        @(2024,21505,6741,857,183,-144,1833,1371,6931),
        @(2025,23769,8706,818,179,-605,1942,1604,8734),
        @("TTM",25970,9271,766,214,-467,2070,0,0)
    )
    foreach($h in $hist){
        $tax=if([decimal]$h[8] -gt 0){[decimal]$h[7]/[decimal]$h[8]}else{[decimal]0}
        "$($h[0])|$(F $h[1] 0)|$(Pct ([decimal]$h[2]/[decimal]$h[1]) 2)|$(Pct ([decimal]$h[3]/[decimal]$h[1]) 2)|$(Pct ([decimal]$h[4]/[decimal]$h[1]) 2)|$(Pct ([decimal]$h[5]/[decimal]$h[1]) 2)|$(Pct ([decimal]$h[6]/[decimal]$h[1]) 2)|$(Pct $tax 2)"
    }
} elseif($Mode -eq "Summary"){
    "ID|Name|Prob|PV_P1_10|PV_TV|Excess|UnflooredEquity|Equity|PerShare|$(Pct $RateLow 2)|$(Pct $R 2)|$(Pct $RateHigh 2)|PreFadePerShare"
    foreach($id in $IDs){
        $m=$Models[$id]; $pre=BuildScenario $id $true
        "$id|$($m.H.Name)|$(Pct $m.H.Probability 1)|$(F $m.PV10)|$(F $m.PVTV)|$(F $ExcessAssets)|$(F $m.Unfloored)|$(F $m.Equity)|$(F $m.Value 2)|$(F $m.RateValues["$RateLow"] 2)|$(F $m.RateValues["$R"] 2)|$(F $m.RateValues["$RateHigh"] 2)|$(F $pre.Value 2)"
    }
    $Weighted=[decimal]0
    foreach($id in $IDs){$Weighted=$Weighted+[decimal]$Models[$id].Value*[decimal]$Models[$id].H.Probability}
    "WEIGHTED|$(F $Weighted 2)"
} elseif($Mode -eq "Schedules"){
    foreach($id in $IDs){
        "SCENARIO $id $($Models[$id].H.Name)"
        "P|End|BPC|Creative|Enterprise|Other|Revenue|Growth|GrossMargin|GrossProfit|R&D|OtherOpex|OpMargin|OpIncome|Interest|Tax|NetIncome|D&A|Capex|WCInv|OtherReinv|OwnerCash|OwnerMargin|SBC"
        foreach($x in $Models[$id].Rows){
            "$($x.P)|$($x.Date)|$(F $x.Seg[0])|$(F $x.Seg[1])|$(F $x.Seg[2])|$(F $x.Seg[3])|$(F $x.Revenue)|$(Pct $x.RevenueGrowth)|$(Pct $x.GrossMargin)|$(F $x.GrossProfit)|$(F $x.RD)|$(F $x.OtherOpex)|$(Pct $x.OpMargin)|$(F $x.OpIncome)|$(F $x.Interest)|$(F $x.Tax)|$(F $x.NI)|$(F $x.DA)|$(F $x.Capex)|$(F $x.WCInvestment)|$(F $x.OtherReinvestment)|$(F $x.OwnerCash)|$(Pct $x.OwnerMargin)|$(F $x.SBC)"
        }
    }
} elseif($Mode -eq "Drivers"){
    foreach($id in $IDs){
        "SCENARIO $id DRIVERS"
        "P|End|BPCPrice|BPCVolume|CreativePrice|CreativeVolume|EnterprisePrice|EnterpriseVolume|AIShare"
        foreach($x in $Models[$id].Rows){
            "$($x.P)|$($x.Date)|$(Pct $x.Prices[0])|$(Pct $x.Volumes[0])|$(Pct $x.Prices[1])|$(Pct $x.Volumes[1])|$(Pct $x.Prices[2])|$(Pct $x.Volumes[2])|$(Pct $x.AIShare)"
        }
    }
} elseif($Mode -eq "Balance"){
    foreach($id in $IDs){
        "SCENARIO $id BALANCE"
        "P|End|NWC|PPE|OtherOperatingCapital|EconomicIC|Debt|OperatingCash|CumulativeOwnerCash"
        foreach($x in $Models[$id].Rows){
            "$($x.P)|$($x.Date)|$(F $x.NWC)|$(F $x.PPE)|$(F $x.OtherCapital)|$(F $x.EconomicIC)|$(F $Debt)|1,500.0|$(F $x.CumOwner)"
        }
    }
} elseif($Mode -eq "Terminal"){
    "ID|g|Revenue11|OpMargin|NOPAT11|NetIncome11|DA11|Capex11|NWC11|WCInv11|GrowthR&D11|OtherReinv11|TotalReinv11|ReinvRate|g/ReinvRate|BalanceRONIC|OwnerCash11|TV"
    foreach($id in $IDs){
        $t=$Models[$id].Terminal
        "$id|$(Pct $t.G)|$(F $t.Revenue)|$(if($id -ne 'E'){Pct $t.OpMargin}else{'0.0%'})|$(if($id -ne 'E'){F $t.NOPAT}else{'0.0'})|$(if($id -ne 'E'){F $t.NI}else{'0.0'})|$(if($id -ne 'E'){F $t.DA}else{'0.0'})|$(if($id -ne 'E'){F $t.Capex}else{'0.0'})|$(if($id -ne 'E'){F $t.NWC}else{'0.0'})|$(if($id -ne 'E'){F $t.WCInvestment}else{'0.0'})|$(if($id -ne 'E'){F $t.GrowthRD}else{'0.0'})|$(if($id -ne 'E'){F $t.OtherReinvestment}else{'0.0'})|$(if($id -ne 'E'){F $t.TotalReinvestment}else{'0.0'})|$(Pct $t.ReinvestmentRate)|$(Pct $t.ImpliedRONIC)|$(Pct $t.BalanceRONIC)|$(F $t.OwnerCash)|$(F $t.TV)"
    }
} elseif($Mode -eq "Tests"){
    foreach($id in $IDs){
        $m=$Models[$id]; $rows=$m.Rows
        "SCENARIO $id TESTS"
        "P|End|Fail|AIShare|A_AI|Core3yCAGR|Ent3yCAGR|A_Engines|P4-P10CAGR|OCFMargin|A_Total|CreativeErodeCount|EntFasterCount|P6-P10Declines|C_Total|RevDeclinesLast4|BothErode|Below22Two|D_Total|B_Residual|AssignedPass"
        $aiStreak=0; $creativeErode=0; $entFaster=0; $p6Declines=0
        for($t=0;$t -lt 10;$t++){
            $x=$rows[$t]
            $fail=if($id -eq 'E' -and $t -ge 2){1}else{0}
            if($t -gt 0){
                $aiRev=[decimal]$x.Revenue*[decimal]$x.AIShare; $prevAI=[decimal]$rows[$t-1].Revenue*[decimal]$rows[$t-1].AIShare
                $aiGrowth=if($prevAI -gt 0){$aiRev/$prevAI-[decimal]1}else{[decimal]-1}
                if($aiGrowth -gt [decimal]$x.RevenueGrowth){$aiStreak++}else{$aiStreak=0}
            }
            $aAI=if($x.AIShare -ge [decimal]0.10 -and $aiStreak -ge 3){1}else{0}
            $core3=[decimal]-1; $ent3=[decimal]-1
            if($t -ge 3){
                $coreNow=[decimal]$x.Seg[0]+[decimal]$x.Seg[1]; $coreThen=[decimal]$rows[$t-3].Seg[0]+[decimal]$rows[$t-3].Seg[1]
                $core3=CAGR $coreNow $coreThen 3; $ent3=CAGR ([decimal]$x.Seg[2]) ([decimal]$rows[$t-3].Seg[2]) 3
            }
            $bothErode=0
            if($t -ge 2){
                $coreNow=[decimal]$x.Seg[0]+[decimal]$x.Seg[1]; $corePrev=[decimal]$rows[$t-1].Seg[0]+[decimal]$rows[$t-1].Seg[1]; $corePrev2=[decimal]$rows[$t-2].Seg[0]+[decimal]$rows[$t-2].Seg[1]
                $coreE=($coreNow -lt $corePrev -and $corePrev -lt $corePrev2)
                $entE=([decimal]$x.Seg[2] -lt [decimal]$rows[$t-1].Seg[2] -and [decimal]$rows[$t-1].Seg[2] -lt [decimal]$rows[$t-2].Seg[2])
                if($coreE -and $entE){$bothErode=1}
            }
            $aEng=if($t -ge 3 -and $core3 -gt 0 -and $ent3 -gt 0 -and $bothErode -eq 0){1}else{0}
            $p4p10=[decimal]-1
            if($t -ge 9){$p4p10=CAGR ([decimal]$x.Revenue) ([decimal]$rows[3].Revenue) 6}
            $aTotal=if($t -eq 9 -and $aAI -eq 1 -and $aEng -eq 1 -and $p4p10 -ge [decimal]0.06 -and $x.OwnerMargin -ge [decimal]0.28){1}else{0}
            if($t -ge 3){
                if([decimal]$x.SegGrowth[1] -lt 0){$creativeErode++}
                if([decimal]$x.SegGrowth[2] -gt [decimal]$x.RevenueGrowth){$entFaster++}
            }
            if($t -ge 5 -and $x.RevenueGrowth -lt 0){$p6Declines++}
            $cTotal=if($t -eq 9 -and $creativeErode -ge 3 -and $entFaster -ge 4 -and [decimal]$x.SegGrowth[2] -gt 0 -and $x.OwnerCash -gt 0 -and $p6Declines -le 1){1}else{0}
            $declines4=0
            if($t -ge 5){for($j=$t-3;$j -le $t;$j++){if($j -ge 2 -and [decimal]$rows[$j].RevenueGrowth -lt 0){$declines4++}}}
            $belowTwo=0
            if($t -ge 1 -and $x.OwnerMargin -lt [decimal]0.22 -and [decimal]$rows[$t-1].OwnerMargin -lt [decimal]0.22){$belowTwo=1}
            $dConditions=0; if($declines4 -ge 3){$dConditions++}; if($bothErode -eq 1){$dConditions++}; if($belowTwo -eq 1){$dConditions++}
            $dTotal=if($t -eq 9 -and $m.H.Substitution -eq 1 -and $cTotal -eq 0 -and $dConditions -ge 2){1}else{0}
            $bResidual=if($t -eq 9 -and $fail -eq 0 -and $aTotal -eq 0 -and $cTotal -eq 0 -and $dTotal -eq 0){1}else{0}
            $assigned=0
            if(($id -eq 'A' -and $aTotal -eq 1) -or ($id -eq 'B' -and $bResidual -eq 1) -or ($id -eq 'C' -and $cTotal -eq 1) -or ($id -eq 'D' -and $dTotal -eq 1) -or ($id -eq 'E' -and $fail -eq 1)){$assigned=1}
            "$($x.P)|$($x.Date)|$fail|$(Pct $x.AIShare)|$aAI|$(if($core3 -gt -1){Pct $core3}else{'n/a'})|$(if($ent3 -gt -1){Pct $ent3}else{'n/a'})|$aEng|$(if($p4p10 -gt -1){Pct $p4p10}else{'n/a'})|$(Pct $x.OwnerMargin)|$aTotal|$creativeErode|$entFaster|$p6Declines|$cTotal|$declines4|$bothErode|$belowTwo|$dTotal|$bResidual|$assigned"
        }
    }
}
