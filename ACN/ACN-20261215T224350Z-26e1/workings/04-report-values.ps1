$ErrorActionPreference='Stop'
$marketTreasury=.0484d
$marketPremium=.0462d
# Assessed broad-market sensitivity from the mix of recurring services, discretionary
# projects, exposure to business spending, operating leverage and funding capacity.
$accentureSystematicSensitivity=.90d
$marketIncrement=.005d
$marketRate=[math]::Round(($marketTreasury+$marketPremium*$accentureSystematicSensitivity)/$marketIncrement,0,[MidpointRounding]::AwayFromZero)*$marketIncrement
if ($marketRate -ne .09d) { throw 'Market rate check failed' }
$outcomes=ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json'))
$weighted=0d
$probability=0d
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weighted += ([decimal]$outcome.probability)*([decimal]$outcome.fair_value)
}
if ($probability -ne 1d -or $weighted -ne 229.3636d) { throw 'Outcome check failed' }
$segments=@(
    @{Name='Americas';Latest=36.546614d;Prior=35.056715d;Ebit=6.244303d},
    @{Name='EMEA';Latest=26.958994d;Prior=24.643957d;Ebit=3.436425d},
    @{Name='Asia Pacific';Latest=10.677837d;Prior=9.972305d;Ebit=1.725232d}
)
$revenue=74.183445d
"Market rate set before quote {0:P1}. Weighted fair value {1:F6}." -f $marketRate,$weighted
foreach ($segment in $segments) {
    '{0} share {1:P1} reported growth {2:P1} operating income {3:F2} margin {4:P1}' -f $segment.Name,($segment.Latest/$revenue),($segment.Latest/$segment.Prior-1d),$segment.Ebit,($segment.Ebit/$segment.Latest)
}
