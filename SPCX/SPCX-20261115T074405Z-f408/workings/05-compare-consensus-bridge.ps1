$ErrorActionPreference = 'Stop'

# SPCX compare-stage calculations.
# Units are USD billions except shares, EPS and per-share values.
# All inputs are stated here so the consensus rebase and valuation-method
# diagnostics can be changed and rerun without retyping arithmetic.

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }

# Required known-answer decimal test.
[decimal]$known = D '1'
1..2 | ForEach-Object { $known *= D '1.10' }
if ($known -ne (D '1.21')) { throw "Decimal arithmetic test failed: $known" }

# Refute-stage constants.
[decimal]$baseR = D '0.0956'
[decimal]$morningstarJuneWacc = D '0.093'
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

# Refute-stage paths, restated independently from the published schedules.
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
6,268.0,64.395,65,80,3,3.5
7,278,67.02,64,75,3,3
8,283.0,66.244,62,72,3,3
9,288.5,67.160,61,72,3,3
10,300,70.04,60,78,3,3
'@ | ConvertFrom-Csv
$o3 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,125,14.55,25,65,3,3
2,110.0,10.275,32,45,-2,2
3,100,14.06,32,28,-2,1
4,97.0,20.190,28,20,-1,1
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
3,75.0,-4.400,34,20,-2,1
4,70.0,0.950,30,14,-1,0.5
5,71.0,3.296,26,14,0,0.4
6,74,4.58,23,14.5,0,0.4
7,78.0,5.320,21,15,0,0.4
8,81.0,5.775,19,16,0,0.4
9,85.0,5.508,18,17,0,0.4
10,90,4.80,18,20,0,0.45
'@ | ConvertFrom-Csv
$o6 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,105,-9.15,25,100,2,3
2,80,-12.225,34,40,-3,1
'@ | ConvertFrom-Csv

function Build-Rows([string]$id, $path) {
    [decimal]$debt=$openingDebt; [decimal]$nwc=$openingNwc
    [decimal]$productive=$openingProductive; [decimal]$goodwill=$openingGoodwill
    [decimal]$otherNet=$openingOther; $rows=@()
    foreach($raw in $path) {
        [int]$p=$raw.Period; [decimal]$rev=D $raw.Revenue; [decimal]$ebit=D $raw.EBIT
        [decimal]$da=D $raw.DA; [decimal]$capex=D $raw.Capex
        [decimal]$wc=D $raw.WC; [decimal]$other=D $raw.Other
        [decimal]$interest=$debt*$debtRate; [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'}
        [decimal]$ni=$pretax-$tax; [decimal]$netInv=$capex-$da+$wc+$other
        [decimal]$nb=$L*$netInv; [decimal]$owner=$ni+$da-$capex-$wc-$other+$nb
        $nwc += $wc; $productive += $capex-$da
        if($id -eq 'O5' -and $p -eq 2){$productive -= D '20'; $goodwill -= D '30'}
        $otherNet += $other; [decimal]$ic=$operatingCash+$nwc+$productive+$goodwill+$otherNet
        $debt += $nb
        $rows += [pscustomobject]@{P=$p;Revenue=$rev;EBIT=$ebit;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;NB=$nb;Owner=$owner;Debt=$debt;IC=$ic}
    }
    return ,$rows
}

$rowsById=@{
    O1=(Build-Rows 'O1' $o1)
    O2=(Build-Rows 'O2' $o2)
    O3=(Build-Rows 'O3' $o3)
    O5=(Build-Rows 'O5' $o5)
    O6=(Build-Rows 'O6' $o6)
}

function Value-Operating([string]$id,[decimal]$discountRate,[int]$horizon,[decimal]$excessAssets) {
    $rows=$rowsById[$id]; [decimal]$df=D '1'; [decimal]$explicitPv=D '0'
    foreach($row in $rows | Where-Object {$_.P -le $horizon}) {
        $df *= ((D '1')+$discountRate); $explicitPv += $row.Owner/$df
    }
    $last=$rows[$horizon-1]
    [decimal]$revNext=$last.Revenue*((D '1')+$g)
    [decimal]$ebitNext=$revNext*($last.EBIT/$last.Revenue)
    [decimal]$daNext=$revNext*($last.DA/$last.Revenue)
    [decimal]$capexNext=$revNext*($last.Capex/$last.Revenue)
    [decimal]$wcNext=$revNext*($last.WC/$last.Revenue)
    [decimal]$otherNext=$revNext*($last.Other/$last.Revenue)
    [decimal]$netInvNext=$capexNext-$daNext+$wcNext+$otherNext
    [decimal]$nopatNext=$ebitNext*((D '1')-$taxRate)

    # Refute finding R2: O1 terminal marginal return is capped at the original
    # 9.56% hurdle. Keep this cash-flow correction fixed when changing only the
    # discount-rate convention in the Morningstar diagnostic.
    if($id -eq 'O1'){$netInvNext=$nopatNext*$g/$baseR}
    [decimal]$nbNext=$L*$netInvNext
    [decimal]$baseBeforeInterest=$nopatNext-$netInvNext+$nbNext

    # Refute finding R1: capitalize interest using the debt roll-forward rather
    # than treating all opening debt as growing at g.
    [decimal]$interestPvAtTerminal=$debtRate*((D '1')-$taxRate)*(($last.Debt/$discountRate)+($nbNext/($discountRate*($discountRate-$g))))
    [decimal]$tv=$baseBeforeInterest/($discountRate-$g)-$interestPvAtTerminal
    [decimal]$equity=$explicitPv+$tv/$df+$excessAssets
    if($equity -lt 0){$equity=D '0'}
    [pscustomobject]@{ID=$id;PS=$equity/$shares;ExplicitPV=$explicitPv;TV=$tv;DF=$df}
}

$prob=[ordered]@{O1=D '.15';O2=D '.38';O3=D '.29';O4=D '.06';O5=D '.10';O6=D '.02'}
function Value-O6([decimal]$discountRate,[decimal]$excessAssets) {
    [decimal]$df=D '1'; [decimal]$pv=D '0'
    foreach($row in $rowsById.O6){$df*=((D '1')+$discountRate);$pv+=$row.Owner/$df}
    [decimal]$equity=$pv+$excessAssets
    if($equity -lt 0){return D '0'}else{return $equity/$shares}
}
function Value-Set([decimal]$discountRate,[int]$horizon,[decimal]$excessAssets) {
    $v=@{}
    foreach($id in @('O1','O2','O3','O5')){$v[$id]=(Value-Operating $id $discountRate $horizon $excessAssets).PS}
    $v.O4=$v.O2; $v.O6=Value-O6 $discountRate $excessAssets
    [decimal]$weighted=D '0'; foreach($id in $prob.Keys){$weighted+=$v[$id]*$prob[$id]}
    [pscustomobject]@{Values=$v;Weighted=$weighted}
}

$base=Value-Set $baseR 10 $excess
$rateBridge=Value-Set $morningstarJuneWacc 10 $excess
$horizonBridge=Value-Set $baseR 9 $excess
[decimal]$morningstarCashPerShare=D '7'
[decimal]$modelExcessPerShare=$excess/$shares
[decimal]$cashBridgeEffect=$morningstarCashPerShare-$modelExcessPerShare
[decimal]$morningstarFv=D '70'
[decimal]$morningstarDelta=$morningstarFv-$base.Weighted

# S&P Global consensus carried by Simply Wall St, last updated November 13, 2026.
# Rebase fiscal years to the model's rolling dates using exact calendar-day
# weights and hold the refute-stage 14.114063709bn diluted count constant.
[decimal]$fy26Revenue=D '48.986'; [decimal]$fy27Revenue=D '181.320'; [decimal]$fy28Revenue=D '337.341'
[decimal]$fy26Ni=D '3.740'; [decimal]$fy27Ni=D '54.157'; [decimal]$fy28Ni=D '126.389'
[decimal]$p1Fy26Days=D '46'; [decimal]$p1Fy27Days=D '319'; [decimal]$p1Days=D '365'
[decimal]$p2Fy27Days=D '46'; [decimal]$p2Fy28Days=D '320'; [decimal]$p2Days=D '366'
[decimal]$consP1Rev=($fy26Revenue*$p1Fy26Days+$fy27Revenue*$p1Fy27Days)/$p1Days
[decimal]$consP1Ni=($fy26Ni*$p1Fy26Days+$fy27Ni*$p1Fy27Days)/$p1Days
[decimal]$consP2Rev=($fy27Revenue*$p2Fy27Days+$fy28Revenue*$p2Fy28Days)/$p2Days
[decimal]$consP2Ni=($fy27Ni*$p2Fy27Days+$fy28Ni*$p2Fy28Days)/$p2Days

[decimal]$weightedP1Rev=D '0'; [decimal]$weightedP1Ni=D '0'
[decimal]$weightedP2Rev=D '0'; [decimal]$weightedP2Ni=D '0'
foreach($id in $prob.Keys){
    $sourceId=if($id -eq 'O4'){'O2'}else{$id}
    $rows=$rowsById[$sourceId]
    $weightedP1Rev += $rows[0].Revenue*$prob[$id]; $weightedP1Ni += $rows[0].NI*$prob[$id]
    $weightedP2Rev += $rows[1].Revenue*$prob[$id]; $weightedP2Ni += $rows[1].NI*$prob[$id]
}
$o2p1=$rowsById.O2[0]; $o2p2=$rowsById.O2[1]

# Consensus-minus-O2 net-income gap decomposition. Basis is the latest-quarter
# annualized after-tax interest income that the owner-cash model deliberately
# removes with excess assets. The residual is labelled margin/mix and also
# contains any undisclosed consensus basis differences.
[decimal]$interestIncomeQuarter=D '0.873'
[decimal]$basisEstimate=$interestIncomeQuarter*(D '4')*((D '1')-$taxRate)
[decimal]$gap1=$consP1Ni-$o2p1.NI; [decimal]$o2Margin1=$o2p1.NI/$o2p1.Revenue
[decimal]$scale1=($consP1Rev-$o2p1.Revenue)*$o2Margin1
[decimal]$margin1=$gap1-$basisEstimate-$scale1
[decimal]$gap2=$consP2Ni-$o2p2.NI; [decimal]$o2Margin2=$o2p2.NI/$o2p2.Revenue
[decimal]$scale2=($consP2Rev-$o2p2.Revenue)*$o2Margin2
[decimal]$margin2=$gap2-$basisEstimate-$scale2
if([math]::Abs([double](($basisEstimate+$scale1+$margin1)-$gap1)) -gt 0.000000001){throw 'P1 gap does not add'}
if([math]::Abs([double](($basisEstimate+$scale2+$margin2)-$gap2)) -gt 0.000000001){throw 'P2 gap does not add'}

# The call distinguishes total nameplate capacity from the model's external
# compute driver. A 50% external split of the 13GW aspiration is a diagnostic.
[decimal]$nameplateTarget=D '13'; [decimal]$externalShare=D '.50'
[decimal]$impliedExternal=$nameplateTarget*$externalShare
[decimal]$modelO2ExternalP1=D '2.2'

Write-Output ("DECIMAL TEST: 1.10^2={0:N2}; base r={1:P4}; g={2:P2}; L={3:P4}" -f $known,$baseR,$g,$L)
Write-Output ("BASE: O1={0:N6}; O2={1:N6}; O3={2:N6}; O4={3:N6}; O5={4:N6}; O6={5:N6}; weighted={6:N6}" -f $base.Values.O1,$base.Values.O2,$base.Values.O3,$base.Values.O4,$base.Values.O5,$base.Values.O6,$base.Weighted)
Write-Output ("MORNINGSTAR RATE: 9.30% weighted={0:N6}; one-at-a-time effect={1:N6}" -f $rateBridge.Weighted,($rateBridge.Weighted-$base.Weighted))
Write-Output ("MORNINGSTAR 2035/P9 HORIZON: weighted={0:N6}; one-at-a-time effect={1:N6}" -f $horizonBridge.Weighted,($horizonBridge.Weighted-$base.Weighted))
Write-Output ("MORNINGSTAR CASH: model excess={0:N6}/share; outside add-on=7.00; effect={1:N6}" -f $modelExcessPerShare,$cashBridgeEffect)
Write-Output ("MORNINGSTAR FVE: 70.00 less model={0:N6}; diagnostic gap={1:N6}" -f $base.Weighted,$morningstarDelta)
Write-Output ("CONSENSUS P1 2027-11-15: revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $consP1Rev,$consP1Ni,($consP1Ni/$shares))
Write-Output ("MODEL WEIGHTED P1: revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $weightedP1Rev,$weightedP1Ni,($weightedP1Ni/$shares))
Write-Output ("O2 P1: revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $o2p1.Revenue,$o2p1.NI,($o2p1.NI/$shares))
Write-Output ("CONSENSUS P2 2028-11-15: revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $consP2Rev,$consP2Ni,($consP2Ni/$shares))
Write-Output ("MODEL WEIGHTED P2: revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $weightedP2Rev,$weightedP2Ni,($weightedP2Ni/$shares))
Write-Output ("O2 P2: revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $o2p2.Revenue,$o2p2.NI,($o2p2.NI/$shares))
Write-Output ("GAP P1 consensus-O2: total={0:N6}; basis={1:N6}; scale={2:N6}; residual margin/mix={3:N6}; check={4:N6}" -f $gap1,$basisEstimate,$scale1,$margin1,($basisEstimate+$scale1+$margin1))
Write-Output ("GAP P2 consensus-O2: total={0:N6}; basis={1:N6}; scale={2:N6}; residual margin/mix={3:N6}; check={4:N6}" -f $gap2,$basisEstimate,$scale2,$margin2,($basisEstimate+$scale2+$margin2))
Write-Output ("CAPACITY DIAGNOSTIC: 13GW x 50%={0:N3}GW external vs O2 P1 {1:N3}GW; difference={2:N3}GW ({3:P1})" -f $impliedExternal,$modelO2ExternalP1,($impliedExternal-$modelO2ExternalP1),($impliedExternal/$modelO2ExternalP1-(D '1')))
