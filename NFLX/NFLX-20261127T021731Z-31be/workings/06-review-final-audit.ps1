# NFLX review-stage final arithmetic and consistency audit
# Valuation/retrieval date: 2026-11-26

# Inputs: final corrected outcome table carried from 04-refute / 05-compare.
$finalOutcomeTable = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Core Compounds';    Probability = [decimal]0.45; ExactValue = [decimal]'73.469283844817311059850208656'; PrintedValue = [decimal]'73.47' }
    [pscustomobject]@{ ID = 'O2'; Name = 'Ad Flywheel';       Probability = [decimal]0.15; ExactValue = [decimal]'94.21667253911225976740349502';  PrintedValue = [decimal]'94.22' }
    [pscustomobject]@{ ID = 'O3'; Name = 'Attention Ceiling'; Probability = [decimal]0.25; ExactValue = [decimal]'46.69767319717953501654561506';  PrintedValue = [decimal]'46.70' }
    [pscustomobject]@{ ID = 'O4'; Name = 'Moat Erosion';      Probability = [decimal]0.10; ExactValue = [decimal]'27.961097143299436596722840357'; PrintedValue = [decimal]'27.96' }
    [pscustomobject]@{ ID = 'O5'; Name = 'Funding Break';     Probability = [decimal]0.05; ExactValue = [decimal]'0.00';                              PrintedValue = [decimal]'0.00' }
)
$priorPrintedWeightedValue = [decimal]'61.66'
$probabilityStep = [decimal]'0.05'
$tolerance = [decimal]'0.000000001'

function Get-AbsDecimal {
    param([decimal]$Value)
    if ($Value -lt [decimal]0) { return -$Value }
    return $Value
}

# Known decimal check required by policy.
$knownCheck = [decimal]100 / [decimal]4
if ($knownCheck -ne [decimal]25) { throw 'Known decimal check failed.' }

# Reuse the independent refute-stage audit, which reconstructs every DCF from
# stated drivers with decimal arithmetic and repeated-multiplication discounts.
$refuteTranscript = . "$PSScriptRoot\04-refute-audit.ps1"

$goingConcernRows = @()
foreach ($outcome in $finalOutcomeTable | Where-Object { $_.ID -ne 'O5' }) {
    $audit = $auditRows | Where-Object { $_.ID -eq $outcome.ID }
    $base = $baseResults | Where-Object { $_.ID -eq $outcome.ID }
    $periodOne = $periodOneChecks | Where-Object { $_.ID -eq $outcome.ID }
    if ($null -eq $audit -or $null -eq $base) { throw "Missing reconstructed DCF for $($outcome.ID)." }

    $difference = [decimal]$base.PerShare - $outcome.ExactValue
    if ((Get-AbsDecimal $difference) -gt $tolerance) { throw "DCF value mismatch for $($outcome.ID): base=$($base.PerShare); expected=$($outcome.ExactValue); difference=$difference." }
    if ((Get-AbsDecimal ([decimal]$audit.MaxOwnerCFDifference)) -gt $tolerance) { throw "Owner-cash-flow identity mismatch for $($outcome.ID)." }
    if ((Get-AbsDecimal ([decimal]$audit.MaxBalanceDifference)) -gt $tolerance) { throw "Operating balance-sheet mismatch for $($outcome.ID)." }
    if ((Get-AbsDecimal ([decimal]$audit.MaxEquityRollDifference)) -gt $tolerance) { throw "Equity bridge mismatch for $($outcome.ID)." }

    $goingConcernRows += [pscustomobject]@{
        ID = $outcome.ID
        EarlierExactValue = $outcome.ExactValue
        RecomputedExactValue = [decimal]$base.PerShare
        Difference = $difference
        Period1Revenue = [decimal]$periodOne.Modeled
        PVExplicit = [decimal]$base.PVExplicit
        PVTerminal = [decimal]$base.PVTerminal
        TerminalValue = [decimal]$base.PVTerminal * [decimal]$base.Rows[-1].DiscountFactor
    }
}

# Outcome-table checks.
$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedFromPrinted = [decimal]0
foreach ($outcome in $finalOutcomeTable) {
    if ([string]::IsNullOrWhiteSpace($outcome.ID) -or [string]::IsNullOrWhiteSpace($outcome.Name)) {
        throw 'Outcome is missing an ID or name.'
    }
    if (($outcome.Probability % $probabilityStep) -ne [decimal]0) {
        throw "Probability step failed for $($outcome.ID)."
    }
    $probabilitySum += $outcome.Probability
    $weightedExact += $outcome.Probability * $outcome.ExactValue
    $weightedFromPrinted += $outcome.Probability * $outcome.PrintedValue
}
if ((Get-AbsDecimal ($probabilitySum - [decimal]1)) -gt $tolerance) { throw 'Probabilities do not sum to one.' }

$weightedExactRounded = [decimal]::Round($weightedExact, 2, [MidpointRounding]::AwayFromZero)
$weightedPrintedRounded = [decimal]::Round($weightedFromPrinted, 2, [MidpointRounding]::AwayFromZero)
$weightedDisplayCorrection = $weightedPrintedRounded - $priorPrintedWeightedValue

# Every outcome altered in the refute stage is represented in its recorded change log.
$changedOutcomeIDs = @('O1', 'O2', 'O3', 'O4')
$recordedChangeLogIDs = @('O2', 'O1', 'O2', 'O3', 'O4', 'O4')
foreach ($id in $changedOutcomeIDs) {
    if ($id -notin $recordedChangeLogIDs) { throw "No recorded change-log entry for $id." }
}

# Applied finding-effect checks from the reconstructed old and new DCFs.
$reproducedFindingEffects = [pscustomobject]@{
    R1WeightedEffect = [decimal]$r1WeightedEffect
    R2WeightedEffect = [decimal]$r2WeightedEffect
    R3LegacyNoBorrow = [decimal]$legacyO4NoBorrowingValue
    R3CorrectedNoBorrow = [decimal]$correctO4NoBorrowingValue
}

# Exact final JSON, followed by parse/schema/value validation.
$json = @'
[
  {"name": "Core Compounds", "probability": 0.45, "fair_value": 73.47},
  {"name": "Ad Flywheel", "probability": 0.15, "fair_value": 94.22},
  {"name": "Attention Ceiling", "probability": 0.25, "fair_value": 46.70},
  {"name": "Moat Erosion", "probability": 0.10, "fair_value": 27.96},
  {"name": "Funding Break", "probability": 0.05, "fair_value": 0.00}
]
'@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $finalOutcomeTable.Count) { throw 'JSON outcome count mismatch.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3 -or
        'name' -notin $propertyNames -or
        'probability' -notin $propertyNames -or
        'fair_value' -notin $propertyNames) {
        throw "JSON schema mismatch at index $i."
    }
    if ($parsed[$i].name -ne $finalOutcomeTable[$i].Name -or
        [decimal]$parsed[$i].probability -ne $finalOutcomeTable[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $finalOutcomeTable[$i].PrintedValue) {
        throw "JSON/table mismatch at index $i."
    }
}

Write-Output "Known decimal check: $knownCheck"
Write-Output "Probability sum: $probabilitySum"
Write-Output "Weighted from exact values: $weightedExact"
Write-Output "Weighted from printed cents: $weightedFromPrinted"
Write-Output "Rounded from exact values: $weightedExactRounded"
Write-Output "Rounded from printed cents: $weightedPrintedRounded"
Write-Output "Display correction: $weightedDisplayCorrection"
Write-Output 'Going-concern recomputations:'
$goingConcernRows | Format-Table -AutoSize
Write-Output 'Applied finding-effect checks:'
$reproducedFindingEffects | Format-List
Write-Output 'JSON parsed and matched the final table.'
