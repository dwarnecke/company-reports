$ErrorActionPreference = 'Stop'

# Final review values and probabilities. Amounts per listed common share, in USD.
$outcomes = @(
    @{ Name = 'Core demand recovers'; Probability = [decimal]0.35; Value = [decimal]169.87; Sensitivities = [decimal[]]@(200.15, 147.59, 169.87, 172.48) }
    @{ Name = 'International demand compounds'; Probability = [decimal]0.20; Value = [decimal]126.01; Sensitivities = [decimal[]]@(149.31, 109.09, 126.01, 123.11) }
    @{ Name = 'Premium position erodes'; Probability = [decimal]0.40; Value = [decimal]80.48; Sensitivities = [decimal[]]@(90.10, 72.78, 80.48, 79.01) }
    @{ Name = 'Forced financial restructuring'; Probability = [decimal]0.05; Value = [decimal]0 }
)
$requiredMarketReturn = [decimal]0.09
# MarketWatch close report and Google Finance closing quote for the date below.
$regularSessionClose = [decimal]101.06
$regularSessionDate = '2026-11-30'

# Lululemon FY2025 Form 10-K, MD&A and Note 24. USD millions.
$totalSales = [decimal]11102.600
$corporateCosts = [decimal]-1397.067
$segments = @(
    @{ Name = 'Americas'; Sales = [decimal]7847.044; PriorSales = [decimal]7928.156; OperatingIncome = [decimal]2560.658 }
    @{ Name = 'China Mainland'; Sales = [decimal]1754.799; PriorSales = [decimal]1361.337; OperatingIncome = [decimal]701.123 }
    @{ Name = 'Rest of World'; Sales = [decimal]1500.757; PriorSales = [decimal]1298.633; OperatingIncome = [decimal]345.901 }
)

# Research baseline, TTM, FY2025, FY2024, FY2023. USD millions, except the final row.
$baseline = [ordered]@{
    'Net revenue' = [decimal[]]@(11093.955, 11102.600, 10588.126, 9619.278)
    'Gross profit' = [decimal[]]@(6224.500, 6284.132, 6270.811, 5609.405)
    'Operating income, GAAP' = [decimal[]]@(1978.775, 2210.615, 2505.697, 2132.676)
    'Net income, GAAP' = [decimal[]]@(1417.977, 1579.183, 1814.616, 1550.190)
    'Depreciation and amortization' = [decimal[]]@(539.651, 496.228, 446.524, 379.384)
    'Capital expenditures' = [decimal[]]@(627.697, 680.802, 689.232, 651.865)
    'Core working-capital investment' = [decimal[]]@(-107.494, 87.146, 202.263, -289.711)
    'All operating asset and liability investment' = [decimal[]]@(-55.245, 409.440, 51.895, -199.223)
    'Stock-based compensation, cash-flow adjustment' = [decimal[]]@(91.231, 62.203, 90.011, 93.560)
    'Acquisition cash outflow' = [decimal[]]@(0, 0, 154.146, 0)
    'Other investing outflow (USD millions)' = [decimal[]]@(7.210, 8.521, 5.009, 0.658)
    'Operating cash flow' = [decimal[]]@(1982.033, 1602.477, 2272.713, 2296.164)
    'Operating cash flow less capex' = [decimal[]]@(1354.336, 921.675, 1583.481, 1644.299)
    'Weighted-average diluted shares (millions)' = [decimal[]]@(116.038, 119.068, 123.935, 127.060)
}

if (([decimal]0.25 * 48 + [decimal]0.75 * 12) -ne 21) { throw 'Known weighted value check failed.' }

function Format-SharePrice([decimal]$amount) {
    $digits = if ([Math]::Abs($amount) -lt 5) { 2 } else { 0 }
    return [Math]::Round($amount, $digits, [MidpointRounding]::AwayFromZero).ToString(
        'F' + $digits, [CultureInfo]::InvariantCulture)
}

$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedFairValue += $outcome.Value * $outcome.Probability
    $sensitivityText = if ($outcome.ContainsKey('Sensitivities')) {
        ($outcome.Sensitivities | ForEach-Object { Format-SharePrice $_ }) -join ' / '
    } else { 'unavailable' }
    Write-Output ("{0} | {1} | {2} | {3}" -f $outcome.Name, $outcome.Probability,
        (Format-SharePrice $outcome.Value), $sensitivityText)
}
if ($probabilitySum -ne 1) { throw 'Probabilities do not sum to one.' }
if ([Math]::Round($weightedFairValue, 2) -ne [decimal]116.85) { throw 'The weighted value differs from review.' }
Write-Output ("Weighted exact / to cents / report: {0} / {1:F2} / {2}" -f $weightedFairValue, $weightedFairValue, (Format-SharePrice $weightedFairValue))
Write-Output ("Regular-session close on {0}, exact / report: {1:F2} / {2}" -f $regularSessionDate, $regularSessionClose, (Format-SharePrice $regularSessionClose))
Write-Output ("Market return judgment: {0:F1}%" -f ($requiredMarketReturn * 100))

$salesReconciled = [decimal]0
foreach ($segment in $segments) {
    $salesReconciled += $segment.Sales
    $share = $segment.Sales / $totalSales * 100
    $growth = 100 * ($segment.Sales / $segment.PriorSales - 1)
    $margin = 100 * $segment.OperatingIncome / $segment.Sales
    Write-Output ("{0} | {1:F1}% | {2:F1}% | {3:F2}bn | {4:F1}%" -f $segment.Name, $share, $growth,
        ($segment.OperatingIncome / 1000), $margin)
}
if ($salesReconciled -ne $totalSales) { throw 'Segment sales do not reconcile.' }
Write-Output ("Unallocated corporate operating costs | {0:F2}bn" -f ($corporateCosts / 1000))

foreach ($line in $baseline.Keys) {
    $scale = if ($line -like '*(millions)' -or $line -like '*(USD millions)') { 1 } else { 1000 }
    $figures = foreach ($amount in $baseline[$line]) {
        ($amount / $scale).ToString('0.00', [CultureInfo]::InvariantCulture)
    }
    Write-Output ("{0} | {1}" -f $line, ($figures -join ' | '))
}
