[decimal[]]$CurrentSegmentSales = @(7369, 4742, 3148)
[decimal[]]$PriorSegmentSales = @(6856, 4773, 2983)
$SegmentNames = @('Americas', 'EMEA', 'Asia')
[decimal[]]$Probabilities = @(0.60, 0.15, 0.20, 0.05)
[decimal[]]$ReviewedValues = @(23.18, 27.79, 0, 0)
[decimal]$BorrowingCostPercent = 7.80
[decimal]$ResidualCashFlowPremiumPoints = 3.00
[decimal]$ClosingPrice = 15.26

if ([decimal]25 / [decimal]100 -ne [decimal]0.25) { throw 'Known arithmetic check failed.' }
[decimal]$TotalSegmentSales = $CurrentSegmentSales[0] + $CurrentSegmentSales[1] + $CurrentSegmentSales[2]
for ($Index = 0; $Index -lt $SegmentNames.Count; $Index++) {
    [pscustomobject]@{
        Segment = $SegmentNames[$Index]
        RevenueSharePercent = [math]::Round(100 * $CurrentSegmentSales[$Index] / $TotalSegmentSales, 1)
        GrowthPercent = [math]::Round(100 * ($CurrentSegmentSales[$Index] / $PriorSegmentSales[$Index] - 1), 1)
    }
}
[decimal]$WeightedValue = 0
for ($Index = 0; $Index -lt $Probabilities.Count; $Index++) {
    $WeightedValue += $Probabilities[$Index] * $ReviewedValues[$Index]
}
$UnroundedMarketRate = $BorrowingCostPercent + $ResidualCashFlowPremiumPoints
[pscustomobject]@{
    WeightedValue = $WeightedValue
    WeightedValueRounded = [math]::Round($WeightedValue)
    MarketRatePercent = [math]::Round($UnroundedMarketRate * 2) / 2
    CloseRounded = [math]::Round($ClosingPrice)
} | Format-List
