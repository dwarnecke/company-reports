$ErrorActionPreference = 'Stop'

# USD billions. Rounded FY25 combined, fully annualized starting revenue.
$baseRevenue = [decimal]18.1
$baseMarket = [decimal]300
$marketNominalGrowth = [decimal]0.04
$period5CycleFactor = [decimal]0.95
$outcomes = @(
    @{ ID='A'; Probability=[decimal]0.30; Organic=[decimal]0.05; Perimeter5=[decimal]7; Perimeter10=[decimal]19 }
    @{ ID='B'; Probability=[decimal]0.50; Organic=[decimal]0.035; Perimeter5=[decimal]1; Perimeter10=[decimal]3 }
    @{ ID='C'; Probability=[decimal]0.15; Organic=[decimal]0.015; Perimeter5=[decimal]-2.5; Perimeter10=[decimal]-2.5 }
)
$defaultProbability = [decimal]0.05

function Get-GrownAmount([decimal]$Amount, [decimal]$Growth, [int]$Years) {
    $factor = [decimal]1 + $Growth
    for ($year = 1; $year -le $Years; $year++) { $Amount *= $factor }
    $Amount
}

$market10 = Get-GrownAmount $baseMarket $marketNominalGrowth 10
$probability = $defaultProbability
foreach ($scenario in $outcomes) {
    $probability += $scenario.Probability
    $revenue5 = (Get-GrownAmount $baseRevenue $scenario.Organic 5) * $period5CycleFactor + $scenario.Perimeter5
    $revenue10 = (Get-GrownAmount $baseRevenue $scenario.Organic 10) + $scenario.Perimeter10
    '{0}: P5 USD {1:n2}bn; P10 USD {2:n2}bn; implied market share {3:p1}' -f $scenario.ID, $revenue5, $revenue10, ($revenue10 / $market10)
}
if ($probability -ne [decimal]1) { throw 'Outcome probabilities must sum to one' }
'Period-10 market USD {0:n1}bn; probability total {1:n2}' -f $market10, $probability
