$ErrorActionPreference = 'Stop'

# The company-specific equity return judgment precedes the market quote lookup.
# Renewing engineering software and simulation diversify cash receipts, while
# hardware and chip design spending retain economically cyclical exposure.
# This is a real return judgment conditional on owning the whole distribution.
$requiredRealReturn = .07d
$longRunInflation = .02d
$returnIncrement = .005d
$fiscalRevenue = 9774.0d
$reportedSegments = @(
    @{ Name='Design Automation'; Sales=7915.6d; PriorSales=5302.4d; Income=3606.1d }
    @{ Name='Design IP'; Sales=1858.4d; PriorSales=1751.8d; Income=476.9d }
)

$outcomePath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$outcomes = Get-Content -LiteralPath $outcomePath -Raw | ConvertFrom-Json
$selectedNominalReturn = (1d + $requiredRealReturn) * (1d + $longRunInflation) - 1d
$roundedMarketReturn = [decimal]::Round($selectedNominalReturn / $returnIncrement, 0) * $returnIncrement

$weightedValue = 0d
$totalProbability = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $totalProbability += [decimal]$outcome.probability
}
if ($totalProbability -ne 1d) { throw 'The outcome probabilities do not sum to one.' }
if (121d / (1.10d * 1.10d) -ne 100d) { throw 'Known decimal arithmetic check failed.' }

[pscustomobject]@{
    RealRequiredReturn = $requiredRealReturn
    LongRunInflation = $longRunInflation
    MarketReturn = $roundedMarketReturn
    ProbabilityTotal = $totalProbability
    WeightedFairValue = $weightedValue
    RoundedFairValue = [decimal]::Round($weightedValue, 0)
}

foreach ($segment in $reportedSegments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueSharePercent = [decimal]::Round(100d * $segment.Sales / $fiscalRevenue, 1)
        GrowthPercent = [decimal]::Round(100d * ($segment.Sales / $segment.PriorSales - 1d), 1)
        MarginPercent = [decimal]::Round(100d * $segment.Income / $segment.Sales, 1)
    } | Format-List
}
