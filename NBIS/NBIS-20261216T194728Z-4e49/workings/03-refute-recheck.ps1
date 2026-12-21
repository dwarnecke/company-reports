$ErrorActionPreference = 'Stop'
$calculation = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$intended = @(
    [pscustomobject]@{ ID='A'; Name='Independent Compute'; Probability=[decimal]0.35; FairValue=[decimal]27.46 }
    [pscustomobject]@{ ID='B'; Name='Managed Platform'; Probability=[decimal]0.20; FairValue=[decimal]195.08 }
    [pscustomobject]@{ ID='C'; Name='Buyer Insourcing'; Probability=[decimal]0.20; FairValue=[decimal]11.22 }
    [pscustomobject]@{ ID='D'; Name='Site Retrenchment'; Probability=[decimal]0.10; FairValue=[decimal]0.00 }
    [pscustomobject]@{ ID='E'; Name='Creditor Restructuring'; Probability=[decimal]0.05; FairValue=[decimal]0.00 }
    [pscustomobject]@{ ID='F'; Name='Demand Repricing'; Probability=[decimal]0.10; FairValue=[decimal]0.00 }
)
$culture = [cultureinfo]::InvariantCulture
$lineEnding = [Environment]::NewLine
$jsonLines = @('[')
$weighted = [decimal]0; $probabilitySum = [decimal]0
$log = [System.Collections.Generic.List[object]]::new()
foreach ($row in $intended) {
    $x = $calculation | Where-Object ID -eq $row.ID
    if (@($x).Count -ne 1 -or $x.Probability -ne $row.Probability -or [decimal]::Round([decimal]$x.Value,2) -ne $row.FairValue) { throw "Printed outcome mismatch: $($row.ID)" }
    if ($row.Probability -ge [decimal]0.10 -and ($row.Probability % [decimal]0.05)) { throw 'Probability step' }
    $probabilitySum += $row.Probability
    $weighted += $row.Probability*$row.FairValue
    $jsonLines += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}},' -f $row.Name,$row.Probability.ToString('0.00',$culture),$row.FairValue.ToString('0.00',$culture))
    foreach ($change in @(@{ Finding='F1'; Before=$x.Rebuilt; After=$x.NotesOnly; RawBefore=$x.OldRaw; RawAfter=$x.NotesOnlyRaw },@{ Finding='F3'; Before=$x.NotesOnly; After=$x.Value; RawBefore=$x.NotesOnlyRaw; RawAfter=$x.Raw })) {
        if ([decimal]::Round([decimal]$change.RawBefore,2) -eq [decimal]::Round([decimal]$change.RawAfter,2)) { continue }
        $log.Add([pscustomobject]@{ Finding=$change.Finding; ID=$row.ID; Probability=$row.Probability; Before=[decimal]::Round([decimal]$change.Before,2); After=[decimal]::Round([decimal]$change.After,2); RawBefore=[decimal]::Round([decimal]$change.RawBefore,2); RawAfter=[decimal]::Round([decimal]$change.RawAfter,2) })
    }
}
if ([math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001 -or [decimal]::Round($weighted,2) -ne [decimal]50.87) { throw 'Printed total check failed' }
$jsonLines[-1] = $jsonLines[-1].TrimEnd(',')
$json = ($jsonLines + ']') -join $lineEnding
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $intended.Count) { throw 'Wrong JSON array length' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $keys = $parsed[$i].PSObject.Properties.Name -join ','
    if ($keys -cne 'name,probability,fair_value' -or $parsed[$i].Name -cne $intended[$i].Name -or [decimal]$parsed[$i].Probability -ne $intended[$i].Probability -or [decimal]$parsed[$i].Fair_Value -ne $intended[$i].FairValue) { throw 'JSON disagrees with table' }
}
$json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes-checked.json')
$intended | Export-Csv (Join-Path $PSScriptRoot '03-refute-outcomes-checked.csv') -NoTypeInformation
$log | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
$logs = @{}
foreach ($id in @('A','B','C','D','F')) { $logs[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv")) }
$header = @('| P | A | B | C | D | F |','|---:|---|---|---|---|---|')
$schedule = @(for ($i=0; $i -lt 20; $i++) {
    $cells = foreach ($id in @('A','B','C','D','F')) {
        if ($i -ge $logs[$id].Count) { '—'; continue }
        $row = $logs[$id][$i]
        (@('Interest','Accretion','Tax','NI','OwnerCF','Debt','Equity') | ForEach-Object { ([decimal]($row.$_)).ToString('0.00',$culture) }) -join ' / '
    }
    '| {0} | {1} |' -f ($i + 1),($cells -join ' | ')
})
($header+$schedule) | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-changed-schedules.md')
$log | Format-Table -AutoSize
'Probability {0:N9} and weighted value from the printed numbers {1:N3} -> {2:N2}' -f $probabilitySum,$weighted,[decimal]::Round($weighted,2)
$json
