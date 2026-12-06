# Final reviewed outcomes, FY2025 segment inputs, and recorded borrowing assumptions.
$ErrorActionPreference = 'Stop'
$probabilities = [decimal[]]@(.50,.20,.20,.08,.02)
$values = [decimal[]]@(139.53,129.00,97.80,88.50,0.00)
$grossDebt = [decimal]'44.651'
$investedCapital = [decimal]'123.028'
$totalSales = [decimal]'94.193'
$segmentStats = @(
    @{Name='Innovative Medicine'; Sales=[decimal]'60.401'; Prior=[decimal]'56.964'; OperatingIncome=[decimal]'21.553'},
    @{Name='MedTech'; Sales=[decimal]'33.792'; Prior=[decimal]'31.857'; OperatingIncome=[decimal]'5.051'}
)
$segmentNetOperatingIncome = [decimal]'25.596'
$matureDebtRateLow = [decimal]'.041'
$matureDebtRateHigh = [decimal]'.045'
$marketIncrement = [decimal]'.005'
$rounding = [MidpointRounding]::AwayFromZero

$check = [decimal]100 / ([decimal]'1.10' * [decimal]'1.10')
if ([decimal]::Round($check, 4, $rounding) -ne [decimal]'82.6446') { throw 'Decimal discount check failed.' }

# The discretionary common-equity premium equals the midpoint borrowing cost.
$normalizedDebtCost = ($matureDebtRateLow+$matureDebtRateHigh)/[decimal]2
$equityPremium = $normalizedDebtCost
$marketRate = [decimal]::Round(($normalizedDebtCost+$equityPremium)/$marketIncrement,0,$rounding)*$marketIncrement

$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($i in 0..($values.Count-1)) {
    $weighted += $probabilities[$i]*$values[$i]
    $totalProbability += $probabilities[$i]
}
if ($totalProbability -ne 1) { throw 'The probabilities must sum to one.' }

$allocatedIncome = [decimal]0
$segments = foreach ($segment in $segmentStats) {
    $allocatedIncome += $segment.OperatingIncome
    [pscustomobject]@{
        Name = $segment.Name
        RevenueSharePercent = 100*$segment.Sales/$totalSales
        GrowthPercent = 100*($segment.Sales/$segment.Prior-1)
        OperatingMarginPercent = 100*$segment.OperatingIncome/$segment.Sales
    }
}
[pscustomobject]@{
    WeightedPerShare = $weighted
    ReportedWeightedPerShare = [decimal]::Round($weighted,0,$rounding)
    MarketRatePercent = 100*$marketRate
    DebtSharePercent = 100*$grossDebt/$investedCapital
    UnallocatedOperatingIncome = $segmentNetOperatingIncome-$allocatedIncome
    SegmentStats = @($segments)
} | ConvertTo-Json -Depth 4
