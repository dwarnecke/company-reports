$ErrorActionPreference = 'Stop'
$valuationDate = 'December 19, 2026'
$treasuryYield = .0498
$marketEquityPremium = .0462
$marketRateReportingIncrement = .005
# ADSK five-year equity beta, Stock Analysis, Stock Price Statistics, Dec. 20, 2026.
# https://stockanalysis.com/stocks/adsk/statistics/
$beta = 1.24
$refutePath = Join-Path $PSScriptRoot '..\03-refute.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$rounding = [MidpointRounding]::AwayFromZero

$marketRate = $treasuryYield + $beta * $marketEquityPremium
$publishedMarketRate = [math]::Round($marketRate / $marketRateReportingIncrement, 0, $rounding) * $marketRateReportingIncrement

$refute = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$outcomeSection = [regex]::Match($refute, '(?ms)^## Final outcome table\s*\r?\n(?<table>.*?)(?=^\*\*Weighted fair value)').Groups['table'].Value
$cases = foreach ($row in [regex]::Matches($outcomeSection, '(?m)^\|\s*([A-E])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|')) {
    [pscustomobject]@{Key = $row.Groups[1].Value; Name = $row.Groups[2].Value; Probability = [decimal]$row.Groups[3].Value; Value = [decimal]$row.Groups[4].Value}
}
if ($cases.Count -ne 5 -or ($cases.Probability | Measure-Object -Sum).Sum -ne 1) { throw 'Final outcomes failed validation.' }
$weightedValue = 0D
foreach ($case in $cases) { $weightedValue += $case.Probability * $case.Value }

$research = Get-Content -LiteralPath $researchPath -Raw -Encoding UTF8
$segments = [regex]::Match($research, '(?m)^\| Autodesk, one reportable segment \|[^|]+\|\s*([\d,]+)\s*\|\s*([\d,]+)\s*\|\s*([\d,]+)\s*\|')
if (!$segments.Success) { throw 'Reportable segment inputs unavailable.' }
$currentRevenue = [decimal]($segments.Groups[1].Value -replace ',')
$priorRevenue = [decimal]($segments.Groups[2].Value -replace ',')
$ebit = [decimal]($segments.Groups[3].Value -replace ',')
$financials = [regex]::Match($research, '(?ms)^\| Line \| Trailing 12 months[^\r\n]+\r?\n(?<body>(?:\|[^\r\n]+\r?\n)+)').Groups['body'].Value
if (!$financials) { throw 'Financials table unavailable.' }
$sensitivitySection = [regex]::Match($refute, '(?ms)^## Sensitivities.*?(?=^## Change log)').Value
$sensitivityRows = [regex]::Matches($sensitivitySection, '(?m)^\|\s*([A-E])\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|')
if ($sensitivityRows.Count -ne $cases.Count) { throw 'Sensitivity row count does not match outcomes.' }

function Format-ShareValue([decimal]$value) {
    if ([math]::Abs($value) -lt 5) { return '\$' + $value.ToString('0.00') }
    '\$' + [math]::Round($value, 0, $rounding).ToString('0')
}

$tables = @('# Report valuation tables', '', ('Weighted fair value {0}' -f (Format-ShareValue $weightedValue)), '', '| Outcome | Probability | Value |', '|---|---:|---:|')
foreach ($case in $cases) { $tables += '| {0} | {1:P0} | {2} |' -f $case.Name, $case.Probability, (Format-ShareValue $case.Value) }
$tables += '', '| Segment | Revenue share | Revenue growth | Operating income, USD millions | Operating margin |', '|---|---:|---:|---:|---:|'
$tables += '| Autodesk | 100.0% | {0:P1} | {1:N1} | {2:P1} |' -f ($currentRevenue / $priorRevenue - 1), $ebit, ($ebit / $currentRevenue)
$tables += '', '| Line | Trailing twelve months | FY26 | FY25 | FY24 |'
foreach ($line in ($financials.Trim() -split '\r?\n')) {
    $tables += [regex]::Replace($line,'(?<=\|\s)\d[\d,]*(?=\s(?:\||at ))',{ param($m) ([decimal]($m.Value -replace ',')).ToString('N1') })
}
$tables += '', '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|'
foreach ($row in $sensitivityRows) {
    $case = $cases | Where-Object Key -EQ $row.Groups[1].Value
    $values = foreach ($column in 2..5) { Format-ShareValue ([decimal]$row.Groups[$column].Value) }
    $tables += '| ' + $case.Name + ' | ' + ($values -join ' | ') + ' |'
}
$tables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md')
'Valuation date: {0}' -f $valuationDate
'Company-specific beta estimate: {0:F4}; market rate: {1:P4}; displayed market rate: {2:P1}' -f $beta, $marketRate, $publishedMarketRate
'Weighted value at full precision from the final outcome table: {0:F6}' -f $weightedValue
$tables
