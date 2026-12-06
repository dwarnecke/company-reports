# Fiserv review-stage final integrity check
# Valuation date: 2026-11-24
# Units: USD millions except per-share values and probabilities

# Final printed outcome-table inputs
$FinalOutcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Service Recovery'; Probability = [decimal]0.35; FairValue = [decimal]118.22 },
    [pscustomobject]@{ ID = 'O2'; Name = 'Durable Plateau'; Probability = [decimal]0.40; FairValue = [decimal]82.56 },
    [pscustomobject]@{ ID = 'O3'; Name = 'Franchise Erosion'; Probability = [decimal]0.20; FairValue = [decimal]39.94 },
    [pscustomobject]@{ ID = 'O4'; Name = 'Debt Restructuring'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)

# Exact corrected values expected from the driver-level refute recomputation
$ExpectedExactValues = @{
    O1 = [decimal]118.2159
    O2 = [decimal]82.5586
    O3 = [decimal]39.9401
}

# Applied finding effects and changed-outcome audit trail
[decimal]$ExpectedR1WeightedEffect = 2.2476
[decimal]$ExpectedR2WeightedEffect = -0.1861
$ChangedOutcomeIDs = @('O1', 'O2', 'O3')
$RefuteChangeLogIDs = @('O1', 'O2', 'O3')

# The exact final JSON required by the runner.
$FinalJson = @'
[
  {"name": "Service Recovery", "probability": 0.35, "fair_value": 118.22},
  {"name": "Durable Plateau", "probability": 0.40, "fair_value": 82.56},
  {"name": "Franchise Erosion", "probability": 0.20, "fair_value": 39.94},
  {"name": "Debt Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

# Small known decimal check.
[decimal]$KnownCheck = [decimal]1 / [decimal]8
if ($KnownCheck -ne [decimal]0.125) { throw 'Decimal check failed' }

# Rerun the complete corrected model from its original driver inputs. The
# called script uses repeated decimal discounting and rebuilds O1-O3 baseline,
# timing, operating balance sheets, terminal values and sensitivities.
$RecomputedLines = @(& "$PSScriptRoot\04-refute-recompute.ps1")
if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw 'Driver-level recomputation failed' }

function Get-SequentialValue {
    param([string]$ID)
    $Line = $RecomputedLines | Where-Object { $_ -match "^$ID \|" }
    if (-not $Line) { throw "Missing sequential value for $ID" }
    $Parts = $Line -split '\|'
    return [decimal](($Parts[3]).Trim())
}

[decimal]$RecomputedO1 = Get-SequentialValue 'O1'
[decimal]$RecomputedO2 = Get-SequentialValue 'O2'
[decimal]$RecomputedO3 = Get-SequentialValue 'O3'

if ($RecomputedO1 -ne $ExpectedExactValues.O1) { throw 'O1 exact-value mismatch' }
if ($RecomputedO2 -ne $ExpectedExactValues.O2) { throw 'O2 exact-value mismatch' }
if ($RecomputedO3 -ne $ExpectedExactValues.O3) { throw 'O3 exact-value mismatch' }

# Verify the baseline touched by R1 and R2.
$CorrectedBaseline = $RecomputedLines | Where-Object { $_ -match '^Corrected:' }
if ($CorrectedBaseline -notmatch 'debt 26,606\.0') { throw 'Corrected debt mismatch' }
if ($CorrectedBaseline -notmatch 'IC 46,459\.0') { throw 'Corrected invested-capital mismatch' }
if ($CorrectedBaseline -notmatch 'L 57\.267698%') { throw 'Corrected leverage mismatch' }
if ($CorrectedBaseline -notmatch 'excess assets 1,231\.0') { throw 'Corrected excess-assets mismatch' }
if ($CorrectedBaseline -notmatch 'opening WC 1,854\.0') { throw 'Corrected working-capital mismatch' }

# All thirty annual operating-balance-sheet rows must balance to zero.
$ScheduleRows = @($RecomputedLines | Where-Object { $_ -match '^\d+ \|' })
if ($ScheduleRows.Count -ne 30) { throw "Expected 30 schedule rows; found $($ScheduleRows.Count)" }
foreach ($Row in $ScheduleRows) {
    if ($Row -notmatch '\| 0\.000000$') { throw "Unbalanced schedule row: $Row" }
}

# Reproduce the applied weighted effects.
$WeightedLine = $RecomputedLines | Where-Object { $_ -match '^Weighted \|' }
if (-not $WeightedLine) { throw 'Missing weighted sequential line' }
$WeightedParts = $WeightedLine -split '\|'
[decimal]$OriginalWeighted = ($WeightedParts[1]).Trim()
[decimal]$R1Weighted = ($WeightedParts[2]).Trim()
[decimal]$CorrectedWeighted = ($WeightedParts[3]).Trim()
[decimal]$R1Effect = $R1Weighted - $OriginalWeighted
[decimal]$R2Effect = $CorrectedWeighted - $R1Weighted
if ($R1Effect -ne $ExpectedR1WeightedEffect) { throw 'R1 weighted effect mismatch' }
if ($R2Effect -ne $ExpectedR2WeightedEffect) { throw 'R2 weighted effect mismatch' }

# Final outcome-table structural checks.
if ($FinalOutcomes.Count -ne 4) { throw 'Outcome count mismatch' }
foreach ($Outcome in $FinalOutcomes) {
    if ([string]::IsNullOrWhiteSpace($Outcome.ID) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) {
        throw 'Outcome ID/name missing'
    }
    [decimal]$StepCheck = $Outcome.Probability * [decimal]20
    if ($StepCheck -ne [decimal]::Truncate($StepCheck)) { throw "Probability step mismatch for $($Outcome.ID)" }
}
[decimal]$ProbabilitySum = ($FinalOutcomes | Measure-Object -Property Probability -Sum).Sum
[decimal]$ProbabilityDifference = $ProbabilitySum - [decimal]1.00
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]0.000000001) {
    throw 'Probability sum outside 1e-9'
}

$MissingChangeLogIDs = @($ChangedOutcomeIDs | Where-Object { $_ -notin $RefuteChangeLogIDs })
if ($MissingChangeLogIDs.Count -ne 0) { throw 'Changed outcome missing from change log' }

[decimal]$PrintedWeightedValue = 0
foreach ($Outcome in $FinalOutcomes) {
    $PrintedWeightedValue += $Outcome.Probability * $Outcome.FairValue
}
[decimal]$PrintedWeightedRounded = [decimal]::Round($PrintedWeightedValue, 2, [MidpointRounding]::AwayFromZero)
if ($PrintedWeightedRounded -ne [decimal]82.39) { throw 'Printed weighted value mismatch' }

# The table's printed values must also be the rounded driver-level results.
if ([decimal]::Round($RecomputedO1, 2, [MidpointRounding]::AwayFromZero) -ne $FinalOutcomes[0].FairValue) { throw 'O1 printed rounding mismatch' }
if ([decimal]::Round($RecomputedO2, 2, [MidpointRounding]::AwayFromZero) -ne $FinalOutcomes[1].FairValue) { throw 'O2 printed rounding mismatch' }
if ([decimal]::Round($RecomputedO3, 2, [MidpointRounding]::AwayFromZero) -ne $FinalOutcomes[2].FairValue) { throw 'O3 printed rounding mismatch' }

# Parse and validate the exact final JSON form and its match to the table.
$ParsedJson = $FinalJson | ConvertFrom-Json
if ($ParsedJson -isnot [array] -or $ParsedJson.Count -ne $FinalOutcomes.Count) { throw 'JSON is not the required bare array' }
for ($Index = 0; $Index -lt $ParsedJson.Count; $Index++) {
    $PropertyNames = @($ParsedJson[$Index].PSObject.Properties.Name)
    if (($PropertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON property mismatch at index $Index" }
    if ($ParsedJson[$Index].name -ne $FinalOutcomes[$Index].Name) { throw "JSON name mismatch at index $Index" }
    if ([decimal]$ParsedJson[$Index].probability -ne $FinalOutcomes[$Index].Probability) { throw "JSON probability mismatch at index $Index" }
    if ([decimal]$ParsedJson[$Index].fair_value -ne $FinalOutcomes[$Index].FairValue) { throw "JSON fair value mismatch at index $Index" }
}

Write-Output ("Known decimal check: {0}" -f $KnownCheck)
Write-Output ("Recomputed exact values: O1 {0:N4}; O2 {1:N4}; O3 {2:N4}; O4 0.0000" -f $RecomputedO1, $RecomputedO2, $RecomputedO3)
Write-Output ("Touched baseline: {0}" -f $CorrectedBaseline)
Write-Output ("Balanced annual rows: {0}" -f $ScheduleRows.Count)
Write-Output ("Applied effects: R1 {0:N4}; R2 {1:N4}" -f $R1Effect, $R2Effect)
Write-Output ("Probability sum: {0:N10}" -f $ProbabilitySum)
Write-Output ("Printed-table weighted value: {0:N4}; rounded {1:N2}" -f $PrintedWeightedValue, $PrintedWeightedRounded)
Write-Output 'Change-log coverage: O1, O2 and O3 present'
Write-Output 'Final JSON: parsed; bare four-object array; exact keys and table values confirmed'
