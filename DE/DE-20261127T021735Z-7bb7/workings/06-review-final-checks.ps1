# Deere & Company final review checks
# All monetary figures are USD millions except per-share values.
# All calculations use [decimal]. No discounting is required because the only
# applied change after the model stage was O5's immediate recovery waterfall.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D {
    param([Parameter(Mandatory = $true)][string]$Value)
    return [decimal]::Parse($Value, [System.Globalization.CultureInfo]::InvariantCulture)
}

function Fmt {
    param([decimal]$Value, [int]$Places = 2)
    return [decimal]::Round($Value, $Places).ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture)
}

# -------------------- Inputs --------------------
$shares = D '270.6'

# O5 corrected consolidated asset categories and recovery rates.
$o5Assets = @{
    CashAndSecurities = D '8535'
    ReceivablesAndFinanceAssets = D '59317'
    OperatingLeaseAssets = D '7517'
    Inventory = D '7566'
    PropertyPlantEquipment = D '8162'
    GoodwillAndIntangibles = D '5282'
    RetirementAssets = D '3438'
    DeferredTaxAssets = D '2441'
    OtherAssets = D '3310'
}
$o5RecoveryRates = @{
    CashAndSecurities = D '1.00'
    ReceivablesAndFinanceAssets = D '0.70'
    OperatingLeaseAssets = D '0.50'
    Inventory = D '0.40'
    PropertyPlantEquipment = D '0.35'
    GoodwillAndIntangibles = D '0.00'
    RetirementAssets = D '0.00'
    DeferredTaxAssets = D '0.00'
    OtherAssets = D '0.10'
}
$o5Liabilities = D '77313'
$expectedConsolidatedAssets = D '105568'
$oldO5UnflooredPerShare = D '-66.72'
$oldO5FlooredPerShare = D '0.00'

$outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Platform leadership'; Probability = D '0.25'; FairValue = D '368.12' }
    [pscustomobject]@{ ID = 'O2'; Name = 'Cyclical incumbent'; Probability = D '0.50'; FairValue = D '291.58' }
    [pscustomobject]@{ ID = 'O3'; Name = 'Open-stack erosion'; Probability = D '0.15'; FairValue = D '190.93' }
    [pscustomobject]@{ ID = 'O4'; Name = 'Finance retrenchment'; Probability = D '0.08'; FairValue = D '177.38' }
    [pscustomobject]@{ ID = 'O5'; Name = 'Severe restructuring'; Probability = D '0.02'; FairValue = D '0.00' }
)

$changeLog = @(
    [pscustomobject]@{
        Finding = 'R1'; ID = 'O5'
        ProbabilityBefore = D '0.02'; ProbabilityAfter = D '0.02'
        ValueBefore = D '0.00'; ValueAfter = D '0.00'
        UnflooredBefore = $oldO5UnflooredPerShare
    }
)

$jsonText = @'
[
  {"name": "Platform leadership", "probability": 0.25, "fair_value": 368.12},
  {"name": "Cyclical incumbent", "probability": 0.50, "fair_value": 291.58},
  {"name": "Open-stack erosion", "probability": 0.15, "fair_value": 190.93},
  {"name": "Finance retrenchment", "probability": 0.08, "fair_value": 177.38},
  {"name": "Severe restructuring", "probability": 0.02, "fair_value": 0.00}
]
'@

# -------------------- Known calculation --------------------
# A 25% probability times $40 must contribute exactly $10.
$knownContribution = (D '0.25') * (D '40')
if ($knownContribution -ne (D '10')) {
    throw 'Known decimal probability calculation failed.'
}

# -------------------- Recompute R1 / O5 --------------------
$o5BookAssets = D '0'
$o5RecoveredAssets = D '0'
foreach ($assetName in $o5Assets.Keys) {
    $o5BookAssets += $o5Assets[$assetName]
    $o5RecoveredAssets += $o5Assets[$assetName] * $o5RecoveryRates[$assetName]
}
if ($o5BookAssets -ne $expectedConsolidatedAssets) {
    throw "O5 asset categories do not add to consolidated assets."
}
$o5UnflooredEquity = $o5RecoveredAssets - $o5Liabilities
$o5UnflooredPerShare = $o5UnflooredEquity / $shares
if ($o5UnflooredPerShare -lt (D '0')) {
    $o5FlooredPerShare = D '0'
}
else {
    $o5FlooredPerShare = $o5UnflooredPerShare
}

$o5TableRow = $outcomes | Where-Object ID -eq 'O5'
if ($o5FlooredPerShare -ne $o5TableRow.FairValue) {
    throw 'O5 table value does not match the recomputed recovery floor.'
}

$r1Change = $changeLog | Where-Object Finding -eq 'R1'
if ($null -eq $r1Change -or $r1Change.ID -ne 'O5') {
    throw 'Changed O5 is missing from the R1 change log.'
}
if ($r1Change.ValueAfter -ne $o5FlooredPerShare) {
    throw 'R1 change-log after-value does not match recomputed O5.'
}
$r1WeightedEffect = $o5TableRow.Probability * ($r1Change.ValueAfter - $r1Change.ValueBefore)

# -------------------- Final table checks --------------------
if ($outcomes.Count -ne 5) {
    throw 'Final outcome table must contain five outcomes.'
}

$probabilityTotal = D '0'
$weightedFromPrintedTable = D '0'
$seenIDs = @{}
foreach ($outcome in $outcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.ID) -or [string]::IsNullOrWhiteSpace($outcome.Name)) {
        throw 'Every outcome must have an ID and name.'
    }
    if ($seenIDs.ContainsKey($outcome.ID)) {
        throw "Duplicate outcome ID $($outcome.ID)."
    }
    $seenIDs[$outcome.ID] = $true
    $probabilityTotal += $outcome.Probability
    $weightedFromPrintedTable += $outcome.Probability * $outcome.FairValue

    # All probabilities are in 0.01 increments. Outcomes at or above 0.10
    # must use the preferred 0.05 increments.
    if (($outcome.Probability * (D '100')) % (D '1') -ne (D '0')) {
        throw "Probability for $($outcome.ID) is finer than 0.01."
    }
    if ($outcome.Probability -ge (D '0.10') -and (($outcome.Probability * (D '100')) % (D '5') -ne (D '0'))) {
        throw "Probability for $($outcome.ID) is not in a 0.05 step."
    }
}

$probabilityDifference = $probabilityTotal - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt (D '0.000000001')) {
    throw 'Probabilities do not sum to 1 within 1e-9.'
}

$weightedRounded = [decimal]::Round($weightedFromPrintedTable, 2)
if ($weightedRounded -ne (D '280.65')) {
    throw 'Weighted fair value does not recompute to $280.65 from printed values.'
}

# -------------------- JSON checks --------------------
$parsedJson = ConvertFrom-Json -InputObject $jsonText
if ($parsedJson.Count -ne $outcomes.Count) {
    throw 'JSON outcome count does not match the table.'
}
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $jsonProperties = @($parsedJson[$i].PSObject.Properties.Name)
    if (($jsonProperties -join ',') -ne 'name,probability,fair_value') {
        throw "JSON object $i does not have exactly the required fields."
    }
    if ($parsedJson[$i].name -ne $outcomes[$i].Name) {
        throw "JSON name mismatch at outcome $i."
    }
    if ([decimal]$parsedJson[$i].probability -ne $outcomes[$i].Probability) {
        throw "JSON probability mismatch at outcome $i."
    }
    if ([decimal]$parsedJson[$i].fair_value -ne $outcomes[$i].FairValue) {
        throw "JSON fair value mismatch at outcome $i."
    }
}

Write-Output "KNOWN|probabilityContribution=$(Fmt $knownContribution 2)"
Write-Output "O5|bookAssets=$(Fmt $o5BookAssets 1)|recoveredAssets=$(Fmt $o5RecoveredAssets 1)|liabilities=$(Fmt $o5Liabilities 1)|unflooredEquity=$(Fmt $o5UnflooredEquity 1)|unflooredPS=$(Fmt $o5UnflooredPerShare 2)|flooredPS=$(Fmt $o5FlooredPerShare 2)"
Write-Output "R1|oldUnflooredPS=$(Fmt $r1Change.UnflooredBefore 2)|newUnflooredPS=$(Fmt $o5UnflooredPerShare 2)|oldFlooredPS=$(Fmt $r1Change.ValueBefore 2)|newFlooredPS=$(Fmt $r1Change.ValueAfter 2)|weightedEffect=$(Fmt $r1WeightedEffect 2)"
Write-Output "FINAL|probabilityTotal=$($probabilityTotal.ToString('F10', [System.Globalization.CultureInfo]::InvariantCulture))|weightedUnrounded=$($weightedFromPrintedTable.ToString('F4', [System.Globalization.CultureInfo]::InvariantCulture))|weightedRounded=$(Fmt $weightedRounded 2)|jsonObjects=$($parsedJson.Count)|jsonMatch=true"
