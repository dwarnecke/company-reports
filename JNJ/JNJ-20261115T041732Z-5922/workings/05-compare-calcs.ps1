# Johnson & Johnson (JNJ) compare-stage calculations.
# USD millions except per-share amounts. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]7 / [decimal]4
if ($known -ne [decimal]'1.75') { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 7 / 4 = $known"

function Round2([decimal]$value) { [math]::Round($value,2) }
function Round3([decimal]$value) { [math]::Round($value,3) }

# Reuse the independently recomputed schedules and functions from the refute stage.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Refute-stage probabilities, after the one-point CAPLYTA revision.
$compareWeights = [ordered]@{
    O1 = [decimal]'0.24'
    O2 = [decimal]'0.47'
    O3 = [decimal]'0.17'
    O4 = [decimal]'0.09'
    O5 = [decimal]'0.03'
}
if ((($compareWeights.Values | Measure-Object -Sum).Sum) -ne [decimal]1) {
    throw 'Compare-stage probabilities do not sum to one.'
}

$corrected = [ordered]@{}
foreach ($case in $cases) {
    $corrected[$case.ID] = Value-Case $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $false 0 $false $true
}

# Available consensus is an adjusted-EPS series. Rebase FY2026-28 to the run's
# November 15-November 14 receipt periods and onto the run's constant share count.
$consensus = [ordered]@{
    FY2026Revenue = [decimal]'101221'
    FY2027Revenue = [decimal]'107662'
    FY2028Revenue = [decimal]'116342'
    FY2026EPS = [decimal]'11.12'
    FY2027EPS = [decimal]'11.58'
    FY2028EPS = [decimal]'13.86'
    NineMonth2026Revenue = [decimal]'74771'
    NineMonth2026AdjustedEPS = [decimal]'8.19' # 2.70 + 2.90 + 2.59
}
$daysFutureQ4 = [decimal]'50'
$daysQ4 = [decimal]'98'
$daysFirstFiscalYear = [decimal]'315'
$daysSecondFiscalYear = [decimal]'49'
$daysFiscalYear = [decimal]'364'
$consensusQ4Revenue = $consensus.FY2026Revenue - $consensus.NineMonth2026Revenue
$consensusQ4EPS = $consensus.FY2026EPS - $consensus.NineMonth2026AdjustedEPS
$consensusP1Revenue = $consensusQ4Revenue*$daysFutureQ4/$daysQ4 + $consensus.FY2027Revenue*$daysFirstFiscalYear/$daysFiscalYear
$consensusP1EPS = $consensusQ4EPS*$daysFutureQ4/$daysQ4 + $consensus.FY2027EPS*$daysFirstFiscalYear/$daysFiscalYear
$consensusP1NIEquivalent = $consensusP1EPS*$shares
$consensusP2Revenue = $consensus.FY2027Revenue*$daysSecondFiscalYear/$daysFiscalYear + $consensus.FY2028Revenue*$daysFirstFiscalYear/$daysFiscalYear
$consensusP2EPS = $consensus.FY2027EPS*$daysSecondFiscalYear/$daysFiscalYear + $consensus.FY2028EPS*$daysFirstFiscalYear/$daysFiscalYear
$consensusP2NIEquivalent = $consensusP2EPS*$shares

function Weighted-Period([int]$index) {
    $revenue = [decimal]0
    $netIncome = [decimal]0
    foreach ($id in $compareWeights.Keys) {
        $row = $corrected[$id].Rows[$index]
        $revenue += $compareWeights[$id]*$row.Revenue
        $netIncome += $compareWeights[$id]*$row.NetIncome
    }
    [pscustomobject]@{Revenue=$revenue;NetIncome=$netIncome;EPS=$netIncome/$shares}
}
$weightedP1 = Weighted-Period 0
$weightedP2 = Weighted-Period 1
$o2P1 = $corrected.O2.Rows[0]
$o2P2 = $corrected.O2.Rows[1]

# Gap decomposition, consensus adjusted-NI equivalent less O2 normalized net income.
# Consensus excludes intangible amortization. Use the filed annual amortization
# schedule and O2's tax rate to estimate that named basis difference.
$amortFY2026 = [decimal]'5100'
$amort9M2026 = [decimal]'3700'
$amortFY2027 = [decimal]'4400'
$amortFY2028 = [decimal]'3700'
$o2TaxP1 = [decimal]'0.18'
$o2TaxP2 = [decimal]'0.18'
$amortP1PreTax = ($amortFY2026-$amort9M2026)*$daysFutureQ4/$daysQ4 + $amortFY2027*$daysFirstFiscalYear/$daysFiscalYear
$amortP2PreTax = $amortFY2027*$daysSecondFiscalYear/$daysFiscalYear + $amortFY2028*$daysFirstFiscalYear/$daysFiscalYear
$basisP1 = $amortP1PreTax*([decimal]1-$o2TaxP1)
$basisP2 = $amortP2PreTax*([decimal]1-$o2TaxP2)
$gapP1 = $consensusP1NIEquivalent-$o2P1.NetIncome
$gapP2 = $consensusP2NIEquivalent-$o2P2.NetIncome
$o2MarginP1 = $o2P1.NetIncome/$o2P1.Revenue
$o2MarginP2 = $o2P2.NetIncome/$o2P2.Revenue
$scaleP1 = ($consensusP1Revenue-$o2P1.Revenue)*$o2MarginP1
$scaleP2 = ($consensusP2Revenue-$o2P2.Revenue)*$o2MarginP2
$marginP1 = $gapP1-$basisP1-$scaleP1
$marginP2 = $gapP2-$basisP2-$scaleP2

# Morningstar-method diagnostics. The latest fully accessible company report
# states 7.5% cost of equity, 7.2% WACC and year-20 perpetuity. Change one
# convention at a time while retaining this run's owner-cash paths.
$originalRate = $r
$weightedCurrent = [decimal]0
foreach ($id in $compareWeights.Keys) { $weightedCurrent += $compareWeights[$id]*$corrected[$id].PerShare }
$morningstarFairValue = [decimal]'190'

$r = [decimal]'0.075'
$weightedAtMorningstarCOE = [decimal]0
foreach ($case in $cases) {
    $rateCase = Value-Case $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $false 0 $false $true
    $weightedAtMorningstarCOE += $compareWeights[$case.ID]*$rateCase.PerShare
}
$r = $originalRate

$weightedEquityValue = $weightedCurrent*$shares
$morningstar2025Shares = [decimal]'2407'
$valueOnMorningstarShares = $weightedEquityValue/$morningstar2025Shares
$shareCountEffects = @()
foreach ($id in $compareWeights.Keys) {
    $valueOnBasicShares = $corrected[$id].Equity/$morningstar2025Shares
    $shareCountEffects += [pscustomobject]@{
        ID=$id
        Value=$valueOnBasicShares
        Effect=$valueOnBasicShares-$corrected[$id].PerShare
    }
}

# Merely splitting the same no-excess-return terminal perpetuity at year 10 into
# years 11-20 plus a terminal value at year 20 must be value-neutral.
$weightedHorizon20 = [decimal]0
$maxHorizonResidual = [decimal]0
foreach ($case in $cases) {
    $base = $corrected[$case.ID]
    $cash = $base.TerminalOwnerCash
    $splitPV = [decimal]0
    foreach ($period in 11..20) {
        $splitPV += $cash/(DF $originalRate $period)
        $cash *= ([decimal]1+$case.G)
    }
    $terminalAt20 = $cash/($originalRate-$case.G)
    $splitPV += $terminalAt20/(DF $originalRate 20)
    $residual = $splitPV-$base.PVTerminal
    if ($residual -lt 0) { $absolute = -$residual } else { $absolute = $residual }
    if ($absolute -gt $maxHorizonResidual) { $maxHorizonResidual = $absolute }
    $horizonValue = ($base.PV+$splitPV+$cashAndInvestments-$claims-$contingentConsideration)/$shares
    $weightedHorizon20 += $compareWeights[$case.ID]*$horizonValue
}

# Isolate Morningstar's terminal RONIC=WACC=7.2% while keeping this run's 9.56%
# discount rate, margins and growth. The extra terminal reinvestment reduces FCFE
# by the owner-funded share (1-L).
$morningstarTerminalRONIC = [decimal]'0.072'
$weightedTerminalRONIC72 = [decimal]0
foreach ($case in $cases) {
    $base = $corrected[$case.ID]
    $last = $base.Rows[9]
    $terminalRevenue = $base.TerminalRevenue
    $terminalNOPAT = $terminalRevenue*$case.EBITMargin[9]*([decimal]1-$case.Tax[9])
    $currentInvestment = $terminalNOPAT*$case.G/$originalRate
    $changedInvestment = $terminalNOPAT*$case.G/$morningstarTerminalRONIC
    $changedTerminalOwnerCash = $base.TerminalOwnerCash-($changedInvestment-$currentInvestment)*([decimal]1-$fullyAdjustedL)
    $changedPVTerminal = ($changedTerminalOwnerCash/($originalRate-$case.G))/(DF $originalRate 10)
    $changedEquity = $base.PV+$changedPVTerminal+$cashAndInvestments-$claims-$contingentConsideration
    $weightedTerminalRONIC72 += $compareWeights[$case.ID]*($changedEquity/$shares)
}

Write-Output "Probability check: $(($compareWeights.Values | Measure-Object -Sum).Sum)"
Write-Output "Consensus inputs: FY26 revenue=$($consensus.FY2026Revenue) EPS=$($consensus.FY2026EPS); FY27 revenue=$($consensus.FY2027Revenue) EPS=$($consensus.FY2027EPS); FY28 revenue=$($consensus.FY2028Revenue) EPS=$($consensus.FY2028EPS)"
Write-Output "Consensus P1: revenue=$(Round2 $consensusP1Revenue) adjusted-NI-equivalent=$(Round2 $consensusP1NIEquivalent) EPS=$(Round3 $consensusP1EPS)"
Write-Output "Consensus P2: revenue=$(Round2 $consensusP2Revenue) adjusted-NI-equivalent=$(Round2 $consensusP2NIEquivalent) EPS=$(Round3 $consensusP2EPS)"
Write-Output "Weighted model P1: revenue=$(Round2 $weightedP1.Revenue) NI=$(Round2 $weightedP1.NetIncome) EPS=$(Round3 $weightedP1.EPS)"
Write-Output "Weighted model P2: revenue=$(Round2 $weightedP2.Revenue) NI=$(Round2 $weightedP2.NetIncome) EPS=$(Round3 $weightedP2.EPS)"
Write-Output "O2 P1: revenue=$(Round2 $o2P1.Revenue) NI=$(Round2 $o2P1.NetIncome) EPS=$(Round3 ($o2P1.NetIncome/$shares)) margin=$(Round3 $o2MarginP1)"
Write-Output "O2 P2: revenue=$(Round2 $o2P2.Revenue) NI=$(Round2 $o2P2.NetIncome) EPS=$(Round3 ($o2P2.NetIncome/$shares)) margin=$(Round3 $o2MarginP2)"
Write-Output "Gap P1: total=$(Round2 $gapP1) basis=$(Round2 $basisP1) scale=$(Round2 $scaleP1) margin=$(Round2 $marginP1) check=$(Round2 ($basisP1+$scaleP1+$marginP1)) amort-pretax=$(Round2 $amortP1PreTax)"
Write-Output "Gap P2: total=$(Round2 $gapP2) basis=$(Round2 $basisP2) scale=$(Round2 $scaleP2) margin=$(Round2 $marginP2) check=$(Round2 ($basisP2+$scaleP2+$marginP2)) amort-pretax=$(Round2 $amortP2PreTax)"
Write-Output "Bridge current weighted=$(Round2 $weightedCurrent)"
Write-Output "Morningstar Sept. 30, 2026 FVE gap=$(Round2 ($morningstarFairValue-$weightedCurrent))"
Write-Output "Bridge 7.5% COE=$(Round2 $weightedAtMorningstarCOE) effect=$(Round2 ($weightedAtMorningstarCOE-$weightedCurrent))"
Write-Output "Bridge 2,407 shares=$(Round2 $valueOnMorningstarShares) effect=$(Round2 ($valueOnMorningstarShares-$weightedCurrent))"
$shareCountEffects | ForEach-Object { Write-Output "Basic-share diagnostic $($_.ID): value=$(Round2 $_.Value) effect=$(Round2 $_.Effect)" }
Write-Output "Bridge year-20 split=$(Round2 $weightedHorizon20) effect=$(Round2 ($weightedHorizon20-$weightedCurrent)) max-PV-residual=$(Round3 $maxHorizonResidual)"
Write-Output "Bridge terminal RONIC 7.2% alone=$(Round2 $weightedTerminalRONIC72) effect=$(Round2 ($weightedTerminalRONIC72-$weightedCurrent))"
