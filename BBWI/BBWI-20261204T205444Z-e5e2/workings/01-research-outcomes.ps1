$ErrorActionPreference = 'Stop'

# USD billions except price per retail pack. All market construction and
# outcome sizes are judgments. The bath and shower base is a sourced forecast.
$bathAndShower = [decimal]9.7
$personalFragrance = [decimal]12.0
$homeFragrance = [decimal]6.0
$adjacentBodyAndHand = [decimal]4.0
$marketGrowth = [decimal]0.04
$marketDollarsPerPack = [decimal]8.50
$marketYears = 10

$outcomes = @(
    @{ Id = 'A'; Probability = 0.50; P5 = @(6.0,1.6,0.4); P10 = @(6.5,2.0,0.5); USRetailFactor = 0.92; USPrice = 9.50 },
    @{ Id = 'B'; Probability = 0.20; P5 = @(5.5,1.5,1.8); P10 = @(5.8,1.9,3.0); USRetailFactor = 0.90; USPrice = 10.00 },
    @{ Id = 'C'; Probability = 0.25; P5 = @(4.3,1.15,0.35); P10 = @(3.5,1.05,0.35); USRetailFactor = 0.95; USPrice = 8.50 },
    @{ Id = 'D'; Probability = 0.05 }
)
$marketDollars = $bathAndShower + $personalFragrance + $homeFragrance + $adjacentBodyAndHand
for ($i = 0; $i -lt $marketYears; $i++) {
    $marketDollars *= (1 + $marketGrowth)
}
$marketPacks = $marketDollars / $marketDollarsPerPack
'Period-10 market: USD {0:N2}bn, {1:N2}bn packs' -f $marketDollars, $marketPacks
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += [decimal]$outcome.Probability
    if ($outcome.ContainsKey('P10')) {
        $revenue5 = [decimal]0
        $revenue10 = [decimal]0
        foreach ($amount in $outcome.P5) { $revenue5 += [decimal]$amount }
        foreach ($amount in $outcome.P10) { $revenue10 += [decimal]$amount }
        $companyPacks = $revenue10 * [decimal]$outcome.USRetailFactor / [decimal]$outcome.USPrice
        '{0}: p {1:P0}, year 5 USD {2:N2}bn, year 10 USD {3:N2}bn, US packs {4:N3}bn, share {5:P1}' -f $outcome.Id, $outcome.Probability, $revenue5, $revenue10, $companyPacks, ($companyPacks / $marketPacks)
    }
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }
'Total probability: {0:N2}' -f $totalProbability

