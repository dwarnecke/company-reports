[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Copy the final published rows here to compare with the independent rebuild and the final JSON.
$published = @'
ID,Name,Probability,FairValue
A,Platform Compounding,0.60,400.41
B,Consolidation Flywheel,0.15,475.60
C,Adviser Disintermediation,0.15,267.17
D,Sweep Reset,0.07,235.84
E,Creditor Restructuring,0.02,0.00
F,Dual Moat Loss,0.01,142.48
'@ | ConvertFrom-Csv
$bareJson = @'
[
  {"name": "Platform Compounding", "probability": 0.60, "fair_value": 400.41},
  {"name": "Consolidation Flywheel", "probability": 0.15, "fair_value": 475.60},
  {"name": "Adviser Disintermediation", "probability": 0.15, "fair_value": 267.17},
  {"name": "Sweep Reset", "probability": 0.07, "fair_value": 235.84},
  {"name": "Creditor Restructuring", "probability": 0.02, "fair_value": 0.00},
  {"name": "Dual Moat Loss", "probability": 0.01, "fair_value": 142.48}
]
'@
$expectedWeighted = [decimal]369.60
if (([decimal]0.6*80 + [decimal]0.4*12.5) -ne 53) { throw 'Known weighting check failed.' }
$parsed = ConvertFrom-Json -InputObject $bareJson
$resultJson = & (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') -Report Schedules
$recomputed = ConvertFrom-Json -InputObject ($resultJson -join [Environment]::NewLine)
if ($published.Count -ne $parsed.Count -or $published.Count -ne $recomputed.Count) {
    throw "Outcome counts differ: $($published.Count), $($parsed.Count), $($recomputed.Count)."
}
$totalProbability = [decimal]0
$weighted = [decimal]0
for ($i=0; $i -lt $published.Count; $i++) {
    $row = $published[$i]
    $jsonRow = $parsed[$i]
    $rebuiltRow = $recomputed[$i]
    $p = [decimal]$row.Probability
    $value = [decimal]$row.FairValue
    $fields = @($jsonRow.PSObject.Properties.Name)
    if ($fields.Count -ne 3 -or (Compare-Object $fields @('name','probability','fair_value'))) {
        throw 'JSON fields differ from the required schema.'
    }
    if ($row.ID -cne $rebuiltRow.ID -or $row.Name -cne $jsonRow.name -or $row.Name -cne $rebuiltRow.Name -or
        $p -ne [decimal]$jsonRow.probability -or $p -ne [decimal]$rebuiltRow.Probability -or
        $value -ne [decimal]$jsonRow.fair_value -or $value -ne [Math]::Round([decimal]$rebuiltRow.Value,2)) {
        throw ('Outcome mismatch for ' + $row.ID)
    }
    $step = [decimal]0.05
    if ($p -lt 0.10) { $step = [decimal]0.01 }
    if ($p -le 0 -or $p % $step -ne 0) { throw ('Invalid probability for ' + $row.ID) }
    $totalProbability += $p
    $weighted += $p*$value
}
if ([Math]::Abs($totalProbability-1) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }
if ([Math]::Round($weighted,2) -ne $expectedWeighted) { throw 'Weighted value differs from the table.' }
'{0} outcomes, probabilities {1:F9}, weighted exact {2:F4}, weighted published ${3:F2}' -f $parsed.Count,$totalProbability,$weighted,$expectedWeighted
$bareJson
