Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Refutation outcome table and FY2025 segment table. Amounts are USD millions.
$outcomePath = Join-Path $PSScriptRoot '03-refute-outcome-table.csv'
$latestRevenue = [decimal]21193
$segments = @(
    @{ Name = 'Merchant Solutions'; Revenue = [decimal]10140; Previous = [decimal]9631; EBIT = [decimal]3502 }
    @{ Name = 'Financial Solutions'; Revenue = [decimal]9664; Previous = [decimal]9477; EBIT = [decimal]4380 }
)
$ordinaryFinancingCost = [decimal]0.056
$ordinaryResidualEquityPremium = [decimal]0.05
$halfPoint = [decimal]0.005
$weightedValue = [decimal]0
$probabilities = [decimal]0
$outcomes = Import-Csv -LiteralPath $outcomePath

if ([decimal]0.25 * [decimal]8 -ne [decimal]2) { throw 'Decimal calculation check failed.' }
foreach ($outcome in $outcomes) {
    $weightedValue += [decimal]$outcome.Probability * [decimal]$outcome.FairValue
    $probabilities += [decimal]$outcome.Probability
}
if ($outcomes.Count -ne 6 -or $probabilities -ne [decimal]1 -or [decimal]::Round($weightedValue, 2) -ne [decimal]85.47) {
    throw 'Outcome or weighted valuation mismatch.'
}
$marketRate = [decimal]::Round(($ordinaryFinancingCost + $ordinaryResidualEquityPremium) / $halfPoint, 0) * $halfPoint
'Weighted value {0}; nearest dollar {1}; market rate {2:P1}' -f $weightedValue, [decimal]::Round($weightedValue, 0), $marketRate

foreach ($segment in $segments) {
    $share = $segment.Revenue / $latestRevenue
    $growth = ($segment.Revenue - $segment.Previous) / $segment.Previous
    $margin = $segment.EBIT / $segment.Revenue
    '{0}: share {1:P1}, growth {2:P1}, margin {3:P1}' -f $segment.Name, $share, $growth, $margin
}

$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-sensitivities.csv')
foreach ($outcome in $outcomes) {
    $values = $sensitivities | Where-Object ID -eq $outcome.ID
    $rounded = foreach ($field in 'RateMinus', 'RatePlus', 'NoNewBorrowing', 'PreFade') {
        [decimal]::Round([decimal]$values.$field, 0)
    }
    '{0}: {1}' -f $outcome.Name, ($rounded -join ', ')
}
