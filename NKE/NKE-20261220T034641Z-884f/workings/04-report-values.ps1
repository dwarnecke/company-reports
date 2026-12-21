$ErrorActionPreference = 'Stop'

# Inputs from the valuation, FY2026 Form 10-K and November balance sheet.
$treasuryYield = [decimal]0.0498
$marketPremium = [decimal]0.0462
$assetBeta = [decimal]1.0 # Judgment from cyclical demand and flexible contracted production.
$statutoryTax = [decimal]0.21
$bookDebt = [decimal]6863
$bookEquity = [decimal]15557
$excessCash = [decimal]4478.412
$totalRevenue = [decimal]46398
$segments = @(
    @{ Name='North America'; Revenue=20511; Prior=19572; OperatingIncome=5362 }
    @{ Name='Europe, Middle East & Africa'; Revenue=12572; Prior=12257; OperatingIncome=2418 }
    @{ Name='Greater China'; Revenue=5847; Prior=6586; OperatingIncome=1222 }
    @{ Name='Asia Pacific & Latin America'; Revenue=6243; Prior=6251; OperatingIncome=1380 }
    @{ Name='Global Brand Divisions'; Revenue=49; Prior=48; OperatingIncome=-4607; CostCenter=$true }
    @{ Name='Converse'; Revenue=1174; Prior=1692; OperatingIncome=17 }
    @{ Name='Corporate'; Revenue=2; Prior=-97; OperatingIncome=-1995; CostCenter=$true }
)
$sourceFile = Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md'
$analysis = Get-Content -Raw -Encoding UTF8 -LiteralPath $sourceFile

function Round-ReportNumber([decimal]$number, [int]$places) {
    [math]::Round($number,$places,[MidpointRounding]::AwayFromZero)
}

function Show-Price([decimal]$amount) {
    $places = 0
    if([math]::Abs($amount) -lt 5) { $places = 2 }
    '\$' + (Round-ReportNumber $amount $places).ToString("F$places",[cultureinfo]::InvariantCulture)
}

function Show-Rate([decimal]$ratio) {
    (Round-ReportNumber (100*$ratio) 1).ToString('F1',[cultureinfo]::InvariantCulture)+'%'
}

$outcomeBlock = [regex]::Match($analysis,'(?ms)^\| ID \| Name \| Probability \| Per-share value \|\s*\r?\n.*?(?=^\s*```json)')
if(-not $outcomeBlock.Success) { throw 'Final outcome table missing.' }
$outcomes = [regex]::Matches($outcomeBlock.Value,'(?m)^\| [A-E] \| (?<name>[^|]+?) \| (?<probability>[0-9.]+) \| \$(?<value>[0-9.]+) \|')
if($outcomes.Count -ne 5) { throw 'Expected five priced outcomes.' }

$weight = [decimal]0
$weighted = [decimal]0
foreach($outcome in $outcomes) {
    $probability = [decimal]$outcome.Groups['probability'].Value
    $value = [decimal]$outcome.Groups['value'].Value
    $weight += $probability
    $weighted += $probability*$value
    "| $($outcome.Groups['name'].Value) | $(Show-Rate $probability) | $(Show-Price $value) |"
}
if($weight -ne 1) { throw 'Probability sum differs from one.' }
if((Round-ReportNumber $weighted 2) -ne [decimal]23.15) { throw 'Weighted value differs from analysis.' }

$debtNetOfExcess = $bookDebt-$excessCash
$equityBeta = $assetBeta*(1+(1-$statutoryTax)*$debtNetOfExcess/$bookEquity)
$requiredEquityRate = $treasuryYield+$marketPremium*$equityBeta
$marketRate = (Round-ReportNumber (200*$requiredEquityRate) 0)/200
"Weighted report value $(Show-Price $weighted)"
"Market rate $(Show-Rate $marketRate)"

foreach($segment in $segments) {
    $share = Show-Rate ([decimal]$segment.Revenue/$totalRevenue)
    $growth = 'Not meaningful'
    if($segment.Prior -gt 0) { $growth = Show-Rate ([decimal]$segment.Revenue/$segment.Prior-1) }
    $margin = 'Not meaningful'
    if(-not $segment.CostCenter) { $margin = Show-Rate ([decimal]$segment.OperatingIncome/$segment.Revenue) }
    "| $($segment.Name) | $share | $growth | $($segment.OperatingIncome.ToString('N1',[cultureinfo]::InvariantCulture)) | $margin |"
}

$sensitivityBlock = [regex]::Match($analysis,'(?ms)^\| ID \| Base minus 100 bp .*?(?=^## Change log)')
if(-not $sensitivityBlock.Success) { throw 'Sensitivity table missing.' }
$sensitivityRows = [regex]::Matches($sensitivityBlock.Value,'(?m)^\| [A-E] \| \$(?<lower>[0-9.]+) \| \$(?<higher>[0-9.]+) \| \$(?<borrow>[0-9.]+) \| \$(?<peak>[0-9.]+) \|')
if($sensitivityRows.Count -ne $outcomes.Count) { throw 'Sensitivity count differs from outcome count.' }
for($index=0; $index -lt $outcomes.Count; $index++) {
    $name = $outcomes[$index].Groups['name'].Value
    $row = $sensitivityRows[$index]
    $cells = @('lower','higher','borrow','peak') | ForEach-Object { Show-Price ([decimal]$row.Groups[$_].Value) }
    "| $name | $($cells -join ' | ') |"
}
