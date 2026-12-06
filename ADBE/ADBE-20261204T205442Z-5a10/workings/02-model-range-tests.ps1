[CmdletBinding()]
param([switch]$Save,[switch]$Revised)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-prior-ranges.ps1')
$modelPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$baseOverrides = @{}
if (!$Revised) { $baseOverrides['PriorPricing'] = 1 }
$base = (& $modelPath -Override $baseOverrides).Weighted
$results = foreach ($test in $tests) {
    $lowOverride = $baseOverrides.Clone()
    $highOverride = $baseOverrides.Clone()
    $lowOverride[$test.Name] = [decimal]$test.Low
    $highOverride[$test.Name] = [decimal]$test.High
    $low = (& $modelPath -Override $lowOverride).Weighted
    $high = (& $modelPath -Override $highOverride).Weighted
    [pscustomobject]@{
        Name=$test.Name; Scope=$test.Scope; PriorLow=$test.Low; PriorHigh=$test.High; Base=$base
        ValueLow=$low; ValueHigh=$high
        Span=[math]::Abs($high-$low); Raise=$test.Raise; Lower=$test.Lower
    }
}
$ranked = @($results | Sort-Object Span -Descending)
if ($Save) {
    $name = '02-model-assumption-tests.csv'
    if ($Revised) { $name = '02-model-revised-assumption-tests.csv' }
    $ranked | Export-Csv -LiteralPath (Join-Path $PSScriptRoot $name) -NoTypeInformation
}
$ranked

