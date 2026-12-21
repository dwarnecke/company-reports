$ErrorActionPreference = 'Stop'

# US$ billions. Product columns are sportsbook, casino, predictions, and other.
$revenueTtm = [decimal]'6.407567'
$revenue2023 = [decimal]'3.665393'
$revenue2024 = [decimal]'4.767699'
$revenue2025 = [decimal]'6.054525'
$marketTodayInputs = @(78.62d, 46.2d, 5.0d, 18.6d)
$marketTodayRounded = [decimal]150
$us2025 = [decimal]'5.895465'
$other2025 = [decimal]'0.422821'
$usInScopePeriod10 = [decimal]'0.96'
$scenarios = @(
    @{ ID = 'A'; Probability = 0.50d; P5 = @(6.50d, 3.75d, 0.15d, 0.60d); P10 = @(9.00d, 6.20d, 0.20d, 0.60d); Market = @(115d, 56d, 14d); SportsFraction = 0.25d }
    @{ ID = 'B'; Probability = 0.25d; P5 = @(6.80d, 3.40d, 2.70d, 0.60d); P10 = @(8.00d, 6.80d, 6.00d, 0.70d); Market = @(110d, 88d, 12d); SportsFraction = 0.90d }
    @{ ID = 'C'; Probability = 0.15d; P5 = @(6.00d, 3.50d, 0.40d, 0.60d); P10 = @(7.40d, 5.60d, 0.85d, 0.65d); Market = @(110d, 88d, 12d); SportsFraction = 0.85d }
    @{ ID = 'D'; Probability = 0.08d; P5 = @(3.90d, 3.10d, 0.10d, 0.40d); P10 = @(4.50d, 4.30d, 0.20d, 0.50d); Market = @(116d, 40d, 19d); SportsFraction = 0.25d }
    @{ ID = 'E'; Probability = 0.02d }
)

function Get-Sum([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    $total
}

function Get-AnnualGrowth([decimal]$startValue, [decimal]$endValue, [int]$years) {
    $target = $endValue / $startValue
    $low = [decimal]0
    $high = [decimal]2
    for ($iteration = 0; $iteration -lt 40; $iteration++) {
        $midpoint = ($low + $high) / 2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $compounded *= $midpoint }
        if ($compounded -lt $target) { $low = $midpoint } else { $high = $midpoint }
    }
    ($low + $high) / 2 - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]'0.10') { throw 'Growth check failed.' }
$probabilities = Get-Sum ($scenarios | ForEach-Object { $_.Probability })
if ($probabilities -ne 1) { throw 'Scenario probabilities do not sum to one.' }

'Historical growth FY24 {0:P2}; FY25 {1:P2}; FY23-25 CAGR {2:P2}; TTM vs FY25 {3:P2}' -f (($revenue2024 / $revenue2023) - 1), (($revenue2025 / $revenue2024) - 1), (Get-AnnualGrowth $revenue2023 $revenue2025 2), (($revenueTtm / $revenue2025) - 1)
$lowerShare = ($us2025 - $other2025) / $marketTodayRounded
$upperShare = ([decimal]'5.631704') / $marketTodayRounded
'Market disclosed components {0:N2}bn; baseline rounded {1:N0}bn; US core share proxy {2:P2} to {3:P2}' -f (Get-Sum $marketTodayInputs), $marketTodayRounded, $lowerShare, $upperShare
'| ID | Probability | P5 | P10 | P5 CAGR | P10 CAGR | P5 to P10 CAGR | P10 market | P10 market share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($scenario in $scenarios) {
    if ($scenario.ID -eq 'E') { '| E | 0.02 | n/a | n/a | n/a | n/a | n/a | n/a | n/a |'; continue }
    $p5 = Get-Sum $scenario.P5
    $p10 = Get-Sum $scenario.P10
    $market = Get-Sum $scenario.Market
    $inScopeRevenue = ($scenario.P10[0] + $scenario.P10[1] + $scenario.P10[2] * $scenario.SportsFraction) * $usInScopePeriod10
    $share = $inScopeRevenue / $market
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:P1} | {5:P1} | {6:P1} | {7:N0} | {8:P1} |' -f $scenario.ID, $scenario.Probability, $p5, $p10, (Get-AnnualGrowth $revenueTtm $p5 5), (Get-AnnualGrowth $revenueTtm $p10 10), (Get-AnnualGrowth $p5 $p10 5), $market, $share
}
