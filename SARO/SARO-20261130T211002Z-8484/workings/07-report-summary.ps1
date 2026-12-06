$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path (Split-Path -Parent $PSScriptRoot) '06-review.md'
$assetReturn = [decimal]0.0882
$debtCost = [decimal]0.06
$cashTaxRate = [decimal]0.25
$debtShare = [decimal]0.477888178197311236638939017
$engineSales = [decimal]5353.953
$componentSales = [decimal]708.560

function Get-EquityReturn([decimal]$OperatingReturn, [decimal]$BorrowingCost, [decimal]$TaxRate, [decimal]$DebtWeight) {
    ($OperatingReturn - $BorrowingCost * (1 - $TaxRate) * $DebtWeight) / (1 - $DebtWeight)
}

if ((Get-EquityReturn 0.1 0.05 0 0.5) -ne [decimal]0.15) {
    throw 'Known levered return check failed.'
}

$review = Get-Content -LiteralPath $reviewPath -Encoding UTF8 -Raw
$pattern = '(?s)\x60{3}json\s*(\[[^\x60]*\])\s*\x60{3}'
$matches = [regex]::Matches($review, $pattern)
if ($matches.Count -ne 1) { throw 'Expected one final outcomes block in the review.' }
$outcomes = $matches[0].Groups[1].Value | ConvertFrom-Json
if ($outcomes.Count -ne 4) { throw 'Expected four final outcomes.' }

$weighted = [decimal]0
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += [decimal]$outcome.probability
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probabilitySum -ne 1) { throw 'Probabilities do not sum to one.' }
$marketRate = Get-EquityReturn $assetReturn $debtCost $cashTaxRate $debtShare
[pscustomobject]@{
    WeightedValue = $weighted
    ReportValue = [math]::Round($weighted, 0)
    ProbabilitySum = $probabilitySum
    MarketRate = $marketRate
    RoundedMarketRate = [math]::Round($marketRate * 200) / 200
    SegmentShareEngine = $engineSales / ($engineSales + $componentSales)
    SegmentShareComponent = $componentSales / ($engineSales + $componentSales)
} | Format-List

