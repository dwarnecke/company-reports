$ErrorActionPreference = 'Stop'
$refutationPath = Join-Path $PSScriptRoot '..\03-refute.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$treasuryYield = [decimal]0.0498
$impliedMarketPremium = [decimal]0.0462
$matadorEquityBeta = [decimal]0.98  # Stock Analysis, MTDR Statistics, Stock Price Statistics, five-year beta.
$rateIncrement = [decimal]0.005
$annualRevenue = [decimal]3696277
$segmentInputs = @(
    @{Name='Exploration and production'; Revenue=3366164; Prior=3177807; Income=1064900},
    @{Name='Midstream'; Revenue=715245; Prior=639611; Income=278300},
    @{Name='Unallocated corporate costs'; Revenue=0; Prior=0; Income=-116600},
    @{Name='Consolidations and eliminations'; Revenue=-385132; Prior=-312437; Income=0}
)
$financialRows = Get-Content -Encoding UTF8 -LiteralPath $researchPath
$refutationRows = Get-Content -Encoding UTF8 -LiteralPath $refutationPath
$outcomes = foreach ($line in $refutationRows) {
    if ($line -match '^\| (?<id>[A-Z]) \| (?<name>[^|]+?) \| (?<prob>0\.\d+) \| \$(?<value>[\d.]+) \|$') {
        [pscustomobject]@{Id=$Matches.id; Name=$Matches.name; Probability=[decimal]$Matches.prob; Value=[decimal]$Matches.value}
    }
}
$sensitivities = foreach ($line in $refutationRows) {
    if ($line -match '^\| (?<id>[A-Z]) \| \$(?<low>[\d.]+) \| \$(?<high>[\d.]+) \| \$(?<debt>[\d.]+) \| \$(?<peak>[\d.]+) \|$') {
        [pscustomobject]@{Id=$Matches.id; Low=[decimal]$Matches.low; High=[decimal]$Matches.high; Debt=[decimal]$Matches.debt; Peak=[decimal]$Matches.peak}
    }
}
if ($outcomes.Count -ne 7 -or $sensitivities.Count -ne 7) { throw 'Outcome and sensitivity row counts must both be seven.' }
function Format-ReportValue([decimal]$value) {
    $digits = if ([Math]::Abs($value) -lt 5) { 2 } else { 0 }
    '\$' + [Math]::Round($value,$digits,[MidpointRounding]::AwayFromZero).ToString("N$digits",[cultureinfo]'en-US')
}
$weight = [decimal]0
$weightedValue = [decimal]0
$printed = [System.Collections.Generic.List[string]]::new()
foreach ($row in $outcomes) {
    $weight += $row.Probability
    $weightedValue += $row.Probability * $row.Value
    $printed.Add(('| {0} | {1:0.00} | {2} |' -f $row.Name,$row.Probability,(Format-ReportValue $row.Value)))
}
if ($weight -ne 1) { throw "Total probability is $weight." }
$marketRate = $treasuryYield + $matadorEquityBeta * $impliedMarketPremium
$marketRateDisplay = [Math]::Round($marketRate / $rateIncrement,0,[MidpointRounding]::AwayFromZero) * $rateIncrement
$printed.Add('')
$printed.Add(('Weighted exact {0:0.0000}; weighted display {1}; market rate raw {2:P4}; market rate display {3:P1}' -f $weightedValue,(Format-ReportValue $weightedValue),$marketRate,$marketRateDisplay))
$printed.Add('')
$printed.Add('| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |')
$printed.Add('|---|---:|---:|---:|---:|')
foreach ($row in $outcomes) {
    $s = $sensitivities | Where-Object Id -eq $row.Id
    $printed.Add(('| {0} | {1} | {2} | {3} | {4} |' -f $row.Name,(Format-ReportValue $s.Low),(Format-ReportValue $s.High),(Format-ReportValue $s.Debt),(Format-ReportValue $s.Peak)))
}
$printed.Add('')
foreach ($segment in $segmentInputs) {
    $growth = if ($segment.Prior) { '{0:P1}' -f ($segment.Revenue / $segment.Prior - 1) } else { 'Not applicable' }
    $margin = if ($segment.Revenue -gt 0) { '{0:P1}' -f ($segment.Income / $segment.Revenue) } else { 'Not applicable' }
    $printed.Add(('| {0} | {1:P1} | {2} | {3:N1} | {4} |' -f $segment.Name,($segment.Revenue / $annualRevenue),$growth,($segment.Income / 1000),$margin))
}
$printed.Add('')
$financialStart = [array]::IndexOf($financialRows, '### Financials')
$financialEnd = [array]::IndexOf($financialRows, '### Segments')
foreach ($line in $financialRows[$financialStart..$financialEnd]) {
    if ($line.StartsWith('|')) { $printed.Add($line) }
}
$printed | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md')
$printed

