# FMC Corporation comparison-stage consensus rebase and valuation bridge
# Valuation date: 2026-11-26
# Units: USD millions except per-share figures and rates
# All arithmetic is [decimal]. Discounting is performed by the refute-stage
# Get-Value function, which builds discount factors by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---- Outside-consensus inputs ----
# GNG Research snapshot dated 2026-11-20: Q4 2026 revenue $1.04bn, EPS $0.41.
[decimal]$ConsensusQ42026Revenue = 1040.0
[decimal]$ConsensusQ42026EPS = 0.41
# QDD Research report dated 2026-11-25: FY2027/FY2028 revenue and EPS.
[decimal]$ConsensusFY2027Revenue = 3494.0
[decimal]$ConsensusFY2027EPS = 0.97
[decimal]$ConsensusFY2028Revenue = 3623.0
[decimal]$ConsensusFY2028EPS = 1.36

# Calendar rebase: P1 is 2026-11-27 through 2027-11-26; P2 is the next year.
[decimal]$Q4StubDays = 35.0
[decimal]$Q4Days = 92.0
[decimal]$FiscalStubDays = 330.0
[decimal]$FiscalYearDays = 365.0

# ---- Outside-method bridge inputs ----
# Zyberno snapshot dated 2026-10-29.
[decimal]$ZybernoDiscountRate = 0.1000
[decimal]$ZybernoTerminalGrowth = 0.0250
[decimal]$ZybernoOwnerEarnings = 163.4
[decimal]$ZybernoOwnerEarningsGrowth = 0.0208
[decimal]$ZybernoPublishedValue = 17.48
[decimal]$ZybernoMarketCap = 559.8
[decimal]$ZybernoSharePrice = 4.47
[decimal]$ZybernoImpliedShares = $ZybernoMarketCap / $ZybernoSharePrice

# Reuse the corrected outcomes, probability weights and decimal DCF function.
$RefuteOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

function N2([decimal]$x) { '{0:N2}' -f $x }
function N4([decimal]$x) { '{0:N4}' -f $x }

# Required small known calculation check.
[decimal]$KnownFactor = 1.0 / 1.10
if ($KnownFactor -lt 0.9090 -or $KnownFactor -gt 0.9091) {
    throw 'Known decimal discount check failed.'
}

# Rebase calendar-year consensus to the run's anniversary periods.
[decimal]$ConsensusP1Revenue = $ConsensusQ42026Revenue * $Q4StubDays / $Q4Days + $ConsensusFY2027Revenue * $FiscalStubDays / $FiscalYearDays
[decimal]$ConsensusP1EPS = $ConsensusQ42026EPS * $Q4StubDays / $Q4Days + $ConsensusFY2027EPS * $FiscalStubDays / $FiscalYearDays
[decimal]$ConsensusP1NetIncome = $ConsensusP1EPS * $Shares
[decimal]$ConsensusP2Revenue = $ConsensusFY2027Revenue * ($FiscalYearDays-$FiscalStubDays) / $FiscalYearDays + $ConsensusFY2028Revenue * $FiscalStubDays / $FiscalYearDays
[decimal]$ConsensusP2EPS = $ConsensusFY2027EPS * ($FiscalYearDays-$FiscalStubDays) / $FiscalYearDays + $ConsensusFY2028EPS * $FiscalStubDays / $FiscalYearDays
[decimal]$ConsensusP2NetIncome = $ConsensusP2EPS * $Shares

# The restructuring outcome has no going-concern income statement. Therefore,
# period operating comparisons condition the O1-O3 weights on survival (0.90).
[decimal]$GoingConcernProbability = 0.90
[decimal]$ModelP1Revenue = 0.0
[decimal]$ModelP1NetIncome = 0.0
[decimal]$ModelP2Revenue = 0.0
[decimal]$ModelP2NetIncome = 0.0
foreach ($o in $Outcomes) {
    $v = $Corrected[$o.Id]
    $ModelP1Revenue += $o.Probability * $v.Rows[0].Revenue / $GoingConcernProbability
    $ModelP1NetIncome += $o.Probability * $v.Rows[0].NetIncome / $GoingConcernProbability
    $ModelP2Revenue += $o.Probability * $v.Rows[1].Revenue / $GoingConcernProbability
    $ModelP2NetIncome += $o.Probability * $v.Rows[1].NetIncome / $GoingConcernProbability
}
[decimal]$ModelP1EPS = $ModelP1NetIncome / $Shares
[decimal]$ModelP2EPS = $ModelP2NetIncome / $Shares

$O1P1 = $Corrected['O1'].Rows[0]
$O1P2 = $Corrected['O1'].Rows[1]
[decimal]$O1P1EPS = $O1P1.NetIncome / $Shares
[decimal]$O1P2EPS = $O1P2.NetIncome / $Shares
[decimal]$O1P1NetMargin = $O1P1.NetIncome / $O1P1.Revenue
[decimal]$O1P2NetMargin = $O1P2.NetIncome / $O1P2.Revenue

# Gap = consensus less most-likely O1. Scale applies O1's net margin to the
# revenue difference. Quantified basis is zero after share-count rebasing;
# unreported adjusted-EPS exclusions remain not computable. Margin is the
# residual and therefore includes any such unquantified basis differences.
[decimal]$P1Gap = $ConsensusP1NetIncome - $O1P1.NetIncome
[decimal]$P1Basis = 0.0
[decimal]$P1Scale = ($ConsensusP1Revenue - $O1P1.Revenue) * $O1P1NetMargin
[decimal]$P1MarginResidual = $P1Gap - $P1Basis - $P1Scale
[decimal]$P2Gap = $ConsensusP2NetIncome - $O1P2.NetIncome
[decimal]$P2Basis = 0.0
[decimal]$P2Scale = ($ConsensusP2Revenue - $O1P2.Revenue) * $O1P2NetMargin
[decimal]$P2MarginResidual = $P2Gap - $P2Basis - $P2Scale
[decimal]$P1GapCheck = $P1Basis+$P1Scale+$P1MarginResidual-$P1Gap
[decimal]$P2GapCheck = $P2Basis+$P2Scale+$P2MarginResidual-$P2Gap
if ($P1GapCheck -lt -0.000001 -or $P1GapCheck -gt 0.000001 -or $P2GapCheck -lt -0.000001 -or $P2GapCheck -gt 0.000001) {
    throw 'Consensus gap decomposition failed.'
}

# Bridge the corrected probability-weighted DCF toward disclosed Zyberno
# conventions, one change at a time. O4 remains zero in every bridge step.
function Get-WeightedDCF([decimal]$Rate, [decimal]$Growth) {
    $script:TerminalGrowth = $Growth
    [decimal]$weighted = 0.0
    foreach ($o in $Outcomes) {
        $v = Get-Value -Outcome $o -DiscountRate $Rate -CorrectTerminalLegacy
        $weighted += $o.Probability * $v.PerShare
    }
    return $weighted
}

[decimal]$BridgeBase = $correctedWeighted
[decimal]$BridgeAt10 = Get-WeightedDCF $ZybernoDiscountRate 0.0200
[decimal]$BridgeAt25Growth = Get-WeightedDCF $ZybernoDiscountRate $ZybernoTerminalGrowth
[decimal]$BridgeAtImpliedShares = $BridgeAt25Growth * $Shares / $ZybernoImpliedShares
$script:TerminalGrowth = 0.0200

# Reconstruct the displayed outside inputs as a simple FCFE perpetuity DCF.
# This will not necessarily equal the publisher's output because exact timing
# and terminal conventions are not disclosed.
[decimal]$outsidePV = 0.0
[decimal]$outsideCash = $ZybernoOwnerEarnings
[decimal]$outsideDF = 1.0
[decimal]$outsideOnePeriod = 1.0 / (1.0 + $ZybernoDiscountRate)
for ($i=1; $i -le 10; $i++) {
    $outsideCash *= 1.0 + $ZybernoOwnerEarningsGrowth
    $outsideDF *= $outsideOnePeriod
    $outsidePV += $outsideCash * $outsideDF
}
[decimal]$outsideP11 = $outsideCash * (1.0 + $ZybernoTerminalGrowth)
[decimal]$outsideTerminal = $outsideP11 / ($ZybernoDiscountRate-$ZybernoTerminalGrowth)
[decimal]$outsideReconstructedPerShare = ($outsidePV + $outsideTerminal*$outsideDF) / $ZybernoImpliedShares

Write-Output ('CHECK known one-period 10% factor=' + $KnownFactor)
Write-Output ('CONSENSUS P1 revenue=' + (N2 $ConsensusP1Revenue) + '; netIncome=' + (N2 $ConsensusP1NetIncome) + '; EPS=' + (N4 $ConsensusP1EPS))
Write-Output ('CONSENSUS P2 revenue=' + (N2 $ConsensusP2Revenue) + '; netIncome=' + (N2 $ConsensusP2NetIncome) + '; EPS=' + (N4 $ConsensusP2EPS))
Write-Output ('MODEL PW-GC P1 revenue=' + (N2 $ModelP1Revenue) + '; netIncome=' + (N2 $ModelP1NetIncome) + '; EPS=' + (N4 $ModelP1EPS))
Write-Output ('MODEL PW-GC P2 revenue=' + (N2 $ModelP2Revenue) + '; netIncome=' + (N2 $ModelP2NetIncome) + '; EPS=' + (N4 $ModelP2EPS))
Write-Output ('MODEL O1 P1 revenue=' + (N2 $O1P1.Revenue) + '; netIncome=' + (N2 $O1P1.NetIncome) + '; EPS=' + (N4 $O1P1EPS) + '; netMargin=' + (N4 $O1P1NetMargin))
Write-Output ('MODEL O1 P2 revenue=' + (N2 $O1P2.Revenue) + '; netIncome=' + (N2 $O1P2.NetIncome) + '; EPS=' + (N4 $O1P2EPS) + '; netMargin=' + (N4 $O1P2NetMargin))
Write-Output ('GAP P1 total=' + (N2 $P1Gap) + '; basis=' + (N2 $P1Basis) + '; scale=' + (N2 $P1Scale) + '; marginResidual=' + (N2 $P1MarginResidual))
Write-Output ('GAP P2 total=' + (N2 $P2Gap) + '; basis=' + (N2 $P2Basis) + '; scale=' + (N2 $P2Scale) + '; marginResidual=' + (N2 $P2MarginResidual))
Write-Output ('BRIDGE base=' + (N2 $BridgeBase) + '; at10=' + (N2 $BridgeAt10) + '; rateEffect=' + (N2 ($BridgeAt10-$BridgeBase)))
Write-Output ('BRIDGE at25growth=' + (N2 $BridgeAt25Growth) + '; growthEffect=' + (N2 ($BridgeAt25Growth-$BridgeAt10)))
Write-Output ('BRIDGE impliedShares=' + (N2 $ZybernoImpliedShares) + '; atImpliedShares=' + (N2 $BridgeAtImpliedShares) + '; shareEffect=' + (N2 ($BridgeAtImpliedShares-$BridgeAt25Growth)))
Write-Output ('OUTSIDE reconstructed=' + (N2 $outsideReconstructedPerShare) + '; published=' + (N2 $ZybernoPublishedValue) + '; unexplained=' + (N2 ($ZybernoPublishedValue-$outsideReconstructedPerShare)))
