[CmdletBinding()]
param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'
$audit = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1')
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$expectedOld = [decimal[]](105.65,177.20,56.40,50.67,0)
$expectedFades = [decimal[]](104.99,171.38,55.97,44.82)
$table = for ($i = 0; $i -lt $audit.Corrected.Count; $i++) {
    $old = $audit.Original[$i]
    $new = $audit.Corrected[$i]
    if ([decimal]::Round($old.Value,2) -ne $expectedOld[$i]) { throw "Original value differs for $($old.Id)." }
    if ($i -lt $expectedFades.Count -and [decimal]::Round($audit.OriginalFades[$old.Id],2) -ne $expectedFades[$i]) { throw "Original ratio freeze differs for $($old.Id)." }
    if ($old.Id -ne $new.Id -or $old.Name -ne $new.Name) { throw "Case mismatch for $($old.Id)." }
    $roundedValue = [decimal]::Round($new.Value,2)
    [pscustomobject][ordered]@{ Id=$new.Id; Name=$new.Name; Probability=$new.Probability; Value=$roundedValue }
}
$json = "[`n" + (($table | ForEach-Object {
    $name = ConvertTo-Json -InputObject $_.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name, $_.Probability.ToString('0.00',$culture), $_.Value.ToString('0.00',$culture)
}) -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $table.Count) { throw 'Outcome JSON row count differs.' }
$probability = 0d
$weighted = 0d
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $source = $table[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected outcome JSON schema.' }
    if ($item.name -ne $source.Name -or [decimal]$item.probability -ne $source.Probability -or [decimal]$item.fair_value -ne $source.Value) { throw 'Outcome JSON and table differ.' }
    $probability += $source.Probability
    $weighted += $source.Probability * $source.Value
}
if ([math]::Abs($probability - 1d) -gt .000000001d) { throw 'Outcome probability sum differs from one.' }
$roundedWeighted = [decimal]::Round($weighted,2)
if ($roundedWeighted -ne $audit.WeightedAfter) { throw 'Outcome weighted value differs.' }
$changed = @(for ($i = 0; $i -lt $table.Count; $i++) {
    if ($table[$i].Value -ne $expectedOld[$i]) { $table[$i] }
})
if ($changed.Count -ne 1 -or $changed[0].Id -ne 'B') { throw 'Changed cases differ from the finding log.' }
if ($WriteFiles) { $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8 }
$table | Format-Table
"Weighted from displayed values $weighted, rounded $roundedWeighted"
"Applied F1 effect $($roundedWeighted - $audit.WeightedBefore)"
$audit.OriginalFades | Format-Table
$audit.Sensitivity | Format-Table
$json
