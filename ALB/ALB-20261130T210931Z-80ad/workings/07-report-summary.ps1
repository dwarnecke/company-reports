# USD per share. The market-rate judgment was set before the quote lookup.
$ErrorActionPreference = 'Stop'
[decimal]$requiredRecurringCashYield = 0.08
[decimal]$matureNominalGrowth = 0.025
[decimal]$regularSessionClose = 82.43
[decimal]$annualRevenue = 5142.733
$segments = @(
    @{ Name='Energy Storage'; Latest=[decimal]2710.035; Prior=[decimal]3015.121; OperatingIncome=[decimal]-65.941 },
    @{ Name='Specialties'; Latest=[decimal]1366.435; Prior=[decimal]1325.983; OperatingIncome=[decimal]215.767 },
    @{ Name='Ketjen'; Latest=[decimal]1066.263; Prior=[decimal]1036.422; OperatingIncome=[decimal]77.665 }
)
$parent = Split-Path -Parent $PSScriptRoot
$reviewPath = Join-Path $parent '06-review.md'

function Value-InDollars([decimal]$amount) {
    $places = 0
    if ([math]::Abs($amount) -lt [decimal]5) { $places = 2 }
    [decimal]::Round($amount,$places,[MidpointRounding]::AwayFromZero)
}

if ((Value-InDollars 95.7569) -ne 96 -or (Value-InDollars 2.135) -ne [decimal]2.14) {
    throw 'Display rounding check failed'
}

# Parse the numeric text as decimals before weighting, retaining the reviewed cents.
$reviewedMarkdown = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$reviewedJson = [regex]::Match($reviewedMarkdown,'(?s)```json\s*(\[.*?\])\s*```').Groups[1].Value
$numberedRows = [regex]::Matches($reviewedJson,'"name"\s*:\s*"(?<name>[^"]+)"\s*,\s*"probability"\s*:\s*(?<p>[0-9.]+)\s*,\s*"fair_value"\s*:\s*(?<v>[0-9.]+)')
if ($numberedRows.Count -ne 7) { throw 'Expected seven reviewed outcomes' }
$culture = [System.Globalization.CultureInfo]::InvariantCulture
[decimal]$weighted = 0
[decimal]$probabilities = 0
foreach ($row in $numberedRows) {
    $probability = [decimal]::Parse($row.Groups['p'].Value,$culture)
    $amount = [decimal]::Parse($row.Groups['v'].Value,$culture)
    $probabilities += $probability
    $weighted += $probability*$amount
    [pscustomobject]@{ Outcome=$row.Groups['name'].Value; Probability=$probability; DisplayValue=Value-InDollars $amount }
}
if ($probabilities -ne 1 -or $weighted -ne [decimal]95.7569) { throw 'Reviewed outcome weighting did not reconcile' }
"Weighted fair value $weighted, displayed $(Value-InDollars $weighted)"
"Market-rate judgment $($requiredRecurringCashYield+$matureNominalGrowth)"
"November 30 regular-session close displayed $(Value-InDollars $regularSessionClose) USD"

foreach ($segment in $segments) {
    '{0}: revenue share {1:P1}, revenue growth {2:P1}, operating margin {3:P1}' -f $segment.Name,
        ($segment.Latest/$annualRevenue),($segment.Latest/$segment.Prior-1),($segment.OperatingIncome/$segment.Latest)
}
