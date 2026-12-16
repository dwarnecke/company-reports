$todaySales = 1285.375d
$historicalSales = @(980.774d, 775.838d, 1106.349d, 1285.375d)
$todayGas = (208.7797d + 34.1517d + 213.703d - 172.776d)
$todayPower = (7.611d + 6.520d - 5.746d)
$gasMarketToday = 113.2d * 365d
$gasMarket10 = 128d * 365d
$powerMarketToday = 520d
$powerMarket10 = 690d
$gasShock = 2.19d / 6.45d
$oilAndLiquidsShock = 0.80d
$powerShock = 31.91d / 74.92d

# Each horizon has core physical sales from gas, liquids and power in USD million.
$outcomes = @(
    @{ ID='A'; P=0.40d; P5=@(1050d, 500d, 350d); P10=@(1090d, 560d, 450d); TroughReference=@(995d, 470d, 335d); ProtectedPower=0d; Gas10=390d; Power10=8.5d },
    @{ ID='B'; P=0.30d; P5=@(1120d, 580d, 750d); P10=@(1200d, 650d, 1000d); TroughReference=@(1020d, 490d, 520d); ProtectedPower=180d; Gas10=400d; Power10=19d },
    @{ ID='C'; P=0.20d; P5=@(780d, 210d, 310d); P10=@(790d, 220d, 340d); TroughReference=@(740d, 190d, 300d); ProtectedPower=0d; Gas10=285d; Power10=8d },
    @{ ID='D'; P=0.05d; P5=@(870d, 250d, 630d); P10=@(960d, 290d, 750d); TroughReference=@(790d, 220d, 420d); ProtectedPower=120d; Gas10=290d; Power10=12.5d },
    @{ ID='E'; P=0.05d }
)

function Get-CompoundGrowth([decimal] $Start, [decimal] $End, [int] $Years) {
    $lowFactor = 0d
    $highFactor = 2d
    for ($attempt = 0; $attempt -lt 70; $attempt++) {
        $factor = ($lowFactor + $highFactor) / 2d
        $projected = $Start
        for ($year = 0; $year -lt $Years; $year++) { $projected *= $factor }
        if ($projected -gt $End) { $highFactor = $factor } else { $lowFactor = $factor }
    }
    return (($lowFactor + $highFactor) / 2d - 1d) * 100d
}

$knownGrowth = Get-CompoundGrowth 100d 121d 2
if ($knownGrowth -lt 9.99999d -or $knownGrowth -gt 10.00001d) { throw 'Growth arithmetic failed its known-input check.' }

$probability = 0d
foreach ($outcome in $outcomes) { $probability += $outcome.P }
if ($probability -ne 1d) { throw 'Probabilities must sum to 1.' }

'Current annual gas {0:F3} Bcf, share {1:F3}%; generated power {2:F3} TWh, share {3:F2}%' -f $todayGas, ($todayGas / $gasMarketToday * 100d), $todayPower, ($todayPower / $powerMarketToday * 100d)
'FY2023-FY2025 physical sales CAGR {0:F2}%; FY24 change {1:F2}%; FY25 change {2:F2}%; TTM vs FY25 {3:F2}%' -f (Get-CompoundGrowth $historicalSales[0] $historicalSales[2] 2), (Get-CompoundGrowth $historicalSales[0] $historicalSales[1] 1), (Get-CompoundGrowth $historicalSales[1] $historicalSales[2] 1), (Get-CompoundGrowth $historicalSales[2] $historicalSales[3] 1)
foreach ($outcome in $outcomes) {
    if ($outcome.ID -eq 'E') { continue }
    $period5 = $outcome.P5[0] + $outcome.P5[1] + $outcome.P5[2]
    $period10 = $outcome.P10[0] + $outcome.P10[1] + $outcome.P10[2]
    $atTrough = $outcome.TroughReference[0] * $gasShock + $outcome.TroughReference[1] * $oilAndLiquidsShock + ($outcome.TroughReference[2] - $outcome.ProtectedPower) * $powerShock + $outcome.ProtectedPower
    '{0}: P5 ${1:F0}m; P10 ${2:F0}m; CAGR {3:F2}%/{4:F2}%; P10 gas share {5:F2}%; P10 power share {6:F2}%; trough illustrative ${7:F0}m' -f $outcome.ID, $period5, $period10, (Get-CompoundGrowth $todaySales $period5 5), (Get-CompoundGrowth $todaySales $period10 10), ($outcome.Gas10 / $gasMarket10 * 100d), ($outcome.Power10 / $powerMarket10 * 100d), $atTrough
}
