$ErrorActionPreference = 'Stop'
$riskFree = [decimal]0.0498
$usEquityPremium = [decimal]0.0462
$crwdFiveYearMonthlyBeta = [decimal]1.17
$fiscal2026Revenue = [decimal]4812.0
$fiscal2025Revenue = [decimal]3953.6
$fiscal2026OperatingIncome = [decimal]-293.3
$originalShares = [decimal]1063.883621
$notesDue = [decimal]0.750000
$investedCapital = [decimal]1.706697
$refutePath = Join-Path $PSScriptRoot '..\03-refute.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'

function Format-ReportDollars([decimal]$value) {
    $places = if ([math]::Abs($value) -lt 5) { 2 } else { 0 }
    $rounded = [math]::Round($value, $places, [MidpointRounding]::AwayFromZero)
    '\$' + $rounded.ToString("F$places", [cultureinfo]::InvariantCulture)
}

$refute = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$research = Get-Content -LiteralPath $researchPath -Raw -Encoding UTF8
$outcomeLines = $refute.Substring($refute.LastIndexOf('| ID | Name | Probability | Per-share value |'))
$outcomes = foreach ($row in [regex]::Matches($outcomeLines, '(?m)^\| ([A-F]) \| ([^|]+?) \| (0\.\d+) \| \$([\d.]+) \|')) {
    [pscustomobject]@{ Code=$row.Groups[1].Value; Name=$row.Groups[2].Value
        Probability=[decimal]$row.Groups[3].Value; Price=[decimal]$row.Groups[4].Value }
}
if (@($outcomes).Count -ne 6) { throw 'The final outcome table must contain six values.' }
$weight = [decimal]0; $weightedValue = [decimal]0
$tables = [System.Collections.Generic.List[string]]::new()
$tables.Add('| Outcome | Probability | Value |')
$tables.Add('|---|---:|---:|')
foreach ($outcome in $outcomes) {
    $weight += $outcome.Probability
    $weightedValue += $outcome.Probability*$outcome.Price
    $tables.Add(('| {0} | {1:F1}% | {2} |' -f $outcome.Name, (100*$outcome.Probability), (Format-ReportDollars $outcome.Price)))
}
if ($weight -ne 1) { throw "Invalid probability total $weight" }

$tables.Add('')
$tables.Add('| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |')
$tables.Add('|---|---:|---:|---:|---:|')
$sensitivityText = ([regex]::Match($refute, '(?s)## Sensitivities\s*(.*?)## Change log')).Groups[1].Value
$sensitivityRows = [regex]::Matches($sensitivityText, '(?m)^\| ([A-F]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|')
if ($sensitivityRows.Count -ne $outcomes.Count) { throw 'A final sensitivity row is missing.' }
foreach ($row in $sensitivityRows) {
    $name = ($outcomes | Where-Object Code -eq $row.Groups[1].Value).Name
    $formatted = 2..5 | ForEach-Object { Format-ReportDollars ([decimal]$row.Groups[$_].Value) }
    $tables.Add('| ' + $name + ' | ' + ($formatted -join ' | ') + ' |')
}

$tables.Add('')
$financeText = ([regex]::Match($research, '(?s)### Financials\s*(\|.*?\|)\s*\r?\n\s*TTM is')).Groups[1].Value
if ($financeText -notmatch 'Operating cash flow') { throw 'The historical financial table is missing.' }
foreach ($line in ($financeText -split '\r?\n')) { $tables.Add($line) }
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8

$marketRate = $riskFree+$crwdFiveYearMonthlyBeta*$usEquityPremium
$displayMarketRate = [math]::Round($marketRate*200,0,[MidpointRounding]::AwayFromZero)/2
'Weighted fair value {0}, report {1}' -f $weightedValue,(Format-ReportDollars $weightedValue)
'Market rate {0:P5}, report {1:F1}%' -f $marketRate,$displayMarketRate
'Revenue growth {0:P1}, operating margin {1:P1}, opening shares {2:F1}m, debt share {3:P1}' -f
    ($fiscal2026Revenue/$fiscal2025Revenue-1),($fiscal2026OperatingIncome/$fiscal2026Revenue),$originalShares,($notesDue/$investedCapital)
$tables
