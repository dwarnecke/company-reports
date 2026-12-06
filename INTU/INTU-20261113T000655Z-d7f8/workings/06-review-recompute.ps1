# INTU Stage 06 final review. All money is USD millions except per-share values.
# This independently rebuilds the Refute-corrected paths from their period-1 segment drivers.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
function D([string]$x){[decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture)}
function A([string[]]$x){[decimal[]]$z=@();foreach($v in $x){$z+=(D $v)};$z}
function N([decimal]$x){'{0:N2}'-f[double]$x}

# Decimal arithmetic check.
[decimal]$test=(D '100')/((D '1')+(D '0.10'))
if([math]::Abs([double]($test-(D '90.90909090909090909090909091')))-gt 0.000000001){throw 'decimal test failed'}

# Common filed/model inputs.
[datetime]$valuationDate=[datetime]'2026-11-12'
[decimal]$r=D '0.0951';[decimal]$shares=D '268.236';[decimal]$excess=D '3298.21432'
[decimal]$debt0=D '5949';[decimal]$ic0=D '21243';[decimal]$L=$debt0/$ic0;[decimal]$tax=D '0.24'
[decimal[]]$interest=A @('0.0487','0.0513','0.0513','0.0522','0.0549','0.0554','0.0556','0.0563','0.0563','0.0565')
[decimal[]]$da=A @('0.0355','0.0325','0.0300','0.0275','0.0250','0.0230','0.0220','0.0210','0.0200','0.0200')

# Refute-touched baseline and operating-funding checks.
[decimal]$ttmNI=D '4566';[decimal]$ttmDA=D '846';[decimal]$ttmCapex=D '221';[decimal]$ttmWC=D '4'
[decimal]$ttmOther=D '336';[decimal]$ttmCorporateBorrowing=D '1736'
[decimal]$ttmOwnerCash=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$ttmOther+$ttmCorporateBorrowing
[decimal]$spvFunded=(D '970')/((D '1500')+(D '94')+(D '179'))

# Nov-12 timing shares, from FY2026 quarterly segment revenue and Mailchimp's annual base.
[decimal]$stub=(D '12')/(D '92');[decimal]$mailchimpBase=D '1266';[decimal]$mcQuarter=$mailchimpBase/(D '4')
[decimal]$earlyBiz=((D '2991')-$mcQuarter+$stub*((D '3164')-$mcQuarter))/(D '11598')
[decimal]$earlyCon=((D '894')+$stub*(D '1487'))/(D '8584')
[decimal]$earlyMc=($mcQuarter+$stub*$mcQuarter)/$mailchimpBase

# Corrected paths. Growth[0] is unused because P1 comes from fiscal guidance and timing drivers.
$outcomes=@(
 [pscustomobject]@{ID='O1';Name='Platform flywheel';Prob=D '0.25';G=D '0.038';FY27Biz=D '13158';FY27Con=D '9088';FY27Mc=D '1266';FY28Biz=D '0.14';FY28Con=D '0.08';FY28Mc=D '0.05';Growth=A @('0','0.11','0.11','0.11','0.11','0.08','0.08','0.065','0.055','0.048');Margin=A @('0.323','0.335','0.345','0.355','0.362','0.368','0.373','0.376','0.378','0.380');Capex=A @('0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020');WC=A @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002');Other=A @('0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013');Before=D '557.61826474538863969923856548';Expected=D '604.06666202158339082488651337'},
 [pscustomobject]@{ID='O2';Name='Business-led growth';Prob=D '0.30';G=D '0.035';FY27Biz=D '13113';FY27Con=D '9021.5';FY27Mc=D '1261';FY28Biz=D '0.11';FY28Con=D '0.025';FY28Mc=D '0';Growth=A @('0','0.08','0.08','0.08','0.08','0.06','0.06','0.05','0.045','0.04');Margin=A @('0.3184','0.325','0.332','0.338','0.342','0.345','0.347','0.348','0.349','0.350');Capex=A @('0.0105','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.020');WC=A @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002');Other=A @('0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012');Before=D '406.82555467997738832625094171';Expected=D '463.42686532833184376559145834'},
 [pscustomobject]@{ID='O3';Name='Consumer-led recovery';Prob=D '0.12';G=D '0.030';FY27Biz=D '13068';FY27Con=D '9088';FY27Mc=D '1261';FY28Biz=D '0.06';FY28Con=D '0.09';FY28Mc=D '0.02';Growth=A @('0','0.06','0.06','0.06','0.06','0.05','0.05','0.04','0.035','0.03');Margin=A @('0.312','0.315','0.320','0.325','0.330','0.333','0.335','0.336','0.337','0.338');Capex=A @('0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020');WC=A @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003');Other=A @('0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007');Before=D '372.43021033072427909756169373';Expected=D '389.74865905569417326814758843'},
 [pscustomobject]@{ID='O4';Name='Installed-base harvest';Prob=D '0.25';G=D '0.020';FY27Biz=D '13068';FY27Con=D '9049';FY27Mc=D '1261';FY28Biz=D '0.05';FY28Con=D '0.02';FY28Mc=D '-0.02';Growth=A @('0','0.045','0.045','0.045','0.045','0.03','0.03','0.027','0.024','0.022');Margin=A @('0.315','0.325','0.335','0.345','0.352','0.357','0.360','0.362','0.363','0.364');Capex=A @('0.009','0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018');WC=A @('0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001');Other=A @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005');Before=D '311.69972253632208097284561998';Expected=D '353.32365371661436231062699406'},
 [pscustomobject]@{ID='O5';Name='Workflow displacement';Prob=D '0.08';G=D '0.015';FY27Biz=D '12294';FY27Con=D '8927';FY27Mc=D '1266';FY28Biz=D '-0.02';FY28Con=D '-0.04';FY28Mc=D '-0.08';Growth=A @('0','-0.005','-0.005','-0.005','-0.005','0.015','0.015','0.018','0.020','0.020');Margin=A @('0.250','0.200','0.160','0.130','0.120','0.130','0.145','0.160','0.170','0.180');Capex=A @('0.013','0.015','0.017','0.018','0.020','0.023','0.026','0.029','0.032','0.035');WC=A @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005');Other=A @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002');Before=D '106.75016777801030324931336227';Expected=D '123.90150000629307315897228056'}
)

function Recompute([object]$o){
 [decimal]$p1=$o.FY27Biz*((D '1')+$earlyBiz*$o.FY28Biz)+$o.FY27Con*((D '1')+$earlyCon*$o.FY28Con)+$o.FY27Mc*((D '1')+$earlyMc*$o.FY28Mc)
 [decimal[]]$revenue=@();[decimal]$rev=$p1
 for($i=0;$i-lt 10;$i++){if($i-gt 0){$rev*=((D '1')+$o.Growth[$i])};$revenue+=$rev}
 [decimal]$openingDebt=$debt0;[decimal]$openingIC=$ic0;[decimal]$factor=D '1';[decimal]$pv=D '0';$rows=@()
 for($i=0;$i-lt 10;$i++){
  $rev=$revenue[$i];[decimal]$ebit=$rev*$o.Margin[$i];[decimal]$int=$openingDebt*$interest[$i]
  [decimal]$ni=($ebit-$int)*((D '1')-$tax);[decimal]$dav=$rev*$da[$i];[decimal]$cap=$rev*$o.Capex[$i]
  [decimal]$wcv=$rev*$o.WC[$i];[decimal]$oth=$rev*$o.Other[$i];[decimal]$netInv=$cap-$dav+$wcv+$oth;[decimal]$nb=$L*$netInv
  [decimal]$cash=$ni+$dav-$cap-$wcv-$oth+$nb;[decimal]$closeDebt=$openingDebt+$nb;[decimal]$closeIC=$openingIC+$netInv
  $factor*=((D '1')+$r);$pv+=$cash/$factor
  [decimal]$balanceError=($closeIC-$closeDebt)-($openingIC-$openingDebt)-((D '1')-$L)*$netInv
  $rows += [pscustomobject]@{Period=$i+1;End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$rev;NI=$ni;DA=$dav;Capex=$cap;WC=$wcv;Other=$oth;NetBorrowing=$nb;OwnerCash=$cash;BalanceError=$balanceError;CloseDebt=$closeDebt}
  $openingDebt=$closeDebt;$openingIC=$closeIC
 }
 $last=$rows[-1];[decimal]$termRev=$last.Revenue*((D '1')+$o.G);[decimal]$termEbit=$termRev*$o.Margin[9]
 [decimal]$termNI=($termEbit-$last.CloseDebt*$interest[9])*((D '1')-$tax);[decimal]$termDA=$termRev*$da[9]
 [decimal]$termCap=$termRev*$o.Capex[9];[decimal]$termWC=$termRev*$o.WC[9];[decimal]$termOther=$termRev*$o.Other[9]
 [decimal]$termInv=$termCap-$termDA+$termWC+$termOther;[decimal]$termNB=$L*$termInv
 [decimal]$termCash=$termNI+$termDA-$termCap-$termWC-$termOther+$termNB;[decimal]$tv=$termCash/($r-$o.G)
 [decimal]$value=($pv+$tv/$factor+$excess)/$shares
 [pscustomobject]@{Rows=$rows;PV=$pv;Factor=$factor;TerminalCash=$termCash;TV=$tv;Value=$value;Effect=$value-$o.Before;MaxBalanceError=($rows|ForEach-Object{[math]::Abs([double]$_.BalanceError)}|Measure-Object -Maximum).Maximum}
}

[decimal]$prob=D '0';[decimal]$weighted=D '0';[decimal]$weightedBefore=D '0';$results=@()
foreach($o in $outcomes){
 $z=Recompute $o
 if([math]::Abs([double]($z.Value-$o.Expected))-gt 0.000000001){throw "$($o.ID) value mismatch"}
 if($z.MaxBalanceError-gt 0.000000001){throw "$($o.ID) balance mismatch"}
 $prob+=$o.Prob;$weighted+=$o.Prob*$z.Value;$weightedBefore+=$o.Prob*$o.Before
 $results += [pscustomobject]@{ID=$o.ID;Name=$o.Name;Prob=$o.Prob;Before=$o.Before;Expected=$o.Expected;Review=$z.Value;Effect=$z.Effect;TerminalCash=$z.TerminalCash;PV=$z.PV;TV=$z.TV}
}
if([math]::Abs([double]($prob-(D '1')))-gt 0.000000001){throw "probability=$prob"}
[decimal]$weightedRounded=(D '0.25')*(D '604.07')+(D '0.30')*(D '463.43')+(D '0.12')*(D '389.75')+(D '0.25')*(D '353.32')+(D '0.08')*(D '123.90')

# Final JSON parse and exact schema/value checks.
$json='[{"name":"Platform flywheel","probability":0.25,"fair_value":604.07},{"name":"Business-led growth","probability":0.30,"fair_value":463.43},{"name":"Consumer-led recovery","probability":0.12,"fair_value":389.75},{"name":"Installed-base harvest","probability":0.25,"fair_value":353.32},{"name":"Workflow displacement","probability":0.08,"fair_value":123.90}]'
$parsed=$json|ConvertFrom-Json
if($parsed.Count-ne 5){throw 'JSON outcome count'}
for($i=0;$i-lt 5;$i++){
 $names=@($parsed[$i].PSObject.Properties.Name)
 if(($names.Count-ne 3)-or(($names|Sort-Object)-join ',')-ne'fair_value,name,probability'){throw "JSON schema $i"}
 if($parsed[$i].name-ne$outcomes[$i].Name){throw "JSON name $i"}
 if([math]::Abs([double]$parsed[$i].probability-[double]$outcomes[$i].Prob)-gt 1e-9){throw "JSON probability $i"}
 if([math]::Abs([double]$parsed[$i].fair_value-[double][math]::Round([double]$outcomes[$i].Expected,2))-gt 1e-9){throw "JSON value $i"}
}

Write-Output "DECIMAL_TEST=$test TTM_OWNER_CASH=$(N $ttmOwnerCash) SPV_FUNDED=$spvFunded RATE=$r L=$L"
foreach($z in $results){Write-Output "$($z.ID) before=$(N $z.Before) review=$(N $z.Review) effect=$(N $z.Effect) PV10=$(N $z.PV) TV_at_P10=$(N $z.TV) terminalCash=$(N $z.TerminalCash)"}
Write-Output "PROBABILITY=$prob WEIGHTED_BEFORE=$(N $weightedBefore) WEIGHTED_EFFECT=$(N ($weighted-$weightedBefore)) WEIGHTED_EXACT=$weighted WEIGHTED=$(N $weighted) WEIGHTED_FROM_ROUNDED=$weightedRounded ROUNDED=$(N $weightedRounded)"
Write-Output "JSON_PARSED=$($parsed.Count) JSON=$json"
