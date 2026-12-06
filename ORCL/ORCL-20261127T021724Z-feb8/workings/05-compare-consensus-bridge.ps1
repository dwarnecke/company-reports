# Oracle Corporation compare-stage calculations.
# USD millions except EPS and per-share values. All arithmetic is [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }

# Inputs: consensus as of 2026-11-19 to 2026-11-23, fiscal years ending May.
[decimal]$ConsensusRevenueFY27 = D '90460'
[decimal]$ConsensusRevenueFY28 = D '131430'
[decimal]$ConsensusRevenueFY29 = D '181150'
[decimal]$ConsensusAdjustedEPSFY27 = D '8.15'
[decimal]$ConsensusAdjustedEPSFY28 = D '11.10'
[decimal]$ConsensusAdjustedEPSFY29 = D '15.77'
[decimal]$RunShares = D '3175.181182'

# A's stated SBC expense, used only for the computable adjusted/GAAP basis gap.
[decimal]$ASBCP1 = D '5975'
[decimal]$ASBCP2 = D '7054'
[decimal]$ModelTaxRate = D '0.20'

# VertexUno method inputs disclosed in its 2026-11-12 report.
[decimal]$OutsideDiscountRate = D '0.05'
[decimal]$OutsideMatureCashMultiple = D '25'
[decimal]$OutsideClaimsAheadOfCommon = D '92945'
[decimal]$OutsideShares = D '3109.942897'

# Load the corrected outcome schedules; no model input is changed here.
. .\04-refute-recompute.ps1 | Out-Null

# Small known check required by policy.
[decimal]$Known = (D '100') / ((D '1') + (D '0.10'))
if ($Known -ne (D '90.90909090909090909090909091')) { throw "Known calculation failed: $Known" }

function Rebase-Period {
    param([decimal]$First,[decimal]$Second,[datetime]$Start,[datetime]$FiscalBoundary,[datetime]$End)
    [decimal]$daysFirst = [decimal](($FiscalBoundary - $Start).Days)
    [decimal]$daysTotal = [decimal](($End - $Start).Days)
    [decimal]$daysSecond = $daysTotal - $daysFirst
    return (($First * $daysFirst) + ($Second * $daysSecond)) / $daysTotal
}

[decimal]$ConsensusRevenueP1 = Rebase-Period $ConsensusRevenueFY27 $ConsensusRevenueFY28 ([datetime]'2026-11-26') ([datetime]'2027-05-31') ([datetime]'2027-11-26')
[decimal]$ConsensusRevenueP2 = Rebase-Period $ConsensusRevenueFY28 $ConsensusRevenueFY29 ([datetime]'2027-11-26') ([datetime]'2028-05-31') ([datetime]'2028-11-26')
[decimal]$ConsensusEPSP1 = Rebase-Period $ConsensusAdjustedEPSFY27 $ConsensusAdjustedEPSFY28 ([datetime]'2026-11-26') ([datetime]'2027-05-31') ([datetime]'2027-11-26')
[decimal]$ConsensusEPSP2 = Rebase-Period $ConsensusAdjustedEPSFY28 $ConsensusAdjustedEPSFY29 ([datetime]'2027-11-26') ([datetime]'2028-05-31') ([datetime]'2028-11-26')
[decimal]$ConsensusNetIncomeP1 = $ConsensusEPSP1 * $RunShares
[decimal]$ConsensusNetIncomeP2 = $ConsensusEPSP2 * $RunShares

# Probability-weighted operating figures are conditional on the four modeled
# going concerns because E is a recovery outcome with no operating schedule.
[decimal]$GoingConcernProbability = D '0'
[decimal]$PWRevenueP1 = D '0'; [decimal]$PWRevenueP2 = D '0'
[decimal]$PWNetIncomeP1 = D '0'; [decimal]$PWNetIncomeP2 = D '0'
foreach ($x in $Results) {
    $p = $x.Outcome.Probability
    $GoingConcernProbability += $p
    $PWRevenueP1 += $p * $x.Corrected.Rows[0].Revenue
    $PWRevenueP2 += $p * $x.Corrected.Rows[1].Revenue
    $PWNetIncomeP1 += $p * $x.Corrected.Rows[0].NetIncome
    $PWNetIncomeP2 += $p * $x.Corrected.Rows[1].NetIncome
}
$PWRevenueP1 /= $GoingConcernProbability; $PWRevenueP2 /= $GoingConcernProbability
$PWNetIncomeP1 /= $GoingConcernProbability; $PWNetIncomeP2 /= $GoingConcernProbability
[decimal]$PWEPSP1 = $PWNetIncomeP1 / $RunShares
[decimal]$PWEPSP2 = $PWNetIncomeP2 / $RunShares

$AResult = $Results | Where-Object { $_.Outcome.ID -eq 'A' }
[decimal]$ARevenueP1 = $AResult.Corrected.Rows[0].Revenue
[decimal]$ARevenueP2 = $AResult.Corrected.Rows[1].Revenue
[decimal]$ANetIncomeP1 = $AResult.Corrected.Rows[0].NetIncome
[decimal]$ANetIncomeP2 = $AResult.Corrected.Rows[1].NetIncome
[decimal]$AEPSP1 = $ANetIncomeP1 / $RunShares
[decimal]$AEPSP2 = $ANetIncomeP2 / $RunShares

# Consensus-minus-A net-income gaps. Scale applies A's net margin to the
# revenue difference; basis quantifies only after-tax SBC, and margin is the
# arithmetic residual (therefore also contains unquantified basis differences).
[decimal]$GapP1 = $ConsensusNetIncomeP1 - $ANetIncomeP1
[decimal]$GapP2 = $ConsensusNetIncomeP2 - $ANetIncomeP2
[decimal]$BasisP1 = $ASBCP1 * ((D '1') - $ModelTaxRate)
[decimal]$BasisP2 = $ASBCP2 * ((D '1') - $ModelTaxRate)
[decimal]$ScaleP1 = ($ConsensusRevenueP1 - $ARevenueP1) * ($ANetIncomeP1 / $ARevenueP1)
[decimal]$ScaleP2 = ($ConsensusRevenueP2 - $ARevenueP2) * ($ANetIncomeP2 / $ARevenueP2)
[decimal]$MarginP1 = $GapP1 - $BasisP1 - $ScaleP1
[decimal]$MarginP2 = $GapP2 - $BasisP2 - $ScaleP2

if (($BasisP1 + $ScaleP1 + $MarginP1) -ne $GapP1) { throw 'P1 gap does not add.' }
if (($BasisP2 + $ScaleP2 + $MarginP2) -ne $GapP2) { throw 'P2 gap does not add.' }

function Weighted-BridgeValue {
    param([decimal]$DiscountRate,[bool]$UseMatureMultiple,[bool]$UseUnlevered,[decimal]$Claims,[decimal]$ShareCount)
    [decimal]$weighted = D '0'
    foreach ($x in $Results) {
        [decimal]$df = D '1'
        [decimal]$pvExplicit = D '0'
        [decimal]$lastCash = D '0'
        foreach ($row in $x.Corrected.Rows) {
            $df = $df / ((D '1') + $DiscountRate)
            [decimal]$cash = if ($UseUnlevered) { ($row.OperatingIncome * ((D '1') - $ModelTaxRate)) - $row.NetInvestment } else { $row.OwnerCashFlow }
            $pvExplicit += $cash * $df
            $lastCash = $cash
        }
        [decimal]$continuing = if ($UseMatureMultiple) { $lastCash * $OutsideMatureCashMultiple } else { $x.Corrected.TerminalValue }
        [decimal]$equity = $pvExplicit + ($continuing * $df) - $Claims
        if ($equity -lt (D '0')) { $equity = D '0' }
        $weighted += $x.Outcome.Probability * ($equity / $ShareCount)
    }
    # E remains a zero recovery and therefore adds zero to the weighted value.
    return $weighted
}

[decimal]$BridgeStart = D '0'
foreach ($x in $Results) { $BridgeStart += $x.Outcome.Probability * $x.Corrected.PerShare }
[decimal]$BridgeMultiple = Weighted-BridgeValue $BaseR $true $false (D '0') $RunShares
[decimal]$BridgeDiscount = Weighted-BridgeValue $OutsideDiscountRate $true $false (D '0') $RunShares
[decimal]$BridgeUnleveredNoClaims = Weighted-BridgeValue $OutsideDiscountRate $true $true (D '0') $RunShares
[decimal]$BridgeUnlevered = Weighted-BridgeValue $OutsideDiscountRate $true $true $OutsideClaimsAheadOfCommon $RunShares
[decimal]$BridgeShares = Weighted-BridgeValue $OutsideDiscountRate $true $true $OutsideClaimsAheadOfCommon $OutsideShares

Write-Output ("Known decimal check={0}" -f $Known)
Write-Output ("Consensus P1 revenue={0:F3}; adjusted EPS={1:F6}; synthetic NI={2:F3}" -f $ConsensusRevenueP1,$ConsensusEPSP1,$ConsensusNetIncomeP1)
Write-Output ("Consensus P2 revenue={0:F3}; adjusted EPS={1:F6}; synthetic NI={2:F3}" -f $ConsensusRevenueP2,$ConsensusEPSP2,$ConsensusNetIncomeP2)
Write-Output ("PW going concern P1 revenue={0:F3}; NI={1:F3}; EPS={2:F6}" -f $PWRevenueP1,$PWNetIncomeP1,$PWEPSP1)
Write-Output ("PW going concern P2 revenue={0:F3}; NI={1:F3}; EPS={2:F6}" -f $PWRevenueP2,$PWNetIncomeP2,$PWEPSP2)
Write-Output ("A P1 revenue={0:F3}; NI={1:F3}; EPS={2:F6}" -f $ARevenueP1,$ANetIncomeP1,$AEPSP1)
Write-Output ("A P2 revenue={0:F3}; NI={1:F3}; EPS={2:F6}" -f $ARevenueP2,$ANetIncomeP2,$AEPSP2)
Write-Output ("Gap P1={0:F3}; basis={1:F3}; scale={2:F3}; margin/residual={3:F3}" -f $GapP1,$BasisP1,$ScaleP1,$MarginP1)
Write-Output ("Gap P2={0:F3}; basis={1:F3}; scale={2:F3}; margin/residual={3:F3}" -f $GapP2,$BasisP2,$ScaleP2,$MarginP2)
Write-Output ("Bridge start={0:F6}" -f $BridgeStart)
Write-Output ("Bridge 25x mature cash={0:F6}; effect={1:F6}" -f $BridgeMultiple,($BridgeMultiple-$BridgeStart))
Write-Output ("Bridge discount 5pct={0:F6}; effect={1:F6}" -f $BridgeDiscount,($BridgeDiscount-$BridgeMultiple))
Write-Output ("Bridge unlevered cash={0:F6}; effect={1:F6}" -f $BridgeUnleveredNoClaims,($BridgeUnleveredNoClaims-$BridgeDiscount))
Write-Output ("Bridge less outside claims={0:F6}; effect={1:F6}" -f $BridgeUnlevered,($BridgeUnlevered-$BridgeUnleveredNoClaims))
Write-Output ("Bridge outside shares={0:F6}; effect={1:F6}" -f $BridgeShares,($BridgeShares-$BridgeUnlevered))
