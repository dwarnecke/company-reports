# HONA refute-stage independent recomputation
# Valuation date: 2026-11-10. USD millions except ratios/per share.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Re-derived reported baseline, not imported from 03-model-dcf.ps1.
[decimal]$fyRevenue=17404; [decimal]$cyRevenue=13518; [decimal]$pyRevenue=12896
[decimal]$fyCommonNI=2687; [decimal]$cyCommonNI=1606; [decimal]$pyCommonNI=2265
[decimal]$fyDA=412; [decimal]$cyDA=355; [decimal]$pyDA=303
[decimal]$fyCapex=504; [decimal]$cyCapex=428; [decimal]$pyCapex=372
[decimal]$fyWcInvest=-357; [decimal]$cyWcInvest=940; [decimal]$pyWcInvest=644

[decimal]$ttmRevenue=$fyRevenue+$cyRevenue-$pyRevenue
[decimal]$ttmCommonNI=$fyCommonNI+$cyCommonNI-$pyCommonNI
[decimal]$ttmDA=$fyDA+$cyDA-$pyDA
[decimal]$ttmCapex=$fyCapex+$cyCapex-$pyCapex
[decimal]$ttmWcInvest=$fyWcInvest+$cyWcInvest-$pyWcInvest
[decimal]$ttmOwnerSubtotal=$ttmCommonNI+$ttmDA-$ttmCapex-$ttmWcInvest

[decimal]$treasury=0.0498; [decimal]$erp=0.0441; [decimal]$r=$treasury+$erp
[decimal]$shares=317.7; [decimal]$excess=558
[decimal]$assets=23032; [decimal]$debtStart=15856; [decimal]$nonInterestLiabilities=9665
[decimal]$icStart=$assets-$excess-$nonInterestLiabilities
[decimal]$leverage=$debtStart/$icStart
[decimal]$nwcStart=2751; [decimal]$ppeStart=2318; [decimal]$intangStart=2239
[decimal]$goodwill=3035; [decimal]$otherStart=$icStart-$nwcStart-$ppeStart-$intangStart-$goodwill
[decimal]$esStart=7212; [decimal]$epStart=5610; [decimal]$csStart=5204

function Factor([decimal]$rate,[int]$n){ [decimal]$x=1; if($n -gt 0){1..$n|ForEach-Object{$x=$x*(1+$rate)}}; return $x }
if((100*(Factor 0.10 2)) -ne 121){throw 'decimal test failed'}
if($r -ne 0.0939){throw 'rate check failed'}
function Dec([object]$x){return [decimal]$x}
function Pos([decimal]$x){if($x -gt 0){return $x};return [decimal]0}

function CaseConfig(
 [string]$id,[decimal]$p,[decimal]$g,
 [object[]]$eg,[object[]]$pg,[object[]]$cg,
 [object[]]$em,[object[]]$pm,[object[]]$cm,[object[]]$corp,
 [object[]]$da,[object[]]$capex,[object[]]$nwc,[object[]]$other,[object[]]$interest,
 [object[]]$tax,[object[]]$env
){
 [pscustomobject]@{Id=$id;P=$p;G=$g;EG=$eg;PG=$pg;CG=$cg;EM=$em;PM=$pm;CM=$cm;Corp=$corp;DA=$da;Capex=$capex;NWC=$nwc;Other=$other;Interest=$interest;Tax=$tax;Env=$env}
}

$c1=CaseConfig 'O1' 0.30 0.0275 `
 @(0.07,0.08,0.075,0.07,0.065,0.055,0.048,0.042,0.037,0.032) @(0.09,0.10,0.09,0.08,0.07,0.06,0.052,0.046,0.04,0.035) @(0.07,0.09,0.085,0.08,0.075,0.065,0.057,0.05,0.044,0.038) `
 @(0.30,0.31,0.315,0.32,0.32,0.318,0.315,0.312,0.31,0.308) @(0.15,0.175,0.20,0.22,0.23,0.235,0.235,0.235,0.233,0.23) @(0.28,0.285,0.29,0.295,0.30,0.30,0.298,0.295,0.293,0.29) @(0.009,0.0085,0.008,0.0075,0.007,0.007,0.007,0.007,0.007,0.007) `
 @(0.027,0.029,0.03,0.03,0.029,0.028,0.027,0.027,0.027,0.027) @(0.037,0.04,0.038,0.033,0.03,0.03,0.03,0.03,0.03,0.03) @(0.16,0.165,0.16,0.155,0.15,0.145,0.142,0.14,0.14,0.14) @(0.006,0.006,0.005,0.004,0.003,0.002,0.002,0.002,0.002,0.002) @(0.0505,0.052,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535) `
 @(0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19) @(100,100,100,100,100,100,100,100,100,100)

$c2=CaseConfig 'O2' 0.53 0.0225 `
 @(0.05,0.055,0.05,0.045,0.045,0.04,0.037,0.034,0.031,0.029) @(0.06,0.065,0.055,0.05,0.045,0.04,0.037,0.034,0.031,0.029) @(0.04,0.05,0.05,0.045,0.04,0.038,0.035,0.032,0.03,0.028) `
 @(0.295,0.30,0.302,0.303,0.302,0.30,0.298,0.296,0.294,0.292) @(0.14,0.155,0.17,0.18,0.185,0.187,0.186,0.184,0.182,0.18) @(0.275,0.278,0.28,0.282,0.283,0.282,0.28,0.278,0.276,0.274) @(0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009) `
 @(0.027,0.029,0.03,0.03,0.029,0.028,0.027,0.027,0.027,0.027) @(0.038,0.042,0.04,0.037,0.034,0.032,0.03,0.03,0.03,0.03) @(0.165,0.17,0.17,0.168,0.165,0.162,0.16,0.16,0.16,0.16) @(0.008,0.009,0.009,0.008,0.006,0.005,0.004,0.004,0.004,0.004) @(0.0505,0.0525,0.055,0.0575,0.06,0.06,0.06,0.06,0.06,0.06) `
 @(0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19) @(100,110,120,120,120,120,120,120,120,120)

$c3=CaseConfig 'O3' 0.15 0.01 `
 @(0.03,0.01,-0.02,-0.04,-0.03,-0.01,0,0.01,0.015,0.02) @(0.02,0,-0.03,-0.05,-0.04,-0.02,0,0.005,0.01,0.015) @(0.02,0,-0.02,-0.04,-0.03,-0.01,0,0.005,0.01,0.015) `
 @(0.28,0.27,0.25,0.23,0.22,0.22,0.225,0.23,0.235,0.24) @(0.11,0.10,0.08,0.06,0.05,0.05,0.06,0.07,0.08,0.09) @(0.26,0.25,0.23,0.21,0.20,0.20,0.21,0.22,0.23,0.24) @(0.01,0.011,0.012,0.013,0.014,0.015,0.015,0.014,0.013,0.012) `
 @(0.027,0.028,0.029,0.029,0.028,0.027,0.026,0.025,0.025,0.025) @(0.035,0.03,0.025,0.02,0.018,0.018,0.02,0.022,0.024,0.025) @(0.17,0.18,0.19,0.20,0.20,0.19,0.185,0.18,0.18,0.18) @(0.012,0.015,0.02,0.025,0.025,0.02,0.015,0.012,0.01,0.01) @(0.055,0.06,0.065,0.07,0.075,0.08,0.08,0.08,0.08,0.08) `
 @(0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20) @(120,150,200,250,250,225,200,180,160,150)

[decimal[]]$transaction=@(150,50,0,0,0,0,0,0,0,0)
[decimal[]]$trademark=@(225,225,225,225,150,0,0,0,0,0)
[decimal[]]$pension=@(150,150,150,150,150,150,150,150,150,150)

function AuditCase([pscustomobject]$c,[bool]$preFade=$false){
 [decimal]$es=$esStart;[decimal]$ep=$epStart;[decimal]$cs=$csStart
 [decimal]$nwc=$nwcStart;[decimal]$ppe=$ppeStart;[decimal]$intang=$intangStart;[decimal]$otherAssets=$otherStart
 [decimal]$debt=$debtStart;[decimal]$pv=0;[decimal]$df=1;[decimal]$cumInvest=0
 [decimal]$maxBalanceError=0;[decimal]$maxBridgeError=0
 $last=$null
 for($i=0;$i -lt 10;$i++){
   # Correct pre-fade test: only operating ratios freeze at P4; dated costs do not.
   $j=if($preFade -and $i -ge 4){3}else{$i}
   $es=$es*(1+(Dec $c.EG[$i]));$ep=$ep*(1+(Dec $c.PG[$i]));$cs=$cs*(1+(Dec $c.CG[$i]));[decimal]$rev=$es+$ep+$cs
   [decimal]$adj=$es*(Dec $c.EM[$j])+$ep*(Dec $c.PM[$j])+$cs*(Dec $c.CM[$j])-$rev*(Dec $c.Corp[$j])
   [decimal]$sbc=$rev*0.0061;[decimal]$ebit=$adj-$rev*0.005-$sbc-(Dec $c.Env[$i])-$transaction[$i]-$trademark[$i]+$pension[$i]
   [decimal]$interest=$debt*(Dec $c.Interest[$i]);[decimal]$pretax=$ebit-$interest;[decimal]$tax=(Pos $pretax)*(Dec $c.Tax[$i])
   [decimal]$net=$pretax-$tax;[decimal]$nci=(Pos $net)*0.017;[decimal]$common=$net-$nci
   [decimal]$da=$rev*(Dec $c.DA[$j]);[decimal]$cap=$rev*(Dec $c.Capex[$j]);[decimal]$endNwc=$rev*(Dec $c.NWC[$j]);[decimal]$wc=$endNwc-$nwc
   [decimal]$pensionAdjust=$pension[$i]*(1-(Dec $c.Tax[$i]))*(1-0.017)
   [decimal]$otherReinvest=$pensionAdjust+$rev*(Dec $c.Other[$j]);[decimal]$invest=$cap-$da+$wc+$otherReinvest
   [decimal]$borrow=$leverage*$invest;[decimal]$owner=$common+$da-$cap-$wc-$otherReinvest+$borrow
   [decimal]$bridgeError=$owner-($common+$da-$cap-$wc-$otherReinvest+$borrow);if([math]::Abs([double]$bridgeError)-gt $maxBridgeError){$maxBridgeError=[decimal][math]::Abs([double]$bridgeError)}
   $debt=$debt+$borrow;$ppe=$ppe+0.75*$cap-0.60*$da;$intang=$intang+0.25*$cap-0.40*$da;$otherAssets=$otherAssets+$otherReinvest
   [decimal]$ic=$endNwc+$ppe+$intang+$goodwill+$otherAssets;$cumInvest+=$invest
   [decimal]$balanceError=$ic-($icStart+$cumInvest);if([math]::Abs([double]$balanceError)-gt $maxBalanceError){$maxBalanceError=[decimal][math]::Abs([double]$balanceError)}
   $df=$df*(1+$r);$pv+=$owner/$df;$nwc=$endNwc
   $last=[pscustomobject]@{ES=$es;EP=$ep;CS=$cs;Rev=$rev;Debt=$debt;NWC=$endNwc;PPE=$ppe;Intang=$intang;Other=$otherAssets;IC=$ic;NOPAT=$ebit*(1-(Dec $c.Tax[$j]))}
 }
 $j=if($preFade){3}else{9};[decimal]$g=$c.G
 [decimal]$tes=$last.ES*(1+$g);[decimal]$tep=$last.EP*(1+$g);[decimal]$tcs=$last.CS*(1+$g);[decimal]$trev=$tes+$tep+$tcs
 [decimal]$tadj=$tes*(Dec $c.EM[$j])+$tep*(Dec $c.PM[$j])+$tcs*(Dec $c.CM[$j])-$trev*(Dec $c.Corp[$j])
 [decimal]$tebit=$tadj-$trev*0.005-$trev*0.0061-(Dec $c.Env[9])+$pension[9]
 [decimal]$tpretax=$tebit-$last.Debt*(Dec $c.Interest[9]);[decimal]$ttax=(Pos $tpretax)*(Dec $c.Tax[9]);[decimal]$tnet=$tpretax-$ttax;[decimal]$tnci=(Pos $tnet)*0.017;[decimal]$tcommon=$tnet-$tnci
 [decimal]$tda=$trev*(Dec $c.DA[$j]);[decimal]$tcap=$trev*(Dec $c.Capex[$j]);[decimal]$tnwc=$trev*(Dec $c.NWC[$j]);[decimal]$twc=$tnwc-$last.NWC
 [decimal]$tpension=$pension[9]*(1-(Dec $c.Tax[9]))*(1-0.017);[decimal]$tother=$tpension+$trev*(Dec $c.Other[$j]);[decimal]$tinvest=$tcap-$tda+$twc+$tother
 [decimal]$tborrow=$leverage*$tinvest;[decimal]$towner=$tcommon+$tda-$tcap-$twc-$tother+$tborrow
 [decimal]$tv=$towner/($r-$g);[decimal]$equity=$pv+$tv/$df+$excess;[decimal]$value=$equity/$shares
 [pscustomobject]@{Id=$c.Id;Value=$value;PV=$pv;TVPV=$tv/$df;Equity=$equity;MaxBalanceError=$maxBalanceError;MaxBridgeError=$maxBridgeError;TerminalOwner=$towner}
}

$base=@((AuditCase $c1),(AuditCase $c2),(AuditCase $c3))
$fade=@((AuditCase $c1 $true),(AuditCase $c2 $true),(AuditCase $c3 $true))

# Correct O4 special-mechanism valuation: pre-event receipt plus zero common
# recovery. Existing common is not charged creditors' unrefinanced principal.
[decimal]$daysToDividend=24
[decimal]$declaredDividend=0.40
[decimal]$dividendEligibleShares=317.0
[decimal]$dividendTotal=$declaredDividend*$dividendEligibleShares
[decimal]$o4Correct=[decimal]([double]($dividendTotal/$shares)/[math]::Pow([double](1+$r),[double]($daysToDividend/365)))
[decimal]$o4LowRate=[decimal]([double]($dividendTotal/$shares)/[math]::Pow([double](1+$r-0.01),[double]($daysToDividend/365)))
[decimal]$o4HighRate=[decimal]([double]($dividendTotal/$shares)/[math]::Pow([double](1+$r+0.01),[double]($daysToDividend/365)))
[decimal]$o4Modeled=0
[decimal]$priorWeighted=0
foreach($x in $base){$cfg=if($x.Id-eq'O1'){$c1}elseif($x.Id-eq'O2'){$c2}else{$c3};$priorWeighted+=(Dec $cfg.P)*(Dec $x.Value)}
[decimal]$weighted=$priorWeighted+0.02*$o4Correct
[decimal]$probSum=$c1.P+$c2.P+$c3.P+0.02

# Period-1 controls and non-applied excess-cash bound.
[decimal]$guidanceRevenue=18497; [decimal]$runRateRevenue=18576
[decimal]$runRateMargin=0.2392; [decimal]$guidanceCapex=650; [decimal]$runRateDA=488
$p1=@(
 [pscustomobject]@{Id='O1';Revenue=19400.020;Margin=0.23798;Capex=717.801;DA=523.801},
 [pscustomobject]@{Id='O2';Revenue=18931.360;Margin=0.23160;Capex=719.392;DA=511.147},
 [pscustomobject]@{Id='O3';Revenue=18458.640;Margin=0.21155;Capex=646.052;DA=498.383}
)
[decimal]$excessPerShare=-$excess/$shares
[decimal]$excessWeighted=(0.30+0.53+0.15)*$excessPerShare

Write-Output ("CHECK|TTM|Revenue={0}|CommonNI={1}|DA={2}|Capex={3}|WC={4}|OwnerSubtotal={5}" -f $ttmRevenue,$ttmCommonNI,$ttmDA,$ttmCapex,$ttmWcInvest,$ttmOwnerSubtotal)
Write-Output ("CHECK|RATE|Treasury={0}|ERP={1}|r={2}|prob={3}|IC={4}|L={5}" -f $treasury,$erp,$r,$probSum,$icStart,$leverage)
foreach($x in $base){Write-Output ("RECOMPUTE|{0}|value={1:N6}|pv={2:N6}|tvpv={3:N6}|equity={4:N6}|balance_error={5}|bridge_error={6}" -f $x.Id,$x.Value,$x.PV,$x.TVPV,$x.Equity,$x.MaxBalanceError,$x.MaxBridgeError)}
foreach($x in $fade){Write-Output ("PREFADE_CORRECT|{0}|value={1:N6}" -f $x.Id,$x.Value)}
Write-Output ("RECOMPUTE|O4|modeled={0:N6}|correct={1:N6}|effect={2:N6}" -f $o4Modeled,$o4Correct,($o4Correct-$o4Modeled))
Write-Output ("O4_SENSITIVITY|r_minus_100={0:N6}|r_plus_100={1:N6}|zero_borrow={2:N6}" -f $o4LowRate,$o4HighRate,$o4Correct)
foreach($x in $p1){Write-Output ("P1_CHECK|{0}|rev_vs_guidance={1:P3}|rev_vs_runrate={2:P3}|margin_vs_runrate={3:P3}|capex_vs_guidance={4:P3}|DA_vs_runrate={5:P3}" -f $x.Id,(($x.Revenue/$guidanceRevenue)-1),(($x.Revenue/$runRateRevenue)-1),(($x.Margin/$runRateMargin)-1),(($x.Capex/$guidanceCapex)-1),(($x.DA/$runRateDA)-1))}
Write-Output ("EXCESS_BOUND|per_operating_outcome={0:N6}|weighted={1:N6}" -f $excessPerShare,$excessWeighted)
Write-Output ("WEIGHTED|correct={0:N6}|prior={1:N6}|effect={2:N6}" -f $weighted,$priorWeighted,($weighted-$priorWeighted))
