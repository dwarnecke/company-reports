$ErrorActionPreference = 'Stop'
$invariant = [cultureinfo]::InvariantCulture

# Modeled mature financing costs and the common-equity duration/payout premium.
$lowFinancingCost = [decimal]'.054'
$highFinancingCost = [decimal]'.056'
$equityDurationAndPayoutPremium = [decimal]'.04'
$reportRateIncrement = [decimal]'.005'

# USD billions, from the recast annual segment table and the reviewed model.
$fyRevenue = [decimal]'331.839'
$segmentData = @(
    [pscustomobject]@{ Name = 'Agents and Infra'; Latest = [decimal]'268.127'; Prior = [decimal]'218.783'; Ebit = [decimal]'136.365' }
    [pscustomobject]@{ Name = 'Devices and Consumer'; Latest = [decimal]'63.712'; Prior = [decimal]'62.941'; Ebit = [decimal]'18.872' }
)
$financingDebt = [decimal]'106.454'
$investedCapital = [decimal]'538.760'
$reviewFile = Join-Path (Split-Path $PSScriptRoot -Parent) '06-review.md'

$test = [decimal]80 * [decimal]'.60' + [decimal]'12.50' * [decimal]'.40'
if ($test -ne [decimal]53) { throw 'Decimal weighted-average check failed.' }
$marketRate = ($lowFinancingCost + $highFinancingCost) / [decimal]2 + $equityDurationAndPayoutPremium
$roundedMarketRate = [decimal]::Round($marketRate / $reportRateIncrement, 0, [MidpointRounding]::AwayFromZero) * $reportRateIncrement
Write-Output "Market rate before quote = $($roundedMarketRate.ToString('P1', $invariant))"

$review = Get-Content -LiteralPath $reviewFile -Raw -Encoding UTF8
$outcomeRows = [regex]::Matches($review, '(?m)^\| ([A-E]) \| ([^|]+) \| (0\.\d+) \| \$([\d,.]+) \|\s*$')
if ($outcomeRows.Count -ne 5) { throw 'Expected the five reviewed outcomes.' }
$probabilitySum = [decimal]0
$weightedValue = [decimal]0
foreach ($row in $outcomeRows) {
    $probability = [decimal]::Parse($row.Groups[3].Value, $invariant)
    $fairValue = [decimal]::Parse($row.Groups[4].Value, $invariant)
    $probabilitySum += $probability
    $weightedValue += $probability * $fairValue
}
if ($probabilitySum -ne 1) { throw 'Reviewed probabilities must sum to one.' }
Write-Output "Weighted value = $weightedValue, report = $([decimal]::Round($weightedValue))"

foreach ($segment in $segmentData) {
    $share = $segment.Latest / $fyRevenue
    $growth = $segment.Latest / $segment.Prior - 1
    $margin = $segment.Ebit / $segment.Latest
    Write-Output "$($segment.Name) | share $($share.ToString('P2', $invariant)) | growth $($growth.ToString('P2', $invariant)) | operating margin $($margin.ToString('P2', $invariant))"
}
Write-Output "Debt share = $(($financingDebt / $investedCapital).ToString('P1', $invariant))"
