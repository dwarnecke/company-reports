$ErrorActionPreference='Stop'

# USD billions. See Lululemon FY25 Form 10-K Note 20 and Columbia FY25 Form 10-K Item 8.
$historicalCashTax=@(0.824213d,0.579178d,1.015444d)
$historicalPretax=@(2.175735d,2.576077d,2.238967d)
$columbiaEquity=@(1.780039d,1.710143d)
$columbiaCash=@(0.531869d,0.442028d)
$columbiaShortInvestments=@(0.283608d,0.348766d)
$columbiaEbit=0.207039d
$columbiaTax=0.228d
$columbiaCashReserve=0.25d
$h1Sales=@(3.237982d,0.885490d,0.763762d)
$h1Product=@(1.056829d,0.189631d,0.215464d)
$h1Other=@(0.374666d,0.119882d,0.144563d)
$h1Sga=@(0.938094d,0.221638d,0.259339d)
$h1Corporate=0.771029d
$h1Capex=0.278410d
$augInventory=1.711450d
$fy25LandedCost=3.428031d
$fy25Sales=11.102600d
$fy25Corporate=1.397067d

if ([decimal]::Round((1d/4d)*100d,1) -ne 25d) { throw 'Percent calculation check failed.' }
function Percent([decimal]$Number) { [decimal]::Round($Number*100d,2) }
$cashTaxTotal=0d
$pretaxTotal=0d
$halfSales=0d
for ($i=0;$i -lt 3;$i++) {
    $cashTaxTotal+=$historicalCashTax[$i]
    $pretaxTotal+=$historicalPretax[$i]
    $halfSales+=$h1Sales[$i]
    "FY$(23+$i) cash tax $(Percent ($historicalCashTax[$i]/$historicalPretax[$i]))%"
    "H1 FY26 segment $i refund-excluded product, other COS, SG&A percentages: $(Percent ($h1Product[$i]/$h1Sales[$i])) / $(Percent ($h1Other[$i]/$h1Sales[$i])) / $(Percent ($h1Sga[$i]/$h1Sales[$i]))"
}
"Aggregate cash tax $(Percent ($cashTaxTotal/$pretaxTotal))%"
"Corporate share of revenue in FY25 and H1 FY26: $(Percent ($fy25Corporate/$fy25Sales))% and $(Percent ($h1Corporate/$halfSales))%"
$peerCapital=0d
for ($i=0;$i -lt 2;$i++) {
    $peerCapital += ($columbiaEquity[$i]-$columbiaCash[$i]-$columbiaShortInvestments[$i])/2d
}
$peerNopat=$columbiaEbit*(1d-$columbiaTax)
"Columbia post-rent operating return without and with minimum cash retained: $(Percent ($peerNopat/$peerCapital))% and $(Percent ($peerNopat/($peerCapital+$columbiaCashReserve)))%"
