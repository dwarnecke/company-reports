$ErrorActionPreference = 'Stop'
$reportRoot = Split-Path $PSScriptRoot
$research = Get-Content -LiteralPath (Join-Path $reportRoot '01-research.md') -Encoding UTF8 -Raw
$review = Get-Content -LiteralPath (Join-Path $reportRoot '03-refute.md') -Encoding UTF8 -Raw
$industry = @(
    [pscustomobject]@{Name='Production & Precision Agriculture'; Current=16101; Prior=17753; Profit=1778; MarketSensitivity=1.05},
    [pscustomobject]@{Name='Small Agriculture & Turf'; Current=11964; Prior=10432; Profit=1771; MarketSensitivity=1.15},
    [pscustomobject]@{Name='Construction & Forestry'; Current=14115; Prior=11642; Profit=1473; MarketSensitivity=1.25},
    [pscustomobject]@{Name='Financial Services'; Current=6028; Prior=6289; Profit=1129; MarketSensitivity=.80}
)
$corporate = [pscustomobject]@{Name='Unallocated costs and eliminations'; Current=-504; Prior=-432; Profit=-241}
$reportedSales = 47704
# Market sensitivities are analyst judgments about broad equity exposure. The lending
# exposure reflects collateral and funding as well as the effect of leverage on its earnings.
$treasuryParYield = [decimal]'0.0498'
$broadEquityRiskPremium = [decimal]'0.0462'

$weightedSensitivity = ($industry | ForEach-Object { $_.Profit*$_.MarketSensitivity } | Measure-Object -Sum).Sum / ($industry | Measure-Object Profit -Sum).Sum
$marketRate = [math]::Round(($treasuryParYield+$broadEquityRiskPremium*$weightedSensitivity)*200)/200

$culture = [Globalization.CultureInfo]::InvariantCulture
function Dollars([decimal]$value) {
    $places = if ([math]::Abs($value) -lt 5) { 2 } else { 0 }
    '\$'+$value.ToString("F$places",$culture)
}

$start = $review.LastIndexOf('## Outcome table')
$stop = $review.IndexOf('```json',$start)
$outcomes = @(foreach ($match in [regex]::Matches($review.Substring($start,$stop-$start),'(?m)^\| ([A-F]) \| ([^|]+?) \| (\d\.\d\d) \| (\d+\.\d\d) \|')) {
    [pscustomobject]@{ID=$match.Groups[1].Value; Name=$match.Groups[2].Value; Probability=[decimal]$match.Groups[3].Value; Value=[decimal]$match.Groups[4].Value}
})
if ($outcomes.Count -ne 6) { throw 'Expected six outcomes in the final review table.' }
$probabilityTotal = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $fairValue += $outcome.Probability*$outcome.Value
}
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities do not sum to one.' }

$validated = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit-annual.csv')
$sensitivity = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$summary = @('| Outcome | Probability | Value | Year-ten revenue in billions |','|---|---:|---:|---:|')
foreach ($outcome in $outcomes) {
    $values = $validated | Where-Object Name -eq $outcome.Name
    if ([decimal]$values.Rebuilt -ne $outcome.Value -or [decimal]$values.Probability -ne $outcome.Probability) { throw "Final inputs disagree for $($outcome.Name)." }
    $yearTen = $annual | Where-Object {$_.ID -eq $outcome.ID -and $_.Period -eq '10'}
    $yearTenText = if ($yearTen) { '\$'+([decimal]$yearTen.Revenue).ToString('F2',$culture) } else { 'Recovery' }
    $summary += "| $($outcome.Name) | $($outcome.Probability.ToString('P0',$culture).Replace(' %','%')) | $(Dollars $outcome.Value) | $yearTenText |"
    $sensitivity += "| $($outcome.Name) | $(Dollars ([decimal]$values.LowRate)) | $(Dollars ([decimal]$values.HighRate)) | $(Dollars ([decimal]$values.NoBorrow)) | $(Dollars ([decimal]$values.HeldPeak)) |"
}

$segments = @('| Segment | Revenue share | Revenue growth | Operating income (USD billions) | Operating margin |','|---|---:|---:|---:|---:|')
foreach ($segment in ($industry+@($corporate))) {
    $share = ($segment.Current/$reportedSales).ToString('P1',$culture).Replace(' %','%')
    $growth = ($segment.Current/$segment.Prior-1).ToString('P1',$culture).Replace(' %','%')
    $margin = if ($segment.Current -gt 0) { ($segment.Profit/$segment.Current).ToString('P1',$culture).Replace(' %','%') } else { '—' }
    $profit = ($segment.Profit/1000).ToString('F2',$culture)
    $segments += "| $($segment.Name) | $share | $growth | $profit | $margin |"
}

$output = @("Weighted fair value $(Dollars $fairValue)","Market rate $($marketRate.ToString('P1',$culture).Replace(' %','%'))",'')+$summary+@('')+$segments+@('')+$sensitivity
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$output

