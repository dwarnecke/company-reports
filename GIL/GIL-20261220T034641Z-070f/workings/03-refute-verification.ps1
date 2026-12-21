$ErrorActionPreference='Stop'
# Inputs are the report-ready tables, regenerated schedules and final JSON.
$tables = Get-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$values = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$expectedWeighted = 39.38d
$expectedPeriods = 10
$sum = 0d
$weighted = 0d
foreach ($o in $values) {
    $sum += [decimal]$o.probability
    $weighted += [decimal]$o.probability*[decimal]$o.fair_value
    $tableRow = '| * | {0} | {1:F2} | {2:F2} |' -f $o.name,$o.probability,$o.fair_value
    if (@($tables | Where-Object {$_ -like $tableRow}).Count -ne 1) {
        throw "Outcome table and JSON mismatch for $($o.name)."
    }
}
foreach ($id in 'A','B','C','D','E','F','G','H','J') {
    $schedule = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-outcome-$id.csv"))
    if ($schedule.Count -ne $expectedPeriods) {throw "Missing periods in $id"}
    foreach ($period in $schedule) {
        if ([math]::Abs([double]$period.Residual) -gt 0.000001) {throw "Unbalanced schedule for $id"}
    }
}
if ($sum -ne 1d -or [math]::Round($weighted,2,[MidpointRounding]::AwayFromZero) -ne $expectedWeighted) {
    throw 'Reported weighted value does not reconcile.'
}
'Probability {0:0.00}, exact printed-cents calculation {1:0.0000}, displayed fair value {2:0.00}.' -f $sum,$weighted,$expectedWeighted
'Verified 90 yearly rows, balance-sheet identities and JSON agreement.'
