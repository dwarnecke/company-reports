$ErrorActionPreference = 'Stop'

$OutcomeDocument = Join-Path $PSScriptRoot '../03-refute.md'
$FinancialDocument = Join-Path $PSScriptRoot '../01-research.md'
$TableFile = Join-Path $PSScriptRoot '04-report-valuation-tables.md'
$TreasuryYield = [decimal]0.0498 # U.S. Treasury, December 18, 2026 nominal 10-year par yield
$EquityRiskPremium = [decimal]0.0462 # Damodaran, December 1, 2026 adjusted-payout premium
$EquityBeta = [decimal]1.41 # QDD Research, five-year FOUR beta, December 18, 2026
$Descriptions = @{
    'Selective Conversion' = 'Core U.S. merchants and acquired gateway customers selectively adopt integrated processing, while Global Blue preserves its refund franchise and cross-sells payments.'
    'Global Merchants' = 'Luxury and hospitality chains roll out Shift4 acquiring, currency conversion and refunds across their estates, creating a source of growth outside the United States.'
    'Open Checkout' = 'Merchants reopen payment routing when they refresh systems, pressuring prices and prompting Shift4 to withdraw subsidies from uneconomic accounts.'
    'Direct Refunds' = 'Merchants and tax authorities shift toward direct or cheaper refunds, shrinking commissions at Global Blue as Shift4 preserves viable acquiring relationships.'
    'Cheap Rails' = 'Lower-cost bank and public payment rails take card volume while Shift4 retains many merchants and earns less per dollar routed.'
    'Creditor Restructuring' = 'Travel and merchant weakness strain liquidity, and a failed refinancing forces a creditor-led sale whose proceeds are exhausted by senior claims.'
}

$Culture = [Globalization.CultureInfo]::InvariantCulture
$MinusSign = [char]0x2212

function Format-PerShare([decimal]$Amount) {
    $places = 0
    $format = 'N0'
    if ([Math]::Abs($Amount) -lt 5) {
        $places = 2
        $format = 'N2'
    }
    $rounded = [Math]::Round($Amount, $places, [MidpointRounding]::AwayFromZero)
    '\$' + $rounded.ToString($format, $Culture)
}

$outcomeText = Get-Content -LiteralPath $OutcomeDocument -Encoding UTF8 -Raw
$outcomeSection = ($outcomeText -split '(?m)^## Outcome table\s*$', 2)[1]
$outcomePattern = '(?m)^\| ([A-Z]) \| ([^|]+?) \| (0\.\d+) \| \$(\d+(?:\.\d+)?) \|$'
$outcomes = foreach ($match in [regex]::Matches($outcomeSection.Replace("`r", ''), $outcomePattern)) {
    [pscustomobject]@{
        Id = $match.Groups[1].Value
        Name = $match.Groups[2].Value
        Probability = [decimal]::Parse($match.Groups[3].Value, $Culture)
        PerShare = [decimal]::Parse($match.Groups[4].Value, $Culture)
    }
}
if ($outcomes.Count -ne $Descriptions.Count) {
    throw 'The final outcome rows do not match the report descriptions.'
}
$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
$outcomesById = @{}
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.PerShare
    $outcomesById.Add($outcome.Id, $outcome)
}
if ($probabilityTotal -ne 1) {
    throw 'The probabilities in the final outcome table must sum to one.'
}

$marketRate = $TreasuryYield + $EquityBeta * $EquityRiskPremium
$marketRateRounded = [Math]::Round($marketRate * 200, 0, [MidpointRounding]::AwayFromZero) / 200
$outcomeRows = foreach ($outcome in $outcomes) {
    $description = $Descriptions[$outcome.Name]
    if (!$description) { throw "Missing operating description for $($outcome.Name)." }
    $probability = $outcome.Probability.ToString('0.00', $Culture)
    $value = Format-PerShare $outcome.PerShare
    "| $($outcome.Name) | $description | $probability | $value |"
}

$sensitivitySection = [regex]::Match($outcomeText, '(?s)## Sensitivities\s*(.*?)## Change log').Groups[1].Value
$sensitivityPattern = '(?m)^\| ([A-Z]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|$'
$sensitivityRows = foreach ($match in [regex]::Matches($sensitivitySection.Replace("`r", ''), $sensitivityPattern)) {
    $name = $outcomesById[$match.Groups[1].Value].Name
    $cells = foreach ($index in 2..5) {
        Format-PerShare ([decimal]::Parse($match.Groups[$index].Value, $Culture))
    }
    "| $name | $($cells -join ' | ') |"
}

$financialText = Get-Content -LiteralPath $FinancialDocument -Encoding UTF8 -Raw
$financialSection = [regex]::Match($financialText, '(?s)### Financials\s*(.*?)### Segments').Groups[1].Value
$financialRows = foreach ($line in ($financialSection -split '\r?\n')) {
    if ($line -notmatch '^\| (?!Line)\S.* \|$' -or $line -match '^\|[ :\-]+\|') { continue }
    $cells = $line.Trim('|').Split('|').Trim()
    $title = $cells[0] -replace ' \((?:S annual|D)[^)]*\)$', ''
    $formatted = foreach ($index in 1..4) {
        $series = foreach ($value in ($cells[$index] -split ' / ')) {
            $number = [decimal]::Parse($value.Replace($MinusSign, [char]'-'), $Culture)
            $number.ToString('N1', $Culture).Replace([char]'-', $MinusSign)
        }
        $series -join ' / '
    }
    "| $title | $($formatted -join ' | ') |"
}

@(
    '### Valuation Summary'
    ''
    '| Outcome | Description | Probability | Value |'
    '|---|---|---:|---:|'
    $outcomeRows
    ''
    '### Financial Analysis'
    ''
    '| Line, in millions of U.S. dollars | Trailing twelve months to September 2026 | Fiscal 2025 | Fiscal 2024 | Fiscal 2023 |'
    '|---|---:|---:|---:|---:|'
    $financialRows
    ''
    '### Risks'
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    $sensitivityRows
) | Set-Content -LiteralPath $TableFile -Encoding UTF8

"Outcome count: $($outcomes.Count); probability total: $probabilityTotal"
"Weighted fair value: $weightedValue; report display: $(Format-PerShare $weightedValue)"
"Market rate: $($marketRate.ToString('P4', $Culture)); report display: $($marketRateRounded.ToString('P1', $Culture))"
"Sensitivity rows: $($sensitivityRows.Count); financial rows: $($financialRows.Count)"
