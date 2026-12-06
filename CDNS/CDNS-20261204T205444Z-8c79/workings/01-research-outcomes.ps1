$ErrorActionPreference = 'Stop'

# USD billions. All scenario scale and market inputs are judgment. TTM is filed-derived.
# Revenue arrays ordered Core EDA, Semiconductor IP, System Design and Analysis.
$ttmRevenue = [decimal]6.132096
$marketBase = [decimal]18.5
$scenarios = [ordered]@{
    A = @{ Name = 'Qualified Flow'; Probability = [decimal]0.55; Year5 = @(6.8d, 1.45d, 2.25d); Year10 = @(9.3d, 2.3d, 3.9d); CommercialMarket = 37.5d; InternalAlternatives = 3.5d }
    B = @{ Name = 'Paid System Platform'; Probability = [decimal]0.20; Year5 = @(8.4d, 1.9d, 2.7d); Year10 = @(13.1d, 3.3d, 5.6d); CommercialMarket = 48.0d; InternalAlternatives = 5.0d }
    C = @{ Name = 'Portable Toolchain'; Probability = [decimal]0.10; Year5 = @(5.1d, 1.05d, 1.75d); Year10 = @(5.8d, 1.6d, 3.1d); CommercialMarket = 34.5d; InternalAlternatives = 4.5d }
    D = @{ Name = 'China Separation'; Probability = [decimal]0.09; Year5 = @(5.8d, 1.15d, 2.25d); Year10 = @(8.2d, 1.8d, 3.4d); CommercialMarket = 37.0d; InternalAlternatives = 4.0d }
    F = @{ Name = 'Rival Standard'; Probability = [decimal]0.05; Year5 = @(5.5d, 1.2d, 2.1d); Year10 = @(7.2d, 1.65d, 3.35d); CommercialMarket = 40.0d; InternalAlternatives = 3.5d }
    E = @{ Name = 'Balance Sheet Failure'; Probability = [decimal]0.01 }
}

function Add-Decimals([decimal[]] $Values) {
    [decimal] $sum = 0
    foreach ($value in $Values) { $sum += $value }
    $sum
}
function Get-AnnualGrowth([decimal] $Start, [decimal] $End, [int] $Years) {
    [decimal] $lower = -0.99
    [decimal] $upper = 1
    for ($step = 0; $step -lt 45; $step++) {
        $middle = ($lower + $upper) / 2
        $total = $Start
        for ($year = 0; $year -lt $Years; $year++) { $total *= (1 + $middle) }
        if ($total -lt $End) { $lower = $middle } else { $upper = $middle }
    }
    ($lower + $upper) / 2
}
if ((Add-Decimals @(0.1d, 0.2d)) -ne 0.3d -or [decimal]::Round((Get-AnnualGrowth 100 121 2), 6) -ne 0.1d) {
    throw 'Known decimal calculation failed.'
}
$probabilities = Add-Decimals @($scenarios.Values | ForEach-Object { $_.Probability })
if ($probabilities -ne 1) { throw 'Probabilities must sum to one.' }
'Probability sum: {0:N2}' -f $probabilities
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    if (-not $case.ContainsKey('Year5')) { continue }
    $y5 = Add-Decimals $case.Year5
    $y10 = Add-Decimals $case.Year10
    $relevantSales = $case.Year10[0] + $case.Year10[1]
    $market = $case.CommercialMarket + $case.InternalAlternatives
    '{0}: P5 ${1:N1}bn, P10 ${2:N1}bn; matching sales ${3:N1}bn / market ${4:N1}bn = {5:P1}; revenue CAGR {6:P1} to P5, {7:P1} P5 to P10; commercial market CAGR {8:P1}' -f $id, $y5, $y10, $relevantSales, $market, ($relevantSales / $market), (Get-AnnualGrowth $ttmRevenue $y5 5), (Get-AnnualGrowth $y5 $y10 5), (Get-AnnualGrowth $marketBase $case.CommercialMarket 10)
}
