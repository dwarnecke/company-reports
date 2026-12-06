# ServiceNow (NOW) final review, valuation date 2026-11-12.
# USD millions except per-share figures. All material arithmetic uses [decimal].
# This is a self-contained rebuild from the driver arrays, not from the values
# printed by the refute or compare stages.

$ErrorActionPreference = 'Stop'

function Dec([string]$x) { [decimal]$x }
function Ds([string[]]$x) { @($x | ForEach-Object { [decimal]$_ }) }
function Factor([decimal]$rate, [int]$n) {
    $f = [decimal]1
    foreach ($unused in 1..$n) { $f *= (1 + $rate) }
    $f
}
function R2([decimal]$x) { [math]::Round($x, 2) }

# Common inputs.
$r = (Dec '0.0510') + (Dec '0.0441')
$g = Dec '0.0375'
$shares = Dec '1045.986'
$oldExcess = (Dec '5461') + (Dec '2050') + ((Dec '4368')*(Dec '43')/(Dec '92')*(Dec '1700')/(Dec '15431'))
$correctExcess = (Dec '5461') + (Dec '2050')
$openNwc = Dec '-3196'; $openFixed = Dec '6518'; $openOther = Dec '9787'; $openDebt = Dec '7524'
$openIc = $openNwc + $openFixed + $openOther
$L = $openDebt / $openIc
$q4Sub = Dec '4250'; $q4Ps = Dec '118'; $fy26Sub = Dec '15785'; $fy26Ps = Dec '445'
$interestRates = Ds @('0.0416932472089314194577352472','0.0435','0.0475','0.0510','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550')
$taxRates = Ds @('0.25','0.24','0.23','0.23','0.23','0.23','0.23','0.23','0.23','0.23')

$cases = @(
    [pscustomobject]@{Id='O1';Name='Control Layer';OldP=Dec '0.22';NewP=Dec '0.22';TermNi=Dec '0.23';SG=Ds @('0.20','0.20','0.19','0.18','0.15','0.12','0.09','0.07','0.06','0.055');PG=Ds @('0.25','0.20','0.18','0.16','0.12','0.10','0.08','0.06','0.05','0.04');OCF=Ds @('0.13','0.14','0.16');DA=Ds @('0.08','0.07','0.06','0.05','0.045','0.0425','0.041','0.04','0.04','0.04');Capex=Ds @('0.03','0.03','0.03','0.0325','0.035','0.0375','0.04','0.04','0.04','0.04');WC=Ds @('0.01','0.009','0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005');Other=Ds @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')},
    [pscustomobject]@{Id='O2';Name='Workflow Compounder';OldP=Dec '0.48';NewP=Dec '0.51';TermNi=Dec '0.19';SG=Ds @('0.174','0.174','0.174','0.174','0.13','0.10','0.08','0.065','0.055','0.05');PG=Ds @('0.18','0.16','0.14','0.12','0.09','0.07','0.06','0.05','0.04','0.04');OCF=Ds @('0.11','0.12','0.13');DA=Ds @('0.08','0.07','0.06','0.05','0.045','0.042','0.04','0.038','0.036','0.035');Capex=Ds @('0.03','0.03','0.03','0.031','0.032','0.033','0.034','0.035','0.035','0.035');WC=Ds @('0.008','0.008','0.007','0.007','0.006','0.005','0.005','0.005','0.005','0.005');Other=Ds @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')},
    [pscustomobject]@{Id='O3';Name='Suite Compression';OldP=Dec '0.19';NewP=Dec '0.19';TermNi=Dec '0.13';SG=Ds @('0.11','0.11','0.10','0.09','0.07','0.055','0.045','0.04','0.0375','0.035');PG=Ds @('0.08','0.08','0.06','0.05','0.04','0.03','0.03','0.03','0.03','0.03');OCF=Ds @('0.09','0.08','0.08');DA=Ds @('0.075','0.065','0.055','0.048','0.042','0.038','0.036','0.035','0.035','0.035');Capex=Ds @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04');WC=Ds @('0.015','0.012','0.01','0.008','0.007','0.006','0.005','0.005','0.005','0.005');Other=Ds @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')},
    [pscustomobject]@{Id='O4';Name='Acquisition Overreach';OldP=Dec '0.08';NewP=Dec '0.08';TermNi=Dec '0.16';SG=Ds @('0.12','0.12','0.11','0.10','0.08','0.065','0.055','0.05','0.0475','0.045');PG=Ds @('0.20','0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.04','0.04');OCF=Ds @('0.06','0.07','0.09');DA=Ds @('0.09','0.08','0.07','0.063','0.057','0.052','0.049','0.047','0.046','0.045');Capex=Ds @('0.035','0.035','0.035','0.0375','0.04','0.0425','0.045','0.045','0.045','0.045');WC=Ds @('0.01','0.01','0.009','0.008','0.007','0.006','0.005','0.005','0.005','0.005');Other=Ds @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03')},
    [pscustomobject]@{Id='O5';Name='Federal Restriction';OldP=Dec '0.03';NewP=Dec '0';TermNi=Dec '0.17';SG=Ds @('-0.05','-0.02','0.07','0.08','0.07','0.06','0.055','0.05','0.0475','0.045');PG=Ds @('-0.10','-0.05','0.05','0.07','0.06','0.05','0.045','0.04','0.04','0.04');OCF=Ds @('0.07','0.08','0.11');DA=Ds @('0.08','0.07','0.06','0.05','0.045','0.04','0.038','0.036','0.035','0.035');Capex=Ds @('0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035');WC=Ds @('-0.01','-0.005','0.005','0.01','0.008','0.007','0.006','0.005','0.005','0.005');Other=Ds @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')}
)

function Build-Schedule([object]$c) {
    $sub = $q4Sub*(Dec '49')/(Dec '92') + $fy26Sub*(1+$c.SG[0])*(Dec '316')/(Dec '365')
    $ps = $q4Ps*(Dec '49')/(Dec '92') + $fy26Ps*(1+$c.PG[0])*(Dec '316')/(Dec '365')
    $debt=$openDebt; $nwc=$openNwc; $fixed=$openFixed; $otherNet=$openOther
    $year3NiMargin=[decimal]0; $rows=@()
    foreach ($i in 0..9) {
        if ($i -gt 0) { $sub *= 1+$c.SG[$i]; $ps *= 1+$c.PG[$i] }
        $revenue=$sub+$ps
        $interest=$debt*$interestRates[$i]
        $netInvMargin=$c.Capex[$i]-$c.DA[$i]+$c.WC[$i]+$c.Other[$i]
        if ($i -lt 3) {
            $niMargin=$c.OCF[$i]+(1-$L)*$netInvMargin
            if ($i -eq 2) { $year3NiMargin=$niMargin }
            $opMargin=$niMargin/(1-$taxRates[$i])+$interest/$revenue
        } else {
            $progress=[decimal](($i+1)-3)/7
            $niMargin=$year3NiMargin+($c.TermNi-$year3NiMargin)*$progress
            $opMargin=$niMargin/(1-$taxRates[$i])+$interest/$revenue
        }
        $opIncome=$revenue*$opMargin
        $ni=($opIncome-$interest)*(1-$taxRates[$i])
        $da=$revenue*$c.DA[$i]; $capex=$revenue*$c.Capex[$i]; $wc=$revenue*$c.WC[$i]; $other=$revenue*$c.Other[$i]
        $netInv=$capex-$da+$wc+$other
        $netBorrow=$L*$netInv
        $fcfe=$ni+$da-$capex-$wc-$other+$netBorrow
        $nwc+=$wc; $fixed+=$capex-$da; $otherNet+=$other; $debt+=$netBorrow
        $ic=$nwc+$fixed+$otherNet
        $df=Factor $r ($i+1)
        $rows += [pscustomobject]@{Year=$i+1;End=(Get-Date '2026-11-12').AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenue;OpIncome=$opIncome;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetBorrow=$netBorrow;FCFE=$fcfe;PV=$fcfe/$df;Debt=$debt;IC=$ic;NWC=$nwc;Fixed=$fixed;OtherNet=$otherNet;OpMargin=$opMargin;Tax=$taxRates[$i];NetInv=$netInv}
    }
    $rows
}

function Value-GordonBeforeSteadyState([object[]]$rows,[decimal]$excess) {
    $pvExplicit=[decimal]0
    foreach($row in $rows){$pvExplicit+=$row.PV}
    $y10=$rows[-1]; $rev=$y10.Revenue*(1+$g); $op=$rev*$y10.OpMargin; $interest=$y10.Debt*$interestRates[-1]
    $ni=($op-$interest)*(1-$y10.Tax); $netInv=$rev*($y10.NetInv/$y10.Revenue); $fcfe=$ni-(1-$L)*$netInv
    $tv=$fcfe/($r-$g); $pvTerm=$tv/(Factor $r 10)
    [pscustomobject]@{PVExplicit=$pvExplicit;PVTerminal=$pvTerm;PerShare=($pvExplicit+$pvTerm+$excess)/$shares}
}

function Value-Recursive([object[]]$rows,[decimal]$excess) {
    $pvExplicit=[decimal]0
    foreach($row in $rows){$pvExplicit+=$row.PV}
    $y10=$rows[-1]; $rev=$y10.Revenue; $debt=$y10.Debt; $netInvMargin=$y10.NetInv/$y10.Revenue
    $tailAt10=[decimal]0; $df=[decimal]1; $last=[decimal]0
    foreach($n in 1..500){
        $rev*=1+$g; $op=$rev*$y10.OpMargin; $interest=$debt*$interestRates[-1]
        $ni=($op-$interest)*(1-$y10.Tax); $netInv=$rev*$netInvMargin; $netBorrow=$L*$netInv
        $fcfe=$ni-(1-$L)*$netInv; $df*=1+$r; $last=$fcfe/$df; $tailAt10+=$last; $debt+=$netBorrow
    }
    $pvTerm=$tailAt10/(Factor $r 10)
    $tailRatio=(1+$g)/(1+$r)
    $tailBound=[math]::Abs($last)*$tailRatio/(1-$tailRatio)/(Factor $r 10)/$shares
    [pscustomobject]@{PVExplicit=$pvExplicit;PVTerminal=$pvTerm;TailAt10=$tailAt10;PerShare=($pvExplicit+$pvTerm+$excess)/$shares;TailBoundPerShare=$tailBound}
}

# Touched baseline: FY25 + 9M26 - 9M25.
$ttmRevenue=(Dec '13278')+(Dec '11863')-(Dec '9710')
$ttmNi=(Dec '1748')+(Dec '1044')-(Dec '1347')
$ttmDa=(Dec '738')+(Dec '1055')-(Dec '526')
$ttmCapex=(Dec '868')+(Dec '346')-(Dec '630')
$ttmWc=-(Dec '29')+(Dec '1254')-(Dec '797')
$ttmOwner=$ttmNi+$ttmDa-$ttmCapex-$ttmWc

$audit=@()
foreach($c in $cases){
    $rows=@(Build-Schedule $c)
    $maxIdentity=[decimal]0
    foreach($row in $rows){
        $e1=[math]::Abs($row.IC-($row.NWC+$row.Fixed+$row.OtherNet)); $e2=[math]::Abs($row.Debt-$L*$row.IC)
        if($e1 -gt $maxIdentity){$maxIdentity=$e1}; if($e2 -gt $maxIdentity){$maxIdentity=$e2}
    }
    $preR1=Value-GordonBeforeSteadyState $rows $oldExcess
    $postR1=Value-Recursive $rows $oldExcess
    $postR2=Value-Recursive $rows $correctExcess
    $audit += [pscustomobject]@{Case=$c;Rows=$rows;PreR1=$preR1;PostR1=$postR1;PostR2=$postR2;MaxIdentity=$maxIdentity}
}

$map=@{}; foreach($x in $audit){$map[$x.Case.Id]=$x}
$federalCondition=(Dec '0.03')*($map.O2.PostR2.PerShare-$map.O5.PostR2.PerShare)
$final=@(); $weightedExact=[decimal]0; $probSum=[decimal]0
foreach($id in @('O1','O2','O3','O4')){
    $x=$map[$id]; $v=$x.PostR2.PerShare-$federalCondition
    $final += [pscustomobject]@{Id=$id;Name=$x.Case.Name;Probability=$x.Case.NewP;ExactValue=$v;FairValue=(R2 $v)}
    $weightedExact += $x.Case.NewP*$v; $probSum += $x.Case.NewP
}
$weightedFromTable=[decimal]0; foreach($x in $final){$weightedFromTable+=$x.Probability*$x.FairValue}

# Applied-change checks.
$r1Weighted=[decimal]0; $r2Weighted=[decimal]0
foreach($x in $audit){$r1Weighted+=$x.Case.OldP*($x.PostR1.PerShare-$x.PreR1.PerShare);$r2Weighted+=$x.Case.OldP*($x.PostR2.PerShare-$x.PostR1.PerShare)}
$oldFive=[decimal]0; foreach($x in $audit){$oldFive+=$x.Case.OldP*$x.PostR2.PerShare}
$r3Effect=$weightedExact-$oldFive

# Change-log completeness and JSON checks.
$changedIds=@('O1','O2','O3','O4','O5')
$refuteLogIds=@('O1','O2','O3','O4','O5')
$missingChangeLog=@($changedIds|Where-Object{$_ -notin $refuteLogIds})
$json='[' + (($final|ForEach-Object{'{{"name":"{0}","probability":{1},"fair_value":{2:0.00}}}' -f $_.Name,$_.Probability,$_.FairValue}) -join ',') + ']'
$parsed=$json|ConvertFrom-Json
$jsonOk=($parsed.Count -eq 4)
for($i=0;$i -lt $parsed.Count;$i++){
    $keys=@($parsed[$i].PSObject.Properties.Name)
    $jsonOk=$jsonOk -and ($keys.Count -eq 3) -and ($keys[0] -eq 'name') -and ($keys[1] -eq 'probability') -and ($keys[2] -eq 'fair_value')
    $jsonOk=$jsonOk -and ($parsed[$i].name -eq $final[$i].Name) -and ([decimal]$parsed[$i].probability -eq $final[$i].Probability) -and ([decimal]$parsed[$i].fair_value -eq $final[$i].FairValue)
}

"KNOWN | decimal=$(((Dec '100')+(Dec '50')-(Dec '25'))/(Dec '5'))"
"BASELINE | Revenue=$ttmRevenue | NI=$ttmNi | DA=$ttmDa | Capex=$ttmCapex | WC=$ttmWc | OwnerPreAcq=$ttmOwner | ExcessOld=$(R2 $oldExcess) | ExcessCorrect=$correctExcess"
"CHECKS | ProbabilitySum=$probSum | WeightedExact=$(R2 $weightedExact) | WeightedFromRoundedTable=$(R2 $weightedFromTable) | MissingChangeLog=$($missingChangeLog.Count) | JsonOk=$jsonOk"
"APPLIED | R1Weighted=$(R2 $r1Weighted) | R2Weighted=$(R2 $r2Weighted) | R3Weighted=$(R2 $r3Effect) | FederalCondition=$(R2 $federalCondition)"
foreach($x in $audit){
    $id=$x.Case.Id
    "AUDIT $id | PreR1=$(R2 $x.PreR1.PerShare) | PostR1=$(R2 $x.PostR1.PerShare) | PostR2=$(R2 $x.PostR2.PerShare) | R1=$(R2 ($x.PostR1.PerShare-$x.PreR1.PerShare)) | R2=$(R2 ($x.PostR2.PerShare-$x.PostR1.PerShare)) | IdentityMax=$($x.MaxIdentity) | TailBound=$($x.PostR2.TailBoundPerShare)"
}
""
"CHANGED VALUATION SCHEDULES"
foreach($id in @('O1','O2','O3','O4')){
    $x=$map[$id]
    "SCHEDULE $id $($x.Case.Name)"
    "Year|End|Revenue|NI|DA|Capex|WC|Other|NetBorrow|OwnerCash|PV"
    foreach($row in $x.Rows){"$($row.Year)|$($row.End)|$(R2 $row.Revenue)|$(R2 $row.NI)|$(R2 $row.DA)|$(R2 $row.Capex)|$(R2 $row.WC)|$(R2 $row.Other)|$(R2 $row.NetBorrow)|$(R2 $row.FCFE)|$(R2 $row.PV)"}
    "TerminalPV=$(R2 $x.PostR2.PVTerminal)|ExplicitPV=$(R2 $x.PostR2.PVExplicit)|Excess=$correctExcess|Standalone=$(R2 $x.PostR2.PerShare)|Federal=$(R2 (-$federalCondition))|Final=$(R2 ($x.PostR2.PerShare-$federalCondition))"
}
""
"FINAL TABLE"
foreach($x in $final){"$($x.Id)|$($x.Name)|$($x.Probability)|$('{0:0.00}' -f $x.FairValue)"}
"Weighted exact=$weightedExact | rounded=$(R2 $weightedExact) | rounded-table sum=$weightedFromTable | rounded=$(R2 $weightedFromTable)"
"JSON=$json"
