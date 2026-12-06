$ErrorActionPreference = 'Stop'

# Lululemon compare-stage calculations. USD millions except per-share values,
# EPS, and percentages. This script reuses the independently recomputed
# refute-stage schedules and restates every new outside input below.

Write-Output "Arithmetic control: $([decimal]1 + [decimal]2)"

# Corrected run constants and schedules.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

[decimal]$runShares = 110.731025
[decimal]$runRate = 0.0951
[decimal]$mchRate = 0.0900

# Consensus inputs as observed on November 12, 2026.
# Revenue: Yahoo next-quarter consensus and QDD annual consensus.
[decimal]$consensusQ4FY26Revenue = 3260.000
[decimal]$consensusFY26Revenue = 10461.000
[decimal]$consensusFY27Revenue = 10364.000
[decimal]$consensusFY28Revenue = 10669.000

# EPS: The Right Trader's quarterly and annual consensus tables.
[decimal]$consensusQ4FY26EPS = 4.15
[decimal]$consensusFY27Q1EPS = 1.55
[decimal]$consensusFY27Q2EPS = 1.99
[decimal]$consensusFY27Q3EPS = 1.39
[decimal]$consensusFY27EPS = 8.62
[decimal]$consensusFY28EPS = 9.71

# Period 1 runs 2026-11-13 through 2027-11-12. On a 91-day Q4 convention,
# 80/91 of FY26 Q4 and 12/91 of FY27 Q4 remain in period 1. Period 2 starts
# with the other 79/91 of FY27 Q4. Later-quarter revenue and FY28 EPS
# seasonality use the latest available implied Q4 shares, a labeled judgment.
[decimal]$q4Days = 91
[decimal]$currentQ4RemainingDays = 80
[decimal]$nextQ4IncludedDays = 12
[decimal]$nextQ4ExcludedDays = $q4Days - $nextQ4IncludedDays
[decimal]$revenueQ4Share = $consensusQ4FY26Revenue / $consensusFY26Revenue
[decimal]$consensusFY27Q4Revenue = $consensusFY27Revenue * $revenueQ4Share
[decimal]$consensusFY28Q4Revenue = $consensusFY28Revenue * $revenueQ4Share
[decimal]$consensusFY27Q4EPS = $consensusFY27EPS - $consensusFY27Q1EPS -
    $consensusFY27Q2EPS - $consensusFY27Q3EPS
[decimal]$epsQ4Share = $consensusFY27Q4EPS / $consensusFY27EPS
[decimal]$consensusFY28Q4EPS = $consensusFY28EPS * $epsQ4Share

[decimal]$consensusP1Revenue =
    ($currentQ4RemainingDays / $q4Days) * $consensusQ4FY26Revenue +
    $consensusFY27Revenue -
    ($nextQ4ExcludedDays / $q4Days) * $consensusFY27Q4Revenue
[decimal]$consensusP2Revenue =
    ($nextQ4ExcludedDays / $q4Days) * $consensusFY27Q4Revenue +
    $consensusFY28Revenue -
    ($nextQ4ExcludedDays / $q4Days) * $consensusFY28Q4Revenue
[decimal]$consensusP1EPS =
    ($currentQ4RemainingDays / $q4Days) * $consensusQ4FY26EPS +
    $consensusFY27Q1EPS + $consensusFY27Q2EPS + $consensusFY27Q3EPS +
    ($nextQ4IncludedDays / $q4Days) * $consensusFY27Q4EPS
[decimal]$consensusP2EPS =
    ($nextQ4ExcludedDays / $q4Days) * $consensusFY27Q4EPS +
    $consensusFY28EPS -
    ($nextQ4ExcludedDays / $q4Days) * $consensusFY28Q4EPS
[decimal]$consensusP1NI = $consensusP1EPS * $runShares
[decimal]$consensusP2NI = $consensusP2EPS * $runShares

# Probability-weighted model periods 1 and 2 and highest-probability O2.
[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NI = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NI = 0
foreach ($result in $results) {
    $weightedP1Revenue += $result.Probability * $result.Rows[0].Revenue
    $weightedP1NI += $result.Probability * $result.Rows[0].NOPAT
    $weightedP2Revenue += $result.Probability * $result.Rows[1].Revenue
    $weightedP2NI += $result.Probability * $result.Rows[1].NOPAT
}
$o2 = $results | Where-Object ID -eq 'O2'
[decimal]$o2P1Revenue = $o2.Rows[0].Revenue
[decimal]$o2P1NI = $o2.Rows[0].NOPAT
[decimal]$o2P2Revenue = $o2.Rows[1].Revenue
[decimal]$o2P2NI = $o2.Rows[1].NOPAT

# Gap split. The model excludes income on excess assets. Filing-derived TTM
# other income is 28.352 + 22.829 - 21.523 = 29.658; subtract the 4.1 one-off
# tariff-refund interest and tax at 30% for a recurring-income proxy.
[decimal]$ttmOtherIncome = 28.352 + 22.829 - 21.523
[decimal]$oneOffTariffInterest = 4.100
[decimal]$gapBasis = ($ttmOtherIncome - $oneOffTariffInterest) * (1 - [decimal]0.30)
[decimal]$o2P1NetMargin = $o2P1NI / $o2P1Revenue
[decimal]$o2P2NetMargin = $o2P2NI / $o2P2Revenue
[decimal]$p1Gap = $consensusP1NI - $o2P1NI
[decimal]$p2Gap = $consensusP2NI - $o2P2NI
[decimal]$p1Scale = ($consensusP1Revenue - $o2P1Revenue) * $o2P1NetMargin
[decimal]$p2Scale = ($consensusP2Revenue - $o2P2Revenue) * $o2P2NetMargin
[decimal]$p1Margin = $p1Gap - $gapBasis - $p1Scale
[decimal]$p2Margin = $p2Gap - $gapBasis - $p2Scale

function Get-CorrectedValueAtRate {
    param($Result, [decimal]$DiscountRate)
    [decimal]$factor = 1
    [decimal]$pv = 0
    foreach ($row in $Result.Rows) {
        $factor *= (1 + $DiscountRate)
        $pv += $row.OwnerCash / $factor
    }
    $case = $cases | Where-Object ID -eq $Result.ID
    [decimal]$pvTerminal = ($Result.CorrectedTerminalCash /
        ($DiscountRate - $case.TerminalGrowth)) / $factor
    return ($pv + $pvTerminal + $excessAssets) / $runShares
}

function Get-FiveYearHorizonValue {
    param($Result)
    $case = $cases | Where-Object ID -eq $Result.ID
    [decimal]$factor = 1
    [decimal]$pv = 0
    for ($i=0; $i -lt 5; $i++) {
        $factor *= (1 + $runRate)
        $pv += $Result.Rows[$i].OwnerCash / $factor
    }
    [decimal]$terminalRevenue = $Result.Rows[4].Revenue * (1 + $case.TerminalGrowth)
    [decimal]$terminalNOPAT = $terminalRevenue * $case.OperatingMargin[9] *
        (1 - $case.TaxRate[9])
    [decimal]$terminalInvestment = $terminalRevenue *
        ($case.Capex[9] - $case.DA[9] + $case.WC[9] + $case.Other[9])
    if ($Result.ID -eq 'O1' -or $Result.ID -eq 'O2') {
        $terminalInvestment = $terminalNOPAT * $case.TerminalGrowth / $runRate
    }
    [decimal]$terminalCash = $terminalNOPAT - $terminalInvestment
    [decimal]$pvTerminal = ($terminalCash / ($runRate - $case.TerminalGrowth)) / $factor
    return ($pv + $pvTerminal + $excessAssets) / $runShares
}

function Get-TenTimesTerminalValue {
    param($Result)
    [decimal]$factor = 1
    [decimal]$pv = 0
    foreach ($row in $Result.Rows) {
        $factor *= (1 + $runRate)
        $pv += $row.OwnerCash / $factor
    }
    [decimal]$pvTerminal = ($Result.Rows[9].OwnerCash * 10) / $factor
    return ($pv + $pvTerminal + $excessAssets) / $runShares
}

$bridges = @()
[decimal]$weightedNine = 0
[decimal]$weightedFiveYear = 0
[decimal]$weightedTenTimes = 0
foreach ($result in $results) {
    [decimal]$nine = Get-CorrectedValueAtRate -Result $result -DiscountRate $mchRate
    [decimal]$five = Get-FiveYearHorizonValue -Result $result
    [decimal]$ten = Get-TenTimesTerminalValue -Result $result
    $weightedNine += $result.Probability * $nine
    $weightedFiveYear += $result.Probability * $five
    $weightedTenTimes += $result.Probability * $ten
    $bridges += [pscustomobject]@{
        ID=$result.ID; Base=$result.CorrectedPerShare; RateNine=$nine
        RateEffect=$nine-$result.CorrectedPerShare
        FiveYear=$five; FiveYearEffect=$five-$result.CorrectedPerShare
        TenTimes=$ten; TenTimesEffect=$ten-$result.CorrectedPerShare
    }
}
[decimal]$correctedWeighted = 0
[decimal]$uncappedWeighted = 0
foreach ($result in $results) {
    $correctedWeighted += $result.Probability * $result.CorrectedPerShare
    $uncappedWeighted += $result.Probability * $result.BasePerShare
}
[decimal]$morningstarO1OnlyEffect =
    ($results | Where-Object ID -eq 'O1').CorrectedPerShare - $correctedWeighted

if (($p1Scale + $gapBasis + $p1Margin) -ne $p1Gap) { throw 'P1 gap does not add' }
if (($p2Scale + $gapBasis + $p2Margin) -ne $p2Gap) { throw 'P2 gap does not add' }

Write-Output 'Consensus rebase inputs and results'
[pscustomobject]@{
    RevenueQ4Share=$revenueQ4Share; EPSQ4Share=$epsQ4Share
    P1Revenue=$consensusP1Revenue; P1EPS=$consensusP1EPS; P1NI=$consensusP1NI
    P2Revenue=$consensusP2Revenue; P2EPS=$consensusP2EPS; P2NI=$consensusP2NI
} | Format-List

Write-Output 'Model comparison'
@(
    [pscustomobject]@{Period=1; Series='Consensus'; Revenue=$consensusP1Revenue; NI=$consensusP1NI; EPS=$consensusP1EPS}
    [pscustomobject]@{Period=1; Series='Probability weighted'; Revenue=$weightedP1Revenue; NI=$weightedP1NI; EPS=$weightedP1NI/$runShares}
    [pscustomobject]@{Period=1; Series='O2'; Revenue=$o2P1Revenue; NI=$o2P1NI; EPS=$o2P1NI/$runShares}
    [pscustomobject]@{Period=2; Series='Consensus'; Revenue=$consensusP2Revenue; NI=$consensusP2NI; EPS=$consensusP2EPS}
    [pscustomobject]@{Period=2; Series='Probability weighted'; Revenue=$weightedP2Revenue; NI=$weightedP2NI; EPS=$weightedP2NI/$runShares}
    [pscustomobject]@{Period=2; Series='O2'; Revenue=$o2P2Revenue; NI=$o2P2NI; EPS=$o2P2NI/$runShares}
) | Format-Table -AutoSize

Write-Output 'Consensus versus O2 net-income gaps'
@(
    [pscustomobject]@{Period=1; Gap=$p1Gap; Basis=$gapBasis; Scale=$p1Scale; Margin=$p1Margin; Check=$gapBasis+$p1Scale+$p1Margin}
    [pscustomobject]@{Period=2; Gap=$p2Gap; Basis=$gapBasis; Scale=$p2Scale; Margin=$p2Margin; Check=$gapBasis+$p2Scale+$p2Margin}
) | Format-Table -AutoSize

Write-Output 'Outside-method diagnostic bridges by outcome'
$bridges | Format-Table -AutoSize

Write-Output 'Weighted bridge diagnostics'
[pscustomobject]@{
    CorrectedWeighted=$correctedWeighted
    RateNineValue=$weightedNine; RateNineEffect=$weightedNine-$correctedWeighted
    FiveYearValue=$weightedFiveYear; FiveYearEffect=$weightedFiveYear-$correctedWeighted
    TenTimesValue=$weightedTenTimes; TenTimesEffect=$weightedTenTimes-$correctedWeighted
    RestoreUncappedTerminalValue=$uncappedWeighted
    RestoreUncappedEffect=$uncappedWeighted-$correctedWeighted
    MorningstarO1OnlyEffect=$morningstarO1OnlyEffect
    MorningstarFairValueGap=([decimal]255-$correctedWeighted)
    MCHDCFGapp=([decimal]109-$correctedWeighted)
    GLSFairValueGap=([decimal]245.24-$correctedWeighted)
} | Format-List
