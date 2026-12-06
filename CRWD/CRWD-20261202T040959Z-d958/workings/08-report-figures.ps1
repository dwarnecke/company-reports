$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$reviewPath = Join-Path $PSScriptRoot '..\07-review.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$regularClose = 232.97d
$quoteDate = '2026-12-01'
$marketRate = 0.105d

function Get-Section([string]$path, [string]$heading) {
    $document = Get-Content -Raw -Encoding UTF8 -LiteralPath $path
    $pattern = '(?ms)^## ' + [regex]::Escape($heading) + '\r?\n(.*?)(?=^## |\z)'
    $section = [regex]::Match($document, $pattern)
    if (!$section.Success) { throw "Missing $heading in $path" }
    $section.Groups[1].Value
}

function Format-ShareValue([decimal]$value) {
    $format = if ([Math]::Abs($value) -lt 5d) { '0.00' } else { '0' }
    '\$' + $value.ToString($format, $culture)
}

if (0.4d * 20d + 0.6d * 10d -ne 14d) { throw 'Known weighted value check failed' }

$outcomes = [regex]::Matches((Get-Section $reviewPath 'Outcome table'),
    '(?m)^\| [A-E] \| ([^|]+?) \| (\d\.\d+) \| \$(\d+\.\d{2}) \|')
if ($outcomes.Count -ne 5) { throw 'Expected five reviewed outcomes' }

$weighted = 0d
$probabilityTotal = 0d
$highest = 0d
$lowest = [decimal]::MaxValue
foreach ($outcome in $outcomes) {
    $name = $outcome.Groups[1].Value
    $probability = [decimal]$outcome.Groups[2].Value
    $value = [decimal]$outcome.Groups[3].Value
    $weighted += $probability * $value
    $probabilityTotal += $probability
    $highest = [Math]::Max($highest, $value)
    $lowest = [Math]::Min($lowest, $value)
    '{0} | {1:P0} | {2}' -f $name, $probability, (Format-ShareValue $value)
}
if ($probabilityTotal -ne 1d) { throw 'Probabilities must total 1' }

'Weighted, before display rounding: {0}' -f $weighted
'Weighted, displayed: {0}' -f (Format-ShareValue $weighted)
'Range, displayed: {0} to {1}' -f (Format-ShareValue $lowest), (Format-ShareValue $highest)
'Close, displayed: {0} on {1}' -f (Format-ShareValue $regularClose), $quoteDate
'Close above range: {0}' -f ($regularClose -gt $highest)
'Market rate: {0:F1}%' -f ($marketRate * 100d)

$baseline = Get-Section $researchPath 'Baseline'
foreach ($line in ($baseline -split '\r?\n')) {
    if ($line -notmatch '^\| (?!Line \|)') { continue }
    $cells = ($line.Trim('|') -split '\|').Trim()
    for ($i = 1; $i -lt $cells.Count; $i++) {
        $amount = $cells[$i].Replace([char]0x2212, '-').Replace(',', '')
        $percent = $amount.EndsWith('%')
        $number = [decimal]::Parse($amount.TrimEnd('%'), $culture)
        $formatted = $number.ToString('#,##0.0', $culture).Replace('-', [string][char]0x2212)
        $cells[$i] = if ($percent) { $formatted + '%' } else { $formatted }
    }
    '| ' + ($cells -join ' | ') + ' |'
}
