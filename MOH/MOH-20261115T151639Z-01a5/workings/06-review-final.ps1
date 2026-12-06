$ErrorActionPreference = 'Stop'

# MOH review-stage audit. Valuation date: 2026-11-15.
# Units: USD millions except per-share data.
# The Refute audit rebuilds statements from the Model driver register without
# reading modeled schedule rows. Import those audit functions and rerun only
# the outcomes changed by applied Refute/Compare findings.
$smoke = [decimal]7 / [decimal]4
if ($smoke -ne [decimal]1.75) { throw 'Decimal arithmetic smoke test failed.' }
$null = . .\04-refute-recompute.ps1

function D([string]$value) { [decimal]$value }

# R4 and C6 changed O1/O2 wording or conditions but did not change drivers.
$reviewO1 = Audit-Outcome $scenarios['O1']
$reviewO2 = Audit-Outcome $scenarios['O2']

# R1 changed O5's second event cash-flow date. Re-derive both receipts from
# their operating drivers and discount the second receipt for exactly 19/12
# years, from 2026-11-15 to the June 15, 2028 note maturity.
$reviewRate = D '0.0956'
$reviewShares = D '52.5'
$reviewExcessAssets = D '208'
$o5P1Revenue = D '43200'
$o5P1PretaxMargin = D '-0.03'
$o5P1TaxRate = D '0.255'
$o5P1DA = D '160'
$o5P1Capex = D '130'
$o5P1WC = D '300'
$o5P1Other = D '500'
$o5P1NetIncome = $o5P1Revenue * $o5P1PretaxMargin * ((D '1') - $o5P1TaxRate)
$o5P1OwnerCash = $o5P1NetIncome + $o5P1DA - $o5P1Capex - $o5P1WC - $o5P1Other

$o5P2Revenue = D '20000'
$o5P2PretaxMargin = D '-0.05'
$o5P2TaxRate = D '0.255'
$o5P2DA = D '70'
$o5P2Capex = D '50'
$o5P2WC = D '-200'
$o5P2Other = D '400'
$o5P2NetIncome = $o5P2Revenue * $o5P2PretaxMargin * ((D '1') - $o5P2TaxRate)
$o5P2OwnerCash = $o5P2NetIncome + $o5P2DA - $o5P2Capex - $o5P2WC - $o5P2Other

$o5P1Factor = (D '1') + $reviewRate
$o5OldP2Factor = $o5P1Factor * $o5P1Factor
$o5P2Factor = [decimal][math]::Pow([double]$o5P1Factor, ([double]19 / [double]12))
$o5OldUnfloored = ($o5P1OwnerCash / $o5P1Factor + $o5P2OwnerCash / $o5OldP2Factor + $reviewExcessAssets) / $reviewShares
$o5CorrectedUnfloored = ($o5P1OwnerCash / $o5P1Factor + $o5P2OwnerCash / $o5P2Factor + $reviewExcessAssets) / $reviewShares
$o5CorrectedValue = if ($o5CorrectedUnfloored -lt (D '0')) { D '0' } else { $o5CorrectedUnfloored }
$o5TimingEffect = $o5CorrectedUnfloored - $o5OldUnfloored

if ($o5P1OwnerCash -ne (D '-1735.52')) { throw 'O5 period-1 owner-cash rebuild failed.' }
if ($o5P2OwnerCash -ne (D '-925')) { throw 'O5 event-period owner-cash rebuild failed.' }
if ([decimal]::Round($o5OldUnfloored, 2) -ne (D '-40.89')) { throw 'O5 old value failed.' }
if ([decimal]::Round($o5CorrectedUnfloored, 2) -ne (D '-41.46')) { throw 'O5 corrected value failed.' }
if ([decimal]::Round($o5TimingEffect, 2) -ne (D '-0.57')) { throw 'O5 timing effect failed.' }

# Final table after Refute and Compare. Fair values are the required reported
# cents, so the reported weighted value is computed from these same values.
$finalOutcomes = @(
    [pscustomobject]@{ID='O1'; Name='Rate repair';          Probability=(D '0.44'); FairValue=(D '110.89')}
    [pscustomobject]@{ID='O2'; Name='Backlog compounding'; Probability=(D '0.20'); FairValue=(D '141.02')}
    [pscustomobject]@{ID='O3'; Name='Policy downsizing';   Probability=(D '0.22'); FairValue=(D '88.19')}
    [pscustomobject]@{ID='O4'; Name='Cost squeeze';        Probability=(D '0.12'); FairValue=(D '13.85')}
    [pscustomobject]@{ID='O5'; Name='Capital break';       Probability=(D '0.02'); FairValue=(D '0.00')}
)

$probabilityTotal = D '0'
$weightedFairValue = D '0'
foreach ($outcome in $finalOutcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.ID) -or [string]::IsNullOrWhiteSpace($outcome.Name)) {
        throw 'An outcome is missing an ID or name.'
    }
    $probabilityTotal += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
}
if ([math]::Abs([double]($probabilityTotal - (D '1'))) -gt 0.000000001) { throw 'Probability total failed.' }
if ([decimal]::Round($weightedFairValue, 2) -ne (D '98.06')) { throw 'Reported weighted value failed.' }
if ([decimal]::Round($reviewO1.Value, 2) -ne $finalOutcomes[0].FairValue) { throw 'O1 final value mismatch.' }
if ([decimal]::Round($reviewO2.Value, 2) -ne $finalOutcomes[1].FairValue) { throw 'O2 final value mismatch.' }
if ([decimal]::Round($o5CorrectedValue, 2) -ne $finalOutcomes[4].FairValue) { throw 'O5 final value mismatch.' }

# Every outcome changed by an applied Refute/Compare finding must have a prior
# change-log row with both before and after values.
$appliedChangeLog = @(
    [pscustomobject]@{Finding='R1'; ID='O5'; Before=(D '0.00'); After=(D '0.00')}
    [pscustomobject]@{Finding='R4'; ID='O1'; Before=(D '110.89'); After=(D '110.89')}
    [pscustomobject]@{Finding='R4'; ID='O2'; Before=(D '141.02'); After=(D '141.02')}
    [pscustomobject]@{Finding='C6'; ID='O2'; Before=(D '141.02'); After=(D '141.02')}
)
foreach ($id in @('O1','O2','O5')) {
    if (-not ($appliedChangeLog | Where-Object ID -eq $id)) { throw "Missing change-log row for $id." }
}

# Validate the final bare JSON's exact schema and values against the table.
$json = @'
[
  {"name": "Rate repair", "probability": 0.44, "fair_value": 110.89},
  {"name": "Backlog compounding", "probability": 0.20, "fair_value": 141.02},
  {"name": "Policy downsizing", "probability": 0.22, "fair_value": 88.19},
  {"name": "Cost squeeze", "probability": 0.12, "fair_value": 13.85},
  {"name": "Capital break", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $finalOutcomes.Count) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($propertyNames -join ',') -ne 'fair_value,name,probability') { throw "JSON schema mismatch at $i." }
    if ($parsed[$i].name -ne $finalOutcomes[$i].Name -or
        [decimal]$parsed[$i].probability -ne $finalOutcomes[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $finalOutcomes[$i].FairValue) {
        throw "JSON value mismatch at $i."
    }
}

Write-Output ('Decimal smoke test: {0}' -f $smoke)
Write-Output ('O1 rebuilt: value {0:N8}; explicit PV {1:N6}; terminal PV {2:N6}; terminal revenue {3:N3}; terminal owner cash {4:N3}' -f
    [double]$reviewO1.Value,[double]$reviewO1.PvExplicit,[double]$reviewO1.PvTerminal,[double]$reviewO1.TerminalRevenue,[double]$reviewO1.TerminalOwnerCash)
Write-Output ('O2 rebuilt: value {0:N8}; explicit PV {1:N6}; terminal PV {2:N6}; terminal revenue {3:N3}; terminal owner cash {4:N3}' -f
    [double]$reviewO2.Value,[double]$reviewO2.PvExplicit,[double]$reviewO2.PvTerminal,[double]$reviewO2.TerminalRevenue,[double]$reviewO2.TerminalOwnerCash)
Write-Output ('O5 P1: NI {0:N3}; D&A {1:N3}; capex {2:N3}; WC {3:N3}; other {4:N3}; owner cash {5:N3}; factor {6:N10}; PV {7:N3}' -f
    [double]$o5P1NetIncome,[double]$o5P1DA,[double]$o5P1Capex,[double]$o5P1WC,[double]$o5P1Other,[double]$o5P1OwnerCash,[double]$o5P1Factor,[double]($o5P1OwnerCash/$o5P1Factor))
Write-Output ('O5 June-2028 event: NI {0:N3}; D&A {1:N3}; capex {2:N3}; WC {3:N3}; other {4:N3}; owner cash {5:N3}; factor {6:N10}; PV {7:N3}' -f
    [double]$o5P2NetIncome,[double]$o5P2DA,[double]$o5P2Capex,[double]$o5P2WC,[double]$o5P2Other,[double]$o5P2OwnerCash,[double]$o5P2Factor,[double]($o5P2OwnerCash/$o5P2Factor))
Write-Output ('O5 old unfloored {0:N8}; corrected unfloored {1:N8}; signed effect {2:N8}; reported after floor {3:N2}' -f
    [double]$o5OldUnfloored,[double]$o5CorrectedUnfloored,[double]$o5TimingEffect,[double]$o5CorrectedValue)
Write-Output ('Probability total {0:N12}; weighted from displayed cents {1:N8}; rounded {2:N2}' -f
    [double]$probabilityTotal,[double]$weightedFairValue,[double]([decimal]::Round($weightedFairValue,2)))
Write-Output 'JSON parsed; exact schema and table-value match passed.'
Write-Output ('Retrieval timestamp: {0:yyyy-MM-dd HH:mm:ss zzz}' -f (Get-Date))
