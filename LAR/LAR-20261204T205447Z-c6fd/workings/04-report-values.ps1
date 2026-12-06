$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

[decimal]$marketRate = '0.110'
[decimal]$exarLatestRevenue = '271.467'
[decimal]$exarPriorRevenue = '197.685'
[decimal]$exarLatestOperatingIncome = '1.379'
[decimal]$exarLtmOperatingIncome = '296.025'
[decimal]$exarLtmFinanceCost = '106.406'
$source = Join-Path $PSScriptRoot '03-refute-outcomes.json'

if ([decimal]110 / (1 + [decimal]'0.10') -ne [decimal]100) {
    throw 'Decimal check failed'
}
$outcomes = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $source -Raw)
[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    [decimal]$probability = $outcome.probability
    [decimal]$fairValue = $outcome.fair_value
    $probabilitySum += $probability
    $weightedValue += $probability * $fairValue
}
if ($probabilitySum -ne 1 -or $outcomes.Count -ne 7) { throw 'Outcome table does not reconcile' }
[pscustomobject]@{
    MarketRate = $marketRate.ToString('P1')
    Outcomes = $outcomes.Count
    Probability = $probabilitySum
    WeightedFairValue = $weightedValue
    ReportedFairValue = [math]::Round($weightedValue,2)
    ExarRevenueGrowth = (($exarLatestRevenue / $exarPriorRevenue) - 1).ToString('P1')
    ExarOperatingMargin = ($exarLatestOperatingIncome / $exarLatestRevenue).ToString('P1')
    ExarLtmInterestCoverage = [math]::Round($exarLtmOperatingIncome / $exarLtmFinanceCost,2)
} | Format-List
