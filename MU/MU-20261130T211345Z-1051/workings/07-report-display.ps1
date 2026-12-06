$ErrorActionPreference = 'Stop'

# Micron FY2026 Form 10-K, Note 20, USD millions.
$consolidatedRevenue = [decimal]133188
$segments = @(
    @{ Name = 'Cloud Memory'; Sales = [decimal]43085; PriorSales = [decimal]13524; EBIT = [decimal]31225 }
    @{ Name = 'Core Data Center'; Sales = [decimal]37592; PriorSales = [decimal]7229; EBIT = [decimal]29539 }
    @{ Name = 'Mobile and Client'; Sales = [decimal]36601; PriorSales = [decimal]11859; EBIT = [decimal]29208 }
    @{ Name = 'Automotive and Embedded'; Sales = [decimal]15886; PriorSales = [decimal]4753; EBIT = [decimal]11217 }
)
$close = [decimal]690.46 # November 30, 2026 regular-session close, QuoteMedia and Public.
$financingDebt = [decimal]5.179
$investedCapital = [decimal]72.1067
$reviewRecord = Join-Path $PSScriptRoot '..\06-review.md'
$invariant = [Globalization.CultureInfo]::InvariantCulture

$knownWeightedTotal = [decimal]0.60 * 80 + [decimal]0.40 * [decimal]12.50
if ($knownWeightedTotal -ne [decimal]53.00) { throw 'Decimal arithmetic control failed.' }

function Show-PerShare([decimal]$Amount) {
    if ([math]::Abs($Amount) -lt 5) { return $Amount.ToString('0.00', $invariant) }
    [math]::Round($Amount, 0, [MidpointRounding]::AwayFromZero).ToString('N0', $invariant)
}

$reviewText = Get-Content -LiteralPath $reviewRecord -Encoding UTF8 -Raw
$finalJson = [regex]::Match($reviewText, '(?s)\x60{3}json\s*(\[.*?\])\s*\x60{3}\s*$')
if (-not $finalJson.Success) { throw 'The final reviewed outcomes array is missing.' }
$outcomes = ConvertFrom-Json -InputObject $finalJson.Groups[1].Value
$weighted = [decimal]0
$probabilities = [decimal]0
$low = [decimal]::MaxValue
$high = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $weighted += $probability * $value
    $probabilities += $probability
    $low = [math]::Min($low, $value)
    $high = [math]::Max($high, $value)
    "$($outcome.name) | $probability | $(Show-PerShare $value)"
}
if ($probabilities -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }
"Weighted $weighted | Display $(Show-PerShare $weighted) | Range $(Show-PerShare $low) to $(Show-PerShare $high)"
"Quote $(Show-PerShare $close) | Within range $($low -le $close -and $close -le $high) | Below weighted value $($close -lt $weighted)"
"Debt share $(($financingDebt / $investedCapital).ToString('0.0%', $invariant))"

foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueShare = ($segment.Sales / $consolidatedRevenue).ToString('0.0%', $invariant)
        RevenueGrowth = ($segment.Sales / $segment.PriorSales - 1).ToString('0.0%', $invariant)
        OperatingIncomeBillions = ($segment.EBIT / 1000).ToString('0.00', $invariant)
        OperatingMargin = ($segment.EBIT / $segment.Sales).ToString('0.0%', $invariant)
    }
}
