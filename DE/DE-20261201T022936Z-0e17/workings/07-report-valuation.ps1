$outcomes = @(
    @{ Name = 'Dealer Continuity'; Probability = [decimal]0.40; Value = [decimal]307.14 }
    @{ Name = 'Precision Platform'; Probability = [decimal]0.20; Value = [decimal]324.01 }
    @{ Name = 'Aftermarket Competition'; Probability = [decimal]0.20; Value = [decimal]233.80 }
    @{ Name = 'Roadbuilding Integration'; Probability = [decimal]0.10; Value = [decimal]327.10 }
    @{ Name = 'Finance Partnership'; Probability = [decimal]0.09; Value = [decimal]300.66 }
    @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.01; Value = [decimal]0.00 }
)
$consolidatedRevenue = [decimal]47704
$segments = @(
    @{ Name = 'Production & Precision Agriculture'; Latest = [decimal]15682; Prior = [decimal]17311; Profit = [decimal]1778 }
    @{ Name = 'Small Agriculture & Turf'; Latest = [decimal]11739; Prior = [decimal]10224; Profit = [decimal]1771 }
    @{ Name = 'Construction & Forestry'; Latest = [decimal]13871; Prior = [decimal]11382; Profit = [decimal]1473 }
    @{ Name = 'Financial Services'; Latest = [decimal]5502; Prior = [decimal]5821; Profit = [decimal]1129 }
)
$treasuryYield = [decimal]4.93
$equityRiskPremium = [decimal]4.41
$fiscalReturns = @([decimal]12.29, [decimal]9.14, [decimal]8.26)
$generalDebt = [decimal]55714
$investedCapital = [decimal]81136
$cash = [decimal]7211
$marketableSecurities = [decimal]1324
$generalShortTermDebt = [decimal]15102
$securitizationDebt = [decimal]5503
$closingQuote = [decimal]658.96

$discountDivisor = [decimal]1
foreach ($period in 1..2) {
    $discountDivisor *= [decimal]1.10
}
$knownPresentValue = [decimal]100 / $discountDivisor
if ([decimal]::Round($knownPresentValue, 4) -ne [decimal]82.6446) {
    throw 'Decimal discount check failed.'
}

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilityTotal -ne [decimal]1) {
    throw 'Outcome probabilities must sum to one.'
}

$returnTotal = [decimal]0
foreach ($return in $fiscalReturns) {
    $returnTotal += $return
}
$meanReturn = $returnTotal / $fiscalReturns.Count
$marketRate = [decimal]::Round($meanReturn * [decimal]2) / [decimal]2

[pscustomobject]@{
    DiscountCheck = $knownPresentValue
    WeightedFairValue = $weightedValue
    DiscountRatePercent = $treasuryYield + $equityRiskPremium
    AverageHistoricalReturnPercent = $meanReturn
    MarketRatePercent = $marketRate
    DebtSharePercent = [decimal]100 * $generalDebt / $investedCapital
    CashAndSecuritiesMillions = $cash + $marketableSecurities
    ShortTermDebtMillions = $generalShortTermDebt + $securitizationDebt
    SessionClose = $closingQuote
}

$segments | ForEach-Object {
    [pscustomobject]@{
        Segment = $_.Name
        RevenueSharePercent = [decimal]100 * $_.Latest / $consolidatedRevenue
        SalesGrowthPercent = [decimal]100 * ($_.Latest - $_.Prior) / $_.Prior
        MarginPercent = [decimal]100 * $_.Profit / $_.Latest
    }
} | Format-Table
