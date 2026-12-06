$ErrorActionPreference = 'Stop'

# This is the exact JSON payload for the final report.
$finalJson = @'
[
  {"name": "Integrated Scale", "probability": 0.60, "fair_value": 56.72},
  {"name": "Retail Retrenchment", "probability": 0.20, "fair_value": 34.35},
  {"name": "Wholesale Displacement", "probability": 0.15, "fair_value": 25.30},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@
$reportFiles = @('04-refute.md', '05-compare.md')
$rowPattern = '^\|\s*(?<id>[A-Z])\s*\|\s*(?<name>[^|]+?)\s*\|\s*(?<probability>\d+\.\d+)\s*\|\s*\$(?<value>\d+\.\d{2})\s*\|$'
$totalPattern = '^\|\s*\*\*Total\*\*.*\*\*\$(?<value>\d+\.\d{2})\*\*'

if (([decimal]'0.60' * [decimal]'10.00') + ([decimal]'0.40' * [decimal]'5.00') -ne 8d) {
    throw 'Known weighted value failed.'
}

$inherited = foreach ($file in $reportFiles) {
    $lines = Get-Content -LiteralPath (Join-Path $PSScriptRoot "..\$file") -Encoding UTF8
    $rows = foreach ($line in $lines) {
        if ($line -match $rowPattern) {
            [pscustomobject]@{
                Id = $Matches.id
                Name = $Matches.name
                Probability = [decimal]$Matches.probability
                Value = [decimal]$Matches.value
            }
        }
    }
    $totals = foreach ($line in $lines) {
        if ($line -match $totalPattern) { [decimal]$Matches.value }
    }
    if (@($totals).Count -ne 1 -or @($rows).Count -ne 4) { throw "Unexpected outcome table in $file." }
    [pscustomobject]@{ File = $file; Total = $totals; Rows = $rows }
}

$auditValues = @{}
$auditOutput = & (Join-Path $PSScriptRoot '04-refute-valuation.ps1')
foreach ($line in $auditOutput) {
    if ($line -match '^CASE\|(?<id>[ABC])\|value (?<value>\d+\.\d+)\|') {
        $auditValues[$Matches.id] = [decimal]$Matches.value
    }
    if ($line -match '^D\|.*\|floored (?<value>\d+\.\d+)$') {
        $auditValues['D'] = [decimal]$Matches.value
    }
}
if ($auditValues.Count -ne 4) { throw 'Expected four revalued outcomes.' }

if ($finalJson.TrimStart()[0] -ne '[' -or [regex]::Matches($finalJson, '"fair_value"\s*:\s*\d+\.\d{2}\s*}').Count -ne 4) {
    throw 'Expected a bare JSON array with four fair values expressed to cents.'
}
$payload = ConvertFrom-Json -InputObject $finalJson
$expectedRows = $inherited[-1].Rows
if ($payload.Count -ne $expectedRows.Count) { throw 'JSON row count mismatch.' }

$ids = @{}
$probabilityTotal = 0d
$printedWeighted = 0d
$unroundedWeighted = 0d
for ($i=0; $i -lt $expectedRows.Count; $i++) {
    $row = $expectedRows[$i]
    $p = $row.Probability
    if (!$row.Id -or !$row.Name -or $ids.ContainsKey($row.Id)) { throw 'Missing or duplicate outcome identity.' }
    $ids[$row.Id] = $true
    if ($p -le 0d -or $p -gt 1d -or $p % 0.05d -ne 0d) { throw "Probability step mismatch for $($row.Id)." }
    $prior = $inherited[0].Rows[$i]
    if ($prior.Id -cne $row.Id -or $prior.Name -cne $row.Name -or $prior.Probability -ne $p -or $prior.Value -ne $row.Value) {
        throw "Refute and Compare differ for $($row.Id)."
    }
    $recomputed = $auditValues[$row.Id]
    if ([decimal]::Round($recomputed,2) -ne $row.Value) { throw "Recomputed value mismatch for $($row.Id)." }

    $entry = $payload[$i]
    $keys = @($entry.PSObject.Properties.Name | Sort-Object)
    if (($keys -join ',') -cne 'fair_value,name,probability' -or $entry.name -cne $row.Name -or
        $entry.probability -is [string] -or $entry.fair_value -is [string] -or
        [decimal]$entry.probability -ne $p -or [decimal]$entry.fair_value -ne $row.Value) {
        throw "JSON schema or value mismatch for $($row.Id)."
    }
    $contribution = $p*$row.Value
    $probabilityTotal += $p
    $printedWeighted += $contribution
    $unroundedWeighted += $p*$recomputed
    '{0}|{1}|probability {2:F2}|unrounded {3:F9}|per share {4:F2}|printed contribution {5:F3}' -f $row.Id,$row.Name,$p,$recomputed,$row.Value,$contribution
}
if ([math]::Abs($probabilityTotal-1d) -gt 0.000000001d) { throw 'Probability sum outside tolerance.' }
$finalWeighted = [decimal]::Round($printedWeighted,2)
foreach ($report in $inherited) {
    '{0}|published {1:F2}|recomputed from rows {2:F2}|display correction {3:F2}' -f $report.File,$report.Total,$finalWeighted,($finalWeighted-$report.Total)
}
'PASS|probability {0:F9}|unrounded basis {1:F9}|printed basis {2:F3}|final weighted {3:F2}|exact JSON keys and rows' -f $probabilityTotal,$unroundedWeighted,$printedWeighted,$finalWeighted
