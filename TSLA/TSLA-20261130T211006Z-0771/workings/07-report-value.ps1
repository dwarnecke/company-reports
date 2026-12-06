$ErrorActionPreference = 'Stop'

# Values are the final Review outcome table, before report-only display rounding.
$valuation = [ordered]@{
    'SpaceX Combination' = @{ Weight=.30d; Value=42.09d }
    'Autonomy Network' = @{ Weight=.20d; Value=46.08d }
    'Industrial Robotics' = @{ Weight=.08d; Value=40.74d }
    'Integrated Storage' = @{ Weight=.15d; Value=57.94d }
    'Scaled Manufacturer' = @{ Weight=.15d; Value=42.69d }
    'Competitive Erosion' = @{ Weight=.10d; Value=12.43d }
    'Financial Distress' = @{ Weight=.02d; Value=0.00d }
}
# Tesla FY2025 Form 10-K, Note 16. USD millions.
[decimal]$totalRevenue=94827
$segments=[ordered]@{
    Automotive=@{ Current=82056d; Prior=87604d }
    Energy=@{ Current=12771d; Prior=10086d }
}
# Debt and operating invested capital, USD billions, as used in the valuation.
$leverage=[ordered]@{ Standalone=@{ Debt=6.224d; InvestedCapital=45.162d }
    Combined=@{ Debt=45.068d; InvestedCapital=178.305d } }
# Tesla-specific benchmark set before obtaining the quote.
[decimal]$fy2024AdjustedReturnPct='9.95'
# November 30, 2026 regular-session close in USD.
[decimal]$sessionClose='413.73'

if (.1d+.2d -ne .3d) { throw 'Decimal addition check failed.' }
if ((121d/(1.1d*1.1d)) -ne 100d) { throw 'Discount check failed.' }

function Format-ShareValue([decimal]$amount) {
    if ([math]::Abs($amount) -lt 5d) { return $amount.ToString('0.00') }
    return ([math]::Round($amount,0,[MidpointRounding]::AwayFromZero)).ToString('0')
}

[decimal]$totalProbability=0
[decimal]$fairValue=0
[decimal]$minimum=$valuation['SpaceX Combination'].Value
[decimal]$maximum=$minimum
foreach ($name in $valuation.Keys) {
    $outcome=$valuation[$name]
    $totalProbability += $outcome.Weight
    $fairValue += $outcome.Weight*$outcome.Value
    $minimum=[math]::Min($minimum,$outcome.Value)
    $maximum=[math]::Max($maximum,$outcome.Value)
    "$name | $($outcome.Weight) | $(Format-ShareValue $outcome.Value)"
}
if ($totalProbability -ne 1d -or [math]::Round($fairValue,2) -ne 41.44d) {
    throw 'The weighted value does not reproduce Review.'
}
"Weighted value: $fairValue | report: $(Format-ShareValue $fairValue)"
"Close: $sessionClose | report: $(Format-ShareValue $sessionClose)"
"Range: $(Format-ShareValue $minimum) to $(Format-ShareValue $maximum)"
$marketRate=[math]::Round($fy2024AdjustedReturnPct*2d,0,[MidpointRounding]::AwayFromZero)/2d
"Market return judgment: $marketRate percent"

[decimal]$segmentRevenue=0
foreach ($name in $segments.Keys) {
    $segment=$segments[$name]
    $segmentRevenue+=$segment.Current
    $sharePct=100d*$segment.Current/$totalRevenue
    $growthPct=100d*($segment.Current/$segment.Prior-1d)
    "$name share=$($sharePct.ToString('0.0'))% growth=$($growthPct.ToString('0.0'))%"
}
if ($segmentRevenue -ne $totalRevenue) { throw 'The segment revenue sums do not reconcile.' }
foreach ($name in $leverage.Keys) {
    $item=$leverage[$name]
    $pct=100d*$item.Debt/$item.InvestedCapital
    "$name debt share=$($pct.ToString('0.0'))%"
}
