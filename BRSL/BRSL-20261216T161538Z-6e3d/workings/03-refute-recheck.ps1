$ErrorActionPreference = 'Stop'
$old = @(Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv'))
$current = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$changes = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv'))
$tableJson = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$sizes = @{ A=@(3000,3550); B=@(3450,4550); C=@(2500,2950); D=@(3000,3150); F=@(2850,3350) }
$r = [decimal]'.0946'
$g = [decimal]'.025'
$quarters = 92
$q4NetGuide = [decimal](2445 - 1778)
$q4ItalyFees = [decimal](535 + 650 + 65) * [decimal]'.258'
$euro = [decimal]'1.0704'
$q4LottoAmort = [decimal]2230 * $euro * $quarters / 3287
$q4ScratchAmort = [decimal]800 * $euro * $quarters / 3288
$q4NetRebased = $q4NetGuide + ($q4ItalyFees * ($euro / [decimal]'1.12' - 1)) + 98 - $q4LottoAmort - $q4ScratchAmort - 3
$maxDelta = [decimal]0
$maxBalance = [decimal]0
$weightedAmount = [decimal]0
$rowCount = 0
foreach ($j in 0..($old.Count-1)) {
    $row = $current[$j]
    $serialized = $tableJson[$j]
    $id = $row.ID
    if ($id -ne $old[$j].ID -or $serialized.name -ne $row.Name) { throw 'Row identifier mismatch' }
    $maxDelta = [Math]::Max($maxDelta,[Math]::Abs([decimal]$old[$j].Value - [decimal]$row.BaseIndependent))
    if ($serialized.probability -ne [decimal]$row.Probability -or $serialized.fair_value -ne [decimal]$row.FairValue) { throw 'JSON value mismatch' }
    $weightedAmount += [decimal]$serialized.probability * [decimal]$serialized.fair_value
    $pathChanges = @($changes | Where-Object ID -eq $id)
    $previous = [decimal]$row.BaseIndependent
    foreach ($change in $pathChanges) {
        if ([Math]::Abs($previous - [decimal]$change.Before) -gt [decimal]'.00000001') { throw "Change log mismatch for $id" }
        $previous = [decimal]$change.After
    }
    if ([Math]::Abs($previous - [decimal]$row.Unrounded) -gt [decimal]'.00000001') { throw "Final change log mismatch for $id" }
    if ($id -eq 'E') { continue }
    $model = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv"))
    $rowCount += $model.Count
    foreach ($year in $model) { $maxBalance = [Math]::Max($maxBalance,[Math]::Abs([decimal]$year.NetOperatingAssets - [decimal]$year.Debt - [decimal]$year.Equity)) }
    $invest = $g / $r * [decimal]$row.NOPAT
    if ([Math]::Abs($invest - [decimal]$row.TerminalReinvestment) -gt [decimal]'.00000001') { throw "Terminal reinvestment mismatch for $id" }
    $p5 = [decimal]$model[4].Revenue / $sizes[$id][0] - 1
    $p10 = [decimal]$model[9].Revenue / $sizes[$id][1] - 1
    if ([Math]::Max([Math]::Abs($p5),[Math]::Abs($p10)) -gt [decimal]'.25') { throw "Revenue sizing review for $id" }
    '{0} P5 gap {1:P2}; P10 gap {2:P2}; P10 growth {3:P2}; P6 margin {4:P2}; P10 margin {5:P2}' -f $id,$p5,$p10,
        ([decimal]$model[9].Revenue / [decimal]$model[8].Revenue - 1),[decimal]$model[5].Margin,[decimal]$model[9].Margin
}
if ($maxDelta -gt [decimal]'.0000001' -or $maxBalance -gt [decimal]'.000001') { throw 'Independent replication or balance check failed' }
'Q4 management revenue midpoint {0:F2}; translated Q4 revenue proxy {1:F2}' -f $q4NetGuide,$q4NetRebased
'Maximum original replication difference {0}; maximum balance residual {1}, {2} rows; weighted from JSON {3:F6}' -f $maxDelta,$maxBalance,$rowCount,$weightedAmount
