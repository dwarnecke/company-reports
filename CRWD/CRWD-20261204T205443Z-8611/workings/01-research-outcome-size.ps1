# Judgment inputs in USD billions unless noted. Sources are in the research report.
$ErrorActionPreference = 'Stop'
$crwdTrailing = [decimal]5.745320
$zsYear = [decimal]3.352523
$zsNewQuarter = [decimal]0.949326
$zsOldQuarter = [decimal]0.788112
$broad2029 = [decimal]300
$coreWeight = [decimal]0.60
$combinedWeight = [decimal]0.69
$annualMarketGrowth = [decimal]0.09
$marketYears = 7
$comparableRevenueShare = [decimal]0.95
$outcomes = @(
    @{Id='A'; P=[decimal]0.45; P5=@(13.5,8,2.5); P10=@(24,14,7); Combined=$true},
    @{Id='B'; P=[decimal]0.25; P5=@(13,7); P10=@(22,11); Combined=$true},
    @{Id='C'; P=[decimal]0.05; P5=@(9.5,5.5); P10=@(11,7); Combined=$true},
    @{Id='D'; P=[decimal]0.20; P5=@(13); P10=@(21); Combined=$false},
    @{Id='E'; P=[decimal]0.04; P5=@(9); P10=@(10); Combined=$false},
    @{Id='F'; P=[decimal]0.01}
)

$zsTrailing = $zsYear + $zsNewQuarter - $zsOldQuarter
'Zscaler TTM and simple combined TTM, USD bn = {0:F3}, {1:F3}' -f $zsTrailing, ($crwdTrailing + $zsTrailing)
$factor = [decimal]1
foreach ($year in 1..$marketYears) { $factor *= 1 + $annualMarketGrowth }
$coreExact = $broad2029 * $coreWeight * $factor
$combinedExact = $broad2029 * $combinedWeight * $factor
$coreMarket = [decimal]::Round($coreExact / 10) * 10
$combinedMarket = [decimal]::Round($combinedExact / 10) * 10
'Market before rounding, core and combined, USD bn = {0:F3}, {1:F3}' -f $coreExact, $combinedExact
$sum = [decimal]0
foreach ($outcome in $outcomes) {
    $sum += $outcome.P
    if ($outcome.Id -eq 'F') { continue }
    $revenue5 = [decimal]0
    $revenue10 = [decimal]0
    foreach ($component in $outcome.P5) { $revenue5 += [decimal]$component }
    foreach ($component in $outcome.P10) { $revenue10 += [decimal]$component }
    $market = $coreMarket
    if ($outcome.Combined) { $market = $combinedMarket }
    $share = $revenue10 * $comparableRevenueShare / $market
    '{0} | {1:P0} | {2:F1} | {3:F1} | {4:F0} | {5:P1}' -f $outcome.Id, $outcome.P, $revenue5, $revenue10, $market, $share
}
if ($sum -ne [decimal]1) { throw 'Probabilities do not sum to one' }
'Probability sum = {0:P0}' -f $sum

