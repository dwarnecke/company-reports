$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Market-rate judgment made before retrieving the quote. The real component
# reflects Molina's monthly capitation and timing of parent cash availability.
$realEquityReturn = .065d
$longRunInflation = .020d
$halfPoint = .005d

# Reviewed per-share outcomes and probabilities.
$outcomes = @(
    @{ Name='Rate Realignment'; Probability=.55d; Value=237.06d }
    @{ Name='Funding Reset'; Probability=.25d; Value=59.13d }
    @{ Name='Contract Displacement'; Probability=.15d; Value=93.05d }
    @{ Name='Financial Restructuring'; Probability=.05d; Value=0d }
)

# FY2025 Form 10-K, Note 16, with consolidated revenue in USD millions.
$consolidatedRevenue = 45426d
$reportableSegments = @(
    @{ Name='Medicaid'; Revenue=32240d; Prior=30579d }
    @{ Name='Medicare'; Revenue=6235d; Prior=5542d }
    @{ Name='Marketplace'; Revenue=4487d; Prior=2506d }
    @{ Name='Other'; Revenue=177d; Prior=81d }
)
$financingDebt = 3975d
$investedCapital = 7822d

# ChartExchange, MOH Historical Prices, November 30, 2026 Close column.
$regularSessionClose = 208.41d

if ([decimal]::Round(1.025d / $halfPoint, 0, [MidpointRounding]::AwayFromZero) * $halfPoint -ne 1.025d) {
    throw 'Known rounding calculation failed.'
}
$nominalEquityReturn = (1d + $realEquityReturn) * (1d + $longRunInflation) - 1d
$marketRate = [decimal]::Round($nominalEquityReturn / $halfPoint, 0, [MidpointRounding]::AwayFromZero) * $halfPoint
"Market rate, nominal before rounding: $nominalEquityReturn; rounded to nearest half percentage point: $marketRate"
$probability = 0d
$fairValue = 0d
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($probability -ne 1d) { throw 'Reviewed probabilities fail to sum to one.' }
"Weighted value $fairValue; report value $([decimal]::Round($fairValue, 0, [MidpointRounding]::AwayFromZero))"
foreach ($segment in $reportableSegments) {
    $share = [decimal]::Round(100d * $segment.Revenue / $consolidatedRevenue, 1)
    $growth = [decimal]::Round(100d * ($segment.Revenue / $segment.Prior - 1d), 1)
    "$($segment.Name): $share% of revenue; growth $growth%"
}
"Debt share: $([decimal]::Round(100d * $financingDebt / $investedCapital, 1))%"
$reportClose = [decimal]::Round($regularSessionClose, 0, [MidpointRounding]::AwayFromZero)
"Regular-session close $regularSessionClose USD; report quote $reportClose USD"
