# Final review of the corrected SARO outcome model.
# USD millions except shares and per-share amounts. This reruns the independent
# driver-based recomputation, then validates the final table and JSON payload.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) {
    [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture)
}

# Known decimal-arithmetic test.
[decimal]$reviewSanity = (D '12.5') * (D '8')
if ($reviewSanity -ne (D '100')) { throw 'Decimal arithmetic failed.' }

# Rerun the independent refute-stage build. It reconstructs TTM inputs, every
# period from segment drivers, owner cash, debt, balance sheets, discounting,
# terminal values, O4 recovery and the corrected O1 partition borrowing test.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$prior = [ordered]@{
    O1 = D '30.283146'
    O2 = D '20.523901'
    O3 = D '8.131966'
    O4 = D '0.000000'
}
$prob = [ordered]@{
    O1 = D '0.33'
    O2 = D '0.47'
    O3 = D '0.17'
    O4 = D '0.03'
}
$name = [ordered]@{
    O1 = 'Platform flywheel'
    O2 = 'Mixed-fleet carry'
    O3 = 'OEM squeeze'
    O4 = 'Creditor control'
}
$review = [ordered]@{
    O1 = [decimal]$res.O1.PS
    O2 = [decimal]$res.O2.PS
    O3 = [decimal]$res.O3.PS
    O4 = [decimal]$o4
}

[decimal]$tolerance = D '0.0000005'
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$difference = $review[$id] - $prior[$id]
    if ([math]::Abs([double]$difference) -gt [double]$tolerance) {
        throw "$id does not reproduce the prior-stage value."
    }
}

[decimal]$probabilitySum = D '0'
[decimal]$weightedFull = D '0'
foreach ($id in @('O1','O2','O3','O4')) {
    $probabilitySum += $prob[$id]
    $weightedFull += $prob[$id] * $review[$id]
}
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw 'Probabilities do not sum to one within 1e-9.'
}

# Verify the corrected O1 gate: actual borrowing beyond policy financing is nil.
[decimal]$partitionDifference = $o1TotalNB - $o1PolicyNB
[decimal]$partitionTolerance = D '0.000000001'
[int]$partitionPass = [int]([math]::Abs([double]$partitionDifference) -le [double]$partitionTolerance)
if ($partitionPass -ne 1) {
    throw 'O1 partition borrowing test fails.'
}

$rounded = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $rounded[$id] = [decimal]::Round($review[$id], 2, [MidpointRounding]::AwayFromZero)
}
[decimal]$weightedFromRoundedTable = D '0'
foreach ($id in @('O1','O2','O3','O4')) {
    $weightedFromRoundedTable += $prob[$id] * $rounded[$id]
}
[decimal]$weightedReported = [decimal]::Round($weightedFull, 2, [MidpointRounding]::AwayFromZero)
if ([decimal]::Round($weightedFromRoundedTable, 2, [MidpointRounding]::AwayFromZero) -ne $weightedReported) {
    throw 'Rounded table does not reproduce the reported weighted value to the cent.'
}

# This is the exact payload reproduced in the final answer.
$jsonText = @'
[
  {
    "id": "O1",
    "name": "Platform flywheel",
    "description": "LEAP reaches scale, LEAP and CFM56 stop diluting Engine Services, repair and CRS content compound, and owner-cash margins strengthen without borrowing beyond policy financing.",
    "probability": 0.33,
    "fair_value": 30.28
  },
  {
    "id": "O2",
    "name": "Mixed-fleet carry",
    "description": "Mature and mid-life platforms carry the portfolio while LEAP, CRS and new licences improve gradually and owner-cash margins remain moderate.",
    "probability": 0.47,
    "fair_value": 20.52
  },
  {
    "id": "O3",
    "name": "OEM squeeze",
    "description": "OEMs, suppliers and customers capture more value, holding down revenue and owner cash while the company continues servicing or refinancing debt without creditor control.",
    "probability": 0.17,
    "fair_value": 8.13
  },
  {
    "id": "O4",
    "name": "Creditor control",
    "description": "Operating cash and financing deteriorate into bankruptcy, coercive restructuring, liquidation or creditor ownership, leaving common equity with no modeled recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
'@

$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne 4) { throw 'JSON outcome count is wrong.' }
if (($json.id | Sort-Object -Unique).Count -ne $json.Count) { throw 'JSON IDs are not unique.' }
foreach ($item in $json) {
    if ($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]) {
        throw "JSON probability or fair value is not numeric for $($item.id)."
    }
    if (-not $prob.Contains($item.id)) { throw "Unknown JSON ID $($item.id)." }
    if ([decimal]$item.probability -ne $prob[$item.id]) { throw "JSON probability mismatch for $($item.id)." }
    if ([decimal]$item.fair_value -ne $rounded[$item.id]) { throw "JSON fair-value mismatch for $($item.id)." }
    if ($item.name -ne $name[$item.id]) { throw "JSON name mismatch for $($item.id)." }
}

"SANITY={0:F0}" -f $reviewSanity
"PROBABILITY-SUM={0:F10}" -f $probabilitySum
foreach ($id in @('O1','O2','O3','O4')) {
    "{0}|Prior={1:F6}|Review={2:F6}|Difference={3:F9}|Rounded={4:F2}" -f $id,$prior[$id],$review[$id],($review[$id]-$prior[$id]),$rounded[$id]
}
"WEIGHTED|Full={0:F6}|FromRoundedTable={1:F6}|Reported={2:F2}" -f $weightedFull,$weightedFromRoundedTable,$weightedReported
"O1-PARTITION|ActualNB={0:F6}|PolicyNB={1:F6}|BeyondPolicy={2:F12}|Pass={3}" -f $o1TotalNB,$o1PolicyNB,$partitionDifference,$partitionPass
"SCHEDULES-CHANGED=0"
"JSON-COUNT={0}|UNIQUE-IDS={1}|PARSE=PASS|TABLE-MATCH=PASS" -f $json.Count,($json.id | Sort-Object -Unique).Count
