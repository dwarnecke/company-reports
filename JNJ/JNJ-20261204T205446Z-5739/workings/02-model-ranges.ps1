$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
function Read-Weighted($result) {
    $line = $result | Where-Object { $_ -like 'Weighted=*' } | Select-Object -Last 1
    if (!$line) { throw 'Missing weighted model result.' }
    return [decimal]($line -replace '^Weighted=','')
}
$span = foreach ($name in $policy.Keys) {
    $low = Read-Weighted (& $model -Assumption $name -Point Low)
    $high = Read-Weighted (& $model -Assumption $name -Point High)
    [pscustomobject]@{
        Assumption=$name; Base=$policy[$name].Value; LowInput=$policy[$name].Low; HighInput=$policy[$name].High;
        ValueAtLow=$low; ValueAtHigh=$high; Span=[math]::Abs($high-$low)
    }
}
$span = @($span | Sort-Object Span -Descending)
$span | Export-Csv (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv') -NoTypeInformation -Encoding UTF8
$span | Format-Table -AutoSize


