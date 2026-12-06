Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NTLA stage 05 compare. Monetary amounts are USD millions except EPS and per-share value.
# Outside estimate inputs retrieved 2026-11-12 CST.
[decimal]$Shares = 152.357158

# MarketScreener projected income statement snapshot; page timestamp 2026-11-10.
[decimal]$MSRev2026 = 43.66
[decimal]$MSRev2027 = 121.70
[decimal]$MSRev2028 = 370.40
[decimal]$MSNI2026 = -439.90
[decimal]$MSNI2027 = -395.40
[decimal]$MSNI2028 = -251.50

# QDD Research consensus snapshot published 2026-11-10. EPS is explicitly normalized.
[decimal]$QDDRev2026 = 46.90
[decimal]$QDDRev2027 = 80.00
[decimal]$QDDRev2028 = 198.00
[decimal]$QDDEPS2026 = -3.21
[decimal]$QDDEPS2027 = -2.83
[decimal]$QDDEPS2028 = -2.29

# Run-model period values from the corrected refute-stage schedules.
[decimal]$O2RevP1 = 132.500
[decimal]$O2NIP1 = -468.184
[decimal]$O2RevP2 = 703.500
[decimal]$O2NIP2 = -259.375
[decimal]$PWRevP1 = 80.200
[decimal]$PWNIP1 = -439.184
[decimal]$PWRevP2 = 388.580
[decimal]$PWNIP2 = -266.96612
[decimal]$NoncurrentMarketableSecurities = 140.697

# Period 1 is 2026-11-13 through 2027-11-12: 49 calendar days of FY2026 and
# 316 days of FY2027. Period 2 is 49 days of FY2027 and 317 days of leap FY2028.
[decimal]$P1FY2026 = 49 / 365
[decimal]$P1FY2027 = 316 / 365
[decimal]$P2FY2027 = 49 / 365
[decimal]$P2FY2028 = 317 / 366

# Required decimal-engine control.
[decimal]$Control = 1
1..2 | ForEach-Object { $Control *= [decimal]1.10 }
if ($Control -ne [decimal]1.2100) { throw "Decimal control failed: $Control" }

function Rebase-Period1([decimal]$FY2026,[decimal]$FY2027) {
    return $FY2026*$P1FY2026 + $FY2027*$P1FY2027
}
function Rebase-Period2([decimal]$FY2027,[decimal]$FY2028) {
    return $FY2027*$P2FY2027 + $FY2028*$P2FY2028
}

[decimal]$MSRevP1 = Rebase-Period1 $MSRev2026 $MSRev2027
[decimal]$MSNIP1 = Rebase-Period1 $MSNI2026 $MSNI2027
[decimal]$MSRevP2 = Rebase-Period2 $MSRev2027 $MSRev2028
[decimal]$MSNIP2 = Rebase-Period2 $MSNI2027 $MSNI2028

[decimal]$QDDRevP1 = Rebase-Period1 $QDDRev2026 $QDDRev2027
[decimal]$QDDEPSP1 = Rebase-Period1 $QDDEPS2026 $QDDEPS2027
[decimal]$QDDNIP1 = $QDDEPSP1*$Shares
[decimal]$QDDRevP2 = Rebase-Period2 $QDDRev2027 $QDDRev2028
[decimal]$QDDEPSP2 = Rebase-Period2 $QDDEPS2027 $QDDEPS2028
[decimal]$QDDNIP2 = $QDDEPSP2*$Shares

# Gap convention: consensus net income minus O2 net income. Because the outside
# provider does not publish a basis bridge, basis is set to zero for arithmetic
# and remains embedded in the residual margin/basis line. Scale follows policy:
# revenue difference times O2 net margin.
[decimal]$GapP1 = $MSNIP1-$O2NIP1
[decimal]$ScaleP1 = ($MSRevP1-$O2RevP1)*($O2NIP1/$O2RevP1)
[decimal]$ResidualP1 = $GapP1-$ScaleP1
[decimal]$GapP2 = $MSNIP2-$O2NIP2
[decimal]$ScaleP2 = ($MSRevP2-$O2RevP2)*($O2NIP2/$O2RevP2)
[decimal]$ResidualP2 = $GapP2-$ScaleP2

Write-Output ("CONTROL={0:F4}|shares={1:F6}|P1_weights={2:F12}+{3:F12}|P2_weights={4:F12}+{5:F12}" -f $Control,$Shares,$P1FY2026,$P1FY2027,$P2FY2027,$P2FY2028)
Write-Output ("CONSENSUS|P1|MarketScreener|revenue={0:F6}|net_income={1:F6}|eps={2:F6}" -f $MSRevP1,$MSNIP1,($MSNIP1/$Shares))
Write-Output ("CONSENSUS|P2|MarketScreener|revenue={0:F6}|net_income={1:F6}|eps={2:F6}" -f $MSRevP2,$MSNIP2,($MSNIP2/$Shares))
Write-Output ("CONSENSUS|P1|QDD normalized|revenue={0:F6}|implied_net_income={1:F6}|eps={2:F6}" -f $QDDRevP1,$QDDNIP1,$QDDEPSP1)
Write-Output ("CONSENSUS|P2|QDD normalized|revenue={0:F6}|implied_net_income={1:F6}|eps={2:F6}" -f $QDDRevP2,$QDDNIP2,$QDDEPSP2)
Write-Output ("MODEL|P1|probability weighted|revenue={0:F6}|net_income={1:F6}|eps={2:F6}" -f $PWRevP1,$PWNIP1,($PWNIP1/$Shares))
Write-Output ("MODEL|P2|probability weighted|revenue={0:F6}|net_income={1:F6}|eps={2:F6}" -f $PWRevP2,$PWNIP2,($PWNIP2/$Shares))
Write-Output ("MODEL|P1|O2 highest probability|revenue={0:F6}|net_income={1:F6}|eps={2:F6}" -f $O2RevP1,$O2NIP1,($O2NIP1/$Shares))
Write-Output ("MODEL|P2|O2 highest probability|revenue={0:F6}|net_income={1:F6}|eps={2:F6}" -f $O2RevP2,$O2NIP2,($O2NIP2/$Shares))
Write-Output ("GAP|P1|total={0:F6}|basis_arithmetic=0.000000|scale={1:F6}|residual_margin_and_basis={2:F6}|check={3:F6}" -f $GapP1,$ScaleP1,$ResidualP1,($ScaleP1+$ResidualP1))
Write-Output ("GAP|P2|total={0:F6}|basis_arithmetic=0.000000|scale={1:F6}|residual_margin_and_basis={2:F6}|check={3:F6}" -f $GapP2,$ScaleP2,$ResidualP2,($ScaleP2+$ResidualP2))

# QDD's $474m "cash & short-term investments" omits the filing's noncurrent
# marketable securities. Show the erroneous-substitution bound without applying it.
[decimal]$OmittedAssetPerShare = $NoncurrentMarketableSecurities/$Shares
[decimal]$OmittedAssetWeightedEffect = -$OmittedAssetPerShare*([decimal]0.20+[decimal]0.32+[decimal]0.08)
Write-Output ("OUTSIDE_CASH_CLASSIFICATION|omitted_asset={0:F3}|O1_O2_O4_effect={1:F6}|weighted_effect={2:F6}" -f $NoncurrentMarketableSecurities,(-$OmittedAssetPerShare),$OmittedAssetWeightedEffect)
