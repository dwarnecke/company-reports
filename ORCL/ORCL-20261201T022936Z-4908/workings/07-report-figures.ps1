Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD amounts and source values from the valuation and regular-session quote.
$probabilities = @([decimal]0.30,[decimal]0.35,[decimal]0.20,[decimal]0.10,[decimal]0.05)
$outcomeValues = @([decimal]215.47,[decimal]79.53,[decimal]2.66,[decimal]0.00,[decimal]0.00)
$quoteUsd = [decimal]110.44
$weightedCoupon = [decimal]7.7675
$residualEquityPremium = [decimal]2.25
$fundedDebt = [decimal]134.522
$investedCapital = [decimal]168.241
$segments = @(
    @('Cloud and software',58530,49230,34468),
    @('Hardware',3084,2936,2017),
    @('Services',5743,5233,1533)
)
$revenue = [decimal]67357

function Round-Report([decimal]$value, [int]$places) {
    [math]::Round($value,$places,[MidpointRounding]::AwayFromZero)
}

$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]121/$factor -ne 100) { throw 'Decimal convention check failed.' }

$weighted = [decimal]0
$probabilityTotal = [decimal]0
for ($i = 0; $i -lt $outcomeValues.Count; $i++) {
    $weighted += $probabilities[$i] * $outcomeValues[$i]
    $probabilityTotal += $probabilities[$i]
    $places = if ($outcomeValues[$i] -lt 5) { 2 } else { 0 }
    'Outcome {0}: probability={1:F2}; displayed value={2}' -f ($i+1),$probabilities[$i],(Round-Report $outcomeValues[$i] $places)
}
if ($probabilityTotal -ne 1 -or (Round-Report $weighted 2) -ne [decimal]93.01) { throw 'Outcome reconciliation failed.' }
$requiredReturn = (Round-Report (2*($weightedCoupon+$residualEquityPremium)) 0)/2
$debtSharePercent = Round-Report (100*$fundedDebt/$investedCapital) 1
'Weighted exact={0:F6}; display={1}; quote display={2}; required return={3:F1}%; debt share={4:F1}%' -f $weighted,(Round-Report $weighted 0),(Round-Report $quoteUsd 0),$requiredReturn,$debtSharePercent

foreach ($segment in $segments) {
    $sales = [decimal]$segment[1]
    $prior = [decimal]$segment[2]
    $income = [decimal]$segment[3]
    $shareOfRevenue = Round-Report (100*$sales/$revenue) 1
    $salesGrowth = Round-Report (100*($sales/$prior-1)) 1
    $operatingMargin = Round-Report (100*$income/$sales) 1
    '{0}: revenue share={1:F1}%; growth={2:F1}%; operating contribution in billions={3:F2}; margin={4:F1}%' -f $segment[0],$shareOfRevenue,$salesGrowth,(Round-Report ($income/1000) 2),$operatingMargin
}

# The earlier table reports USD millions with provenance labels.
$researchText = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '..\01-research.md')
$baselineText = ($researchText -split '(?m)^## Baseline\r?$')[1] -split '(?m)^## Segments\r?$'
foreach ($line in ($baselineText[0] -split '\r?\n')) {
    if ($line -notmatch '^\|') { continue }
    $cells = $line.Trim('|').Split('|')
    if ($cells.Count -ne 5 -or $cells[1] -notmatch '^\s*[\d(]') { continue }
    $amounts = foreach ($cell in $cells[1..4]) {
        $clean = $cell.Trim() -replace '\s+[SD]$','' -replace ',',''
        if ($clean.StartsWith('(')) { $clean = '-' + $clean.Trim('(',')') }
        (Round-Report ([decimal]$clean/1000) 2).ToString('0.00')
    }
    '| ' + $cells[0].Trim() + ' | ' + ($amounts -join ' | ') + ' |'
}
