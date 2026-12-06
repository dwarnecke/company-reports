param([switch] $Export)

$ErrorActionPreference = 'Stop'
$OutcomePath = Join-Path $PSScriptRoot '03-refute-verified-outcomes.json'
$SensitivityPath = Join-Path $PSScriptRoot '03-refute-audit.csv'
$MarketRate = [decimal]0.105
# ChartExchange and Google Finance mark this as the December 4 regular close.
$ClosingQuote = [decimal]11.99
$Culture = [Globalization.CultureInfo]::InvariantCulture

function Format-PerShare([decimal] $Amount) {
    $Digits = if ([math]::Abs($Amount) -lt [decimal]5) { 2 } else { 0 }
    $Rounded = [decimal]::Round($Amount, $Digits, [MidpointRounding]::AwayFromZero)
    '\$' + $Rounded.ToString("F$Digits", $Culture)
}

if ((Format-PerShare ([decimal]2.125)) -cne '\$2.13' -or
    (Format-PerShare ([decimal]19.7104)) -cne '\$20') {
    throw 'Known rounding calculation failed.'
}

$Outcomes = ConvertFrom-Json (Get-Content -Raw -LiteralPath $OutcomePath)
$Sensitivities = Import-Csv -LiteralPath $SensitivityPath
$ProbabilitySum = [decimal]0
$WeightedValue = [decimal]0
$ValueRows = @('| Outcome | Probability | Value |', '|---|---:|---:|')
$SensitivityRows = @(
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |',
    '|---|---:|---:|---:|---:|'
)
foreach ($Outcome in $Outcomes) {
    $Probability = [decimal]$Outcome.probability
    $FairValue = [decimal]$Outcome.fair_value
    $ProbabilitySum += $Probability
    $WeightedValue += $Probability * $FairValue
    $ValueRows += '| {0} | {1:0%} | {2} |' -f $Outcome.name, $Probability, (Format-PerShare $FairValue)
    $Case = $Sensitivities | Where-Object Name -ceq $Outcome.name
    if (@($Case).Count -ne 1) { throw 'The sensitivity row is missing or duplicated.' }
    $SensitivityRows += '| {0} | {1} | {2} | {3} | {4} |' -f $Outcome.name,
        (Format-PerShare ([decimal]$Case.RateMinus)), (Format-PerShare ([decimal]$Case.RatePlus)),
        (Format-PerShare ([decimal]$Case.NoNewDebt)), (Format-PerShare ([decimal]$Case.Freeze))
}
if ($ProbabilitySum -ne [decimal]1 -or $WeightedValue -ne [decimal]19.7104) {
    throw 'The outcome table failed the value check.'
}
$ValueSummary = 'Weighted fair value ' + (Format-PerShare $WeightedValue)
$MarketSummary = 'Market rate ' + $MarketRate.ToString('0.0%', $Culture)
$QuoteSummary = 'December 4 regular-session close ' + (Format-PerShare $ClosingQuote)
if ($ClosingQuote -le [decimal]$Outcomes[2].fair_value -or $ClosingQuote -ge [decimal]$Outcomes[1].fair_value) {
    throw 'The close lies outside the stated comparison with the two adjacent cases.'
}
$Output = @($ValueSummary, $MarketSummary, $QuoteSummary, '') + $ValueRows + @('') + $SensitivityRows
if ($Export) {
    $Output | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-value-tables.md')
}
$Output
