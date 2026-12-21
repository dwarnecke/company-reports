$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$earlier = & (Join-Path $root '02-model-dcf.ps1') -Mode Data -Final
$rebuilt = & (Join-Path $root '03-refute-recompute.ps1') -Stage Original -Mode Data
$final = & (Join-Path $root '03-refute-recompute.ps1') -Stage Corrected -Mode Data
$changes = [System.Collections.Generic.List[object]]::new()
$current = $rebuilt
foreach ($stage in 'F1','F2','F3','Corrected') {
    $next = & (Join-Path $root '03-refute-recompute.ps1') -Stage $stage -Mode Data
    foreach ($after in $next.Outcomes) {
        $before = $current.Outcomes | Where-Object ID -eq $after.ID
        if ($null -eq $before -or $before.Value -ne $after.Value -or $before.Prob -ne $after.Prob) {
            $finding = if ($stage -eq 'Corrected') { 'F4' } else { $stage }
            $changes.Add([pscustomobject]@{Finding=$finding; ID=$after.ID; BeforeProb=$before.Prob; AfterProb=$after.Prob
                BeforeValue=$before.Value; AfterValue=$after.Value})
        }
    }
    $current = $next
}

foreach ($outcome in $rebuilt.Outcomes) {
    $other = $earlier.Outcomes | Where-Object ID -eq $outcome.ID
    if ([math]::Abs($outcome.Value-$other.Value) -gt [decimal]0.000000001) { throw "Baseline $($outcome.ID) differs." }
    foreach ($row in $outcome.Rows) {
        $prior = $other.Rows[$row.P-1]
        foreach ($pair in @(@('Sales','Sales'),@('NI','NI'),@('OwnerCash','Flow'),@('PV','PV'))) {
            if ([math]::Abs($row.($pair[0])-$prior.($pair[1])) -gt [decimal]0.000000001) {
                throw "Baseline $($outcome.ID) $($row.P) $($pair[0]) differs."
            }
        }
    }
}
foreach ($stress in $rebuilt.Sensitivities) {
    $old = $earlier.Sensitivities | Where-Object ID -eq $stress.ID
    foreach ($pair in @(@('Minus','Minus100'),@('Plus','Plus100'),@('NoNew','NoNewBorrowing'),@('Held','PreFadeRatios'))) {
        if ([math]::Abs($stress.($pair[0])-$old.($pair[1])) -gt [decimal]0.000000001) {
            throw "Baseline stress $($stress.ID) $($pair[0]) differs."
        }
    }
}

[decimal]$weighted = 0
[decimal]$probability = 0
$culture = [Globalization.CultureInfo]::InvariantCulture
$jsonRows = foreach ($outcome in $final.Outcomes) {
    $rounded = [decimal]::Round($outcome.Value,2)
    $weighted += $rounded*$outcome.Prob
    $probability += $outcome.Prob
    if ($outcome.Prob -ge [decimal]0.10 -and $outcome.Prob%[decimal]0.05 -ne 0) { throw 'Probability step failed.' }
    if (($outcome.Prob*100)%1 -ne 0) { throw 'Probability precision failed.' }
    $base = $rebuilt.Outcomes | Where-Object ID -eq $outcome.ID
    if ($null -eq $base -or $outcome.Value -ne $base.Value -or $outcome.Prob -ne $base.Prob) {
        if (!($changes | Where-Object ID -eq $outcome.ID)) { throw 'Changed case missing from change log.' }
    }
    '  {"name": ' + (ConvertTo-Json -Compress $outcome.Name) + ', "probability": ' +
        $outcome.Prob.ToString('F2',$culture) + ', "fair_value": ' + $rounded.ToString('F2',$culture) + '}'
}
if ([math]::Abs($probability-1) -gt [decimal]0.000000001) { throw 'Printed probabilities fail.' }
$displayedWeighted = [decimal]::Round($weighted,2)
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
[object[]]$parsed = ConvertFrom-Json $json
if ($parsed.Count -ne $final.Outcomes.Count) { throw 'JSON row count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $properties = @($parsed[$i].PSObject.Properties.Name)
    $outcome = $final.Outcomes[$i]
    if (($properties -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $outcome.Name -or [decimal]$parsed[$i].probability -ne $outcome.Prob -or
        [decimal]$parsed[$i].fair_value -ne [decimal]::Round($outcome.Value,2)) {
        throw 'JSON schema or table match failed.'
    }
}
$changes | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $root '03-refute-change-log.csv')
$json | Set-Content -Encoding UTF8 (Join-Path $root '03-refute-outcomes.json')
"Probability $probability; weighted from printed inputs $weighted; displayed $displayedWeighted; unrounded model weighted $($final.Weighted); $($changes.Count) change-log rows."
$json
