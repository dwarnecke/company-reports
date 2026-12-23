$ErrorActionPreference = 'Stop'
$reviewPath = Join-Path $PSScriptRoot '..\03-refute.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$treasuryYield = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$ringCentralEquityBeta = [decimal]1.07  # Stock Analysis, Stock Price Statistics, December 21, 2026.
$marketRateStep = [decimal]0.005
$culture = [Globalization.CultureInfo]::InvariantCulture

function Read-Section([string]$Content,[string]$Heading) {
    $pattern = '(?ms)^## ' + [regex]::Escape($Heading) + '\r?\n(.*?)(?=^## |\z)'
    $match = [regex]::Match($Content,$pattern)
    if (-not $match.Success) { throw "Missing section $Heading" }
    $match.Groups[1].Value
}

function Read-Decimal([string]$Value) {
    [decimal]::Parse($Value.Replace('$','').Replace([string][char]0x2212,'-'), $culture)
}

function Format-SharePrice([decimal]$Value) {
    $places = 0
    if ([math]::Abs($Value) -lt 5) { $places = 2 }
    '\$' + [math]::Round($Value,$places,[MidpointRounding]::AwayFromZero).ToString("F$places",$culture)
}

$review = Get-Content -LiteralPath $reviewPath -Encoding UTF8 -Raw
$research = Get-Content -LiteralPath $researchPath -Encoding UTF8 -Raw
$outcomes = [ordered]@{}
$weight = [decimal]0
$weightedValue = [decimal]0
foreach ($line in ((Read-Section $review 'Outcome table') -split '\r?\n')) {
    if ($line -notmatch '^\|\s*([A-Z])\s*\|\s*([^|]+?)\s*\|\s*(\d\.\d+)\s*\|\s*(\$\d+\.\d+)\s*\|$') { continue }
    $outcome = [pscustomobject]@{
        Name = $Matches[2]
        Probability = Read-Decimal $Matches[3]
        Value = Read-Decimal $Matches[4]
    }
    $outcomes.Add($Matches[1],$outcome)
    $weight += $outcome.Probability
    $weightedValue += $outcome.Probability*$outcome.Value
}
if ($weight -ne 1 -or $outcomes.Count -ne 7) { throw 'Outcome count or probability total fails' }
$marketRateRaw = $treasuryYield + $equityRiskPremium*$ringCentralEquityBeta
$marketRate = [math]::Round($marketRateRaw/$marketRateStep,0,[MidpointRounding]::AwayFromZero)*$marketRateStep
$output = @(
    "Weighted fair value from the final outcome table: $weightedValue ($(Format-SharePrice $weightedValue) for report)"
    'Market rate from the company equity beta: ' + $marketRate.ToString('P1',$culture).Replace(' ','')
    ''
    '| Outcome | Probability | Per-share value |'
    '|---|---:|---:|'
    foreach ($outcome in $outcomes.Values) {
        '| ' + $outcome.Name + ' | ' + $outcome.Probability.ToString('F2',$culture) + ' | ' + (Format-SharePrice $outcome.Value) + ' |'
    }
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    $checked = 0
    foreach ($line in ((Read-Section $review 'Sensitivities') -split '\r?\n')) {
        if ($line -notmatch '^\|\s*([A-Z])\s*\|(.+)\|$') { continue }
        $case = $outcomes[$Matches[1]]
        $sensitivity = @($Matches[2] -split '\|' | ForEach-Object { Read-Decimal $_.Trim() })
        if ($sensitivity.Count -ne 4 -or $sensitivity[-1] -ne $case.Value) { throw "Sensitivity mismatch for $($case.Name)" }
        '| ' + $case.Name + ' | ' + (($sensitivity | ForEach-Object { Format-SharePrice $_ }) -join ' | ') + ' |'
        $checked++
    }
    if ($checked -ne $outcomes.Count) { throw 'Missing sensitivity' }
    ''
    '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
    '|---|---:|---:|---:|---:|'
    foreach ($line in ((Read-Section $research 'Financials') -split '\r?\n')) {
        if ($line -notmatch '^\|\s*([^|]+?)\s*\|\s*([\d,\u2212.-]+)\s*\|\s*([\d,\u2212.-]+)\s*\|\s*([\d,\u2212.-]+)\s*\|\s*([\d,\u2212.-]+)\s*\|$') { continue }
        $label = $Matches[1] -replace ' \((S|D)(,[^)]+)?\)$'
        $numbers = foreach ($i in 2..5) {
            [math]::Round((Read-Decimal $Matches[$i]),1,[MidpointRounding]::AwayFromZero).ToString('N1',$culture)
        }
        '| ' + $label + ' | ' + ($numbers -join ' | ') + ' |'
    }
)
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$output
