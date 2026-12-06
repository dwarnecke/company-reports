# Lennar Corporation (LEN) refute-stage independent recomputation
# Valuation date: 2026-11-10. Dollar figures are $ millions unless noted.
# This file does not import or execute the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$decimalTest = [decimal]1.2 + [decimal]3.4
if ($decimalTest -ne [decimal]4.6) { throw 'Decimal arithmetic self-test failed.' }

function A([double[]]$x) { @($x | ForEach-Object { [decimal]$_ }) }
function DF([decimal]$rate,[int]$n) {
    $f=[decimal]1
    1..$n | ForEach-Object { $f *= ([decimal]1+$rate) }
    $f
}

# Reported baseline: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = @([decimal]34186.934,[decimal]22605.467,[decimal]24819.325)
    NetIncome = @([decimal]2078.179,[decimal]818.031,[decimal]1587.942)
    DandA = @([decimal]134.310,[decimal]104.610,[decimal]99.326)
    Capex = @([decimal]188.629,[decimal]40.829,[decimal]103.424)
}
$wcFY = -([decimal]66.764-[decimal]150.921-[decimal]1549.664-[decimal]186.071+[decimal]123.733-[decimal]690.751)
$wcCY = -([decimal]333.172-[decimal]1738.751-[decimal]794.939-[decimal]103.469+[decimal]392.267-[decimal]371.236)
$wcPY = -(-[decimal]10.286-[decimal]1314.933-[decimal]1248.390-[decimal]209.892+[decimal]240.394-[decimal]978.048)
$baseline.WorkingCapital = @($wcFY,$wcCY,$wcPY)
$debtFY = [decimal]1710-[decimal]140.648+[decimal]700-[decimal]500-[decimal]57.860
$debtCY = [decimal]650-[decimal]205.861-[decimal]400-[decimal]33.853
$debtPY = [decimal]1140-[decimal]67.111+[decimal]700-[decimal]500-[decimal]48.659
$baseline.NetBorrowing = @($debtFY,$debtCY,$debtPY)

# Common constants, independently entered from the filings and rate sources.
$valuationDate=[datetime]'2026-11-10'
$treasury=[decimal]0.0498
$erp=[decimal]0.0441
$r=$treasury+$erp
$g=[decimal]0.025
$shares=[decimal]237.900
$excessAssets=[decimal]226.451
$homeDebt=[decimal]4297.251
$investedCapital=[decimal]33378.225-$excessAssets-[decimal]7384.554
$L=$homeDebt/$investedCapital
$openingOperatingWC=[decimal]17414.700
$openingFSCollateral=[decimal]1886.721
$openingFSWarehouse=[decimal]1448.949
$warehouseShare=$openingFSWarehouse/$openingFSCollateral
$openingFSResidual=$openingFSCollateral-$openingFSWarehouse
$openingHomeWC=$openingOperatingWC-$openingFSResidual
$openingFixedOther=$investedCapital-$openingHomeWC
$fsRunRate=[decimal]226.121*[decimal]4

$capture=[decimal]0.83
$fsRevenuePerClosing=[decimal]14
$homeOtherPct=[decimal]0.005
$homeOtherMargin=[decimal]0.10
$homeEquityPct=[decimal]0.0015
$interestInGrossPct=[decimal]174.629/[decimal]21601.549
$taxRate=[decimal]0.25
$nciPct=[decimal]0.005

function OperatingLine {
    param([decimal]$HomeSales,[decimal]$HomeOther,[decimal]$FSRevenue,[decimal]$MFRevenue,[decimal]$OtherRevenue,
          [decimal]$Gross,[decimal]$SGA,[decimal]$FSMargin,[decimal]$MFMargin,[decimal]$Deliveries,
          [decimal]$Debt,[decimal]$DebtRate,[decimal]$CorporateGAPct)
    $revenue=$HomeSales+$HomeOther+$FSRevenue+$MFRevenue+$OtherRevenue
    $ebit=$HomeSales*$Gross-$HomeSales*$SGA+$HomeOther*$homeOtherMargin+$HomeSales*$homeEquityPct+
          $FSRevenue*$FSMargin+$MFRevenue*$MFMargin-$revenue*$CorporateGAPct-$Deliveries+
          $HomeSales*$interestInGrossPct
    $interest=$Debt*$DebtRate
    $pretax=$ebit-$interest
    $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
    $after=$pretax-$tax
    $nci=if($after -gt 0){$after*$nciPct}else{[decimal]0}
    [pscustomobject]@{Revenue=$revenue;EBIT=$ebit;Interest=$interest;Pretax=$pretax;Tax=$tax;NI=$after-$nci;NOPAT=$ebit*([decimal]1-$taxRate)}
}

function Scenario {
    param([string]$ID,[string]$Name,[decimal]$P,[hashtable]$X)
    [pscustomobject]@{ID=$ID;Name=$Name;Probability=$P;X=$X}
}

$S=@()
$S+=Scenario 'O1' 'Scale Flywheel' ([decimal]0.25) @{
 D=A @(81,82,83.5,85,86.5,88,89,90,90.5,91); O=A @(81.5,82.5,84,85.5,87,88.5,89.5,90.5,91,91.5); ASP=A @(373,372,373,376,380,385,391,398,406,416)
 Gross=A @(.165,.175,.185,.192,.198,.200,.202,.203,.204,.205); SGA=A @(.088,.086,.083,.081,.079,.078,.077,.076,.075,.075); Inc=A @(.11,.10,.09,.08,.075,.07,.065,.06,.06,.06)
 WC=A @(.55,.53,.51,.49,.47,.47,.46,.45,.44,.41); Capex=A @(.005,.005,.005,.005,.005,.0055,.0055,.006,.006,.006); DA=A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)
 OtherInv=A @(.002,.002,.002,.002,.003,.004,.005,.006,.008,.0145); FSM=A @(.50,.50,.50,.49,.49,.49,.48,.48,.48,.48); MFM=A @(.05,.05,.05,.05,.05,.05,.05,.05,.05,.05)
 MFR=A @(250,260,270,280,290,300,310,320,330,340); OR=A @(70,70,72,74,76,78,80,82,84,86); IR=A @(.050,.0525,.055,.055,.055,.055,.055,.055,.055,.055)
 Imp=A @(220,180,160,140,120,110,100,100,100,100); Bulk=A @(.045,.04,.035,.03,.025,.02,.02,.02,.02,.02); Own=A @(.02,.02,.02,.02,.02,.02,.02,.02,.02,.02); Arch=A @(0,0,0,0,0,0,0,0,0,0)
}
$S+=Scenario 'O2' 'Land-Light Continuity' ([decimal]0.47) @{
 D=A @(79,78,77,77.5,78,79,80,81,82,83); O=A @(78.5,77.5,77,77.5,78.5,79.5,80.5,81.5,82.5,83.5); ASP=A @(370,365,363,365,368,371,375,380,386,393)
 Gross=A @(.158,.156,.157,.160,.162,.164,.165,.166,.167,.168); SGA=A @(.090,.091,.091,.090,.089,.088,.087,.086,.085,.085); Inc=A @(.12,.12,.115,.11,.105,.10,.10,.095,.095,.09)
 WC=A @(.56,.56,.555,.55,.55,.55,.55,.55,.55,.55); Capex=A @(.005,.005,.005,.005,.0055,.0055,.006,.006,.006,.006); DA=A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)
 OtherInv=A @(.002,.002,.002,.0025,.003,.003,.0035,.004,.0045,.005); FSM=A @(.48,.47,.47,.47,.47,.47,.46,.46,.46,.46); MFM=A @(.04,.04,.04,.04,.04,.04,.04,.04,.04,.04)
 MFR=A @(225,225,230,235,240,245,250,255,260,267); OR=A @(70,68,68,70,72,74,76,78,80,82); IR=A @(.050,.0525,.055,.055,.055,.055,.055,.055,.055,.055)
 Imp=A @(250,260,250,230,220,210,200,200,200,200); Bulk=A @(.06,.06,.055,.05,.05,.05,.05,.05,.05,.05); Own=A @(.02,.02,.02,.02,.02,.02,.02,.02,.02,.02); Arch=A @(0,0,0,0,0,0,0,0,0,0)
}
$S+=Scenario 'O3' 'Demand Reset' ([decimal]0.20) @{
 D=A @(70,60,58,62,66,70,73,75,77,79); O=A @(68,58,57,62,67,71,74,76,78,80); ASP=A @(365,350,345,348,352,357,363,370,378,383)
 Gross=A @(.145,.138,.135,.145,.153,.158,.162,.165,.167,.168); SGA=A @(.105,.120,.120,.110,.103,.098,.095,.092,.090,.089); Inc=A @(.14,.16,.17,.15,.13,.12,.11,.10,.095,.09)
 WC=A @(.58,.55,.53,.54,.55,.55,.55,.55,.55,.55); Capex=A @(.004,.0035,.0035,.004,.0045,.005,.005,.0055,.0055,.006); DA=A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)
 OtherInv=A @(.001,.0005,.0005,.001,.002,.0025,.003,.0035,.004,.005); FSM=A @(.42,.38,.38,.40,.42,.44,.45,.45,.45,.45); MFM=A @(0,-.02,-.02,0,.02,.03,.04,.04,.04,.04)
 MFR=A @(180,150,140,160,180,200,220,235,250,265); OR=A @(50,45,40,45,50,55,60,65,70,75); IR=A @(.0525,.0575,.060,.060,.060,.0575,.0575,.0575,.0575,.0575)
 Imp=A @(400,550,600,450,350,280,240,220,210,200); Bulk=A @(.04,.03,.03,.03,.03,.03,.03,.03,.03,.03); Own=A @(.03,.04,.05,.05,.05,.04,.04,.04,.04,.04); Arch=A @(0,0,0,0,0,0,0,0,0,0)
}
$S+=Scenario 'O4' 'Architecture Reset' ([decimal]0.06) @{
 D=A @(72,66,65,68,72,76,79,82,84,85); O=A @(70,64,65,69,73,77,80,83,85,86); ASP=A @(365,355,350,352,356,361,367,374,382,389)
 Gross=A @(.140,.130,.140,.150,.158,.164,.168,.171,.173,.175); SGA=A @(.110,.120,.120,.110,.103,.098,.094,.091,.089,.087); Inc=A @(.14,.16,.15,.13,.12,.11,.10,.095,.09,.085)
 WC=A @(.68,.75,.78,.78,.76,.74,.72,.70,.69,.68); Capex=A @(.006,.006,.006,.006,.006,.006,.006,.006,.006,.006); DA=A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)
 OtherInv=A @(.005,.010,.010,.008,.006,.005,.005,.005,.005,.005); FSM=A @(.40,.36,.38,.40,.42,.43,.44,.44,.44,.44); MFM=A @(0,-.02,0,.02,.03,.04,.04,.04,.04,.04)
 MFR=A @(180,150,150,170,190,210,225,240,255,270); OR=A @(50,45,45,50,55,60,65,70,75,80); IR=A @(.060,.070,.075,.075,.070,.065,.065,.065,.065,.065)
 Imp=A @(450,650,500,400,320,280,250,230,220,210); Bulk=A @(.10,.02,.01,.01,.01,.01,.01,.01,.01,.01); Own=A @(.12,.18,.22,.23,.22,.21,.20,.19,.18,.18); Arch=A @(1800,3500,4200,4400,4400,4400,4400,4400,4400,4400)
}

$gaOriginal=A @(.015,.015,.015,.015,.015,.015,.015,.015,.015,.015)
$gaCorrected=@{
 O1=A @(.018,.017,.016,.015,.015,.015,.015,.015,.015,.015)
 O2=A @(.018,.018,.0175,.017,.0165,.016,.0155,.015,.015,.015)
 O3=A @(.018,.021,.021,.020,.019,.018,.017,.016,.0155,.015)
 O4=A @(.018,.020,.020,.019,.018,.017,.016,.0155,.015,.015)
}

function Evaluate {
    param([object]$Scenario,[decimal[]]$GA,[switch]$HoldP5,[switch]$O1HoldP9WC)
    $x=$Scenario.X; $rows=@(); $debt=$homeDebt; $homeWC=$openingHomeWC; $fsResidual=$openingFSResidual; $fixed=$openingFixedOther
    for($i=0;$i -lt 10;$i++){
        $q=if($HoldP5 -and $i -ge 5){4}else{$i}
        $fsUnit=$fsRevenuePerClosing
        for($j=0;$j -lt $i;$j++){$fsUnit*=([decimal]1.02)}
        $hs=$x.D[$i]*$x.ASP[$i]; $ho=$hs*$homeOtherPct; $fs=$x.D[$i]*$capture*$fsUnit
        $gaRate=if($HoldP5 -and $i -ge 5){$GA[4]}else{$GA[$i]}
        $op=OperatingLine $hs $ho $fs $x.MFR[$i] $x.OR[$i] $x.Gross[$q] $x.SGA[$q] $x.FSM[$q] $x.MFM[$q] $x.D[$i] $debt $x.IR[$i] $gaRate
        $capex=$op.Revenue*$x.Capex[$q]; $da=$op.Revenue*$x.DA[$q]
        $wcRatio=if($O1HoldP9WC -and $i -eq 9){[decimal]0.44}else{$x.WC[$q]}
        $fsColl=$openingFSCollateral*($fs/$fsRunRate); $newFSResidual=$fsColl*([decimal]1-$warehouseShare)
        $newHomeWC=$op.Revenue*$wcRatio-$newFSResidual
        $wcInv=$newHomeWC-$homeWC; $fsInv=$newFSResidual-$fsResidual
        $otherInv=$op.Revenue*$x.OtherInv[$q]+$fsInv
        $netInv=$capex-$da+$wcInv+$otherInv; $netBorrow=$L*$netInv
        $endDebt=$debt+$netBorrow; $fixed+=$capex-$da+$otherInv; $endIC=$newHomeWC+$fixed
        $owner=$op.NI+$da-$capex-$wcInv-$otherInv+$netBorrow
        $rows+=[pscustomobject]@{P=$i+1;Revenue=$op.Revenue;NI=$op.NI;DA=$da;Capex=$capex;WCInv=$wcInv;OtherInv=$otherInv;NetInv=$netInv;NetBorrow=$netBorrow;Owner=$owner;EndDebt=$endDebt;EndIC=$endIC;EndWC=$newHomeWC;FSResidual=$newFSResidual;NOPAT=$op.NOPAT;Gross=$x.Gross[$q];SGA=$x.SGA[$q];WC=$wcRatio;CorpGA=$gaRate;Deliveries=$x.D[$i];Orders=$x.O[$i];Inc=$x.Inc[$i];Imp=$x.Imp[$i];Bulk=$x.Bulk[$i];Own=$x.Own[$i];Arch=$x.Arch[$i]}
        $debt=$endDebt;$homeWC=$newHomeWC;$fsResidual=$newFSResidual
    }
    $last=$rows[9]; $q=if($HoldP5){4}else{9}; $hs11=$x.D[9]*$x.ASP[9]*([decimal]1+$g);$ho11=$hs11*$homeOtherPct;$fs11=$last.Revenue*0 # type anchor
    $fs11=($x.D[9]*$capture*$fsRevenuePerClosing*([decimal]1.02)*([decimal]1.02)*([decimal]1.02)*([decimal]1.02)*([decimal]1.02)*([decimal]1.02)*([decimal]1.02)*([decimal]1.02)*([decimal]1.02))*([decimal]1+$g)
    $mf11=$x.MFR[9]*([decimal]1+$g);$or11=$x.OR[9]*([decimal]1+$g);$d11=$x.D[9]*([decimal]1+$g)
    $ga11=if($HoldP5){$GA[4]}else{$GA[9]}
    $op11=OperatingLine $hs11 $ho11 $fs11 $mf11 $or11 $x.Gross[$q] $x.SGA[$q] $x.FSM[$q] $x.MFM[$q] $d11 $last.EndDebt $x.IR[9] $ga11
    $capex11=$op11.Revenue*$x.Capex[$q];$da11=$op11.Revenue*$x.DA[$q]
    $wcRatio11=if($O1HoldP9WC){[decimal]0.44}else{$x.WC[$q]}
    $fsColl11=$openingFSCollateral*($fs11/$fsRunRate);$fsRes11=$fsColl11*([decimal]1-$warehouseShare)
    $wc11=$op11.Revenue*$wcRatio11-$fsRes11;$wcInv11=$wc11-$last.EndWC;$fsInv11=$fsRes11-$last.FSResidual
    $other11=$op11.Revenue*$x.OtherInv[$q]+$fsInv11;$netInv11=$capex11-$da11+$wcInv11+$other11;$borrow11=$L*$netInv11
    $owner11=$op11.NI+$da11-$capex11-$wcInv11-$other11+$borrow11
    $pv=[decimal]0;foreach($z in $rows){$pv+=$z.Owner/(DF $r $z.P)}
    $pvTV=($owner11/($r-$g))/(DF $r 10);$equity=$pv+$pvTV+$excessAssets;$perShare=([math]::Max([double]$equity,0))/$shares
    $bridgeMax=[decimal]0;$balanceMax=[decimal]0;$priorIC=$investedCapital
    foreach($z in $rows){$b=[math]::Abs([decimal]($z.Owner-($z.NI+$z.DA-$z.Capex-$z.WCInv-$z.OtherInv+$z.NetBorrow)));if($b -gt $bridgeMax){$bridgeMax=$b};$c=[math]::Abs([decimal]($z.EndIC-($priorIC+$z.NetInv)));if($c -gt $balanceMax){$balanceMax=$c};$priorIC=$z.EndIC}
    [pscustomobject]@{ID=$Scenario.ID;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$op11.Revenue;NI=$op11.NI;DA=$da11;Capex=$capex11;WCInv=$wcInv11;OtherInv=$other11;NetInv=$netInv11;NetBorrow=$borrow11;Owner=$owner11;NOPAT=$op11.NOPAT};PVExplicit=$pv;PVTV=$pvTV;Equity=$equity;PerShare=[decimal]$perShare;BridgeMax=$bridgeMax;BalanceMax=$balanceMax}
}

'DECIMAL TEST: {0:N1}' -f $decimalTest
'BASELINE (FY + CYTD - PYTD = TTM)'
foreach($k in $baseline.Keys){$v=$baseline[$k];$ttm=$v[0]+$v[1]-$v[2];'{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}'-f $k,$v[0],$v[1],$v[2],$ttm}
$ttmNI=$baseline.NetIncome[0]+$baseline.NetIncome[1]-$baseline.NetIncome[2]
$ttmDA=$baseline.DandA[0]+$baseline.DandA[1]-$baseline.DandA[2]
$ttmCapex=$baseline.Capex[0]+$baseline.Capex[1]-$baseline.Capex[2]
$ttmWC=$baseline.WorkingCapital[0]+$baseline.WorkingCapital[1]-$baseline.WorkingCapital[2]
$ttmBorrow=$baseline.NetBorrowing[0]+$baseline.NetBorrowing[1]-$baseline.NetBorrowing[2]
'TTM OWNER CASH|NI {0:N3}+DA {1:N3}-capex {2:N3}-WC {3:N3}+borrow {4:N3}={5:N3}'-f $ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmBorrow,($ttmNI+$ttmDA-$ttmCapex-$ttmWC+$ttmBorrow)
'RATE|Treasury {0:P4}+ERP {1:P4}=r {2:P4}; L={3:P6}; probability={4:N12}'-f $treasury,$erp,$r,$L,(($S|Measure-Object Probability -Sum).Sum+[decimal]0.02)
$o5PV=[decimal]-2000/(DF $r 1)
$o5Unfloored=$o5PV/$shares
'VALUE|O5|PV shortfall {0:N6}|unfloored per share {1:N6}|floored per share 0.000000'-f $o5PV,$o5Unfloored

$out=@()
foreach($s in $S){
    $base=Evaluate $s $gaOriginal
    $corrected=Evaluate $s $gaCorrected[$s.ID]
    $prefade=Evaluate $s $gaOriginal -HoldP5
    $prefadeCorrected=Evaluate $s $gaCorrected[$s.ID] -HoldP5
    $wcTest=if($s.ID -eq 'O1'){Evaluate $s $gaOriginal -O1HoldP9WC}else{$null}
    $out+=[pscustomobject]@{S=$s;Base=$base;Corrected=$corrected;PreFade=$prefade;PreFadeCorrected=$prefadeCorrected;WCTest=$wcTest}
    'VALUE|{0}|model-recompute {1:N6}|GA-corrected {2:N6}|effect {3:N6}|true-P5-ratios {4:N6}|corrected true-P5-ratios {5:N6}|bridge-error {6:E3}|BS-error {7:E3}'-f $s.ID,$base.PerShare,$corrected.PerShare,($corrected.PerShare-$base.PerShare),$prefade.PerShare,$prefadeCorrected.PerShare,$base.BridgeMax,$base.BalanceMax
    $p1=$base.Rows[0];$p10=$base.Rows[9];$t=$base.Terminal
    'BRIDGE {0} P1|NI {1:N3}+DA {2:N3}-capex {3:N3}-WC {4:N3}-other {5:N3}+borrow {6:N3}=owner {7:N3}'-f $s.ID,$p1.NI,$p1.DA,$p1.Capex,$p1.WCInv,$p1.OtherInv,$p1.NetBorrow,$p1.Owner
    'TERMINAL {0}|revenue {1:N3}|NI {2:N3}|DA {3:N3}|capex {4:N3}|WC {5:N3}|other {6:N3}|borrow {7:N3}|owner {8:N3}'-f $s.ID,$t.Revenue,$t.NI,$t.DA,$t.Capex,$t.WCInv,$t.OtherInv,$t.NetBorrow,$t.Owner
    'CORRECTED COMPONENTS {0}|PV explicit {1:N3}|PV terminal {2:N3}|equity {3:N3}'-f $s.ID,$corrected.PVExplicit,$corrected.PVTV,$corrected.Equity
    for($k=0;$k -lt 10;$k++){
        $cz=$corrected.Rows[$k]
        'CORRECTED ROW {0}|P{1}|GA {2:P3}|NI {3:N3}|owner {4:N3}'-f $s.ID,($k+1),$cz.CorpGA,$cz.NI,$cz.Owner
    }
    $ct=$corrected.Terminal
    'CORRECTED TERMINAL {0}|NI {1:N3}|owner {2:N3}'-f $s.ID,$ct.NI,$ct.Owner
    if($wcTest){'O1 WC TEST|P10 ratio 44% instead of 41%|value {0:N6}|effect {1:N6}|P10 WC inv {2:N3}|P10 net borrow {3:N3}'-f $wcTest.PerShare,($wcTest.PerShare-$base.PerShare),$wcTest.Rows[9].WCInv,$wcTest.Rows[9].NetBorrow}
}
$weightedBase=($out|ForEach-Object{$_.S.Probability*$_.Base.PerShare}|Measure-Object -Sum).Sum
$weightedCorrected=($out|ForEach-Object{$_.S.Probability*$_.Corrected.PerShare}|Measure-Object -Sum).Sum
'WEIGHTED|base {0:N6}|GA-corrected {1:N6}|effect {2:N6}'-f $weightedBase,$weightedCorrected,($weightedCorrected-$weightedBase)
$publishedFadeSensitivity=[decimal]0.25*[decimal]96.82+[decimal]0.47*[decimal]71.82+[decimal]0.20*[decimal]45.33
$trueFadeOriginal=($out|ForEach-Object{$_.S.Probability*$_.PreFade.PerShare}|Measure-Object -Sum).Sum
$trueFadeCorrected=($out|ForEach-Object{$_.S.Probability*$_.PreFadeCorrected.PerShare}|Measure-Object -Sum).Sum
'FADE WEIGHTED|published {0:N6}|formula-corrected on original assumptions {1:N6}|fully corrected {2:N6}|formula-error effect {3:N6}'-f $publishedFadeSensitivity,$trueFadeOriginal,$trueFadeCorrected,($trueFadeOriginal-$publishedFadeSensitivity)
$o1WCEffect=($out|Where-Object{$_.S.ID -eq 'O1'}|ForEach-Object{$_.WCTest.PerShare-$_.Base.PerShare})
'O1 WC NONAPPLIED|O1 effect {0:N6}|probability-weighted hypothetical effect {1:N6}'-f $o1WCEffect,([decimal]0.25*$o1WCEffect)

# Non-applied embedded-interest proxy test: five filed years of interest recognized
# in home/land cost divided by home sales, rather than 9M26 interest incurred.
$homeInterest=[decimal]342.756+[decimal]293.105+[decimal]240.871+[decimal]160.848+[decimal]160.944
$homeSales=[decimal]25348.105+[decimal]31778.885+[decimal]32660.987+[decimal]33906.426+[decimal]32097.245
$interestAlt=$homeInterest/$homeSales
$interestSaved=$interestInGrossPct
$interestInGrossPct=$interestAlt
$interestAltWeighted=[decimal]0
foreach($entry in $out){
    $scenarioAlt=$entry.S
    $z=Evaluate $scenarioAlt $gaOriginal
    $baseZ=$entry.Base
    'INTEREST ALT VALUE|{0}|{1:N6}|effect {2:N6}'-f $scenarioAlt.ID,$z.PerShare,($z.PerShare-$baseZ.PerShare)
    $interestAltWeighted+=$scenarioAlt.Probability*$z.PerShare
}
$interestInGrossPct=$interestSaved
'INTEREST ALT WEIGHTED|{0:N6}|effect {1:N6}'-f $interestAltWeighted,($interestAltWeighted-$weightedBase)

'CORPORATE GA HISTORY'
$gaHist=@(
 @{P='FY2022';GA=[decimal]414.498;R=[decimal]33671.010},@{P='FY2023';GA=[decimal]501.338;R=[decimal]34233.366},@{P='FY2024';GA=[decimal]648.986;R=[decimal]35441.452},@{P='FY2025';GA=[decimal]636.718;R=[decimal]34186.934},@{P='9M2026';GA=[decimal]431.670;R=[decimal]22605.467},@{P='Q3 2026';GA=[decimal]137.883;R=[decimal]8046.119}
)
foreach($h in $gaHist){'{0}|{1:N3}/{2:N3}={3:P4}'-f $h.P,$h.GA,$h.R,($h.GA/$h.R)}

'INTEREST-IN-GROSS CHECK'
'FY2021-25 aggregate proxy {0:N3}/{1:N3}={2:P6}; model proxy={3:P6}'-f $homeInterest,$homeSales,($homeInterest/$homeSales),$interestInGrossPct
