# Input figures are sourced historical data, except the expressly judgmental size rows.
$rails = @(
 @{Cycle='Rail 2019-20'; PeakRevenue=23515; TroughRevenue=20869; PeakProfit=8071; TroughProfit=7740; PeerPeak=0; PeerTrough=0}
 @{Cycle='Rail 2022-23'; PeakRevenue=25888; TroughRevenue=23876; PeakProfit=8600; TroughProfit=7399; PeerPeak=25888+24875+14853+12745; PeerTrough=23876+24119+14657+12156}
)
$insurers = @(
 @{Cycle='GEICO 2016-17'; Revenue=25484,29426; Profit=462,-310}
 @{Cycle='GEICO 2020-22'; Revenue=35093,37706,38984; Profit=3428,1259,-1880}
)
$pastBuybacks = @(
 @{Year=2023; SpendMillions=9171; ClassA=11667; ClassB=9875568}
 @{Year=2024; SpendMillions=2918; ClassA=4787; ClassB=0}
)
$common = [ordered]@{
 GEICO = 56,69
 Primary = 23,29
 Reinsurance = 30,37
 InsuranceInvestment = 17,19
 BNSF = 29,34
 BHE = 33,43
 Manufacturing = 106,130
 ServiceRetail = 55,67
 McLane = 59,69
 Pilot = 45,49
 CorporateResidual = 2,3
}
$outcomes = @(
 @{ID='A'; Probability='0.55'; Adds5=0; Adds10=0; Autos=38; Power=147}
 @{ID='B'; Probability='0.20'; Adds5=30; Adds10=80; Autos=38; Power=147}
 @{ID='C'; Probability='0.15'; Adds5=-11; Adds10=-23; Autos=25; Power=147}
 @{ID='D'; Probability='0.07'; Adds5=-2; Adds10=-8; Autos=38; Power=121}
 @{ID='E'; Probability='0.02'; Adds5=-9; Adds10=-15; Autos=38; Power=88}
 @{ID='F'; Probability='0.01'; Adds5=$null; Adds10=$null}
)
$marketAutos = [decimal]310
$marketPower = [decimal]5100

foreach ($row in $rails) {
 $high = [decimal]100 * $row.PeakProfit / $row.PeakRevenue
 $low = [decimal]100 * $row.TroughProfit / $row.TroughRevenue
 [pscustomobject]@{Cycle=$row.Cycle; PeakMargin=$high; TroughMargin=$low; Average=($high+$low)/2; RevenueChangePct=[decimal]100*($row.TroughRevenue-$row.PeakRevenue)/$row.PeakRevenue; PeerPeak=$row.PeerPeak; PeerTrough=$row.PeerTrough}
}
foreach ($row in $insurers) {
 $margins = @(for ($i=0; $i -lt $row.Revenue.Count; $i++) { [decimal]100 * $row.Profit[$i] / $row.Revenue[$i] })
 [decimal]$total = 0
 foreach ($margin in $margins) { $total += $margin }
 [pscustomobject]@{Cycle=$row.Cycle; PeakMargin=$margins[0]; TroughMargin=$margins[-1]; Average=$total/$margins.Count}
}
foreach ($row in $pastBuybacks) {
 [pscustomobject]@{Year=$row.Year; AvgUSDAcrossClasses=[decimal]1000000*$row.SpendMillions/(1500*$row.ClassA+$row.ClassB)}
}
[decimal]$base5 = 0
[decimal]$base10 = 0
foreach ($row in $common.Values) {
 $base5 += $row[0]
 $base10 += $row[1]
}
[decimal]$probabilitySum = 0
foreach ($row in $outcomes) {
 $probabilitySum += [decimal]$row.Probability
 if ($null -eq $row.Adds5) {
  [pscustomobject]@{ID=$row.ID; Probability=$row.Probability; Period5USDbn='N/A'; Period10USDbn='N/A'; AutoPct='N/A'; PowerPct='N/A'}
 } else {
  [pscustomobject]@{ID=$row.ID; Probability=$row.Probability; Period5USDbn=$base5+$row.Adds5; Period10USDbn=$base10+$row.Adds10; AutoPct=[decimal]100*$row.Autos/$marketAutos; PowerPct=[decimal]100*$row.Power/$marketPower}
 }
}
if ($probabilitySum -ne 1) { throw "Probability sum: $probabilitySum" }
"Probability sum is $probabilitySum"

