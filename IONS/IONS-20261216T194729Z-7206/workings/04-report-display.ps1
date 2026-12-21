$ErrorActionPreference = 'Stop'

# The last valuation array, final sensitivity values and the verified regular-session close.
$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md'
$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$blocks = [regex]::Matches($review, '(?s)```json\s*(\[.*?\])\s*```')
if ($blocks.Count -eq 0) { throw 'Missing final outcome array' }
$outcomes = $blocks[$blocks.Count-1].Groups[1].Value | ConvertFrom-Json
$recheck = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.csv'))
[decimal]$quote = 27.32

function Show-Dollar([decimal]$number) {
    $precision = 'F0'
    if ([math]::Abs($number) -lt 5) { $precision = 'F2' }
    '\$' + $number.ToString($precision, [cultureinfo]::InvariantCulture)
}

[decimal]$sum = 0
[decimal]$weighted = 0
$valueRows = @(for ($i=0; $i -lt $outcomes.Count; $i++) {
    $item = $outcomes[$i]
    $detail = $recheck[$i]
    [decimal]$value = $item.fair_value
    [decimal]$probability = $item.probability
    if ($item.name -cne $detail.Name -or $probability -ne [decimal]$detail.Probability -or $value -ne [math]::Round([decimal]$detail.Corrected,2)) { throw "Final outcome mismatch at index $i" }
    $sum += $probability
    $weighted += $probability * $value
    '| {0} | {1:P0} | {2} |' -f $item.name,$probability,(Show-Dollar $value)
})
if ($outcomes.Count -ne 9 -or $sum -ne 1) { throw 'Invalid outcome count or probability total' }

$reportTables = @(
    ('Weighted fair value {0}; December 16, 2026 close {1}' -f (Show-Dollar $weighted),(Show-Dollar $quote))
    ''
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    $valueRows
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    foreach ($detail in $recheck) {
        '| {0} | {1} | {2} | {3} | {4} |' -f $detail.Name,(Show-Dollar $detail.Down),(Show-Dollar $detail.Up),(Show-Dollar $detail.NoBorrow),(Show-Dollar $detail.HoldRatios)
    }
)
$reportTables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-display.md') -Encoding UTF8
$reportTables
