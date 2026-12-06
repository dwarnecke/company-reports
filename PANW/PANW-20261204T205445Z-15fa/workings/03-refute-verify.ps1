$ErrorActionPreference = 'Stop'
$audited = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-schedules.json') | ConvertFrom-Json
$displayed = @(
    @{Id='A'; name='Independent Platform'; probability=[decimal]0.45; fair_value=[decimal]98.85}
    @{Id='B'; name='Segmented Procurement'; probability=[decimal]0.25; fair_value=[decimal]59.36}
    @{Id='C'; name='Suite Displacement'; probability=[decimal]0.20; fair_value=[decimal]21.35}
    @{Id='D'; name='Trust Rupture'; probability=[decimal]0.04; fair_value=[decimal]16.89}
    @{Id='E'; name='Compute Breakout'; probability=[decimal]0.05; fair_value=[decimal]74.62}
    @{Id='F'; name='Financial Restructuring'; probability=[decimal]0.01; fair_value=[decimal]0.00}
)
$changes = @(
    @{Id='A'; Before=[decimal]98.76; After=[decimal]98.85}
    @{Id='B'; Before=[decimal]59.27; After=[decimal]59.36}
    @{Id='C'; Before=[decimal]21.27; After=[decimal]21.35}
    @{Id='D'; Before=[decimal]16.80; After=[decimal]16.89}
    @{Id='E'; Before=[decimal]74.53; After=[decimal]74.62}
)
$prob = [decimal]0
$weighted = [decimal]0
$payload = foreach ($line in $displayed) {
    $calc = $audited | Where-Object Id -eq $line.Id
    if ($line.name -ne $calc.Name -or $line.probability -ne [decimal]$calc.P -or
        $line.fair_value -ne [decimal]::Round([decimal]$calc.Share,2)) { throw "Table/audit mismatch $($line.Id)." }
    if ($line.probability % [decimal]0.01 -ne 0 -or
        ($line.probability -ge [decimal]0.10 -and $line.probability % [decimal]0.05 -ne 0)) {
        throw "Invalid probability step $($line.Id)."
    }
    $change = $changes | Where-Object Id -eq $line.Id
    if ($line.Id -ne 'F' -and (!$change -or $change.After -ne $line.fair_value -or $change.Before -eq $change.After)) {
        throw "Change-log mismatch $($line.Id)."
    }
    $prob += $line.probability
    $weighted += $line.probability*$line.fair_value
    [pscustomobject][ordered]@{name=$line.name; probability=$line.probability; fair_value=$line.fair_value}
}
if ([math]::Abs($prob-1) -gt [decimal]0.000000001) { throw 'Probability total.' }
if ([decimal]::Round($weighted,2) -ne [decimal]68.00) { throw 'Printed weighted value.' }
$json = ConvertTo-Json -InputObject @($payload)
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 6) { throw 'JSON length.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $displayed[$i].name -or [decimal]$parsed[$i].probability -ne $displayed[$i].probability -or
        [decimal]$parsed[$i].fair_value -ne $displayed[$i].fair_value) { throw 'JSON/table mismatch.' }
}
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Encoding UTF8
Write-Output ('Weight sum {0:F9}; weighted from printed {1:F7}; fair value {1:F2}.' -f $prob,$weighted)
$json
