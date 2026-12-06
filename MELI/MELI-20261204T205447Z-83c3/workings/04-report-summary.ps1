$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$annualRevenue = [decimal]28893
$segments = @(
    @{ Name='Brazil'; Current=[decimal]15201; Prior=[decimal]11406; Operating=[decimal]2075 }
    @{ Name='Mexico'; Current=[decimal]6475; Prior=[decimal]4664; Operating=[decimal]1171 }
    @{ Name='Argentina'; Current=[decimal]5962; Prior=[decimal]3818; Operating=[decimal]2481 }
    @{ Name='Other Countries'; Current=[decimal]1255; Prior=[decimal]889; Operating=[decimal]176 }
)
$rounding = [MidpointRounding]::AwayFromZero
$cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$distribution = [decimal]0
$value = [decimal]0
if ([decimal]'0.4'*[decimal]'2.50' -ne [decimal]1) { throw 'Decimal arithmetic check failed.' }
foreach ($case in $cases) {
    $distribution += [decimal]$case.probability
    $value += [decimal]$case.probability*[decimal]$case.fair_value
}
$segmentTotal = [decimal]0
foreach ($segment in $segments) {
    $segmentTotal += $segment.Current
    '{0}: share {1:P1}; growth {2:P1}; margin {3:P1}' -f $segment.Name,($segment.Current/$annualRevenue),($segment.Current/$segment.Prior-1),($segment.Operating/$segment.Current)
}
if ($distribution -ne 1 -or $segmentTotal -ne $annualRevenue) { throw 'Report totals do not reconcile.' }
'Fair value: {0} rounds to {1:F0}' -f $value,[decimal]::Round($value,0,$rounding)
'Rounded outcomes'
foreach ($case in $cases) {
    $digits = if ([decimal]$case.fair_value -lt 5) { 2 } else { 0 }
    '{0}: {1}' -f $case.name,[decimal]::Round([decimal]$case.fair_value,$digits,$rounding)
}
'Rounded sensitivities'
foreach ($row in Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')) {
    '{0}: {1}' -f $row.ID,(@(foreach ($field in 'Minus100','Plus100','NoBorrow','HoldRatios') {
        $amount = [decimal]$row.$field
        if ($amount -lt 5) { '{0:F2}' -f $amount } else { [decimal]::Round($amount,0,$rounding) }
    }) -join ' / ')
}
