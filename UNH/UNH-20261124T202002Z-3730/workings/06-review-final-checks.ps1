# UNH review-stage final table and JSON checks.
# USD per share unless stated otherwise. Uses [decimal] arithmetic.

$ErrorActionPreference = 'Stop'

# Final values as printed in the outcome table and outcomes.json.
$FinalOutcomes = @(
    [pscustomobject]@{ ID=1; Name='Integrated Recovery'; Probability=[decimal]0.40; FairValue=[decimal]491.62 },
    [pscustomobject]@{ ID=2; Name='Regulated Utility'; Probability=[decimal]0.35; FairValue=[decimal]296.99 },
    [pscustomobject]@{ ID=3; Name='Execution Relapse'; Probability=[decimal]0.20; FairValue=[decimal]182.38 },
    [pscustomobject]@{ ID=4; Name='Structural Separation'; Probability=[decimal]0.05; FairValue=[decimal]259.89 }
)

$ExpectedNames = @('Integrated Recovery','Regulated Utility','Execution Relapse','Structural Separation')
$RefuteBefore = [decimal[]]@(493.35,298.37,183.18,260.92)
$RefuteAfter = [decimal[]]@(491.62,296.99,182.38,259.89)

function Assert-Close([string]$Label,[decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance = [decimal]0.000000001) {
    [decimal]$difference = $Actual - $Expected
    if (($difference -gt $Tolerance) -or ($difference -lt -$Tolerance)) {
        throw "$Label failed: actual $Actual expected $Expected"
    }
}

# Known repeated-multiplication decimal check.
[decimal]$known = 1
$known *= 1.10
$known *= 1.10
Assert-Close 'Known decimal multiplication' $known 1.21

# Recompute all four outcomes from the refute-stage drivers and corrected timing.
. .\04-refute-recompute.ps1 | Out-Null

[decimal]$probabilitySum = 0
[decimal]$weightedFromPrinted = 0
for ($index=0; $index -lt $FinalOutcomes.Count; $index++) {
    $final = $FinalOutcomes[$index]
    $recomputed = $Review | Where-Object { $_.Id -eq $final.ID }
    if ($null -eq $recomputed) { throw "Missing recomputed outcome ID $($final.ID)" }
    if ($final.ID -ne ($index + 1)) { throw "ID sequence failed at index $index" }
    if ($final.Name -ne $ExpectedNames[$index]) { throw "Name failed for ID $($final.ID)" }
    if ([string]::IsNullOrWhiteSpace($final.Name)) { throw "Blank name for ID $($final.ID)" }
    if (($final.Probability * 20) -ne [decimal]::Truncate($final.Probability * 20)) {
        throw "Probability for ID $($final.ID) is not in 0.05 steps"
    }
    Assert-Close "Refute rounded value ID $($final.ID)" ([decimal]::Round($recomputed.Corrected.PerShare,2,[System.MidpointRounding]::AwayFromZero)) $final.FairValue
    Assert-Close "Refute change-log after ID $($final.ID)" $RefuteAfter[$index] $final.FairValue
    Assert-Close "Refute change-log before ID $($final.ID)" ([decimal]::Round($recomputed.Modeled.PerShare,2,[System.MidpointRounding]::AwayFromZero)) $RefuteBefore[$index]
    $probabilitySum += $final.Probability
    $weightedFromPrinted += $final.Probability * $final.FairValue
}
Assert-Close 'Probability sum' $probabilitySum 1

[decimal]$weightedRoundedHalfUp = [decimal]::Round($weightedFromPrinted,2,[System.MidpointRounding]::AwayFromZero)
Assert-Close 'Weighted printed sum' $weightedFromPrinted 350.065
Assert-Close 'Weighted fair value to cent' $weightedRoundedHalfUp 350.07

# Validate the exact final JSON shape and values.
$JsonText = @'
[
  {"name": "Integrated Recovery", "probability": 0.4, "fair_value": 491.62},
  {"name": "Regulated Utility", "probability": 0.35, "fair_value": 296.99},
  {"name": "Execution Relapse", "probability": 0.2, "fair_value": 182.38},
  {"name": "Structural Separation", "probability": 0.05, "fair_value": 259.89}
]
'@
$Parsed = $JsonText | ConvertFrom-Json
if ($Parsed.Count -ne $FinalOutcomes.Count) { throw 'JSON outcome count failed' }
for ($index=0; $index -lt $Parsed.Count; $index++) {
    $properties = @($Parsed[$index].PSObject.Properties.Name)
    if (($properties.Count -ne 3) -or ($properties -notcontains 'name') -or ($properties -notcontains 'probability') -or ($properties -notcontains 'fair_value')) {
        throw "JSON shape failed at index $index"
    }
    if ($Parsed[$index].name -ne $FinalOutcomes[$index].Name) { throw "JSON name failed at index $index" }
    Assert-Close "JSON probability index $index" ([decimal]$Parsed[$index].probability) $FinalOutcomes[$index].Probability
    Assert-Close "JSON value index $index" ([decimal]$Parsed[$index].fair_value) $FinalOutcomes[$index].FairValue
}

Write-Output ('PASS: outcomes={0}; probability={1:N2}; printed weighted sum={2:N3}; half-up cents={3:N2}; JSON shape and values match.' -f $FinalOutcomes.Count,$probabilitySum,$weightedFromPrinted,$weightedRoundedHalfUp)
foreach ($item in $Review) {
    Write-Output ('ID {0}: recomputed exact={1:N6}; printed={2:N2}; P1 revenue={3:N3}; P1 operating income={4:N3}; terminal value={5:N3}' -f $item.Id,$item.Corrected.PerShare,$FinalOutcomes[$item.Id-1].FairValue,$item.Corrected.Rows[0].Revenue,$item.Corrected.Rows[0].OperatingIncome,$item.Corrected.TerminalValue)
}
