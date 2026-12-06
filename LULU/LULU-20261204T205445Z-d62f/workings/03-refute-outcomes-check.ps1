$ErrorActionPreference='Stop'

# This payload is mirrored in the final answer. Decimal tokens are checked at displayed precision.
$payload=@'
[
  {"name": "Global Renewal", "probability": 0.30, "fair_value": 216.58},
  {"name": "Core Rebuild", "probability": 0.40, "fair_value": 128.78},
  {"name": "Premium Erosion", "probability": 0.25, "fair_value": 49.38},
  {"name": "Overseas Rebalance", "probability": 0.04, "fair_value": 110.23},
  {"name": "Liquidity Failure", "probability": 0.01, "fair_value": 0.00}
]
'@
$ids=@('A','B','C','D','E')
$expectedNames=@('Global Renewal','Core Rebuild','Premium Erosion','Overseas Rebalance','Liquidity Failure')
$expectedValue=133.24d
$decoded=ConvertFrom-Json -InputObject $payload
$numberFormat=[Globalization.CultureInfo]::InvariantCulture
$literalRows=[regex]::Matches($payload,'"probability": (\d+\.\d{2}), "fair_value": (\d+\.\d{2})')
$independentLines=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-recompute.txt')
if ($payload.Trim()[0] -ne [char]0x5B -or $decoded.Count -ne $ids.Count -or $literalRows.Count -ne $ids.Count) {
    throw "Invalid bare outcome array. Decoded $($decoded.Count), decimal rows $($literalRows.Count)."
}

$sumP=0d
$sumValue=0d
for ($i=0;$i -lt $ids.Count;$i++) {
    $row=$decoded[$i]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $expectedNames[$i]) { throw 'Unexpected JSON shape or outcome name.' }
    $p=[decimal]::Parse($literalRows[$i].Groups[1].Value,$numberFormat)
    $value=[decimal]::Parse($literalRows[$i].Groups[2].Value,$numberFormat)
    if ($p -lt 0d -or $p -gt 1d -or ($p -ge 0.10d -and ($p*100d)%5d -ne 0d)) { throw 'Invalid probability step.' }
    $auditRow=@($independentLines | Where-Object { $_.StartsWith("Value | $($ids[$i]) | ") })
    if ($auditRow.Count -ne 1) { throw 'No independent recomputation was recorded for an outcome.' }
    $auditCells=$auditRow[0].Split('|')
    if ([decimal]$auditCells[2].Trim() -ne $p -or [decimal]$auditCells[5].Trim() -ne $value) { throw 'JSON differs from the audited outcome.' }
    $sumP+=$p
    $sumValue+=$p*$value
    "$($ids[$i]) | $($row.name) | $p | $($value.ToString('0.00',$numberFormat))"
}
if ([math]::Abs($sumP-1d) -gt 0.000000001d -or [decimal]::Round($sumValue,2) -ne $expectedValue) { throw 'Printed outcome table does not reconcile.' }
"Probability $sumP; weighted value from printed cents $sumValue; fair value $expectedValue."
