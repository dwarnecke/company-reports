$today = [decimal]26.642
$history = @{ FY2016 = [decimal]5.8544; FY2021 = [decimal]15.785; FY2023 = [decimal]19.409 }
$marketToday = @(65,45,85)
$matchedRevenueToday = [decimal]25.77
$adobeTroughMultiplier = [decimal]0.92
$cases = @(
    @{ ID = 'A'; Probability = [decimal]0.50; P5 = @(14,10,10,1); P10 = @(18,14,15,1); Market10 = @(125,80,145) },
    @{ ID = 'B'; Probability = [decimal]0.25; P5 = @(18,11,13,1); P10 = @(30,17,22,1); Market10 = @(160,100,200) },
    @{ ID = 'C'; Probability = [decimal]0.25; P5 = @(8,9,7,1); P10 = @(7,11,10,1); Market10 = @(85,70,125) }
)

function Add-Decimals($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$lower = 0
    [decimal]$upper = 2
    for ($step = 0; $step -lt 45; $step++) {
        [decimal]$factor = ($lower + $upper) / 2
        [decimal]$projected = $start
        for ($year = 0; $year -lt $years; $year++) { $projected *= $factor }
        if ($projected -lt $end) { $lower = $factor } else { $upper = $factor }
    }
    return ($lower + $upper) / 2 - 1
}

$check = Get-AnnualGrowth 100 121 2
if ([decimal]::Round($check, 8) -ne [decimal]0.10) { throw 'Annual growth check failed' }
'Annual growth check passed: 100 to 121 over two years is 10% per year'
$market = Add-Decimals $marketToday
'Today: market ${0}bn, comparable Adobe share {1:P2}' -f $market, ($matchedRevenueToday / $market)
'Historical CAGRs (since FY16, FY21, FY23): {0:P2}, {1:P2}, {2:P2}' -f (Get-AnnualGrowth $history.FY2016 $today 10), (Get-AnnualGrowth $history.FY2021 $today 5), (Get-AnnualGrowth $history.FY2023 $today 3)
foreach ($case in $cases) {
    $p5 = Add-Decimals $case.P5
    $p10 = Add-Decimals $case.P10
    $market10 = Add-Decimals $case.Market10
    $matched10 = Add-Decimals $case.P10[0..2]
    '{0} | ${1}bn | ${2}bn | {3:P2} / {4:P2} / {5:P2} | ${6}bn | {7:P2} | market CAGR {8:P2}' -f $case.ID, $p5, $p10, (Get-AnnualGrowth $today $p5 5), (Get-AnnualGrowth $today $p10 10), (Get-AnnualGrowth $p5 $p10 5), $market10, ($matched10 / $market10), (Get-AnnualGrowth $market $market10 10)
    'Underlying P5 without downturn: ${0:F1}bn' -f ($p5 / $adobeTroughMultiplier)
}
if ((Add-Decimals ($cases | ForEach-Object { $_.Probability })) -ne 1) { throw 'Probabilities must total 1' }
