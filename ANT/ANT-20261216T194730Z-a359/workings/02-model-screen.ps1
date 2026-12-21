[CmdletBinding()]
param([switch]$WriteScreen)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-ranges.ps1')
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$results = foreach ($range in $ranges) {
    $lower = & $model -ReturnModel -OverrideKey $range.Key -OverrideValue $range.Low
    $upper = & $model -ReturnModel -OverrideKey $range.Key -OverrideValue $range.High
    [pscustomobject]@{
        Key=$range.Key; Low=$range.Low; High=$range.High
        WeightedLow=$lower.Weighted; WeightedHigh=$upper.Weighted
        Spread=[math]::Abs([decimal]($lower.Weighted-$upper.Weighted)); Reason=$range.Reason
    }
}
$ranked = $results | Sort-Object Spread -Descending
if ($WriteScreen) {
    $ranked | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-screen.csv') -Encoding utf8
}
$ranked | Format-Table Key,@{L='At low';E={'{0:F3}' -f $_.WeightedLow}},@{L='At high';E={'{0:F3}' -f $_.WeightedHigh}},@{L='Spread';E={'{0:F3}' -f $_.Spread}} -AutoSize
