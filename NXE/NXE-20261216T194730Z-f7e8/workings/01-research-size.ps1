$ErrorActionPreference = 'Stop'

# Prices are real US dollars per pound. Volumes are million pounds.
$startVolume = [decimal]81273 * [decimal]2204.62262185 / [decimal]1000000 # WNA requirements
$observedSpot = [decimal]89.78 # Cameco, 2026-11-30
$troughPriceFactor = [decimal]0.55
$troughVolumeFactor = [decimal]0.90
$period10PriceFactor = [decimal]0.90
$outcomes = @(
    [pscustomobject]@{ Id='A'; Probability=[decimal]0.30; Price=85; P5=22; P7=29; P10=[decimal]16.5; Market=325 }
    [pscustomobject]@{ Id='B'; Probability=[decimal]0.15; Price=60; P5=22; P7=29; P10=[decimal]16.5; Market=250 }
    [pscustomobject]@{ Id='C'; Probability=[decimal]0.15; Price=110; P5=22; P7=29; P10=[decimal]16.5; Market=390 }
    [pscustomobject]@{ Id='D'; Probability=[decimal]0.15; Price=85; P5=0; P7=14; P10=20; Market=325 }
    [pscustomobject]@{ Id='E'; Probability=[decimal]0.10; Price=85; P5=22; P7=29; P10=25; Market=325 }
    [pscustomobject]@{ Id='F'; Probability=[decimal]0.06; Price=85; P5=0; P7=0; P10=0; Market=325 }
    [pscustomobject]@{ Id='G'; Probability=[decimal]0.04; Price=85; P5=0; P7=0; P10=0; Market=325 }
    [pscustomobject]@{ Id='H'; Probability=[decimal]0.05; Price=85; P5=0; P7=0; P10=12; Market=325 }
)

function Get-AnnualGrowth([decimal]$first, [decimal]$last, [int]$periods) {
    if ($first -eq 0) { return 'n/m' }
    $target = $last / $first
    $low = [decimal]0
    $high = [decimal]2
    if ($target -gt $high) { $high = $target }
    for ($attempt = 0; $attempt -lt 80; $attempt++) {
        $mid = ($low + $high) / 2
        $compound = [decimal]1
        for ($year = 1; $year -le $periods; $year++) { $compound *= $mid }
        if ($compound -lt $target) { $low = $mid } else { $high = $mid }
    }
    return ('{0:P1}' -f (($low + $high) / 2 - 1))
}

if ((Get-AnnualGrowth 100 121 2) -ne ('{0:P1}' -f [decimal]0.10)) { throw 'Growth calculation check failed.' }
$probabilitySum = [decimal]0
Write-Output ('Current equivalent market: {0:F1} million pounds, USD {1:F2} billion at latest verified spot' -f $startVolume, ($startVolume * $observedSpot / 1000))
Write-Output ('| ID | P5 US$M | P7 at trough US$M | P10 US$M | P10 market Mlb | P10 market US$bn | P10 share | P5-P10 growth |')
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $revenue5 = [decimal]$outcome.P5 * [decimal]$outcome.Price
    $revenue7 = [decimal]$outcome.P7 * [decimal]$outcome.Price * $troughPriceFactor * $troughVolumeFactor
    $price10 = [decimal]$outcome.Price * $period10PriceFactor
    $revenue10 = [decimal]$outcome.P10 * $price10
    $marketRevenue10 = [decimal]$outcome.Market * $price10 / 1000
    $marketShare10 = [decimal]$outcome.P10 / [decimal]$outcome.Market
    $growth = Get-AnnualGrowth $revenue5 $revenue10 5
    Write-Output ('| {0} | {1:F1} | {2:F1} | {3:F1} | {4} | {5:F2} | {6:P1} | {7} |' -f
        $outcome.Id, $revenue5, $revenue7, $revenue10, $outcome.Market, $marketRevenue10, $marketShare10, $growth)
}
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
Write-Output ('Probability sum: {0:F2}' -f $probabilitySum)
