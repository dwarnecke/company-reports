[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$research = Join-Path $PSScriptRoot '..\01-research.md'
$review = Join-Path $PSScriptRoot '..\03-refute.md'
$treasury = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
# Contracted renewals cushion systemic sales exposure. Fixed operating costs offset that cushion.
$operatingMarketSensitivity = [decimal]1.0
# Latest-quarter operating earnings and interest, USD millions, Salesforce October 2026 10-Q.
$quarterOperatingIncome = [decimal]2657
$quarterInterest = [decimal]467

$report = Get-Content -Encoding UTF8 -Raw -LiteralPath $review
$outcomes = @{}
$outcomeSection = $report.Substring($report.LastIndexOf('### Outcome table'))
$outcomeRows = [regex]::Matches($outcomeSection, '(?m)^\| ([A-F]) \| ([^|]+?) \| ([\d.]+) \| \$([\d.]+) \|')
$jsonPattern = '(?s)```json\s*(\[.*?\])\s*```'
$jsonRows = [regex]::Match($outcomeSection,$jsonPattern).Groups[1].Value | ConvertFrom-Json
if ($outcomeRows.Count -ne 6 -or $jsonRows.Count -ne 6) { throw 'Expected the six final outcomes.' }

function FormatShareValue {
    param([decimal]$Value)
    if ([math]::Abs($Value) -lt 5) { return ('\${0:F2}' -f $Value) }
    return ('\${0:F0}' -f [math]::Round($Value,0,[MidpointRounding]::AwayFromZero))
}

$weighted = [decimal]0
$probabilityTotal = [decimal]0
'| Outcome | Probability | Value |'
'|---|---:|---:|'
for ($index = 0; $index -lt $outcomeRows.Count; $index++) {
    $groups = $outcomeRows[$index].Groups
    $outcomeName = $groups[2].Value
    $probability = [decimal]$groups[3].Value
    $value = [decimal]$groups[4].Value
    $check = $jsonRows[$index]
    if ($check.name -ne $outcomeName -or [decimal]$check.probability -ne $probability -or [decimal]$check.fair_value -ne $value) {
        throw "Outcome table and JSON disagree for $outcomeName."
    }
    $outcomes[$groups[1].Value] = $outcomeName
    $weighted += $probability * $value
    $probabilityTotal += $probability
    '| {0} | {1:P0} | {2} |' -f $outcomeName,$probability,(FormatShareValue $value)
}
if ($probabilityTotal -ne 1) { throw 'Probabilities do not sum to one.' }

''
$pretaxFinancialLeverage = $quarterOperatingIncome / ($quarterOperatingIncome - $quarterInterest)
$marketRate = $treasury + $equityRiskPremium * $operatingMarketSensitivity * $pretaxFinancialLeverage
$reportedMarketRate = [math]::Round($marketRate*200,0,[MidpointRounding]::AwayFromZero)/200
'Weighted fair value {0}. Market rate {1:P1}.' -f (FormatShareValue $weighted),$reportedMarketRate
''

$start = $report.LastIndexOf('### Sensitivities')
$length = $report.IndexOf('### Change log',$start) - $start
$sensitivityRows = [regex]::Matches($report.Substring($start,$length), '(?m)^\| ([A-F]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|')
if ($sensitivityRows.Count -ne $outcomeRows.Count) { throw 'Missing sensitivity row.' }
'| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
'|---|---:|---:|---:|---:|'
foreach ($row in $sensitivityRows) {
    $group = $row.Groups
    $perShare = foreach ($column in 2..5) { FormatShareValue ([decimal]$group[$column].Value) }
    '| {0} | {1} | {2} | {3} | {4} |' -f $outcomes[$group[1].Value],$perShare[0],$perShare[1],$perShare[2],$perShare[3]
}
''

$history = Get-Content -Encoding UTF8 -Raw -LiteralPath $research
$first = $history.IndexOf('### Financials')
$last = $history.IndexOf('### Segments',$first)
$financialRows = [regex]::Matches($history.Substring($first,$last-$first),'(?m)^\| ([^|]+?) \| ([\u2212\d,]+) \| ([\u2212\d,]+) \| ([\u2212\d,]+) \| ([\u2212\d,]+) \|')
if ($financialRows.Count -ne 16) { throw 'Missing historical financial rows.' }
'| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
'|---|---:|---:|---:|---:|'
foreach ($row in $financialRows) {
    $group = $row.Groups
    $value = foreach ($column in 2..5) { [decimal]$group[$column].Value.Replace([char]0x2212,'-') / 1000 }
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $group[1].Value,$value[0],$value[1],$value[2],$value[3]
}
