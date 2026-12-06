$ErrorActionPreference = 'Stop'

# December 4 MarketScreener "Projected Income Statement" annual USD millions.
# Forecast net income is its own series, not inferred from published EPS.
$netSales = [decimal[]](91.693, 106.825, 119.228)
$netIncome = [decimal[]](30.936, 43.329, 50.011)
$actualSales9M = [decimal]67.170
$actualIncome9M = [decimal]20.942
$shares = [decimal]0.892245031
$anchor = [datetime]'2026-12-04'
$fy2026 = [datetime]'2026-12-31'
$fy2027 = [datetime]'2027-12-31'
$q32026 = [datetime]'2026-09-30'
$end1 = $anchor.AddYears(1)
$end2 = $anchor.AddYears(2)
$stub26 = [decimal]($fy2026 - $anchor).Days / [decimal]($fy2026 - $q32026).Days
$first27 = [decimal]($end1 - $fy2026).Days / 365
$stub27 = [decimal]($fy2027 - $end1).Days / 365
$first28 = [decimal]($end2 - $fy2027).Days / 366
$workings = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv'))
$caseA = $workings | Where-Object ID -eq 'A'

$consSales1 = ($netSales[0] - $actualSales9M) * $stub26 + $netSales[1] * $first27
$consIncome1 = ($netIncome[0] - $actualIncome9M) * $stub26 + $netIncome[1] * $first27
$consSales2 = $netSales[1] * $stub27 + $netSales[2] * $first28
$consIncome2 = $netIncome[1] * $stub27 + $netIncome[2] * $first28

function New-ConsensusRow($Period, $Label, [decimal]$Revenue, [decimal]$Income) {
    [pscustomobject][ordered]@{
        Period=$Period; Series=$Label; Revenue=[decimal]::Round($Revenue, 4)
        Income=[decimal]::Round($Income, 4); EPS=[decimal]::Round($Income/$shares, 4)
    }
}

$weightedSales = [decimal[]](0, 0)
$weightedIncome = [decimal[]](0, 0)
foreach ($scenario in $workings) {
    $p = [decimal]$scenario.Probability
    $weightedSales[0] += $p * [decimal]$scenario.P1Sales
    $weightedSales[1] += $p * [decimal]$scenario.P2Sales
    $weightedIncome[0] += $p * [decimal]$scenario.P1Income
    $weightedIncome[1] += $p * [decimal]$scenario.P2Income
}

$results = @(
    New-ConsensusRow 'P1' 'MarketScreener rebased' $consSales1 $consIncome1
    New-ConsensusRow 'P1' 'Probability-weighted model' $weightedSales[0] $weightedIncome[0]
    New-ConsensusRow 'P1' 'A' $caseA.P1Sales $caseA.P1Income
    New-ConsensusRow 'P2' 'MarketScreener rebased' $consSales2 $consIncome2
    New-ConsensusRow 'P2' 'Probability-weighted model' $weightedSales[1] $weightedIncome[1]
    New-ConsensusRow 'P2' 'A' $caseA.P2Sales $caseA.P2Income
)

$gaps = foreach ($i in 0, 1) {
    $n = $i + 1
    $coreSales = [decimal]$caseA."P${n}Sales"
    $coreIncome = [decimal]$caseA."P${n}Income"
    $actualConsensusSales = @($consSales1, $consSales2)[$i]
    $actualConsensusIncome = @($consIncome1, $consIncome2)[$i]
    $incomeGap = $actualConsensusIncome - $coreIncome
    $scale = ($actualConsensusSales - $coreSales) * $coreIncome / $coreSales
    $unknownCombined = $incomeGap - $scale
    [pscustomobject][ordered]@{
        Period="P$n"; NetIncomeGap=[decimal]::Round($incomeGap, 4); Basis='Not computable'
        Scale=[decimal]::Round($scale, 4); Margin='Not separately computable';
        CombinedBasisAndMargin=[decimal]::Round($unknownCombined, 4)
    }
}

$results | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
$results | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation

# An external value/denominator bridge changes units only. It leaves the
# external effective date and capital structure, discount rate and horizon as stated.
$shareRebasedQSI = [decimal]565.79 * [decimal]0.8934 / $shares
Write-Output "QSILabs share-count-only translation = $([decimal]::Round($shareRebasedQSI, 2))"
