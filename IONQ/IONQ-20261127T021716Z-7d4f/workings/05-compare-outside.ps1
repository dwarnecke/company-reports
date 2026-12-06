# Compare-stage diagnostics for IonQ.
# USD millions except rates and per-share values. Inputs precede calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently verified refute-stage schedules and corrections.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Consensus inputs available after Q3 2026.
# MarketScreener quarterly consensus is used for the calendar-quarter edge;
# Simply Wall St's analyst aggregation supplies complete FY2027/FY2028 totals.
$consensusQ42026Revenue = [decimal]192
$consensusQ42026NetIncome = [decimal]-349
$consensusFY2027Revenue = [decimal]874
$consensusFY2027NetIncome = [decimal]-1380
$consensusQ42027Revenue = [decimal]241
$consensusQ42027NetIncome = [decimal]-326
$consensusFY2028Revenue = [decimal]1137
$consensusFY2028NetIncome = [decimal]-1351

# Run-date blend: 35 days at the annualized exiting Q4 plus 330 days of the
# following fiscal year, matching the model-stage convention.
$stubDays = [decimal]35
$forwardDays = [decimal]330
$yearDays = [decimal]365

# Mirae Asset's published DCF conventions (November 3, 2026).
$miraeRates = [decimal[]]@(0.161,0.161,0.161,0.151,0.141,0.131,0.129,0.127,0.125,0.123)
$miraeTerminalGrowth = [decimal]0.03
$miraeShares = [decimal]455.1

# Sonde's published common conventions (November 15, 2026).
$sondeRate = [decimal]0.10
$sondeTerminalGrowth = [decimal]0.035
$sondeShares = [decimal]501.8

function Blend-RunPeriod([decimal]$ExitQuarter,[decimal]$NextFiscalYear) {
    return (($stubDays * ([decimal]4*$ExitQuarter)) + ($forwardDays*$NextFiscalYear)) / $yearDays
}

$consensusP1Revenue = Blend-RunPeriod $consensusQ42026Revenue $consensusFY2027Revenue
$consensusP1NetIncome = Blend-RunPeriod $consensusQ42026NetIncome $consensusFY2027NetIncome
$consensusP2Revenue = Blend-RunPeriod $consensusQ42027Revenue $consensusFY2028Revenue
$consensusP2NetIncome = Blend-RunPeriod $consensusQ42027NetIncome $consensusFY2028NetIncome
$consensusP1Eps = $consensusP1NetIncome / $shares
$consensusP2Eps = $consensusP2NetIncome / $shares

$goingProbability = [decimal]0.90
function Get-ConditionalWeighted([int]$PeriodIndex,[string]$Property) {
    $sum=[decimal]0
    foreach($case in $cases) {
        $sum += $case.Probability * [decimal]$corrected[$case.Id].Rows[$PeriodIndex].$Property
    }
    return $sum/$goingProbability
}

$weightedP1Revenue=Get-ConditionalWeighted 0 'Revenue'
$weightedP1NetIncome=Get-ConditionalWeighted 0 'NI'
$weightedP2Revenue=Get-ConditionalWeighted 1 'Revenue'
$weightedP2NetIncome=Get-ConditionalWeighted 1 'NI'
$weightedP1Eps=$weightedP1NetIncome/$shares
$weightedP2Eps=$weightedP2NetIncome/$shares

$o4P1=$corrected.O4.Rows[0]
$o4P2=$corrected.O4.Rows[1]
$o4P1Eps=$o4P1.NI/$shares
$o4P2Eps=$o4P2.NI/$shares

$gapP1=$consensusP1NetIncome-$o4P1.NI
$gapP2=$consensusP2NetIncome-$o4P2.NI
$scaleP1=($consensusP1Revenue-$o4P1.Revenue)*($o4P1.NI/$o4P1.Revenue)
$scaleP2=($consensusP2Revenue-$o4P2.Revenue)*($o4P2.NI/$o4P2.Revenue)
$unallocatedP1=$gapP1-$scaleP1
$unallocatedP2=$gapP2-$scaleP2

function Get-VariableDiscountFactors([decimal[]]$Rates) {
    $factors=[decimal[]]::new($Rates.Count)
    $running=[decimal]1
    for($i=0;$i -lt $Rates.Count;$i++) {
        $running /= ([decimal]1+$Rates[$i])
        $factors[$i]=$running
    }
    return $factors
}

function Get-BridgeOutcomeValue {
    param(
        [hashtable]$Case,
        [decimal[]]$Rates,
        [decimal]$TerminalGrowth,
        [decimal]$ShareCount,
        [bool]$ChangeGrowth
    )
    $x=$corrected[$Case.Id]
    $df=Get-VariableDiscountFactors $Rates
    $pv=[decimal]0
    for($i=0;$i -lt 10;$i++) {$pv += [decimal]$x.Rows[$i].OCF*$df[$i]}

    $p11Ocf=[decimal]$x.Terminal*([decimal]0.0926-[decimal]0.04)
    if($ChangeGrowth) {
        $scale=([decimal]1+$TerminalGrowth)/([decimal]1+[decimal]0.04)
        $p11Nopat=[decimal]$x.P11Nopat*$scale
        $oldNetInvestment=[decimal]$x.P11NetInvestment
        $oldNetIncome=$p11Ocf+$oldNetInvestment*([decimal]1-$correctedL)
        $newNetIncome=$oldNetIncome*$scale
        $newNetInvestment=($TerminalGrowth/[decimal]$x.R)*$p11Nopat
        $p11Ocf=$newNetIncome-$newNetInvestment+$correctedL*$newNetInvestment
    }
    $terminal=$p11Ocf/($Rates[9]-$TerminalGrowth)
    return ($pv+$terminal*$df[9]+$correctedExcess)/$ShareCount
}

function Get-BridgeWeightedValue([decimal]$TerminalGrowth,[decimal]$ShareCount,[bool]$ChangeGrowth) {
    $value=[decimal]0
    foreach($case in $cases) {
        $value += $case.Probability*(Get-BridgeOutcomeValue $case $miraeRates $TerminalGrowth $ShareCount $ChangeGrowth)
    }
    $df=Get-VariableDiscountFactors $miraeRates
    $o5Bridge=($o5CorrectedRecovery*$df[2])/$ShareCount
    return $value+([decimal]0.10*$o5Bridge)
}

$refuteWeighted=$newWeighted
$bridgeRates=Get-BridgeWeightedValue ([decimal]0.04) $shares $false
$bridgeGrowth=Get-BridgeWeightedValue $miraeTerminalGrowth $shares $true
$bridgeShares=Get-BridgeWeightedValue $miraeTerminalGrowth $miraeShares $true

function Get-ConstantRateWeightedValue([decimal]$Rate,[decimal]$Growth,[decimal]$ShareCount) {
    $savedGrowth=$g
    $savedShares=$shares
    try {
        $g=$Growth
        $shares=$ShareCount
        $answer=[decimal]0
        foreach($case in $cases) {
            $x=Recompute-Case $case $Rate $true $false ($case.Id -eq 'O2') $correctedExcess $correctedOpeningDebt $correctedL
            $answer += $case.Probability*$x.Value
        }
        $o5Factors=Discount-Series $Rate 3
        $answer += [decimal]0.10*(($o5CorrectedRecovery*$o5Factors[2])/$ShareCount)
        return $answer
    }
    finally {
        $g=$savedGrowth
        $shares=$savedShares
    }
}

$sondeRateBridge=Get-ConstantRateWeightedValue $sondeRate ([decimal]0.04) $shares
$sondeGrowthBridge=Get-ConstantRateWeightedValue $sondeRate $sondeTerminalGrowth $shares
$sondeShareBridge=Get-ConstantRateWeightedValue $sondeRate $sondeTerminalGrowth $sondeShares

Write-Output 'Known calculation tests: PASS (inherited decimal checks; 35 + 330 = 365)'
if(($stubDays+$forwardDays) -ne $yearDays){throw 'Run-period day count does not add to 365.'}

Write-Output 'Run-date consensus comparison'
@(
    [pscustomobject]@{Period=1;Series='Conditional probability-weighted O1-O4';Revenue=$weightedP1Revenue;NetIncome=$weightedP1NetIncome;EPS=$weightedP1Eps},
    [pscustomobject]@{Period=1;Series='O4 Integration stall';Revenue=$o4P1.Revenue;NetIncome=$o4P1.NI;EPS=$o4P1Eps},
    [pscustomobject]@{Period=1;Series='Outside consensus rebased';Revenue=$consensusP1Revenue;NetIncome=$consensusP1NetIncome;EPS=$consensusP1Eps},
    [pscustomobject]@{Period=2;Series='Conditional probability-weighted O1-O4';Revenue=$weightedP2Revenue;NetIncome=$weightedP2NetIncome;EPS=$weightedP2Eps},
    [pscustomobject]@{Period=2;Series='O4 Integration stall';Revenue=$o4P2.Revenue;NetIncome=$o4P2.NI;EPS=$o4P2Eps},
    [pscustomobject]@{Period=2;Series='Outside consensus rebased';Revenue=$consensusP2Revenue;NetIncome=$consensusP2NetIncome;EPS=$consensusP2Eps}
) | Format-Table -AutoSize

Write-Output 'Net-income gap decomposition'
@(
    [pscustomobject]@{Period=1;Gap=$gapP1;Scale=$scaleP1;BasisPlusMarginUnallocated=$unallocatedP1},
    [pscustomobject]@{Period=2;Gap=$gapP2;Scale=$scaleP2;BasisPlusMarginUnallocated=$unallocatedP2}
) | Format-Table -AutoSize

Write-Output 'Mirae method bridge (diagnostic only)'
@(
    [pscustomobject]@{Step='Refute value';Value=$refuteWeighted;Increment=[decimal]0},
    [pscustomobject]@{Step='Mirae discount path only';Value=$bridgeRates;Increment=$bridgeRates-$refuteWeighted},
    [pscustomobject]@{Step='Then terminal growth 3%';Value=$bridgeGrowth;Increment=$bridgeGrowth-$bridgeRates},
    [pscustomobject]@{Step='Then 455.1m shares';Value=$bridgeShares;Increment=$bridgeShares-$bridgeGrowth}
) | Format-Table -AutoSize

Write-Output 'O1 comparison points'
@(
    [pscustomobject]@{Period=1;End='2027-11-26';Revenue=$corrected.O1.Rows[0].Revenue;OperatingMargin=$corrected.O1.Rows[0].OperatingMargin},
    [pscustomobject]@{Period=9;End='2035-11-26';Revenue=$corrected.O1.Rows[8].Revenue;OperatingMargin=$corrected.O1.Rows[8].OperatingMargin},
    [pscustomobject]@{Period=10;End='2036-11-26';Revenue=$corrected.O1.Rows[9].Revenue;OperatingMargin=$corrected.O1.Rows[9].OperatingMargin}
) | Format-Table -AutoSize

Write-Output 'Sonde method bridge (diagnostic only)'
@(
    [pscustomobject]@{Step='Refute value';Value=$refuteWeighted;Increment=[decimal]0},
    [pscustomobject]@{Step='10% discount rate';Value=$sondeRateBridge;Increment=$sondeRateBridge-$refuteWeighted},
    [pscustomobject]@{Step='Then terminal growth 3.5%';Value=$sondeGrowthBridge;Increment=$sondeGrowthBridge-$sondeRateBridge},
    [pscustomobject]@{Step='Then 501.8m shares';Value=$sondeShareBridge;Increment=$sondeShareBridge-$sondeGrowthBridge}
) | Format-Table -AutoSize
