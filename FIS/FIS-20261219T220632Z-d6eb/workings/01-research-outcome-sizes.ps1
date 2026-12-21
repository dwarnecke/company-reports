# USD billions. Each set lists legacy Banking, Total Issuing, Capital Markets, Corporate.
$base = @([decimal]7.275, [decimal]2.631, [decimal]3.354, [decimal]0.389)
$cases = [ordered]@{
    A = @{ P = [decimal]0.50; Year5 = @(9.10, 3.20, 4.35, 0.15); Year10 = @(11.15, 3.95, 5.65, 0.10) }
    B = @{ P = [decimal]0.20; Year5 = @(10.15, 3.75, 4.55, 0.15); Year10 = @(13.55, 5.25, 6.10, 0.10) }
    C = @{ P = [decimal]0.15; Year5 = @(7.55, 3.20, 4.25, 0.15); Year10 = @(8.10, 3.95, 5.45, 0.10) }
    D = @{ P = [decimal]0.10; Year5 = @(9.10, 2.10, 4.35, 0.15); Year10 = @(11.15, 2.25, 5.65, 0.10) }
    E = @{ P = [decimal]0.04; Year5 = @(6.65, 2.25, 3.60, 0.10); Year10 = @(8.05, 2.90, 4.65, 0.10) }
    F = @{ P = [decimal]0.01 }
}
$usBankingMarket2023 = [decimal]74
$issuerMarket2025 = [decimal]28
$marketGrowth = [decimal]0.04
$additionalInternationalAndInHouse = [decimal]20
$issuerOverlapWithBanking = [decimal]12
$marketBaseRounded = [decimal]120
$jackHenry2021 = [decimal]1.758225
$jackHenry2026 = [decimal]2.544339

function Get-DecimalProduct ([decimal]$factor, [int]$years) {
    $product = [decimal]1
    for ($i = 0; $i -lt $years; $i++) { $product *= $factor }
    $product
}
function Get-Total ($components) {
    $total = [decimal]0
    foreach ($component in $components) { $total += [decimal]$component }
    $total
}
function Get-Growth ([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $low = [decimal]0
    $high = [decimal]2
    for ($step = 0; $step -lt 72; $step++) {
        $mid = ($high + $low) / 2
        if ((Get-DecimalProduct $mid $years) -lt $target) { $low = $mid }
        else { $high = $mid }
    }
    (($low + $high) / 2) - 1
}
if ((Get-DecimalProduct 1.10 2) -ne [decimal]1.21 -or [math]::Abs((Get-Growth 100 121 2) - [decimal]0.10) -gt [decimal]0.000000000001) { throw 'Growth check failed' }
$marketRaw = $usBankingMarket2023 * (Get-DecimalProduct (1 + $marketGrowth) 3) + $issuerMarket2025 * (1 + $marketGrowth) + $additionalInternationalAndInHouse - $issuerOverlapWithBanking
$market10 = $marketBaseRounded * (Get-DecimalProduct (1 + $marketGrowth) 10)
$baseRevenue = Get-Total $base
$marketShareNow = (Get-Total $base[0..1]) / $marketBaseRounded
$probabilityTotal = Get-Total ($cases.Values | ForEach-Object { $_.P })
if ($probabilityTotal -ne 1) { throw "Outcome probabilities sum to $probabilityTotal" }

'Base: {0:N2}; Banking/issuer market raw/rounded/Year 10: {1:N2}/{2:N0}/{3:N2}; current share {4:P2}; probability sum {5}' -f $baseRevenue,$marketRaw,$marketBaseRounded,$market10,$marketShareNow,$probabilityTotal
'Jack Henry FY21-FY26 growth {0:P2}' -f (Get-Growth $jackHenry2021 $jackHenry2026 5)
'ID | Prob | Year 5 | Year 10 | CAGR to 5 | CAGR 5 to 10 | CAGR to 10 | Year 10 banking and issuer share'
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    if (-not $case.Year5) { "$id | $($case.P) | Restructuring"; continue }
    $y5 = Get-Total $case.Year5
    $y10 = Get-Total $case.Year10
    $g5 = Get-Growth $baseRevenue $y5 5
    $glate = Get-Growth $y5 $y10 5
    $g10 = Get-Growth $baseRevenue $y10 10
    $share10 = (Get-Total $case.Year10[0..1]) / $market10
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:P2} | {5:P2} | {6:P2} | {7:P2}' -f $id,$case.P,$y5,$y10,$g5,$glate,$g10,$share10
}


