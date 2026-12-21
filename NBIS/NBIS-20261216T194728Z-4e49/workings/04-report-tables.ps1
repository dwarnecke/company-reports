$ErrorActionPreference = 'Stop'
$SegmentInputs = @(
    @{ Name='Nebius AI Cloud'; FY2025=[decimal]480.3; FY2024=[decimal]68.3; Description='GPU clusters, reserved and on-demand compute, managed inference and partner deployments.' }
    @{ Name='Avride'; FY2025=[decimal]1.3; FY2024=[decimal]0.3; Description='Autonomous delivery and rides through operating and platform partnerships.' }
    @{ Name='TripleTen'; FY2025=[decimal]54.1; FY2024=[decimal]28.8; Description='Technology career programs funded by tuition and enterprise training fees.' }
)
$ConsolidatedRevenue = [decimal]529.8
$Close = [decimal]93.40 # MarketWatch and Finviz, December 16, 2026 completed regular session
$culture = [cultureinfo]::InvariantCulture
$risk = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$outcomes = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes-checked.json') -Raw | ConvertFrom-Json

function Format-Price([decimal]$Amount) {
    if ($Amount -eq 0) { return '\$0' }
    if ([math]::Abs($Amount) -lt 5) { return '\$' + [decimal]::Round($Amount,2,'AwayFromZero').ToString('0.00',$culture) }
    return '\$' + [decimal]::Round($Amount,0,'AwayFromZero').ToString('0',$culture)
}

if ([decimal]1.1 * [decimal]1.1 -ne [decimal]1.21) { throw 'Decimal arithmetic check failed' }
[decimal]$weighted = 0
[decimal]$totalProbability = 0
$valuation = @('| Outcome | Probability | Value |','|---|---:|---:|')
$sensitivities = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |','|---|---:|---:|---:|---:|')
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $outcome = $outcomes[$i]
    [decimal]$probability = $outcome.probability
    [decimal]$value = $outcome.fair_value
    $totalProbability += $probability
    $weighted += $probability * $value
    if ([decimal]::Round([decimal]$risk[$i].Value,2) -ne $value) { throw "Mismatched sensitivity row for $($outcome.name)" }
    $valuation += '| {0} | {1:P0} | {2} |' -f $outcome.name,$probability,(Format-Price $value)
    $sensitivities += '| {0} | {1} | {2} | {3} | {4} |' -f $outcome.name,(Format-Price $risk[$i].Down),(Format-Price $risk[$i].Up),(Format-Price $risk[$i].NoBorrow),(Format-Price $risk[$i].Frozen)
}
if ($totalProbability -ne 1 -or [decimal]::Round($weighted,2) -ne [decimal]50.87) { throw 'Outcome total differs from the review' }
$segments = @('| Segment | Description | Revenue share | Growth | Operating income | Margin |','|---|---|---:|---:|---:|---:|')
foreach ($entry in $SegmentInputs) {
    $share = ($entry.FY2025/$ConsolidatedRevenue).ToString('0.0%',$culture)
    $growth = ($entry.FY2025/$entry.FY2024-1).ToString('0.0%',$culture)
    $segments += '| {0} | {1} | {2} | {3} | Undisclosed | Undisclosed |' -f $entry.Name,$entry.Description,$share,$growth
}
$segments += '| Unallocated costs and segment reconciliation | | | | -\$546.8 million | |'
$rows = @('Weighted fair value ' + (Format-Price $weighted), 'Regular-session close ' + (Format-Price $Close), '') + $valuation + @('') + $segments + @('') + $sensitivities
$rows | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '04-report-tables.md')
$rows
