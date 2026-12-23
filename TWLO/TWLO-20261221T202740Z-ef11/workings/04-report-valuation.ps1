$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'

# Inputs from the prior analysis, except for the observed five-year Twilio beta.
$riskFree = [decimal]0.0498
$usEquityPremium = [decimal]0.0462
$twilioBeta = [decimal]1.51 # Stock Analysis, Twilio Statistics, Dec 21, 2026
$fiscalRevenue = [decimal]5067.22
$priorRevenue = [decimal]4458.04
$fiscalOperatingIncome = [decimal]157.80
$purchaseCosts = @(2334.40,868.94,448.30)
$purchasedShares = @(36.8,8.0,3.1)

$base = Split-Path -Parent $PSScriptRoot
$review = Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $base '03-refute.md')
$research = Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $base '01-research.md')
$valuationTable = ($review -split '(?m)^## Outcome table\s*$',2)[1]
$rows = [regex]::Matches($valuationTable,'(?m)^\| [A-F] \| ([^|]+) \| ([\d.]+) \| \$([\d.]+) \|\s*$')
if ($rows.Count -ne 6) { throw 'Expected six outcomes from the final table' }

function Format-PerShare([decimal]$amount) {
    if ([math]::Abs($amount) -lt 5) { return '\${0:N2}' -f $amount }
    return '\${0:N0}' -f $amount
}

$weight = [decimal]0
$weightedValue = [decimal]0
$prices = @{}
$outcomes = foreach ($row in $rows) {
    $name = $row.Groups[1].Value
    $probability = [decimal]$row.Groups[2].Value
    $price = [decimal]$row.Groups[3].Value
    $weight += $probability
    $weightedValue += $probability * $price
    $prices[$name] = $price
    '| {0} | {1:P0} | {2} |' -f $name,$probability,(Format-PerShare $price)
}
if ($weight -ne 1) { throw 'Outcome probabilities must add to one' }
$closingJson = [regex]::Match($valuationTable,'(?s)```json\s*(.*?)\s*```').Groups[1].Value | ConvertFrom-Json
foreach ($line in $closingJson) {
    if ($prices[$line.name] -ne [decimal]$line.fair_value) { throw "JSON differs for $($line.name)" }
}

$sensText = [regex]::Match($review,'(?ms)^## Sensitivities\s*(.*?)^## Change log').Groups[1].Value
$sensRows = [regex]::Matches($sensText,'(?m)^\| [A-F] \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|\s*$')
if ($sensRows.Count -ne $rows.Count) { throw 'Missing sensitive values' }
$sensitivities = for ($i=0; $i -lt $sensRows.Count; $i++) {
    $values = for ($j=1; $j -le 4; $j++) { Format-PerShare ([decimal]$sensRows[$i].Groups[$j].Value) }
    '| '+$rows[$i].Groups[1].Value+' | '+($values -join ' | ')+' |'
}

$financialText = [regex]::Match($research,'(?ms)^### Financials\s*(.*?)^### Business, financing').Groups[1].Value
$financialMatches = [regex]::Matches($financialText,'(?m)^\| ([^|]+) \| ([\u2212\d,.]+) \| ([\u2212\d,.]+) \| ([\u2212\d,.]+) \| ([\u2212\d,.]+) \|\s*$')
$financials = foreach ($row in $financialMatches) {
    $values = for ($j=2; $j -le 5; $j++) {
        $value = [decimal]::Parse($row.Groups[$j].Value.Replace([char]0x2212,[char]'-'),[cultureinfo]'en-US')
        '{0:N1}' -f $value
    }
    '| '+$row.Groups[1].Value+' | '+($values -join ' | ')+' |'
}

$marketRate = $riskFree + $twilioBeta*$usEquityPremium
$marketRateRounded = [math]::Round($marketRate / [decimal]0.005,0)*[decimal]0.005
'Recomputed probability-weighted equity value: {0:F5}; display {1}' -f $weightedValue,(Format-PerShare $weightedValue)
'Company-specific market rate: {0:P5}; display {1:P1}' -f $marketRate,$marketRateRounded
'FY2025 revenue growth and operating margin: {0:P1} / {1:P1}' -f ($fiscalRevenue/$priorRevenue-1),($fiscalOperatingIncome/$fiscalRevenue)
for ($i=0; $i -lt $purchaseCosts.Count; $i++) {
    'Repurchases {0}: approx. {1:N2} per share' -f @('FY2024','FY2025','9M2026')[$i],($purchaseCosts[$i]/$purchasedShares[$i])
}

$valuationHeader = @('| Outcome | Probability | Value |','|---|---:|---:|')
$sensitivityHeader = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$financialHeader = @('| Line | TTM to September 2026 | FY2025 | FY2024 | FY2023 |','|---|---:|---:|---:|---:|')
$reportTables = $valuationHeader+$outcomes+''+$financialHeader+$financials+''+$sensitivityHeader+$sensitivities
$reportTables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md')
$reportTables
