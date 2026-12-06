$ErrorActionPreference = 'Stop'

# Valuation date and forecast periods
$valuationDate = [datetime]'2026-11-09'

# Unconditional subjective probabilities. These are judgments from the evidence,
# not empirical frequencies or market-implied probabilities.
$outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Dual franchise';    Probability = [decimal]'0.16'; MarginLow = [decimal]'0.30'; MarginHigh = [decimal]'0.40' }
    [pscustomobject]@{ ID = 'O2'; Name = 'HAE franchise';     Probability = [decimal]'0.40'; MarginLow = [decimal]'0.25'; MarginHigh = [decimal]'0.35' }
    [pscustomobject]@{ ID = 'O3'; Name = 'ATTR rescue';       Probability = [decimal]'0.08'; MarginLow = [decimal]'0.20'; MarginHigh = [decimal]'0.30' }
    [pscustomobject]@{ ID = 'O4'; Name = 'Niche HAE';         Probability = [decimal]'0.18'; MarginLow = [decimal]'-0.10'; MarginHigh = [decimal]'0.10' }
    [pscustomobject]@{ ID = 'O5'; Name = 'Platform renewal';  Probability = [decimal]'0.05'; MarginLow = [decimal]'0.10'; MarginHigh = [decimal]'0.25' }
    [pscustomobject]@{ ID = 'O6'; Name = 'Asset runoff';      Probability = [decimal]'0.07'; MarginLow = 'N/M'; MarginHigh = 'N/M' }
    [pscustomobject]@{ ID = 'O7'; Name = 'Capital break';     Probability = [decimal]'0.06'; MarginLow = 'N/M'; MarginHigh = 'N/M' }
)

# Known arithmetic test required by the analytical policy.
$test = [decimal]'0.10' + [decimal]'0.20'
if ($test -ne [decimal]'0.30') { throw "Decimal arithmetic test failed: $test" }

$sum = [decimal]0
foreach ($outcome in $outcomes) { $sum += $outcome.Probability }
$tolerance = [decimal]'0.000000001'
$difference = $sum - [decimal]1
if ($difference -lt [decimal]0) { $difference = -$difference }
if ($difference -gt $tolerance) {
    throw "Probabilities sum to $sum, outside tolerance $tolerance"
}

$broadHae = ($outcomes | Where-Object ID -in @('O1', 'O2') | Measure-Object Probability -Sum).Sum
$nexFranchise = ($outcomes | Where-Object ID -in @('O1', 'O3') | Measure-Object Probability -Sum).Sum
$noBroadHae = [decimal]1 - [decimal]$broadHae
$nexGivenBroadHae = ($outcomes | Where-Object ID -eq 'O1').Probability / [decimal]$broadHae
$nexGivenNoBroadHae = ($outcomes | Where-Object ID -eq 'O3').Probability / [decimal]$noBroadHae

"Known decimal test: 0.10 + 0.20 = $test"
"Valuation date: {0:yyyy-MM-dd}" -f $valuationDate
"Forecast period ends:"
1..10 | ForEach-Object {
    "  P{0}: {1:yyyy-MM-dd}" -f $_, $valuationDate.AddYears($_)
}
""
"Outcome probabilities and period 7-10 normalized owner-cash margin judgments:"
$outcomes | Format-Table ID, Name, Probability, MarginLow, MarginHigh -AutoSize | Out-String
"Probability sum: $sum"
"Broad HAE franchise (O1 + O2): $broadHae"
"Nexiguran franchise (O1 + O3): $nexFranchise"
"Nexiguran franchise conditional on broad HAE: $nexGivenBroadHae"
"Nexiguran franchise conditional on no broad HAE: $nexGivenNoBroadHae"
