# BBWI stage 06 review. USD millions except per-share amounts.
# Rebuilds the final outcomes from the stage 04 independently reconstructed drivers,
# then tests the cents-level outcome artifact and its JSON serialization.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import the independently reconstructed drivers and valuation functions while
# suppressing that script's report output.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

function Round-Cents([decimal]$value) {
    [math]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

# Known decimal-arithmetic test required by the common policy.
if (((D '1.25') + (D '2.75')) -ne (D '4.00')) {
    throw 'Decimal arithmetic test failed'
}

$names = [ordered]@{
    O1 = 'Marketplace Renewal'
    O2 = 'Cost-Led Plateau'
    O3 = 'Channel Dilution'
    O4 = 'Brand Rejection'
    O5 = 'Debt Restructuring'
}

$final = @()
$recomputed = Build-Outcomes $true
foreach ($outcome in $recomputed) {
    $valuation = Value-Outcome $outcome
    $final += [pscustomobject]@{
        Id = $outcome.Id
        Name = $names[$outcome.Id]
        Probability = $outcome.P
        UnroundedValue = $valuation.PerShare
        FairValue = Round-Cents $valuation.PerShare
    }
}

$o5 = Value-O5 $true
$final += [pscustomobject]@{
    Id = 'O5'
    Name = $names['O5']
    Probability = D '0.02'
    UnroundedValue = $o5.PerShare
    FairValue = Round-Cents $o5.PerShare
}

[decimal]$probabilitySum = ($final | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 0.000000001) {
    throw "Probability sum failed: $probabilitySum"
}
if (($final.Id | Select-Object -Unique).Count -ne $final.Count) {
    throw 'Outcome IDs are not unique'
}
if (@($final | Where-Object { [string]::IsNullOrWhiteSpace($_.Id) -or [string]::IsNullOrWhiteSpace($_.Name) }).Count -ne 0) {
    throw 'Outcome ID/name completeness failed'
}

[decimal]$unroundedWeighted = 0
[decimal]$artifactWeighted = 0
foreach ($outcome in $final) {
    $unroundedWeighted += $outcome.Probability * $outcome.UnroundedValue
    $artifactWeighted += $outcome.Probability * $outcome.FairValue
}
[decimal]$artifactWeightedCents = Round-Cents $artifactWeighted

# The final runner artifact must repeat the cents-level outcome table exactly.
$json = @'
[
  {"name": "Marketplace Renewal", "probability": 0.25, "fair_value": 53.01},
  {"name": "Cost-Led Plateau", "probability": 0.44, "fair_value": 32.82},
  {"name": "Channel Dilution", "probability": 0.21, "fair_value": 19.52},
  {"name": "Brand Rejection", "probability": 0.08, "fair_value": 4.63},
  {"name": "Debt Restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@

$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $final.Count) { throw 'JSON outcome count failed' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $properties = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') {
        throw "JSON property form failed at index $i"
    }
    if ($parsed[$i].name -ne $final[$i].Name -or
        (D ([string]$parsed[$i].probability)) -ne $final[$i].Probability -or
        (D ([string]$parsed[$i].fair_value)) -ne $final[$i].FairValue) {
        throw "JSON/table mismatch at index $i"
    }
}

# Reproduce every applied refute-stage correction from its recorded inputs.
[decimal]$guideLow = (D '7291') * (1 - (D '0.04'))
[decimal]$guideHigh = (D '7291') * (1 - (D '0.025'))
[decimal]$guideMid = ($guideLow + $guideHigh) / 2
[decimal]$cleanMargin = (D '0.137') - ((D '80') / $guideMid)
[decimal]$grossOperatingAssets = (D '154') + (D '883') + (D '138') + (D '1106') +
    (D '1012') + (D '628') + (D '165') + (D '53')

$beforeGuideFix = Build-Outcomes $false
[decimal]$r1WeightedEffect = 0
$r1Effects = @()
foreach ($outcome in $recomputed | Where-Object { $_.Id -ne 'O1' }) {
    $oldOutcome = $beforeGuideFix | Where-Object { $_.Id -eq $outcome.Id }
    [decimal]$effect = (Value-Outcome $outcome).PerShare - (Value-Outcome $oldOutcome).PerShare
    $r1WeightedEffect += $outcome.P * $effect
    $r1Effects += [pscustomobject]@{ Id = $outcome.Id; Effect = $effect }
}
$o5BeforeGuideFix = Value-O5 $false
[decimal]$o5Effect = $o5.PerShare - $o5BeforeGuideFix.PerShare
$r1WeightedEffect += (D '0.02') * $o5Effect
$r1Effects += [pscustomobject]@{ Id = 'O5'; Effect = $o5Effect }

Write-Output 'KNOWN_TEST=1.25+2.75=4.00'
foreach ($outcome in $final) {
    Write-Output ("OUTCOME {0}: probability={1}; unrounded={2:N8}; fair_value={3:N2}" -f $outcome.Id,$outcome.Probability,$outcome.UnroundedValue,$outcome.FairValue)
}
Write-Output ("PROBABILITY_SUM={0}" -f $probabilitySum)
Write-Output ("WEIGHTED_UNROUNDED_SCHEDULES={0:N8}" -f $unroundedWeighted)
Write-Output ("WEIGHTED_CENTS_ARTIFACT_RAW={0:N8}; WEIGHTED_CENTS_ARTIFACT_ROUNDED={1:N2}" -f $artifactWeighted,$artifactWeightedCents)
Write-Output ("R1_GUIDE: low={0:N4}; high={1:N4}; midpoint={2:N4}" -f $guideLow,$guideHigh,$guideMid)
foreach ($effectRow in $r1Effects) {
    Write-Output ("R1_EFFECT {0}={1:N8}" -f $effectRow.Id,$effectRow.Effect)
}
Write-Output ("R1_WEIGHTED_EFFECT={0:N8}" -f $r1WeightedEffect)
Write-Output ("R2_CLEAN_GUIDANCE_MARGIN={0:P8}" -f $cleanMargin)
Write-Output ("R3_GROSS_OPERATING_ASSETS={0:N0}" -f $grossOperatingAssets)
Write-Output ("O5_UNFLOORED={0:N8}" -f $o5.Unfloored)
Write-Output 'JSON_PARSE_AND_MATCH=PASS'
