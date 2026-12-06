# BBW review-stage final consistency checks
# Monetary inputs and outputs are USD millions except per-share values.
# This script recomputes the DCF from the stated drivers in the refute script,
# verifies the applied refute corrections, and validates the final JSON array.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# The refute script independently reconstructs all four outcome schedules from
# driver assumptions and tests each operating-balance-sheet identity. Suppress
# its report text but retain the calculated objects and driver functions.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# ---- V1: exact historical median rather than the rounded 0.55% input ----
$sbcRatios = @($history | ForEach-Object { [decimal]$_.SBC / [decimal]$_.Revenue } | Sort-Object)
$exactMedianSBCRatio = [decimal]$sbcRatios[2]
$exactNormalQ2SBC = $q2Revenue * $exactMedianSBCRatio
$exactCorrectedQ2Pretax = $modelQ2NormalizedPretax - $exactNormalQ2SBC
$roundedInputQ2Margin = $correctedQ2NormalizedPretax / $q2Revenue
$exactQ2Margin = $exactCorrectedQ2Pretax / $q2Revenue

if ([math]::Round($exactQ2Margin * [decimal]100, 2) -ne [math]::Round($roundedInputQ2Margin * [decimal]100, 2)) {
    throw 'V1 unexpectedly changes the displayed two-decimal Q2 margin.'
}

# ---- Confirm R1 baseline correction ----
if ($ttmAdditionalCashAdjustment -ne [decimal]0.342) { throw 'R1 adjustment sum failed.' }
if ($correctedTTMOwnerCash -ne [decimal]22.974) { throw 'R1 reported owner-cash bridge failed.' }
if ($correctedNormalizedTTMOwnerCash -ne [decimal]17.640) { throw 'R1 normalized owner-cash bridge failed.' }

# ---- Confirm R3 identities across the independently rebuilt schedules ----
$maxOwnerCapitalResidual = [decimal]0
$maxBalanceResidual = [decimal]0
$maxInvestedCapitalResidual = [decimal]0
$identityPeriods = 0
foreach ($result in $baseResults) {
    $priorDebt = $debt
    $priorOwnerCapital = $openingIC - $debt
    foreach ($row in $result.Rows) {
        $ownerCapitalResidual = [math]::Abs([decimal]$row.OwnerCapital - ($priorOwnerCapital + [decimal]$row.NI - [decimal]$row.OwnerCash))
        $balanceResidual = [math]::Abs([decimal]$row.IC - ([decimal]$row.Debt + [decimal]$row.OwnerCapital))
        $netInvestment = [decimal]$row.Capex - [decimal]$row.DA + [decimal]$row.WCInvestment
        $investedCapitalResidual = [math]::Abs(([decimal]$row.IC - ($priorDebt + $priorOwnerCapital)) - $netInvestment)
        if ($ownerCapitalResidual -gt $maxOwnerCapitalResidual) { $maxOwnerCapitalResidual = $ownerCapitalResidual }
        if ($balanceResidual -gt $maxBalanceResidual) { $maxBalanceResidual = $balanceResidual }
        if ($investedCapitalResidual -gt $maxInvestedCapitalResidual) { $maxInvestedCapitalResidual = $investedCapitalResidual }
        $priorDebt = [decimal]$row.Debt
        $priorOwnerCapital = [decimal]$row.OwnerCapital
        $identityPeriods++
    }
}
if ($identityPeriods -ne 40) { throw 'R3 did not test all 40 outcome-periods.' }
if ($maxOwnerCapitalResidual -gt [decimal]0.000000001 -or
    $maxBalanceResidual -gt [decimal]0.000000001 -or
    $maxInvestedCapitalResidual -gt [decimal]0.000000001) {
    throw 'R3 operating-balance-sheet identity failed.'
}

# ---- Final outcome table and weighted value ----
$finalTable = @(
    [pscustomobject]@{ID='O1';Name='Destination revival';Probability=[decimal]0.28;FairValue=[decimal]57.55},
    [pscustomobject]@{ID='O2';Name='Partner platform';Probability=[decimal]0.24;FairValue=[decimal]53.51},
    [pscustomobject]@{ID='O3';Name='Mature plateau';Probability=[decimal]0.36;FairValue=[decimal]31.68},
    [pscustomobject]@{ID='O4';Name='Brand erosion';Probability=[decimal]0.12;FairValue=[decimal]7.36}
)

$probabilitySum = [decimal](($finalTable | Measure-Object Probability -Sum).Sum)
if ([math]::Abs($probabilitySum - [decimal]1) -gt [decimal]0.000000001) { throw 'Final probability sum failed.' }

$weightedFromDisplayed = [decimal]0
$weightedFromSchedules = [decimal]0
foreach ($item in $finalTable) {
    $result = @($baseResults | Where-Object ID -eq $item.ID)
    if ($result.Count -ne 1) { throw "Missing or duplicate schedule result for $($item.ID)." }
    $roundedScheduleValue = [math]::Round([decimal]$result[0].PerShare, 2, [MidpointRounding]::AwayFromZero)
    if ($roundedScheduleValue -ne $item.FairValue) { throw "Schedule/table mismatch for $($item.ID)." }
    $weightedFromDisplayed += $item.Probability * $item.FairValue
    $weightedFromSchedules += $item.Probability * [decimal]$result[0].PerShare
}
$roundedWeightedFromSchedules = [math]::Round($weightedFromSchedules, 2, [MidpointRounding]::AwayFromZero)
$finalWeightedValue = [math]::Round($weightedFromDisplayed, 2, [MidpointRounding]::AwayFromZero)
if ($roundedWeightedFromSchedules -ne [decimal]41.25) { throw 'Unrounded-schedule weighted value failed.' }
if ($finalWeightedValue -ne [decimal]41.24) { throw 'Final table-weighted value failed.' }

# ---- Applied-finding and change-log presence ----
$refuteReport = Get-Content -LiteralPath "$PSScriptRoot\..\04-refute.md" -Raw
$compareReport = Get-Content -LiteralPath "$PSScriptRoot\..\05-compare.md" -Raw
foreach ($finding in 'R1','R2','R3') {
    if ($refuteReport -notmatch "\| $finding \|.*\| Yes \|") { throw "Applied finding $finding missing from refute ledger." }
    if ($refuteReport -notmatch "\| $finding \| O1[^|]*O4 \|") { throw "Applied finding $finding missing from refute change log." }
}
if ($compareReport -notmatch 'No outside discrepancy was adopted; therefore there are no change-log entries') {
    throw 'Compare-stage no-change statement missing.'
}

# ---- Exact deliverable JSON validation ----
$json = @'
[
  {"name": "Destination revival", "probability": 0.28, "fair_value": 57.55},
  {"name": "Partner platform", "probability": 0.24, "fair_value": 53.51},
  {"name": "Mature plateau", "probability": 0.36, "fair_value": 31.68},
  {"name": "Brand erosion", "probability": 0.12, "fair_value": 7.36}
]
'@
$parsed = [object[]]($json | ConvertFrom-Json)
if ($parsed.Count -ne $finalTable.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $fields = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($fields -join ',') -ne 'fair_value,name,probability') { throw "JSON field set failed at index $i." }
    if ($parsed[$i].name -ne $finalTable[$i].Name -or
        [decimal]$parsed[$i].probability -ne $finalTable[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $finalTable[$i].FairValue) {
        throw "JSON/table mismatch at index $i."
    }
}

'REVIEW CHECK|Result'
"Decimal known-value test|1/8 = $decimalTest"
"R1 additional cash adjustment|{0:N3}" -f $ttmAdditionalCashAdjustment
"R1 corrected reported owner cash|{0:N3}" -f $correctedTTMOwnerCash
"R1 corrected tariff-normalized owner cash|{0:N3}" -f $correctedNormalizedTTMOwnerCash
"V1 exact median SBC/revenue|{0:P9}" -f $exactMedianSBCRatio
"V1 rounded input normal Q2 SBC|{0:N6}" -f $normalQ2SBC
"V1 exact normal Q2 SBC|{0:N6}" -f $exactNormalQ2SBC
"V1 rounded-input normalized pretax/margin|{0:N6} / {1:P9}" -f $correctedQ2NormalizedPretax,$roundedInputQ2Margin
"V1 exact normalized pretax/margin|{0:N6} / {1:P9}" -f $exactCorrectedQ2Pretax,$exactQ2Margin
"R3 periods tested|$identityPeriods"
"R3 max owner-capital residual|$maxOwnerCapitalResidual"
"R3 max balance residual|$maxBalanceResidual"
"R3 max invested-capital residual|$maxInvestedCapitalResidual"
foreach ($item in $finalTable) {
    $result = @($baseResults | Where-Object ID -eq $item.ID)[0]
    "OUTCOME|{0}|probability {1:N9}|schedule {2:N9}|table {3:N2}" -f $item.ID,$item.Probability,$result.PerShare,$item.FairValue
}
"Probability sum|{0:N9}" -f $probabilitySum
"Weighted from unrounded schedules|{0:N9}" -f $weightedFromSchedules
"Rounded weighted from unrounded schedules|{0:N2}" -f $roundedWeightedFromSchedules
"Weighted from displayed outcome values|{0:N9}" -f $weightedFromDisplayed
"Final weighted fair value|{0:N2}" -f $finalWeightedValue
"JSON parse/count/fields/table match|PASS / $($parsed.Count) outcomes"
'FINAL JSON'
$json
