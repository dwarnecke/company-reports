$ErrorActionPreference = 'Stop'

# USD billions. MarketScreener, ANT Projected Income Statement, Dec. 4, 2026.
$q4Revenue2026 = [decimal]21.609
$q4Income2026 = [decimal]-15.260
$revenue2027 = [decimal]130.990
$income2027 = [decimal]-9.092
$revenue2028 = [decimal]231.333
$income2028 = [decimal]-1.739
$shares = [decimal]18.345206565
$probability = @{ A = [decimal]0.30; B = [decimal]0.30; C = [decimal]0.20; D = [decimal]0.10; E = [decimal]0.05 }
$modelPath = Join-Path $PSScriptRoot '03-refute-corrected-None-annual.csv'

if (([decimal]0.125 * 8) -ne [decimal]1) { throw 'Decimal verification failed.' }

$market = @{
    1 = @{ Revenue = $q4Revenue2026 * 27 / 92 + $revenue2027 * 338 / 365
           Income = $q4Income2026 * 27 / 92 + $income2027 * 338 / 365 }
    2 = @{ Revenue = $revenue2027 * 27 / 365 + $revenue2028 * 339 / 366
           Income = $income2027 * 27 / 365 + $income2028 * 339 / 366 }
}
$models = Import-Csv -LiteralPath $modelPath
$coverage = [decimal]0
foreach ($weight in $probability.Values) { $coverage += $weight }
$consensusRows = @()
$gapRows = @()
$output = [System.Collections.Generic.List[string]]::new()
foreach ($period in 1, 2) {
    $marketRow = $market[$period]
    $consensusRows += [pscustomobject]@{ Period = $period; Series = 'MarketScreener date-aligned'; Revenue = $marketRow.Revenue; NetIncome = $marketRow.Income; EPS = $marketRow.Income / $shares }
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($row in $models.Where({ [int]$_.P -eq $period })) {
        $revenue = [decimal]$row.Revenue
        $income = [decimal]$row.NetIncome
        $weight = $probability[$row.ID]
        $weightedRevenue += $weight * $revenue
        $weightedIncome += $weight * $income
        if ($row.ID -in 'A', 'B') {
            $consensusRows += [pscustomobject]@{ Period = $period; Series = "$($row.ID), tied most likely"; Revenue = $revenue; NetIncome = $income; EPS = $income / $shares }
            $gap = $marketRow.Income - $income
            $scale = ($marketRow.Revenue - $revenue) * ($income / $revenue)
            $gapRows += [pscustomobject]@{ Period = $period; Case = $row.ID; NetIncomeGap = $gap; Scale = $scale; BasisPlusMargin = $gap - $scale }
        }
    }
    $consensusRows += [pscustomobject]@{ Period = $period; Series = 'Model, conditional on operation'; Revenue = $weightedRevenue / $coverage; NetIncome = $weightedIncome / $coverage; EPS = $weightedIncome / $coverage / $shares }
}
$consensusRows | Format-Table Period, Series, @{n='Revenue';e={'{0:F2}' -f $_.Revenue}}, @{n='Net income';e={'{0:F2}' -f $_.NetIncome}}, @{n='EPS';e={'{0:F2}' -f $_.EPS}}
$gapRows | Format-Table Period, Case, @{n='Gap';e={'{0:F2}' -f $_.NetIncomeGap}}, @{n='Scale';e={'{0:F2}' -f $_.Scale}}, @{n='Basis + margin';e={'{0:F2}' -f $_.BasisPlusMargin}}
$consensusRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gapRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv')

