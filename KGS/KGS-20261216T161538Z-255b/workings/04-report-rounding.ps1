$ErrorActionPreference = 'Stop'

$probabilities = @(0.45, 0.30, 0.15, 0.08, 0.02)
$values = @(32.90, 44.40, 8.21, 20.92, 0.00)
$segments = @(
    @{ Name = 'Contract Services'; Revenue = 1181.270; PriorRevenue = 1034.173; OperatingIncome = 531.592 },
    @{ Name = 'Other Services'; Revenue = 126.830; PriorRevenue = 125.138; OperatingIncome = 20.398 }
)
$consolidatedRevenue = [decimal]1308.100
$treasury = [decimal]4.84
$equityPremium = [decimal]4.62
$judgmentOnSystematicExposure = [decimal]1.20

if ([decimal]0.25 * [decimal]4 -ne [decimal]1) { throw 'Decimal check failed' }

[decimal]$fairValue = 0
for ($index = 0; $index -lt $probabilities.Count; $index++) {
    $fairValue += [decimal]$probabilities[$index] * [decimal]$values[$index]
}
"Weighted fair value: $fairValue"

$marketReturn = $treasury + $judgmentOnSystematicExposure * $equityPremium
"Rounded market rate: $([decimal]::Round($marketReturn * 2, 0) / 2)%"

foreach ($segment in $segments) {
    [decimal]$revenue = $segment.Revenue
    [decimal]$priorRevenue = $segment.PriorRevenue
    [decimal]$operatingIncome = $segment.OperatingIncome
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueSharePercent = [decimal]::Round(100 * $revenue / $consolidatedRevenue, 1)
        GrowthPercent = [decimal]::Round(100 * ($revenue / $priorRevenue - 1), 1)
        OperatingMarginPercent = [decimal]::Round(100 * $operatingIncome / $revenue, 1)
    }
}
