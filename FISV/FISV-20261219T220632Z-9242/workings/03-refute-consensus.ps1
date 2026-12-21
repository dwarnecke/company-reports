$ErrorActionPreference = 'Stop'

$shares = [decimal]0.533147720
$lateDecember = [decimal]12 / 92
$consensus = [ordered]@{
    '2026' = @{ Sales = [decimal]19.50; CommonIncome = [decimal]-3.80 }
    '2027' = @{ Sales = [decimal]20.20; CommonIncome = [decimal]2.80 }
    '2028' = @{ Sales = [decimal]20.90; CommonIncome = [decimal]3.10 }
}
$filedSales9M = [decimal]15.515
$filedCorporate9M = [decimal]1.025
$filedIncome9M = [decimal]-4.743
$laterFourthQuarterIncomeFraction = [decimal]0.25
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-stage3-values.csv')
$baseSchedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-stage3-A.csv')

$yearEndSales = @{'2026' = $consensus['2026'].Sales - ($filedSales9M - $filedCorporate9M)}
$yearEndIncome = @{'2026' = $consensus['2026'].CommonIncome - $filedIncome9M}
$salesSeasonality = $yearEndSales['2026'] / $consensus['2026'].Sales
foreach ($year in @('2027', '2028')) {
    $yearEndSales[$year] = $consensus[$year].Sales * $salesSeasonality
    $yearEndIncome[$year] = $consensus[$year].CommonIncome * $laterFourthQuarterIncomeFraction
}

$rows = for ($period = 1; $period -le 2; $period++) {
    $currentYear = [string](2026 + $period)
    $previousYear = [string](2025 + $period)
    $base = $baseSchedule[$period - 1]
    $adjustedSales = $consensus[$currentYear].Sales + $lateDecember * ($yearEndSales[$previousYear] - $yearEndSales[$currentYear])
    $grossSales = $adjustedSales + [decimal]$base.Corporate
    $income = $consensus[$currentYear].CommonIncome + $lateDecember * ($yearEndIncome[$previousYear] - $yearEndIncome[$currentYear])
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    $survival = [decimal]0
    $revenueColumn = 'P{0}Revenue' -f $period
    $incomeColumn = 'P{0}NI' -f $period
    foreach ($outcome in $model) {
        if ($outcome.ID -eq 'F') { continue }
        $weightedSales += [decimal]$outcome.Probability * [decimal]$outcome.$revenueColumn
        $weightedIncome += [decimal]$outcome.Probability * [decimal]$outcome.$incomeColumn
        $survival += [decimal]$outcome.Probability
    }
    $gap = $income - [decimal]$base.NI
    $scale = ($grossSales - [decimal]$base.Revenue) * ([decimal]$base.NI / [decimal]$base.Revenue)
    $unallocated = $gap - $scale
    if ([math]::Abs($gap - $scale - $unallocated) -gt [decimal]0.000000001) { throw 'Net income bridge failed' }
    [pscustomobject]@{
      Period=$period; AdjustedConsensusRevenue=$adjustedSales; GrossUp=[decimal]$base.Corporate
      ConsensusRevenue=$grossSales; ConsensusNI=$income; ConsensusEPS=$income/$shares
      WeightedModelRevenue=$weightedSales; WeightedModelNI=$weightedIncome; WeightedModelEPS=$weightedIncome/$shares
      SurvivingProbability=$survival; ConditionalModelRevenue=$weightedSales/$survival
      ConditionalModelNI=$weightedIncome/$survival; ConditionalModelEPS=$weightedIncome/$survival/$shares
      MostLikelyRevenue=[decimal]$base.Revenue; MostLikelyNI=[decimal]$base.NI; MostLikelyEPS=[decimal]$base.NI/$shares
      Gap=$gap; KnownBasis=[decimal]0; Scale=$scale; BasisAndMarginUnallocated=$unallocated
    }
}
'Implied FY2026 Q4 adjusted revenue {0:N3} and GAAP common income {1:N3}' -f $yearEndSales['2026'], $yearEndIncome['2026']
$rows | Format-List
$rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
