[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Final refutation table, in current Nasdaq common shares.
$outcomes = @(
    [pscustomobject]@{ Name='Scaled Subscription'; Probability=0.50d; Value=62.79d }
    [pscustomobject]@{ Name='Distribution Platform'; Probability=0.25d; Value=83.54d }
    [pscustomobject]@{ Name='Scale Erosion'; Probability=0.20d; Value=23.66d }
    [pscustomobject]@{ Name='Regulatory Fragmentation'; Probability=0.04d; Value=28.87d }
    [pscustomobject]@{ Name='Creditor Restructuring'; Probability=0.01d; Value=0.00d }
)
$requiredAnnualMarketReturn = 0.09d
$regularSessionClose = 57.99d
$sessionDate = [datetime]'2026-12-04'

if (0.50d * 10.00d -ne 5.00d) { throw 'Decimal calculation check failed.' }

$probability = 0d
$fairValue = 0d
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($probability -ne 1d) { throw 'Scenario probabilities must sum to one.' }

$publishedRefutation = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md') -Raw
$tables = [regex]::Matches($publishedRefutation, '(?s)```json\s*([^`]+?)\s*```')
if ($tables.Count -lt 1) { throw 'The refutation does not contain an outcome table.' }
$refutationOutcomes = $tables[$tables.Count-1].Groups[1].Value | ConvertFrom-Json
if ($refutationOutcomes.Count -ne $outcomes.Count) { throw 'Unexpected outcome count.' }
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $expected = $refutationOutcomes[$i]
    $current = $outcomes[$i]
    if ($current.Name -cne $expected.name -or $current.Probability -ne [decimal]$expected.probability -or $current.Value -ne [decimal]$expected.fair_value) {
        throw "Refutation mismatch for $($current.Name)."
    }
}

$outcomes | Format-Table -AutoSize
'Weighted value {0:F4}; whole-dollar report value {1:F0}.' -f $fairValue,[math]::Round($fairValue,0,[MidpointRounding]::AwayFromZero)
'Market rate {0:P1}; regular close {1:F2} on {2:yyyy-MM-dd}, reported as {3:F0}.' -f $requiredAnnualMarketReturn,$regularSessionClose,$sessionDate,[math]::Round($regularSessionClose,0,[MidpointRounding]::AwayFromZero)
