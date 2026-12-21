$ErrorActionPreference = 'Stop'

# Treasury on December 18, Damodaran on December 1 and Schwab Quote Details on December 18.
$treasury = 0.0498D
$marketPremium = 0.0462D
$equityBeta = 1.38D

# MercadoLibre FY25 Form 10-K, Note 8, USD millions.
$segments = @(
    @{ Name='Brazil'; Revenue=15201D; PriorRevenue=11406D; Contribution=2075D }
    @{ Name='Mexico'; Revenue=6475D; PriorRevenue=4664D; Contribution=1171D }
    @{ Name='Argentina'; Revenue=5962D; PriorRevenue=3818D; Contribution=2481D }
    @{ Name='Other Countries'; Revenue=1255D; PriorRevenue=889D; Contribution=176D }
)
$revenue = 28893D
$indirectCosts = -2702D
$reportedEBIT = 3201D
$culture = [Globalization.CultureInfo]::InvariantCulture
$reviewPath = Join-Path $PSScriptRoot '..\03-refute.md'
$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8

function Format-PerShare([decimal]$amount) {
    $digits = if ([math]::Abs($amount) -lt 5D) { 2 } else { 0 }
    '\$' + ([math]::Round($amount,$digits,[MidpointRounding]::AwayFromZero)).ToString("N$digits",$culture)
}

function Read-Amount([string]$amount) {
    [decimal]::Parse($amount.Replace('$',''),$culture)
}

$beforeOutcome = ($review -split '(?m)^## Outcome table\s*$',2)
if ($beforeOutcome.Count -ne 2) { throw 'Missing final outcome table.' }
$outcomes = @([regex]::Matches($beforeOutcome[1], '(?m)^\| [A-Z] \| (?<name>[^|]+) \| (?<probability>[0-9.]+) \| (?<value>\$[0-9,.]+) \|\s*$') | ForEach-Object {
    [pscustomobject]@{
        Name=$_.Groups['name'].Value.Trim()
        Probability=[decimal]::Parse($_.Groups['probability'].Value,$culture)
        Value=(Read-Amount $_.Groups['value'].Value)
    }
})
if ($outcomes.Count -ne 8) { throw 'Wrong outcome count.' }
$weight = 0D
$fairValue = 0D
foreach ($outcome in $outcomes) {
    $weight += $outcome.Probability
    $fairValue += $outcome.Probability*$outcome.Value
}
if ($weight -ne 1D) { throw "Weights sum to $weight." }

$marketRate = $treasury+$equityBeta*$marketPremium
$displayMarketRate = [math]::Round($marketRate*200D,0,[MidpointRounding]::AwayFromZero)/2D
'Market rate {0:0.0}%; weighted fair value {1}; exact weighted calculation {2:0.00000}' -f $displayMarketRate,(Format-PerShare $fairValue),$fairValue

$reportTables = @(
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    foreach ($outcome in $outcomes) {
        '| {0} | {1:0.00} | {2} |' -f $outcome.Name,$outcome.Probability,(Format-PerShare $outcome.Value)
    }
    ''
    '| Segment | Revenue share | Revenue growth | Direct contribution | Contribution margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($segment in $segments) {
        '| {0} | {1:0.0%} | {2:0.0%} | {3} | {4:0.0%} |' -f $segment.Name,($segment.Revenue/$revenue),($segment.Revenue/$segment.PriorRevenue-1D),$segment.Contribution.ToString('N1',$culture),($segment.Contribution/$segment.Revenue)
    }
    '| Unallocated costs | — | — | {0} | — |' -f $indirectCosts.ToString('N1',$culture)
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    $sensitivitySection = ($beforeOutcome[0] -split '(?m)^## Sensitivities\s*$',2)[1] -split '(?m)^## Change log\s*$',2
    $sensitivityRows = [regex]::Matches($sensitivitySection[0], '(?m)^\| [A-Z] \| (?<down>\$[0-9,.]+) \| (?<up>\$[0-9,.]+) \| (?<borrow>\$[0-9,.]+) \| (?<peak>\$[0-9,.]+) \|\s*$')
    if ($sensitivityRows.Count -ne $outcomes.Count) { throw 'Wrong sensitivity count.' }
    for ($index=0; $index -lt $outcomes.Count; $index++) {
        $cells = @('down','up','borrow','peak') | ForEach-Object { Format-PerShare (Read-Amount $sensitivityRows[$index].Groups[$_].Value) }
        '| {0} | {1} |' -f $outcomes[$index].Name,($cells -join ' | ')
    }
)
if (($segments.Contribution | Measure-Object -Sum).Sum+$indirectCosts -ne $reportedEBIT) { throw 'Segment profits do not reconcile.' }
$reportTables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$reportTables
