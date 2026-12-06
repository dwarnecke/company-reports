Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions. MarketScreener Projected Income Statement, Dec. 4, 2026 retrieval.
$quarterRevenue = [decimal]5.036
$quarterIncome = [decimal]0.6545
$fiscal26Revenue = [decimal]19.520
$fiscal26Income = [decimal]-3.789
$nineMonthRevenue = [decimal]14.490
$nineMonthIncome = [decimal]-4.743
$fiscal27Revenue = [decimal]20.181
$fiscal27Income = [decimal]2.776
$fiscal28Revenue = [decimal]20.897
$fiscal28Income = [decimal]3.107
$shareCount = [decimal]0.533847720
$quarterWeight = [decimal]27 / [decimal]92
$fiscalStubWeight = [decimal]27 / [decimal]365
$fiscalMainWeight = [decimal]338 / [decimal]365
$data = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-values.csv')

if (([decimal]25 / 100) * [decimal]12 -ne [decimal]3 -or $fiscalStubWeight + $fiscalMainWeight -ne [decimal]1) {
    throw 'Decimal arithmetic check failed.'
}

$calendar = @{
    '1' = @{
        Sales = $quarterWeight * $quarterRevenue + $fiscalMainWeight * $fiscal27Revenue
        Income = $quarterWeight * $quarterIncome + $fiscalMainWeight * $fiscal27Income
    }
    '2' = @{
        Sales = $fiscalStubWeight * $fiscal27Revenue + $fiscalMainWeight * $fiscal28Revenue
        Income = $fiscalStubWeight * $fiscal27Income + $fiscalMainWeight * $fiscal28Income
    }
}
$results = foreach ($period in '1', '2') {
    $mostLikely = $data | Where-Object { $_.ID -eq 'A' -and $_.Period -eq $period }
    $revenueA = [decimal]$mostLikely.Revenue
    $incomeA = [decimal]$mostLikely.NI
    $consensusRevenue = [decimal]$calendar[$period].Sales + [decimal]$mostLikely.Postage
    $consensusIncome = [decimal]$calendar[$period].Income
    $gcRevenue = [decimal]0
    $gcIncome = [decimal]0
    $gcProbability = [decimal]0
    foreach ($weight in ($values | Where-Object ID -ne 'F')) {
        $scenario = $data | Where-Object { $_.ID -eq $weight.ID -and $_.Period -eq $period }
        $gcRevenue += [decimal]$scenario.Revenue * [decimal]$weight.Probability
        $gcIncome += [decimal]$scenario.NI * [decimal]$weight.Probability
        $gcProbability += [decimal]$weight.Probability
    }
    $gap = $consensusIncome - $incomeA
    $scale = ($consensusRevenue - $revenueA) * $incomeA / $revenueA
    [pscustomobject]@{
        Period = $period
        ExPostageConsensusRevenue = $calendar[$period].Sales
        ConsensusRevenue = $consensusRevenue
        ConsensusIncome = $consensusIncome
        ConsensusEPS = $consensusIncome / $shareCount
        RevenueA = $revenueA
        IncomeA = $incomeA
        EPSA = $incomeA / $shareCount
        WeightedSubtotalRevenue = $gcRevenue
        WeightedSubtotalIncome = $gcIncome
        WeightedSubtotalEPS = $gcIncome / $shareCount
        ConditionalRevenue = $gcRevenue / $gcProbability
        ConditionalIncome = $gcIncome / $gcProbability
        ConditionalEPS = $gcIncome / $gcProbability / $shareCount
        Gap = $gap
        Scale = $scale
        UnallocatedBasisAndMargin = $gap - $scale
    }
}
$results | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$results | Format-List
'P1 annual-minus-nine-month check'
[pscustomobject]@{
    ResidualQuarterSales = $fiscal26Revenue - $nineMonthRevenue
    ResidualQuarterIncome = $fiscal26Income - $nineMonthIncome
    PeriodSalesDeltaFromDirectQuarter = ($fiscal26Revenue - $nineMonthRevenue - $quarterRevenue) * $quarterWeight
    PeriodIncomeDeltaFromDirectQuarter = ($fiscal26Income - $nineMonthIncome - $quarterIncome) * $quarterWeight
} | Format-List
