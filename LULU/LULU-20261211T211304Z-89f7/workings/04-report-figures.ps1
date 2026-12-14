$ErrorActionPreference = 'Stop'
# Company-specific market return judgment set before pulling the quote.
# Discretionary retail demand and long-lived store commitments increase operating exposure.
# Financing flexibility limits financial leverage. Scenario probabilities cover franchise and access failures.
$marketRate = [decimal]0.10
$discountRate = [decimal]0.0955
$fy25Sales = [decimal]11102.600
$segmentRevenue = @([decimal]7847.044,[decimal]1754.799,[decimal]1500.757)
$segmentPrior = @([decimal]7928.156,[decimal]1361.337,[decimal]1298.633)
$segmentProfit = @([decimal]2560.658,[decimal]701.123,[decimal]345.901)
$segmentNames = @('Americas','China Mainland','Rest of World')
$probability = @([decimal]0.35,[decimal]0.40,[decimal]0.20,[decimal]0.04,[decimal]0.01)
$finalValue = @([decimal]171.88,[decimal]110.05,[decimal]61.54,[decimal]86.98,[decimal]0.00)
if (([decimal]100 * [decimal]0.02 + [decimal]7) -ne 9) { throw 'Decimal check failed' }
[decimal]$value = 0
[decimal]$sumProb = 0
for ($i=0; $i -lt $probability.Count; $i++) {
    $value += $probability[$i]*$finalValue[$i]
    $sumProb += $probability[$i]
}
if ($sumProb -ne 1 -or [decimal]::Round($value,2) -ne [decimal]119.97) { throw 'Outcome valuation mismatch' }
'Valuation {0:N4}, report {1:N0}; case probabilities {2:P0}. Market rate {3:P1}, discount rate {4:P2}.' -f $value,$value,$sumProb,$marketRate,$discountRate
for ($i=0; $i -lt $segmentNames.Count; $i++) {
    '{0}: revenue share {1:P1}, growth {2:P1}, operating income {3:N1}m, operating margin {4:P1}.' -f $segmentNames[$i],($segmentRevenue[$i]/$fy25Sales),($segmentRevenue[$i]/$segmentPrior[$i]-1),$segmentProfit[$i],($segmentProfit[$i]/$segmentRevenue[$i])
}
# Stock Analysis, LULU historical table, December 11, 2026 regular-session Close in USD.
# Quote was verified after setting the market-rate input above.
$quote = [decimal]95.68
if ($quote -le $finalValue[3] -or $quote -ge $finalValue[1]) { throw 'The close does not fall between the stated outcomes.' }
'Quote: {0:N2} USD, report {1:N0}; between China Exclusion and Core Franchise.' -f $quote,$quote

$historical = [ordered]@{
    'Revenue' = @(10871.429,11102.600,10588.126,9619.278)
    'Gross profit' = @(6136.777,6284.132,6270.811,5609.405)
    'Operating income' = @(1809.072,2210.615,2505.697,2132.676)
    'Operating margin' = @(16.64,19.91,23.67,22.17)
    'Net income' = @(1302.592,1579.183,1814.616,1550.190)
    'Depreciation and amortization' = @(557.768,496.228,446.524,379.384)
    'Cash capital expenditure' = @(612.938,680.802,689.232,651.865)
    'Operating working-capital investment' = @(-170.072,45.893,159.853,-374.026)
    'Stock-based compensation' = @(97.699,62.203,90.011,93.560)
    'Acquisitions, net of cash acquired' = @(0,0,154.146,0)
    'Other investing outflows, excluding hedge settlements' = @(6.723,8.521,5.009,0.658)
    'Other noncurrent asset outflows within operations' = @(76.274,70.351,73.205,53.280)
    'Cash from operations' = @(1918.351,1602.477,2272.713,2296.164)
}
$final = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv'))
$terminalRows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv') | Where-Object Period -EQ '10')
$descriptions = @(
    'A refreshed assortment restores regular-price demand in the Americas, and newer international markets develop repeat demand at comparable store economics.'
    'Established markets retain a premium on familiar styles, while younger international markets earn lower store returns and expansion stays selective.'
    'Rivals take repeat purchases from the core franchise, and persistent discounting and store closures leave a smaller, viable apparel business.'
    'A sustained policy or platform restriction removes most Mainland sales, while Lululemon retains a viable premium business in other markets.'
    'Persistent operating losses and fixed obligations exhaust cash and available credit despite curbs on discretionary spending, forcing a restructuring.'
)
for ($i=0; $i -lt $final.Count; $i++) {
    if ([decimal]$final[$i].Value -ne $finalValue[$i] -or [decimal]$final[$i].Probability -ne $probability[$i]) { throw 'Published outcome mismatch' }
}
function Show-PerShare([decimal]$amount) {
    if ($amount -lt 5) { return ('\${0:N2}' -f $amount) }
    '\${0:N0}' -f $amount
}
$formatted = @(
    '| Outcome | Description | Probability | Value |'
    '|---|---|---:|---:|'
    for ($i=0; $i -lt $final.Count; $i++) {
        '| {0} | {1} | {2:P0} | {3} |' -f $final[$i].Name,$descriptions[$i],[decimal]$final[$i].Probability,(Show-PerShare $finalValue[$i])
    }
    ''
    '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
    '|---|---:|---:|---:|---:|'
    foreach ($metric in $historical.Keys) {
        $figures = $historical[$metric]
        if ($metric -eq 'Operating margin') {
            '| {0} | {1:N1}% | {2:N1}% | {3:N1}% | {4:N1}% |' -f $metric,[decimal]$figures[0],[decimal]$figures[1],[decimal]$figures[2],[decimal]$figures[3]
        } else {
            '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $metric,[decimal]$figures[0],[decimal]$figures[1],[decimal]$figures[2],[decimal]$figures[3]
        }
    }
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    foreach ($path in $final) {
        '| {0} | {1} | {2} | {3} | {4} |' -f $path.Name,(Show-PerShare $path.Minus100),(Show-PerShare $path.Plus100),(Show-PerShare $path.NoBorrow),(Show-PerShare $path.Held)
    }
)
$formatted | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$formatted
foreach ($row in $terminalRows) {
    'Year ten {0}, revenue {1:N2}bn, operating margin {2:P1}.' -f ($final | Where-Object ID -EQ $row.ID).Name,([decimal]$row.Sales/1000),[decimal]$row.Margin
}
