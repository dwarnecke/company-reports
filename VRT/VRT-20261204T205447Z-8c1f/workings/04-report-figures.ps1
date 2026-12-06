$OutcomePath = Join-Path $PSScriptRoot '03-refute-outcome-check.json'
$Quote = [decimal]'191.54'
$LongBondCouponPct = [decimal]'5.800'
$MatureGrowthPct = [decimal]'3.5'
$ConsolidatedSales = [decimal]'10229.9'
$Regions = @(
    [pscustomobject]@{Name='Americas'; Sales=[decimal]'6386.3'; PriorSales=[decimal]'4500.6'; EBIT=[decimal]'1714.3'}
    [pscustomobject]@{Name='Asia Pacific'; Sales=[decimal]'2019.2'; PriorSales=[decimal]'1717.8'; EBIT=[decimal]'222.1'}
    [pscustomobject]@{Name='Europe, Middle East & Africa'; Sales=[decimal]'1824.4'; PriorSales=[decimal]'1793.4'; EBIT=[decimal]'377.4'}
)

$known = [decimal]'101' / ([decimal]'1' + [decimal]'0.01')
if ($known -ne [decimal]'100') { throw 'Decimal division check failed.' }

$outcomes = Get-Content -LiteralPath $OutcomePath -Raw | ConvertFrom-Json
$total = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $total += $probability
    $weighted += $probability * [decimal]$outcome.fair_value
    '{0} | {1:F2} | {2:F2}' -f $outcome.name, $probability, [decimal]$outcome.fair_value
}
if ($total -ne [decimal]1 -or $outcomes.Count -ne 6) { throw 'Outcome count or probabilities failed.' }

$marketRate = [decimal]::Round(($LongBondCouponPct + $MatureGrowthPct) * [decimal]2, 0, 'AwayFromZero') / [decimal]2
'Weighted fair value before rounding: {0:F4}; display: {1:F0}' -f $weighted, $weighted
'Quote display: {0:F0}; market rate: {1:F1}%' -f $Quote, $marketRate
foreach ($region in $Regions) {
    $share = [decimal]100 * $region.Sales / $ConsolidatedSales
    $growth = [decimal]100 * ($region.Sales / $region.PriorSales - 1)
    $margin = [decimal]100 * $region.EBIT / $region.Sales
    '{0} | {1:F1}% | {2:F1}% | {3:F1} million | {4:F1}%' -f $region.Name, $share, $growth, $region.EBIT, $margin
}
