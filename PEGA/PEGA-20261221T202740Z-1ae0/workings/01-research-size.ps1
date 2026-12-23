$ErrorActionPreference = 'Stop'

# USD billions. Gartner CRM market share 2024 and low-code forecast to 2029.
# BEA 2025 custom and own-account private fixed software investment via FRED.
# BLS 2025 employment projection baseline and median hourly wage for SOC 43-4051.
$ttmRevenue = 1.748365
$crm2024 = 128.0
$crmGrowthToToday = 0.10
$crmRelevantFraction = 0.45
$lowCode2029 = 58.2
$lowCodeForecastCagr = 0.141
$lowCodeSeparateFraction = 0.65
$usCustom = 279.052
$usOwnAccount = 99.890
$usServiceEmployees = 2666000
$medianHourlyWage = 21.53
$hoursPerYear = 2080
$globalToUsMultiplier = 2.0
$relevantLegacySoftwareFraction = 0.08
$relevantManualTaskFraction = 0.10
$componentCagr = @(0.08, 0.09, 0.025, 0.01)

$outcomes = @(
    [pscustomobject]@{Id='C'; Probability=0.50; Year5=2.45; Year10=3.30; Case='Cloud Conversion'; Rationale='Installed workload migration and moderate expansion, with license and consulting runoff.'}
    [pscustomobject]@{Id='B'; Probability=0.20; Year5=3.15; Year10=5.30; Case='Modernization Breakout'; Rationale='Paid third-party legacy conversions add sustained new production workload wins.'}
    [pscustomobject]@{Id='E'; Probability=0.15; Year5=1.45; Year10=1.40; Case='Switching Barriers Erode'; Rationale='Portable applications, lower-cost replacement and renewal loss, followed by a narrower profitable core.'}
    [pscustomobject]@{Id='A'; Probability=0.10; Year5=2.15; Year10=2.90; Case='Funded Legal Loss'; Rationale='A material legal obligation and financing constrain investment and bookings before recovery.'}
    [pscustomobject]@{Id='D'; Probability=0.05; Year5=$null; Year10=$null; Case='Judgment Forces Restructuring'; Rationale='Use a dated creditor and old-common recovery waterfall.'}
)

$components = @(
    $crm2024 * [math]::Pow(1 + $crmGrowthToToday, 2) * $crmRelevantFraction
    $lowCode2029 / [math]::Pow(1 + $lowCodeForecastCagr, 3) * $lowCodeSeparateFraction
    ($usCustom + $usOwnAccount) * $globalToUsMultiplier * $relevantLegacySoftwareFraction
    ($usServiceEmployees * $medianHourlyWage * $hoursPerYear / 1e9) * $globalToUsMultiplier * $relevantManualTaskFraction
)
$marketToday = ($components | Measure-Object -Sum).Sum
$marketYear10 = 0.0
for ($index = 0; $index -lt $components.Count; $index++) {
    $projected = $components[$index] * [math]::Pow(1 + $componentCagr[$index], 10)
    $marketYear10 += $projected
    'Market component {0}: today ${1:N2}bn, year 10 ${2:N2}bn' -f ($index+1),$components[$index],$projected
}
$probabilityTotal = ($outcomes.Probability | Measure-Object -Sum).Sum
if ([math]::Abs($probabilityTotal - 1.0) -gt 1e-10) {
    throw 'Outcome probabilities must sum to 1.'
}
'Probability total: {0:N2}' -f $probabilityTotal
'Market: today ${0:N2}bn, year 10 ${1:N2}bn' -f $marketToday,$marketYear10
$marketDescriptor = 'Global workflow and customer operations, including legacy and manual delivery'
$table = @(
    '| ID | Period-5 revenue | Period-10 revenue | Main market today and in period 10 | Pega share today and in period 10 | What the figures rest on and annual growth |'
    '|---|---:|---:|---|---:|---|'
)
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Year5) {
        $table += "| $($outcome.Id) | n/a | n/a | Same underlying market | n/a | $($outcome.Rationale) |"
        continue
    }
    $firstCagr = [math]::Pow($outcome.Year5/$ttmRevenue, 1/5)-1
    $secondCagr = [math]::Pow($outcome.Year10/$outcome.Year5, 1/5)-1
    $wholeCagr = [math]::Pow($outcome.Year10/$ttmRevenue, 1/10)-1
    $table += ('| {0} | ${1:N2}bn | ${2:N2}bn | {3}, ~${4:N0}bn to ~${5:N0}bn | {6:P2} to {7:P2} | {8} P0-P5 {9:P1}, P5-P10 {10:P1}, ten-year {11:P1}. |' -f $outcome.Id,$outcome.Year5,$outcome.Year10,$marketDescriptor,$marketToday,$marketYear10,($ttmRevenue/$marketToday),($outcome.Year10/$marketYear10),$outcome.Rationale,$firstCagr,$secondCagr,$wholeCagr)
}
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8
$table
