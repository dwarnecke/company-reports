param([Nullable[decimal]]$RegularClose)
$ErrorActionPreference = 'Stop'

# FY2025 Form 10-K, Item 7 and Note 15. USD millions, external revenue.
$groupRevenue = [decimal]11797
$segments = @(
    @{Name='KFC'; Current=[decimal]8871; Prior=[decimal]8509; OperatingIncome=[decimal]1285},
    @{Name='Pizza Hut'; Current=[decimal]2324; Prior=[decimal]2260; OperatingIncome=[decimal]183},
    @{Name='All Other Segments'; Current=[decimal]184; Prior=[decimal]181; OperatingIncome=[decimal]-1}
)
$unallocated = [decimal]-177
$openingDebt = [decimal]1602
$openingCapital = [decimal]5527

# Market-rate judgments set before seeking the quote.
$requiredOwnerCashYield = [decimal]0.075
$longRunCashGrowth = [decimal]0.02

# Latest recorded sensitivity for each going concern, copied from the external
# comparison for A/B/D and the earlier risk analysis for C.
$sensitivity = @{
    'Hybrid Expansion'=[decimal[]](66.39,50.28,54.80,60.58)
    'Franchise Acceleration'=[decimal[]](77.05,57.88,63.85,68.41)
    'Platform Dependence'=[decimal[]](33.78,26.74,28.65,29.14)
    'KFC Exclusivity Loss'=[decimal[]](38.20,31.05,33.22,32.68)
}
$review = Join-Path (Split-Path $PSScriptRoot) '06-review.md'

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) {
    throw 'Decimal test failed'
}

function Round-ReportPrice([decimal]$price) {
    if ([Math]::Abs($price) -lt [decimal]5) {
        return ([Math]::Round($price,2,[MidpointRounding]::AwayFromZero)).ToString('0.00')
    }
    return ([Math]::Round($price,0,[MidpointRounding]::AwayFromZero)).ToString('0')
}

$record = Get-Content -Raw -Encoding UTF8 -LiteralPath $review
$pattern = '(?ms)^' + ([string][char]96)*3 + 'json\s*(\[.*?\])\s*' + ([string][char]96)*3
$array = [regex]::Match($record,$pattern)
if (!$array.Success) { throw 'The final Review outcome array was not found' }
$rows = ConvertFrom-Json -InputObject $array.Groups[1].Value
$totalWeight = [decimal]0
$weighted = [decimal]0
foreach ($row in $rows) {
    $weight = [decimal]$row.probability
    $value = [decimal]$row.fair_value
    $totalWeight += $weight
    $weighted += $weight * $value
    Write-Output ('Outcome {0} | Probability {1:F2} | Value {2}' -f $row.name,$weight,(Round-ReportPrice $value))
    if ($sensitivity.ContainsKey($row.name)) {
        $display = foreach ($amount in $sensitivity[$row.name]) { Round-ReportPrice $amount }
        Write-Output ('  Sensitivities ' + ($display -join ' | '))
    }
}
if ($totalWeight -ne [decimal]1) { throw 'Review probabilities failed the sum check' }
Write-Output ('Weighted fair value {0} (before report rounding {1:F4})' -f (Round-ReportPrice $weighted),$weighted)

foreach ($segment in $segments) {
    Write-Output ('Segment {0} | External share {1:P1} | Growth {2:P1} | Operating income {3} | Margin {4:P1}' -f
        $segment.Name,($segment.Current/$groupRevenue),($segment.Current/$segment.Prior-1),
        $segment.OperatingIncome,($segment.OperatingIncome/$segment.Current))
}
Write-Output ('Unallocated operating income {0}; opening debt share {1:P1}' -f $unallocated,($openingDebt/$openingCapital))
$halfPoint = [decimal]0.005
$marketRate = [Math]::Round(($requiredOwnerCashYield+$longRunCashGrowth)/$halfPoint,0,[MidpointRounding]::AwayFromZero)*$halfPoint
Write-Output ('Market rate {0:P1}' -f $marketRate)
if ($PSBoundParameters.ContainsKey('RegularClose')) {
    Write-Output ('Completed regular-session close {0}; below weighted fair value {1}' -f
        (Round-ReportPrice $RegularClose),($RegularClose -lt $weighted))
}
