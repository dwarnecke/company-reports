$ErrorActionPreference = 'Stop'

# USD billions. Geographic inputs are judgments, ordered Americas / Mainland China / Rest of World.
# Periods end December 4, 2031 and December 4, 2036.
$outcomes = @(
    @{ Id='A'; Probability=0.30d; Year5=@(9d,3.5d,2.5d); Year10=@(12d,5.5d,4.5d); ApparelMix=0.87d; RealizedPrice=85d },
    @{ Id='B'; Probability=0.40d; Year5=@(8.5d,2d,1.5d); Year10=@(10d,2.5d,2.5d); ApparelMix=0.87d; RealizedPrice=83d },
    @{ Id='C'; Probability=0.25d; Year5=@(6d,2d,1d); Year10=@(5d,1.5d,1d); ApparelMix=0.87d; RealizedPrice=65d },
    @{ Id='D'; Probability=0.04d; Year5=@(6.5d,2.5d,1.5d); Year10=@(6d,4d,3d); ApparelMix=0.87d; RealizedPrice=78d },
    @{ Id='E'; Probability=0.01d }
)

# Garment volume in billions. Ken Research estimates 7.426bn for 2031.
# The extrapolation and incremental casual substitutes are judgments.
$sportsGarments2031 = 7.426d
$annualUnitGrowth = 0.025d
$yearsAfter2031 = 5
$additionalCasualSubstitutes = 0.15d
$fy25Apparel = 6.995365d + 2.663986d
$fy25Sales = 11.102600d

function Get-DecimalSum([decimal[]] $Values) {
    $sum = 0d
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

if ((Get-DecimalSum @(0.1d,0.2d)) -ne 0.3d -or 100d * 1.1d * 1.1d -ne 121d) {
    throw 'Known decimal calculation failed.'
}
Write-Output 'Known calculations passed: 0.1 + 0.2 = 0.3 and 100 x 1.1 x 1.1 = 121.'
$probabilityTotal = Get-DecimalSum @($outcomes.Probability)
if ($probabilityTotal -ne 1d) { throw 'Outcome probabilities must sum to exactly 1.' }

$market2036 = $sportsGarments2031
for ($year = 0; $year -lt $yearsAfter2031; $year++) {
    $market2036 *= 1d + $annualUnitGrowth
}
$market2036 *= 1d + $additionalCasualSubstitutes
"Historical FY25 apparel share: $([decimal]::Round(100d * $fy25Apparel / $fy25Sales, 2))%"
"Modeled 2036 unit market (billions of garments): $([decimal]::Round($market2036, 3))"
"Probability sum: $probabilityTotal"
'ID | Probability | P5 revenue (USD bn) | P10 revenue (USD bn) | P10 goods (million garments) | P10 unit share'
foreach ($outcome in $outcomes) {
    if (!$outcome.Year5) {
        "$($outcome.Id) | $($outcome.Probability) | n/a | n/a | n/a | n/a"
        continue
    }
    $year5 = Get-DecimalSum $outcome.Year5
    $year10 = Get-DecimalSum $outcome.Year10
    $units = $year10 * $outcome.ApparelMix / $outcome.RealizedPrice
    $share = [decimal]::Round($units / $market2036 * 100d, 2)
    "$($outcome.Id) | $($outcome.Probability) | $year5 | $year10 | $([decimal]::Round($units * 1000d, 1)) | $share%"
}
