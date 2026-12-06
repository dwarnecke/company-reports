# JPM Compare-stage consensus normalization and outside-method valuation bridges.
# Financial-statement amounts are USD millions; per-share figures are USD.
# Percentages are decimals. Outside figures and model inputs are stated here so the
# calculations can be changed and rerun without retyping arithmetic.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common run inputs from the corrected Refute-stage model.
$valuationDate = [datetime]'2026-11-09'
$shares = [decimal]2660.009509
$modelRate = [decimal]0.0929
$probabilities = @([decimal]0.30,[decimal]0.47,[decimal]0.12,[decimal]0.10,[decimal]0.01)
$ids = @('O1','O2','O3','O4','O5')
$p1Revenue = @([decimal]218582.5,[decimal]213695.1,[decimal]201803.5,[decimal]190890.4,[decimal]181451.1)
$p1CommonNi = @([decimal]72396.5,[decimal]67341.7,[decimal]53712.3,[decimal]-13132.4,[decimal]-33703.1)
$p2Revenue = @([decimal]233499.2,[decimal]222708.6,[decimal]199118.5,[decimal]177694.8,[decimal]145623.0)
$p2CommonNi = @([decimal]77401.3,[decimal]68673.2,[decimal]50481.6,[decimal]-5153.9,[decimal]-112957.9)

# Outside consensus inputs retrieved 2026-11-09.
# Q4 2026: Yahoo Finance consensus as stored by Tickerix on 2026-11-07.
# FY2027/FY2028: analyst means displayed by InsiderStreet/Agentic Sovereign Capital.
$q4_2026Revenue = [decimal]51070
$q4_2026Eps = [decimal]5.86
$fy2027Revenue = [decimal]217090
$fy2027Eps = [decimal]25.59
$fy2028Revenue = [decimal]228170
$fy2028Eps = [decimal]27.43

# Calendar rebasing. P1 contains 52/92 of Q4 2026 and 313/365 of FY2027.
# P2 contains 52/365 of FY2027 and 314/366 of FY2028.
$p1Q4Days = [decimal]52
$q4Days = [decimal]92
$p1Fy2027Days = [decimal]313
$fy2027Days = [decimal]365
$p2Fy2027Days = [decimal]52
$p2Fy2028Days = [decimal]314
$fy2028Days = [decimal]366

function Weighted([decimal[]]$Values) {
    $sum = [decimal]0
    for ($i=0; $i -lt $Values.Count; $i++) { $sum += $probabilities[$i] * $Values[$i] }
    return $sum
}

$consensusP1Revenue = $q4_2026Revenue*$p1Q4Days/$q4Days + $fy2027Revenue*$p1Fy2027Days/$fy2027Days
$consensusP1Eps = $q4_2026Eps*$p1Q4Days/$q4Days + $fy2027Eps*$p1Fy2027Days/$fy2027Days
$consensusP1Ni = $consensusP1Eps*$shares
$consensusP2Revenue = $fy2027Revenue*$p2Fy2027Days/$fy2027Days + $fy2028Revenue*$p2Fy2028Days/$fy2028Days
$consensusP2Eps = $fy2027Eps*$p2Fy2027Days/$fy2027Days + $fy2028Eps*$p2Fy2028Days/$fy2028Days
$consensusP2Ni = $consensusP2Eps*$shares

$weightedP1Revenue = Weighted $p1Revenue
$weightedP1Ni = Weighted $p1CommonNi
$weightedP2Revenue = Weighted $p2Revenue
$weightedP2Ni = Weighted $p2CommonNi
$o2P1Margin = $p1CommonNi[1]/$p1Revenue[1]
$o2P2Margin = $p2CommonNi[1]/$p2Revenue[1]

# Gap sign is consensus minus O2. No specified future one-off can be assigned to
# either side, so the basis line is a labeled zero judgment; margin is the residual.
$p1Gap = $consensusP1Ni-$p1CommonNi[1]
$p1Basis = [decimal]0
$p1Scale = ($consensusP1Revenue-$p1Revenue[1])*$o2P1Margin
$p1Margin = $p1Gap-$p1Basis-$p1Scale
$p2Gap = $consensusP2Ni-$p2CommonNi[1]
$p2Basis = [decimal]0
$p2Scale = ($consensusP2Revenue-$p2Revenue[1])*$o2P2Margin
$p2Margin = $p2Gap-$p2Basis-$p2Scale

"KNOWN CALCULATION TEST: 100 / (1 + 10%) = {0:N6}; expected 90.909091" -f ([decimal]100/([decimal]1+[decimal]0.10))
"DATE AND DAY COUNTS: valuation={0:yyyy-MM-dd}; P1 Q4={1}/{2}; P1 FY27={3}/{4}; P2 FY27={5}/{4}; P2 FY28={6}/{7}" -f $valuationDate,$p1Q4Days,$q4Days,$p1Fy2027Days,$fy2027Days,$p2Fy2027Days,$p2Fy2028Days,$fy2028Days
"CONSENSUS REBASE"
"Period|Series|Revenue|Common NI|EPS"
"P1|Consensus|{0:N1}|{1:N1}|{2:N4}" -f $consensusP1Revenue,$consensusP1Ni,$consensusP1Eps
"P1|Probability-weighted model|{0:N1}|{1:N1}|{2:N4}" -f $weightedP1Revenue,$weightedP1Ni,($weightedP1Ni/$shares)
"P1|O2 highest probability|{0:N1}|{1:N1}|{2:N4}" -f $p1Revenue[1],$p1CommonNi[1],($p1CommonNi[1]/$shares)
"P2|Consensus|{0:N1}|{1:N1}|{2:N4}" -f $consensusP2Revenue,$consensusP2Ni,$consensusP2Eps
"P2|Probability-weighted model|{0:N1}|{1:N1}|{2:N4}" -f $weightedP2Revenue,$weightedP2Ni,($weightedP2Ni/$shares)
"P2|O2 highest probability|{0:N1}|{1:N1}|{2:N4}" -f $p2Revenue[1],$p2CommonNi[1],($p2CommonNi[1]/$shares)
"GAP DECOMPOSITION: consensus minus O2"
"Period|Gap|Basis|Scale|Margin residual|Check"
"P1|{0:N1}|{1:N1}|{2:N1}|{3:N1}|{4:N8}" -f $p1Gap,$p1Basis,$p1Scale,$p1Margin,($p1Gap-$p1Basis-$p1Scale-$p1Margin)
"P2|{0:N1}|{1:N1}|{2:N1}|{3:N1}|{4:N8}" -f $p2Gap,$p2Basis,$p2Scale,$p2Margin,($p2Gap-$p2Basis-$p2Scale-$p2Margin)

# Load the model cash-flow schedules, suppressing its report output. O5's Refute-stage
# borrowing correction does not affect these bridges because common equity is floored
# at zero at every tested rate.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Revalue-AtRate {
    param($Result,[decimal]$Rate,[decimal]$ShareCount)
    $df = [decimal]1
    $pv = [decimal]0
    foreach ($row in $Result.Rows) {
        $df = $df*([decimal]1+$Rate)
        $pv += $row.OwnerCash/$df
    }
    if ($null -ne $Result.Terminal) {
        $pv += ($Result.Terminal.OwnerCash/($Rate-$Result.Terminal.Growth))/$df
    }
    if ($pv -lt 0) { $pv = [decimal]0 }
    return $pv/$ShareCount
}

function Print-RateBridge([string]$Name,[decimal]$OutsideRate) {
    $weightedBase = [decimal]0
    $weightedOutside = [decimal]0
    "RATE BRIDGE: $Name rate=$($OutsideRate.ToString('P2'))"
    "Outcome|Base value|Outside-rate value|Effect"
    for ($i=0; $i -lt $results.Count; $i++) {
        $base = Revalue-AtRate $results[$i] $modelRate $shares
        $outside = Revalue-AtRate $results[$i] $OutsideRate $shares
        $weightedBase += $probabilities[$i]*$base
        $weightedOutside += $probabilities[$i]*$outside
        "{0}|{1:N4}|{2:N4}|{3:N4}" -f $ids[$i],$base,$outside,($outside-$base)
    }
    "Weighted|{0:N4}|{1:N4}|{2:N4}" -f $weightedBase,$weightedOutside,($weightedOutside-$weightedBase)
}

Print-RateBridge 'Morningstar June 2026' ([decimal]0.0950)
Print-RateBridge 'Henry Fund February 2026' ([decimal]0.0993)

function Print-ShareBridge([string]$Name,[decimal]$OutsideShares) {
    $weightedEffect = [decimal]0
    "SHARE BRIDGE: $Name shares=$($OutsideShares.ToString('N6')) million"
    "Outcome|Base value|Outside-share value|Effect"
    for ($i=0; $i -lt $results.Count; $i++) {
        $base = Revalue-AtRate $results[$i] $modelRate $shares
        $outside = Revalue-AtRate $results[$i] $modelRate $OutsideShares
        $weightedEffect += $probabilities[$i]*($outside-$base)
        "{0}|{1:N4}|{2:N4}|{3:N4}" -f $ids[$i],$base,$outside,($outside-$base)
    }
    "Weighted effect|{0:N4}" -f $weightedEffect
}

Print-ShareBridge 'Morningstar quote page' ([decimal]2660.0)
Print-ShareBridge 'Henry Fund' ([decimal]2646.0)

function Revalue-TerminalGrowth {
    param($Result,[decimal]$Growth)
    if ($null -eq $Result.Terminal) { return [decimal]0 }
    $p10 = $Result.Rows[9]
    $config = $Result.Config
    $originalGrowth = $Result.Terminal.Growth
    $provisionRate = $config.ProvisionRate[9]
    # Recover P10 loans from the model's P11 average-loan provision calculation.
    $p10Loans = ($Result.Terminal.Provision/$provisionRate)/([decimal]1+$originalGrowth/[decimal]2)
    $terminalRevenue = $p10.ReportedRevenue*([decimal]1+$Growth)
    $terminalLoans = $p10Loans*([decimal]1+$Growth)
    $averageLoans = ($p10Loans+$terminalLoans)/[decimal]2
    $expense = $terminalRevenue*$config.ExpenseRatio[9]
    $provision = $averageLoans*$provisionRate
    $otherLoss = $terminalRevenue*$config.OtherLossRatio[9]
    $pretax = $terminalRevenue-$expense-$provision-$otherLoss
    $tax = $pretax*$config.TaxRate[9]
    $preferredDividend = $p10.PreferredDividend*[decimal]1.02
    $commonNi = $pretax-$tax-$preferredDividend
    $netInvestment = $p10.Rwa*$Growth*$investedCapitalPerRwa
    $ownerCash = $commonNi-([decimal]1-$L)*$netInvestment
    $terminalPv = ($ownerCash/($modelRate-$Growth))/$p10.DiscountFactor
    $equity = $Result.PvExplicit+$terminalPv
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity/$shares
}

$henryTerminalGrowth = [decimal]0.030
$weightedTerminalGrowthEffect = [decimal]0
"TERMINAL-GROWTH BRIDGE: Henry Fund g=3.00%, one convention at a time"
"Outcome|Base value|3%-growth value|Effect"
for ($i=0; $i -lt $results.Count; $i++) {
    $base = Revalue-AtRate $results[$i] $modelRate $shares
    $outside = Revalue-TerminalGrowth $results[$i] $henryTerminalGrowth
    $effect = $outside-$base
    $weightedTerminalGrowthEffect += $probabilities[$i]*$effect
    "{0}|{1:N4}|{2:N4}|{3:N4}" -f $ids[$i],$base,$outside,$effect
}
"Weighted effect|{0:N4}" -f $weightedTerminalGrowthEffect
