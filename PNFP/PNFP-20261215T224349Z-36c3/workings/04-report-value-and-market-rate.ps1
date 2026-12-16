$ErrorActionPreference = 'Stop'

# Published common-share values from the final outcome table.
$outcomes = @(
    @{ Probability=.65d; Value=112.72d },
    @{ Probability=.25d; Value=69.47d },
    @{ Probability=.09d; Value=101.78d },
    @{ Probability=.01d; Value=0d }
)

# Franchise Compounds: recurring year-eleven owner cash, year-ten common book
# capital and sustainable growth. All amounts are in U.S. dollars, billions.
$recurringOwnerCash = 1.5178d
$commonBookCapital = 22.031d
$sustainableGrowth = .038d
$halfPoint = .005d

if ([math]::Round(.1069d / $halfPoint) * $halfPoint -ne .105d) { throw 'Rate rounding check failed.' }
$weighted = 0d
$probabilityTotal = 0d
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probabilityTotal += $outcome.Probability
}
if ($probabilityTotal -ne 1d) { throw 'Outcome probabilities do not sum to one.' }
$cashYieldOnCommonBook = $recurringOwnerCash / $commonBookCapital
$companyReturn = $cashYieldOnCommonBook + $sustainableGrowth
$marketRate = [math]::Round($companyReturn / $halfPoint) * $halfPoint
'Weighted value before report rounding: {0:F4}; report value: {1:F0}.' -f $weighted,$weighted
'Distributable yield on common book: {0:P4}; return with sustainable growth: {1:P4}; market rate: {2:P1}.' -f $cashYieldOnCommonBook,$companyReturn,$marketRate
