$ErrorActionPreference = 'Stop'

# December 18 nominal Treasury par yield, December 1 Damodaran premium,
# and December 18 Yahoo Finance five-year monthly ServiceNow equity beta.
$treasuryYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$serviceNowBeta = [decimal]1.02
$marketRateStep = [decimal]0.005
$refutePath = Join-Path $PSScriptRoot '../03-refute.md'
$researchPath = Join-Path $PSScriptRoot '../01-research.md'
$tablePath = Join-Path $PSScriptRoot '04-report-tables.md'
$culture = [Globalization.CultureInfo]::InvariantCulture
$descriptions = @{
    'Workflow Compounding' = 'ServiceNow keeps the installed execution layer, sells more workflows into existing accounts and earns incremental fees for some AI usage.'
    'Independent Control Layer' = 'Enterprises pay ServiceNow to govern and execute work across vendors, letting it earn usage fees from budgets previously allocated to service labor.'
    'Workflow Displacement' = 'Rivals take execution, records and AI activity as customers migrate, leaving ServiceNow to serve its most complex remaining deployments.'
    'Security Portfolio Unwinds' = 'Security buyers favor standalone products, prompting ServiceNow to separate a substantial acquired operation while its core workflow business continues to grow.'
    'Federal Access Restricted' = 'A binding procurement remedy disrupts affected federal awards and renewals, including reseller transactions, while the commercial business continues to operate.'
    'Creditor Restructuring' = 'A prolonged operating interruption or major legal loss coincides with closed funding markets and forces a creditor-led recapitalization.'
    'Embedded Workflow Utility' = 'Customers renew ServiceNow for records and approvals while buying and running agents elsewhere, limiting its paid AI and premium module sales.'
}

function Format-ReportPrice([decimal]$Price) {
    if ($Price -lt 5) { return '\$' + $Price.ToString('F2', $culture) }
    $roundedPrice = [math]::Round($Price, 0, [MidpointRounding]::AwayFromZero)
    return '\$' + $roundedPrice.ToString('F0', $culture)
}

$refute = Get-Content -LiteralPath $refutePath -Raw -Encoding utf8
$table = [regex]::Match($refute, '(?s)## Outcome table\s*(?<rows>.*?)```json\s*(?<json>.*?)\s*```')
if (-not $table.Success) { throw 'The final outcome table and JSON are required.' }
$rows = [regex]::Matches($table.Groups['rows'].Value, '(?m)^\| ([A-Z]) \| ([^|]+) \| ([0-9.]+) \| \$([0-9.]+) \|')
$records = $table.Groups['json'].Value | ConvertFrom-Json
if ($rows.Count -eq 0 -or $rows.Count -ne $records.Count) { throw 'The final outcome counts disagree.' }

$outcomes = [Collections.Generic.List[string]]::new()
$sensitivities = [Collections.Generic.List[string]]::new()
$outcomes.Add('| Outcome | Description | Probability | Value |')
$outcomes.Add('|---|---|---:|---:|')
$sensitivities.Add('| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |')
$sensitivities.Add('|---|---:|---:|---:|---:|')
$sensitivityText = [regex]::Match($refute, '(?s)## Sensitivities\s*(.*?)\r?\n## ').Groups[1].Value
$fairValue = [decimal]0
$totalProbability = [decimal]0

for ($index = 0; $index -lt $rows.Count; $index++) {
    $groups = $rows[$index].Groups
    $letter = $groups[1].Value
    $name = $groups[2].Value.Trim()
    $probability = [decimal]::Parse($groups[3].Value, $culture)
    $value = [decimal]::Parse($groups[4].Value, $culture)
    $record = $records[$index]
    if ($name -cne $record.name -or $probability -ne [decimal]$record.probability -or $value -ne [decimal]$record.fair_value) {
        throw "The final table and JSON disagree for $name."
    }
    $totalProbability += $probability
    $fairValue += $probability * $value
    $outcomes.Add("| $name | $($descriptions[$name]) | $($probability.ToString('F2', $culture)) | $(Format-ReportPrice $value) |")

    $row = [regex]::Match($sensitivityText, "(?m)^\| $letter \|(?<prices>[^\r\n]+)")
    $prices = [regex]::Matches($row.Groups['prices'].Value, '\$([0-9.]+)')
    if ($prices.Count -ne 4) { throw "Four sensitivities are required for $name." }
    $displayPrices = foreach ($price in $prices) {
        Format-ReportPrice ([decimal]::Parse($price.Groups[1].Value, $culture))
    }
    $sensitivities.Add("| $name | $($displayPrices -join ' | ') |")
}

if ($totalProbability -ne 1) { throw "Outcome probabilities total $totalProbability." }
$printedFairValue = [regex]::Match($refute, 'Weighted fair value: \$([0-9.]+)').Groups[1].Value
if ([math]::Round($fairValue, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]::Parse($printedFairValue, $culture)) {
    throw 'The recomputed and final fair values disagree.'
}
$unroundedMarketRate = $treasuryYield + $serviceNowBeta * $equityRiskPremium
$marketRate = [math]::Round($unroundedMarketRate / $marketRateStep, 0, [MidpointRounding]::AwayFromZero) * $marketRateStep

$research = Get-Content -LiteralPath $researchPath -Raw -Encoding utf8
$financialsText = [regex]::Match($research, '(?s)### Financials\s*(.*?)### Segments').Groups[1].Value
$historicalRows = [regex]::Matches($financialsText, '(?m)^\| (?!Line)([^|]+) \|([^\r\n]*)')
if ($historicalRows.Count -ne 23) { throw 'The historical financials table is incomplete.' }
$minusSign = [char]0x2212
$financials = foreach ($row in $historicalRows) {
    $columns = $row.Value.Trim().Trim('|').Split('|').Trim()
    for ($column = 1; $column -lt $columns.Count; $column++) {
        $amount = $columns[$column]
        if ($amount -match '^[\u2212\-]?[0-9,]+$') {
            $signed = [decimal]::Parse($amount.Replace($minusSign, [char]'-'), $culture)
            $columns[$column] = $signed.ToString('N1', $culture).Replace([char]'-', $minusSign)
        } else {
            $columns[$column] = $amount.Replace('%', ' percent')
        }
    }
    '| ' + ($columns -join ' | ') + ' |'
}

@(
    '## Valuation Summary', '',
    "Weighted fair value per share: $(Format-ReportPrice $fairValue)",
    "Market-required equity return: $(($marketRate * 100).ToString('F1', $culture)) percent", '',
    $outcomes.ToArray(), '',
    '## Financial Analysis', '',
    '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |',
    '|---|---:|---:|---:|---:|',
    $financials, '',
    '## Risks', '',
    $sensitivities.ToArray()
) | Set-Content -LiteralPath $tablePath -Encoding utf8

"Outcome probability total: $totalProbability"
"Weighted fair value per share at full precision: $fairValue"
"Market-required equity return before rounding: $unroundedMarketRate"
Get-Content -LiteralPath $tablePath -Encoding utf8
