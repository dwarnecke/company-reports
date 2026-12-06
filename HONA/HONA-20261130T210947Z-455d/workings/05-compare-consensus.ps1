$ErrorActionPreference = 'Stop'

# MarketScreener, "Projected Income Statement", November 30, 2026 snapshot.
# Each amount is USD millions. FY28 fourth-quarter seasonality is a judgment.
[decimal[]]$salesFY = 18453d, 19772d, 21292d
[decimal[]]$incomeFY = 2362d, 2739d, 3142d
[decimal[]]$salesQ4 = 4945d, 5334d
[decimal[]]$incomeQ4 = 630.4d, 735.8d
[decimal[]]$publishedEPS = 7.166d, 8.675d, 10.02d
# Use 317.7m Q3 diluted shares from Form 10-Q Note 12, carried by refute.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

if ((180d + 30d / 3d - 60d / 3d) -ne 170d) {
    throw 'December stub unit check failed.'
}
'Decimal stub check: 180 + one-third of 30 - one-third of 60 = 170.'
$cases = @{}
foreach ($key in @('A', 'B', 'C')) {
    $cases[$key] = Solve $key $r $true $true $false $false $null
}
[decimal]$mass = $caseMeta.A[0] + $caseMeta.B[0] + $caseMeta.C[0]
if ($mass + $distressWeight -ne 1d) { throw 'Model weights do not add to one.' }

[decimal[]]$salesDec = @(
    ($salesQ4[0] / 3d), ($salesQ4[1] / 3d), ($salesQ4[1] / 3d * $salesFY[2] / $salesFY[1])
)
[decimal[]]$incomeDec = @(
    ($incomeQ4[0] / 3d), ($incomeQ4[1] / 3d), ($incomeQ4[1] / 3d * $incomeFY[2] / $incomeFY[1])
)
'FY underlying net income versus published EPS x model shares (basis check only).'
for ($j = 0; $j -lt 3; $j++) {
    '{0} | published NI {1:F2} | published EPS {2:F3} | EPS x model shares {3:F3}' -f (2026 + $j), $incomeFY[$j], $publishedEPS[$j], ($publishedEPS[$j] * $shareCount)
}
'P | series | USDm sales | USDm net income | EPS'
for ($j = 0; $j -lt 2; $j++) {
    [decimal]$consensusSales = $salesFY[$j + 1] + $salesDec[$j] - $salesDec[$j + 1]
    [decimal]$consensusNI = $incomeFY[$j + 1] + $incomeDec[$j] - $incomeDec[$j + 1]
    [decimal]$weightedSales = 0d
    [decimal]$weightedNI = 0d
    foreach ($key in @('A', 'B', 'C')) {
        [decimal]$prob = $caseMeta[$key][0]
        $record = $cases[$key].Rows[$j]
        $weightedSales += $prob * $record.Sales
        $weightedNI += $prob * $record.NI
        '{0} | {1} | {2:F6} | {3:F6} | {4:F6}' -f ($j + 1), $key, $record.Sales, $record.NI, ($record.NI / $shareCount)
    }
    '{0} | Consensus | {1:F6} | {2:F6} | {3:F6}' -f ($j + 1), $consensusSales, $consensusNI, ($consensusNI / $shareCount)
    '{0} | A-C conditional | {1:F6} | {2:F6} | {3:F6}' -f ($j + 1), ($weightedSales / $mass), ($weightedNI / $mass), ($weightedNI / ($mass * $shareCount))
    '{0} | A-C contribution | {1:F6} | {2:F6} | {3:F6}' -f ($j + 1), $weightedSales, $weightedNI, ($weightedNI / $shareCount)
    $mostLikely = $cases.A.Rows[$j]
    [decimal]$gap = $consensusNI - $mostLikely.NI
    [decimal]$scale = ($consensusSales - $mostLikely.Sales) * $mostLikely.NI / $mostLikely.Sales
    '{0} | gap {1:F6} | scale {2:F6} | combined basis and margin {3:F6} | A net margin {4:P6}' -f ($j + 1), $gap, $scale, ($gap - $scale), ($mostLikely.NI / $mostLikely.Sales)
}
'December consensus sales: ' + ($salesDec -join ', ')
'December consensus net income: ' + ($incomeDec -join ', ')
'Annual FY26 sales less filed 9M: ' + ($salesFY[0] - $reportedNineMonth[0] - $reportedNineMonth[1] - $reportedNineMonth[2])
