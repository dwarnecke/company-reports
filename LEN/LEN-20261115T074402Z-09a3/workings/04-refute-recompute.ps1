$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Lennar (LEN) refute-stage independent recomputation.
# Currency is USD millions except per-share values and ASP (USD).

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function DS([string]$x) { [decimal[]]($x.Split(',') | ForEach-Object { D $_.Trim() }) }
function SumD([decimal[]]$x) { [decimal]$s=D '0'; foreach($v in $x){$s += $v}; $s }
function DF([decimal]$rate,[int]$t) { [decimal]$f=D '1'; for($i=1;$i -le $t;$i++){$f *= (D '1')+$rate}; (D '1')/$f }
function AbsD([decimal]$x) { if($x -lt 0){-$x}else{$x} }

[decimal]$self = ((D '100') + (D '50') - (D '25')) / (D '5')
if ($self -ne (D '25')) { throw 'Decimal arithmetic self-test failed' }
Write-Output "SELF TEST: (100+50-25)/5=$self [PASS]"

# Rate, equity, and operating-capital inputs from the model-stage source register.
[decimal]$treasury = D '0.0515'
[decimal]$erp = D '0.0441'
[decimal]$r = $treasury + $erp
[decimal]$g = D '0.03'
[decimal]$shares = D '237.900239'
[decimal]$excess = (D '426.451') + (D '533.533')
[decimal]$debt0 = D '4297.251'
[decimal]$ic0 = $debt0 + (D '21558.959') - $excess
[decimal]$L = $debt0 / $ic0
[decimal]$taxRate = D '0.25'
[decimal]$nciRev = D '0.0003'
[decimal[]]$interestRates = DS '0.053,0.055,0.056,0.055,0.055,0.055,0.055,0.055,0.055,0.055'
Write-Output ("RATE CHECK: {0:P6}+{1:P6}={2:P6}; L={3:P8}; probability target=1" -f $treasury,$erp,$r,$L)

# TTM baseline directly from FY2025, 9M2026 and 9M2025 filed statement inputs.
$ttm = [ordered]@{
    Revenue = DS '34186.934,22605.467,24819.325'
    NetIncome = DS '2078.179,818.031,1587.942'
    DandA = DS '134.310,104.610,99.326'
    Capex = DS '188.629,40.829,103.424'
}
$wcRaw = DS '2386.910,2282.956,3521.155'
$warehouse = DS '-140.648,-205.861,-67.111'
$landBankFunding = DS '-564.055,-238.335,-479.167'
$financialBorrowing = DS '1852.140,216.147,1291.341' # excludes warehouse matched funding
$other = DS '-27.823,-94.761,-32.583'

Write-Output "`nTTM RECOMPUTATION"
Write-Output 'Line | FY2025 | 9M2026 | 9M2025 | TTM'
foreach($k in $ttm.Keys){
    [decimal[]]$a=$ttm[$k]; [decimal]$ttmResult=$a[0]+$a[1]-$a[2]
    Write-Output ("$k | {0:N3} | {1:N3} | {2:N3} | {3:N3}" -f $a[0],$a[1],$a[2],$ttmResult)
}
[decimal]$wcRawTtm=$wcRaw[0]+$wcRaw[1]-$wcRaw[2]
[decimal]$warehouseTtm=$warehouse[0]+$warehouse[1]-$warehouse[2]
[decimal]$landBankTtm=$landBankFunding[0]+$landBankFunding[1]-$landBankFunding[2]
[decimal]$wcNetTtm=$wcRawTtm-$warehouseTtm-$landBankTtm
[decimal]$financialBorrowTtm=$financialBorrowing[0]+$financialBorrowing[1]-$financialBorrowing[2]
[decimal]$otherTtm=$other[0]+$other[1]-$other[2]
[decimal]$niTtm=$ttm.NetIncome[0]+$ttm.NetIncome[1]-$ttm.NetIncome[2]
[decimal]$daTtm=$ttm.DandA[0]+$ttm.DandA[1]-$ttm.DandA[2]
[decimal]$capexTtm=$ttm.Capex[0]+$ttm.Capex[1]-$ttm.Capex[2]
[decimal]$ocfCorrected=$niTtm+$daTtm-$capexTtm-$wcNetTtm-$otherTtm+$financialBorrowTtm
[decimal]$ocfReportedModel=D '760.666'
Write-Output ("Reported operating WC investment={0:N3}; warehouse funding change={1:N3}; land-bank funding change={2:N3}; policy WC investment={3:N3}" -f $wcRawTtm,$warehouseTtm,$landBankTtm,$wcNetTtm)
Write-Output ("Policy financial net borrowing={0:N3}; other reinvestment={1:N3}; corrected owner cash={2:N3}; prior owner cash={3:N3}; correction={4:N3}" -f $financialBorrowTtm,$otherTtm,$ocfCorrected,$ocfReportedModel,($ocfCorrected-$ocfReportedModel))
Write-Output 'Period | Policy WC | Financial net borrowing | Corrected owner cash'
for($i=0;$i -lt 3;$i++){
    [decimal]$periodWc=$wcRaw[$i]-$warehouse[$i]-$landBankFunding[$i]
    [decimal]$periodOcf=$ttm.NetIncome[$i]+$ttm.DandA[$i]-$ttm.Capex[$i]-$periodWc-$other[$i]+$financialBorrowing[$i]
    Write-Output ("{0} | {1:N3} | {2:N3} | {3:N3}" -f @('FY2025','9M2026','9M2025')[$i],$periodWc,$financialBorrowing[$i],$periodOcf)
}

# Correct the five-year WC history for asset-specific warehouse and land-bank funding.
$hist = @(
    [pscustomobject]@{FY=2021;Revenue=D '27130.676';Raw=D '1650.902';Warehouse=D '262.107';LandBank=D '343.602'},
    [pscustomobject]@{FY=2022;Revenue=D '33671.010';Raw=D '2321.356';Warehouse=D '409.067';LandBank=D '484.842'},
    [pscustomobject]@{FY=2023;Revenue=D '34233.366';Raw=D '-571.536';Warehouse=D '28.712';LandBank=D '-381.469'},
    [pscustomobject]@{FY=2024;Revenue=D '35441.452';Raw=D '1997.379';Warehouse=D '-232.848';LandBank=D '-13.809'},
    [pscustomobject]@{FY=2025;Revenue=D '34186.934';Raw=D '2386.910';Warehouse=D '-140.648';LandBank=D '-564.055'}
)
Write-Output "`nCORRECTED WORKING-CAPITAL HISTORY"
Write-Output 'FY | Raw WC | Warehouse change | Land-bank change | Policy WC | Policy WC/revenue'
foreach($h in $hist){
    [decimal]$policy=$h.Raw-$h.Warehouse-$h.LandBank
    Write-Output ("{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:P4}" -f $h.FY,$h.Raw,$h.Warehouse,$h.LandBank,$policy,($policy/$h.Revenue))
}
Write-Output ("TTM policy WC/revenue={0:P4}" -f ($wcNetTtm/($ttm.Revenue[0]+$ttm.Revenue[1]-$ttm.Revenue[2])))

function Case([string]$id,[decimal]$p,[string]$del,[string]$asp,[string]$fs,[string]$mf,[string]$otherRev,[string]$margin,[string]$da,[string]$capex,[string]$wc,[string]$otherInv){
    [pscustomobject]@{Id=$id;P=$p;Del=DS $del;Asp=DS $asp;FS=DS $fs;MF=DS $mf;OtherRev=DS $otherRev;Margin=DS $margin;DA=DS $da;Capex=DS $capex;WC=DS $wc;OtherInv=DS $otherInv}
}
$cases=@(
    (Case 'O1' (D '0.27') '83000,87000,91000,95000,98000,100000,101500,103000,104000,104500' '378000,387450,397136.25,407064.65625,417241.27265625,427672.30447265625,438364.11208447265625,449323.21488658447265625,460556.29525874908447265625,472070.20264021781158447265625' '11500,11800,12100,12400,12700,12950,13200,13450,13700,13950' '200,206,212.18,218.5454,225.101762,231.85481486,238.8104593058,245.974773084974,253.35401627752322,260.9546367658489166' '100,103,106.09,109.2727,112.550881,115.92740743,119.4052296529,122.987386542487,126.67700813876161,130.4773183829244583' '0.080,0.095,0.110,0.120,0.127,0.130,0.130,0.129,0.127,0.1265' '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' '0.040,0.030,0.020,0.015,0.012,0.012,0.012,0.012,0.012,0.012' '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'),
    (Case 'O2' (D '0.50') '80000,80000,81000,81000,82000,82000,83000,83000,84000,84200' '370000,379250,388731.25,398449.53125,408410.76953125,418621.03876953125,429086.56473876953125,439813.72885723876953125,450809.07207866973876953125,462079.29888063648223876953125' '11500,11600,11700,11800,11900,12000,12100,12200,12300,12400' '180,185.4,190.962,196.69086,202.5915858,208.669333374,214.92941337522,221.3772957764766,228.018614649770898,234.85917308926402494' '100,103,106.09,109.2727,112.550881,115.92740743,119.4052296529,122.987386542487,126.67700813876161,130.4773183829244583' '0.060,0.070,0.078,0.082,0.084,0.085,0.085,0.084,0.083,0.082' '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' '0.050,0.040,0.035,0.030,0.027,0.025,0.025,0.025,0.025,0.025' '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'),
    (Case 'O3' (D '0.21') '68000,64000,62000,62000,63000,64000,65000,66000,67000,68000' '350000,355250,360578.75,365987.43125,373307.179875,380773.3234725,388388.78994195,396156.565740789,404079.69705560478,412161.2909967168756' '10500,10300,10100,10000,10000,10100,10200,10300,10400,10500' '150,145,140,140,142,145,148,152,156,160' '80,75,70,70,72,74,76,78,80,82' '0.025,0.010,-0.005,0.000,0.008,0.015,0.022,0.027,0.030,0.032' '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' '0.070,0.070,0.065,0.055,0.050,0.045,0.042,0.040,0.040,0.040' '0.005,0.005,0.005,0.004,0.004,0.003,0.003,0.002,0.002,0.002')
)

function Recompute($c,[decimal[]]$wcOverride=$null){
    [decimal]$openingDebt=$debt0; [decimal]$openingIC=$ic0; [decimal]$pv=D '0'
    $rows=@()
    for($i=0;$i -lt 10;$i++){
        [decimal]$rev=$c.Del[$i]*$c.Asp[$i]/(D '1000000')+$c.Del[$i]*$c.FS[$i]/(D '1000000')+$c.MF[$i]+$c.OtherRev[$i]
        [decimal]$ebit=$rev*$c.Margin[$i]; [decimal]$interest=$openingDebt*$interestRates[$i]; [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'}; [decimal]$nci=if($pretax -gt 0){$rev*$nciRev}else{D '0'}
        [decimal]$ni=$pretax-$tax-$nci; [decimal]$da=$rev*$c.DA[$i]; [decimal]$capex=$rev*$c.Capex[$i]
        [decimal]$wcr=if($null -ne $wcOverride){$wcOverride[$i]}else{$c.WC[$i]}; [decimal]$wc=$rev*$wcr; [decimal]$otherInv=$rev*$c.OtherInv[$i]
        [decimal]$netInv=$capex-$da+$wc+$otherInv; [decimal]$borrow=$L*$netInv; [decimal]$owner=$ni+$da-$capex-$wc-$otherInv+$borrow
        [decimal]$df=DF $r ($i+1); $pv += $owner*$df
        [decimal]$endIC=$openingIC+$netInv; [decimal]$endDebt=$openingDebt+$borrow
        $rows += [pscustomobject]@{T=$i+1;Rev=$rev;EBIT=$ebit;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$otherInv;NetInv=$netInv;Borrow=$borrow;Owner=$owner;OpenIC=$openingIC;EndIC=$endIC;OpenDebt=$openingDebt;EndDebt=$endDebt;DF=$df;PV=$owner*$df;ICRoll=$endIC-$openingIC-$netInv;DebtRoll=$endDebt-$openingDebt-$borrow;LeverageResidual=$endDebt-$L*$endIC}
        $openingDebt=$endDebt; $openingIC=$endIC
    }
    $last=$rows[-1]; [decimal]$tr=$last.Rev*((D '1')+$g); [decimal]$tebit=$tr*$c.Margin[9]; [decimal]$tinterest=$last.EndDebt*$interestRates[9]
    [decimal]$tpretax=$tebit-$tinterest; [decimal]$ttax=if($tpretax -gt 0){$tpretax*$taxRate}else{D '0'}; [decimal]$tnci=if($tpretax -gt 0){$tr*$nciRev}else{D '0'}
    [decimal]$tni=$tpretax-$ttax-$tnci; [decimal]$tda=$tr*$c.DA[9]; [decimal]$tcapex=$tr*$c.Capex[9]
    [decimal]$twcr=if($null -ne $wcOverride){$wcOverride[9]}else{$c.WC[9]}; [decimal]$twc=$tr*$twcr; [decimal]$tother=$tr*$c.OtherInv[9]
    [decimal]$tNetInv=$tcapex-$tda+$twc+$tother; [decimal]$tBorrow=$L*$tNetInv; [decimal]$tOwner=$tni+$tda-$tcapex-$twc-$tother+$tBorrow
    [decimal]$tv=$tOwner/($r-$g); [decimal]$unfloored=$pv+$tv*(DF $r 10)+$excess; [decimal]$equity=if($unfloored -gt 0){$unfloored}else{D '0'}
    [decimal]$nopat=$tebit*((D '1')-$taxRate); [decimal]$reinv=$tNetInv/$nopat; [decimal]$ronic=$g/$reinv
    [pscustomobject]@{Id=$c.Id;P=$c.P;Rows=$rows;PV=$pv;TR=$tr;TEBIT=$tebit;TNI=$tni;TNetInv=$tNetInv;TOwner=$tOwner;TV=$tv;Unfloored=$unfloored;Value=$equity/$shares;RONIC=$ronic;Reinv=$reinv}
}

$modeled=[ordered]@{O1=D '178.74';O2=D '59.18';O3=D '0';O4=D '0'}
$results=@(); foreach($c in $cases){$results += Recompute $c}

# O4 independently recomputed from stated two-year distress drivers.
[decimal]$o4Debt=$debt0; [decimal]$o4pv=D '0'
$o4=@(
    [pscustomobject]@{T=1;Del=D '55000';ASP=D '330000';FS=D '9000';MF=D '100';OtherRev=D '50';Margin=D '-0.05';DA=D '0.004';Capex=D '0.0025';WC=D '-0.02';Other=D '0.05';Borrow=D '-0.03'},
    [pscustomobject]@{T=2;Del=D '35000';ASP=D '300000';FS=D '7000';MF=D '50';OtherRev=D '25';Margin=D '-0.12';DA=D '0.004';Capex=D '0.001';WC=D '-0.08';Other=D '0.04';Borrow=D '-0.05'}
)
foreach($x in $o4){
    [decimal]$rev=$x.Del*$x.ASP/(D '1000000')+$x.Del*$x.FS/(D '1000000')+$x.MF+$x.OtherRev; [decimal]$ebit=$rev*$x.Margin
    [decimal]$ni=$ebit-$o4Debt*$interestRates[$x.T-1]; [decimal]$owner=$ni+$rev*$x.DA-$rev*$x.Capex-$rev*$x.WC-$rev*$x.Other+$rev*$x.Borrow
    $o4pv += $owner*(DF $r $x.T); $o4Debt += $rev*$x.Borrow
}
[decimal]$o4unfloored=$excess+$o4pv; [decimal]$o4value=if($o4unfloored -gt 0){$o4unfloored/$shares}else{D '0'}

[decimal]$probSum=($cases | ForEach-Object {$_.P} | Measure-Object -Sum).Sum + (D '0.02')
[decimal]$weighted=D '0'
Write-Output "`nINDEPENDENT DCF RECOMPUTATION"
Write-Output 'Outcome | Modeled value | Recomputed value | Unfloored equity | RONIC | Max BS residual'
foreach($scenarioResult in $results){
    [decimal]$maxResidual=($scenarioResult.Rows | ForEach-Object {(AbsD $_.ICRoll)+(AbsD $_.DebtRoll)+(AbsD $_.LeverageResidual)} | Measure-Object -Maximum).Maximum
    Write-Output ("{0} | {1:N2} | {2:N8} | {3:N6} | {4:P6} | {5:N12}" -f $scenarioResult.Id,$modeled[$scenarioResult.Id],$scenarioResult.Value,$scenarioResult.Unfloored,$scenarioResult.RONIC,$maxResidual)
    $weighted += $scenarioResult.P*$scenarioResult.Value
}
Write-Output ("O4 | {0:N2} | {1:N8} | {2:N6} | n/a | n/a" -f $modeled.O4,$o4value,$o4unfloored)
$weighted += (D '0.02')*$o4value
Write-Output ("Probability sum={0:N12}; recomputed weighted value={1:N8}" -f $probSum,$weighted)

# Hold period-5 growth and ratios through years 6-10, independently from the driver schedules.
function HoldPreFade($c){
    $base=Recompute $c; [decimal]$growth=$base.Rows[4].Rev/$base.Rows[3].Rev-(D '1'); [decimal]$rev=D '0'; [decimal]$debt=$debt0; [decimal]$pv=D '0'
    for($i=0;$i -lt 10;$i++){
        if($i -lt 5){$rev=$base.Rows[$i].Rev; [decimal]$margin=$c.Margin[$i];[decimal]$daR=$c.DA[$i];[decimal]$capR=$c.Capex[$i];[decimal]$wcR=$c.WC[$i];[decimal]$oR=$c.OtherInv[$i]}
        else{$rev*=((D '1')+$growth);$margin=$c.Margin[4];$daR=$c.DA[4];$capR=$c.Capex[4];$wcR=$c.WC[4];$oR=$c.OtherInv[4]}
        [decimal]$pretax=$rev*$margin-$debt*$interestRates[$i]; [decimal]$ni=$pretax-($(if($pretax -gt 0){$pretax*$taxRate}else{D '0'}))-($(if($pretax -gt 0){$rev*$nciRev}else{D '0'}))
        [decimal]$netInv=$rev*($capR-$daR+$wcR+$oR); [decimal]$borrow=$L*$netInv; [decimal]$owner=$ni-$netInv+$borrow; $pv += $owner*(DF $r ($i+1)); $debt += $borrow
    }
    [decimal]$tr=$rev*((D '1')+$g); [decimal]$pretaxT=$tr*$c.Margin[4]-$debt*$interestRates[9]; [decimal]$niT=$pretaxT-$pretaxT*$taxRate-$tr*$nciRev
    [decimal]$netInvT=$tr*($c.Capex[4]-$c.DA[4]+$c.WC[4]+$c.OtherInv[4]); [decimal]$ownerT=$niT-$netInvT+$L*$netInvT
    [decimal]$unfloored=$pv+($ownerT/($r-$g))*(DF $r 10)+$excess; if($unfloored -gt 0){$unfloored/$shares}else{D '0'}
}
Write-Output "`nPRE-FADE HOLD CHECK"
foreach($c in $cases){Write-Output ("{0}: {1:N8}/share" -f $c.Id,(HoldPreFade $c))}

# O1 terminal-return challenge. First hold explicit cash flows and cap only terminal RONIC at r.
$o1=$results | Where-Object Id -eq 'O1'; [decimal]$requiredTNetInv=($o1.TEBIT*((D '1')-$taxRate))*$g/$r
[decimal]$tOwnerCapped=$o1.TNI-$requiredTNetInv+$L*$requiredTNetInv
[decimal]$o1TermCapValue=($o1.PV+($tOwnerCapped/($r-$g))*(DF $r 10)+$excess)/$shares

# Second test fades WC from 1.2% after period 5 to the ratio required for terminal RONIC=r.
$o1case=$cases | Where-Object Id -eq 'O1'; [decimal]$requiredNetInvRatio=($o1case.Margin[9]*((D '1')-$taxRate))*$g/$r
[decimal]$requiredWcRatio=$requiredNetInvRatio-$o1case.Capex[9]+$o1case.DA[9]-$o1case.OtherInv[9]
[decimal[]]$wcFade=@(); for($i=0;$i -lt 5;$i++){$wcFade += $o1case.WC[$i]}; [decimal]$step=($requiredWcRatio-(D '0.012'))/(D '6')
for($j=1;$j -le 5;$j++){$wcFade += (D '0.012')+$step*$j}
$o1Fade=Recompute $o1case $wcFade
Write-Output "`nO1 TERMINAL RETURN TEST"
Write-Output ("Required terminal net investment for RONIC=r: {0:N3}; implied WC ratio={1:P6}" -f $requiredTNetInv,$requiredWcRatio)
Write-Output ("Modeled={0:N8}; terminal-only cap={1:N8}; effect={2:N8}; ten-period WC fade={3:N8}; effect={4:N8}" -f $o1.Value,$o1TermCapValue,($o1TermCapValue-$o1.Value),$o1Fade.Value,($o1Fade.Value-$o1.Value))
Write-Output ("Weighted effects: terminal-only={0:N8}; full fade={1:N8}" -f ((D '0.27')*($o1TermCapValue-$o1.Value)),((D '0.27')*($o1Fade.Value-$o1.Value)))

# Quantified bounds for unresolved classifications.
[decimal]$unverifiedOtherInvestments=D '533.533'; [decimal]$assetEffect=-$unverifiedOtherInvestments/$shares
[decimal]$octInterest=((D '300')*(D '0.057')+(D '300')*(D '0.0595')+(D '40')*(D '0.055'))*((D '1')-$taxRate)*(DF $r 1)/$shares
[decimal]$assetWeighted=((D '0.27')+(D '0.50'))*$assetEffect
[decimal]$octInterestWeighted=((D '0.27')+(D '0.50'))*$octInterest
[decimal]$breakEvenRecovery=-$o4unfloored/(DF $r 2)
[decimal]$bookRecovery20=(D '21558.959')*(D '0.20')
[decimal]$o4At20=($o4unfloored+$bookRecovery20*(DF $r 2))/$shares
Write-Output "`nUNRESOLVED BOUNDS"
Write-Output ("Exclude all Lennar Other carrying value: O1/O2 effect={0:N8}; weighted effect={1:N8}" -f $assetEffect,$assetWeighted)
Write-Output ("One full year after-tax interest on October debt, no offsetting use: O1/O2 effect=-{0:N8}; weighted effect=-{1:N8}" -f $octInterest,$octInterestWeighted)
Write-Output ("O4 break-even event-date common recovery={0:N3}; 20% of current book equity recovery gives O4={1:N8}/share and weighted effect={2:N8}" -f $breakEvenRecovery,$o4At20,((D '0.02')*$o4At20))

# Period-1 reasonableness and component reconstruction.
[decimal]$q3AnnualRevenue=(D '8046.119')*(D '4'); [decimal]$q4FutureHome=(D '22500')*(D '375000')/(D '1000000')*(D '15')/(D '91')
Write-Output "`nPERIOD-1 TEST"
foreach($scenarioResult in $results){$c=$cases|Where-Object Id -eq $scenarioResult.Id;[decimal]$modelRev=$scenarioResult.Rows[0].Rev;[decimal]$modelHome=$c.Del[0]*$c.Asp[0]/(D '1000000');[decimal]$remainingDel=$c.Del[0]-(D '22500')*(D '15')/(D '91');Write-Output ("{0}: revenue={1:N3}, vs Q3 annualized={2:N3} ({3:P4}); home revenue={4:N3}; future Q4 guided component={5:N3}; remaining 351-day deliveries={6:N3}" -f $scenarioResult.Id,$modelRev,$q3AnnualRevenue,($modelRev/$q3AnnualRevenue-(D '1')),$modelHome,$q4FutureHome,$remainingDel)}
[decimal]$q3AdjustedEbit=(D '444.639')+(D '53.335')-(D '39.200'); [decimal]$q3AdjustedMargin=$q3AdjustedEbit/(D '8046.119')
[decimal]$q3DaAnnual=((D '104.610')-(D '68.708'))*(D '4'); [decimal]$q3CapexAnnual=((D '40.829')-(D '48.848'))*(D '4')
foreach($scenarioResult in $results){$first=$scenarioResult.Rows[0];Write-Output ("{0}: EBIT margin={1:P4} vs adjusted Q3={2:P4}; capex={3:N3} vs Q3 annualized={4:N3}; D&A={5:N3} vs Q3 annualized={6:N3}; tax assumption=25.00% vs Q3 26.40%" -f $scenarioResult.Id,($first.EBIT/$first.Rev),$q3AdjustedMargin,$first.Capex,$q3CapexAnnual,$first.DA,$q3DaAnnual)}
