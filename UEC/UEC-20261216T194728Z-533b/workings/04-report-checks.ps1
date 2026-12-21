# Report inputs from the final outcome table and the fiscal 2026 segment data.
$invariant = [Globalization.CultureInfo]::InvariantCulture
if (([decimal]0.25 * [decimal]4 + [decimal]0.75 * [decimal]8) -ne 7) {
    throw 'Decimal test failed.'
}

$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
[decimal]$weightedValue = 0
[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) {
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $probabilityTotal += [decimal]$outcome.probability
}
if ($probabilityTotal -ne 1) { throw 'The outcome probabilities do not sum to one.' }
'Weighted value: {0} ({1} rounded to cents)' -f $weightedValue, $weightedValue.ToString('F2', $invariant)

[decimal]$revenue2026 = 37.250
[decimal]$revenue2025 = 66.837
[decimal]$corporateTradingIncome = 16.895
'Corporate uranium trading growth: {0:P1}' -f ($revenue2026 / $revenue2025 - 1)
'Corporate uranium trading margin: {0:P1}' -f ($corporateTradingIncome / $revenue2026)
'Combined corporate operating result: {0:N1}' -f ($corporateTradingIncome - [decimal]31.099)

foreach ($id in 'A', 'B', 'C', 'D', 'E', 'F') {
    $schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    $yearTen = $schedule | Where-Object Year -eq 10
    if ($id -eq 'F') {
        $schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
        $yearTen = $schedule | Where-Object P -eq 10
    }
    if ($yearTen) {
        '{0} year-ten nominal revenue: {1:N1}' -f $id, [decimal]$yearTen.Revenue
    }
}
