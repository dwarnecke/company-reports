# NIKE Stage 6 (Review): final outcome-table and JSON integrity checks.
# Monetary values are USD per share. Refute and Compare adopted no findings,
# so no outcome was changed or added after the independent recomputation.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs at the top for later-stage reruns.
[decimal]$Tolerance = 0.000000001
[decimal]$ProbabilityStep = 0.05
[decimal]$ExpectedWeightedRounded = 34.56
[int]$AppliedRefuteFindings = 0
[int]$AppliedCompareFindings = 0
[int]$PostModelChangeLogRows = 0

$Outcomes = @(
    [pscustomobject]@{ Id='O1'; Name='Performance renewal'; Probability=[decimal]0.40; UnroundedValue=[decimal]52.225216; PrintedValue=[decimal]52.23 },
    [pscustomobject]@{ Id='O2'; Name='Managed maturity'; Probability=[decimal]0.35; UnroundedValue=[decimal]30.831361; PrintedValue=[decimal]30.83 },
    [pscustomobject]@{ Id='O3'; Name='Brand erosion'; Probability=[decimal]0.20; UnroundedValue=[decimal]14.376077; PrintedValue=[decimal]14.38 },
    [pscustomobject]@{ Id='O4'; Name='Forced reset'; Probability=[decimal]0.05; UnroundedValue=[decimal]0.000000; PrintedValue=[decimal]0.00 }
)

# Exact JSON to be printed in the review deliverable and saved as outcomes.json.
$FinalJson = @'
[
  {"name": "Performance renewal", "probability": 0.40, "fair_value": 52.23},
  {"name": "Managed maturity", "probability": 0.35, "fair_value": 30.83},
  {"name": "Brand erosion", "probability": 0.20, "fair_value": 14.38},
  {"name": "Forced reset", "probability": 0.05, "fair_value": 0.00}
]
'@

# Required known decimal check using repeated division rather than Pow.
[decimal]$Known = 100
$Known = $Known / [decimal]1.10
$Known = $Known / [decimal]1.10
if ([decimal]::Round($Known,6) -ne [decimal]82.644628) { throw 'Known decimal check failed.' }
Write-Output ('KNOWN_CHECK=' + [decimal]::Round($Known,6).ToString('F6') + ';EXPECTED=82.644628')

[decimal]$ProbabilitySum = 0
[decimal]$WeightedPrinted = 0
[decimal]$WeightedUnrounded = 0
foreach ($Outcome in $Outcomes) {
    if ([string]::IsNullOrWhiteSpace($Outcome.Id) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) {
        throw 'An outcome is missing its ID or name.'
    }
    if ($Outcome.Probability -lt 0 -or $Outcome.Probability -gt 1) { throw ('Invalid probability for ' + $Outcome.Id) }
    [decimal]$StepCount = $Outcome.Probability / $ProbabilityStep
    if ($StepCount -ne [decimal]::Truncate($StepCount)) { throw ('Probability is not in 0.05 steps for ' + $Outcome.Id) }
    if ([decimal]::Round($Outcome.UnroundedValue,2) -ne $Outcome.PrintedValue) {
        throw ('Printed value does not round from the recomputed value for ' + $Outcome.Id)
    }
    $ProbabilitySum += $Outcome.Probability
    $WeightedPrinted += $Outcome.Probability * $Outcome.PrintedValue
    $WeightedUnrounded += $Outcome.Probability * $Outcome.UnroundedValue
}

$ProbabilityDifference = $ProbabilitySum - [decimal]1.0
if ($ProbabilityDifference -lt [decimal]0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt $Tolerance) { throw 'Probabilities do not sum to one.' }
if ([decimal]::Round($WeightedPrinted,2) -ne $ExpectedWeightedRounded) { throw 'Printed-table weighted value fails.' }
if ([decimal]::Round($WeightedUnrounded,2) -ne $ExpectedWeightedRounded) { throw 'Unrounded weighted value fails.' }
if (($AppliedRefuteFindings + $AppliedCompareFindings) -ne $PostModelChangeLogRows) { throw 'Applied findings and change-log rows do not reconcile.' }

$ParsedJson = $FinalJson | ConvertFrom-Json
if ($ParsedJson.Count -ne $Outcomes.Count) { throw 'JSON outcome count does not match.' }
$ExpectedKeys = @('name','probability','fair_value')
for ($i = 0; $i -lt $Outcomes.Count; $i++) {
    $ActualKeys = @($ParsedJson[$i].PSObject.Properties.Name)
    if (($ActualKeys -join '|') -ne ($ExpectedKeys -join '|')) { throw ('JSON keys do not match exactly at index ' + $i) }
    if ([string]$ParsedJson[$i].name -ne $Outcomes[$i].Name) { throw ('JSON name mismatch at index ' + $i) }
    if ([decimal]$ParsedJson[$i].probability -ne $Outcomes[$i].Probability) { throw ('JSON probability mismatch at index ' + $i) }
    if ([decimal]$ParsedJson[$i].fair_value -ne $Outcomes[$i].PrintedValue) { throw ('JSON fair value mismatch at index ' + $i) }
}

Write-Output ('CHECK|outcome_count=' + $Outcomes.Count + '|probability_sum=' + $ProbabilitySum + '|probability_steps=PASS|required_fields=PASS')
Write-Output ('CHECK|applied_refute=' + $AppliedRefuteFindings + '|applied_compare=' + $AppliedCompareFindings + '|change_log_rows=' + $PostModelChangeLogRows + '|change_log=PASS')
Write-Output ('WEIGHTED|printed_inputs=' + $WeightedPrinted.ToString('F4') + '|printed_rounded=' + [decimal]::Round($WeightedPrinted,2).ToString('F2') + '|unrounded=' + $WeightedUnrounded.ToString('F8') + '|unrounded_rounded=' + [decimal]::Round($WeightedUnrounded,2).ToString('F2'))
Write-Output 'JSON|parse=PASS|shape=PASS|table_match=PASS'
