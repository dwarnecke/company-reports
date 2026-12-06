$ErrorActionPreference = 'Stop'

# Inputs are the reviewed per-share figures and the Integrated Core long-term
# assumptions. Dollars and shares are in billions except per-share values.
$marketBenchmarkReturn = 0.14d
$marketBenchmarkGrowth = 0.03d
$annualRevenue = 716.924d
$segments = @(
    @{ Name = 'North America'; Current = 426.305d; Prior = 387.497d; EBIT = 29.619d }
    @{ Name = 'International'; Current = 161.894d; Prior = 142.906d; EBIT = 4.750d }
    @{ Name = 'AWS'; Current = 128.725d; Prior = 107.556d; EBIT = 45.606d }
)
$outcomes = @(
    @{ Name = 'Integrated Core'; Probability = 0.50d; PerShare = 220.37d }
    @{ Name = 'AI Platform Capture'; Probability = 0.20d; PerShare = 329.23d }
    @{ Name = 'Cloud Portability'; Probability = 0.10d; PerShare = 136.56d }
    @{ Name = 'Commerce Unbundling'; Probability = 0.15d; PerShare = 157.14d }
    @{ Name = 'Anchor Contract Failure'; Probability = 0.04d; PerShare = 141.58d }
    @{ Name = 'Capital Restructuring'; Probability = 0.01d; PerShare = 0.00d }
)

if (0.50d * 100d + 0.50d * 50d -ne 75d) { throw 'Known weighted average failed.' }

$weightedValue = 0d
$totalProbability = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.PerShare
    $totalProbability += $outcome.Probability
}
if ($totalProbability -ne 1d) { throw 'Probabilities do not sum to one.' }
$reinvestmentShare = $marketBenchmarkGrowth / $marketBenchmarkReturn
$benchmarkCashReturn = $marketBenchmarkReturn * (1d - $reinvestmentShare)
$marketRate = [decimal]::Round($benchmarkCashReturn / 0.005d, 0) * 0.005d
"Probability-weighted fair value $weightedValue, operating capital cash return $benchmarkCashReturn, market rate $marketRate"

foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueShare = $segment.Current / $annualRevenue
        RevenueGrowth = $segment.Current / $segment.Prior - 1d
        OperatingIncome = $segment.EBIT
        OperatingMargin = $segment.EBIT / $segment.Current
    }
}
