$ErrorActionPreference='Stop'
# This script reproduces the old valuation and the preliminary euro-only subtotal.
# The final coupon bridge is in 03-refute-opening-cash.ps1.
$sourceA = [decimal]1.4*[decimal]0.01625
$sourceB = [decimal]1.0*[decimal]0.005
$spot=[decimal]1.0801
$knownCoupon=($sourceA+$sourceB)*$spot
$base=Import-Csv -LiteralPath '03-refute-independent-values.csv'
$prior=Import-Csv -LiteralPath '02-model-valuation.csv'
$ownerSchedule=Import-Csv -LiteralPath '03-refute-independent-schedules.csv'
$publishedSchedule=Import-Csv -LiteralPath '02-model-schedules.csv'
if($ownerSchedule.Count -ne 70 -or $publishedSchedule.Count -ne 70){throw 'Schedule length'}
$columns=@(
 @('Sales','Revenue'),@('EBIT','EBIT'),@('Interest','Interest'),@('Tax','Tax'),@('NI','NetIncome'),@('DA','DA'),@('Capex','Capex'),
 @('WCInvestment','WCInvestment'),@('OtherInvestment','OtherInvestment'),@('Borrowing','Borrowing'),@('OwnerCF','OwnerCF'),
 @('OperatingAssets','NetAssets'),@('Debt','BookDebt'),@('Equity','BookEquity')
)
for($i=0;$i -lt $ownerSchedule.Count;$i++){
  $a=$ownerSchedule[$i]; $b=$publishedSchedule[$i]
  if($a.ID -ne $b.ID -or $a.Period -ne $b.Period){throw 'Schedule order'}
  foreach($map in $columns){
    if([math]::Abs([decimal]$a.($map[0])-[decimal]$b.($map[1])) -gt [decimal]0.00000001){throw "$($a.ID) $($a.Period) $map"}
  }
}
$weightedNI=[decimal[]]@(0,0);$weightedSales=[decimal[]]@(0,0);$shares=[decimal]14.592305
foreach($b in $base){
  foreach($y in (1,2)){
    $row=$ownerSchedule|Where-Object {$_.ID -eq $b.ID -and $_.Period -eq [string]$y}
    $weightedNI[$y-1]+=[decimal]$row.NI*[decimal]$b.Probability
    $weightedSales[$y-1]+=[decimal]$row.Sales*[decimal]$b.Probability
    if($b.ID -eq 'A'){ "A P$y sales=$($row.Sales) NI=$($row.NI) EPS=$([decimal]$row.NI/$shares)" }
  }
}
for($i=0;$i -lt 2;$i++){ "Weighted P$($i+1) sales=$($weightedSales[$i]) NI=$($weightedNI[$i]) EPS=$($weightedNI[$i]/$shares)" }
$remaining = [decimal]120.96917086-$knownCoupon
"Both scheduled coupons EUR billions=$($sourceA+$sourceB); USD billions=$knownCoupon; adjusted excess=$remaining"
foreach($b in $base) {
  $raw=[decimal]$b.Value-$knownCoupon/$shares
  "$($b.ID) $($b.Value) to $raw cents=$([decimal]::Round($raw,2,[MidpointRounding]::AwayFromZero))"
}
