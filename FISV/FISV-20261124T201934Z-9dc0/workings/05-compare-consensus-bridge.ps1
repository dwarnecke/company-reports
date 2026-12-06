# Fiserv compare-stage consensus rebase and outside-method bridge
# Valuation date: 2026-11-24
# Units: USD millions except EPS and per-share values

# Run-date and share inputs
[decimal]$Shares = 533.6
[decimal]$DaysFY2026InP1 = 37
[decimal]$DaysFY2027InP1 = 328
[decimal]$DaysInYear = 365

# Consensus inputs from Tenet/Intrinio/FMP, consensus dated 2026-11-20
# Revenue is Street-basis USD millions; EPS is non-GAAP/Street basis.
[decimal]$ConsensusRevenueFY2026 = 19500
[decimal]$ConsensusRevenueFY2027 = 20200
[decimal]$ConsensusRevenueFY2028 = 20900
[decimal]$ConsensusEpsFY2026 = 7.29
[decimal]$ConsensusEpsFY2027 = 7.95
[decimal]$ConsensusEpsFY2028 = 8.99

# Corrected refute-stage period 1 and 2 schedules
[decimal]$P_O1 = 0.35
[decimal]$P_O2 = 0.40
[decimal]$P_O3 = 0.20
[decimal]$P_O4 = 0.05

[decimal]$O1RevenueP1 = 20216.3
[decimal]$O1RevenueP2 = 21082.1
[decimal]$O1NetIncomeP1 = 2522.2
[decimal]$O1NetIncomeP2 = 3084.7

[decimal]$O2RevenueP1 = 19729.7
[decimal]$O2RevenueP2 = 20076.7
[decimal]$O2NetIncomeP1 = 2280.6
[decimal]$O2NetIncomeP2 = 2565.4

[decimal]$O3RevenueP1 = 18892.4
[decimal]$O3RevenueP2 = 18371.4
[decimal]$O3NetIncomeP1 = 1797.6
[decimal]$O3NetIncomeP2 = 1610.3

# Corrected outcome values and Morningstar outside value
[decimal]$O1Value = 118.2159
[decimal]$O2Value = 82.5586
[decimal]$O3Value = 39.9401
[decimal]$O4Value = 0
[decimal]$MorningstarFairValue = 106.00

# Small known decimal check required before the working.
[decimal]$KnownCheck = [decimal]1 / [decimal]8
if ($KnownCheck -ne [decimal]0.125) { throw "Decimal check failed" }
Write-Output ("Known decimal check: {0}" -f $KnownCheck)
[decimal]$ProbabilityCheck = $P_O1 + $P_O2 + $P_O3 + $P_O4
if ($ProbabilityCheck -ne [decimal]1.00) { throw "Probability check failed" }
Write-Output ("Probability check: {0:N2}" -f $ProbabilityCheck)

[decimal]$W2026P1 = $DaysFY2026InP1 / $DaysInYear
[decimal]$W2027P1 = $DaysFY2027InP1 / $DaysInYear

function Get-RebasedValue {
    param(
        [decimal]$Earlier,
        [decimal]$Later
    )
    return ($Earlier * $W2026P1) + ($Later * $W2027P1)
}

[decimal]$ConsensusRevenueP1 = Get-RebasedValue $ConsensusRevenueFY2026 $ConsensusRevenueFY2027
[decimal]$ConsensusRevenueP2 = Get-RebasedValue $ConsensusRevenueFY2027 $ConsensusRevenueFY2028
[decimal]$ConsensusEpsP1 = Get-RebasedValue $ConsensusEpsFY2026 $ConsensusEpsFY2027
[decimal]$ConsensusEpsP2 = Get-RebasedValue $ConsensusEpsFY2027 $ConsensusEpsFY2028
[decimal]$ConsensusNetIncomeP1 = $ConsensusEpsP1 * $Shares
[decimal]$ConsensusNetIncomeP2 = $ConsensusEpsP2 * $Shares

# O4 is a recovery valuation without operating schedules. The comparable
# probability-weighted operating series therefore conditions on O1-O3.
[decimal]$GoingConcernProbability = $P_O1 + $P_O2 + $P_O3
[decimal]$PwRevenueP1 = (($P_O1 * $O1RevenueP1) + ($P_O2 * $O2RevenueP1) + ($P_O3 * $O3RevenueP1)) / $GoingConcernProbability
[decimal]$PwRevenueP2 = (($P_O1 * $O1RevenueP2) + ($P_O2 * $O2RevenueP2) + ($P_O3 * $O3RevenueP2)) / $GoingConcernProbability
[decimal]$PwNetIncomeP1 = (($P_O1 * $O1NetIncomeP1) + ($P_O2 * $O2NetIncomeP1) + ($P_O3 * $O3NetIncomeP1)) / $GoingConcernProbability
[decimal]$PwNetIncomeP2 = (($P_O1 * $O1NetIncomeP2) + ($P_O2 * $O2NetIncomeP2) + ($P_O3 * $O3NetIncomeP2)) / $GoingConcernProbability
[decimal]$PwEpsP1 = $PwNetIncomeP1 / $Shares
[decimal]$PwEpsP2 = $PwNetIncomeP2 / $Shares
[decimal]$O2EpsP1 = $O2NetIncomeP1 / $Shares
[decimal]$O2EpsP2 = $O2NetIncomeP2 / $Shares

# Gap is consensus adjusted net income minus O2 GAAP-like net income.
# Basis cannot be quantified prospectively, so margin is an algebraic residual
# after an unknown basis term B: Margin = residual-before-basis - B.
[decimal]$GapP1 = $ConsensusNetIncomeP1 - $O2NetIncomeP1
[decimal]$GapP2 = $ConsensusNetIncomeP2 - $O2NetIncomeP2
[decimal]$O2MarginP1 = $O2NetIncomeP1 / $O2RevenueP1
[decimal]$O2MarginP2 = $O2NetIncomeP2 / $O2RevenueP2
[decimal]$ScaleP1 = ($ConsensusRevenueP1 - $O2RevenueP1) * $O2MarginP1
[decimal]$ScaleP2 = ($ConsensusRevenueP2 - $O2RevenueP2) * $O2MarginP2
[decimal]$MarginBeforeBasisP1 = $GapP1 - $ScaleP1
[decimal]$MarginBeforeBasisP2 = $GapP2 - $ScaleP2
if (($ScaleP1 + $MarginBeforeBasisP1) -ne $GapP1) { throw "P1 gap check failed" }
if (($ScaleP2 + $MarginBeforeBasisP2) -ne $GapP2) { throw "P2 gap check failed" }

# Morningstar bridge. First remove only the explicit distress state, then use
# O1 as the nearest run-disclosed proxy for Morningstar's stated mid-single-
# digit growth/stable-margin narrow-moat path. Remaining conventions are not
# disclosed by Morningstar and are not reverse engineered.
[decimal]$WeightedValue = ($P_O1 * $O1Value) + ($P_O2 * $O2Value) + ($P_O3 * $O3Value) + ($P_O4 * $O4Value)
[decimal]$NoDistressValue = $WeightedValue / $GoingConcernProbability
[decimal]$NoDistressEffect = $NoDistressValue - $WeightedValue
[decimal]$RecoveryProxyEffect = $O1Value - $NoDistressValue
[decimal]$UnattributedMorningstarResidual = $MorningstarFairValue - $O1Value

Write-Output ""
Write-Output "Consensus rebase"
Write-Output "Period | Revenue | Net income at 533.6 shares | EPS"
Write-Output ("P1 | {0:N1} | {1:N1} | {2:N4}" -f $ConsensusRevenueP1, $ConsensusNetIncomeP1, $ConsensusEpsP1)
Write-Output ("P2 | {0:N1} | {1:N1} | {2:N4}" -f $ConsensusRevenueP2, $ConsensusNetIncomeP2, $ConsensusEpsP2)

Write-Output ""
Write-Output "Probability-weighted going-concern model (O1-O3 normalized)"
Write-Output ("P1 | {0:N1} | {1:N1} | {2:N4}" -f $PwRevenueP1, $PwNetIncomeP1, $PwEpsP1)
Write-Output ("P2 | {0:N1} | {1:N1} | {2:N4}" -f $PwRevenueP2, $PwNetIncomeP2, $PwEpsP2)

Write-Output ""
Write-Output "Most-likely O2"
Write-Output ("P1 | {0:N1} | {1:N1} | {2:N4}" -f $O2RevenueP1, $O2NetIncomeP1, $O2EpsP1)
Write-Output ("P2 | {0:N1} | {1:N1} | {2:N4}" -f $O2RevenueP2, $O2NetIncomeP2, $O2EpsP2)

Write-Output ""
Write-Output "Net-income gap decomposition (consensus minus O2)"
Write-Output "Period | Gap | Scale | Margin before unknown basis"
Write-Output ("P1 | {0:N1} | {1:N1} | {2:N1} - B1" -f $GapP1, $ScaleP1, $MarginBeforeBasisP1)
Write-Output ("P2 | {0:N1} | {1:N1} | {2:N1} - B2" -f $GapP2, $ScaleP2, $MarginBeforeBasisP2)

Write-Output ""
Write-Output "Morningstar diagnostic bridge"
Write-Output ("Starting weighted value: {0:N4}" -f $WeightedValue)
Write-Output ("Exclude O4 and renormalize going concerns: effect {0:N4}; level {1:N4}" -f $NoDistressEffect, $NoDistressValue)
Write-Output ("Use O1 recovery proxy: effect {0:N4}; level {1:N4}" -f $RecoveryProxyEffect, $O1Value)
Write-Output ("Morningstar value: {0:N2}; residual after disclosed proxy: {1:N4}" -f $MorningstarFairValue, $UnattributedMorningstarResidual)
