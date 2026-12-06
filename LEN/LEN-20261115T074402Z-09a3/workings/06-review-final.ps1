$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Lennar (LEN) review-stage arithmetic and output-contract checks.
# Currency is USD millions except per-share values.

function D([string]$x) {
    [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture)
}

function Round2([decimal]$x) {
    [decimal]::Round($x, 2, [MidpointRounding]::AwayFromZero)
}

[decimal]$self = ((D '100') + (D '50') - (D '25')) / (D '5')
if ($self -ne (D '25')) { throw 'Decimal arithmetic self-test failed' }
Write-Output "SELF TEST: (100+50-25)/5=$self [PASS]"

# R1: reproduce the corrected TTM owner-cash bridge from the filed statement inputs.
[decimal]$netIncome = (D '2078.179') + (D '818.031') - (D '1587.942')
[decimal]$da = (D '134.310') + (D '104.610') - (D '99.326')
[decimal]$capex = (D '188.629') + (D '40.829') - (D '103.424')
[decimal]$rawWc = (D '2386.910') + (D '2282.956') - (D '3521.155')
[decimal]$warehouseFunding = (D '-140.648') + (D '-205.861') - (D '-67.111')
[decimal]$landBankFunding = (D '-564.055') + (D '-238.335') - (D '-479.167')
[decimal]$policyWc = $rawWc - $warehouseFunding - $landBankFunding
[decimal]$financialBorrowing = (D '1852.140') + (D '216.147') - (D '1291.341')
[decimal]$otherReinvestment = (D '-27.823') + (D '-94.761') - (D '-32.583')
[decimal]$ownerCash = $netIncome + $da - $capex - $policyWc - $otherReinvestment + $financialBorrowing

Write-Output "`nAPPLIED-FINDING CHECKS"
Write-Output ("R1: raw WC={0:N3}; warehouse={1:N3}; land-bank={2:N3}; policy WC={3:N3}; financial borrowing={4:N3}; owner cash={5:N3}" -f $rawWc,$warehouseFunding,$landBankFunding,$policyWc,$financialBorrowing,$ownerCash)
if ($policyWc -ne (D '1751.332') -or $financialBorrowing -ne (D '776.946') -or $ownerCash -ne (D '437.443')) {
    throw 'R1 recomputation mismatch'
}

# R5: reproduce the one-year, after-tax, present-value interest sensitivity.
[decimal]$r = (D '0.0515') + (D '0.0441')
[decimal]$shares = D '237.900239'
[decimal]$tax = D '0.25'
[decimal]$discount1 = (D '1') / ((D '1') + $r)
[decimal]$octoberInterest = (D '300')*(D '0.057') + (D '300')*(D '0.0595') + (D '40')*(D '0.055')
[decimal]$interestEffect = -$octoberInterest*((D '1')-$tax)*$discount1/$shares
[decimal]$weightedInterestEffect = ((D '0.27')+(D '0.50'))*$interestEffect
Write-Output ("R5 sensitivity: annual interest={0:N3}; O1/O2 PV effect={1:N8}; weighted effect={2:N8}" -f $octoberInterest,$interestEffect,$weightedInterestEffect)
if ((Round2 $interestEffect) -ne (D '-0.11') -or (Round2 $weightedInterestEffect) -ne (D '-0.08')) {
    throw 'R5 sensitivity mismatch'
}

# The final values were independently recreated from drivers in 04-refute-recompute.ps1.
# This check uses those exact values to test probability, display rounding, and weighted value.
$outcomes = @(
    [pscustomobject]@{ID='O1';Name='Manufacturing Flywheel';Probability=D '0.27';FairValue=D '178.74041958468395435524353959'},
    [pscustomobject]@{ID='O2';Name='Incentive Equilibrium';Probability=D '0.50';FairValue=D '59.17918434198191502728498013'},
    [pscustomobject]@{ID='O3';Name='Land-Bank Unwind';Probability=D '0.21';FairValue=D '0'},
    [pscustomobject]@{ID='O4';Name='Funding Break';Probability=D '0.02';FairValue=D '0'}
)

[decimal]$probabilitySum = D '0'
[decimal]$weightedExact = D '0'
[decimal]$weightedDisplayed = D '0'
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $weightedExact += $o.Probability*$o.FairValue
    $weightedDisplayed += $o.Probability*(Round2 $o.FairValue)
}

Write-Output "`nFINAL TABLE CHECK"
Write-Output ("Probability sum={0:N12}" -f $probabilitySum)
Write-Output ("Weighted from exact values={0:N12}; rounded={1:N2}" -f $weightedExact,(Round2 $weightedExact))
Write-Output ("Weighted from displayed values={0:N12}; rounded={1:N2}" -f $weightedDisplayed,(Round2 $weightedDisplayed))
if ([math]::Abs([double]($probabilitySum-(D '1'))) -gt 1e-9) { throw 'Probability sum is outside tolerance' }
if ((Round2 $weightedExact) -ne (D '77.85') -or (Round2 $weightedDisplayed) -ne (D '77.85')) {
    throw 'Weighted-value check failed'
}

$jsonText = @'
[
  {"name": "Manufacturing Flywheel", "probability": 0.27, "fair_value": 178.74},
  {"name": "Incentive Equilibrium", "probability": 0.50, "fair_value": 59.18},
  {"name": "Land-Bank Unwind", "probability": 0.21, "fair_value": 0.00},
  {"name": "Funding Break", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsedContainer = $jsonText | ConvertFrom-Json
$parsed = @()
foreach ($item in $parsedContainer) { $parsed += $item }
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON outcome count mismatch' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name)
    if (($keys -join ',') -ne 'name,probability,fair_value') { throw "JSON schema mismatch at index $i" }
    if ($parsed[$i].name -ne $outcomes[$i].Name -or
        (D ([string]$parsed[$i].probability)) -ne $outcomes[$i].Probability -or
        (D ([string]$parsed[$i].fair_value)) -ne (Round2 $outcomes[$i].FairValue)) {
        throw "JSON content mismatch at index $i"
    }
}
Write-Output ("JSON parse/schema/content={0} outcomes [PASS]" -f $parsed.Count)
