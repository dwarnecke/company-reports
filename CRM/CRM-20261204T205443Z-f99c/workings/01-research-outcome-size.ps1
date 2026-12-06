$ErrorActionPreference = 'Stop'

# Salesforce historical TTM, October 31, 2026 Form 10-Q and FY26 Form 10-K.
$trailingRevenue = [decimal]'45.309'
# 2026 broad workflow-business spending base, research judgment anchored to Gartner
# $128bn CRM in 2024. P10 is the year ending December 4, 2036.
$startingMarket = [decimal]150
# Mid-case scale and matching-market revenue fractions are judgments.
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]'0.55'; P5=[decimal]68; P10=[decimal]86; MarketGrowth=[decimal]'0.055'; ShareScope=[decimal]'0.66' }
    [pscustomobject]@{ ID='B'; Probability=[decimal]'0.25'; P5=[decimal]82; P10=[decimal]130; MarketGrowth=[decimal]'0.085'; ShareScope=[decimal]'0.72' }
    [pscustomobject]@{ ID='C'; Probability=[decimal]'0.15'; P5=[decimal]52; P10=[decimal]50; MarketGrowth=[decimal]'0.045'; ShareScope=[decimal]'0.60' }
    [pscustomobject]@{ ID='D'; Probability=[decimal]'0.04'; P5=[decimal]45; P10=[decimal]48; MarketGrowth=[decimal]'0.055'; ShareScope=[decimal]'0.62' }
    [pscustomobject]@{ ID='E'; Probability=[decimal]'0.01'; P5=$null; P10=$null; MarketGrowth=$null; ShareScope=$null }
)
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }

$results = foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5) { continue }
    $marketP10 = $startingMarket
    for ($year = 1; $year -le 10; $year++) {
        $marketP10 *= [decimal]1 + $outcome.MarketGrowth
    }
    $matchingRevenue = $outcome.P10 * $outcome.ShareScope
    [pscustomobject]@{
        ID = $outcome.ID
        Probability = $outcome.Probability
        P5 = $outcome.P5
        P10 = $outcome.P10
        'P5 over TTM' = [decimal]::Round($outcome.P5 / $trailingRevenue, 2)
        'P10 over TTM' = [decimal]::Round($outcome.P10 / $trailingRevenue, 2)
        'P10 market' = [decimal]::Round($marketP10, 1)
        'P10 matching revenue' = [decimal]::Round($matchingRevenue, 1)
        'P10 share %' = [decimal]::Round([decimal]100 * $matchingRevenue / $marketP10, 1)
    }
}
$results | Format-Table -AutoSize
Write-Output ('Probability sum = ' + $probabilitySum)
