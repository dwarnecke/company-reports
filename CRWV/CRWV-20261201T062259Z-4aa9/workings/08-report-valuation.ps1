[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'

# Valuation inputs from the final Review and the recorded rate sources.
$tenYearNominalParYield = .0493d
$impliedEquityRiskPremium = .0462d
$averageBorrowingCost = .079d
$commonEquityIncrement = .040d
$marketRateIncrement = .005d
$sessionClose = 47.96d
$sessionDate = [datetime]'2026-11-30'
$reviewPath = Join-Path $PSScriptRoot '../07-review.md'

$knownFactor = 1d
foreach ($year in 1..2) { $knownFactor *= 1d+.10d }
if (121d/$knownFactor -ne 100d) { throw 'Known discount calculation failed' }

$discountRate = $tenYearNominalParYield+$impliedEquityRiskPremium
$marketRate = [decimal]::Round(($averageBorrowingCost+$commonEquityIncrement)/$marketRateIncrement,0,[MidpointRounding]::AwayFromZero)*$marketRateIncrement

$reviewText = Get-Content -Raw -Encoding UTF8 -LiteralPath $reviewPath
$jsonBlocks = [regex]::Matches($reviewText,'(?ms)^```json\s*\r?\n(.*?)^```')
if ($jsonBlocks.Count -ne 1) { throw 'Expected one final Review outcome block' }
$outcomes = ConvertFrom-Json -InputObject $jsonBlocks[0].Groups[1].Value
$weightedValue = 0d
$probabilityTotal = 0d
foreach ($row in $outcomes) {
    $weightedValue += [decimal]$row.probability*[decimal]$row.fair_value
    $probabilityTotal += [decimal]$row.probability
}
if ($probabilityTotal -ne 1d) { throw 'Final probabilities must sum to one' }

function Report-Dollar([decimal]$amount) {
    $digits = 0
    if ([math]::Abs($amount) -lt 5d) { $digits = 2 }
    return [decimal]::Round($amount,$digits,[MidpointRounding]::AwayFromZero)
}
$outcomes | ForEach-Object {
    [pscustomobject]@{Outcome=$_.name; Probability=$_.probability; PerShare=(Report-Dollar ([decimal]$_.fair_value))}
} | Format-Table -AutoSize

[pscustomobject]@{
    DiscountRate=$discountRate; MarketRate=$marketRate; ProbabilityTotal=$probabilityTotal
    WeightedFairValueUSD=$weightedValue; WeightedFairValueDisplayUSD=(Report-Dollar $weightedValue)
    RegularSessionDate=$sessionDate.ToString('yyyy-MM-dd'); RegularSessionCloseUSD=$sessionClose
    RegularSessionCloseDisplayUSD=(Report-Dollar $sessionClose)
} | Format-List

# Reuse the Review's unrounded sensitivity figures for display rounding only.
$review = & "$PSScriptRoot/07-review-reconciliation.ps1" -AsObject
$review.Sensitivities | ForEach-Object {
    [pscustomobject]@{ID=$_.ID; Minus=(Report-Dollar $_.Minus); Plus=(Report-Dollar $_.Plus); NoNew=(Report-Dollar $_.NoNew); PreFade=(Report-Dollar $_.PreFade)}
} | Format-Table -AutoSize
