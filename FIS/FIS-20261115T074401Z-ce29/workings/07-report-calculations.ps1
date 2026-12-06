# FIS report-stage presentation calculations. USD millions unless stated.
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
function D([string]$x){[decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture)}
if((D '9')/(D '4') -ne (D '2.25')){throw 'Decimal arithmetic test failed'}

$totalRevenue=D '10677'
$segments=[ordered]@{
 Banking=[ordered]@{Revenue=D '7285';Prior=D '6892';Profit=D '3165'}
 CapitalMarkets=[ordered]@{Revenue=D '3196';Prior=D '2979';Profit=D '1657'}
 Corporate=[ordered]@{Revenue=D '196';Prior=D '256';Profit=D '-491'}
}
foreach($name in $segments.Keys){
 $s=$segments[$name]
 $share=$s.Revenue/$totalRevenue
 $growth=($s.Revenue/$s.Prior)-(D '1')
 $margin=$s.Profit/$s.Revenue
 "$name | share=$([math]::Round($share*100,2))% | growth=$([math]::Round($growth*100,2))% | margin=$([math]::Round($margin*100,2))%"
}

$outcomes=@(
 [ordered]@{P=D '.15';V=D '62.80'},
 [ordered]@{P=D '.17';V=D '76.22'},
 [ordered]@{P=D '.38';V=D '60.89'},
 [ordered]@{P=D '.20';V=D '43.42'},
 [ordered]@{P=D '.08';V=D '24.59'},
 [ordered]@{P=D '.02';V=D '0.00'}
)
$prob=D '0';$weighted=D '0'
foreach($o in $outcomes){$prob+=$o.P;$weighted+=$o.P*$o.V}
if($prob-ne(D '1')){throw "Probability sum $prob"}
"Displayed outcome weighted value=$weighted; rounded cents=$([math]::Round($weighted,2)); report whole dollar=$([math]::Round($weighted,0))"

$quote=D '29.54'
"Quote=$quote; report whole dollar=$([math]::Round($quote,0))"
