[CmdletBinding()]
param([switch]$Save)

$ErrorActionPreference = 'Stop'

# MarketScreener, Netflix Projected Income Statement, retrieved 2026-12-04.
# USD billions, interest expense is negative. Quarterly forecasts and full-year
# forecasts can have different analyst samples, so keep the annual total and
# prorate only the boundary quarter when its estimate is independently shown.
$q4_2026 = @{ Revenue=13.446d; EBIT=3.504d; Interest=-0.2038d; EBT=3.346d; Income=2.806d }
$fy2027 = @{ Revenue=56.582d; EBIT=18.857d; Interest=-0.7651d; EBT=18.315d; Income=15.535d }
$q4_2027 = @{ Revenue=14.888d; EBIT=4.276d; Interest=-0.1869d; EBT=4.127d; Income=3.500d }
$fy2028 = @{ Revenue=62.144d; EBIT=21.772d; Interest=-0.7468d; EBT=21.400d; Income=18.000d }
$shares = 4.166989903d
$q4Fraction = 27d / 92d
$fy2028Fraction = 339d / 366d
$guidedQ4Sales = 13.442d
$guidedSeveranceMargin = 0.012d
$modelStubTax = 0.18d
$stubSeveranceAfterTax = $guidedQ4Sales * $guidedSeveranceMargin * $q4Fraction * (1d - $modelStubTax)

if (2d * 0.15d -ne 0.30d) { throw 'Decimal arithmetic check failed' }

$model = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-comparison.csv'))
$consensus = @(@{}, @{})
foreach ($line in 'Revenue','EBIT','Interest','EBT','Income') {
    $consensus[0][$line] = $fy2027[$line] + ($q4_2026[$line] - $q4_2027[$line]) * $q4Fraction
    $consensus[1][$line] = $q4_2027[$line] * $q4Fraction + $fy2028[$line] * $fy2028Fraction
}

$comparisons = for ($i = 0; $i -lt 2; $i++) {
    $street = $consensus[$i]
    $base = $model[$i]
    $goingConcernWeight = [decimal]$base.WeightAssignedToGoingConcerns
    [pscustomobject]@{Period=$i+1; Series='Rebased consensus'; Revenue=$street.Revenue; Income=$street.Income; EPS=$street.Income/$shares}
    [pscustomobject]@{Period=$i+1; Series='Weighted A-D, conditional'; Revenue=[decimal]$base.WeightedRevenue/$goingConcernWeight; Income=[decimal]$base.WeightedIncome/$goingConcernWeight; EPS=[decimal]$base.WeightedEPS/$goingConcernWeight}
    [pscustomobject]@{Period=$i+1; Series='Most likely (A)'; Revenue=[decimal]$base.RevenueA; Income=[decimal]$base.IncomeA; EPS=[decimal]$base.EPSA}
}

$gaps = for ($i = 0; $i -lt 2; $i++) {
    $street = $consensus[$i]
    $base = $model[$i]
    $gap = $street.Income - [decimal]$base.IncomeA
    $scale = ($street.Revenue - [decimal]$base.RevenueA) * ([decimal]$base.IncomeA / [decimal]$base.RevenueA)
    $otherPreTax = $street.EBT - $street.EBIT - $street.Interest
    $otherAfterTax = $otherPreTax * ($street.Income / $street.EBT)
    # The issuer includes this charge in Q4 guidance. The consensus operating
    # income is on a comparable reported basis, with no contributor-level split.
    $oneOff = 0d
    if ($i -eq 0) { $oneOff = -$stubSeveranceAfterTax }
    $basis = $otherAfterTax + $oneOff
    $margin = $gap - $basis - $scale
    if ([math]::Abs($gap - ($basis + $scale + $margin)) -gt 0.000000001d) { throw 'Consensus bridge fails' }
    [pscustomobject]@{Period=$i+1; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; OtherPreTax=$otherPreTax; OtherAfterTax=$otherAfterTax; Severance=$oneOff; EBIT=$street.EBIT; ReportedInterest=$street.Interest; EBT=$street.EBT}
}

$comparisons | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
if ($Save) {
    $comparisons | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-comparison.csv') -NoTypeInformation -Encoding UTF8
    $gaps | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation -Encoding UTF8
}
