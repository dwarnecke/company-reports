$ErrorActionPreference = 'Stop'
$expectedWeighted = [decimal]'141.24'
$perShareJson = @'
[
  {"name": "Rate Repair", "probability": 0.50, "fair_value": 172.41},
  {"name": "Award Expansion", "probability": 0.20, "fair_value": 251.20},
  {"name": "Funding Squeeze", "probability": 0.20, "fair_value": 9.95},
  {"name": "Contract Displacement", "probability": 0.08, "fair_value": 35.04},
  {"name": "Parent Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@
$outcomeIds = @('A','B','C','D','E')
$changes = @{A='F1';C='F1';D='F1'}
$audit = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-workings.csv')
$rebuilt = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-check.json') | ConvertFrom-Json
$printed = $perShareJson | ConvertFrom-Json
if ($printed.Count -ne $outcomeIds.Count -or $audit.Count -ne $printed.Count) { throw 'Outcome count' }
$weighted = [decimal]0
$previous = [decimal]0
$totalProbability = [decimal]0
$changeLog = for ($i=0; $i -lt $printed.Count; $i++) {
    $row = $printed[$i]
    $id = $outcomeIds[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $row.name -cne $rebuilt[$i].name -or $id -cne $audit[$i].ID -or
        [decimal]$row.probability -ne [decimal]$rebuilt[$i].probability) { throw "Outcome schema or identity $id" }
    $p = [decimal]$row.probability
    if ($p -lt 0 -or $p % [decimal]'0.01' -ne 0 -or ($p -ge [decimal]'0.10' -and $p % [decimal]'0.05' -ne 0)) {
        throw "Probability increment $id"
    }
    $value = [decimal]$row.fair_value
    $before = [decimal]::Round([decimal]$audit[$i].Modeled,2)
    if ($value -ne [decimal]::Round([decimal]$audit[$i].Corrected,2) -or $value -ne [decimal]$rebuilt[$i].fair_value) {
        throw "Value differs from recomputation $id"
    }
    if (($before -ne $value) -ne $changes.ContainsKey($id)) { throw "Change log membership $id" }
    $weighted += $p*$value
    $previous += $p*$before
    $totalProbability += $p
    if ($changes.ContainsKey($id)) {
        [pscustomobject]@{Finding=$changes[$id]; ID=$id; ProbabilityBefore=$p; ProbabilityAfter=$p; Before=$before; After=$value}
    }
}
if ([math]::Abs($totalProbability-1) -gt [decimal]'0.000000001' -or [decimal]::Round($weighted,2) -ne $expectedWeighted) {
    throw 'Probability or weighted fair value mismatch'
}
$changeLog | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv')
$perShareJson | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-verified-table.json')
Write-Output ('Probability {0:F2}, weighted before {1:F4}, weighted final {2:F4}, effect {3:+0.00;-0.00}' -f
    $totalProbability,$previous,$weighted,($weighted-$previous))
$changeLog | Format-Table -AutoSize
