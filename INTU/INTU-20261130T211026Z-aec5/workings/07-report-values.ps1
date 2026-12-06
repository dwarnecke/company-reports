$ErrorActionPreference = 'Stop'

# USD millions. Segment figures use the FY2026 Form 10-K presentation.
$latestRevenue = [decimal]21448
$latestOperatingIncome = [decimal]5884
$businessRevenue = [decimal]12864
$priorBusinessRevenue = [decimal]11077
$recastBusinessIncome = [decimal]8928
$recastMailchimpIncome = [decimal]604
$fy26CostReallocatedToMailchimp = [decimal]355
$consumerRevenue = [decimal]8584
$priorConsumerRevenue = [decimal]7754
$consumerIncome = [decimal]6308

# November 30, 2026 regular-session close, Investing.com historical prices.
$regularClose = [decimal]270.54
$marketReturnJudgment = [decimal]0.09
$marketReturnStep = [decimal]0.005
$debtShare = [decimal]6000 / 19412

$locale = [System.Globalization.CultureInfo]::InvariantCulture
$recordFolder = Split-Path -Parent $PSScriptRoot
$review = Get-Content -LiteralPath (Join-Path $recordFolder '06-review.md') -Raw -Encoding UTF8
$refute = Get-Content -LiteralPath (Join-Path $recordFolder '04-refute.md') -Raw -Encoding UTF8
$model = Get-Content -LiteralPath (Join-Path $recordFolder '03-model.md') -Raw -Encoding UTF8
if (([decimal]121 / [decimal]1.10 / [decimal]1.10) -ne [decimal]100) { throw 'Known decimal calculation failed.' }

function Format-Dollars([decimal]$Number) {
    $format = '0'
    if ([math]::Abs($Number) -lt 5) { $format = '0.00' }
    $Number.ToString($format, $locale)
}

function Get-Sensitivities([string]$Document,[string]$Id) {
    $block = [regex]::Match($Document,'(?ms)^## Sensitivities\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    $line = [regex]::Match($block,'(?m)^\| ' + $Id + ' \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|')
    if (!$line.Success) { throw "Missing sensitivities for $Id." }
    for ($i = 1; $i -lt 5; $i++) { Format-Dollars ([decimal]$line.Groups[$i].Value) }
}

$businessIncome = $recastBusinessIncome + $recastMailchimpIncome + $fy26CostReallocatedToMailchimp
$unallocated = $latestOperatingIncome - $businessIncome - $consumerIncome
if ($businessRevenue + $consumerRevenue -ne $latestRevenue) { throw 'Annual revenue reconciliation failed.' }

$segmentMetrics = @(
    [pscustomobject]@{ Segment = 'Global Business Solutions'; Share = $businessRevenue / $latestRevenue
        Growth = $businessRevenue / $priorBusinessRevenue - 1; OperatingIncome = $businessIncome; Margin = $businessIncome / $businessRevenue }
    [pscustomobject]@{ Segment = 'Consumer'; Share = $consumerRevenue / $latestRevenue
        Growth = $consumerRevenue / $priorConsumerRevenue - 1; OperatingIncome = $consumerIncome; Margin = $consumerIncome / $consumerRevenue }
)
foreach ($segment in $segmentMetrics) {
    '{0}: revenue share {1:P1}, growth {2:P1}, operating income {3:F2} billion, operating margin {4:P1}' -f
        $segment.Segment,$segment.Share,$segment.Growth,($segment.OperatingIncome / 1000),$segment.Margin
}
'Unallocated corporate costs: {0:F2} billion' -f ($unallocated / 1000)

$json = [regex]::Match($review,'(?ms)^[\x60]{3}json\s*(\[[\s\S]*?\])\s*[\x60]{3}').Groups[1].Value
$outcomes = ConvertFrom-Json -InputObject $json
if ($outcomes.Count -ne 5) { throw 'Expected five reviewed outcomes.' }
$weighted = [decimal]0
$probability = [decimal]0
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $outcome = $outcomes[$i]
    $id = [string][char](65 + $i)
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
    $sensitivitySource = $refute
    if ($id -eq 'E') { $sensitivitySource = $model }
    $tests = Get-Sensitivities $sensitivitySource $id
    '{0}: probability {1:F2}, value {2}, sensitivities {3}' -f
        $outcome.name, [decimal]$outcome.probability, (Format-Dollars ([decimal]$outcome.fair_value)), ($tests -join ' / ')
}
if ($probability -ne 1 -or [math]::Round($weighted,2) -ne [decimal]373.68) { throw 'Reviewed weighted value mismatch.' }
$roundedMarketReturn = [math]::Round($marketReturnJudgment / $marketReturnStep) * $marketReturnStep
'Valuation {0} (unrounded weight {1}); regular-session close {2}; debt share {3:P1}; market return {4:P1}' -f
    (Format-Dollars $weighted), $weighted, (Format-Dollars $regularClose), $debtShare, $roundedMarketReturn
