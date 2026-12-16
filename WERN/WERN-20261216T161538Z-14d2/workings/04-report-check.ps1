$ErrorActionPreference = 'Stop'
$netSales = 2974.4d
$segments = @(
    @{Name='Truckload Transportation Services'; Sales=2051.9d; Prior=2138.3d; OperatingIncome=16.4d},
    @{Name='Werner Logistics'; Sales=856.9d; Prior=831.3d; OperatingIncome=6.7d}
)
$close = 24.29d
$outcomes = Get-Content "$PSScriptRoot/03-refute-outcomes-verified.json" -Raw | ConvertFrom-Json
$fmt = [Globalization.CultureInfo]::InvariantCulture

if (100d / (1.1d * 1.1d) -ne 100d / 1.21d) { throw 'Decimal calculation check failed' }
$weighted = 0d
$totalProbability = 0d
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $totalProbability += [decimal]$outcome.probability
}
if ($totalProbability -ne 1d -or $weighted -ne 16.8775d) { throw 'Outcome weights or values changed' }
$max = [decimal]($outcomes | Measure-Object -Property fair_value -Maximum).Maximum
if ($close -le $max) { throw 'Close comparison requires revision' }

'Weighted fair value {0}; close {1}; highest outcome {2}' -f $weighted,$close,$max
foreach ($segment in $segments) {
    $share = ($segment.Sales / $netSales).ToString('P1',$fmt)
    $growth = ($segment.Sales / $segment.Prior - 1d).ToString('P1',$fmt)
    $margin = ($segment.OperatingIncome / $segment.Sales).ToString('P1',$fmt)
    '{0} share {1}, growth {2}, margin {3}' -f $segment.Name,$share,$growth,$margin
}
