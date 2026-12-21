$ErrorActionPreference = 'Stop'
$outcomes = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json'))
$data = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json'))
$quote = [decimal]55.37
$quotedSession = 'December 18, 2026'
$marketRate = [decimal]0.090

function Money([decimal]$amount) {
    if ([math]::Abs($amount) -lt 5) { return ('\${0:F2}' -f $amount) }
    return ('\${0:F0}' -f $amount)
}
if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Decimal check failed' }
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($item in $outcomes) {
    $weighted += [decimal]$item.probability * [decimal]$item.fair_value
    $probability += [decimal]$item.probability
}
if ($probability -ne 1 -or $weighted -ne [decimal]94.4555) { throw 'Outcome totals do not match' }
$lines = @(
    'Weighted fair value {0}. Latest close {1} ({2}). Market rate {3:P1}.' -f (Money $weighted),(Money $quote),$quotedSession,$marketRate
    ''
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    foreach ($item in $outcomes) { '| {0} | {1:P0} | {2} |' -f $item.name,[decimal]$item.probability,(Money $item.fair_value) }
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    for ($i=0; $i -lt $outcomes.Count; $i++) {
        $item = $data.Sensitivities[$i]
        '| {0} | {1} | {2} | {3} | {4} |' -f $outcomes[$i].name,(Money $item.Minus100),(Money $item.Plus100),(Money $item.NoNewDebt),(Money $item.PreFade)
    }
)
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-values.md')
$lines
