# Inputs: final outcome set left by the Compare stage.
$Tolerance = [decimal]'0.000000001'
$Outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Open Standard';        Probability = [decimal]'0.20'; SourceFairValue = [decimal]'521.735' },
    [pscustomobject]@{ ID = 'O2'; Name = 'Design-In Harvest';    Probability = [decimal]'0.45'; SourceFairValue = [decimal]'318.530' },
    [pscustomobject]@{ ID = 'O3'; Name = 'Silicon Displacement'; Probability = [decimal]'0.15'; SourceFairValue = [decimal]'125.045' },
    [pscustomobject]@{ ID = 'O4'; Name = 'Software Escape';      Probability = [decimal]'0.10'; SourceFairValue = [decimal]'247.077' },
    [pscustomobject]@{ ID = 'O5'; Name = 'Financing Unwind';     Probability = [decimal]'0.07'; SourceFairValue = [decimal]'144.385' },
    [pscustomobject]@{ ID = 'O6'; Name = 'Restructuring';        Probability = [decimal]'0.03'; SourceFairValue = [decimal]'0.000' }
)
$AppliedFindingEffects = @([decimal]'0.000', [decimal]'0.000')
$ChangedOutcomeCount = 0
$ChangeLogRowCount = 0
$SensitivityRowCount = 0

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Get-AbsDecimal([decimal]$Value) {
    if ($Value -lt [decimal]'0') {
        return -$Value
    }
    return $Value
}

# Small known calculation check. Division is decimal arithmetic in PowerShell.
$Known = [decimal]'100' / [decimal]'1.10'
if ((Get-AbsDecimal ($Known - [decimal]'90.90909090909090909090909091')) -gt $Tolerance) {
    throw 'Known decimal calculation failed.'
}
Write-Output ("KNOWN | 100/1.10={0:N12}" -f $Known)

$ProbabilityTotal = [decimal]'0'
$WeightedSource = [decimal]'0'
$WeightedPrinted = [decimal]'0'
$Ids = @{}
$Names = @{}
$PrintedOutcomes = @()

foreach ($Outcome in $Outcomes) {
    if ([string]::IsNullOrWhiteSpace($Outcome.ID) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) {
        throw 'Every outcome must have a non-empty ID and name.'
    }
    if ($Ids.ContainsKey($Outcome.ID) -or $Names.ContainsKey($Outcome.Name)) {
        throw 'Outcome IDs and names must be unique.'
    }
    $Ids[$Outcome.ID] = $true
    $Names[$Outcome.Name] = $true
    if ($Outcome.Probability -lt [decimal]'0' -or $Outcome.Probability -gt [decimal]'1') {
        throw "Invalid probability for $($Outcome.ID)."
    }
    if ($Outcome.Probability -ge [decimal]'0.10') {
        if ((($Outcome.Probability * [decimal]'100') % [decimal]'5') -ne [decimal]'0') {
            throw "Probability for $($Outcome.ID) is not in 0.05 steps."
        }
    }
    else {
        if ((($Outcome.Probability * [decimal]'100') % [decimal]'1') -ne [decimal]'0') {
            throw "Probability for unlikely outcome $($Outcome.ID) is finer than 0.01."
        }
    }
    if ($Outcome.SourceFairValue -lt [decimal]'0') {
        throw "Negative floored fair value for $($Outcome.ID)."
    }

    $FairValueCents = Round-Cents $Outcome.SourceFairValue
    $ProbabilityTotal += $Outcome.Probability
    $WeightedSource += $Outcome.Probability * $Outcome.SourceFairValue
    $WeightedPrinted += $Outcome.Probability * $FairValueCents
    $PrintedOutcomes += [pscustomobject]@{
        name = $Outcome.Name
        probability = $Outcome.Probability
        fair_value = $FairValueCents
    }
    Write-Output ("OUTCOME {0} | probability={1:N2} | source={2:N3} | printed={3:N2}" -f $Outcome.ID, $Outcome.Probability, $Outcome.SourceFairValue, $FairValueCents)
}

if ((Get-AbsDecimal ($ProbabilityTotal - [decimal]'1')) -gt $Tolerance) {
    throw "Probabilities sum to $ProbabilityTotal, not 1."
}
if ($ChangedOutcomeCount -ne $ChangeLogRowCount -or $ChangedOutcomeCount -ne $SensitivityRowCount) {
    throw 'Changed outcomes, change-log rows, and sensitivity rows do not reconcile.'
}
if (($AppliedFindingEffects | Where-Object { $_ -ne [decimal]'0' }).Count -ne 0) {
    throw 'An applied zero-value finding has a non-zero effect.'
}

$Json = $PrintedOutcomes | ConvertTo-Json -Compress
$Parsed = $Json | ConvertFrom-Json
if (@($Parsed).Count -ne $Outcomes.Count) {
    throw 'JSON outcome count differs from the table.'
}
$ExpectedProperties = 'fair_value,name,probability'
for ($i = 0; $i -lt $Outcomes.Count; $i++) {
    $ActualProperties = (@($Parsed[$i].PSObject.Properties.Name) | Sort-Object) -join ','
    if ($ActualProperties -ne $ExpectedProperties) {
        throw "JSON object $i does not have exactly the required fields."
    }
    if ($Parsed[$i].name -ne $PrintedOutcomes[$i].name -or
        [decimal]$Parsed[$i].probability -ne $PrintedOutcomes[$i].probability -or
        [decimal]$Parsed[$i].fair_value -ne $PrintedOutcomes[$i].fair_value) {
        throw "JSON object $i does not match the printed table."
    }
}

Write-Output ("TOTAL | probability={0:N12} | within 1e-9={1}" -f $ProbabilityTotal, ((Get-AbsDecimal ($ProbabilityTotal - [decimal]'1')) -le $Tolerance))
Write-Output ("WEIGHTED | source precision={0:N4} | source rounded={1:N2} | printed-table precision={2:N4} | printed-table rounded={3:N2}" -f $WeightedSource, (Round-Cents $WeightedSource), $WeightedPrinted, (Round-Cents $WeightedPrinted))
Write-Output ("RECONCILIATION | changed outcomes={0} | change-log rows={1} | sensitivity rows={2}" -f $ChangedOutcomeCount, $ChangeLogRowCount, $SensitivityRowCount)
Write-Output ("JSON | parses=True | exact fields=True | exact table match=True | {0}" -f $Json)
