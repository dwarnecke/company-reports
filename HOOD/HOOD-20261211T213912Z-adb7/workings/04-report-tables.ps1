[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$treasuryYield = [decimal]4.93
$equityPremium = [decimal]4.62
$systematicExposure = [decimal]1.2
$regularClose = [decimal]67.13
$rounding = [MidpointRounding]::AwayFromZero
$outcomes = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json'))
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')

function Format-Dollars([decimal]$amount) {
    $places = 0
    if ([Math]::Abs($amount) -lt 5) { $places = 2 }
    '\$' + [decimal]::Round($amount,$places,$rounding).ToString("F$places", [Globalization.CultureInfo]::InvariantCulture)
}

if ((Format-Dollars ([decimal]39.50)) -ne '\$40') { throw 'Midpoint test failed' }
$probability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability*[decimal]$outcome.fair_value
}
if ($probability -ne 1 -or $weightedValue -ne [decimal]30.4079) { throw 'Final outcome table does not reproduce' }

$marketRate = [decimal]::Round(($treasuryYield+$systematicExposure*$equityPremium)*2,0,$rounding)/2
$summary = @(
    '# Report value and sensitivity tables',
    '',
    "Weighted share value before presentation rounding is $weightedValue.",
    "Report fair value is $(Format-Dollars $weightedValue) and the regular close is $(Format-Dollars $regularClose).",
    "Market rate is $marketRate%.",
    '',
    '| Outcome | Probability | Value |',
    '|---|---:|---:|'
)
foreach ($outcome in $outcomes) {
    $summary += "| $($outcome.name) | $([decimal]$outcome.probability*100)% | $(Format-Dollars ([decimal]$outcome.fair_value)) |"
}
$summary += '', '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |', '|---|---:|---:|---:|---:|'
foreach ($case in $sensitivities) {
    $values = @($case.Minus100bp,$case.Plus100bp,$case.NoBorrow,$case.PreFade | ForEach-Object { Format-Dollars ([decimal]$_) })
    $summary += '| ' + $case.Name + ' | ' + ($values -join ' | ') + ' |'
}
$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$summary
