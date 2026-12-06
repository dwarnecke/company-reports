# KLAR Stage 05 Compare calculations
# All monetary inputs and outputs are USD millions except per-share values.
# This script consumes the Refute-corrected outcome schedules, rebases public
# calendar-quarter consensus to the valuation periods, decomposes the gap to
# O2, and changes outside valuation conventions one at a time.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-arithmetic test required by the analytical policy.
[decimal]$Known = [decimal]2 + [decimal]3
if ($Known -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }

# Refute-corrected schedules and constants. Suppress their report output; the
# objects $Audit, $Outcomes, $DilutedShares, $Hurdle and $weightedCorrected are
# the inputs to this stage.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function F([decimal]$x, [int]$n = 6) {
    return $x.ToString("F$n", [Globalization.CultureInfo]::InvariantCulture)
}

# Public consensus input: MarketScreener projected income statement, captured
# November 9, 2026. It labels these as USD millions. FY2026-27 revenue is also
# cross-checked to Equibles and S&P Global/StockAnalysis. The 2028 H2 quarterly
# split is not published, so only the portion of the disclosed H2 total inside
# P2 is prorated evenly by calendar day.
[decimal]$C_Q4_2026_Revenue = 1115
[decimal]$C_Q4_2026_NI = 40.8
[decimal]$C_Q1_2027_Revenue = 1067
[decimal]$C_Q1_2027_NI = 22.5
[decimal]$C_Q2_2027_Revenue = 1145
[decimal]$C_Q2_2027_NI = 51.27
[decimal]$C_Q3_2027_Revenue = 1158
[decimal]$C_Q3_2027_NI = 6.746
[decimal]$C_Q4_2027_Revenue = 1362
[decimal]$C_Q4_2027_NI = 121.1
[decimal]$C_FY2028_Revenue = 5465
[decimal]$C_FY2028_NI = 384.6
[decimal]$C_Q1_2028_Revenue = 1223
[decimal]$C_Q1_2028_NI = 65.1
[decimal]$C_Q2_2028_Revenue = 1306
[decimal]$C_Q2_2028_NI = 87.06

[decimal]$C_H2_2028_Revenue = $C_FY2028_Revenue - $C_Q1_2028_Revenue - $C_Q2_2028_Revenue
[decimal]$C_H2_2028_NI = $C_FY2028_NI - $C_Q1_2028_NI - $C_Q2_2028_NI

# P1: Nov. 10, 2026-Nov. 9, 2027: 52/92 of Q4'26, Q1-Q3'27,
# and 40/92 of Q4'27. P2: the remaining 52/92 of Q4'27, Q1-Q2'28,
# and 132/184 of H2'28.
[decimal]$C_P1_Revenue = $C_Q4_2026_Revenue*52/92 + $C_Q1_2027_Revenue + $C_Q2_2027_Revenue + $C_Q3_2027_Revenue + $C_Q4_2027_Revenue*40/92
[decimal]$C_P1_NI = $C_Q4_2026_NI*52/92 + $C_Q1_2027_NI + $C_Q2_2027_NI + $C_Q3_2027_NI + $C_Q4_2027_NI*40/92
[decimal]$C_P2_Revenue = $C_Q4_2027_Revenue*52/92 + $C_Q1_2028_Revenue + $C_Q2_2028_Revenue + $C_H2_2028_Revenue*132/184
[decimal]$C_P2_NI = $C_Q4_2027_NI*52/92 + $C_Q1_2028_NI + $C_Q2_2028_NI + $C_H2_2028_NI*132/184

$CompareRows = @()
for ($p = 0; $p -lt 2; $p++) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    for ($i = 0; $i -lt $Audit.Count; $i++) {
        $weightedRevenue += [decimal]$Outcomes[$i].Probability * [decimal]$Audit[$i].Rows[$p].Revenue
        $weightedNI += [decimal]$Outcomes[$i].Probability * [decimal]$Audit[$i].Rows[$p].CommonNI
    }
    [decimal]$consRevenue = if ($p -eq 0) { $C_P1_Revenue } else { $C_P2_Revenue }
    [decimal]$consNI = if ($p -eq 0) { $C_P1_NI } else { $C_P2_NI }
    [decimal]$o2Revenue = [decimal]$Audit[1].Rows[$p].Revenue
    [decimal]$o2NI = [decimal]$Audit[1].Rows[$p].CommonNI
    [decimal]$o2Margin = $o2NI / $o2Revenue
    [decimal]$gap = $consNI - $o2NI
    [decimal]$basis = 0 # no named basis adjustment is disclosed in the aggregator's GAAP net-income series
    [decimal]$scale = ($consRevenue - $o2Revenue) * $o2Margin
    [decimal]$margin = $gap - $basis - $scale
    $CompareRows += [pscustomobject]@{
        Period = $p + 1
        ConsensusRevenue = $consRevenue
        ConsensusNI = $consNI
        ConsensusEPS = $consNI / $DilutedShares
        WeightedRevenue = $weightedRevenue
        WeightedNI = $weightedNI
        WeightedEPS = $weightedNI / $DilutedShares
        O2Revenue = $o2Revenue
        O2NI = $o2NI
        O2EPS = $o2NI / $DilutedShares
        Gap = $gap
        Basis = $basis
        Scale = $scale
        Margin = $margin
    }
}

# Outside method bridge 1: KTH Finance Society used 8.2% WACC. Change the
# discount convention only; the Refute terminal RONC discipline moves with r.
[decimal]$BaseHurdle = $Hurdle
[decimal]$KTHRate = 0.082
$BaseValues = @($Audit | ForEach-Object { [decimal]$_.CorrectedPerShare })
$Hurdle = $KTHRate
$KTHRateAudit = @()
[decimal]$KTHRateWeighted = 0
foreach ($o in $Outcomes) {
    $a = Audit-Outcome $o $L
    $KTHRateAudit += $a
    $KTHRateWeighted += [decimal]$o.Probability * [decimal]$a.CorrectedPerShare
}
$Hurdle = $BaseHurdle

# Outside method bridge 2: KTH used 2.0% terminal growth. Change only g.
$OldGrowth = @($Outcomes | ForEach-Object { [decimal]$_.TerminalGrowth })
for ($i = 0; $i -lt $Outcomes.Count; $i++) { $Outcomes[$i].TerminalGrowth = [decimal]0.02 }
$KTHGrowthAudit = @()
[decimal]$KTHGrowthWeighted = 0
foreach ($o in $Outcomes) {
    $a = Audit-Outcome $o $L
    $KTHGrowthAudit += $a
    $KTHGrowthWeighted += [decimal]$o.Probability * [decimal]$a.CorrectedPerShare
}
for ($i = 0; $i -lt $Outcomes.Count; $i++) { $Outcomes[$i].TerminalGrowth = $OldGrowth[$i] }

# Outside method bridge 3: KTH's 2025 report used 377.794m shares.
[decimal]$KTHShares = 377.794
[decimal]$KTHShareRebaseValue = $weightedCorrected * $DilutedShares / $KTHShares

# Diagnostics for two outside balance-sheet/legal claims. Neither is applied.
[decimal]$KTHClaimedNetCash = 5500
[decimal]$KTHNetCashPerShare = $KTHClaimedNetCash / $DilutedShares
[decimal]$GoogleGrossJudgment = 2100
[decimal]$GoogleGrossPerShare = $GoogleGrossJudgment / $DilutedShares

Write-Output "SELFTEST|2+3=$(F $Known 0)"
Write-Output "INPUTS|valuationDate=2026-11-09|shares=$(F $DilutedShares 6)|r=$(F $BaseHurdle 6)|weightedValue=$(F $weightedCorrected 6)|probability=$(F (($Outcomes | Measure-Object Probability -Sum).Sum) 9)"
Write-Output "CONSENSUS_METHOD|P1=52/92_Q4_2026+Q1-Q3_2027+40/92_Q4_2027|P2=52/92_Q4_2027+Q1-Q2_2028+132/184_H2_2028"
foreach ($x in $CompareRows) {
    Write-Output "CONSENSUS|P$($x.Period)|revenue=$(F $x.ConsensusRevenue 3)|NI=$(F $x.ConsensusNI 3)|EPS=$(F $x.ConsensusEPS 4)"
    Write-Output "WEIGHTED_MODEL|P$($x.Period)|revenue=$(F $x.WeightedRevenue 3)|NI=$(F $x.WeightedNI 3)|EPS=$(F $x.WeightedEPS 4)"
    Write-Output "O2|P$($x.Period)|revenue=$(F $x.O2Revenue 3)|NI=$(F $x.O2NI 3)|EPS=$(F $x.O2EPS 4)"
    Write-Output "GAP_CONSENSUS_MINUS_O2|P$($x.Period)|gap=$(F $x.Gap 3)|basis=$(F $x.Basis 3)|scale=$(F $x.Scale 3)|margin=$(F $x.Margin 3)|check=$(F ($x.Basis+$x.Scale+$x.Margin-$x.Gap) 9)"
}
for ($i = 0; $i -lt $Outcomes.Count; $i++) {
    Write-Output "RATE_BRIDGE|$($Outcomes[$i].Id)|base=$(F $BaseValues[$i] 6)|at8.2=$(F $KTHRateAudit[$i].CorrectedPerShare 6)|effect=$(F ($KTHRateAudit[$i].CorrectedPerShare-$BaseValues[$i]) 6)"
    Write-Output "GROWTH_BRIDGE|$($Outcomes[$i].Id)|base=$(F $BaseValues[$i] 6)|at2.0=$(F $KTHGrowthAudit[$i].CorrectedPerShare 6)|effect=$(F ($KTHGrowthAudit[$i].CorrectedPerShare-$BaseValues[$i]) 6)"
}
Write-Output "RATE_BRIDGE_WEIGHTED|base=$(F $weightedCorrected 6)|at8.2=$(F $KTHRateWeighted 6)|effect=$(F ($KTHRateWeighted-$weightedCorrected) 6)"
Write-Output "GROWTH_BRIDGE_WEIGHTED|base=$(F $weightedCorrected 6)|at2.0=$(F $KTHGrowthWeighted 6)|effect=$(F ($KTHGrowthWeighted-$weightedCorrected) 6)"
Write-Output "SHARE_BRIDGE|baseShares=$(F $DilutedShares 6)|outsideShares=$(F $KTHShares 6)|base=$(F $weightedCorrected 6)|rebased=$(F $KTHShareRebaseValue 6)|effect=$(F ($KTHShareRebaseValue-$weightedCorrected) 6)"
Write-Output "OUTSIDE_CLAIMS|KTH_netCashPerShare=$(F $KTHNetCashPerShare 6)|Google_grossJudgmentPerShare=$(F $GoogleGrossPerShare 6)"
Write-Output "PRE_REFUTE_TERMINAL_PREMIUM|weightedModel=$(F $weightedModel 6)|corrected=$(F $weightedCorrected 6)|effect=$(F ($weightedModel-$weightedCorrected) 6)"
