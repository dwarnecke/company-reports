# Compare-stage date rebasing, consensus gaps, and outside-method bridges.
# USD millions except per-share figures. Uses the corrected cases from stage 04.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Current MarketScreener consensus, retrieved 2026-11-24.
[decimal]$consensusRevenueFy26 = 26607.0
[decimal]$consensusRevenueFy27 = 29037.0
[decimal]$consensusRevenueFy28 = 31232.0
[decimal]$consensusNetIncomeFy26 = 7314.0
[decimal]$consensusNetIncomeFy27 = 8204.0
[decimal]$consensusNetIncomeFy28 = 9129.0
[decimal]$consensusInterestFy26 = 265.1
[decimal]$consensusInterestFy27 = 245.6
[decimal]$consensusInterestFy28 = 266.6
[decimal]$consensusFcfFy26 = 10358.0
[decimal]$consensusFcfFy27 = 11280.0
[decimal]$consensusFcfFy28 = 12239.0

# Straight-line date bridge: period 1 contains three FY26 days and 362 FY27 days;
# period 2 uses two residual FY27 days and 363 FY28 days. This deliberately
# normalizes each modeled annual period to 365 days because no daily or
# seasonality-aware analyst forecast is available.
[decimal]$daysPerPeriod = 365.0
[decimal]$p1Fy26Days = 3.0
[decimal]$p1Fy27Days = 362.0
[decimal]$p2Fy27Days = 2.0
[decimal]$p2Fy28Days = 363.0

# Outside-method inputs.
[decimal]$trefisRate = 0.1050
[decimal]$trefisGrowth = 0.0250
[decimal]$trefisReportedValue = 330.57
[decimal]$morningstarShares = 388.0
[decimal]$morningstarReportedValue = 344.0
[decimal]$cmbiMultiple = 12.0
[decimal]$adobeFy26NonGaapEpsLow = 24.45
[decimal]$adobeFy26NonGaapEpsHigh = 24.50

# Load the independently reconstructed and corrected outcome engine. Suppress
# its report output, but retain its decimal inputs, functions and corrected cases.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Get-DateBridge([decimal]$first, [decimal]$second, [decimal]$firstDays, [decimal]$secondDays) {
    return ($first*$firstDays + $second*$secondDays) / $daysPerPeriod
}

function Get-ProbabilityWeightedPeriod([int]$rowIndex, [string]$field) {
    [decimal]$sum = 0.0
    foreach($id in $cases.Keys) {
        $sum += [decimal]$cases[$id].P * [decimal]$corrected[$id].Rows[$rowIndex].$field
    }
    return $sum
}

function Get-WeightedValueAt([decimal]$rate, [decimal]$terminalGrowth, [bool]$endMoatsAtP10=$false) {
    [decimal]$oldGrowth = $g
    $script:g = $terminalGrowth
    [decimal]$sum = 0.0
    try {
        foreach($id in $cases.Keys) {
            $case = Copy-Case $fade[$id].Case
            if($endMoatsAtP10) { $case.Moat = $false }
            $result = Invoke-IndependentDcf $id $case $rate
            $sum += [decimal]$cases[$id].P * [decimal]$result.PerShare
        }
    }
    finally {
        $script:g = $oldGrowth
    }
    return $sum
}

# Required small known decimal check.
[decimal]$known = Get-DateBridge 100.0 100.0 3.0 362.0
if($known -ne 100.0) { throw 'Date-bridge sanity check failed' }

[decimal]$consensusP1Revenue = Get-DateBridge $consensusRevenueFy26 $consensusRevenueFy27 $p1Fy26Days $p1Fy27Days
[decimal]$consensusP2Revenue = Get-DateBridge $consensusRevenueFy27 $consensusRevenueFy28 $p2Fy27Days $p2Fy28Days
[decimal]$consensusP1NetIncome = Get-DateBridge $consensusNetIncomeFy26 $consensusNetIncomeFy27 $p1Fy26Days $p1Fy27Days
[decimal]$consensusP2NetIncome = Get-DateBridge $consensusNetIncomeFy27 $consensusNetIncomeFy28 $p2Fy27Days $p2Fy28Days
[decimal]$consensusP1Eps = $consensusP1NetIncome / $shares
[decimal]$consensusP2Eps = $consensusP2NetIncome / $shares

[decimal]$weightedP1Revenue = Get-ProbabilityWeightedPeriod 0 'Revenue'
[decimal]$weightedP2Revenue = Get-ProbabilityWeightedPeriod 1 'Revenue'
[decimal]$weightedP1NetIncome = Get-ProbabilityWeightedPeriod 0 'NI'
[decimal]$weightedP2NetIncome = Get-ProbabilityWeightedPeriod 1 'NI'
[decimal]$weightedP1Eps = $weightedP1NetIncome / $shares
[decimal]$weightedP2Eps = $weightedP2NetIncome / $shares
[decimal]$weightedP1OwnerCf = Get-ProbabilityWeightedPeriod 0 'OCF'
[decimal]$weightedP2OwnerCf = Get-ProbabilityWeightedPeriod 1 'OCF'
[decimal]$consensusP1Fcf = Get-DateBridge $consensusFcfFy26 $consensusFcfFy27 $p1Fy26Days $p1Fy27Days
[decimal]$consensusP2Fcf = Get-DateBridge $consensusFcfFy27 $consensusFcfFy28 $p2Fy27Days $p2Fy28Days

[decimal]$bP1Revenue = $corrected.B.Rows[0].Revenue
[decimal]$bP2Revenue = $corrected.B.Rows[1].Revenue
[decimal]$bP1NetIncome = $corrected.B.Rows[0].NI
[decimal]$bP2NetIncome = $corrected.B.Rows[1].NI
[decimal]$bP1Eps = $bP1NetIncome / $shares
[decimal]$bP2Eps = $bP2NetIncome / $shares
[decimal]$bP1NetMargin = $bP1NetIncome / $bP1Revenue
[decimal]$bP2NetMargin = $bP2NetIncome / $bP2Revenue

[decimal]$p1NetIncomeGap = $consensusP1NetIncome - $bP1NetIncome
[decimal]$p2NetIncomeGap = $consensusP2NetIncome - $bP2NetIncome
[decimal]$p1Scale = ($consensusP1Revenue - $bP1Revenue) * $bP1NetMargin
[decimal]$p2Scale = ($consensusP2Revenue - $bP2Revenue) * $bP2NetMargin
[decimal]$consensusP1Interest = Get-DateBridge $consensusInterestFy26 $consensusInterestFy27 $p1Fy26Days $p1Fy27Days
[decimal]$consensusP2Interest = Get-DateBridge $consensusInterestFy27 $consensusInterestFy28 $p2Fy27Days $p2Fy28Days
[decimal]$bP1Interest = $debtOpening*$debtRate
[decimal]$bP2Interest = $corrected.B.Rows[0].Debt*$debtRate
[decimal]$p1KnownInterestBasis = ($bP1Interest-$consensusP1Interest)*(1.0-0.225)
[decimal]$p2KnownInterestBasis = ($bP2Interest-$consensusP2Interest)*(1.0-0.220)
[decimal]$p1UnseparatedBasisAndMargin = $p1NetIncomeGap - $p1Scale - $p1KnownInterestBasis
[decimal]$p2UnseparatedBasisAndMargin = $p2NetIncomeGap - $p2Scale - $p2KnownInterestBasis

# Outside-method diagnostic bridges. No bridge output is applied to the model.
[decimal]$baseWeighted = $weightedCorrected
[decimal]$trefisRateOnly = Get-WeightedValueAt $trefisRate 0.0350
[decimal]$trefisRateAndGrowth = Get-WeightedValueAt $trefisRate $trefisGrowth
[decimal]$baseAtMorningstarShares = $baseWeighted*$shares/$morningstarShares
[decimal]$noExcessReturnAtP10 = Get-WeightedValueAt $r 0.0350 $true
[decimal]$noExcessReturnAtP10And388 = $noExcessReturnAtP10*$shares/$morningstarShares
[decimal]$currentNonGaapEpsMidpoint = ($adobeFy26NonGaapEpsLow+$adobeFy26NonGaapEpsHigh)/2.0
[decimal]$cmbiCurrentGuidanceDiagnostic = $cmbiMultiple*$currentNonGaapEpsMidpoint

Write-Output ("Consensus date bridge P1: revenue={0:N3}; netIncome={1:N3}; EPS@389={2:N4}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ("Consensus date bridge P2: revenue={0:N3}; netIncome={1:N3}; EPS@389={2:N4}" -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ("Weighted model P1: revenue={0:N3}; netIncome={1:N3}; EPS={2:N4}" -f $weightedP1Revenue,$weightedP1NetIncome,$weightedP1Eps)
Write-Output ("Weighted model P2: revenue={0:N3}; netIncome={1:N3}; EPS={2:N4}" -f $weightedP2Revenue,$weightedP2NetIncome,$weightedP2Eps)
Write-Output ("Cash-flow basis P1: consensusCfoLessCapex={0:N3}; weightedOwnerCf={1:N3}; gap={2:N3}" -f $consensusP1Fcf,$weightedP1OwnerCf,($consensusP1Fcf-$weightedP1OwnerCf))
Write-Output ("Cash-flow basis P2: consensusCfoLessCapex={0:N3}; weightedOwnerCf={1:N3}; gap={2:N3}" -f $consensusP2Fcf,$weightedP2OwnerCf,($consensusP2Fcf-$weightedP2OwnerCf))
Write-Output ("Outcome B P1: revenue={0:N3}; netIncome={1:N3}; EPS={2:N4}; netMargin={3:P4}" -f $bP1Revenue,$bP1NetIncome,$bP1Eps,$bP1NetMargin)
Write-Output ("Outcome B P2: revenue={0:N3}; netIncome={1:N3}; EPS={2:N4}; netMargin={3:P4}" -f $bP2Revenue,$bP2NetIncome,$bP2Eps,$bP2NetMargin)
Write-Output ("Gap P1: total={0:N3}; knownInterestBasis={1:N3}; scale={2:N3}; unseparatedOtherBasisAndMargin={3:N3}; consensusInterest={4:N3}; modelInterest={5:N3}" -f $p1NetIncomeGap,$p1KnownInterestBasis,$p1Scale,$p1UnseparatedBasisAndMargin,$consensusP1Interest,$bP1Interest)
Write-Output ("Gap P2: total={0:N3}; knownInterestBasis={1:N3}; scale={2:N3}; unseparatedOtherBasisAndMargin={3:N3}; consensusInterest={4:N3}; modelInterest={5:N3}" -f $p2NetIncomeGap,$p2KnownInterestBasis,$p2Scale,$p2UnseparatedBasisAndMargin,$consensusP2Interest,$bP2Interest)
Write-Output ("Trefis bridge: base={0:N3}; r10.5={1:N3}; effectR={2:N3}; thenG2.5={3:N3}; effectG={4:N3}; reported={5:N2}; unexplained={6:N3}" -f $baseWeighted,$trefisRateOnly,($trefisRateOnly-$baseWeighted),$trefisRateAndGrowth,($trefisRateAndGrowth-$trefisRateOnly),$trefisReportedValue,($trefisReportedValue-$trefisRateAndGrowth))
Write-Output ("Morningstar bridge: base={0:N3}; shares388={1:N3}; effectShares={2:N3}; endMoatP10@389={3:N3}; endMoatP10@388={4:N3}; effectMoatAfterShares={5:N3}; reported={6:N2}; unexplained={7:N3}" -f $baseWeighted,$baseAtMorningstarShares,($baseAtMorningstarShares-$baseWeighted),$noExcessReturnAtP10,$noExcessReturnAtP10And388,($noExcessReturnAtP10And388-$baseAtMorningstarShares),$morningstarReportedValue,($morningstarReportedValue-$noExcessReturnAtP10And388))
Write-Output ("CMBI diagnostic: currentNonGaapEpsMid={0:N3}; at12x={1:N2}; effectVsBase={2:N2}; reportTarget=300.00" -f $currentNonGaapEpsMidpoint,$cmbiCurrentGuidanceDiagnostic,($cmbiCurrentGuidanceDiagnostic-$baseWeighted))
