$ErrorActionPreference = 'Stop'
# USD millions. Each product entry is annual patients, net price ($m), and reported revenue fraction.
# ATTR gross booking is a provisional principal presentation. Partner's profit share is an operating cost.
$baselineRevenue = [decimal]52.887
$revenueFY23 = [decimal]36.275
$revenueFY25 = [decimal]67.671
$marketNow = @{ HAE = [decimal]3500; ATTR = [decimal]12000; PN = [decimal]1500 }
$marketP10 = @{ HAE = [decimal]5000; ATTR = [decimal]24000; PN = [decimal]2500 }
$probs = [ordered]@{ A = [decimal]0.35; B = [decimal]0.30; C = [decimal]0.10; D = [decimal]0.06; E = [decimal]0.08; F = [decimal]0.06; G = [decimal]0.03; H = [decimal]0.02 }
$hae5 = @(950, [decimal]0.800, [decimal]1)
$hae10 = @(525, [decimal]0.800, [decimal]1)
$pn5 = @(250, [decimal]0.480, [decimal]1)
$pn10 = @(250, [decimal]0.450, [decimal]1)
$cases = [ordered]@{
    A = @{ P5 = @{ HAE = $hae5 }; P10 = @{ HAE = $hae10 }; Market = 'HAE' }
    B = @{ P5 = @{ HAE = $hae5; CM = @(2200, [decimal]0.525, [decimal]1); PN = $pn5 }; P10 = @{ HAE = $hae10; CM = @(2800, [decimal]0.475, [decimal]1); PN = $pn10 }; Market = 'ATTR' }
    C = @{ P5 = @{ HAE = $hae5; PN = $pn5 }; P10 = @{ HAE = $hae10; PN = $pn10 }; Market = 'HAE' }
    D = @{ P5 = @{ HAE = @(280, [decimal]0.650, [decimal]0.25) }; P10 = @{ HAE = @(180, [decimal]0.650, [decimal]0.25) }; Market = 'HAE' }
    E = @{ P5 = @{ CM = @(1650, [decimal]0.525, [decimal]1); PN = @(220, [decimal]0.480, [decimal]1) }; P10 = @{ CM = @(2800, [decimal]0.475, [decimal]1); PN = $pn10 }; Market = 'ATTR' }
    G = @{ P5 = @{ PN = $pn5 }; P10 = @{ PN = $pn10 }; Market = 'PN' }
}

function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $lo = [decimal]0
    $hi = [decimal]100
    $target = $end / $start
    for ($step = 0; $step -lt 70; $step++) {
        $mid = ($lo + $hi) / [decimal]2
        $power = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $power *= $mid }
        if ($power -lt $target) { $lo = $mid } else { $hi = $mid }
    }
    return ($mid - [decimal]1) * [decimal]100
}

function Get-Sales($products, [bool]$endMarket) {
    $out = [decimal]0
    foreach ($entry in $products.Values) {
        $gross = [decimal]$entry[0] * [decimal]$entry[1]
        if ($endMarket) { $out += $gross } else { $out += $gross * [decimal]$entry[2] }
    }
    return $out
}

if ([decimal]::Round((Get-Cagr 100 121 2), 6) -ne [decimal]10) { throw 'CAGR check failed' }
if ((Get-Sales @{ HAE = @(10, [decimal]0.5, [decimal]0.25) } $false) -ne [decimal]1.25) { throw 'Sales check failed' }
$probSum = [decimal]0
foreach ($p in $probs.Values) { $probSum += $p }
if ($probSum -ne [decimal]1) { throw 'Probabilities do not sum to 1' }
"FY23 to FY25 CAGR: {0:N2}%" -f (Get-Cagr $revenueFY23 $revenueFY25 2)
"FY25 to TTM change: {0:N2}%" -f (($baselineRevenue / $revenueFY25 - 1) * [decimal]100)
'ID | P5 | P10 | TTM-P5 CAGR | TTM-P10 CAGR | P5-P10 CAGR | P10 lead-market share'
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $p5 = Get-Sales $case.P5 $false
    $p10 = Get-Sales $case.P10 $false
    $lead = $case.Market
    $leadProducts = @{}
    foreach ($product in $case.P10.Keys) {
        if ($product -eq $lead -or ($lead -eq 'ATTR' -and $product -in @('CM', 'PN'))) {
            $leadProducts[$product] = $case.P10[$product]
        }
    }
    $share = (Get-Sales $leadProducts $true) / $marketP10[$lead] * [decimal]100
    '{0} | {1:N3} | {2:N3} | {3:N2}% | {4:N2}% | {5:N2}% | {6:N2}%' -f $id, $p5, $p10, (Get-Cagr $baselineRevenue $p5 5), (Get-Cagr $baselineRevenue $p10 10), (Get-Cagr $p5 $p10 5), $share
}
"Probability sum: $probSum"
