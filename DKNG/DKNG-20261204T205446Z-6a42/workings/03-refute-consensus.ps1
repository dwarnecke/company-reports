param()

# December 2026 consensus in USD millions. MarketScreener income statement and
# Simply Wall St / S&P Global Market Intelligence earnings forecast cross-check.
$fySales = @{ 2026 = [decimal]6471; 2027 = [decimal]7556; 2028 = [decimal]8466 }
$fyIncome = @{ 2026 = [decimal]-461.0; 2027 = [decimal]201.3; 2028 = [decimal]571.2 }
# DKNG September 2026 10-Q, consolidated statement of operations, nine-month column.
$nineMonthSales = [decimal]4418.374
$nineMonthIncome = [decimal]-515.260
# DKNG fourth-quarter 2025 earnings release, consolidated statement of operations.
$historicalQ4Sales = [decimal]1989.193
$historicalFYSales = [decimal]6054.525
$stub = [decimal]27 / [decimal]92

. (Join-Path $PSScriptRoot '03-refute-recompute.ps1') | Out-Null

$q4Share = $historicalQ4Sales / $historicalFYSales
$q4Sales = @{ 2026 = $fySales[2026] - $nineMonthSales }
$q4Income = @{ 2026 = $fyIncome[2026] - $nineMonthIncome }
foreach ($year in 2027..2028) {
    $q4Sales[$year] = $fySales[$year] * $q4Share
    $q4Income[$year] = $fyIncome[$year] * $q4Share
}
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne 100) { throw 'Decimal check failed.' }
'| Period | Series | Revenue | Net income | EPS |'
'|---:|---|---:|---:|---:|'
$gapRows = foreach ($period in 1..2) {
    $year = 2026 + $period
    $consensusSales = $fySales[$year] + $stub * ($q4Sales[$year - 1] - $q4Sales[$year])
    $consensusIncome = $fyIncome[$year] + $stub * ($q4Income[$year - 1] - $q4Income[$year])
    $stateGates = $final['A'].Rows[$period - 1]
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($outcome in $final.Values) {
        $weightedSales += $outcome.Rows[$period - 1].Sales * $outcome.Prob
        $weightedIncome += $outcome.Rows[$period - 1].NI * $outcome.Prob
    }
    Write-Host ('| {0} | S&P fiscal consensus, rebased estimate | {1:F1} | {2:F1} | {3:F3} |' -f $period,$consensusSales,$consensusIncome,($consensusIncome/$shares))
    Write-Host ('| {0} | Probability-weighted model | {1:F1} | {2:F1} | {3:F3} |' -f $period,$weightedSales,$weightedIncome,($weightedIncome/$shares))
    Write-Host ('| {0} | A State Gates | {1:F1} | {2:F1} | {3:F3} |' -f $period,$stateGates.Sales,$stateGates.NI,($stateGates.NI/$shares))
    $netGap = $consensusIncome - $stateGates.NI
    $scale = ($consensusSales - $stateGates.Sales) * $stateGates.NI / $stateGates.Sales
    '| {0} | {1:F1} | Not computable | {2:F1} | Not computable ({3:F1} combined with basis) |' -f $period,$netGap,$scale,($netGap-$scale)
}
''
'| Period | Net income gap | Basis | Scale | Margin |'
'|---:|---:|---|---:|---|'
$gapRows
