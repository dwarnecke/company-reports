# Duolingo report-stage presentation calculations
# Units: USD millions except shares (millions), per-share values and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$n=6) { [math]::Round($x,$n).ToString("F$n",[Globalization.CultureInfo]::InvariantCulture) }

if (((D '10')/(D '4')) -ne (D '2.5')) { throw 'Decimal smoke test failed.' }

$r=D '0.0927'; $rLow=$r-(D '0.01'); $rHigh=$r+(D '0.01')
$shares=D '50.778260'; $excess=D '1331.197'; $interest=D '3.6684492339641519662813251713'
$df10=D '1'; 1..10 | ForEach-Object { $df10 *= ((D '1')+$r) }
$interestPv=$interest/$r
$interestTailPv=$interestPv/$df10
$interestExplicitPv=$interestPv-$interestTailPv

$rows=@(
 [pscustomobject]@{Id='O1';P=D '0.230';Value=D '168.289976797';Explicit=D '2476.471';TerminalPv=D '4698.231';OldLow=D '198.43';OldHigh=D '145.28';P1Rev=D '1417.518';P5Rev=D '2309.416';P10Rev=D '3103.996';TermRev=D '3197.116';P1Ocf=D '179.516';P5Ocf=D '397.723';P10Ocf=D '695.494';TermOcf=D '714.844';P1Pv=D '164.287';P5Pv=D '255.315';P10Pv=D '286.605';G=D '0.030';Reinv=D '0.0510';Ronic=D '0.5885'},
 [pscustomobject]@{Id='O2';P=D '0.390';Value=D '136.762937088';Explicit=D '2014.428';TerminalPv=D '3559.386';OldLow=D '159.50';OldHigh=D '119.05';P1Rev=D '1386.107';P5Rev=D '2103.354';P10Rev=D '2813.509';TermRev=D '2897.915';P1Ocf=D '165.952';P5Ocf=D '329.308';P10Ocf=D '526.949';TermOcf=D '541.567';P1Pv=D '151.873';P5Pv=D '211.396';P10Pv=D '217.150';G=D '0.030';Reinv=D '0.0542';Ronic=D '0.5531'},
 [pscustomobject]@{Id='O3';P=D '0.250';Value=D '85.635908552';Explicit=D '1218.937';TerminalPv=D '1758.735';OldLow=D '96.02';OldHigh=D '76.62';P1Rev=D '1333.754';P5Rev=D '1715.452';P10Rev=D '2052.087';TermRev=D '2103.389';P1Ocf=D '133.459';P5Ocf=D '195.741';P10Ocf=D '274.063';TermOcf=D '288.934';P1Pv=D '122.137';P5Pv=D '125.654';P10Pv=D '112.938';G=D '0.025';Reinv=D '0.0963';Ronic=D '0.2597'},
 [pscustomobject]@{Id='O4';P=D '0.075';Value=D '34.841705244';Explicit=D '101.280';TerminalPv=D '297.151';OldLow=D '35.60';OldHigh=D '32.92';P1Rev=D '1312.813';P5Rev=D '1221.262';P10Rev=D '1263.805';TermRev=D '1282.762';P1Ocf=D '115.312';P5Ocf=D '-26.776';P10Ocf=D '31.755';TermOcf=D '56.028';P1Pv=D '105.529';P5Pv=D '-17.189';P10Pv=D '13.086';G=D '0.015';Reinv=D '0.1790';Ronic=D '0.0838'},
 [pscustomobject]@{Id='O5';P=D '0.050';Value=D '39.882500375';Explicit=D '197.105';TerminalPv=D '457.288';OldLow=D '41.77';OldHigh=D '37.12';P1Rev=D '1281.402';P5Rev=D '1065.218';P10Rev=D '1146.981';TermRev=D '1169.920';P1Ocf=D '82.599';P5Ocf=D '7.403';P10Ocf=D '82.520';TermOcf=D '80.674';P1Pv=D '75.592';P5Pv=D '4.752';P10Pv=D '34.006';G=D '0.020';Reinv=D '0.1359';Ronic=D '0.1472'},
 [pscustomobject]@{Id='O6';P=D '0.005';Value=D '0';Explicit=D '0';TerminalPv=D '0';OldLow=D '0';OldHigh=D '0'}
)

$probSum=D '0'; $weighted=D '0'
foreach($x in $rows){
 $probSum += $x.P; $weighted += $x.P*$x.Value
 if($x.Id -ne 'O6'){
   $x|Add-Member ReportExplicit ($x.Explicit+$interestExplicitPv)
   $x|Add-Member ReportTerminalPv ($x.TerminalPv+$interestTailPv)
   $x|Add-Member EquityValue ($x.Value*$shares)
   $x|Add-Member LowValue ($x.OldLow+($interest/$rLow/$shares))
   $x|Add-Member HighValue ($x.OldHigh+($interest/$rHigh/$shares))
   $x|Add-Member P1Margin ($x.P1Ocf/$x.P1Rev)
   $x|Add-Member P5Margin ($x.P5Ocf/$x.P5Rev)
   $x|Add-Member P10Margin ($x.P10Ocf/$x.P10Rev)
   $x|Add-Member TermMargin ($x.TermOcf/$x.TermRev)
 }
}
if($probSum -ne (D '1')){throw "Probability sum $probSum"}

Write-Output "DF10=$(F $df10 9); INTEREST_PV=$(F $interestPv 9); INTEREST_EXPLICIT_PV=$(F $interestExplicitPv 9); INTEREST_TAIL_PV=$(F $interestTailPv 9)"
foreach($x in $rows){
 if($x.Id -eq 'O6'){ Write-Output 'O6 value=0.000000000'; continue }
 Write-Output ("{0} explicit={1}; terminal_pv={2}; excess={3}; equity={4}; per_share={5}; low_rate={6}; high_rate={7}; margins={8},{9},{10},{11}" -f $x.Id,(F $x.ReportExplicit 6),(F $x.ReportTerminalPv 6),(F $excess 3),(F $x.EquityValue 6),(F $x.Value 9),(F $x.LowValue 6),(F $x.HighValue 6),(F $x.P1Margin 6),(F $x.P5Margin 6),(F $x.P10Margin 6),(F $x.TermMargin 6))
}
Write-Output "PROBABILITY_SUM=$(F $probSum 9); WEIGHTED=$(F $weighted 9); QUOTE_GAP=$(F ((D '160.42')-$weighted) 6)"
