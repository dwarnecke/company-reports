$baseRevenue = [decimal]52.887
$base2025 = [decimal]67.671
$base2023 = [decimal]36.275
$markets = @{
    HAE = @(4500, 7500)
    ATTR = @(12000, 20000)
    PN = @(1500, 2400)
}
# Pairs are annual treatments and blended net USD millions per treatment.
$hae = @(@(900, '0.90'), @(700, '0.75'))
$cmDual = @(@(1800, '0.52'), @(5000, '0.45'))
$pnDual = @(@(500, '0.45'), @(900, '0.40'))
$cmPivot = @(@(850, '0.52'), @(4300, '0.45'))
$pnPivot = @(@(450, '0.45'), @(800, '0.40'))
$pnSolo = @(@(400, '0.45'), @(700, '0.40'))
$haeRights = @(@(200, '0.65'), @(300, '0.60'))
$licensedHaeProductSales = @(200, 350)
$royaltyRate = [decimal]0.20
$probabilities = [ordered]@{ A='0.30'; B='0.15'; C='0.25'; D='0.10'; E='0.05'; F='0.05'; G='0.10' }

function Get-ProductRevenue($pair) {
    return [decimal]$pair[0] * [decimal]$pair[1]
}

function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $low = [decimal]0
    $high = [decimal]10
    for ($iteration = 0; $iteration -lt 60; $iteration++) {
        $factor = ($low + $high) / 2
        $product = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $product *= $factor }
        if ($product -lt $target) { $low = $factor } else { $high = $factor }
    }
    return (($low + $high) / 2) - 1
}

if ([decimal]::Round((Get-Cagr 100 121 2), 8) -ne [decimal]0.1 -or (Get-ProductRevenue @(4, '0.25')) -ne 1) {
    throw 'Known arithmetic check failed.'
}
$totalProbability = [decimal]0
foreach ($probability in $probabilities.Values) { $totalProbability += [decimal]$probability }
if ($totalProbability -ne 1) { throw 'Probabilities do not sum to 1.' }

$periods = @(0, 1)
$amounts = [ordered]@{ A=@(); B=@(); C=@(); D=@(); E=@(); F=@() }
foreach ($period in $periods) {
    $haeSales = Get-ProductRevenue $hae[$period]
    $cmDualSales = Get-ProductRevenue $cmDual[$period]
    $pnDualSales = Get-ProductRevenue $pnDual[$period]
    $cmPivotSales = Get-ProductRevenue $cmPivot[$period]
    $pnPivotSales = Get-ProductRevenue $pnPivot[$period]
    $pnSoloSales = Get-ProductRevenue $pnSolo[$period]
    $haeRightsDirect = Get-ProductRevenue $haeRights[$period]
    $haeRightsRoyalties = [decimal]$licensedHaeProductSales[$period] * $royaltyRate
    $amounts.A += $haeSales + $cmDualSales + $pnDualSales
    $amounts.B += $haeSales + $pnDualSales
    $amounts.C += $haeSales
    $amounts.D += $cmPivotSales + $pnPivotSales
    $amounts.E += $pnSoloSales
    $amounts.F += $haeRightsDirect + $haeRightsRoyalties
}

'Known checks passed. Probabilities sum to {0:N2}.' -f $totalProbability
'Historical collaboration CAGR FY2023–FY2025 {0:P1}, FY2025 to latest TTM level change {1:P1}.' -f (Get-Cagr $base2023 $base2025 2), (($baseRevenue / $base2025) - 1)
'| ID | Period-5 revenue ($m) | Period-10 revenue ($m) | P0–P5 CAGR | P0–P10 CAGR | P5–P10 CAGR | P10 market share |'
'|---|---:|---:|---:|---:|---:|---:|'
$haeP10 = Get-ProductRevenue $hae[1]
$haeRightsP10 = (Get-ProductRevenue $haeRights[1]) + [decimal]$licensedHaeProductSales[1]
$marketShares = @{
    A = ($amounts.A[1] - $haeP10) / [decimal]$markets.ATTR[1]
    B = $haeP10 / [decimal]$markets.HAE[1]
    C = $haeP10 / [decimal]$markets.HAE[1]
    D = $amounts.D[1] / [decimal]$markets.ATTR[1]
    E = $amounts.E[1] / [decimal]$markets.PN[1]
    F = $haeRightsP10 / [decimal]$markets.HAE[1]
}
foreach ($id in $amounts.Keys) {
    $p5, $p10 = $amounts[$id]
    '| {0} | {1:N1} | {2:N1} | {3:P1} | {4:P1} | {5:P1} | {6:P1} |' -f $id, $p5, $p10, (Get-Cagr $baseRevenue $p5 5), (Get-Cagr $baseRevenue $p10 10), (Get-Cagr $p5 $p10 5), $marketShares[$id]
}
