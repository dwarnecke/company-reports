# Presentation calculations for the 30 November 2026 Broadcom report.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$reportFolder = Split-Path -Parent $PSScriptRoot
$culture = [System.Globalization.CultureInfo]::InvariantCulture
[decimal]$marketReturn = 0.110  # Market required return judgment set before retrieving the quote.
[decimal]$regularClose = 324.30 # MarketScreener, AVGO Nasdaq regular close, 30 November 2026.
[decimal]$filedRevenue = 63.887 # Broadcom FY2025 Form 10-K, Note 13, USD billions.
[decimal]$filedDebt = 59.419
[decimal]$filedCapital = 141.756
$segments = @(
    @{Name='Semiconductor Solutions'; Revenue=[decimal]36.858; PriorRevenue=[decimal]30.096; EBIT=[decimal]21.232},
    @{Name='Infrastructure Software'; Revenue=[decimal]27.029; PriorRevenue=[decimal]21.478; EBIT=[decimal]20.765}
)
[decimal]$unallocated = -16.513

function Get-Rounded([decimal]$Amount, [int]$Digits) {
    [decimal]::Round($Amount, $Digits, [MidpointRounding]::AwayFromZero)
}

function Get-PerShareDisplay([decimal]$Amount) {
    if ([Math]::Abs($Amount) -lt [decimal]5) { return (Get-Rounded $Amount 2).ToString('F2', $culture) }
    (Get-Rounded $Amount 0).ToString('F0', $culture)
}

if ((Get-PerShareDisplay ([decimal]4.125)) -ne '4.13') { throw 'Known decimal rounding check failed.' }
if (([decimal]80*[decimal]0.6 + [decimal]12.5*[decimal]0.4) -ne [decimal]53) {
    throw 'Known probability weighting check failed.'
}

$review = Get-Content -LiteralPath (Join-Path $reportFolder '06-review.md') -Raw -Encoding UTF8
$jsonBlock = [regex]::Match($review, '(?s)```json\s*(?<json>\[.*?\])\s*```')
if (!$jsonBlock.Success) { throw 'Reviewed outcome JSON block missing.' }
$outcomes = ConvertFrom-Json -InputObject $jsonBlock.Groups['json'].Value
[decimal]$weightedValue = 0
[decimal]$totalProbability = 0
foreach ($row in $outcomes) {
    $weightedValue += [decimal]$row.probability * [decimal]$row.fair_value
    $totalProbability += [decimal]$row.probability
    '{0} | {1:F2} | {2}' -f $row.name, ([decimal]$row.probability), (Get-PerShareDisplay ([decimal]$row.fair_value))
}
if ($totalProbability -ne [decimal]1 -or (Get-Rounded $weightedValue 2) -ne [decimal]413.03) {
    throw 'The reviewed outcome inputs failed their weighting check.'
}
'Weighted value USD {0:F6}, displayed {1} | regular close {2} | market rate {3:P1}' -f $weightedValue,
    (Get-PerShareDisplay $weightedValue), (Get-PerShareDisplay $regularClose), $marketReturn
'Debt share {0:F1}%' -f (Get-Rounded (100*$filedDebt/$filedCapital) 1)

foreach ($segment in $segments) {
    [decimal]$revenueShare = 100 * $segment.Revenue / $filedRevenue
    [decimal]$revenueGrowth = 100 * ($segment.Revenue / $segment.PriorRevenue - 1)
    [decimal]$operatingMargin = 100 * $segment.EBIT / $segment.Revenue
    '{0} | {1:F1}% | {2:F1}% | {3:F2} | {4:F1}%' -f $segment.Name, (Get-Rounded $revenueShare 1),
        (Get-Rounded $revenueGrowth 1), (Get-Rounded $segment.EBIT 2), (Get-Rounded $operatingMargin 1)
}
'Unallocated costs | {0:F2}' -f (Get-Rounded $unallocated 2)

$research = Get-Content -LiteralPath (Join-Path $reportFolder '01-research.md') -Raw -Encoding UTF8
$baseline = [regex]::Match($research, '(?ms)^## Baseline\s*$(?<rows>.*?)(?=^## Segments\s*$)')
if (!$baseline.Success) { throw 'Research baseline table missing.' }
foreach ($line in ($baseline.Groups['rows'].Value -split '\r?\n')) {
    if (!$line.StartsWith('| ') -or $line.StartsWith('| Line ')) { continue }
    $cells = $line.Trim('|').Split('|').Trim()
    $display = foreach ($cell in $cells[1..4]) {
        if ($cell -match '^(?:\u2212|-)?[0-9,]+$') {
            [decimal]$millions = [decimal]::Parse($cell.Replace([char]0x2212,[char]0x002D), $culture)
            (Get-Rounded ($millions/[decimal]1000) 2).ToString('F2', $culture)
        } else { $cell }
    }
    '{0} | {1}' -f $cells[0], ($display -join ' | ')
}

$comparison = Get-Content -LiteralPath (Join-Path $reportFolder '05-compare.md') -Raw -Encoding UTF8
$sensitivity = [regex]::Match($comparison, '(?ms)^## Sensitivities\s*$(?<rows>.*?)(?=^## Outcome table\s*$)')
if (!$sensitivity.Success) { throw 'Sensitivity table missing.' }
$sensitivityRows = [regex]::Matches($sensitivity.Groups['rows'].Value, '(?m)^\| [A-Z] \|[^\r\n]+')
if ($sensitivityRows.Count -ne $outcomes.Count) { throw 'Sensitivity rows do not cover the reviewed outcomes.' }
for ($rowIndex = 0; $rowIndex -lt $outcomes.Count; $rowIndex++) {
    $cells = $sensitivityRows[$rowIndex].Value.TrimEnd().Trim('|').Split('|').Trim()
    $display = foreach ($cell in $cells[1..4]) {
        if ($cell.StartsWith('$')) { Get-PerShareDisplay ([decimal]::Parse($cell.Substring(1), $culture)) }
        else { $cell }
    }
    '{0} | {1}' -f $outcomes[$rowIndex].name, ($display -join ' | ')
}
