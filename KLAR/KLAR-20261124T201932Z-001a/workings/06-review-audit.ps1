# Klarna review-stage independent rerun and final-table/JSON controls.
# Inputs are USD millions except rates, probabilities, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$discountRate = 0.0932
[decimal]$sharesReview = 386.040853
[decimal]$award = 1970
[decimal]$recoveryProbability = 0.50
[decimal]$netReceiptFraction = 0.50
[int]$receiptYears = 3

$probability = @{ O1=[decimal]0.30; O2=[decimal]0.45; O3=[decimal]0.20; O4=[decimal]0.05 }
$compareReported = @{ O1=[decimal]22.308088; O2=[decimal]6.948750; O3=[decimal]1.193437; O4=[decimal]0.719873 }
$beforeCompare = @{ O1=[decimal]21.331584; O2=[decimal]5.972246; O3=[decimal]0.216933; O4=[decimal]0.000000 }

# Re-run the independently rebuilt outcome drivers and DCF from the refute stage.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

[decimal]$known = 100 / (1 + [decimal]0.10)
if ([decimal]::Round($known, 6) -ne [decimal]90.909091) { throw 'Decimal arithmetic control failed.' }
if ($sharesReview -ne $shares) { throw 'Share-count input does not match the retained driver set.' }
if ($discountRate -ne $rCorrected) { throw 'Discount-rate input does not match the retained driver set.' }

function Get-ReviewPresentValue {
    param([decimal]$Amount, [decimal]$Rate, [int]$Years)
    [decimal]$Value = $Amount
    for ($Year=1; $Year -le $Years; $Year++) { $Value /= 1 + $Rate }
    $Value
}

function Get-O4ReviewValue {
    param([decimal]$Rate)
    [decimal]$ExpectedReceipt = $award * $recoveryProbability * $netReceiptFraction
    [decimal]$ClaimPv = Get-ReviewPresentValue -Amount $ExpectedReceipt -Rate $Rate -Years $receiptYears
    [decimal]$PreClaimEquity = $resolutionUnfloored * $sharesReview
    [decimal]$Value = ($PreClaimEquity + $ClaimPv) / $sharesReview
    if ($Value -lt 0) { return [decimal]0 }
    $Value
}

[decimal]$expectedReceipt = $award * $recoveryProbability * $netReceiptFraction
[decimal]$claimPv = Get-ReviewPresentValue -Amount $expectedReceipt -Rate $discountRate -Years $receiptYears
[decimal]$claimPerShare = $claimPv / $sharesReview

$reviewValue = @{
    O1 = $runs.O1.Base.PerShare + $claimPerShare
    O2 = $runs.O2.Base.PerShare + $claimPerShare
    O3 = $runs.O3.Base.PerShare + $claimPerShare
    O4 = Get-O4ReviewValue -Rate $discountRate
}

$reviewSensitivity = @{}
foreach ($Id in @('O1','O2','O3')) {
    [decimal]$minusClaim = (Get-ReviewPresentValue -Amount $expectedReceipt -Rate ($discountRate-0.01) -Years $receiptYears) / $sharesReview
    [decimal]$plusClaim = (Get-ReviewPresentValue -Amount $expectedReceipt -Rate ($discountRate+0.01) -Years $receiptYears) / $sharesReview
    $reviewSensitivity[$Id] = [pscustomobject]@{
        Minus = $runs[$Id].Minus.PerShare + $minusClaim
        Plus = $runs[$Id].Plus.PerShare + $plusClaim
        NoBorrow = $runs[$Id].NoBorrow.PerShare + $claimPerShare
        Held = $runs[$Id].Held.PerShare + $claimPerShare
    }
}
$reviewSensitivity.O4 = [pscustomobject]@{
    Minus = Get-O4ReviewValue -Rate ($discountRate-0.01)
    Plus = Get-O4ReviewValue -Rate ($discountRate+0.01)
    NoBorrow = Get-O4ReviewValue -Rate $discountRate
    Held = Get-O4ReviewValue -Rate $discountRate
}

[decimal]$probabilitySum = 0
[decimal]$weightedExact = 0
[decimal]$weightedPrintedRows = 0
foreach ($Id in @('O1','O2','O3','O4')) {
    $probabilitySum += $probability[$Id]
    $weightedExact += $probability[$Id] * $reviewValue[$Id]
    [decimal]$printedValue = [decimal]::Round($reviewValue[$Id], 2, [System.MidpointRounding]::AwayFromZero)
    $weightedPrintedRows += $probability[$Id] * $printedValue
    if ([decimal]::Round($reviewValue[$Id],6) -ne $compareReported[$Id]) {
        throw "Compare value mismatch for $Id."
    }
    if ($reviewValue[$Id] -eq $beforeCompare[$Id]) { throw "Change log does not show a value change for $Id." }
}
[decimal]$probabilityDifference = $probabilitySum - 1
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }
foreach ($Id in @('O1','O2','O3','O4')) {
    [decimal]$steps = $probability[$Id] / [decimal]0.05
    if ($steps -ne [decimal]::Truncate($steps)) { throw "Probability step failure for $Id." }
}

$jsonRows = @(
    [ordered]@{ name='Network compounds'; probability=[decimal]0.30; fair_value=[decimal]::Round($reviewValue.O1,2,[System.MidpointRounding]::AwayFromZero) },
    [ordered]@{ name='Competitive utility'; probability=[decimal]0.45; fair_value=[decimal]::Round($reviewValue.O2,2,[System.MidpointRounding]::AwayFromZero) },
    [ordered]@{ name='Credit retrenchment'; probability=[decimal]0.20; fair_value=[decimal]::Round($reviewValue.O3,2,[System.MidpointRounding]::AwayFromZero) },
    [ordered]@{ name='Bank resolution'; probability=[decimal]0.05; fair_value=[decimal]::Round($reviewValue.O4,2,[System.MidpointRounding]::AwayFromZero) }
)
$json = ConvertTo-Json -InputObject $jsonRows -Compress
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 4) { throw 'JSON row-count failure.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $properties = @($parsed[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw "JSON property failure in row $i." }
}

Write-Output 'KNOWN|100/1.10=90.909091|PASS'
Write-Output ("CLAIM|ExpectedFuture={0:F6}|PV={1:F6}|PerShare={2:F6}|O4PreClaim={3:F6}" -f $expectedReceipt,$claimPv,$claimPerShare,$resolutionUnfloored)
Write-Output 'OUTCOMES|ID|BaseBeforeClaim|ClaimOrWaterfall|ReviewValue|CompareValue|Difference'
foreach ($Id in @('O1','O2','O3','O4')) {
    [decimal]$base = if ($Id -eq 'O4') { $resolutionUnfloored } else { $runs[$Id].Base.PerShare }
    [decimal]$claimEffect = $reviewValue[$Id] - $base
    Write-Output ("OUTCOME|{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}" -f $Id,$base,$claimEffect,$reviewValue[$Id],$compareReported[$Id],($reviewValue[$Id]-$compareReported[$Id]))
}
Write-Output ("CHECKS|ProbabilitySum={0:F12}|WeightedExact={1:F6}|WeightedFromPrintedRows={2:F6}|BothRounded={3:F2}/{4:F2}" -f $probabilitySum,$weightedExact,$weightedPrintedRows,$weightedExact,$weightedPrintedRows)
Write-Output 'SENSITIVITIES|ID|Minus100bp|Plus100bp|NoBorrow|HeldRatios'
foreach ($Id in @('O1','O2','O3','O4')) {
    $S = $reviewSensitivity[$Id]
    Write-Output ("SENSITIVITY|{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}" -f $Id,$S.Minus,$S.Plus,$S.NoBorrow,$S.Held)
}
Write-Output ("JSON|{0}" -f $json)
