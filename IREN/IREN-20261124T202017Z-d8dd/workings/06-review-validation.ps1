# Review-stage recomputation and final-table validation for IREN.
# USD millions except shares, probabilities, rates and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Final outcome-table inputs carried from the compare stage.
$FinalOutcomes = @(
    [pscustomobject]@{ Id='O1'; Name='Platform compounding'; Probability=[decimal]0.25; FairValue=[decimal]44.40 },
    [pscustomobject]@{ Id='O2'; Name='Contract harvest'; Probability=[decimal]0.40; FairValue=[decimal]0.00 },
    [pscustomobject]@{ Id='O3'; Name='Funding reset'; Probability=[decimal]0.20; FairValue=[decimal]0.00 },
    [pscustomobject]@{ Id='O4'; Name='Customer unwind'; Probability=[decimal]0.10; FairValue=[decimal]0.00 },
    [pscustomobject]@{ Id='O5'; Name='Restructuring'; Probability=[decimal]0.05; FairValue=[decimal]0.00 }
)

$ExpectedSensitivities = @(
    [pscustomobject]@{ Id='O1'; Minus100=[decimal]57.81; Plus100=[decimal]35.09; NoBorrowing=[decimal]21.26; Held=[decimal]23.51 },
    [pscustomobject]@{ Id='O2'; Minus100=[decimal]0.00; Plus100=[decimal]0.00; NoBorrowing=[decimal]0.00; Held=[decimal]0.00 },
    [pscustomobject]@{ Id='O3'; Minus100=[decimal]0.00; Plus100=[decimal]0.00; NoBorrowing=[decimal]0.00; Held=[decimal]0.00 },
    [pscustomobject]@{ Id='O4'; Minus100=[decimal]0.00; Plus100=[decimal]0.00; NoBorrowing=[decimal]0.00; Held=[decimal]0.00 }
)

$RequiredChangeLogEntries = @(
    [pscustomobject]@{ Document='04-refute.md'; Finding='R1'; Ids=@('O1','O2','O3','O4','O5') },
    [pscustomobject]@{ Document='04-refute.md'; Finding='R2'; Ids=@('O1','O2','O3','O4','O5') },
    [pscustomobject]@{ Document='04-refute.md'; Finding='R3'; Ids=@('O1','O2','O3','O4') },
    [pscustomobject]@{ Document='04-refute.md'; Finding='R4'; Ids=@('O2') },
    [pscustomobject]@{ Document='05-compare.md'; Finding='C7'; Ids=@('O2','O4') }
)

$JsonText = @'
[
  {"name": "Platform compounding", "probability": 0.25, "fair_value": 44.40},
  {"name": "Contract harvest", "probability": 0.40, "fair_value": 0.00},
  {"name": "Funding reset", "probability": 0.20, "fair_value": 0.00},
  {"name": "Customer unwind", "probability": 0.10, "fair_value": 0.00},
  {"name": "Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

function Get-RoundedCent([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Assert-Equal($Actual, $Expected, [string]$Label) {
    if ($Actual -ne $Expected) { throw "$Label mismatch: actual=$Actual expected=$Expected" }
}

# Small known decimal calculation required by the common policy.
[decimal]$Known = [decimal]100 / [decimal]1.10
Assert-Equal (Get-RoundedCent $Known) ([decimal]90.91) 'Known decimal check'

# Re-run the refute-stage forecast from its stated drivers. This invokes all ten
# annual periods, repeated-multiplication discount factors, terminal values,
# balance checks, sensitivities, and the restructuring recovery calculation.
$Recomputed = & {
    $null = . "$PSScriptRoot\04-refute-recompute.ps1"
    [pscustomobject]@{
        Corrected=$Corrected
        Sensitivities=$CorrectedSensitivities
        CorrectedWeighted=[decimal]$correctedWeighted
        CorrectedR=[decimal]$CorrectedR
        CorrectedExcessAssets=[decimal]$CorrectedExcessAssets
        Shares=[decimal]$Shares
        R1WeightedEffect=[decimal]$R1WeightedEffect
        R2WeightedEffect=[decimal]$R2WeightedEffect
        R3WeightedEffect=[decimal]$R3WeightedEffect
        R4WeightedEffect=[decimal]$R4WeightedEffect
        O5CorrectedUnfloored=[decimal]$O5CorrectedUnflooredPerShare
        O5CorrectedGrossRecovery=[decimal]$O5CorrectedGrossRecovery
    }
}

# Baseline components touched by the applied corrections.
Assert-Equal $Recomputed.CorrectedR ([decimal]0.0932) 'Corrected discount rate'
Assert-Equal $Recomputed.CorrectedExcessAssets ([decimal]3748) 'Corrected excess assets'
Assert-Equal $Recomputed.O5CorrectedGrossRecovery ([decimal]13289) 'O5 gross recovery'
if ($Recomputed.O5CorrectedUnfloored -ge 0) { throw 'O5 equity should be floored at zero' }

# Recomputed values, terminal-reinvestment identities and balance-sheet checks.
foreach ($outcome in $FinalOutcomes) {
    if ($outcome.Id -eq 'O5') {
        [decimal]$recomputedValue = 0
    } else {
        $result = $Recomputed.Corrected | Where-Object Id -eq $outcome.Id
        if ($null -eq $result) { throw "Missing recomputation for $($outcome.Id)" }
        [decimal]$recomputedValue = $result.Value
        Assert-Equal $result.ReinvestmentCheck ([decimal]0) "$($outcome.Id) terminal reinvestment"
        Assert-Equal $result.MaximumBalanceError ([decimal]0) "$($outcome.Id) balance sheet"
    }
    Assert-Equal (Get-RoundedCent $recomputedValue) $outcome.FairValue "$($outcome.Id) fair value"
}

$o2 = $Recomputed.Corrected | Where-Object Id -eq 'O2'
Assert-Equal ([decimal]$o2.Rows[0].Revenue) ([decimal]3525) 'O2 period-1 revenue timing'

# Recomputed sensitivity values agree with the refute and compare tables.
foreach ($expected in $ExpectedSensitivities) {
    $actual = $Recomputed.Sensitivities | Where-Object Id -eq $expected.Id
    if ($null -eq $actual) { throw "Missing sensitivity for $($expected.Id)" }
    Assert-Equal (Get-RoundedCent $actual.Minus100) $expected.Minus100 "$($expected.Id) minus 100 bp"
    Assert-Equal (Get-RoundedCent $actual.Plus100) $expected.Plus100 "$($expected.Id) plus 100 bp"
    Assert-Equal (Get-RoundedCent $actual.NoBorrowing) $expected.NoBorrowing "$($expected.Id) no borrowing"
    Assert-Equal (Get-RoundedCent $actual.Held) $expected.Held "$($expected.Id) pre-fade ratios"
}

# Final table completeness, probability granularity and sum.
[decimal]$ProbabilityTotal = 0
foreach ($outcome in $FinalOutcomes) {
    foreach ($property in @('Id','Name','Probability','FairValue')) {
        if ($null -eq $outcome.PSObject.Properties[$property]) { throw "$($outcome.Id) lacks $property" }
    }
    if (($outcome.Probability % [decimal]0.05) -ne 0) { throw "$($outcome.Id) probability is not a 0.05 step" }
    $ProbabilityTotal += $outcome.Probability
}
[decimal]$ProbabilityDifference = $ProbabilityTotal - [decimal]1
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]0.000000001) { throw "Probability sum outside tolerance: $ProbabilityTotal" }

# Every applied change is documented with a before-and-after arrow.
foreach ($required in $RequiredChangeLogEntries) {
    [string[]]$lines = Get-Content -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) $required.Document) -Encoding UTF8
    foreach ($id in $required.Ids) {
        [string]$prefix = "| $($required.Finding) | $id |"
        [string[]]$matches = @($lines | Where-Object { $_.StartsWith($prefix) -and $_.Contains([string][char]0x2192) })
        if ($matches.Count -ne 1) { throw "Expected one change-log entry for $($required.Finding)/$id; found $($matches.Count)" }
    }
}

# Weighted value is recomputed from the displayed cents, as required.
[decimal]$WeightedFromPrinted = 0
foreach ($outcome in $FinalOutcomes) { $WeightedFromPrinted += $outcome.Probability * $outcome.FairValue }
Assert-Equal (Get-RoundedCent $WeightedFromPrinted) ([decimal]11.10) 'Weighted value from printed table'
Assert-Equal (Get-RoundedCent $Recomputed.CorrectedWeighted) ([decimal]11.10) 'Weighted value from full-precision recomputation'

# Exact bare-array JSON schema and exact agreement with the displayed table.
$ParsedJson = @()
foreach ($jsonItem in ($JsonText | ConvertFrom-Json)) { $ParsedJson += $jsonItem }
Assert-Equal $ParsedJson.Count $FinalOutcomes.Count 'JSON outcome count'
for ($i = 0; $i -lt $FinalOutcomes.Count; $i++) {
    [string[]]$propertyNames = @($ParsedJson[$i].PSObject.Properties.Name | Sort-Object)
    Assert-Equal ($propertyNames -join ',') 'fair_value,name,probability' "JSON properties at index $i"
    Assert-Equal ([string]$ParsedJson[$i].name) $FinalOutcomes[$i].Name "JSON name at index $i"
    Assert-Equal ([decimal]$ParsedJson[$i].probability) $FinalOutcomes[$i].Probability "JSON probability at index $i"
    Assert-Equal ([decimal]$ParsedJson[$i].fair_value) $FinalOutcomes[$i].FairValue "JSON fair value at index $i"
}

Write-Output ("Known check={0:N12}" -f $Known)
Write-Output ("Probability total={0}; tolerance difference={1}" -f $ProbabilityTotal,$ProbabilityDifference)
Write-Output ("Corrected r={0:P2}; excess assets={1:N0}; diluted shares={2:N3}" -f $Recomputed.CorrectedR,$Recomputed.CorrectedExcessAssets,$Recomputed.Shares)
foreach ($outcome in $FinalOutcomes) {
    if ($outcome.Id -eq 'O5') {
        Write-Output ("{0}: recomputed=0.000000; unfloored={1:N6}; printed={2:N2}" -f $outcome.Id,$Recomputed.O5CorrectedUnfloored,$outcome.FairValue)
    } else {
        $result = $Recomputed.Corrected | Where-Object Id -eq $outcome.Id
        Write-Output ("{0}: recomputed={1:N6}; unfloored={2:N6}; printed={3:N2}; terminal={4:N2}; balance error={5}; reinvestment error={6}" -f $outcome.Id,$result.Value,$result.Unfloored,$outcome.FairValue,$result.TerminalValue,$result.MaximumBalanceError,$result.ReinvestmentCheck)
    }
}
Write-Output ("Finding effects: R1={0:N6}; R2={1:N6}; R3={2:N6}; R4={3:N6}" -f $Recomputed.R1WeightedEffect,$Recomputed.R2WeightedEffect,$Recomputed.R3WeightedEffect,$Recomputed.R4WeightedEffect)
Write-Output ("Weighted full precision={0:N6}; weighted from printed cents={1:N6}; displayed={2:N2}" -f $Recomputed.CorrectedWeighted,$WeightedFromPrinted,(Get-RoundedCent $WeightedFromPrinted))
Write-Output 'Change logs=valid; sensitivities=valid; JSON parse/schema/table match=valid; review fixes=none'
