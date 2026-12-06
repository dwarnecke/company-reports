$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions, shares in millions, and shipped volatile working-memory GB in billions.
$cashFlowCurrent = @(
    @{ Year = 2026; Receivables = -25.206d; Inventory = -2.017d; Payables = 8.707d; OtherCurrent = 3.141d }
    @{ Year = 2025; Receivables = -1.776d; Inventory = 0.520d; Payables = 0.862d; OtherCurrent = -0.272d }
    @{ Year = 2024; Receivables = -3.581d; Inventory = -0.488d; Payables = 1.915d; OtherCurrent = 0.989d }
    @{ Year = 2023; Receivables = 2.763d; Inventory = -3.555d; Payables = -2.104d; OtherCurrent = 0d }
    @{ Year = 2022; Receivables = 0.190d; Inventory = -2.179d; Payables = 0.744d; OtherCurrent = 0d }
    @{ Year = 2021; Receivables = -1.446d; Inventory = 0.866d; Payables = 0.210d; OtherCurrent = 0d }
    @{ Year = 2020; Receivables = -0.723d; Inventory = -0.489d; Payables = 0.725d; OtherCurrent = 0d }
    @{ Year = 2019; Receivables = 2.431d; Inventory = -1.528d; Payables = -0.174d; OtherCurrent = 0d }
    @{ Year = 2018; Receivables = -1.734d; Inventory = -0.472d; Payables = 0.668d; OtherCurrent = 0d }
)
$latestCorroboratedBasicShares = 1132.748958d
$incrementalDilutedShares = 16d
$proxyVotingShares = 1280.934313d
$cashAndMarketableInvestments = @(38.364d, 5.070d, 30.019d)
$debt = 5.179d
$contractLiability = 12.895d
$fy26Ebit = 99.340d
$fy26InterestExpense = 0.106d
$fy26CapitalizedInterest = 0.383d
$fy26Dram = 100.68d
$fy26Cloud = 43.085d
$fy26CoreDataCenter = 37.592d
$fy26Revenue = 133.188d
$industryMemory2022 = 130d
$industryMemory2023 = 92.3d
$capitalReturnInputs = @(
    @{ Year = 2022; CashFromOperations = 15.181d; CashPpe = 12.067d }
    @{ Year = 2023; CashFromOperations = 1.559d; CashPpe = 7.676d }
    @{ Year = 2024; CashFromOperations = 8.507d; CashPpe = 8.386d }
    @{ Year = 2025; CashFromOperations = 17.525d; CashPpe = 15.857d }
    @{ Year = 2026; CashFromOperations = 89.675d; CashPpe = 30.712d }
)
$p5WorkingMemory = @((35d * 1.2d), (18d * 3d), 49d)
$p10WorkingMemory = @((45d * 2d), (24d * 4d), (1.30d * 24d), (0.300d * 48d), 18.4d)
$cycles = @(
    @{ Name = 'FY2018-FY2021'; IndustryPeak = 158.0d; IndustryTrough = 106.4d
       Years = @(2018, 2019, 2020, 2021); Revenue = @(30.391d, 23.406d, 21.435d, 27.705d); Ebit = @(14.994d, 7.376d, 3.003d, 6.283d) }
    @{ Name = 'FY2022-FY2025'; IndustryPeak = 153.838d; IndustryTrough = 92.3d
       Years = @(2022, 2023, 2024, 2025); Revenue = @(30.758d, 15.540d, 25.111d, 37.378d); Ebit = @(9.702d, -5.745d, 1.304d, 9.770d) }
)
# Market = total EB of system working memory. Share is physical, price is Micron USD/GB.
# Other revenue is mainly NAND. All forward inputs are judgments.
$sizes = @(
    @{ ID = 'A'; Probability = 0.50d; P5Market = 145d; P5Share = 0.20d; P5Price = 4.50d; P5Other = 38d; P10Market = 250d; P10Share = 0.20d; P10Price = 4.40d; P10Other = 62d }
    @{ ID = 'B'; Probability = 0.20d; P5Market = 145d; P5Share = 0.225d; P5Price = 5.40d; P5Other = 38d; P10Market = 250d; P10Share = 0.24d; P10Price = 5.30d; P10Other = 62d }
    @{ ID = 'C'; Probability = 0.15d; P5Market = 110d; P5Share = 0.19d; P5Price = 3.60d; P5Other = 30d; P10Market = 175d; P10Share = 0.19d; P10Price = 3.45d; P10Other = 44d }
    @{ ID = 'D'; Probability = 0.10d; P5Market = 145d; P5Share = 0.135d; P5Price = 3.90d; P5Other = 33d; P10Market = 250d; P10Share = 0.13d; P10Price = 3.70d; P10Other = 49d }
    @{ ID = 'E'; Probability = 0.04d; P5Market = 145d; P5Share = 0.095d; P5Price = 4.60d; P5Other = 32d; P10Market = 250d; P10Share = 0.14d; P10Price = 4.30d; P10Other = 52d }
)
$distressProbability = 0.01d

# Check decimal multiplication and adding non-DRAM revenue before using the identity.
if ((100d * 0.20d * 2d + 10d) -ne 50d -or (0.1d + 0.2d) -ne 0.3d) {
    throw 'Known arithmetic check failed.'
}
'Known arithmetic check passed.'

foreach ($item in $cashFlowCurrent) {
    $use = -($item.Receivables + $item.Inventory + $item.Payables + $item.OtherCurrent)
    'FY{0} working-capital cash use: {1:F3}' -f $item.Year, $use
}

[decimal]$grossLiquidity = 0
foreach ($asset in $cashAndMarketableInvestments) {
    $grossLiquidity += $asset
}
'Gross liquidity: {0:F3}; net of debt and noncurrent deposits: {1:F3}' -f $grossLiquidity, ($grossLiquidity - $debt - $contractLiability)
'Coverage expensed / including capitalized interest: {0:F1}x / {1:F1}x' -f ($fy26Ebit / $fy26InterestExpense), ($fy26Ebit / ($fy26InterestExpense + $fy26CapitalizedInterest))
'Working diluted shares: {0:F3} million; voting-count sensitivity: {1:F3} million' -f ($latestCorroboratedBasicShares + $incrementalDilutedShares), ($proxyVotingShares + $incrementalDilutedShares)
'Average repurchase prices FY26 / FY24: {0:F2} / {1:F2}' -f (650d / 2.5d), (300d / 3.2d)
'FY26 DRAM share of sales: {0:P1}; combined data-center segment revenue: {1:F3}' -f ($fy26Dram / $fy26Revenue), ($fy26Cloud + $fy26CoreDataCenter)
'CY2022-23 WSTS memory revenue change: {0:P1}' -f ($industryMemory2023 / $industryMemory2022 - 1d)
foreach ($item in $capitalReturnInputs) {
    'FY{0} operating cash less gross cash capex: {1:F3}' -f $item.Year, ($item.CashFromOperations - $item.CashPpe)
}

[decimal]$p5MarketCheck = 0
foreach ($component in $p5WorkingMemory) {
    $p5MarketCheck += $component
}
[decimal]$p10MarketCheck = 0
foreach ($component in $p10WorkingMemory) {
    $p10MarketCheck += $component
}
if ($p5MarketCheck -ne $sizes[0].P5Market -or $p10MarketCheck -ne $sizes[0].P10Market) {
    throw 'Physical market components must reconcile to the baseline case.'
}

foreach ($cycle in $cycles) {
    [decimal]$revenueSum = 0
    [decimal]$ebitSum = 0
    $industryChange = 100d * ($cycle.IndustryTrough / $cycle.IndustryPeak - 1d)
    'Cycle {0}: industry annual peak-to-trough {1:F1}%' -f $cycle.Name, $industryChange
    for ($index = 0; $index -lt $cycle.Years.Count; $index++) {
        $revenueSum += $cycle.Revenue[$index]
        $ebitSum += $cycle.Ebit[$index]
        'FY{0} operating margin: {1:F1}%' -f $cycle.Years[$index], (100d * $cycle.Ebit[$index] / $cycle.Revenue[$index])
    }
    'Cycle revenue-weighted operating margin: {0:F1}%' -f (100d * $ebitSum / $revenueSum)
}

[decimal]$probabilitySum = $distressProbability
foreach ($item in $sizes) {
    $probabilitySum += $item.Probability
    $p5 = $item.P5Market * $item.P5Share * $item.P5Price + $item.P5Other
    $p10 = $item.P10Market * $item.P10Share * $item.P10Price + $item.P10Other
    '{0} P5 revenue {1:F2}, P10 revenue {2:F2}, P10 shipments {3:F2} EB' -f $item.ID, $p5, $p10, ($item.P10Market * $item.P10Share)
}
if ($probabilitySum -ne 1d) {
    throw 'Outcome probabilities must sum to one.'
}
'Probability sum: {0:F2}' -f $probabilitySum
