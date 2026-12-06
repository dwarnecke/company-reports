$ErrorActionPreference = 'Stop'

# The intended printed table and final JSON are validated against each other.
$reviewTable = @'
A|Workflow Retention|0.55|385.02
B|Paid AI Platform|0.20|547.57
C|Workflow Displacement|0.20|205.64
D|Supplier Squeeze|0.04|298.39
E|Creditor Restructuring|0.01|0.00
'@
$reviewJson = @'
[
  {"name": "Workflow Retention", "probability": 0.55, "fair_value": 385.02},
  {"name": "Paid AI Platform", "probability": 0.20, "fair_value": 547.57},
  {"name": "Workflow Displacement", "probability": 0.20, "fair_value": 205.64},
  {"name": "Supplier Squeeze", "probability": 0.04, "fair_value": 298.39},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$reviewExpectedWeighted = [decimal]'374.34'
$reviewProbabilityTolerance = [decimal]'0.000000001'
$reviewQualitativelyChanged = @('A','C')

if ([decimal]100 / ([decimal]1.25 * [decimal]1.25) -ne 64) {
    throw 'Known-value check failed.'
}
# Refute independently reconstructs the filed baseline and operating forecast
# from the earlier written driver tables, without running the Model DCF.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

$reviewRows = foreach ($reviewLine in $reviewTable -split '\r?\n') {
    $reviewFields = $reviewLine.Split('|')
    [pscustomobject]@{
        Id=$reviewFields[0]
        Name=$reviewFields[1]
        Probability=[decimal]$reviewFields[2]
        Value=[decimal]$reviewFields[3]
    }
}
$reviewParsedJson = ConvertFrom-Json -InputObject $reviewJson
$reviewObjectRegex = '(?m)^\s*\{"name": "[^"]+", "probability": \d+\.\d{2}, "fair_value": \d+\.\d{2}\},?\s*$'
if ($reviewJson.Trim() -notmatch '^\[' -or $reviewJson.Trim() -notmatch '\]$' -or
    $reviewParsedJson.Count -ne $reviewRows.Count -or
    [regex]::Matches($reviewJson,$reviewObjectRegex).Count -ne $reviewRows.Count) {
    throw 'The JSON must be a bare array with one correctly formatted object per outcome.'
}

$reviewOutcomeRowRegex = '^\|\s*([A-E])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\|$'
$reviewEarlierReports = @{}
foreach ($reviewFilename in @('04-refute.md','05-compare.md')) {
    $reviewEarlierRows = @{}
    foreach ($reviewLine in Get-Content -LiteralPath (Join-Path $PSScriptRoot "../$reviewFilename") -Encoding UTF8) {
        if ($reviewLine -match $reviewOutcomeRowRegex) {
            $reviewId = $Matches[1]
            if ($reviewEarlierRows.ContainsKey($reviewId)) { throw "Duplicate $reviewId in $reviewFilename." }
            $reviewEarlierRows[$reviewId] = @($Matches[2],[decimal]$Matches[3],[decimal]$Matches[4])
        }
    }
    if ($reviewEarlierRows.Count -ne $reviewRows.Count) { throw "Incomplete outcome table in $reviewFilename." }
    $reviewEarlierReports[$reviewFilename] = $reviewEarlierRows
}

$reviewLog = @{}
$reviewLogRegex = '^\|\s*C6\s+[^|]*\|\s*([A-E])\s*\|\s*(\d+\.\d{2})\s*\u2192\s*(\d+\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\u2192\s*\$(\d+\.\d{2})\s*\|$'
foreach ($reviewLine in Get-Content -LiteralPath (Join-Path $PSScriptRoot '../05-compare.md') -Encoding UTF8) {
    if ($reviewLine -match $reviewLogRegex) {
        $reviewLog[$Matches[1]] = @([decimal]$Matches[2],[decimal]$Matches[3],[decimal]$Matches[4],[decimal]$Matches[5])
    }
}
if ($reviewLog.Count -ne $reviewQualitativelyChanged.Count) { throw 'C6 change-log count does not match the affected outcomes.' }

$reviewWeightTotal = [decimal]0
$reviewPrintedWeighted = [decimal]0
$reviewSeenIds = @{}
'ID | Declared | Independently recomputed | Probability'
for ($reviewIndex=0; $reviewIndex -lt $reviewRows.Count; $reviewIndex++) {
    $reviewRow = $reviewRows[$reviewIndex]
    $reviewObject = $reviewParsedJson[$reviewIndex]
    if ($reviewSeenIds.ContainsKey($reviewRow.Id) -or !$reviewRow.Name -or $reviewRow.Value -lt 0) {
        throw "Incorrect or repeated outcome at row $reviewIndex."
    }
    $reviewSeenIds[$reviewRow.Id] = $true
    $reviewKeys = @($reviewObject.PSObject.Properties.Name)
    if (($reviewKeys -join '|') -ne 'name|probability|fair_value' -or
        $reviewObject.name -cne $reviewRow.Name -or
        [decimal]$reviewObject.probability -ne $reviewRow.Probability -or
        [decimal]$reviewObject.fair_value -ne $reviewRow.Value) {
        throw "JSON mismatch for $($reviewRow.Id)."
    }
    $reviewStep = [decimal]'.01'
    if ($reviewRow.Probability -ge [decimal]'.10') { $reviewStep = [decimal]'.05' }
    if ($reviewRow.Probability -lt 0 -or $reviewRow.Probability -gt 1 -or $reviewRow.Probability % $reviewStep -ne 0) {
        throw "Invalid probability for $($reviewRow.Id)."
    }

    if ($reviewRow.Id -eq 'E') {
        $reviewDriverWeight = [decimal]$recovery.Weight
        $reviewDriverValue = $distress
    } else {
        $reviewDriverWeight = [decimal]$settings[$reviewRow.Id].Weight
        $reviewDriverValue = [decimal]$baseResults[$reviewRow.Id].Value
    }
    if ($reviewDriverWeight -ne $reviewRow.Probability -or
        [decimal]::Round($reviewDriverValue,2,[MidpointRounding]::AwayFromZero) -ne $reviewRow.Value) {
        throw "Independent recomputation disagrees for $($reviewRow.Id)."
    }
    foreach ($reviewEarlierFile in $reviewEarlierReports.GetEnumerator()) {
        $reviewEarlier = $reviewEarlierFile.Value[$reviewRow.Id]
        if ($reviewEarlier[0] -cne $reviewRow.Name -or $reviewEarlier[1] -ne $reviewRow.Probability -or $reviewEarlier[2] -ne $reviewRow.Value) {
            throw "Outcome $($reviewRow.Id) disagrees with $($reviewEarlierFile.Key)."
        }
    }
    if ($reviewRow.Id -in $reviewQualitativelyChanged) {
        $reviewLogEntry = $reviewLog[$reviewRow.Id]
        if ($null -eq $reviewLogEntry -or $reviewLogEntry[0] -ne $reviewRow.Probability -or
            $reviewLogEntry[1] -ne $reviewRow.Probability -or $reviewLogEntry[2] -ne $reviewRow.Value -or
            $reviewLogEntry[3] -ne $reviewRow.Value) {
            throw "C6 log disagrees for $($reviewRow.Id)."
        }
    }
    $reviewWeightTotal += $reviewRow.Probability
    $reviewPrintedWeighted += $reviewRow.Probability*$reviewRow.Value
    '{0} | {1:0.00} | {2:0.000000} | {3:0.00}' -f $reviewRow.Id,$reviewRow.Value,$reviewDriverValue,$reviewRow.Probability
}
if ([math]::Abs([decimal]($reviewWeightTotal-1)) -gt $reviewProbabilityTolerance -or
    [decimal]::Round($reviewPrintedWeighted,2,[MidpointRounding]::AwayFromZero) -ne $reviewExpectedWeighted) {
    throw 'Probability total or weighted value check failed.'
}
'Probability sum = {0:0.00}; printed weighted sum = {1:0.0000}; weighted fair value = {2:0.00}' -f $reviewWeightTotal,$reviewPrintedWeighted,$reviewExpectedWeighted
'Both C6 before/after entries, both preceding tables, and all JSON objects verified.'
$reviewJson
