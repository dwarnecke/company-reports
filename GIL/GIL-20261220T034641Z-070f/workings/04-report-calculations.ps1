$ErrorActionPreference='Stop'
# Sources and inputs used for the report's presentation and market rate.
$refute = Join-Path $PSScriptRoot '..\03-refute.md'
$research = Join-Path $PSScriptRoot '..\01-research.md'
$treasuryYield = 0.0498d
$marketPremium = 0.0462d
$gildanFiveYearEquityBeta = 1.25d
$halfPercentagePoint = 0.005d
$buybacks = @(
    @{FiscalYear=2024; Amount=761.5d; Shares=17.735d}
    @{FiscalYear=2025; Amount=185.9d; Shares=3.750d}
)
$files = Get-Content -LiteralPath $refute -Encoding UTF8
$researched = Get-Content -LiteralPath $research -Encoding UTF8

function Get-TableRows($lines,[string]$heading,[string]$rowPattern) {
    $index = [Array]::IndexOf($lines,$heading)
    if ($index -lt 0) {throw "Missing heading $heading"}
    $readingRows = $false
    for ($j=$index+1; $j -lt $lines.Count; $j++) {
        $row = $lines[$j]
        if ($row -like '#*') {break}
        if ($row -match $rowPattern) {
            $readingRows = $true
            ,@($row.Trim('|').Split('|') | ForEach-Object {$_.Trim()})
        } elseif ($readingRows) {break}
    }
}
function Get-DisplayValue([decimal]$value) {
    $places = if ([math]::Abs($value) -lt 5d) {2} else {0}
    $rounded = [math]::Round($value,$places,[MidpointRounding]::AwayFromZero)
    '\$'+$rounded.ToString('N'+$places,[Globalization.CultureInfo]::InvariantCulture)
}

$outcomes = [ordered]@{}
$probability = 0d
$fairValue = 0d
$rate = $treasuryYield + $gildanFiveYearEquityBeta*$marketPremium
$marketRate = [math]::Round($rate/$halfPercentagePoint,0,[MidpointRounding]::AwayFromZero)*$halfPercentagePoint
foreach ($row in Get-TableRows $files '## Outcome table' '^\| [A-J] \|') {
    $p = [decimal]$row[2]
    $v = [decimal]($row[3].TrimStart('$'))
    $probability += $p
    $fairValue += $p*$v
    $outcomes.Add($row[0], $row[1])
    '| {0} | {1:P0} | {2} |' -f $row[1],$p,(Get-DisplayValue $v)
}
if ($probability -ne 1d -or $outcomes.Count -ne 10) {throw 'Final outcome table is incomplete.'}
'Weighted fair value (full calculation): {0:0.0000}' -f $fairValue
'Weighted fair value (report): {0}' -f (Get-DisplayValue $fairValue)
'Market-required return (report): {0:P1}' -f $marketRate
foreach ($buyback in $buybacks) {
    $average = $buyback.Amount/$buyback.Shares
    '{0} average repurchase outlay {1:0.00}; greater than today fair value: {2}' -f $buyback.FiscalYear,$average,($average -gt $fairValue)
}
''
'| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |'
'|---|---:|---:|---:|---:|'
foreach ($row in Get-TableRows $files '## Sensitivities' '^\| [A-J] \|') {
    $values = $row[1..4] | ForEach-Object {Get-DisplayValue ([decimal]($_.TrimStart('$')))}
    '| {0} | {1} | {2} | {3} | {4} |' -f $outcomes[$row[0]],$values[0],$values[1],$values[2],$values[3]
}
''
'| Outcome | Year-ten sales in billions of U.S. dollars |'
'|---|---:|'
$termHeader = $files | Select-String '^\| ID \| P5 / P10 sales' | Select-Object -First 1
if (-not $termHeader) {throw 'Latest terminal schedule is absent.'}
for ($i=$termHeader.LineNumber+1; $files[$i] -match '^\| [A-HJ] \|'; $i++) {
    $row = $files[$i].Trim('|').Split('|')
    $values = $row[1].Split('/')
    $yearTen = [decimal]$values[1]/1000d
    '| {0} | {1}{2:N2} |' -f $outcomes[$row[0].Trim()],'\$',$yearTen
}
''
$financialHeader = $researched | Select-String '^\| Line \| TTM' | Select-Object -First 1
if (-not $financialHeader) {throw 'Historical financials table is absent.'}
'| Line | Trailing twelve months | Fiscal 2025 | Fiscal 2024 | Fiscal 2023 |'
'|---|---:|---:|---:|---:|'
for ($i=$financialHeader.LineNumber+1; $researched[$i] -match '^\|'; $i++) {
    $researched[$i]
}
