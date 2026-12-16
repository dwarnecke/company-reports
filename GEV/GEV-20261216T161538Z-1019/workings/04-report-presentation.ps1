$ErrorActionPreference = 'Stop'
$outcomes = ConvertFrom-Json -InputObject (Get-Content "$PSScriptRoot/03-refute-outcomes.json" -Raw)
$sensitivity = Import-Csv "$PSScriptRoot/03-refute-values.csv"
$forecast = Import-Csv "$PSScriptRoot/03-refute-periods.csv"
$segmentNames = @('Power','Wind','Electrification')
$segmentRevenue = [decimal[]]@(19767,9110,9642)
$priorSegmentRevenue = [decimal[]]@(18127,9701,7550)
$segmentIncome = [decimal[]]@(2435,-826,1338)
$totalSegmentRevenue = $segmentRevenue[0]+$segmentRevenue[1]+$segmentRevenue[2]
$close = [decimal]706.16

function Round-ShareValue([decimal]$amount) {
    $digits = 0
    if ($amount -lt 5) { $digits = 2 }
    return [decimal]::Round($amount,$digits,[MidpointRounding]::AwayFromZero).ToString("N$digits")
}

if (([decimal]0.6*80+[decimal]0.4*12.5) -ne 53) { throw 'Known calculation failed.' }
$weightedValue = [decimal]0
$probabilities = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += [decimal]$outcome.fair_value*[decimal]$outcome.probability
    $probabilities += [decimal]$outcome.probability
}
if ($probabilities -ne 1 -or $weightedValue -ne [decimal]256.7827) { throw 'Published conclusion failed the arithmetic check.' }
'Weighted: {0}; shown: {1}; close shown: {2}' -f $weightedValue,(Round-ShareValue $weightedValue),(Round-ShareValue $close)

for ($index=0;$index -lt $segmentNames.Count;$index++) {
    '| {0} | {1:P1} | {2:P1} | {3:N2} | {4:P1} |' -f $segmentNames[$index],($segmentRevenue[$index]/$totalSegmentRevenue),($segmentRevenue[$index]/$priorSegmentRevenue[$index]-1),([decimal]::Round($segmentIncome[$index]/1000,2,[MidpointRounding]::AwayFromZero)),($segmentIncome[$index]/$segmentRevenue[$index])
}

for ($index=0;$index -lt $outcomes.Count;$index++) {
    $outcome=$outcomes[$index]
    $row=$sensitivity[$index]
    if ($row.Name -ne $outcome.name -or [decimal]$row.FairValue -ne [decimal]$outcome.fair_value) { throw 'Mismatch with valuation schedule.' }
    $yearTen=$forecast | Where-Object { $_.ID -eq $row.ID -and $_.P -eq '10' }
    '| {0} | {1:P0} | {2} | {3:N2} |' -f $outcome.name,[decimal]$outcome.probability,(Round-ShareValue $outcome.fair_value),[decimal]$yearTen.Sales
    '| {0} | {1} | {2} | {3} | {4} |' -f $outcome.name,(Round-ShareValue $row.Minus100),(Round-ShareValue $row.Plus100),(Round-ShareValue $row.NoBorrow),(Round-ShareValue $row.Frozen)
}
