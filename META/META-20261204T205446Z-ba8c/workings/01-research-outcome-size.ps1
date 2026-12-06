$ErrorActionPreference = 'Stop'
# DAP in billions, ad revenue per daily person in USD, other inputs in USD billions.
$market2026 = [decimal]1300
$growth = [decimal]0.05
$outcomes = [ordered]@{
    A = @{ Probability = [decimal]0.45; Year5 = [decimal[]]@(4,91,22,4); Year10 = [decimal[]]@(4.3,116,40,6) }
    B = @{ Probability = [decimal]0.20; Year5 = [decimal[]]@(4.2,98,40,8); Year10 = [decimal[]]@(4.65,133,80,22) }
    C = @{ Probability = [decimal]0.15; Year5 = [decimal[]]@(3.6,83,12,4); Year10 = [decimal[]]@(3.45,93,25,4) }
    D = @{ Probability = [decimal]0.10; Year5 = [decimal[]]@(4,70,12,3); Year10 = [decimal[]]@(4.2,80,26,3) }
    E = @{ Probability = [decimal]0.09; Year5 = [decimal[]]@(3.9,83,13,3); Year10 = [decimal[]]@(4.25,100,25,4) }
    F = @{ Probability = [decimal]0.01 }
}
$market2036 = $market2026
1..10 | ForEach-Object { $market2036 *= 1 + $growth }
$probability = [decimal]0
foreach ($id in $outcomes.Keys) {
    $scenario = $outcomes[$id]
    $probability += $scenario.Probability
    if ($scenario.ContainsKey('Year5')) {
        $first = $scenario.Year5
        $last = $scenario.Year10
        $revenue5 = $first[0]*$first[1] + $first[2] + $first[3]
        $ads10 = $last[0]*$last[1]
        $revenue10 = $ads10 + $last[2] + $last[3]
        '{0}: P5 {1:N1}; P10 {2:N1}; P10 ads {3:N1}; share {4:P1}' -f $id,$revenue5,$revenue10,$ads10,($ads10/$market2036)
    }
}
if ($probability -ne [decimal]1) { throw "Probabilities add to $probability" }
'Market P10 USD bn: {0:N1}; probability total: {1:N2}' -f $market2036,$probability
