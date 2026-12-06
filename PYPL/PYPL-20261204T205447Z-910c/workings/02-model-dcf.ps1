param([ValidateSet('Report','Audit','Scan')][string]$Mode='Report',[hashtable]$Overrides=@{})
$ErrorActionPreference='Stop'

# Opening assumptions, USD bn and shares bn. Trajectories use basis points.
$inputValues=@{
 Treasury=0.0508d; ERP=0.0462d; G=0.035d; MoatReturn=0.14d; Tax=0.205d
 NearTax=0.195d; DebtRate=0.049d; FragilePremium=0.007d
 MinCash=3d; Trapped=1.5d; StrategicRealization=0.80d
 BrandedPrice=0d; BrandedCost=0d; PspSpread=-5d; Overhead=0d; BrandedVolume=1d
 ConsumerActivity=1d; Capex=0d; NetCredit=1d; FloatYield=0d; Wc=0d
 PspVolume=1d; Losses=1d; Da=0d; CreditYield=0d; ServiceAttach=1d
}
foreach ($key in $Overrides.Keys) {
 if (!$inputValues.ContainsKey($key)) { throw "Unknown override $key" }
 $inputValues[$key]=[decimal]$Overrides[$key]
}
$prob=[ordered]@{A=0.50d; B=0.20d; C=0.25d; D=0.04d; E=0.01d}
$sizes=@{ A=@(42d,51d); B=@(51d,74d); C=@(32d,32d); D=@(38d,45d) }
$valDate=[datetime]'2026-12-04'
$firstEnd=$valDate.AddYears(1)
$fy27Start=[datetime]'2027-01-01'
$q4Start=[datetime]'2026-10-01'
$q4Elapsed=[decimal]($valDate-$q4Start).Days / ($fy27Start-$q4Start).Days
$fy27Weight=[decimal]($firstEnd-$fy27Start).Days / 365d
$shares=0.839658298d
$septEquity=19.483d
$septDebt=13.472d+0.011d
$septCash=13.337d
$strategicBook=1.700d
$octDebtPaid=1.250d
$decDebt=$septDebt-$octDebtPaid
$remainingQ4Buyback=6.000d-4.553d
$q4FreeCash=1.45d
$decCash=$septCash-$octDebtPaid+$q4Elapsed*($q4FreeCash-$remainingQ4Buyback)
$detachedDividend=0.14d*0.830658298d
$septFixed=1.705d+0.154d
$septWc=0.716d+1.824d-0.152d-4.281d
$septNetCredit=5.618d+3.687d-2.500d
$decFixed=$septFixed+$q4Elapsed*(0.400d-0.249d)
$decWc=$septWc+$q4Elapsed*(-0.060d)
$decNetCredit=$septNetCredit+$q4Elapsed*(-0.550d)
$distressYear=4
$distressAssets=6.5d+3.4d+1.5d+0.6d
$windDown=3d

# Historical ROIC on the comparable average operating book capital basis.
$roicEquity=20.417d,20.256d
$roicDebt=11.070d,11.583d
$roicCash=13.947d,12.848d
$roicStrategic=1.559d,1.900d
$roicOperatingReserve=4.50d
$roicEbit=6.065d
$ttmEbit=5.828d

# Online branded and PSP TPV/yield; offline TPV/yield; monthly actives million,
# monetized annual nonpurchase events and USD/event; merchant service attach
# and its incremental yield; retained and sale-pipe credit, associated
# operating funding, credit yields, partner revenue, float asset and yield.
# Q row is FY26 Q4 at four times quarterly scale.
$revenueRows=@'
ID|P|BV|BY|PV|PY|SV|SY|MA|EV|EF|AT|AY|RT|PL|CF|CY|LY|PR|FL|FY
Q|0|545|261|771|160|142|128|233|9.8|1.48|620|200|5.65|3.15|2.50|1720|800|0.57|30.20|370
A|1|548|258|795|158|151|128|235|10.1|1.48|650|200|5.90|2.95|2.55|1710|800|0.60|30.50|365
A|3|587|255|906|155|177|125|245|10.5|1.51|770|190|6.35|3.05|2.75|1690|785|0.65|32.50|350
A|5|640|255|1000|152|192|123|256|11.0|1.55|930|190|6.95|3.30|2.95|1680|780|0.73|35.00|350
A|8|727|248|1200|147|198|122|272|12.1|1.58|1130|185|7.80|3.65|3.20|1660|775|0.82|39.00|343
A|10|780|245|1300|145|200|122|280|12.5|1.61|1230|180|8.40|3.80|3.35|1650|770|0.88|41.00|335
B|1|550|258|798|158|153|128|236|10.2|1.48|650|200|5.90|2.97|2.55|1710|800|0.61|30.55|365
B|3|686|255|964|156|221|124|266|10.9|1.51|860|195|6.70|3.30|2.85|1710|800|0.72|34.00|350
B|5|820|260|1140|155|290|119|293|11.6|1.55|1050|190|7.60|3.70|3.15|1690|795|0.85|38.00|350
B|8|1100|256|1515|151|406|114|333|13.2|1.62|1210|185|8.55|4.20|3.45|1660|785|1.03|44.00|343
B|10|1220|255|1660|150|450|112|355|14.0|1.67|1370|180|9.30|4.50|3.65|1650|780|1.10|47.00|335
C|1|519|251|790|154|146|125|231|10.0|1.46|620|195|5.75|2.90|2.52|1700|790|0.58|30.20|360
C|3|464|239|873|146|147|122|232|10.4|1.48|700|185|6.00|2.65|2.58|1680|765|0.60|30.30|345
C|5|420|230|960|138|146|120|235|11.0|1.51|830|180|6.35|2.70|2.65|1650|750|0.65|31.20|342
C|8|332|203|1050|127|141|115|246|11.9|1.56|1100|175|6.75|2.75|2.75|1640|745|0.70|33.80|337
C|10|330|200|1160|125|140|114|254|12.3|1.60|1150|175|7.10|2.80|2.82|1630|740|0.75|35.50|335
D|1|540|256|793|158|149|127|233|10.1|1.47|650|200|5.85|2.95|2.52|1710|800|0.59|30.45|365
D|3|555|245|894|153|164|124|239|10.4|1.49|750|190|6.00|2.91|2.61|1690|785|0.64|31.50|350
D|5|580|238|980|150|179|121|247|10.8|1.52|870|185|6.40|3.01|2.70|1680|780|0.68|33.30|349
D|8|625|228|1150|145|188|118|260|11.7|1.55|1030|180|7.05|3.25|2.86|1660|770|0.77|36.10|341
D|10|670|225|1260|143|190|117|271|12.3|1.58|1190|175|7.60|3.45|2.98|1650|765|0.83|38.20|335
'@ | ConvertFrom-Csv -Delimiter '|'

# BC and PC are bp of related TPV. BL and PL are tenths of a basis point.
# OC and OL are bp of
# Other revenue; CL bp of credit and partner revenue. Remaining cost,
# reinvestment and working-capital balance ratios are bp of total revenue.
$costRows=@'
ID|P|BC|PC|OC|BL|PL|OL|CL|SU|SA|TE|AD|RE|CA|DA|WC|SBC
Q|0|95|130|2730|115|29|360|1800|505|615|950|600|180|460|286|-548|322
A|1|94|129|2700|114|28|360|1800|505|636|950|595|115|325|280|-535|325
A|3|93|126|2680|112|28|350|1770|477|628|893|563|86|310|272|-521|310
A|5|92|123|2650|109|27|350|1750|450|600|850|536|77|295|265|-504|301
A|8|90|118|2650|106|27|350|1750|430|578|828|510|68|284|253|-491|295
A|10|89|117|2650|104|26|350|1750|421|572|818|500|66|282|250|-485|290
B|1|94|129|2710|114|28|360|1820|506|648|962|600|117|342|282|-526|331
B|3|92|127|2690|110|26|350|1800|477|645|913|550|86|336|281|-506|320
B|5|90|125|2670|107|25|345|1770|442|594|852|508|73|310|275|-488|303
B|8|87|121|2650|103|24|340|1750|411|543|813|476|60|292|260|-478|288
B|10|86|121|2660|102|24|340|1750|402|535|799|468|59|285|253|-473|280
C|1|95|128|2740|116|29|374|1850|520|638|966|612|129|319|282|-540|326
C|3|96|123|2800|123|30|392|2000|555|642|989|655|160|288|285|-504|317
C|5|95|116|2840|122|30|390|1890|550|625|967|634|115|275|270|-470|306
C|8|91|106|2810|117|30|385|1810|502|550|870|571|94|268|257|-450|282
C|10|90|104|2800|115|30|380|1800|487|525|848|550|85|267|250|-438|270
D|1|95|129|2730|115|28|365|1830|513|644|961|602|131|330|281|-527|326
D|3|95|125|2760|115|28|373|1910|513|646|958|607|141|335|283|-493|316
D|5|94|122|2760|114|28|368|1870|484|614|911|564|103|314|270|-475|306
D|8|92|118|2740|112|27|360|1810|456|582|866|528|88|292|258|-459|290
D|10|91|116|2740|110|27|355|1790|445|566|849|514|80|286|252|-450|285
'@ | ConvertFrom-Csv -Delimiter '|'

$ranges=@'
Key|Low|High
G|0.025|0.041
MoatReturn|0.11|0.19
Tax|0.185|0.235
BrandedPrice|-25|15
BrandedCost|-15|15
PspSpread|-8|7
Overhead|-100|155
BrandedVolume|0.85|1.10
ConsumerActivity|0.88|1.07
PspVolume|0.89|1.10
Losses|0.75|1.25
Capex|-35|70
Da|-30|35
NetCredit|0.80|1.30
CreditYield|-300|200
ServiceAttach|0.70|1.24
FloatYield|-100|70
Wc|-100|150
MinCash|2|4.5
Trapped|0.5|3
StrategicRealization|0.55|1
DebtRate|0.043|0.061
'@ | ConvertFrom-Csv -Delimiter '|'

if (100d*1.05d*1.05d -ne 110.25d -or 110.25d/(1.05d*1.05d) -ne 100d) { throw 'Arithmetic test failed' }
if ($prob.A+$prob.B+$prob.C+$prob.D+$prob.E -ne 1d) { throw 'Probability test failed' }
$r=$inputValues.Treasury+$inputValues.ERP

function Get-Knot($rows,[string]$id,[int]$year) {
 $path=@($rows | Where-Object ID -eq $id)
 $left=$path[0]
 foreach ($right in $path) {
  if ([int]$right.P -ge $year) { break }
  $left=$right
 }
 $fraction=0d
 if ($right.P -ne $left.P) { $fraction=[decimal]($year-[int]$left.P)/([int]$right.P-[int]$left.P) }
 $result=@{}
 foreach ($property in $left.PSObject.Properties) {
  if ($property.Name -in 'ID','P') { continue }
  $start=[decimal]$property.Value
  $result[$property.Name]=$start+$fraction*([decimal]$right.($property.Name)-$start)
 }
 $result
}

function Get-Operations([string]$id,[int]$year) {
 $v=Get-Knot $revenueRows $id $year
 $c=Get-Knot $costRows $id $year
 $effect=0d
 if ($year -gt 0) { $effect=[decimal]($year-1)/9d }
 $brandVolume=$v.BV*(1d+$effect*($inputValues.BrandedVolume-1d))
 $pspVolume=$v.PV*(1d+$effect*($inputValues.PspVolume-1d))
 $brand=$brandVolume*($v.BY+$effect*$inputValues.BrandedPrice)/10000d
 $psp=$pspVolume*$v.PY/10000d
 $pos=$v.SV*$v.SY/10000d
 $consumer=$v.MA*$v.EV*$v.EF/1000d*(1d+$effect*($inputValues.ConsumerActivity-1d))
 $attach=$pspVolume*$v.AT*$v.AY/100000000d*(1d+$effect*($inputValues.ServiceAttach-1d))
 $credit=($v.RT*($v.CY+$effect*$inputValues.CreditYield)+$v.PL*$v.LY)/10000d+$v.PR
 $float=$v.FL*($v.FY+$effect*$inputValues.FloatYield)/10000d
 $other=$pos+$consumer+$attach+$credit+$float
 $rev=$brand+$psp+$other
 $brandCost=$brandVolume*($c.BC+$effect*$inputValues.BrandedCost)/10000d
 $pspCost=$pspVolume*($c.PC-$effect*$inputValues.PspSpread)/10000d
 $otherCost=$other*$c.OC/10000d
 $lossWeight=1d+$effect*($inputValues.Losses-1d)
 $txLoss=(($brandVolume*$c.BL+$pspVolume*$c.PL)/100000d+$other*$c.OL/10000d)*$lossWeight
 $creditLoss=$credit*$c.CL/10000d*$lossWeight
 $direct=$brandCost+$pspCost+$otherCost+$txLoss+$creditLoss
 $support=$rev*$c.SU/10000d
 $sales=$rev*$c.SA/10000d
 $tech=$rev*$c.TE/10000d
 $admin=$rev*($c.AD+$effect*$inputValues.Overhead)/10000d
 $restructure=$rev*$c.RE/10000d
 @{
  Brand=$brand; Psp=$psp; Other=$other; Revenue=$rev; BrandTpv=$brandVolume; PspTpv=$pspVolume
  Store=$pos; Consumer=$consumer; Attach=$attach; CreditRevenue=$credit; Float=$float
  BrandCost=$brandCost; PspCost=$pspCost; OtherCost=$otherCost
  TxLoss=$txLoss; CreditLoss=$creditLoss; Direct=$direct
  Support=$support; Sales=$sales; Tech=$tech; Admin=$admin; Restructure=$restructure
  Ebit=$rev-$direct-$support-$sales-$tech-$admin-$restructure
  Sbc=$rev*$c.SBC/10000d; Capex=$rev*($c.CA+$effect*$inputValues.Capex)/10000d
  Da=$rev*($c.DA+$effect*$inputValues.Da)/10000d; WcRatio=($c.WC+$effect*$inputValues.Wc)/10000d
  NetLoans=($v.RT+$v.PL-$v.CF)*(1d+$effect*($inputValues.NetCredit-1d))
  GrossCredit=$v.RT+$v.PL; OperatingCreditFunding=$v.CF
 }
}

function Get-Opening {
 $required=$inputValues.MinCash+$inputValues.Trapped
 $ic=$septDebt+$septEquity-($septCash-$required)-$strategicBook
 $other=$ic-$required-$septFixed-$septWc-$septNetCredit
 $excess=$decCash-$detachedDividend-$required+$strategicBook*$inputValues.StrategicRealization
 @{
  Required=$required; Other=$other; Invested=$ic; L=$septDebt/$ic; Excess=$excess
  Equity=$required+$other+$decFixed+$decWc+$decNetCredit-$decDebt
 }
}

function Get-Value([string]$id,[decimal]$rate,[bool]$noBorrow,[bool]$noFade) {
 if ($id -eq 'E') {
  $factor=1d
  for ($i=1;$i -le $distressYear;$i++) { $factor*=1d+$rate }
  $unfloored=($distressAssets-$windDown-$decDebt)/$factor/$shares
  return @{ Value=[Math]::Max(0d,$unfloored); Unfloored=$unfloored }
 }
 $open=Get-Opening
 $cash=$open.Required; $fixed=$decFixed; $wc=$decWc; $credit=$decNetCredit
 $equity=$open.Equity; $debt=$decDebt
 $lever=if ($noBorrow) { 0d } else { $open.L }
 $refinanceRate=$inputValues.DebtRate
 if ($id -in 'C','D') { $refinanceRate+=$inputValues.FragilePremium }
 $existingDebtRate=0.040d
 $refinancedFraction=0d,0.09d,0.24d,0.37d,0.45d,0.52d,0.64d,0.75d,0.87d,1d
 $cashFlows=[System.Collections.Generic.List[object]]::new()
 $discount=1d; $pvs=0d
 $stub=Get-Operations 'Q' 0
 $fy26=25.619d+$stub.Revenue/4d
 $priorRevenue=$fy26
 for ($y=1;$y -le 10;$y++) {
  $op=Get-Operations $id $y
  if ($y -eq 1) {
   foreach ($key in @($op.Keys)) {
    if ($key -in 'WcRatio','NetLoans','GrossCredit','OperatingCreditFunding') { continue }
    $op[$key]=$op[$key]*$fy27Weight+$stub[$key]*(1d-$q4Elapsed)/4d
   }
  }
  if ($noFade -and $y -gt 5) {
   $p5=$cashFlows[4]
   $op.Ebit=$op.Revenue*$p5.Margin
   $op.Capex=$op.Revenue*$p5.Capex/$p5.Revenue
   $op.Da=$op.Revenue*$p5.Da/$p5.Revenue
   $op.WcRatio=$p5.Wc/$p5.Revenue
  }
  $taxRate=if ($y -eq 1) { $inputValues.NearTax } else { $inputValues.Tax }
  $matchedLegacyDebt=$decDebt*(1d-$refinancedFraction[$y-1])
  if ($matchedLegacyDebt -gt $debt) { $matchedLegacyDebt=$debt }
  $interest=$matchedLegacyDebt*$existingDebtRate+($debt-$matchedLegacyDebt)*$refinanceRate
  $tax=($op.Ebit-$interest)*$taxRate
  $netIncome=$op.Ebit-$interest-$tax
  $endWc=$op.Revenue*$op.WcRatio
  $endCash=$inputValues.Trapped+$inputValues.MinCash*$op.Revenue/$fy26
  $endCredit=$op.NetLoans
  $deltaWc=$endWc-$wc
  $otherInvestment=$endCash-$cash+$endCredit-$credit
  $netInvestment=$op.Capex-$op.Da+$deltaWc+$otherInvestment
  $borrow=$lever*$netInvestment
  $debt+=$borrow
  $fixed+=$op.Capex-$op.Da
  $owner=$netIncome-$netInvestment+$borrow
  $equity+=$netIncome-$owner
  $assets=$endCash+$fixed+$endWc+$endCredit+$open.Other
  if ([Math]::Abs($assets-$debt-$equity) -gt 0.000000001d -or $fixed -lt 0d) {
   throw "Operating balance sheet fails for $id period $y"
  }
  $discount*=1d+$rate
  $pv=$owner/$discount
  $pvs+=$pv
  $row=[ordered]@{P=$y}
  foreach ($key in $op.Keys) { $row[$key]=$op[$key] }
  $row.Growth=$op.Revenue/$priorRevenue-1d; $row.Margin=$op.Ebit/$op.Revenue
  $row.Interest=$interest; $row.Tax=$tax; $row.NetIncome=$netIncome
  $row.WcInvestment=$deltaWc; $row.OtherInvestment=$otherInvestment; $row.Investment=$netInvestment
  $row.Borrowing=$borrow; $row.Owner=$owner; $row.Pv=$pv; $row.Cash=$endCash; $row.Fixed=$fixed
  $row.Wc=$endWc; $row.Credit=$endCredit; $row.OtherOperating=$open.Other
  $row.Assets=$assets; $row.Debt=$debt; $row.Equity=$equity
  $cashFlows.Add([pscustomobject]$row)
  $cash=$endCash; $wc=$endWc; $credit=$endCredit; $priorRevenue=$op.Revenue
 }
 $last=$cashFlows[9]
 $g=$inputValues.G
 $return=if ($id -in 'A','B') { $inputValues.MoatReturn } else { $rate }
 $terminalSales=$last.Revenue*(1d+$g)
 $terminalEbit=$last.Ebit*(1d+$g)
 $nopat=$terminalEbit*(1d-$inputValues.Tax)
 $terminalInterest=$debt*$refinanceRate
 $terminalNi=($terminalEbit-$terminalInterest)*(1d-$inputValues.Tax)
 $terminalInvestment=$g/$return*$nopat
 $terminalBorrow=$lever*$terminalInvestment
 $terminalOwner=$terminalNi-$terminalInvestment+$terminalBorrow
 $terminal=$terminalOwner/($rate-$g)
 $terminalPv=$terminal/$discount
 $unfloored=($pvs+$terminalPv+$open.Excess)/$shares
 @{
  Value=[Math]::Max(0d,$unfloored); Unfloored=$unfloored; Annual=$cashFlows
  Pv=$pvs; TerminalPv=$terminalPv; Terminal=$terminal; TerminalSales=$terminalSales
  TerminalEbit=$terminalEbit; Nopat=$nopat; TerminalInterest=$terminalInterest; TerminalNi=$terminalNi
  TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner
  Return=$return; Reinvestment=$g/$return; Fiscal26=$fy26; Quarter4=$stub.Revenue/4d
  Q4Tmd=($stub.Revenue-$stub.Direct)/4d; Q4Ebit=$stub.Ebit/4d
 }
}

function Get-Weighted([decimal]$rate,[bool]$noBorrow,[bool]$noFade) {
 $sum=0d
 foreach ($id in $prob.Keys) { $sum+=$prob[$id]*(Get-Value $id $rate $noBorrow $noFade).Value }
 $sum
}

if ($Mode -eq 'Scan') {
 $scan=foreach ($range in $ranges) {
  $key=$range.Key
  $saved=$inputValues[$key]
  $inputValues[$key]=[decimal]$range.Low
  $low=Get-Weighted $r $false $false
  $inputValues[$key]=[decimal]$range.High
  $high=Get-Weighted $r $false $false
  $inputValues[$key]=$saved
  [pscustomobject]@{Key=$key; Low=$range.Low; High=$range.High; ValueLow=$low; ValueHigh=$high; Spread=[Math]::Abs($high-$low); Base=$saved}
 }
 $scan | Sort-Object Spread -Descending | ConvertTo-Csv -NoTypeInformation
 return
}
$base=@{}
$weighted=0d
foreach ($id in $prob.Keys) {
 $base[$id]=Get-Value $id $r $false $false
 $weighted+=$prob[$id]*$base[$id].Value
 if ($Mode -eq 'Audit' -and $id -ne 'E') {
  $base[$id].Annual | Export-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") -NoTypeInformation -Encoding utf8
 }
}
$opening=Get-Opening
$capital24=$roicEquity[0]+$roicDebt[0]-$roicCash[0]-$roicStrategic[0]+$roicOperatingReserve
$capital25=$roicEquity[1]+$roicDebt[1]-$roicCash[1]-$roicStrategic[1]+$roicOperatingReserve
$roic25=$roicEbit*(1d-$inputValues.Tax)/(($capital24+$capital25)/2d)
$roicTtm=$ttmEbit*(1d-$inputValues.Tax)/(($capital25+$opening.Invested)/2d)
'r={0:P4}; L={1:P4}; excess={2:N4}; SeptIC={3:N4}; valuationCash={4:N4}; opening debt={5:N4}; Q4 elapsed={6:P2}; shares={7:N9}; weighted={8:N4}' -f $r,$opening.L,$opening.Excess,$opening.Invested,$decCash,$decDebt,$q4Elapsed,$shares,$weighted
'Historical ROIC FY25 {0:P2}, TTM {1:P2}; FY24 capital {2:N3}, FY25 capital {3:N3}; dividend payable {4:N4}' -f $roic25,$roicTtm,$capital24,$capital25,$detachedDividend
'Opening cash {0:N3}, fixed {1:N3}, WC {2:N3}, net credit {3:N3}, other {4:N3}, debt {5:N3}, equity {6:N3}' -f $opening.Required,$decFixed,$decWc,$decNetCredit,$opening.Other,$decDebt,$opening.Equity
'Q4 sales {0:N3}; FY26 sales {1:N3}; FY27 fraction {2:P4}; Q4 TMD {3:N3}; Q4 EBIT {4:N3}' -f $base.A.Quarter4,$base.A.Fiscal26,$fy27Weight,$base.A.Q4Tmd,$base.A.Q4Ebit
'| ID | Base | Unfloored | r +100 bp | r -100 bp | No new borrowing | Pre-fade ratios | PV explicit | PV terminal | Terminal owner CF |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $prob.Keys) {
 $v=$base[$id]
 $up=(Get-Value $id ($r+0.01d) $false $false).Value
 $down=(Get-Value $id ($r-0.01d) $false $false).Value
 $nob=(Get-Value $id $r $true $false).Value
 $nf=(Get-Value $id $r $false $true).Value
 '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N3} | {8:N3} | {9:N3} |' -f $id,$v.Value,$v.Unfloored,$up,$down,$nob,$nf,$v.Pv,$v.TerminalPv,$v.TerminalOwner
}
'Weighted sensitivities {0:N3}, {1:N3}, {2:N3}, {3:N3}' -f (Get-Weighted ($r+0.01d) $false $false),(Get-Weighted ($r-0.01d) $false $false),(Get-Weighted $r $true $false),(Get-Weighted $r $false $true)
foreach ($id in 'A','B','C','D') {
 $v=$base[$id]
 "# $id"
 '| P | Growth | Branded | PSP | Other | Rev. | Direct costs | Overhead | EBIT | Margin | Interest | Tax | NI | D&A | Capex | Delta WC | Other inv. | Borrow | Owner CF | PV |'
 '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
 foreach ($row in $v.Annual) {
  $overhead=$row.Revenue-$row.Direct-$row.Ebit
  '| {0} | {1:P1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:P2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} | {15:N2} | {16:N2} | {17:N2} | {18:N2} | {19:N2} |' -f $row.P,$row.Growth,$row.Brand,$row.Psp,$row.Other,$row.Revenue,$row.Direct,$overhead,$row.Ebit,$row.Margin,$row.Interest,$row.Tax,$row.NetIncome,$row.Da,$row.Capex,$row.WcInvestment,$row.OtherInvestment,$row.Borrowing,$row.Owner,$row.Pv
 }
 'Terminal sales {0:N3}; EBIT {1:N3}; NOPAT {2:N3}; interest {3:N3}; NI {4:N3}; net investment {5:N3}; borrowing {6:N3}; owner {7:N3}; TV {8:N3}; R {9:P2}; share re-invested {10:P2}' -f $v.TerminalSales,$v.TerminalEbit,$v.Nopat,$v.TerminalInterest,$v.TerminalNi,$v.TerminalInvestment,$v.TerminalBorrow,$v.TerminalOwner,$v.Terminal,$v.Return,$v.Reinvestment
 'P5 vs research {0:P2}; P10 vs research {1:P2}' -f ($v.Annual[4].Revenue/$sizes[$id][0]-1d),($v.Annual[9].Revenue/$sizes[$id][1]-1d)
 '| P | Required cash | Net fixed assets | WC | Net credit | Other op. | Net operating capital | Debt | Equity |'
 '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
 foreach ($row in $v.Annual) {
  '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} |' -f $row.P,$row.Cash,$row.Fixed,$row.Wc,$row.Credit,$row.OtherOperating,$row.Assets,$row.Debt,$row.Equity
 }
}

