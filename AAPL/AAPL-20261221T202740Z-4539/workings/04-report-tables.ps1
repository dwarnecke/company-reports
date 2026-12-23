$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$reviewPath = Join-Path $PSScriptRoot '..\03-refute.md'
$treasuryYield = [decimal]'0.0498'
$impliedEquityPremium = [decimal]'0.0462'
$appleBeta = [decimal]'1.06'  # TON618 Capital's November 2 comparison, Apple 60-month beta.
$rateIncrement = [decimal]'0.005'
$groupRevenue = [decimal]'478.834'
$filedExpenseRows = 11
$segmentNames = @('Americas','Europe','Greater China','Japan','Rest of Asia Pacific','Unallocated Corporate')
$blank = [char]0x2014

function Find-Section([string]$source, [string]$header) {
    $start = $source.IndexOf($header, [StringComparison]::Ordinal)
    if ($start -lt 0) { throw "Missing required section $header" }
    $remainder = $source.Substring($start + $header.Length)
    ($remainder -split '(?m)^#{1,4} ')[0]
}

function Split-MarkdownRow([string]$line) {
    $line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() }
}

function Format-PerShare([decimal]$value) {
    $format = if ([math]::Abs($value) -lt 5) { 'F2' } else { 'F0' }
    $places = if ($format -eq 'F2') { 2 } else { 0 }
    '\$' + ([math]::Round($value,$places,[MidpointRounding]::AwayFromZero)).ToString($format)
}

function Format-Amount([decimal]$value) {
    $rounded = [math]::Round([math]::Abs($value),2,[MidpointRounding]::AwayFromZero).ToString('F2')
    if ($value -lt 0) { return "($rounded)" }
    $rounded
}

$research = Get-Content -Raw -Encoding UTF8 -LiteralPath $researchPath
$review = Get-Content -Raw -Encoding UTF8 -LiteralPath $reviewPath
$jsonMatch = [regex]::Match($review, '(?ms)^## Outcome table\s*^```json\s*(\[.*?\])\s*^```\s*\z')
if (!$jsonMatch.Success) { throw 'The final outcome table is missing or malformed.' }
$outcomes = $jsonMatch.Groups[1].Value | ConvertFrom-Json
$totalProbability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $totalProbability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($totalProbability -ne 1 -or $outcomes.Count -ne 7) { throw 'The final outcome probabilities do not reconcile.' }

$outcomeRows = foreach ($outcome in $outcomes) {
    '| {0} | {1:0%} | {2} |' -f $outcome.name,[decimal]$outcome.probability,(Format-PerShare ([decimal]$outcome.fair_value))
}

$geographies = Find-Section $research '### Segments'
$segmentRows = foreach ($name in $segmentNames) {
    $line = $geographies -split '\r?\n' | Where-Object { $_.StartsWith("| $name |",[StringComparison]::Ordinal) } | Select-Object -First 1
    if (!$line) { throw "Missing geography $name." }
    $columns = @(Split-MarkdownRow $line)
    if ($name -eq 'Unallocated Corporate') {
        '| {0} | {1} | {2} | {2} | ({3:F2}) | {2} |' -f $name,$columns[1],$blank,[decimal]($columns[4].Trim('(',')'))
        continue
    }
    $sales = [decimal]$columns[2]
    $priorSales = [decimal]$columns[3]
    $income = [decimal]$columns[4]
    '| {0} | {1} | {2:0.0%} | {3:0.0%} | {4:F2} | {5:0.0%} |' -f $name,$columns[1],($sales/$groupRevenue),($sales/$priorSales-1),$income,($income/$sales)
}

$financials = Find-Section $research '### Financials'
$financialLines = @($financials -split '\r?\n' | Where-Object { $_.StartsWith('|') } | Select-Object -Skip 2)
if ($financialLines.Count -ne $filedExpenseRows) { throw 'Unexpected number of annual financial lines.' }
$financialRows = foreach ($line in $financialLines) {
    $columns = @(Split-MarkdownRow $line)
    if ($columns[0] -eq 'Identifiable one-offs') {
        '| Identifiable one-offs | Same as FY2026 | Approximate tariff-refund net benefit of 2.35 | State Aid tax benefit of 0.49 | State Aid tax charge of 10.25 |'
        continue
    }
    $amounts = foreach ($field in $columns[2..4]) {
        if ($field.StartsWith('(')) { Format-Amount (-[decimal]($field.Trim('(',')'))) }
        else { Format-Amount ([decimal]$field) }
    }
    '| {0} | Same as FY2026 | {1} |' -f $columns[0],($amounts -join ' | ')
}

$sensitivitySection = Find-Section $review '## Sensitivities'
$sensitivityLines = @($sensitivitySection -split '\r?\n' | Where-Object { $_ -match '^\| [A-G] \|' })
if ($sensitivityLines.Count -ne $outcomes.Count) { throw 'Missing current sensitivity values.' }
$sensitivityRows = for ($index = 0; $index -lt $sensitivityLines.Count; $index++) {
    $cols = @(Split-MarkdownRow $sensitivityLines[$index])
    if ($cols.Count -ne 5 -or $cols[0] -ne [string][char](65+$index)) { throw 'Unexpected sensitivity row order.' }
    $display = foreach ($value in $cols[1..4]) { Format-PerShare ([decimal]$value) }
    '| {0} | {1} |' -f $outcomes[$index].name,($display -join ' | ')
}

$equityMarketRate = $treasuryYield+$appleBeta*$impliedEquityPremium
$marketRateRounded = [math]::Round($equityMarketRate/$rateIncrement,0,[MidpointRounding]::AwayFromZero)*$rateIncrement
$tables = @(
    '## Rates and value', '',
    ('Discount rate {0:0.00%}. Market rate {1:0.0%}.' -f ($treasuryYield+$impliedEquityPremium),$marketRateRounded),
    ('Published weighted value {0}.' -f (Format-PerShare $weightedValue)),
    '', '## Valuation Summary', '', '| Outcome | Probability | Value |', '|---|---:|---:|'
) + $outcomeRows + @(
    '', '## Business Segments', '', '| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |', '|---|---|---:|---:|---:|---:|'
) + $segmentRows + @(
    '', '## Financial Analysis', '', '| Line | Trailing twelve months | FY2026 | FY2025 | FY2024 |', '|---|---|---:|---:|---:|'
) + $financialRows + @(
    '', '## Risks', '', '| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|'
) + $sensitivityRows
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$tables
'Check only: final weight {0:F2}; weighted amount {1:F4}; derived market rate before formatting {2:P4}.' -f $totalProbability,$weightedValue,$equityMarketRate
