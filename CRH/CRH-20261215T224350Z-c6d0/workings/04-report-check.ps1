$ErrorActionPreference = 'Stop'
$outcomes = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$segments = @(
    [pscustomobject]@{ Name='Americas Materials Solutions'; Current=17029d; Prior=16173d; Earnings=3019d }
    [pscustomobject]@{ Name='Americas Building Solutions'; Current=7122d; Prior=7059d; Earnings=1087d }
    [pscustomobject]@{ Name='International Solutions'; Current=13296d; Prior=12340d; Earnings=1419d }
)
[decimal]$AnnualSales = 37447
[decimal]$Close = 84.53
[decimal]$Known = 1.2
$Known *= 5d
if ($Known -ne 6d) { throw 'Decimal calculation check failed.' }

[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($outcome in $outcomes) {
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $probability += [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $format = 'C0'
    if ($value -lt 5) { $format = 'C2' }
    '{0}: probability {1:P0}, value {2}' -f $outcome.name,[decimal]$outcome.probability,$value.ToString($format,[cultureinfo]'en-US')
}
if ($probability -ne 1 -or [decimal]::Round($weighted,2) -ne 90.37d) { throw 'Final outcome table does not tie.' }
'Weighted: {0:F5} (report {0:C0}) / closing reference: {1:F2} (report {1:C0})' -f $weighted,$Close
foreach ($segment in $segments) {
    '{0}: share {1:P1}, growth {2:P1}, operating income {3:F2}bn, margin {4:P1}' -f $segment.Name,($segment.Current/$AnnualSales),($segment.Current/$segment.Prior-1),($segment.Earnings/1000),($segment.Earnings/$segment.Current)
}

$sensitivities = Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
foreach ($row in $sensitivities) {
    $figures = foreach ($column in @('Minus','Plus','NoBorrowing','HoldRatios')) {
        $value = [decimal]$row.$column
        $format = 'C0'
        if ($value -lt 5) { $format = 'C2' }
        $value.ToString($format,[cultureinfo]'en-US')
    }
    '{0}: {1}' -f $row.ID,($figures -join ', ')
}
