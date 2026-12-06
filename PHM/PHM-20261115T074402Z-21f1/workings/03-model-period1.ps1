# PHM period-1 component build and comparison table.
# Monetary amounts are USD millions. Ratios are decimals.
# This script reuses the outcome schedules in 03-model-dcf.ps1.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function F([decimal]$x) { return $x.ToString('N3') }
function P([decimal]$x) { return ($x * [decimal]100).ToString('N2') + '%' }

. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Management Q4 2026 midpoint: 7,250 closings at $555,000 ASP.
[decimal]$q4ClosingMidpoint = [decimal]7250
[decimal]$q4AspMidpoint = [decimal]0.555
[decimal]$q4HomeRevenueMidpoint = $q4ClosingMidpoint * $q4AspMidpoint
[decimal]$adjacentRevenueRatio = ($ttmOtherRevenue + $ttmFsRevenue) / $ttmHomeSaleRevenue
[decimal]$q4TotalRevenueProxy = $q4HomeRevenueMidpoint * (1 + $adjacentRevenueRatio)
[decimal]$q4AnnualizedTotalRevenueProxy = $q4TotalRevenueProxy * [decimal]4

# Period 1 is 2026-11-15 through 2027-11-15: 46/92 of Q4 2026,
# all of Q1-Q3 2027, and 46/92 of Q4 2027. A 22/25/25/28 quarterly
# revenue split is a disclosed seasonality judgment, so 86% of estimated
# FY2027 revenue lies inside period 1.
[decimal]$remainingQ4Fraction = [decimal]46 / [decimal]92
[decimal]$firstThreeQuarterWeight = [decimal]0.72
[decimal]$q4Weight = [decimal]0.28
[decimal]$firstQ4FractionWeight = $remainingQ4Fraction * $q4Weight
[decimal]$periodOneFY2027Weight = $firstThreeQuarterWeight + $firstQ4FractionWeight
[decimal]$remainingQ42026 = $q4TotalRevenueProxy * $remainingQ4Fraction

Write-Output 'Period-1 component build (USDm)'
Write-Output 'ID | Remainder Q4 2026 | Q1-Q3 2027 | First 46 days Q4 2027 | Period 1 total | Implied FY2027'
foreach ($id in $results.Keys) {
    [decimal]$periodOneRevenue = $results[$id].Base.Rows[0].Revenue
    [decimal]$fy2027 = ($periodOneRevenue - $remainingQ42026) / $periodOneFY2027Weight
    [decimal]$q1ToQ3 = $fy2027 * $firstThreeQuarterWeight
    [decimal]$firstQ4 = $fy2027 * $firstQ4FractionWeight
    [decimal]$check = $remainingQ42026 + $q1ToQ3 + $firstQ4
    if ([math]::Abs([double]($check-$periodOneRevenue)) -gt 0.000001) { throw "Period-1 component failure for $id" }
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5}" -f $id,(F $remainingQ42026),(F $q1ToQ3),(F $firstQ4),(F $check),(F $fy2027))
}
Write-Output 'O5 | N/M—restructuring mechanism | N/M | N/M | N/M | N/M'

# Latest-quarter annualized run rates, excluding identified one-offs where applicable.
[decimal]$q3RevenueAnnualized = [decimal]3973.846 * [decimal]4
[decimal]$q3GrossMarginExLandImpairment = [decimal]0.248 + ([decimal]26 / [decimal]3859.030)
[decimal]$q3CapexAnnualized = ([decimal]78.221 - [decimal]55.297) * [decimal]4
[decimal]$q3DAAnnualized = ([decimal]76.626 - [decimal]49.935) * [decimal]4
[decimal]$normalizedTaxRate = [decimal]0.245
[decimal]$guidanceGrossMid = ([decimal]0.240 + [decimal]0.245) / [decimal]2

Write-Output "`nPeriod-1 comparison"
Write-Output 'ID | Line | Outcome | Guidance / derived proxy | Q3 annualized ex one-offs | Management target or signed contract'
foreach ($id in $results.Keys) {
    $x=$results[$id].Base.Rows[0]
    Write-Output ("{0} | Revenue | {1} | {2} Q4 annualized total proxy | {3} | 3%-5% Q4 community-count growth; no signed revenue contract" -f $id,(F $x.Revenue),(F $q4AnnualizedTotalRevenueProxy),(F $q3RevenueAnnualized))
    Write-Output ("{0} | Home-sale gross margin | {1} | {2} Q4 midpoint | {3} | 60% dirt-sale/build-to-order mix by end-2027" -f $id,(P $x.ReportedGrossMargin),(P $guidanceGrossMid),(P $q3GrossMarginExLandImpairment))
    Write-Output ("{0} | Capex | {1} | none | {2} | none" -f $id,(F $x.Capex),(F $q3CapexAnnualized))
    Write-Output ("{0} | D&A | {1} | none | {2} | none" -f $id,(F $x.DA),(F $q3DAAnnualized))
    Write-Output ("{0} | Tax rate | {1} | {2} | {2} | no separate target" -f $id,(P $x.TaxRate),(P $normalizedTaxRate))
}
Write-Output 'O5 | Revenue/margin/capex/D&A/tax | N/M—restructuring mechanism | company guidance remains the counterfactual | company run rate remains the counterfactual | no signed contract'
