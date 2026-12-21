$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md'
$financialsPath = Join-Path (Split-Path $PSScriptRoot -Parent) '01-research.md'
$valuationsPath = Join-Path $PSScriptRoot '03-refute-corrected-valuations.csv'
$treasury = [decimal]0.0498
$marketPremium = [decimal]0.0462
$debtShare = [decimal]0.35379412082179
$operatingAssetBeta = [decimal]1
$currentInterestTaxShield = [decimal]0
$rateIncrement = [decimal]0.005
$descriptions = [ordered]@{
    'Frontline Adoption' = 'Ziftomenib wins a frontline label and gains substantial paid use across patient groups, with continued salvage sales and meaningful overseas royalties.'
    'Specialty Franchise' = 'Kura retains its adult relapsed or refractory AML niche, cuts trial and commercial costs, and earns royalties from selected foreign launches.'
    'Rival Displacement' = "A branded rival takes payer preference or frontline patients, shrinking Kura's salvage market and leaving a small outsourced business."
    'Solid Tumor Franchise' = 'Darlifarnib establishes a salivary-cancer foothold and a larger combination use, while Kura retains a specialty AML business.'
    'Early Generic Entry' = 'Same-molecule competition arrives ahead of expected patent expiry, reducing branded prices and volumes and prompting a sharp spending reset.'
    'Safety Restriction' = 'New safety evidence largely closes U.S. sales, prompting Kura to stop discretionary AML spending and retain limited foreign rights.'
    'Partner Exit' = 'Kyowa withdraws while KOMZIFTI remains marketable, prompting Kura to pause development and find replacement financing, licensing or distribution.'
    'Financing Restructuring' = 'Insufficient cash and financing force a distressed recapitalization, secured asset sale or liquidation, with senior claims consuming the proceeds.'
}

function Round-At([decimal]$number, [int]$places) {
    [math]::Round($number, $places, [MidpointRounding]::AwayFromZero)
}

function Format-ShareValue([decimal]$price) {
    if ($price -lt 5) { return '\$' + (Round-At $price 2).ToString('0.00') }
    return '\$' + (Round-At $price 0).ToString('0')
}

function Format-FinancialCell([string]$cell) {
    $cell = $cell.Trim()
    $unicodeMinus = [char]0x2212
    if ($cell -match '^[+\u2212]?[\d.]+( / [+\u2212]?[\d.]+)?$') {
        return (($cell -split ' / ' | ForEach-Object {
            $sign = if ($_.StartsWith('+')) {'+'} elseif ($_.StartsWith([string]$unicodeMinus)) {[string]$unicodeMinus} else {''}
            $amount = [decimal]($_.TrimStart([char[]]@('+',$unicodeMinus)))
            $sign + (Round-At $amount 1).ToString('0.0')
        }) -join ' / ')
    }
    return $cell
}

$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$outcomesJson = [regex]::Match($review, '(?s)```json\s*(\[.*?\])\s*```\s*$').Groups[1].Value
if (-not $outcomesJson) { throw 'The review is missing its final outcome table.' }
$outcomes = ConvertFrom-Json $outcomesJson
$valuations = @{}
Import-Csv -LiteralPath $valuationsPath | ForEach-Object { $valuations[$_.Name] = $_ }
$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
$summary = @('| Outcome | Description | Probability | Value |','|---|---|---:|---:|')
$sensitivity = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach ($outcome in $outcomes) {
    $name = $outcome.name
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $latest = $valuations[$name]
    if ($probability -ne [decimal]$latest.Probability -or $value -ne (Round-At $latest.Price 2)) {
        throw "Sensitivity output differs from the final outcome for $name."
    }
    $probabilitySum += $probability
    $weightedFairValue += $probability * $value
    $summary += '| {0} | {1} | {2} | {3} |' -f $name,$descriptions[$name],$probability.ToString('0.00'),(Format-ShareValue $value)
    $sensitivity += '| {0} | {1} | {2} | {3} | {4} |' -f $name,(Format-ShareValue $latest.Lower),(Format-ShareValue $latest.Upper),(Format-ShareValue $latest.NoNewDebt),(Format-ShareValue $latest.Peak)
}
if ($probabilitySum -ne 1 -or $outcomes.Count -ne $descriptions.Count) { throw 'Missing outcomes or invalid probabilities.' }

$investigation = Get-Content -LiteralPath $financialsPath -Raw -Encoding UTF8
$financialTable = [regex]::Match($investigation, '(?s)### Financials\s*((?:\|[^\r\n]+\r?\n)+)').Groups[1].Value
if (-not $financialTable) { throw 'The company investigation is missing financials.' }
$financials = @('| Line, USD millions | Trailing twelve months to Sep. 30, 2026 | FY 2025 | FY 2024 | FY 2023 |','|---|---:|---:|---:|---:|')
foreach ($row in ($financialTable.Trim() -split '\r?\n' | Select-Object -Skip 2)) {
    $columns = $row.Trim('|').Split('|')
    $financials += '| {0} | {1} |' -f $columns[0].Trim(),(($columns | Select-Object -Skip 1 | ForEach-Object { Format-FinancialCell $_ }) -join ' | ')
}

# The operating-assets exposure is a market benchmark, levered at the disclosed
# gross book funded capital mix, with no current tax shield under cash losses.
$equityBeta = $operatingAssetBeta * (1+(1-$currentInterestTaxShield)*$debtShare/(1-$debtShare))
$marketRate = $treasury+$marketPremium*$equityBeta
$marketRateRounded = (Round-At ($marketRate/$rateIncrement) 0)*$rateIncrement

$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-outcomes.md') -Encoding UTF8
$sensitivity | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-sensitivities.md') -Encoding UTF8
$financials | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-financials.md') -Encoding UTF8
[pscustomobject]@{ ProbabilitySum=$probabilitySum; WeightedFairValue=$weightedFairValue; DisplayFairValue=(Format-ShareValue $weightedFairValue); MarketRate=$marketRate; DisplayMarketRate=$marketRateRounded.ToString('0.0%') } | Format-List
$summary
$financials
$sensitivity
