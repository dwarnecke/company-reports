# Judgment inputs. Seats in millions of annual workflow equivalents.
# Revenue in USD billions, annual Adobe revenue per workflow in USD.
$creativeMarket = [decimal]125
$documentMarket = [decimal]500
$ttmRevenue = [decimal]25.970
$paths = @(
    @{ ID='A'; Probability=0.20; P5Creative=22; P5Documents=9.5; P5Experience=12.5; P5Legacy=0.15; CreativeUnits=46; CreativeYield=700; DocumentUnits=95; DocumentYield=180; P10Experience=22; P10Legacy=0.10 }
    @{ ID='B'; Probability=0.45; P5Creative=17.5; P5Documents=8.5; P5Experience=8.7; P5Legacy=0.15; CreativeUnits=35; CreativeYield=600; DocumentUnits=92; DocumentYield=130; P10Experience=11; P10Legacy=0.10 }
    @{ ID='C'; Probability=0.20; P5Creative=9.2; P5Documents=6.6; P5Experience=7.5; P5Legacy=0.15; CreativeUnits=15; CreativeYield=490; DocumentUnits=60; DocumentYield=100; P10Experience=9; P10Legacy=0.10 }
    @{ ID='D'; Probability=0.09; P5Creative=16.8; P5Documents=8.1; P5Experience=5.1; P5Legacy=0.15; CreativeUnits=32; CreativeYield=570; DocumentUnits=90; DocumentYield=130; P10Experience=3.7; P10Legacy=0.10 }
    @{ ID='E'; Probability=0.05; P5Creative=9; P5Documents=6.5; P5Experience=5; P5Legacy=0.15; CreativeUnits=14; CreativeYield=430; DocumentUnits=55; DocumentYield=100; P10Experience=2.8; P10Legacy=0.10 }
)
$distressProbability = [decimal]0.01

$totalProbability = $distressProbability
foreach ($path in $paths) {
    $totalProbability += [decimal]$path.Probability
    $period5 = [decimal]$path.P5Creative + [decimal]$path.P5Documents + [decimal]$path.P5Experience + [decimal]$path.P5Legacy
    $creative = [decimal]$path.CreativeUnits * [decimal]$path.CreativeYield / 1000
    $documents = [decimal]$path.DocumentUnits * [decimal]$path.DocumentYield / 1000
    $period10 = $creative + $documents + [decimal]$path.P10Experience + [decimal]$path.P10Legacy
    $creativeShare = [decimal]$path.CreativeUnits / $creativeMarket
    $documentShare = [decimal]$path.DocumentUnits / $documentMarket
    $combinedShare = ([decimal]$path.CreativeUnits + [decimal]$path.DocumentUnits) / ($creativeMarket + $documentMarket)
    if ($creative + $documents -le $period10 / 2) { throw "Market does not cover most revenue in $($path.ID)." }
    Write-Output ('{0} | probability {1:N2} | P5 {2:N2} | P10 {3:N2} | P10 creation {4:N2} | P10 documents {5:N2} | shares {6:P1}, {7:P1}, combined {8:P1} | P10 / TTM {9:N2}x' -f $path.ID,[decimal]$path.Probability,$period5,$period10,$creative,$documents,$creativeShare,$documentShare,$combinedShare,($period10 / $ttmRevenue))
}
if ($totalProbability -ne [decimal]1) { throw "Incorrect probability total: $totalProbability." }
Write-Output "Outcome probabilities including distress sum to $totalProbability."

