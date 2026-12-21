$ErrorActionPreference = 'Stop'
$riskFreeRate = [decimal]0.0498
$marketEquityPremium = [decimal]0.0462
# Judgmental broad-market sensitivities for the report's separate market rate.
# Weights use filed FY2026 sales. Scenario-specific losses carry no extra premium.
$segments = @(
    [pscustomobject]@{Name='Semiconductor Systems'; Latest=26142; Prior=21441; OperatingIncome=9277; MarketSensitivity=[decimal]1.25}
    [pscustomobject]@{Name='Applied Global Services'; Latest=6901; Prior=5742; OperatingIncome=2039; MarketSensitivity=[decimal]0.80}
    [pscustomobject]@{Name='Other businesses and corporate items'; Latest=1403; Prior=1185; OperatingIncome=-229; MarketSensitivity=[decimal]1.00}
)
$reportedRevenue = 34446
$financialLines = @'
Line,FY26,FY25,FY24
Revenue,34446,28368,27176
Operating income,11087,8289,7867
Net income,10088,6998,7177
Depreciation and amortization,571,435,392
Capital expenditures,2672,2260,1190
Core operating working-capital investment,2555,421,-390
Share-based compensation,719,668,577
Research development and engineering expense,4184,3570,3233
Cash paid for acquisitions net,258,29,0
Asset-sale proceeds,6,33,0
Legal settlement expense,253,0,0
Restructuring expense,8,181,0
Goodwill impairment in general and administrative costs,0,41,0
Net equity investment gains below operating income,292,821,20
Tax effects of intra-entity intangible transfers,145,777,24
Cash from operations,8868,7958,8677
Cash from operations less capital expenditures,6196,5698,7487
'@ | ConvertFrom-Csv

function Format-Money([decimal]$value) {
    $format = if ([math]::Abs($value) -lt 5) { '0.00' } else { '0' }
    $places = if ($format -eq '0.00') { 2 } else { 0 }
    '\$' + [math]::Round($value,$places,[MidpointRounding]::AwayFromZero).ToString($format,[cultureinfo]::InvariantCulture)
}

$record = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md') -Encoding UTF8 -Raw
$finalTable = ($record -split '## Final outcome table',2)[1]
$outcomes = [regex]::Matches($finalTable,'(?m)^\| ([A-H]) \| ([^|]+) \| ([\d.]+) \| \$([\d.]+) \|')
if ($outcomes.Count -ne 8) { throw 'Eight final outcome rows expected.' }
$rateSum = [decimal]0
$weightedFair = [decimal]0
foreach ($row in $outcomes) {
    $probability = [decimal]$row.Groups[3].Value
    $shareValue = [decimal]$row.Groups[4].Value
    $rateSum += $probability
    $weightedFair += $probability * $shareValue
    '{0,-24} {1:0%} {2}' -f $row.Groups[2].Value,$probability,(Format-Money $shareValue)
}
if ($rateSum -ne 1) { throw 'Probabilities must sum to one.' }
$marketBeta = [decimal]0
foreach ($segment in $segments) {
    $marketBeta += [decimal]$segment.Latest/$reportedRevenue * $segment.MarketSensitivity
    '{0,-36} share {1:0.0%} growth {2:0.0%} income {3:0.00} margin {4:0.0%}' -f $segment.Name,
        ([decimal]$segment.Latest/$reportedRevenue),([decimal]$segment.Latest/$segment.Prior-1),
        ($segment.OperatingIncome/1000),([decimal]$segment.OperatingIncome/$segment.Latest)
}
$marketRate = $riskFreeRate + $marketBeta * $marketEquityPremium
$marketHalfPoint = [math]::Round(200*$marketRate,0,[MidpointRounding]::AwayFromZero)/200
'Weighted fair value {0}; market rate {1:0.0%}' -f (Format-Money $weightedFair),$marketHalfPoint

$sensitivityBlock = ($record -split '## Sensitivities',2)[1] -split '## Change log',2
$sensitivityRows = [regex]::Matches($sensitivityBlock[0],'(?m)^\| ([A-H]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| ([^|]+) \|')
if ($sensitivityRows.Count -ne 8) { throw 'Eight sensitivity rows expected.' }
foreach ($row in $sensitivityRows) {
    $name = ($outcomes | Where-Object { $_.Groups[1].Value -eq $row.Groups[1].Value }).Groups[2].Value
    $peak = $row.Groups[5].Value.Trim()
    if ($peak.StartsWith('$')) { $peak = Format-Money ([decimal]$peak.Substring(1)) }
    '{0,-24} {1} {2} {3} {4}' -f $name,(Format-Money $row.Groups[2].Value),
        (Format-Money $row.Groups[3].Value),(Format-Money $row.Groups[4].Value),$peak
}

foreach ($line in $financialLines) {
    '{0,-57} {1,8:0.0} {1,8:0.0} {2,8:0.0} {3,8:0.0}' -f $line.Line,
        ([decimal]$line.FY26),([decimal]$line.FY25),([decimal]$line.FY24)
}
