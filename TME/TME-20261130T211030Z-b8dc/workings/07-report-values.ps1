# 07 Report | reproduce published rounding from the reviewed outcomes and filed baseline.
$ErrorActionPreference = 'Stop'
$fx = 6.6527d
# TME 2036 note coupon and judgmental incremental compensation for residual common cash flows.
$longNoteCouponPct = 5.65d
$commonPremiumPct = 5.00d
# Stock Analysis TME Overview, November 30, 2026, "At close" regular-session quote.
$quoteUSD = 10.26d
$quoteDate = '2026-11-30'
$root = Split-Path -Parent $PSScriptRoot
$rounding = [MidpointRounding]::AwayFromZero

if (0.25d*80d + 0.75d*20d -ne 35d) { throw 'Weighted return arithmetic check failed.' }

function Format-PerADS([decimal]$Amount) {
    $decimals = 0
    if ([Math]::Abs($Amount) -lt 5d) { $decimals = 2 }
    [Math]::Round($Amount,$decimals,$rounding).ToString("F$decimals",[Globalization.CultureInfo]::InvariantCulture)
}
function Format-USD-Billions([decimal]$Millions) {
    $billions = $Millions/1000d
    $decimals = 2
    if ($billions -ne 0d -and [Math]::Abs($billions) -lt 0.1d) { $decimals = 3 }
    [Math]::Round($billions,$decimals,$rounding).ToString("F$decimals",[Globalization.CultureInfo]::InvariantCulture)
}

$review = Get-Content -Raw -Encoding utf8 (Join-Path $root '06-review.md')
$start = $review.LastIndexOf('[')
$end = $review.LastIndexOf(']')
$outcomes = ConvertFrom-Json ($review.Substring($start,$end-$start+1))
$weighted = 0d
$totalWeight = 0d
foreach ($outcome in $outcomes) {
    $totalWeight += [decimal]$outcome.probability
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    "$($outcome.name) | $($outcome.probability.ToString('F2')) | $(Format-PerADS ([decimal]$outcome.fair_value))"
}
if ($totalWeight -ne 1d -or [Math]::Round($weighted,2,$rounding) -ne 13.25d) { throw 'Review reconciliation failed.' }
$marketRate = [Math]::Round(($longNoteCouponPct+$commonPremiumPct)*2d,0,$rounding)/2d
"Unrounded weighted value from Review's printed outcome values | $weighted"
"Rounded fair value | $(Format-PerADS $weighted)"
"Market rate percent | $marketRate"
"Regular close | $quoteDate | $quoteUSD | $(Format-PerADS $quoteUSD)"
if ($quoteUSD -le [decimal]$outcomes[2].fair_value -or $quoteUSD -ge [decimal]$outcomes[0].fair_value -or $quoteUSD -ge $weighted) {
    throw 'The market-close placement described in the report must be updated.'
}

$inTable = $false
foreach ($line in (Get-Content -Encoding utf8 (Join-Path $root '01-research.md'))) {
    if ($line -eq '## Baseline') { $inTable = $true }
    if ($line -eq '## Segments') { break }
    if (!$inTable -or $line -notmatch '^\|') { continue }
    $cells = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
    if ($cells.Count -ne 5 -or $cells[0] -eq 'Line' -or $cells[0] -match '^-+$') { continue }
    $outputCells = @($cells[0])
    foreach ($cell in $cells[1..4]) {
        if ($cell -match '\((?<filed>[\u2212-]?[0-9,]+)\)$') {
            $rawAmount = [decimal]($Matches.filed.Replace(',','').Replace([char]0x2212,[char]0x002D))
            $outputCells += Format-USD-Billions ($rawAmount/$fx)
        } else { $outputCells += $cell }
    }
    $outputCells -join ' | '
}

foreach ($source in @('05-compare.md','03-model.md')) {
    $readSensitivities = $false
    foreach ($line in (Get-Content -Encoding utf8 (Join-Path $root $source))) {
        if ($line -eq '## Sensitivities') { $readSensitivities = $true }
        if ($line -eq '## Outcome table') { break }
        if (!$readSensitivities) { continue }
        if (($source -eq '05-compare.md' -and $line -notmatch '^\| [ABC] \|') -or
            ($source -eq '03-model.md' -and $line -notmatch '^\| D \|')) { continue }
        $cells = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        $figures = foreach ($cell in $cells[1..4]) {
            if ($cell -match '^(?<value>[0-9.]+)') { Format-PerADS ([decimal]$Matches.value) } else { $cell }
        }
        @($cells[0]) + @($figures) -join ' | '
    }
}

