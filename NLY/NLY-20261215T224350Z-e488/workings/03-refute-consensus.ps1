$ErrorActionPreference = 'Stop'

# S&P Global via Simply Wall St, Nov 24, 2026. USD billions except EPS.
$sourceYears = @{
    2026 = @{ Revenue = 2.1d; Income = 0.681d; Days = 365d }
    2027 = @{ Revenue = 2.3d; Income = 2.4d; Days = 365d }
    2028 = @{ Revenue = 2.4d; Income = 2.3d; Days = 366d }
}
$periodSplits = @(
    @{ Period = 1; FirstYear = 2026; FirstDays = 16d; SecondDays = 349d }
    @{ Period = 2; FirstYear = 2027; FirstDays = 16d; SecondDays = 350d }
)
$dilutedShares = 0.791562972d
$probabilities = [ordered]@{ A = 0.60d; B = 0.20d; C = 0.10d; D = 0.05d; E = 0.05d }
$filedTrailing = @{ Gross = 7.861679d; InterestExpense = 5.347185d; ServicingExpense = 0.067987d; OtherLoss = 1.081839d; GAAPCommon = 0.951680d; EADCommon = 2.254533d }
$comparisonTolerance = 0.000000001d

$knownBlend = 20d * 2d / 10d + 40d * 8d / 10d
if ($knownBlend -ne 36d) { throw 'Known decimal blend failed.' }

$probabilitySum = 0d
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }
if ([math]::Abs($probabilitySum - 1d) -gt $comparisonTolerance) { throw 'Probabilities must sum to one.' }

$modeledRows = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
foreach ($split in $periodSplits) {
    $first = $sourceYears[$split.FirstYear]
    $second = $sourceYears[($split.FirstYear + 1)]
    $firstFraction = $split.FirstDays / $first.Days
    $secondFraction = $split.SecondDays / $second.Days
    $outsideRevenue = $first.Revenue * $firstFraction + $second.Revenue * $secondFraction
    $outsideIncome = $first.Income * $firstFraction + $second.Income * $secondFraction
    $weightedRevenue = 0d
    $weightedIncome = 0d
    $thisPeriod = $modeledRows | Where-Object { [int]$_.Period -eq $split.Period }
    foreach ($row in $thisPeriod) {
        $weightedRevenue += [decimal]$row.Revenue * $probabilities[$row.ID]
        $weightedIncome += [decimal]$row.CommonIncome * $probabilities[$row.ID]
    }
    $mostLikely = $thisPeriod | Where-Object ID -eq 'A'
    $incomeGap = $outsideIncome - [decimal]$mostLikely.CommonIncome
    'P{0} consensus revenue {1:F7}; net income {2:F7}; EPS {3:F7}; net income gap {4:+0.0000000;-0.0000000}' -f $split.Period, $outsideRevenue, $outsideIncome, ($outsideIncome / $dilutedShares), $incomeGap
    'P{0} weighted revenue {1:F7}; net income {2:F7}; EPS {3:F7}' -f $split.Period, $weightedRevenue, $weightedIncome, ($weightedIncome / $dilutedShares)
    'P{0} A revenue {1:F7}; net income {2:F7}; EPS {3:F7}' -f $split.Period, ([decimal]$mostLikely.Revenue), ([decimal]$mostLikely.CommonIncome), ([decimal]$mostLikely.CommonIncome / $dilutedShares)
}

$afterCosts = $filedTrailing.Gross - $filedTrailing.InterestExpense - $filedTrailing.ServicingExpense
$afterOther = $afterCosts - $filedTrailing.OtherLoss
'Filed LTM after direct funding and servicing costs {0:F6}; after GAAP other loss {1:F6}; GAAP common {2:F6}; EAD common {3:F6}; EAD minus GAAP common {4:F6}' -f $afterCosts, $afterOther, $filedTrailing.GAAPCommon, $filedTrailing.EADCommon, ($filedTrailing.EADCommon - $filedTrailing.GAAPCommon)
