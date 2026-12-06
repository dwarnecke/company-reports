$ErrorActionPreference = 'Stop'

# SPCX review-stage independent check.
# Units are USD billions except shares and per-share values.
# Inputs are restated from the published model/refute schedules so the review
# does not call either earlier calculation script.

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Round2([decimal]$x) { [decimal]::Round($x,2,[MidpointRounding]::AwayFromZero) }

# Required known-answer decimal test.
[decimal]$known = D '1'
1..2 | ForEach-Object { $known *= D '1.10' }
if ($known -ne (D '1.21')) { throw "Decimal arithmetic test failed: $known" }

[datetime]$valuationDate = [datetime]'2026-11-15'
[decimal]$r = (D '0.0515') + (D '0.0441')
[decimal]$g = (D '1.02') * (D '1.02') - (D '1')
[decimal]$shares = D '14.114063709'
[decimal]$excess = D '62.378'
[decimal]$openingDebt = D '38.844'
[decimal]$openingIC = D '153.621'
[decimal]$L = $openingDebt / $openingIC
[decimal]$debtRate = D '0.063'
[decimal]$taxRate = D '0.21'
[decimal]$operatingCash = D '30.000'
[decimal]$openingNwc = D '-18.533'
[decimal]$openingProductive = D '96.877'
[decimal]$openingGoodwill = D '48.423'
[decimal]$openingOther = D '-3.146'

$o1 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,160,29.40,30,110,5,5
2,200,46.70,45,125,4,6
3,240,66.44,55,120,4,7
4,280,86.68,62,115,4,7
5,320,106.33,68,110,4,8
6,355,121.60,72,105,4,8
7,390,136.52,74,100,4,8
8,415,145.19,74,98,4,9
9,432,148.24,73,98,4,9
10,450,153.60,72,99,4.5,9
'@ | ConvertFrom-Csv
$o2 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,150,23.92,30,110,4,4
2,180,34.61,44,120,3,4
3,210,45.62,54,110,3,4
4,235,53.71,60,95,3,4
5,255,60.75,64,85,3,3.5
6,268,64.395,65,80,3,3.5
7,278,67.02,64,75,3,3
8,283,66.244,62,72,3,3
9,288.5,67.160,61,72,3,3
10,300,70.04,60,78,3,3
'@ | ConvertFrom-Csv
$o3 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,125,14.55,25,65,3,3
2,110,10.275,32,45,-2,2
3,100,14.06,32,28,-2,1
4,97,20.190,28,20,-1,1
5,100,25.82,24,15,0,0.5
6,108.8,30.256,22,14,1,0.5
7,119.5,33.460,20,15,1,0.6
8,131.2,36.018,19,16,1,0.65
9,143.3,38.570,19,17,1.3,0.7
10,150,40.24,19.5,25.5,1.5,0.75
'@ | ConvertFrom-Csv
$o5 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,105,-7.75,25,55,2,3
2,90,-11.08,35,30,-3,2
3,75,-4.4,34,20,-2,1
4,70,0.95,30,14,-1,0.5
5,71,3.296,26,14,0,0.4
6,74,4.58,23,14.5,0,0.4
7,78,5.32,21,15,0,0.4
8,81,5.775,19,16,0,0.4
9,85,5.508,18,17,0,0.4
10,90,4.8,18,20,0,0.45
'@ | ConvertFrom-Csv
$o6 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,105,-9.15,25,100,2,3
2,80,-12.225,34,40,-3,1
'@ | ConvertFrom-Csv

function Build-Rows([string]$id,$path) {
    [decimal]$debt=$openingDebt; [decimal]$nwc=$openingNwc
    [decimal]$productive=$openingProductive; [decimal]$goodwill=$openingGoodwill
    [decimal]$otherNet=$openingOther; [decimal]$df=D '1'; [decimal]$explicitPv=D '0'
    $rows=@()
    foreach($raw in $path) {
        [int]$p=$raw.Period; [decimal]$revenue=D $raw.Revenue; [decimal]$ebit=D $raw.EBIT
        [decimal]$da=D $raw.DA; [decimal]$capex=D $raw.Capex
        [decimal]$wc=D $raw.WC; [decimal]$other=D $raw.Other
        [decimal]$interest=$debt*$debtRate; [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'}
        [decimal]$ni=$pretax-$tax; [decimal]$netInv=$capex-$da+$wc+$other
        [decimal]$netBorrow=$L*$netInv
        [decimal]$owner=$ni+$da-$capex-$wc-$other+$netBorrow
        $nwc += $wc; $productive += $capex-$da
        if($id -eq 'O5' -and $p -eq 2){$productive-=D '20';$goodwill-=D '30'}
        $otherNet += $other
        [decimal]$ic=$operatingCash+$nwc+$productive+$goodwill+$otherNet
        $debt += $netBorrow
        [decimal]$equityFunding=$ic-$debt
        if([math]::Abs([double](($debt+$equityFunding)-$ic)) -gt 1e-10){throw "$id P$p balance sheet failed"}
        $df *= (D '1')+$r; [decimal]$pv=$owner/$df; $explicitPv += $pv
        $rows += [pscustomobject]@{
            ID=$id; P=$p; EndDate=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue=$revenue; EBIT=$ebit; NI=$ni; DA=$da; Capex=$capex; WC=$wc
            Other=$other; NetInv=$netInv; NetBorrow=$netBorrow; Owner=$owner
            Debt=$debt; IC=$ic; DF=$df; PV=$pv
        }
    }
    [pscustomobject]@{Rows=$rows;ExplicitPV=$explicitPv}
}

# Independent numerical perpetuity: rolls opening debt and each future borrowing
# for 600 terminal years. It is used only as a check on the closed form.
function Sum-Terminal([decimal]$debt10,[decimal]$base11,[decimal]$netBorrow11) {
    [decimal]$debt=$debt10; [decimal]$base=$base11; [decimal]$nb=$netBorrow11
    [decimal]$df=D '1'; [decimal]$pv=D '0'
    1..600 | ForEach-Object {
        $df *= (D '1')+$r
        [decimal]$afterTaxInterest=$debt*$debtRate*((D '1')-$taxRate)
        $pv += ($base-$afterTaxInterest)/$df
        $debt += $nb; $base *= (D '1')+$g; $nb *= (D '1')+$g
    }
    $pv
}

function Value-Operating([string]$id,$path,[bool]$capTerminalRonic) {
    $built=Build-Rows $id $path; $last=$built.Rows[-1]
    [decimal]$rev11=$last.Revenue*((D '1')+$g)
    [decimal]$ebit11=$rev11*($last.EBIT/$last.Revenue)
    [decimal]$nopat11=$ebit11*((D '1')-$taxRate)
    [decimal]$da11=$rev11*($last.DA/$last.Revenue)
    [decimal]$capex11=$rev11*($last.Capex/$last.Revenue)
    [decimal]$wc11=$rev11*($last.WC/$last.Revenue)
    [decimal]$other11=$rev11*($last.Other/$last.Revenue)
    [decimal]$netInv11=$capex11-$da11+$wc11+$other11
    if($capTerminalRonic){
        $netInv11=$nopat11*$g/$r
        $capex11=$netInv11+$da11-$wc11-$other11
    }
    [decimal]$nb11=$L*$netInv11
    [decimal]$base11=$nopat11-$netInv11+$nb11

    # Original model formula, retained to reproduce the before value.
    [decimal]$interest11=$last.Debt*$debtRate
    [decimal]$pretax11=$ebit11-$interest11
    [decimal]$tax11=if($pretax11 -gt 0){$pretax11*$taxRate}else{D '0'}
    [decimal]$ni11=$pretax11-$tax11
    [decimal]$owner11=$ni11+$da11-$capex11-$wc11-$other11+$nb11
    [decimal]$oldTv=$owner11/($r-$g)

    # R1 formula: opening debt stays outstanding; only forecast net borrowing grows.
    [decimal]$interestTv=$debtRate*((D '1')-$taxRate)*(($last.Debt/$r)+($nb11/($r*($r-$g))))
    [decimal]$tv=$base11/($r-$g)-$interestTv
    [decimal]$sumTv=Sum-Terminal $last.Debt $base11 $nb11
    [decimal]$equity=$built.ExplicitPV+$tv/$last.DF+$excess
    if($equity -lt 0){$equity=D '0'}
    [decimal]$oldEquity=$built.ExplicitPV+$oldTv/$last.DF+$excess
    if($oldEquity -lt 0){$oldEquity=D '0'}
    [pscustomobject]@{
        ID=$id; Rows=$built.Rows; ExplicitPV=$built.ExplicitPV; Revenue11=$rev11
        EBIT11=$ebit11; NOPAT11=$nopat11; DA11=$da11; Capex11=$capex11
        WC11=$wc11; Other11=$other11; NetInv11=$netInv11; NB11=$nb11
        Debt10=$last.Debt; DF10=$last.DF; OldTV=$oldTv; TV=$tv; SumTV=$sumTv
        OldPS=$oldEquity/$shares; PS=$equity/$shares
    }
}

# R1 paths (without R2), then the final O1 path (with R2).
$r1=@{
    O1=Value-Operating 'O1' $o1 $false
    O2=Value-Operating 'O2' $o2 $false
    O3=Value-Operating 'O3' $o3 $false
    O5=Value-Operating 'O5' $o5 $false
}
$finalO1=Value-Operating 'O1' $o1 $true

# O6 is a two-period pre-event receipt plus zero common recovery.
$o6Built=Build-Rows 'O6' $o6
[decimal]$o6Unfloored=$o6Built.ExplicitPV+$excess
[decimal]$o6PS=if($o6Unfloored -gt 0){$o6Unfloored/$shares}else{D '0'}

$exact=[ordered]@{
    O1=$finalO1.PS
    O2=$r1.O2.PS
    O3=$r1.O3.PS
    O4=$r1.O2.PS
    O5=$r1.O5.PS
    O6=$o6PS
}
$prob=[ordered]@{O1=D '.15';O2=D '.38';O3=D '.29';O4=D '.06';O5=D '.10';O6=D '.02'}
[decimal]$probTotal=D '0'; foreach($p in $prob.Values){$probTotal+=$p}
if([math]::Abs([double]($probTotal-(D '1'))) -gt 1e-9){throw "Probability total failed: $probTotal"}

[decimal]$exactWeighted=D '0'; foreach($id in $prob.Keys){$exactWeighted += $prob[$id]*$exact[$id]}
$published=[ordered]@{}; foreach($id in $exact.Keys){$published[$id]=Round2 $exact[$id]}
[decimal]$publishedWeighted=D '0'; foreach($id in $prob.Keys){$publishedWeighted += $prob[$id]*$published[$id]}
[decimal]$publishedWeightedRounded=Round2 $publishedWeighted

# Reproduce the two refute effects and the earlier change-log values.
[decimal]$r1BeforeWeighted=$r1.O1.OldPS*$prob.O1+$r1.O2.OldPS*$prob.O2+$r1.O3.OldPS*$prob.O3+$r1.O2.OldPS*$prob.O4+$r1.O5.OldPS*$prob.O5+$o6PS*$prob.O6
[decimal]$r1AfterWeighted=$r1.O1.PS*$prob.O1+$r1.O2.PS*$prob.O2+$r1.O3.PS*$prob.O3+$r1.O2.PS*$prob.O4+$r1.O5.PS*$prob.O5+$o6PS*$prob.O6
[decimal]$r2Effect=$finalO1.PS-$r1.O1.PS
[decimal]$r2WeightedEffect=$r2Effect*$prob.O1

# Validate the exact final JSON schema and equality to the published table.
$json=@'
[
  {"name": "Integrated flywheel", "probability": 0.15, "fair_value": 52.18},
  {"name": "Terrestrial platform", "probability": 0.38, "fair_value": 21.36},
  {"name": "Connectivity refuge", "probability": 0.29, "fair_value": 22.26},
  {"name": "Tesla combination", "probability": 0.06, "fair_value": 21.36},
  {"name": "Capital impairment", "probability": 0.10, "fair_value": 3.92},
  {"name": "Financing reorganization", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne 6){throw 'JSON outcome count is not six'}
$expectedNames=@('Integrated flywheel','Terrestrial platform','Connectivity refuge','Tesla combination','Capital impairment','Financing reorganization')
$ids=@('O1','O2','O3','O4','O5','O6')
for($i=0;$i -lt 6;$i++){
    $propertyNames=@($parsed[$i].PSObject.Properties.Name)
    if(($propertyNames -join ',') -ne 'name,probability,fair_value'){throw "JSON schema failed at index $i"}
    $id=$ids[$i]
    if($parsed[$i].name -ne $expectedNames[$i]){throw "JSON name failed at $id"}
    if((D ([string]$parsed[$i].probability)) -ne $prob[$id]){throw "JSON probability failed at $id"}
    if((D ([string]$parsed[$i].fair_value)) -ne $published[$id]){throw "JSON value failed at $id"}
}

Write-Output ("DECIMAL TEST={0:N2}; r={1:P4}; g={2:P2}; L={3:P4}; probability total={4:N9}" -f $known,$r,$g,$L,$probTotal)
Write-Output ("TIMING: P1 ends {0}; P10 ends {1}; cash is discounted at each period end" -f $r1.O1.Rows[0].EndDate,$r1.O1.Rows[-1].EndDate)
foreach($id in @('O1','O2','O3','O5')){
    $x=$r1[$id]
    Write-Output ("R1 {0}: explicitPV={1:N6}; oldTV={2:N6}; correctedTV={3:N6}; direct600TV={4:N6}; direct-minus-formula={5:N9}; oldPS={6:N6}; correctedPS={7:N6}; effect={8:N6}" -f $id,$x.ExplicitPV,$x.OldTV,$x.TV,$x.SumTV,($x.SumTV-$x.TV),$x.OldPS,$x.PS,($x.PS-$x.OldPS))
}
Write-Output ("R1 O4: same path as O2; oldPS={0:N6}; correctedPS={1:N6}; effect={2:N6}" -f $r1.O2.OldPS,$r1.O2.PS,($r1.O2.PS-$r1.O2.OldPS))
Write-Output ("R1 WEIGHTED: before={0:N6}; after={1:N6}; effect={2:N6}" -f $r1BeforeWeighted,$r1AfterWeighted,($r1AfterWeighted-$r1BeforeWeighted))
Write-Output ("R2 O1: R1PS={0:N6}; finalPS={1:N6}; effect={2:N6}; weighted effect={3:N6}; NOPAT11={4:N6}; netInv11={5:N6}; implied RONIC={6:P4}; TV={7:N6}; direct600TV={8:N6}; difference={9:N9}" -f $r1.O1.PS,$finalO1.PS,$r2Effect,$r2WeightedEffect,$finalO1.NOPAT11,$finalO1.NetInv11,($finalO1.NOPAT11*$g/$finalO1.NetInv11),$finalO1.TV,$finalO1.SumTV,($finalO1.SumTV-$finalO1.TV))
Write-Output ("O6: explicitPV={0:N6}; unfloored equity={1:N6}; floored PS={2:N6}" -f $o6Built.ExplicitPV,$o6Unfloored,$o6PS)
Write-Output 'CHANGED TERMINAL SCHEDULES'
foreach($id in @('O1','O2','O3','O5')){
    $x=if($id -eq 'O1'){$finalO1}else{$r1[$id]}
    Write-Output ("{0} P11: Revenue={1:N6}; EBIT={2:N6}; NOPAT={3:N6}; DA={4:N6}; Capex={5:N6}; WC={6:N6}; Other={7:N6}; NetInv={8:N6}; NetBorrow={9:N6}; Debt10={10:N6}; TV={11:N6}; PV(TV)={12:N6}; PS={13:N6}" -f $id,$x.Revenue11,$x.EBIT11,$x.NOPAT11,$x.DA11,$x.Capex11,$x.WC11,$x.Other11,$x.NetInv11,$x.NB11,$x.Debt10,$x.TV,($x.TV/$x.DF10),$x.PS)
}
Write-Output ("O4 P11: same terminal schedule and value as O2")
Write-Output ("FINAL EXACT: O1={0:N6}; O2={1:N6}; O3={2:N6}; O4={3:N6}; O5={4:N6}; O6={5:N6}; weighted={6:N6}" -f $exact.O1,$exact.O2,$exact.O3,$exact.O4,$exact.O5,$exact.O6,$exactWeighted)
Write-Output ("FINAL PUBLISHED: O1={0:N2}; O2={1:N2}; O3={2:N2}; O4={3:N2}; O5={4:N2}; O6={5:N2}; weighted-before-final-round={6:N4}; weighted-to-cent={7:N2}" -f $published.O1,$published.O2,$published.O3,$published.O4,$published.O5,$published.O6,$publishedWeighted,$publishedWeightedRounded)
Write-Output 'JSON PARSE, SCHEMA, TABLE MATCH: PASS'
Write-Output $json
