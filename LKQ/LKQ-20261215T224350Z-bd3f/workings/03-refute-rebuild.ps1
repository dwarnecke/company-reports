param([switch]$Export)
$ErrorActionPreference = 'Stop'
$date=[datetime]'2026-12-15'
$r=[decimal]0.0484+[decimal]0.0462
$g=[decimal]0.02
$shares=[decimal]252.398077+[decimal]0.300+[decimal]0.588958
$debt0=[decimal]3743-(100+82-36+38-76)
$cash0=[decimal]319
$pension=[decimal]80
$bridge=[decimal](103+13-80)
$L=[decimal]3717/(3717+6318+80-126)
$wc0=[decimal](1354+3262+349-1919-176-120-434-78-38)
$fixed0=[decimal](1396+5274+1007+36-82)
$residual0=[decimal](412-256-1105-322-337+80)
$capital0=$wc0+$fixed0+1283+$cash0+$residual0
$embeddedDA=[decimal](305-268-(71-67))
$financeAdd=[decimal]31
$romaniaSales=[decimal]227.029553*[decimal]1.0733/[decimal]5.3463
$annualSales=[decimal](10196+1375+1425+385)
$source=@(
 @{Nine=4307;Q4=1375;AR=536;Inv=1403;AP=807;Other=-193;PP=649;Acq=2880;Use=611;Cash=135}
 @{Nine=4529;Q4=1425;AR=675;Inv=1411;AP=860;Other=-207;PP=624;Acq=2580;Use=528;Cash=144}
 @{Nine=1360;Q4=385; AR=143;Inv=448; AP=252;Other=-59; PP=123;Acq=821; Use=144;Cash=40}
)
# Columns: gross margin, variable expense, fixed expense, D&A, cash capex.
$start=@(@(0.425,0.121,0.161,0.033,0.020),@(0.374,0.125,0.194,0.031,0.023),@(0.243,0.086,0.099,0.020,0.016))
$mature=@(@(0.423,0.121,0.159,0.023),@(0.384,0.120,0.174,0.022),@(0.243,0.086,0.095,0.018))
$trade=@(@(0.084,160,89),@(0.096,140,84),@(0.081,126,68))
$mix=@(@(0.47,0.32,0.15,0.06),@(1),@(0.55,0.30,0.15))
$research=@{A=@(15200,16920);B=@(13600,14970);C=@(14050,15070);D=@(13350,14880);E=@(16010,18460);F=@(15200,16920);H=@(8170,9240)}
$paths=[ordered]@{
 A=@{Name='European Repair';P=0.40;Cost=0.055;Exit=-1;Multiple=0}
 B=@{Name='European Attrition';P=0.20;Cost=0.061;Exit=-1;Multiple=0}
 C=@{Name='Collision Moat Erodes';P=0.10;Cost=0.063;Exit=-1;Multiple=0}
 D=@{Name='Specialty Sale';P=0.15;Cost=0.054;Exit=2;Multiple=7}
 E=@{Name='Insurer Adoption Broadens';P=0.05;Cost=0.055;Exit=-1;Multiple=0}
 F=@{Name='Whole Company Sale';P=0.03;Cost=0.055;Exit=-1;Multiple=8.5}
 G=@{Name='Creditor Restructuring';P=0.02}
 H=@{Name='Europe Exit';P=0.05;Cost=0.052;Exit=1;Multiple=7.5}
}
function Total($items) {
 [decimal]$sum=0
 foreach($item in $items){$sum+=[decimal]$item}
 $sum
}
function Product($items) {
 [decimal]$p=1
 foreach($item in $items){$p*=1+[decimal]$item}
 $p
}
function Lerp([decimal]$a,[decimal]$b,[decimal]$t){(1-$t)*$a+$t*$b}
function Equal([decimal]$a,[decimal]$b,[string]$label) {
 if([math]::Abs($a-$b) -gt [decimal]0.000001){throw "$label differs: $a / $b"}
}
function Rates($id,$j,$t){
 $f=[decimal][math]::Max($t-5,0)/5
 switch($j){
  0 {
   $claims=Lerp -0.014 -0.006 $f; $take=[decimal]0.006; $capture=[decimal]0.007; $price=Lerp 0.026 0.020 $f
   if($t -gt 1 -and $id -eq 'C'){$take-=(Lerp 0.054 0.021 $f);$capture-=(Lerp 0.035 0.010 $f);$price-=[decimal]0.008}
   if($t -gt 1 -and $id -eq 'E'){$take+=(Lerp 0.045 0.023 $f);$capture+=(Lerp 0.018 0.007 $f)}
   Product @($claims,0.004,$take,$capture,$price)
   Product @(0.013,0.002,0.004,0.018)
   Product @($claims,0.002,0.024)
   Product @(0,0.009)
  }
  1 {
   $garages=Lerp 0.016 0.002 $f; $basket=Lerp 0.004 -0.002 $f
   if($t -eq 1){$garages=[decimal]0.004}
   if($id -eq 'B'){$garages=Lerp -0.028 -0.007 $f;$basket=[decimal]-0.004}
   Product @($garages,0.004,-0.003,$basket,0.017)
  }
  2 {Product @(0.010,0.003,0,0.013);Product @(0.005,-0.004,0,0.013);Product @(0.012,0.002,0.003,0.003)}
 }
}
function Case($id,[int]$version,[decimal]$discount,$test='Base'){
 $d=$paths[$id]
 if($id -eq 'G'){
  $recover=125+[decimal]0.78*1354+[decimal]0.48*3262+[decimal]0.62*1396+[decimal]0.08*1007+125+95
  $priority=3743+80+1919+176+120+434+78+175+225+125
  return [pscustomobject]@{ID=$id;Value=[decimal]0;Raw=($recover-$priority)/((1+$discount)*(1+$discount)*(1+$discount))/$shares;Rows=@()}
 }
 $R=$discount
 if($version -lt 4 -and $id -ne 'C'){$R=[math]::Max($discount,[decimal]0.11)}
 $debt=$debt0;$residual=$residual0;$equity=$capital0-$debt-$pension;$lastCapital=$capital0
 $renewBook=$pv=$sellerPV=[decimal]0;$df=[decimal]1
 $base=@(for($j=0;$j -lt 3;$j++){
  $s=$source[$j];$fy=[decimal]($s.Nine+$s.Q4);$tail=[decimal]$s.Q4*16/92
  $proFormaFY=$fy;$proFormaTail=$tail
  if($version -ge 5 -and $j -eq 1){
   # Start from a calendar-year estimate on the old consolidation perimeter.
   # Strip out the prior-year local sales proxy to project the retained business.
   # The transaction had closed by the start of the 16-day valuation stub.
   $proFormaFY-=$romaniaSales
   $proFormaTail=([decimal]$s.Q4-$romaniaSales*92/365)*16/92
  }
  $factors=@(Rates $id $j 1)
  $coh=@(for($k=0;$k -lt $factors.Count;$k++){[decimal]$mix[$j][$k]*($proFormaTail+($proFormaFY-$proFormaTail)*[decimal]$factors[$k])})
  $ar=[decimal]$s.AR-38*$fy/$annualSales
  $cogs=$proFormaFY*(1-[decimal]$start[$j][0])
  $disposedToRetained=($tail+($fy-$tail)*[decimal]$factors[0])/(Total $coh)-1
  if($j -ne 1){$disposedToRetained=[decimal]0}
  @{Trend=(Total $coh);Cohorts=$coh;Sales=(Total $coh);ARrate=($ar/$proFormaFY);IDays=([decimal]365*$s.Inv/$cogs)
    PDays=([decimal]365*$s.AP/$cogs);OtherRate=([decimal]$s.Other/$proFormaFY);WC=($ar+$s.Inv-$s.AP+$s.Other)
    DisposedToRetained=$disposedToRetained
    Fixed=([decimal]($s.PP+$s.Acq)-46*$fy/$annualSales);Embedded=($embeddedDA*[decimal]$s.PP/1396/$s.Nine)}
 })
 Equal (Total @($base|ForEach-Object {$_.WC})) $wc0 'opening working capital'
 Equal (Total @($base|ForEach-Object {$_.Fixed})) $fixed0 'opening fixed book'
 $rows=@(for($t=1;$t -le 10;$t++){
  $a=[decimal][math]::Min($t-1,4)/4;$f=[decimal][math]::Max($t-5,0)/5
  $proceeds=$disposed=$repay=[decimal]0
  $segments=@(for($j=0;$j -lt 3;$j++){
   $q=$base[$j];$s=$source[$j]
   if($j -eq $d.Exit -and $t -ge 3){
    if($t -eq 3){
     $exResidual=$residual0*[decimal]$s.Cash/$cash0;$residual-=$exResidual
     $disposed=$q.WC+$q.Fixed+$s.Use+$s.Cash+$exResidual
     $proceeds=[decimal]$d.Multiple*$q.EBITDA*[decimal]0.90;$repay=[math]::Min($proceeds,$debt)
    }
    continue
   }
   if($t -gt 1){
    $multipliers=@(Rates $id $j $t)
    if($version -ge 2){
     for($k=0;$k -lt $multipliers.Count;$k++){$q.Cohorts[$k]*=[decimal]$multipliers[$k]}
     $q.Trend=Total $q.Cohorts
    } else {
     $factor=[decimal]0
     for($k=0;$k -lt $multipliers.Count;$k++){$factor+=[decimal]$multipliers[$k]*[decimal]$mix[$j][$k]}
     $q.Trend*=$factor
    }
   }
   $rev=$q.Trend
   if($t -eq 3){$rev=$q.Sales*[decimal]0.93;if($j -eq 2){$rev=$q.Sales*[decimal]0.74}}
   if($t -eq 4){$rev*=[decimal]0.95}
   if($t -ge 5){$rev*=Lerp 0.985 0.990 $f}
   $m=[decimal[]]$mature[$j].Clone()
   if($j -eq 0 -and $id -eq 'C'){$m[0]-=[decimal]0.018;$m[1]+=[decimal]0.004;$m[2]+=[decimal]0.010}
   if($j -eq 0 -and $id -eq 'E'){$m[0]+=[decimal]0.003;$m[2]-=[decimal]0.004}
   if($j -eq 1 -and $id -eq 'B'){$m[0]-=[decimal]0.010;$m[1]+=[decimal]0.002;$m[2]+=[decimal]0.013}
   $kpi=@(
    (Lerp (Lerp $start[$j][0] ($m[0]+[decimal]0.004) $a) $m[0] $f)
    (Lerp $start[$j][1] $m[1] $a)
    (Lerp (Lerp $start[$j][2] ($m[2]-[decimal]0.003) $a) $m[2] $f)
    (Lerp (Lerp $start[$j][3] ($m[3]+[decimal]0.003) $a) $m[3] $f)
    ([decimal]$start[$j][4])
    (Lerp $q.ARrate $trade[$j][0] $a)
    (Lerp $q.IDays $trade[$j][1] $a)
    (Lerp $q.PDays $trade[$j][2] $a)
   )
   if($j -eq 1 -and $t -le 2){$kpi[4]+=[decimal]0.004}
   if($j -eq 0 -and $id -eq 'E' -and $t -le 5){$kpi[4]+=[decimal]0.003}
   if($t -eq 3){
    $kpi[0]-=[decimal]0.005;$kpi[2]+=[decimal]0.11*($q.Trend/$rev-1);$kpi[4]*=[decimal]0.82
    $kpi[5]+=[decimal]0.004;$kpi[6]+=6;$kpi[7]-=5
   }
   if($version -ge 3){$kpi[4]+=$financeAdd/$annualSales}
   if($t -eq 5){$q.Held=$kpi.Clone()}
   if($t -gt 5 -and $test -eq 'Hold'){$kpi=$q.Held}
   $cogs=$rev*(1-$kpi[0]);$cashCogs=$cogs
   if($version -ge 1){$cashCogs-=$rev*$q.Embedded}
   $da=$rev*$kpi[3];$capex=$rev*$kpi[4]
   $ar=$rev*$kpi[5];$inv=$cogs*$kpi[6]/365;$ap=$cogs*$kpi[7]/365
   $wc=$ar+$inv-$ap+$rev*$q.OtherRate;$delta=$wc-$q.WC
   $opex=$rev*($kpi[1]+$kpi[2])
   # Retained costs exclude the excess local overhead of a zero normalized EBIT
   # Romanian business. No operating earnings are assigned to the minority stake.
   $opex-=($rev-$cashCogs-$opex-$da)*$q.DisposedToRetained
   $q.EBITDA=$rev-$cashCogs-$opex
   $q.WC=$wc;$q.Sales=$rev;$q.Fixed+=$capex-$da
   [pscustomobject]@{Index=$j;Rev=$rev;COGS=$cashCogs;Opex=$opex;DA=$da;Capex=$capex;WC=$wc;Delta=$delta
    AR=$ar;Inventory=$inv;AP=$ap;Fixed=$q.Fixed;Use=$s.Use;Cash=$s.Cash}
  })
  $rev=Total $segments.Rev;$da=Total $segments.DA;$capex=Total $segments.Capex
  $wc=Total $segments.WC;$delta=Total $segments.Delta
  $program=[decimal]0.002*$rev
  switch($t){1 {$program+=25};2 {$program+=8}}
  if($d.Exit -ge 0 -and $t -in 3,4,5,6){$stranded=[decimal]18*(7-$t)/4;if($d.Exit -eq 1){$stranded*=[decimal]2.5};$program+=$stranded}
  $cogs=Total $segments.COGS;$opex=Total $segments.Opex
  $ebit=$rev-$cogs-$opex-$da-$program
  $interest=$debt*[decimal]$d.Cost
  $taxRate=[decimal]0.268-[decimal][math]::Min($t-1,5)*[decimal]0.001
  if($id -eq 'H' -and $t -ge 3){$taxRate=[decimal]0.256}
  $tax=[math]::Max([decimal]0,($ebit-$interest)*$taxRate)
  if($t -le 2){$tax-=2}
  $nci=$rev/$annualSales;$ni=$ebit-$interest-$tax-$nci
  $renew=$f*[math]::Max([decimal]0,($g/$R)*$ebit*(1-$taxRate)-($capex-$da)-$wc*$g/(1+$g))
  $renewBook+=$renew
  $net=$capex-$da+$delta+$renew;$draw=$L*$net
  if($test -eq 'NoBorrow'){$draw=[math]::Min([decimal]0,$draw)}
  $draw=[math]::Max(-$debt,$draw-$repay);$debt+=$draw
  $fcfe=$ni-$net+$proceeds+$draw
  $equity+=$ni-$fcfe+$proceeds-$disposed
  $fixed=(Total $segments.Fixed)+$renewBook;$use=Total $segments.Use;$cash=Total $segments.Cash
  $capital=$wc+$fixed+$use+$cash+$residual
  Equal $capital ($equity+$debt+$pension) "$id year $t assets/claims"
  Equal $capital ($lastCapital+$net-$disposed) "$id year $t capital roll"
  $lastCapital=$capital
  $df*=1+$discount;$pv+=$fcfe/$df
  if($id -eq 'F' -and $t -le 2){$sellerPV+=$fcfe/$df;if($t -eq 2){$sellerPV+=(($ebit+$da+8)*[decimal]$d.Multiple*[decimal]0.98-$debt)/$df}}
  [pscustomobject]@{ID=$id;Period=$t;Ends=$date.AddYears($t).ToString('yyyy-MM-dd');Revenue=$rev
   NA=(Total @($segments|Where-Object Index -eq 0|ForEach-Object Rev));EU=(Total @($segments|Where-Object Index -eq 1|ForEach-Object Rev));SP=(Total @($segments|Where-Object Index -eq 2|ForEach-Object Rev))
   COGS=$cogs;Opex=$opex;Program=$program;EBIT=$ebit;Margin=$ebit/$rev;Interest=$interest;Tax=$tax;TaxRate=$taxRate;NI=$ni;NCI=$nci
   DA=$da;Capex=$capex;DeltaWC=$delta;Other=($renew-$proceeds);Borrow=$draw;FCFE=$fcfe;Discount=$df;PV=($fcfe/$df)
   AR=(Total $segments.AR);Inventory=(Total $segments.Inventory);AP=(Total $segments.AP);WC=$wc;Fixed=$fixed;Use=$use;Cash=$cash;Residual=$residual
   Capital=$capital;Debt=$debt;Pension=$pension;Equity=$equity}
 })
 $last=$rows[9];$ebit11=$last.EBIT*(1+$g);$nopat=$ebit11*(1-$last.TaxRate)
 $ni11=($ebit11-$debt*[decimal]$d.Cost)*(1-$last.TaxRate)-$last.NCI*(1+$g)
 $investment=$g*$nopat/$R;$borrow11=$L*$investment
 if($test -eq 'NoBorrow'){$borrow11=[decimal]0}
 $fcfe11=$ni11-$investment+$borrow11;$tv=$fcfe11/($discount-$g)
 $raw=($pv+$tv/$df+$bridge)/$shares
 if($id -eq 'F'){$raw=($sellerPV+$bridge)/$shares}
 [pscustomobject]@{ID=$id;Value=[math]::Max([decimal]0,$raw);Raw=$raw;Rows=$rows;R=$R
  EBIT11=$ebit11;NOPAT11=$nopat;NI11=$ni11;Investment11=$investment;FCFE11=$fcfe11
  ExplicitPV=$pv;TerminalPV=($tv/$df);TV=$tv;SellerPV=$sellerPV}
}
Equal (Product @(0.1,0.1)) 1.21 'known compound factor'
Equal (80+20-30-5-2+7) 70 'known owner cash flow'
Equal $r 0.0946 'official discount rate'
Equal (Total @($paths.Values|ForEach-Object {$_.P})) 1 'probabilities'
$latest=@{}
$chain=@(foreach($id in $paths.Keys){
 $v=@(0..5|ForEach-Object {Case $id $_ $r})
 $latest[$id]=$v[5]
 [pscustomobject]@{ID=$id;Name=$paths[$id].Name;P=[decimal]$paths[$id].P;Original=$v[0].Value;F1=$v[1].Value;F2=$v[2].Value;F3=$v[3].Value;F4=$v[4].Value;F5=$v[5].Value;Raw=$v[5].Raw}
})
$sens=@(foreach($id in $paths.Keys){[pscustomobject]@{
 ID=$id;Low=(Case $id 5 ($r-[decimal]0.01)).Value;High=(Case $id 5 ($r+[decimal]0.01)).Value
 NoBorrow=(Case $id 5 $r 'NoBorrow').Value;Hold=(Case $id 5 $r 'Hold').Value;OriginalHold=(Case $id 0 $r 'Hold').Value
}})
$checks=@(foreach($id in $paths.Keys){
 if($id -eq 'G'){continue}
 $o=$latest[$id];$s=$o.Rows;$p10=$s[9]
 Equal $o.Investment11 ($g/$o.R*$o.NOPAT11) "$id terminal investment"
 [pscustomobject]@{ID=$id;P1=$s[0].Revenue;P2=$s[1].Revenue;P5=$s[4].Revenue;P10=$p10.Revenue
  Gap5=($s[4].Revenue/[decimal]$research[$id][0]-1);Gap10=($p10.Revenue/[decimal]$research[$id][1]-1)
  P10Growth=($p10.Revenue/$s[8].Revenue-1);P10Margin=$p10.Margin;P10Capex=$p10.Capex
  NI11=$o.NI11;Investment11=$o.Investment11;NOPAT11=$o.NOPAT11;FCFE11=$o.FCFE11
  ExplicitPV=$o.ExplicitPV;TerminalPV=$o.TerminalPV;TV=$o.TV;SellerPV=$o.SellerPV}
})
foreach($key in @('Original','F1','F2','F3','F4','F5')){
 $whole=Total @($chain|ForEach-Object {$_.P*$_.($key)})
 "$key weighted $whole"
}
$chain|Format-Table -AutoSize
if($Export){
 $chain|Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
 $sens|Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
 $checks|Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-checks.csv')
 $latest.Values|Sort-Object ID|ForEach-Object {$_.Rows}|Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedules.csv')
}


