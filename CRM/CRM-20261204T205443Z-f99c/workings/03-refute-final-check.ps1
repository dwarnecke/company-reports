$ErrorActionPreference = 'Stop'
$names = [ordered]@{
    A = 'Core customer record retained, shared AI economics'
    B = 'Salesforce becomes the paid execution layer'
    C = 'Competitive displacement'
    D = 'Sustained trust impairment'
    E = 'Credit restructuring'
}
$expectedBefore = [decimal[]]@(216.36d, 322.77d, 92.99d, 66.53d, 0.00d)
$expectedAfter = [decimal[]]@(216.15d, 322.56d, 92.76d, 66.29d, 0.00d)
$expectedProbabilities = [decimal[]]@(0.55d, 0.25d, 0.15d, 0.04d, 0.01d)
$json = @'
[
  {"name": "Core customer record retained, shared AI economics", "probability": 0.55, "fair_value": 216.15},
  {"name": "Salesforce becomes the paid execution layer", "probability": 0.25, "fair_value": 322.56},
  {"name": "Competitive displacement", "probability": 0.15, "fair_value": 92.76},
  {"name": "Sustained trust impairment", "probability": 0.04, "fair_value": 66.29},
  {"name": "Credit restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$original = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
$corrected = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities-corrected.csv')
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $names.Count) { throw 'Unexpected number of outcomes.' }
$probabilitySum = 0d
$weightedBefore = 0d
$weightedAfter = 0d
$weightedBeforeRaw = 0d
$weightedAfterRaw = 0d
$index = 0
foreach ($id in $names.Keys) {
    $outcome = $parsed[$index]
    if (($outcome.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected JSON schema.' }
    $before = $original.Where({$_.Id -eq $id})[0]
    $after = $corrected.Where({$_.Id -eq $id})[0]
    $p = [decimal]$outcome.probability
    $v = [decimal]$outcome.fair_value
    $step = 0.05d
    if ($p -lt 0.10d) { $step = 0.01d }
    if ($p -le 0d -or ($p % $step) -ne 0d) { throw "Invalid probability for $id." }
    if ($p -ne $expectedProbabilities[$index] -or $p -ne [decimal]$before.Probability -or $p -ne [decimal]$after.Probability) { throw "Mismatched probability for $id." }
    if ($outcome.name -cne $names[$id] -or $v -ne $expectedAfter[$index] -or $v -ne [decimal]::Round([decimal]$after.Value, 2)) { throw "Mismatched outcome for $id." }
    if ($expectedBefore[$index] -ne [decimal]::Round([decimal]$before.Value, 2)) { throw "Mismatched baseline for $id." }
    $probabilitySum += $p
    $weightedBefore += $p * $expectedBefore[$index]
    $weightedAfter += $p * $v
    $weightedBeforeRaw += $p * [decimal]$before.Value
    $weightedAfterRaw += $p * [decimal]$after.Value
    $index++
}
if ([math]::Abs($probabilitySum - 1d) -gt 0.000000001d) { throw 'Probabilities fail the sum test.' }
if ([decimal]::Round($weightedAfter,2) -ne 216.09d) { throw 'Printed weighted value fails the cent check.' }
[pscustomobject]@{
    Probabilities=$probabilitySum
    PrintedBefore=$weightedBefore
    PrintedAfter=$weightedAfter
    PrintedFairValue=[decimal]::Round($weightedAfter,2)
    BeforeRaw=$weightedBeforeRaw
    AfterRaw=$weightedAfterRaw
    FindingF1RawEffect=$weightedAfterRaw-$weightedBeforeRaw
} | Format-List
$json
