$ErrorActionPreference = 'Stop'

# Annaly's FY23–FY25 reported economic returns. Set the market return before checking the close.
$economicReturnPercent = @(6.0d, 11.9d, 20.2d)
$marketReturnIncrement = 0.5d
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$schedulePath = Join-Path $PSScriptRoot '03-refute-schedules.csv'
$sessionClose = 17.45d
# Final sensitivities, in the same order as the outcome table.
$sensitivities = @(
    @(20.98d,16.09d,18.27d,23.69d), @(24.60d,18.15d,21.01d,27.72d),
    @(11.29d,8.34d,9.66d,13.04d), @(1.15d,1.05d,1.09d,1.09d),
    @(16.21d,12.13d,13.95d,17.89d)
)
$segments = @(
    @{ Name = 'Agency'; Latest = 3860.554d; Prior = 3340.101d; OperatingIncome = 685.006d }
    @{ Name = 'Residential Credit'; Latest = 2097.433d; Prior = 1490.076d; OperatingIncome = 315.038d }
    @{ Name = 'Mortgage Servicing Rights'; Latest = 579.592d; Prior = 485.406d; OperatingIncome = 481.774d }
)
$totalGrossOperatingRevenue = 6538.797d

if (2d * 0.75d + 4d * 0.25d -ne 2.5d) { throw 'Decimal arithmetic check failed.' }
$orderedReturns = $economicReturnPercent | Sort-Object
$marketReturn = [math]::Round($orderedReturns[1] / $marketReturnIncrement) * $marketReturnIncrement
'Market return {0:F1}%; FY23–FY25 median economic return {1:F1}%.' -f $marketReturn, $orderedReturns[1]

$outcomes = Get-Content -LiteralPath $outcomePath -Raw | ConvertFrom-Json
$weightedValue = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
'Weighted value {0:F3}; report value {1:F0}.' -f $weightedValue, [math]::Round($weightedValue)

function Format-PerShare([decimal]$value) {
    if ($value -lt 5d) { return '{0:F2}' -f $value }
    '{0:F0}' -f $value
}

'Session close {0}, rounded to {1}.' -f $sessionClose, (Format-PerShare $sessionClose)
for ($index = 0; $index -lt $outcomes.Count; $index++) {
    $outcome = $outcomes[$index]
    $roundedSensitivity = $sensitivities[$index] | ForEach-Object { Format-PerShare $_ }
    '{0} ({1:P0}), value {2}, sensitivities {3}' -f $outcome.name, $outcome.probability, (Format-PerShare $outcome.fair_value), ($roundedSensitivity -join ' / ')
}

Import-Csv -LiteralPath $schedulePath | Where-Object Period -eq '10' | ForEach-Object {
    'Year-ten gross revenue {0} {1:F2} billion' -f $_.ID, [decimal]$_.Revenue
}

foreach ($segment in $segments) {
    $share = 100d * $segment.Latest / $totalGrossOperatingRevenue
    $growth = 100d * ($segment.Latest / $segment.Prior - 1d)
    $margin = 100d * $segment.OperatingIncome / $segment.Latest
    '{0}: gross revenue share {1:F1}%; annual growth {2:F1}%; operating margin {3:F1}%.' -f $segment.Name, $share, $growth, $margin
}
