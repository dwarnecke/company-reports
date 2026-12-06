$ErrorActionPreference = 'Stop'

# QXO weigh-stage reproducible checks.
# Amounts are USD millions unless stated. Probabilities are unconditional.

[decimal]$known = 2 + 3 * 4
if ($known -ne 14) { throw 'Decimal arithmetic test failed.' }
"Known calculation test: 2 + 3*4 = $known"

"`nResearch-stage acquisition-consideration correction"
[decimal]$beaconConsideration = 10787.9
[decimal]$kodiakLatestConsideration = 2238.0
[decimal]$topBuildPreliminaryConsideration = 15034.0
[decimal]$correctedTotalConsideration = $beaconConsideration + $kodiakLatestConsideration + $topBuildPreliminaryConsideration
"Beacon={0:N1}; latest Kodiak={1:N1}; preliminary TopBuild={2:N1}; corrected approximate total={3:N1}" -f $beaconConsideration, $kodiakLatestConsideration, $topBuildPreliminaryConsideration, $correctedTotalConsideration

$valuationDate = [datetimeoffset]'2026-11-09T18:06:23-06:00'
"`nForecast periods"
1..10 | ForEach-Object {
    $period = $_
    $start = $valuationDate.Date.AddDays(1).AddYears($period - 1)
    $end = $valuationDate.Date.AddYears($period)
    "P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $period, $start, $end
}

"`nProbability check"
$probabilities = [ordered]@{
    O1_CapitalReset = [decimal]0.08
    O2_IntegrationErosion = [decimal]0.18
    O3_AcquisitionExpansion = [decimal]0.24
    O4_PlatformBreakthrough = [decimal]0.18
    O5_DurableDistribution = [decimal]0.32
}
[decimal]$sum = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $sum += $entry.Value
    "{0}={1:P2}" -f $entry.Key, $entry.Value
}
"Sum={0:N12}" -f $sum
if ([math]::Abs([double]($sum - [decimal]1)) -gt 1e-9) { throw 'Probabilities do not sum to 1 within 1e-9.' }
"Conditional branch checks following the ordered partition"
[decimal]$remaining = 1
foreach ($entry in $probabilities.GetEnumerator()) {
    "{0}: unconditional={1:P2}; conditional on reaching branch={2:P4}" -f $entry.Key, $entry.Value, ($entry.Value / $remaining)
    $remaining -= $entry.Value
}

"`nCurrent combined run-rate checks from preliminary Q3"
[decimal]$q3Revenue = 4895
[decimal]$q3AdjustedEbitda = 557
[decimal]$q3Interest = 163
[decimal]$annualPreferredBurden = [decimal]264.125
[decimal]$annualizedRevenue = $q3Revenue * 4
[decimal]$annualizedAdjustedEbitda = $q3AdjustedEbitda * 4
[decimal]$annualizedInterest = $q3Interest * 4
"Annualized revenue={0:N1}; annualized adjusted EBITDA={1:N1}; adjusted EBITDA margin={2:N2}%" -f $annualizedRevenue, $annualizedAdjustedEbitda, ($annualizedAdjustedEbitda / $annualizedRevenue * 100)
"Annualized interest={0:N1}; preferred burden={1:N3}; EBITDA / (interest + preferred)={2:N2}x" -f $annualizedInterest, $annualPreferredBurden, ($annualizedAdjustedEbitda / ($annualizedInterest + $annualPreferredBurden))

"`nManagement 2030 bridge reasonableness check (not adopted as a forecast)"
[decimal]$baseRevenue = 18000
[decimal]$organicGrowth = [decimal]0.065
[decimal]$growthFactor = 1
1..5 | ForEach-Object { $growthFactor = $growthFactor * (1 + $organicGrowth) }
[decimal]$revenue2030 = $baseRevenue * $growthFactor
[decimal]$organicEbitda2030 = 4000
"At 6.5% annual revenue growth for five years from the 2025 combined base: revenue={0:N1}; `$4bn EBITDA implies margin={1:N2}%" -f $revenue2030, ($organicEbitda2030 / $revenue2030 * 100)
[decimal]$acquisitionEbitda2030 = 5500
[decimal]$midTeensMargin = [decimal]0.15
"`$5.5bn EBITDA at 15% margin implies revenue={0:N1}" -f ($acquisitionEbitda2030 / $midTeensMargin)

"`nOwner-cash margin ranges selected for later model schedules"
$economics = @(
    [pscustomobject]@{ ID='O1'; BeforeBorrowing='negative through restructuring'; AfterBorrowing='not economically meaningful during DIP/exchange' },
    [pscustomobject]@{ ID='O2'; BeforeBorrowing='-1% to 1%'; AfterBorrowing='-2% to 0% with required amortization' },
    [pscustomobject]@{ ID='O3'; BeforeBorrowing='4% to 6% before acquisition spend'; AfterBorrowing='1% to 4% cycle average after acquisition reinvestment and net borrowing' },
    [pscustomobject]@{ ID='O4'; BeforeBorrowing='6% to 8% by P4-P5'; AfterBorrowing='4% to 7% while deleveraging' },
    [pscustomobject]@{ ID='O5'; BeforeBorrowing='2% to 4%'; AfterBorrowing='0% to 3% while deleveraging' }
)
$economics | Format-Table -AutoSize
