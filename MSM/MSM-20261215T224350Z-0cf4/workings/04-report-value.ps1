$ErrorActionPreference = 'Stop'

# December 15, 2026 valuation. The market rate is a company-specific judgment
# made before verifying the quote. Reference the low end of observed operating
# returns after the receivables adjustment, and allow for the cash absorbed
# by financing and rebuilding stock and trade receivables. Repeat customer
# replenishment supports the underlying normalized cash yield.
$marketRate = .10d
$outcomes = @(
    @{ Name='Embedded Incumbent'; Probability=.55d; PerShare=70.74d }
    @{ Name='Multi-Plant Conversion'; Probability=.25d; PerShare=89.51d }
    @{ Name='Portable Procurement'; Probability=.15d; PerShare=37.34d }
    @{ Name='Liquidity Restructuring'; Probability=.05d; PerShare=.88d }
)
[decimal]$weight = 0d
[decimal]$fairValue = 0d
foreach ($outcome in $outcomes) {
    $weight += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.PerShare
}
if ($weight -ne 1d -or [decimal]::Round($fairValue,2) -ne 66.93d) { throw 'Outcome aggregation failed.' }
'Market rate {0:P1}; weighted fair value {1:F4}; publication value {1:F0}' -f $marketRate,$fairValue
