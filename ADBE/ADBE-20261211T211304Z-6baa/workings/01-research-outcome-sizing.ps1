$ErrorActionPreference = 'Stop'

# USD billions unless specified. The FY26 mix comes from Adobe's Dec 9 2026
# Investor Data Sheet and 8-K. Each scenario and market denominator is a judgment.
$baseRevenue = [decimal]'26.642'
$baseGroups = [decimal[]]@(11.89, 7.49, 6.39)
$baseMarket = [decimal[]]@(75, 45, 90)
$scenarios = @(
    @{ID = 'A'; Probability = [decimal]'0.45'; P5 = [decimal[]]@(16, 11, 11, 0.6); P10 = [decimal[]]@(21, 16, 17, 0.5); Market = [decimal[]]@(125, 78, 160)}
    @{ID = 'B'; Probability = [decimal]'0.25'; P5 = [decimal[]]@(20, 13, 13, 0.7); P10 = [decimal[]]@(34, 21, 24, 0.6); Market = [decimal[]]@(145, 90, 180)}
    @{ID = 'C'; Probability = [decimal]'0.25'; P5 = [decimal[]]@(8, 10.5, 9.5, 0.6); P10 = [decimal[]]@(6, 14, 13, 0.5); Market = [decimal[]]@(100, 78, 155)}
    @{ID = 'D'; Probability = [decimal]'0.04'; P5 = [decimal[]]@(12, 6, 5, 0.6); P10 = [decimal[]]@(13, 4.5, 3.5, 0.5); Market = [decimal[]]@(115, 70, 135)}
)
$distressProbability = [decimal]'0.01'
$historicalRevenue = [decimal[]]@(15.785, 19.409, 21.505, 23.769, 26.642)

function Get-Sum([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Get-CompoundGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $lower = [decimal]0
    $upper = [decimal]10
    for ($iteration = 0; $iteration -lt 48; $iteration++) {
        $factor = ($lower + $upper) / [decimal]2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $compounded *= $factor }
        if ($compounded -lt $target) { $lower = $factor } else { $upper = $factor }
    }
    return ($lower + $upper) / [decimal]2 - 1
}

$known = Get-CompoundGrowth 100 ([decimal]'110.25') 2
if ([decimal]::Round($known, 8) -ne [decimal]'0.05') { throw 'Decimal CAGR test failed.' }

$probability = $distressProbability
foreach ($scenario in $scenarios) { $probability += $scenario.Probability }
if ($probability -ne [decimal]1) { throw "Probabilities must sum to 1.0, got $probability." }

$baseMatchedRevenue = Get-Sum $baseGroups
$baseTotalMarket = Get-Sum $baseMarket
'Probability sum: {0:F2}' -f $probability
'FY26 matched market share: {0:P2}; C/P/CXO: {1:P2}/{2:P2}/{3:P2}' -f ($baseMatchedRevenue / $baseTotalMarket), ($baseGroups[0] / $baseMarket[0]), ($baseGroups[1] / $baseMarket[1]), ($baseGroups[2] / $baseMarket[2])
'Historical Adobe CAGR FY21–26: {0:P2}; FY23–26: {1:P2}' -f (Get-CompoundGrowth $historicalRevenue[0] $historicalRevenue[-1] 5), (Get-CompoundGrowth $historicalRevenue[1] $historicalRevenue[-1] 3)
'Historical Autodesk CAGR FY16–26: {0:P2}' -f (Get-CompoundGrowth ([decimal]'2.50') ([decimal]'7.206') 10)

$rows = foreach ($scenario in $scenarios) {
    $total5 = Get-Sum $scenario.P5
    $total10 = Get-Sum $scenario.P10
    $matched10 = $total10 - $scenario.P10[-1]
    $market10 = Get-Sum $scenario.Market
    [pscustomobject]@{
        ID = $scenario.ID
        P5 = $total5
        P10 = $total10
        'CAGR 0–5' = '{0:P2}' -f (Get-CompoundGrowth $baseRevenue $total5 5)
        'CAGR 0–10' = '{0:P2}' -f (Get-CompoundGrowth $baseRevenue $total10 10)
        'CAGR 5–10' = '{0:P2}' -f (Get-CompoundGrowth $total5 $total10 5)
        'P10 market' = $market10
        'Aggregate share' = '{0:P2}' -f ($matched10 / $market10)
        'Line shares C/P/CXO' = '{0:P1}/{1:P1}/{2:P1}' -f ($scenario.P10[0] / $scenario.Market[0]), ($scenario.P10[1] / $scenario.Market[1]), ($scenario.P10[2] / $scenario.Market[2])
    }
}
$rows | Format-Table -Property * -AutoSize | Out-String -Width 210 | Write-Output
