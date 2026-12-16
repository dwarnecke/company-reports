$ErrorActionPreference = 'Stop'

# Market-rate judgment set before retrieving the quotation. The financing base
# is the company's modeled normal new-debt coupon. The incremental allowance
# reflects the residual equity claim in ordinary operations.
$normalNewDebtCoupon = [decimal]'.058'
$ordinaryEquityAllowance = [decimal]'.032'
$marketRateIncrement = [decimal]'.005'
$marketRate = [math]::Round(($normalNewDebtCoupon+$ordinaryEquityAllowance)/$marketRateIncrement,0) * $marketRateIncrement

$segments = @(
    @{Name='Health Care Benefits'; Revenue=[decimal]'143.354'; Prior=[decimal]'130.665'; OperatingIncome=[decimal]'1.793'}
    @{Name='Health Services'; Revenue=[decimal]'190.425'; Prior=[decimal]'173.605'; OperatingIncome=[decimal]'.220'}
    @{Name='Pharmacy & Consumer Wellness'; Revenue=[decimal]'139.367'; Prior=[decimal]'124.500'; OperatingIncome=[decimal]'4.860'}
)
$priorJson = Join-Path $PSScriptRoot '03-refute-outcomes-verified.json'
$outcomes = ConvertFrom-Json (Get-Content -LiteralPath $priorJson -Raw)
[decimal]$weightedFairValue = 0
[decimal]$probabilityTotal = 0
[decimal]$segmentRevenue = 0
foreach ($row in $segments) { $segmentRevenue += $row.Revenue }
foreach ($row in $outcomes) {
    $weightedFairValue += [decimal]$row.probability * [decimal]$row.fair_value
    $probabilityTotal += [decimal]$row.probability
}
if ($probabilityTotal -ne 1 -or [decimal]100 / ([decimal]'1.10' * [decimal]'1.10') -ne [decimal]100 / [decimal]'1.21') {
    throw 'Decimal or probability check failed'
}

'Market rate before quote retrieval: {0:P1}' -f $marketRate
'Weighted fair value: {0}' -f $weightedFairValue
foreach ($row in $segments) {
    '{0}: revenue share {1:P1}, growth {2:P1}, GAAP margin {3:P1}' -f $row.Name,
        ($row.Revenue/$segmentRevenue),($row.Revenue/$row.Prior-1),($row.OperatingIncome/$row.Revenue)
}
