$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name = 'Incumbent Continuity'; Probability = 0.55d; Value = 267.83d }
    @{ Name = 'Integrated Wins'; Probability = 0.20d; Value = 444.76d }
    @{ Name = 'Franchise Erosion'; Probability = 0.15d; Value = 156.92d }
    @{ Name = 'Restricted Access'; Probability = 0.09d; Value = 183.32d }
    @{ Name = 'Financial Distress'; Probability = 0.01d; Value = 0.00d }
)
$segments = @(
    @{ Name = 'Semiconductor Systems'; Latest = 26142d; Prior = 21441d; OperatingIncome = 9277d }
    @{ Name = 'Applied Global Services'; Latest = 6901d; Prior = 5742d; OperatingIncome = 2039d }
    @{ Name = 'Other'; Latest = 1403d; Prior = 1185d; OperatingIncome = -221d }
)
$annualRevenue = 34446d
$annualOperatingIncome = 11087d
$unallocatedCosts = -8d
$carryingDebt = 6532d
$investedCapital = 20463.29d
$systemsRequiredReturn = 10.5d
$servicesRequiredReturn = 8.0d
$close = 331.63d

if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Decimal check failed.' }

$weightedValue = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1d) { throw 'Probabilities must sum to one.' }

$latestSum = 0d
$operatingIncomeSum = $unallocatedCosts
foreach ($segment in $segments) {
    $latestSum += $segment.Latest
    $operatingIncomeSum += $segment.OperatingIncome
    $share = 100d * $segment.Latest / $annualRevenue
    $growth = 100d * ($segment.Latest / $segment.Prior - 1d)
    $margin = 100d * $segment.OperatingIncome / $segment.Latest
    '{0}: revenue share {1:F1}%, revenue growth {2:F1}%, operating margin {3:F1}%' -f $segment.Name,$share,$growth,$margin
}
if ($latestSum -ne $annualRevenue -or $operatingIncomeSum -ne $annualOperatingIncome) { throw 'Segment totals do not reconcile.' }

$systemsIncome = $segments[0].OperatingIncome
$servicesIncome = $segments[1].OperatingIncome
$marketRate = ($systemsIncome * $systemsRequiredReturn + $servicesIncome * $servicesRequiredReturn) / ($systemsIncome + $servicesIncome)
$marketRateRounded = [decimal]::Round(2d * $marketRate,0) / 2d
'Weighted fair value {0:F5}; publication value {1:F0}' -f $weightedValue,$weightedValue
'Market rate {0:F5}%; publication rate {1:F1}%' -f $marketRate,$marketRateRounded
'Debt share of invested capital {0:F1}%' -f (100d * $carryingDebt / $investedCapital)
'Regular close {0:F2}; closing price exceeds weighted fair value by {1:F2}' -f $close,($close - $weightedValue)
