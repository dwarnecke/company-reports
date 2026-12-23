$ErrorActionPreference = 'Stop'

# Refute is the controlling source for outcome probabilities, values and sensitivities.
$refutePath = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$outcomeTablePath = Join-Path $PSScriptRoot '04-report-valuation-tables.md'
$treasuryYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$normalizedTaxRate = [decimal]0.245
$financingDebt = [decimal]4316.605
$investedCapital = [decimal]24344.838
# Judgmental systematic asset beta. Housing and captive finance share a macro
# demand driver. Fixed field costs and land carry amplify cyclicality.
$operatingAssetBeta = [decimal]1.2
$terminalGrowth = [decimal]0.0275
$totalRevenue = [decimal]30251.613
$segments = @(
    @{ Name = 'Homebuilding subtotal'; Latest = 29049.550; Prior = 32266.680; Income = 1541.768 },
    @{ Name = 'Financial Services'; Latest = 882.8; Prior = 1198.2; Income = 388.7 },
    @{ Name = 'Multifamily'; Latest = 231.7; Prior = 680.6; Income = 27.5 },
    @{ Name = 'Lennar Other'; Latest = 87.6; Prior = 41.4; Income = -213.0 }
)

$culture = [CultureInfo]::GetCultureInfo('en-US')
function Format-ShareValue([decimal]$Value) {
    $pattern = 'N0'
    if ([math]::Abs($Value) -lt 5) { $pattern = 'N2' }
    '\$' + $Value.ToString($pattern, $culture)
}

$refute = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$outcomeMatch = [regex]::Match($refute, '(?s)## Outcome table.*?```json\s*(\[.*?\])\s*```')
if (-not $outcomeMatch.Success) { throw 'Final outcome table was not found.' }
$outcomes = $outcomeMatch.Groups[1].Value | ConvertFrom-Json
$sensitivitySection = [regex]::Match($refute, '(?s)## Sensitivities\s*(.*?)## Change log').Groups[1].Value
$sensitivityRows = [regex]::Matches($sensitivitySection, '(?m)^\|\s*[A-E]\s*\|([^\r\n]+)')
if ($outcomes.Count -ne 5 -or $sensitivityRows.Count -ne $outcomes.Count) {
    throw 'Final outcomes or sensitivities are incomplete.'
}

$weight = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $weight += [decimal]$outcome.probability
    $weightedFairValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($weight -ne 1) { throw "Outcome probabilities sum to $weight." }

$discountRate = $treasuryYield + $equityRiskPremium
$debtShare = $financingDebt / $investedCapital
$debtToEquity = $financingDebt / ($investedCapital - $financingDebt)
$equityBeta = $operatingAssetBeta * (1 + (1 - $normalizedTaxRate) * $debtToEquity)
$marketRate = $treasuryYield + $equityBeta * $equityRiskPremium
$marketRateRounded = [math]::Round($marketRate * 200, 0, [MidpointRounding]::AwayFromZero) / 200
$terminalReinvestment = $terminalGrowth / $discountRate

$lines = @(
    '## Valuation Summary', '',
    ('Probability-weighted fair value is **{0} per share**.' -f (Format-ShareValue $weightedFairValue)), '',
    '| Outcome | Probability | Value |', '|---|---:|---:|'
)
foreach ($outcome in $outcomes) {
    $probability = ([decimal]$outcome.probability).ToString('P0', $culture).Replace(' ', '')
    $lines += '| {0} | {1} | {2} |' -f $outcome.name, $probability, (Format-ShareValue $outcome.fair_value)
}
$lines += @('', '## Business Segments', '', '| Segment | Revenue share | Revenue growth | Operating income (USD millions) | Operating margin |', '|---|---:|---:|---:|---:|')
foreach ($segment in $segments) {
    $latest = [decimal]$segment.Latest
    $income = [decimal]$segment.Income
    $lines += ('| {0} | {1:P1} | {2:P1} | {3:N1} | {4:P1} |' -f
        $segment.Name, ($latest / $totalRevenue), ($latest / [decimal]$segment.Prior - 1), $income, ($income / $latest)).Replace(' %', '%')
}
$lines += @('', '## Risks', '', '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|')
for ($index = 0; $index -lt $sensitivityRows.Count; $index++) {
    $cells = [regex]::Matches($sensitivityRows[$index].Groups[1].Value, '\$([\d.]+)')
    if ($cells.Count -ne 4) { throw "Sensitivity row $index is incomplete." }
    $values = foreach ($cell in $cells) { Format-ShareValue ([decimal]$cell.Groups[1].Value) }
    if ($index -eq $sensitivityRows.Count - 1) { $values[3] = [string][char]0x2014 }
    $lines += '| {0} | {1} | {2} | {3} | {4} |' -f $outcomes[$index].name, $values[0], $values[1], $values[2], $values[3]
}
Set-Content -LiteralPath $outcomeTablePath -Value $lines -Encoding UTF8

"Probability sum: $weight"
"Weighted value before display formatting: $weightedFairValue"
"Discount rate: $discountRate"
"Debt share of invested capital: $debtShare"
"Relevered equity beta: $equityBeta"
"Market rate before display formatting: $marketRate"
"Market rate for report: {0:P1}" -f $marketRateRounded
"Terminal reinvestment share of after-tax operating profit: {0:P1}" -f $terminalReinvestment
$lines
