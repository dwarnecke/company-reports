[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'

# USD billions. S&P Global through Simply Wall St, future estimates table,
# retrieved 2026-12-04. Charter 3Q26 10-Q, nine-month income statement and cover.
$consensusRevenue = [decimal[]](58.491, 64.551, 63.853)
$consensusParentNI = [decimal[]](1.502, 5.719, 6.296)
$reportedNineMonthRevenue = [decimal]42.045
$reportedNineMonthParentNI = [decimal]0.058
$listedShares = [decimal]114.454220
$employeeDilutionProxy = [decimal]1.217542
$outsideCommonUnits = [decimal]49.111283
$firstStub = [decimal]27 / 92
$nextCalendarYear = [decimal]338 / 365
$secondStub = [decimal]27 / 365
$leapCalendarYear = [decimal]339 / 366
$goingConcern = [ordered]@{ A = [decimal]0.25; B = [decimal]0.50; C = [decimal]0.20 }

if (([decimal]10 * 3 / 4) -ne [decimal]7.5) { throw 'Decimal arithmetic check failed' }
$dilutedShares = $listedShares + $employeeDilutionProxy + $outsideCommonUnits
$listedDilutedShare = ($listedShares + $employeeDilutionProxy) / $dilutedShares
$probGoingConcern = [decimal]0
$cases = @{}
foreach ($id in $goingConcern.Keys) {
    $probGoingConcern += $goingConcern[$id]
    $cases[$id] = Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
}
$periodRevenue = [decimal[]](
    (($consensusRevenue[0] - $reportedNineMonthRevenue) * $firstStub + $consensusRevenue[1] * $nextCalendarYear),
    ($consensusRevenue[1] * $secondStub + $consensusRevenue[2] * $leapCalendarYear)
)
$periodParentNI = [decimal[]](
    (($consensusParentNI[0] - $reportedNineMonthParentNI) * $firstStub + $consensusParentNI[1] * $nextCalendarYear),
    ($consensusParentNI[1] * $secondStub + $consensusParentNI[2] * $leapCalendarYear)
)

'Listed diluted fraction {0:P6}; fixed economic diluted shares {1:F6} million' -f $listedDilutedShare,$dilutedShares
for ($i = 0; $i -lt $periodRevenue.Count; $i++) {
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($id in $goingConcern.Keys) {
        $weightedRevenue += [decimal]$cases[$id][$i].Revenue * $goingConcern[$id]
        $weightedNI += [decimal]$cases[$id][$i].CommonNI * $goingConcern[$id]
    }
    $baseRevenue = [decimal]$cases.B[$i].Revenue
    $baseNI = [decimal]$cases.B[$i].CommonNI
    $ownedBaseNI = $baseNI * $listedDilutedShare
    $consensusEconomicNI = $periodParentNI[$i] / $listedDilutedShare
    $gap = $periodParentNI[$i] - $baseNI
    $basis = $ownedBaseNI - $baseNI
    $scale = ($periodRevenue[$i] - $baseRevenue) * ($baseNI / $baseRevenue)
    $unexplained = $gap - $basis - $scale
    if ([math]::Abs($gap - ($basis + $scale + $unexplained)) -gt [decimal]0.000000001) { throw 'Gap does not balance' }
    "P$($i+1)"
    'Consensus parent NI/revenue/NI divided by economic shares: {0:F6} / {1:F6} / {2:F6}' -f $periodParentNI[$i],$periodRevenue[$i],($periodParentNI[$i]*1000/$dilutedShares)
    'Consensus economic NI and EPS, ownership proxy: {0:F6} / {1:F6}' -f $consensusEconomicNI,($consensusEconomicNI*1000/$dilutedShares)
    'Weighted subtotal revenue/NI/EPS: {0:F6} / {1:F6} / {2:F6}' -f $weightedRevenue,$weightedNI,($weightedNI*1000/$dilutedShares)
    'Conditional revenue/NI/EPS: {0:F6} / {1:F6} / {2:F6}' -f ($weightedRevenue/$probGoingConcern),($weightedNI/$probGoingConcern),($weightedNI*1000/($probGoingConcern*$dilutedShares))
    'Base revenue/NI/EPS: {0:F6} / {1:F6} / {2:F6}' -f $baseRevenue,$baseNI,($baseNI*1000/$dilutedShares)
    'Parent-minus-base gap/basis/scale/unexplained: {0:F6} / {1:F6} / {2:F6} / {3:F6}' -f $gap,$basis,$scale,$unexplained
}
