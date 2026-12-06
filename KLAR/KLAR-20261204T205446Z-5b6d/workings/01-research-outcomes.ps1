$ErrorActionPreference = 'Stop'

# Nilson Report issue 1310, 2025 worldwide purchases by six global card networks.
$cardPurchases2025Billions = [decimal]828.10
$marketAnnualGrowth = [decimal]0.045
$yearsFrom2025 = 11

# Conditional period-5 and period-10 midpoints. Volumes in billions of purchases, yields in USD per purchase.
$cases = @(
    [pscustomobject]@{ ID = 'K1'; Probability = [decimal]0.50; Purchases5 = [decimal]2.30; Yield5 = [decimal]3.05; Purchases10 = [decimal]3.25; Yield10 = [decimal]3.22 }
    [pscustomobject]@{ ID = 'K2'; Probability = [decimal]0.25; Purchases5 = [decimal]3.10; Yield5 = [decimal]2.90; Purchases10 = [decimal]6.25; Yield10 = [decimal]2.80 }
    [pscustomobject]@{ ID = 'K3'; Probability = [decimal]0.20; Purchases5 = [decimal]1.70; Yield5 = [decimal]2.45; Purchases10 = [decimal]2.00; Yield10 = [decimal]2.40 }
)
$restructuringProbability = [decimal]0.05

$known = [decimal]10 * [decimal]1.1 * [decimal]1.1
if ($known -ne [decimal]12.1) { throw 'Repeated multiplication check failed.' }

$marketPurchases = $cardPurchases2025Billions
for ($year = 1; $year -le $yearsFrom2025; $year++) {
    $marketPurchases *= ([decimal]1 + $marketAnnualGrowth)
}

$probabilityTotal = $restructuringProbability
$rows = foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
    [pscustomobject]@{
        ID = $case.ID
        Probability = $case.Probability
        Revenue5USDBillions = [decimal]::Round(($case.Purchases5 * $case.Yield5), 2)
        Revenue10USDBillions = [decimal]::Round(($case.Purchases10 * $case.Yield10), 2)
        Market10BillionsOfPurchases = [decimal]::Round($marketPurchases, 1)
        MarketShare10Percent = [decimal]::Round(($case.Purchases10 / $marketPurchases * 100), 3)
    }
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
$rows | Format-Table -AutoSize
"K4 probability = $restructuringProbability"
"Probability total = $probabilityTotal"
