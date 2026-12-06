$ErrorActionPreference = 'Stop'

# Judgmental median operating cases. Monetary inputs are in U.S. dollars, millions.
# Each period includes commissioning units, recognized revenue per unit, billed accounts,
# annual recognized revenue per billed account, and distinct other operating revenue.
$cases = @(
    @{ ID = 'A'; Probability = [decimal]0.25; P5 = @(7, 30, 150, 1, 60); P10 = @(25, 40, 600, 2.6, 240); MarketMillion = 200000 },
    @{ ID = 'B'; Probability = [decimal]0.25; P5 = @(5, 20, 80, 0.9, 28); P10 = @(15, 22, 250, 1.52, 90); MarketMillion = 200000 },
    @{ ID = 'C'; Probability = [decimal]0.25; P5 = @(3, 20, 50, 1, 15); P10 = @(4, 22, 72, 1, 50); MarketMillion = 20000 },
    @{ ID = 'D'; Probability = [decimal]0.15; P5 = @(0, 0, 60, 1, 35); P10 = @(0, 0, 100, 1, 35); MarketMillion = 15000 },
    @{ ID = 'E'; Probability = [decimal]0.07 },
    @{ ID = 'F'; Probability = [decimal]0.03; P5 = @(0, 0, 35, 1, 30); P10 = @(0, 0, 55, 1, 35); MarketMillion = 15000 }
)
$cloud2030Million = [decimal]30000
$cloudShare2030 = [decimal]0.22
$post2030MarketGrowth = [decimal]0.065
$yearsFrom2030 = 6

function Get-MatchedRevenue($period) {
    return ([decimal]$period[0] * [decimal]$period[1] + [decimal]$period[2] * [decimal]$period[3])
}

if ((Get-MatchedRevenue @(2, 5, 4, 3, 0)) -ne [decimal]22) { throw 'The revenue calculation check failed.' }
'Known calculation: 2 systems at 5 plus 4 accounts at 3 = 22'

[decimal]$probability = 0
foreach ($case in $cases) { $probability += $case.Probability }
if ($probability -ne [decimal]1) { throw 'The outcome probabilities do not sum to 1.' }

$market = $cloud2030Million / $cloudShare2030
for ($year = 0; $year -lt $yearsFrom2030; $year++) {
    $market *= ([decimal]1 + $post2030MarketGrowth)
}
'Probability sum: {0}; unrounded advanced-computing market estimate ($m): {1:N1}' -f $probability, $market

$cases | ForEach-Object {
    if ($_.ID -eq 'E') {
        [pscustomobject]@{ ID = $_.ID; P5 = $null; P10 = $null; MatchedP10 = $null; MarketP10 = $null; Share = $null }
    } else {
        $matched = Get-MatchedRevenue $_.P10
        [pscustomobject]@{
            ID = $_.ID
            P5 = (Get-MatchedRevenue $_.P5) + [decimal]$_.P5[4]
            P10 = $matched + [decimal]$_.P10[4]
            MatchedP10 = $matched
            MarketP10 = $_.MarketMillion
            Share = '{0:P3}' -f ($matched / [decimal]$_.MarketMillion)
        }
    }
} | Format-Table -AutoSize
