param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
$invariant = [Globalization.CultureInfo]::InvariantCulture
$midpoint = [MidpointRounding]::AwayFromZero
[decimal]$treasury = 5.08
[decimal]$impliedPremium = 4.62
[decimal]$marketPremium = 5.0
[decimal]$close = 317.18
[decimal]$dilutedShares = 4.894629865
[decimal]$debt = 61.079
[decimal]$investedCapital = 140.794
[decimal]$filedTotalRevenue = 63.887

$segments = @(
    @{Name='Semiconductor solutions'; Revenue=[decimal]36.858; Prior=[decimal]30.096; Income=[decimal]21.232},
    @{Name='Infrastructure software'; Revenue=[decimal]27.029; Prior=[decimal]21.478; Income=[decimal]20.765}
)
$outcomes = @(
    @{Name='Custom Silicon Compounds'; Probability=[decimal]0.35; Value=[decimal]231.12; RateLow=[decimal]273.05; RateHigh=[decimal]200.86; NoBorrow=[decimal]214.77; Fade=[decimal]238.30},
    @{Name='Rack Platform Wins'; Probability=[decimal]0.20; Value=[decimal]292.46; RateLow=[decimal]349.34; RateHigh=[decimal]251.57; NoBorrow=[decimal]268.81; Fade=[decimal]304.70},
    @{Name='Design Wins Erode'; Probability=[decimal]0.15; Value=[decimal]115.03; RateLow=[decimal]129.33; RateHigh=[decimal]104.10; NoBorrow=[decimal]105.36; Fade=[decimal]115.98},
    @{Name='VMware Renewals Break'; Probability=[decimal]0.10; Value=[decimal]203.60; RateLow=[decimal]239.33; RateHigh=[decimal]177.77; NoBorrow=[decimal]189.63; Fade=[decimal]212.09},
    @{Name='Lease Credit Breaks'; Probability=[decimal]0.10; Value=[decimal]145.49; RateLow=[decimal]171.11; RateHigh=[decimal]127.04; NoBorrow=[decimal]135.39; Fade=[decimal]144.93},
    @{Name='Broadcom Restructures'; Probability=[decimal]0.02; Value=[decimal]0.00; RateLow=[decimal]0.00; RateHigh=[decimal]0.00; NoBorrow=[decimal]0.00; Fade=[decimal]0.00},
    @{Name='Compute Payback Fails'; Probability=[decimal]0.08; Value=[decimal]136.70; RateLow=[decimal]159.26; RateHigh=[decimal]120.38; NoBorrow=[decimal]127.84; Fade=[decimal]136.80}
)
$financials = [ordered]@{
    'Revenue' = @(89104,63887,51574,35819)
    'Operating income' = @(42814,25484,13463,16207)
    'Net income' = @(38265,23126,5895,14082)
    'Depreciation' = @(632,574,593,502)
    'Intangible and right-of-use amortization' = @(8132,8201,9417,3333)
    'Total D&A' = @(8764,8775,10010,3835)
    'Property, plant and equipment capex' = @(1250,623,548,452)
    'Current working-capital investment' = @(11018,4882,2647,858)
    'Other long-term operating investment' = @(287,3618,1990,785)
    'Stock-based compensation' = @(8482,7568,5741,2171)
    'Cash acquisitions, net of cash acquired' = @(0,0,25978,53)
    'Business sale proceeds' = @(0,300,3485,0)
    'Net financial investment purchases' = @(671,349,19,118)
    'Expensed research and development' = @(11836,10977,9310,5253)
    'Cash from operations' = @(40653,27537,19962,18085)
}
$check = [decimal]1.10 * [decimal]1.10
if ([decimal]121 / $check -ne 100) { throw 'Decimal arithmetic check failed' }
if ($segments[0].Revenue + $segments[1].Revenue -ne $filedTotalRevenue) { throw 'Revenue share inputs failed' }

function Format-PerShare([decimal]$amount) {
    $digits = 0
    if ([math]::Abs($amount) -lt 5) { $digits = 2 }
    return '\$' + [decimal]::Round($amount,$digits,$midpoint).ToString(('F' + $digits),$invariant)
}
function Format-Percent([decimal]$ratio) {
    return [decimal]::Round(100*$ratio,1,$midpoint).ToString('F1',$invariant) + '%'
}

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
[decimal]$maximumValue = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
    $maximumValue = [math]::Max($maximumValue,$outcome.Value)
}
if ($probabilitySum -ne 1 -or [decimal]::Round($weightedValue,2,$midpoint) -ne [decimal]202.48) { throw 'Final outcome cross-check failed' }
if ($close -le $maximumValue) { throw 'Price relationship failed' }
$marketRate = [decimal]::Round(2*($treasury+$marketPremium),0,$midpoint)/2
'Weighted {0}, published {1}, max {2}, close {3}, discount {4:F2}%, market rate {5:F1}%, diluted shares {6:F2}bn, debt share {7}' -f $weightedValue,(Format-PerShare $weightedValue),(Format-PerShare $maximumValue),(Format-PerShare $close),($treasury+$impliedPremium),$marketRate,[decimal]::Round($dilutedShares,2,$midpoint),(Format-Percent ($debt/$investedCapital))
$tables = @(
    '| Segment | Revenue share | Growth | Operating income | Margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($segment in $segments) {
        '| {0} | {1} | {2} | \${3:F2} billion | {4} |' -f $segment.Name,(Format-Percent ($segment.Revenue/$filedTotalRevenue)),(Format-Percent (($segment.Revenue-$segment.Prior)/$segment.Prior)),([decimal]::Round($segment.Income,2,$midpoint)),(Format-Percent ($segment.Income/$segment.Revenue))
    }
    ''
    '| Line | TTM | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
    foreach ($line in $financials.Keys) {
        $formatted = $financials[$line] | ForEach-Object { [decimal]::Round(([decimal]$_ / 1000),2,$midpoint).ToString('F2',$invariant) }
        '| ' + $line + ' | ' + ($formatted -join ' | ') + ' |'
    }
    ''
    '| Outcome | Value | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($outcome in $outcomes) {
        '| {0} | {1} | {2} | {3} | {4} | {5} |' -f $outcome.Name,(Format-PerShare $outcome.Value),(Format-PerShare $outcome.RateLow),(Format-PerShare $outcome.RateHigh),(Format-PerShare $outcome.NoBorrow),(Format-PerShare $outcome.Fade)
    }
)
$tables
if ($WriteFiles) {
    $tables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-figures.md')
}
