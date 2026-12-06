$ErrorActionPreference = 'Stop'

$outcomeTable = @(
    @{ Name = 'Durable Workshops'; Probability = 0.55d; Value = 34.69d }
    @{ Name = 'Partner Breakout'; Probability = 0.20d; Value = 53.24d }
    @{ Name = 'Occasion Erosion'; Probability = 0.20d; Value = 5.05d }
    @{ Name = 'Financial Restructuring'; Probability = 0.05d; Value = 0.00d }
)
$annualRevenue = 529.832d
$segments = @(
    @{ Name = 'Direct-to-Consumer'; Latest = 485.956d; Prior = 460.325d; Profit = 125.995d }
    @{ Name = 'Commercial'; Latest = 38.750d; Prior = 31.387d; Profit = 20.589d }
    @{ Name = 'International Franchising'; Latest = 5.126d; Prior = 4.692d; Profit = 1.351d }
)
$regularClose = 19.13d
$decemberPanelNetIncome = 36.97d
$durableNetIncome = 27.29d
$normalizedMarketCashYield = 0.075d
$matureNominalGrowth = 0.025d
$treasuryYield = 0.0508d
$equityPremium = 0.0462d

if ((12.34d * 0.1d) -ne 1.234d) { throw 'Decimal arithmetic check failed.' }
$probability = 0d
$weightedValue = 0d
foreach ($outcome in $outcomeTable) {
    $probability += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probability -ne 1d -or $weightedValue -ne 30.7375d) { throw 'Outcome-weight check failed.' }
'Weighted value: {0:F4}; report: {1:F0}' -f ($weightedValue, [decimal]::Round($weightedValue, 0))
'Regular close USD: {0:F2}; report: {1:F0}' -f ($regularClose, [decimal]::Round($regularClose, 0))
'Discount rate: {0:P2}; market rate: {1:P1}' -f (
    ($treasuryYield + $equityPremium), ($normalizedMarketCashYield + $matureNominalGrowth))
'P1 consensus gap: {0:F1}' -f ($decemberPanelNetIncome - $durableNetIncome)
foreach ($segment in $segments) {
    '{0} revenue share {1:P1}, growth {2:P1}, contribution {3:F1}, margin {4:P1}' -f (
        $segment.Name, ($segment.Latest / $annualRevenue), ($segment.Latest / $segment.Prior - 1d),
        $segment.Profit, ($segment.Profit / $segment.Latest))
}
