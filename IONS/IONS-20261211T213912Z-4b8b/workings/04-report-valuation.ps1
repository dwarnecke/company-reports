$ErrorActionPreference = 'Stop'

# Equity return judgment set before checking the closing quote.
# Ordinary refinancing in Restricted Coverage is modeled at 6.75%. The common
# equity bears greater exposure to a market-wide squeeze on access to capital.
# Recurring specialist treatments and partner-funded development temper that exposure.
$marketRate = .10d

# The report uses the per-share figures as printed in the final outcome table.
$outcomes = @(
    @{ Name='Broad Coverage'; Probability=.25d; Value=26.43d },
    @{ Name='Restricted Coverage'; Probability=.35d; Value=9.79d },
    @{ Name='Rival Preference'; Probability=.15d; Value=6.40d },
    @{ Name='Angelman Breakthrough'; Probability=.10d; Value=23.14d },
    @{ Name='Early Generic Entry'; Probability=.05d; Value=8.71d },
    @{ Name='Capital Restructuring'; Probability=.05d; Value=0.00d },
    @{ Name='Tau Drug Launch'; Probability=.05d; Value=24.19d }
)
if (.25d * 20d + .75d * 10d -ne 12.5d) { throw 'Weighted arithmetic check failed.' }
$probability = 0d
$value = 0d
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $value += $outcome.Probability * $outcome.Value
}
if ($probability -ne 1d) { throw 'Probabilities do not sum to one.' }
'Market rate {0:P1}. Weighted fair value {1:N3}; report value {2:N0}.' -f $marketRate,$value,[decimal]::Round($value,0,[MidpointRounding]::AwayFromZero)
