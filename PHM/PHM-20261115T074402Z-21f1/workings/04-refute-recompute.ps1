# PHM refute-stage independent DCF recomputation and period-1 correction.
# USD millions except homes, ratios, and per-share values.
# This script does not dot-source or consume the model-stage script or output.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function D([string]$x){[decimal]$x}
function A([string]$csv){ @($csv.Split(',') | ForEach-Object {[decimal]$_.Trim()}) }
function MaxD([decimal]$a,[decimal]$b){if($a -gt $b){$a}else{$b}}

[decimal]$test=(D '10')/(D '4')
if($test -ne (D '2.5')){throw 'Decimal arithmetic test failed'}
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

# Common inputs.
[decimal]$r=(D '0.0515')+(D '0.0441')
[decimal]$shares=D '185.291754'
[decimal]$excessCash=D '369.902'
[decimal]$openingDebt=D '1808.896'
[decimal]$openingIC=(D '13095.961')+$openingDebt-$excessCash
[decimal]$L=$openingDebt/$openingIC
[decimal]$openingNetMortgage=(D '433.947')-(D '383.245')
[decimal]$ttmFS=D '369.138'
[decimal]$ttmUnits=D '27796'
[decimal]$ttmFSPerUnit=$ttmFS/$ttmUnits
[decimal]$mortgageToFS=$openingNetMortgage/$ttmFS
[decimal]$interestReclass=D '0.0075'
[decimal]$otherGrossMargin=D '0.10'
[datetime]$valuationDate=[datetime]'2026-11-15'

$segments=[ordered]@{
    Northeast=[pscustomobject]@{Units=D '1406';Revenue=D '1008.224'}
    Southeast=[pscustomobject]@{Units=D '5462';Revenue=D '2805.110'}
    Florida=[pscustomobject]@{Units=D '7446';Revenue=D '4218.466'}
    Midwest=[pscustomobject]@{Units=D '4698';Revenue=D '2562.411'}
    Texas=[pscustomobject]@{Units=D '3998';Revenue=D '1477.518'}
    West=[pscustomobject]@{Units=D '4786';Revenue=D '3377.764'}
}
[decimal]$segmentHomeBase=0
foreach($n in $segments.Keys){
    $segments[$n] | Add-Member -NotePropertyName ASP -NotePropertyValue ($segments[$n].Revenue/$segments[$n].Units)
    $segmentHomeBase += $segments[$n].Revenue
}
[decimal]$ttmFiledHomeSale=D '15451.541'
[decimal]$ttmOther=D '155.444'
[decimal]$ttmRevenue=$ttmFiledHomeSale+$ttmOther+$ttmFS

# Genuine period-1 components. Q4 guidance is company evidence; FY2027 is the
# outcome driver path applied to the resulting FY2026 base. The model-stage
# script instead solved FY2027 backwards from its already-computed P1 total.
[decimal]$q4Units=D '7250'
[decimal]$q4ASP=D '0.555'
[decimal]$q4Home=$q4Units*$q4ASP
[decimal]$q4Other=$q4Home*($ttmOther/$ttmFiledHomeSale)
[decimal]$q4FS=$q4Home*($ttmFS/$ttmFiledHomeSale)
[decimal]$q4Total=$q4Home+$q4Other+$q4FS
[decimal]$fy26Home=(D '10973.638')+$q4Home
[decimal]$fy26Other=(D '116.025')+$q4Other
[decimal]$fy26FS=(D '275.712')+$q4FS
[decimal]$fy26Total=$fy26Home+$fy26Other+$fy26FS
[decimal]$remainingQ4=D '0.5'
[decimal]$fy27InsideP1=D '0.86'
[decimal]$q4Gross=D '0.2425'
[decimal]$q4SGA=D '0.104'
[decimal]$q3FSMargin=(D '45.558')/(D '107.026')
[decimal]$q3QuarterCapex=(D '78.221')-(D '55.297')
[decimal]$q3QuarterDA=(D '76.626')-(D '49.935')

$cases=[ordered]@{}
$cases.O1=[pscustomobject]@{
    ID='O1';Name='Mix-led compounding';Prob=D '0.20';G=D '0.025'
    Close=A '0.040,0.050,0.050,0.050,0.045,0.040,0.035,0.030,0.025,0.020'
    ASP=A '0.017,0.020,0.020,0.020,0.018,0.016,0.014,0.012,0.012,0.015'
    FSGrowth=A '0.020,0.020,0.020,0.020,0.018,0.016,0.014,0.012,0.012,0.015'
    Gross=A '0.258,0.270,0.280,0.285,0.285,0.270,0.255,0.240,0.220,0.195'
    SGA=A '0.102,0.098,0.094,0.090,0.088,0.090,0.095,0.100,0.103,0.107'
    FSMargin=A '0.350,0.360,0.370,0.380,0.380,0.375,0.370,0.365,0.360,0.350'
    Capex=A '0.0078,0.0078,0.0075,0.0072,0.0068,0.0065,0.0063,0.0062,0.0061,0.0060'
    DA=A '0.0070,0.0070,0.0068,0.0066,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060'
    Tax=A '0.245,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250'
    IC=A '0.900,0.890,0.870,0.850,0.830,0.820,0.820,0.820,0.830,0.840'
    UAdj=@{Northeast=D '-0.010';Southeast=D '0';Florida=D '0.020';Midwest=D '0';Texas=D '-0.005';West=D '0'}
    AAdj=@{Northeast=D '0.003';Southeast=D '0';Florida=D '0.003';Midwest=D '0';Texas=D '-0.003';West=D '0.003'}
}
$cases.O2=[pscustomobject]@{
    ID='O2';Name='Price discipline';Prob=D '0.48';G=D '0.025'
    Close=A '0.005,0.015,0.020,0.025,0.025,0.020,0.015,0.010,0.010,0.005'
    ASP=A '0.003,0.005,0.007,0.010,0.010,0.010,0.012,0.015,0.015,0.020'
    FSGrowth=A '0.010,0.010,0.010,0.012,0.012,0.012,0.012,0.015,0.015,0.020'
    Gross=A '0.245,0.248,0.250,0.252,0.250,0.240,0.230,0.220,0.210,0.200'
    SGA=A '0.104,0.102,0.100,0.098,0.096,0.100,0.1025,0.105,0.1075,0.110'
    FSMargin=A '0.340,0.345,0.350,0.350,0.350,0.350,0.345,0.340,0.335,0.330'
    Capex=A '0.0070,0.0068,0.0066,0.0065,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060'
    DA=A '0.0067,0.0066,0.0065,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060,0.0060'
    Tax=A '0.245,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250'
    IC=A '0.910,0.910,0.900,0.890,0.880,0.870,0.860,0.850,0.850,0.850'
    UAdj=@{Northeast=D '-0.025';Southeast=D '-0.005';Florida=D '0.015';Midwest=D '0.005';Texas=D '-0.005';West=D '-0.015'}
    AAdj=@{Northeast=D '0';Southeast=D '0';Florida=D '0.002';Midwest=D '0';Texas=D '-0.002';West=D '0.001'}
}
$cases.O3=[pscustomobject]@{
    ID='O3';Name='Volume-first reset';Prob=D '0.18';G=D '0.025'
    Close=A '0.080,0.060,0.050,0.040,0.035,0.030,0.020,0.015,0.010,0.005'
    ASP=A '-0.075,-0.030,-0.010,0,0.005,0.010,0.015,0.015,0.015,0.020'
    FSGrowth=A '-0.040,-0.010,0,0.005,0.010,0.010,0.015,0.015,0.015,0.020'
    Gross=A '0.220,0.205,0.200,0.205,0.210,0.210,0.205,0.200,0.195,0.190'
    SGA=A '0.106,0.100,0.095,0.090,0.087,0.090,0.095,0.100,0.105,0.110'
    FSMargin=A '0.300,0.300,0.305,0.310,0.315,0.320,0.320,0.320,0.320,0.320'
    Capex=A '0.0060,0.0058,0.0058,0.0058,0.0059,0.0060,0.0060,0.0060,0.0060,0.0060'
    DA=A '0.0065,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060,0.0060,0.0060,0.0060'
    Tax=A '0.245,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250'
    IC=A '0.920,0.915,0.900,0.880,0.860,0.850,0.840,0.830,0.820,0.810'
    UAdj=@{Northeast=D '-0.010';Southeast=D '0';Florida=D '0.020';Midwest=D '0.010';Texas=D '0';West=D '-0.010'}
    AAdj=@{Northeast=D '-0.005';Southeast=D '0';Florida=D '0.005';Midwest=D '0';Texas=D '-0.005';West=D '0'}
}
$cases.O4=[pscustomobject]@{
    ID='O4';Name='Land-cycle retrenchment';Prob=D '0.13';G=D '0.020'
    Close=A '-0.100,-0.080,-0.030,0,0.020,0.030,0.030,0.020,0.010,0'
    ASP=A '-0.020,-0.010,0,0.010,0.010,0.010,0.010,0.010,0.010,0.020'
    FSGrowth=A '-0.020,-0.010,0,0.010,0.010,0.010,0.010,0.010,0.010,0.020'
    Gross=A '0.180,0.160,0.155,0.170,0.190,0.200,0.205,0.210,0.210,0.210'
    SGA=A '0.125,0.130,0.130,0.130,0.125,0.125,0.125,0.125,0.126,0.126'
    FSMargin=A '0.200,0.200,0.220,0.240,0.260,0.270,0.280,0.280,0.280,0.280'
    Capex=A '0.0045,0.0045,0.0050,0.0052,0.0055,0.0057,0.0058,0.0059,0.0060,0.0060'
    DA=A '0.0075,0.0072,0.0069,0.0066,0.0064,0.0062,0.0061,0.0060,0.0060,0.0060'
    Tax=A '0.245,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250'
    IC=A '0.979,1.020,1.015,1.000,0.990,0.990,0.990,0.985,0.985,0.985'
    UAdj=@{Northeast=D '-0.020';Southeast=D '0';Florida=D '0.020';Midwest=D '0';Texas=D '-0.010';West=D '-0.020'}
    AAdj=@{Northeast=D '-0.005';Southeast=D '0';Florida=D '0.005';Midwest=D '0';Texas=D '-0.005';West=D '0'}
}
[decimal[]]$debtRate=A '0.0575,0.0575,0.0575,0.0575,0.0625,0.0625,0.0625,0.0625,0.0625,0.0625'

function Discount-Factors([decimal]$rate){
    $out=@();[decimal]$f=1
    1..10|ForEach-Object{$f=$f*(1+$rate);$out+=([decimal]1/$f)}
    ,$out
}

function Original-P1([object]$case){
    [decimal]$units=0;[decimal]$homeRevenue=0
    foreach($n in $segments.Keys){
        [decimal]$u=$segments[$n].Units*(1+$case.Close[0]+$case.UAdj[$n])
        [decimal]$a=$segments[$n].ASP*(1+$case.ASP[0]+$case.AAdj[$n])
        $units+=$u;$homeRevenue+=$u*$a
    }
    [decimal]$fs=$units*$ttmFSPerUnit*(1+$case.FSGrowth[0])
    [decimal]$other=$homeRevenue*(D '0.01')
    [pscustomobject]@{Units=$units;Home=$homeRevenue;Other=$other;FS=$fs;Revenue=$homeRevenue+$other+$fs;Gross=$case.Gross[0];SGA=$case.SGA[0];FSMargin=$case.FSMargin[0];Capex=($homeRevenue+$other+$fs)*$case.Capex[0];DA=($homeRevenue+$other+$fs)*$case.DA[0]}
}

function Corrected-P1([object]$case){
    $orig=Original-P1 $case
    [decimal]$unitFactor=$orig.Units/$ttmUnits
    [decimal]$homeFactor=$orig.Home/$segmentHomeBase
    [decimal]$fy27Units=(D '27250')*$unitFactor
    [decimal]$fy27Home=$fy26Home*$homeFactor
    [decimal]$fy27Other=$fy27Home*(D '0.01')
    [decimal]$fy27FS=$fy27Units*$ttmFSPerUnit*(1+$case.FSGrowth[0])
    [decimal]$fy27Revenue=$fy27Home+$fy27Other+$fy27FS
    [decimal]$p1Units=$remainingQ4*$q4Units+$fy27InsideP1*$fy27Units
    [decimal]$p1Home=$remainingQ4*$q4Home+$fy27InsideP1*$fy27Home
    [decimal]$p1Other=$remainingQ4*$q4Other+$fy27InsideP1*$fy27Other
    [decimal]$p1FS=$remainingQ4*$q4FS+$fy27InsideP1*$fy27FS
    [decimal]$p1Revenue=$p1Home+$p1Other+$p1FS
    [decimal]$gross=($remainingQ4*$q4Home*$q4Gross+$fy27InsideP1*$fy27Home*$case.Gross[0])/$p1Home
    [decimal]$sga=($remainingQ4*$q4Home*$q4SGA+$fy27InsideP1*$fy27Home*$case.SGA[0])/$p1Home
    [decimal]$fsMargin=($remainingQ4*$q4FS*$q3FSMargin+$fy27InsideP1*$fy27FS*$case.FSMargin[0])/$p1FS
    [decimal]$capex=$remainingQ4*$q3QuarterCapex+$fy27InsideP1*$fy27Revenue*$case.Capex[0]
    [decimal]$da=$remainingQ4*$q3QuarterDA+$fy27InsideP1*$fy27Revenue*$case.DA[0]
    [pscustomobject]@{Units=$p1Units;Home=$p1Home;Other=$p1Other;FS=$p1FS;Revenue=$p1Revenue;Gross=$gross;SGA=$sga;FSMargin=$fsMargin;Capex=$capex;DA=$da;FY27Revenue=$fy27Revenue;FY27Units=$fy27Units}
}

function Build([object]$case,[bool]$correctP1,[bool]$preFade){
    $rows=@();$dfs=Discount-Factors $r
    [decimal]$priorIC=$openingIC;[decimal]$priorDebt=$openingDebt;[decimal]$priorMortgage=$openingNetMortgage
    [decimal]$pv=0
    $p1=if($correctP1){Corrected-P1 $case}else{Original-P1 $case}
    [decimal]$units=$p1.Units;[decimal]$homeRevenue=$p1.Home;[decimal]$other=$p1.Other;[decimal]$fs=$p1.FS
    [decimal]$fsPerUnit=$fs/$units
    for($i=0;$i -lt 10;$i++){
        if($i -gt 0){
            $units=$units*(1+$case.Close[$i])
            $homeRevenue=$homeRevenue*(1+$case.Close[$i])*(1+$case.ASP[$i])
            [decimal]$otherRatio=if($i -lt 5){D '0.01'}else{D '0.009'}
            $other=$homeRevenue*$otherRatio
            $fsPerUnit=$fsPerUnit*(1+$case.FSGrowth[$i])
            $fs=$units*$fsPerUnit
        }
        [decimal]$revenue=$homeRevenue+$other+$fs
        [int]$idx=if($preFade -and $i -ge 5){4}else{$i}
        [decimal]$gross=if($i -eq 0 -and $correctP1){$p1.Gross}else{$case.Gross[$idx]}
        [decimal]$sgaRatio=if($i -eq 0 -and $correctP1){$p1.SGA}else{$case.SGA[$idx]}
        [decimal]$fsMargin=if($i -eq 0 -and $correctP1){$p1.FSMargin}else{$case.FSMargin[$idx]}
        [decimal]$interest=$priorDebt*$debtRate[$i]
        [decimal]$preInterest=$homeRevenue*($gross+$interestReclass)+$other*$otherGrossMargin+$fs*$fsMargin-$homeRevenue*$sgaRatio
        [decimal]$pretax=$preInterest-$interest
        [decimal]$tax=$pretax*$case.Tax[$idx]
        [decimal]$ni=$pretax-$tax
        [decimal]$da=if($i -eq 0 -and $correctP1){$p1.DA}else{$revenue*$case.DA[$idx]}
        [decimal]$capex=if($i -eq 0 -and $correctP1){$p1.Capex}else{$revenue*$case.Capex[$idx]}
        [decimal]$endingIC=$revenue*$case.IC[$idx]
        [decimal]$endingMortgage=$fs*$mortgageToFS
        [decimal]$otherInv=$endingMortgage-$priorMortgage
        [decimal]$netInv=$endingIC-$priorIC
        [decimal]$wc=$netInv-($capex-$da)-$otherInv
        [decimal]$borrowing=$L*$netInv
        [decimal]$endingDebt=MaxD 0 ($priorDebt+$borrowing)
        $borrowing=$endingDebt-$priorDebt
        [decimal]$owner=$ni+$da-$capex-$wc-$otherInv+$borrowing
        [decimal]$nopat=$preInterest*(1-$case.Tax[$idx])
        $rows += [pscustomobject]@{P=$i+1;End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Units=$units;Home=$homeRevenue;Other=$other;FS=$fs;Revenue=$revenue;Gross=$gross;SGA=$sgaRatio;FSMargin=$fsMargin;Pretax=$pretax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;OtherInv=$otherInv;Borrowing=$borrowing;Owner=$owner;IC=$endingIC;Debt=$endingDebt;Common=$endingIC-$endingDebt;NOPAT=$nopat;NetInv=$netInv}
        $pv += $owner*$dfs[$i]
        $priorIC=$endingIC;$priorDebt=$endingDebt;$priorMortgage=$endingMortgage
    }
    $last=$rows[9];[decimal]$g=$case.G;[int]$tidx=if($preFade){4}else{9}
    [decimal]$tHome=$last.Home*(1+$g);[decimal]$tOther=$last.Other*(1+$g);[decimal]$tFS=$last.FS*(1+$g);[decimal]$tRevenue=$tHome+$tOther+$tFS
    [decimal]$tInterest=$last.Debt*$debtRate[9]
    [decimal]$tPreInterest=$tHome*($case.Gross[$tidx]+$interestReclass)+$tOther*$otherGrossMargin+$tFS*$case.FSMargin[$tidx]-$tHome*$case.SGA[$tidx]
    [decimal]$tPretax=$tPreInterest-$tInterest;[decimal]$tNI=$tPretax*(1-$case.Tax[$tidx]);[decimal]$tNOPAT=$tPreInterest*(1-$case.Tax[$tidx])
    [decimal]$tDA=$tRevenue*$case.DA[$tidx];[decimal]$tCapex=$tRevenue*$case.Capex[$tidx]
    [decimal]$tIC=$last.IC*(1+$g);[decimal]$tNetInv=$tIC-$last.IC
    [decimal]$tMortgage=($last.FS*$mortgageToFS)*(1+$g);[decimal]$tOtherInv=$tMortgage-($last.FS*$mortgageToFS)
    [decimal]$tWC=$tNetInv-($tCapex-$tDA)-$tOtherInv;[decimal]$tBorrow=$L*$tNetInv
    [decimal]$tOwner=$tNI+$tDA-$tCapex-$tWC-$tOtherInv+$tBorrow
    [decimal]$tv=$tOwner/($r-$g);[decimal]$pvTV=$tv*$dfs[9]
    [decimal]$equity=$pv+$pvTV+$excessCash;[decimal]$perShare=MaxD 0 ($equity/$shares)
    [decimal]$reinvRate=$tNetInv/$tNOPAT;[decimal]$ronic=$g/$reinvRate;[decimal]$bsRonic=($tNOPAT-$last.NOPAT)/$tNetInv
    [pscustomobject]@{Rows=$rows;PVExplicit=$pv;PVTerminal=$pvTV;Equity=$equity;PerShare=$perShare;TerminalRevenue=$tRevenue;TerminalNI=$tNI;TerminalDA=$tDA;TerminalCapex=$tCapex;TerminalWC=$tWC;TerminalOtherInv=$tOtherInv;TerminalBorrow=$tBorrow;TerminalOwner=$tOwner;TerminalNOPAT=$tNOPAT;TerminalNetInv=$tNetInv;RONIC=$ronic;BSRONIC=$bsRonic;P1=$p1}
}

$expected=@{O1=D '115.25';O2=D '92.59';O3=D '78.73';O4=D '47.73'}
$results=[ordered]@{}
[decimal]$weightedModeled=0;[decimal]$weightedCorrected=0
Write-Output "`nOutcome recomputation"
Write-Output 'ID | modeled report | independently recomputed | corrected P1 | effect | original P1 rev | corrected P1 rev | corrected FY27 rev | pre-fade test'
foreach($id in $cases.Keys){
    $m=Build $cases[$id] $false $false
    $c=Build $cases[$id] $true $false
    $pf=Build $cases[$id] $false $true
    $cpf=Build $cases[$id] $true $true
    $results[$id]=[pscustomobject]@{Modeled=$m;Corrected=$c;PreFade=$pf;CorrectedPreFade=$cpf}
    $weightedModeled += $cases[$id].Prob*$m.PerShare
    $weightedCorrected += $cases[$id].Prob*$c.PerShare
    if([math]::Abs([double]($m.PerShare-$expected[$id])) -gt 0.01){throw "$id independent recomputation differs from reported value"}
    Write-Output ("{0} | {1:N2} | {2:N2} | {3:N2} | {4:+0.00;-0.00;0.00} | {5:N3} | {6:N3} | {7:N3} | {8:N2}" -f $id,$expected[$id],$m.PerShare,$c.PerShare,($c.PerShare-$m.PerShare),$m.Rows[0].Revenue,$c.Rows[0].Revenue,$c.P1.FY27Revenue,$pf.PerShare)
}

# O5 independent reproduction.
[decimal]$inventory=D '14090.509';[decimal]$operatingLiabilities=(D '747.157')+(D '515.886')+(D '469.179')+(D '1464.582')
[decimal]$grossRecovery=$inventory*(D '0.50')+(D '1000')+(D '38.125')+$openingNetMortgage+(D '141.741')*(D '0.50')+(D '2303.038')*(D '0.25')
[decimal]$commonRecovery=MaxD 0 ($grossRecovery-$operatingLiabilities-$openingDebt-(D '1500'))
[decimal]$f1=1+$r;[decimal]$f2=$f1*(1+$r)
[decimal]$o5Equity=(D '-1500')/$f1+$commonRecovery/$f2+$excessCash
[decimal]$o5=MaxD 0 ($o5Equity/$shares)
$weightedModeled+=(D '0.01')*$o5;$weightedCorrected+=(D '0.01')*$o5
Write-Output ("O5 modeled report 4.84; independently recomputed={0:N2}; correction=none" -f $o5)
Write-Output ("Weighted modeled={0:N2}; weighted corrected={1:N2}; effect={2:+0.00;-0.00;0.00}" -f $weightedModeled,$weightedCorrected,($weightedCorrected-$weightedModeled))

Write-Output "`nCorrected P1 comparison"
Write-Output 'ID | Revenue | Gross margin | SG&A | Capex | D&A | owner cash | ending IC'
foreach($id in $cases.Keys){$x=$results[$id].Corrected.Rows[0];Write-Output ("{0} | {1:N3} | {2:P3} | {3:P3} | {4:N3} | {5:N3} | {6:N3} | {7:N3}" -f $id,$x.Revenue,$x.Gross,$x.SGA,$x.Capex,$x.DA,$x.Owner,$x.IC)}

# Mechanical checks for the corrected schedules.
[decimal]$tol=D '0.000001'
foreach($id in $cases.Keys){
    [decimal]$priorIC=$openingIC;[decimal]$priorDebt=$openingDebt
    foreach($x in $results[$id].Corrected.Rows){
        [decimal]$bridge=$x.NI+$x.DA-$x.Capex-$x.WC-$x.OtherInv+$x.Borrowing
        if([math]::Abs([double]($bridge-$x.Owner)) -gt [double]$tol){throw "$id P$($x.P) owner bridge failed"}
        if([math]::Abs([double](($priorIC+$x.NetInv)-$x.IC)) -gt [double]$tol){throw "$id P$($x.P) IC roll failed"}
        if([math]::Abs([double](($priorDebt+$x.Borrowing)-$x.Debt)) -gt [double]$tol){throw "$id P$($x.P) debt roll failed"}
        if([math]::Abs([double](($x.IC-$x.Debt)-$x.Common)) -gt [double]$tol){throw "$id P$($x.P) balance failed"}
        $priorIC=$x.IC;$priorDebt=$x.Debt
    }
}
Write-Output 'Corrected owner-cash bridges, invested-capital rolls, debt rolls, and balance-sheet identities: PASS'

Write-Output "`nCorrected pre-fade sensitivity"
foreach($id in $cases.Keys){Write-Output ("{0} | {1:N2}" -f $id,$results[$id].CorrectedPreFade.PerShare)}

Write-Output "`nCorrected full schedules"
foreach($id in $cases.Keys){
    Write-Output $id
    Write-Output 'P | End | Revenue | NI | D&A | Capex | WC | OtherInv | Borrowing | OwnerCash | IC | Debt'
    foreach($x in $results[$id].Corrected.Rows){
        Write-Output ("{0} | {1} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} | {10:N3} | {11:N3}" -f $x.P,$x.End,$x.Revenue,$x.NI,$x.DA,$x.Capex,$x.WC,$x.OtherInv,$x.Borrowing,$x.Owner,$x.IC,$x.Debt)
    }
    $c=$results[$id].Corrected
    Write-Output ("PV explicit={0:N3}; PV terminal={1:N3}; equity={2:N3}; per share={3:N8}" -f $c.PVExplicit,$c.PVTerminal,$c.Equity,$c.PerShare)
    Write-Output ("Terminal revenue={0:N3}; NI={1:N3}; D&A={2:N3}; capex={3:N3}; WC={4:N3}; other inv={5:N3}; borrowing={6:N3}; owner cash={7:N3}; net investment={8:N3}; g/reinvestment={9:P4}; balance-sheet RONIC={10:P4}" -f $c.TerminalRevenue,$c.TerminalNI,$c.TerminalDA,$c.TerminalCapex,$c.TerminalWC,$c.TerminalOtherInv,$c.TerminalBorrow,$c.TerminalOwner,$c.TerminalNetInv,$c.RONIC,$c.BSRONIC)
}
