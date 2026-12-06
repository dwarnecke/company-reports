# NVIDIA Compare-stage calculations
# Units are USD millions unless stated otherwise. Per-share results use USD.

$ErrorActionPreference = 'Stop'

# Reuse the completed Model-stage engine and its exact decimal inputs.
. .\03-model-dcf.ps1 | Out-Null

# Known-answer decimal test.
[decimal]$Known = [decimal]100 / [decimal]1.10

# Outside consensus inputs, retrieved 2026-11-09.
# Tenet/FMP/Intrinio annual net income is Street-basis consensus; quarterly
# revenue/EPS estimates are cross-checked to TGMCharts/FMP.
[decimal]$C_FY27_Revenue = 409930
[decimal]$C_FY27_EPS = 9.29
[decimal]$C_FY27_NI = 225600
[decimal]$C_FY27_Q4_Revenue = 124460
[decimal]$C_FY27_Q4_EPS = 2.74

[decimal]$C_FY28_Revenue = 693670
[decimal]$C_FY28_EPS = 15.81
[decimal]$C_FY28_NI = 380000
[decimal]$C_FY28_Q1_Revenue = 142880
[decimal]$C_FY28_Q2_Revenue = 162690
[decimal]$C_FY28_Q1_EPS = 3.18
[decimal]$C_FY28_Q2_EPS = 3.65

[decimal]$C_FY29_Revenue = 925200
[decimal]$C_FY29_EPS = 21.38
[decimal]$C_FY29_NI = 499600

# Infer the two unpublished FY28 quarters with equal sequential dollar/EPS
# increments, constrained to the annual total. This is an interpolation, not
# an analyst estimate.
[decimal]$RevIncrement28 = ($C_FY28_Revenue - $C_FY28_Q1_Revenue - 3*$C_FY28_Q2_Revenue) / 3
[decimal]$C_FY28_Q3_Revenue = $C_FY28_Q2_Revenue + $RevIncrement28
[decimal]$C_FY28_Q4_Revenue = $C_FY28_Q2_Revenue + 2*$RevIncrement28
[decimal]$EpsIncrement28 = ($C_FY28_EPS - $C_FY28_Q1_EPS - 3*$C_FY28_Q2_EPS) / 3
[decimal]$C_FY28_Q3_EPS = $C_FY28_Q2_EPS + $EpsIncrement28
[decimal]$C_FY28_Q4_EPS = $C_FY28_Q2_EPS + 2*$EpsIncrement28

function Solve-QuarterGrowth([decimal]$StartingQuarter, [decimal]$AnnualTotal) {
    [decimal]$Low = -0.50
    [decimal]$High = 0.50
    1..200 | ForEach-Object {
        [decimal]$Mid = ($Low + $High) / 2
        [decimal]$F = 1 + $Mid
        [decimal]$Q1 = $StartingQuarter * $F
        [decimal]$Q2 = $Q1 * $F
        [decimal]$Q3 = $Q2 * $F
        [decimal]$Q4 = $Q3 * $F
        if (($Q1 + $Q2 + $Q3 + $Q4) -lt $AnnualTotal) { $Low = $Mid } else { $High = $Mid }
    }
    return ($Low + $High) / 2
}

[decimal]$RevGrowth29 = Solve-QuarterGrowth $C_FY28_Q4_Revenue $C_FY29_Revenue
[decimal]$EpsGrowth29 = Solve-QuarterGrowth $C_FY28_Q4_EPS $C_FY29_EPS

function Quarter-Path([decimal]$Start, [decimal]$Growth) {
    [decimal]$F = 1 + $Growth
    [decimal]$Q1 = $Start * $F
    [decimal]$Q2 = $Q1 * $F
    [decimal]$Q3 = $Q2 * $F
    [decimal]$Q4 = $Q3 * $F
    return @($Q1,$Q2,$Q3,$Q4)
}

$FY29RevenueQs = Quarter-Path $C_FY28_Q4_Revenue $RevGrowth29
$FY29EpsQs = Quarter-Path $C_FY28_Q4_EPS $EpsGrowth29

# Allocate annual Street-basis net income to quarters in proportion to the
# corresponding consensus EPS. Net income is then divided by this run's fixed
# 24.242bn diluted count, so the final EPS comparison is share-count rebased.
function Quarter-NI([decimal]$AnnualNI, [decimal]$QuarterEPS, [decimal]$AnnualEPS) {
    return $AnnualNI * $QuarterEPS / $AnnualEPS
}

[decimal]$FY27Q4NI = Quarter-NI $C_FY27_NI $C_FY27_Q4_EPS $C_FY27_EPS
[decimal]$FY28Q1NI = Quarter-NI $C_FY28_NI $C_FY28_Q1_EPS $C_FY28_EPS
[decimal]$FY28Q2NI = Quarter-NI $C_FY28_NI $C_FY28_Q2_EPS $C_FY28_EPS
[decimal]$FY28Q3NI = Quarter-NI $C_FY28_NI $C_FY28_Q3_EPS $C_FY28_EPS
[decimal]$FY28Q4NI = Quarter-NI $C_FY28_NI $C_FY28_Q4_EPS $C_FY28_EPS
$FY29NIQs = @()
foreach ($qEps in $FY29EpsQs) { $FY29NIQs += Quarter-NI $C_FY29_NI $qEps $C_FY29_EPS }

[decimal]$W_FY27Q4_InP1 = [decimal]83 / [decimal]98
[decimal]$W_FY28Q4_InP1 = [decimal]9 / [decimal]91
[decimal]$W_FY28Q4_InP2 = [decimal]82 / [decimal]91
[decimal]$W_FY29Q4_InP2 = [decimal]9 / [decimal]91

[decimal]$ConsensusP1Revenue = $W_FY27Q4_InP1*$C_FY27_Q4_Revenue + $C_FY28_Q1_Revenue + $C_FY28_Q2_Revenue + $C_FY28_Q3_Revenue + $W_FY28Q4_InP1*$C_FY28_Q4_Revenue
[decimal]$ConsensusP1NI = $W_FY27Q4_InP1*$FY27Q4NI + $FY28Q1NI + $FY28Q2NI + $FY28Q3NI + $W_FY28Q4_InP1*$FY28Q4NI
[decimal]$ConsensusP2Revenue = $W_FY28Q4_InP2*$C_FY28_Q4_Revenue + $FY29RevenueQs[0] + $FY29RevenueQs[1] + $FY29RevenueQs[2] + $W_FY29Q4_InP2*$FY29RevenueQs[3]
[decimal]$ConsensusP2NI = $W_FY28Q4_InP2*$FY28Q4NI + $FY29NIQs[0] + $FY29NIQs[1] + $FY29NIQs[2] + $W_FY29Q4_InP2*$FY29NIQs[3]

function Weighted-Model-Line([int]$PeriodIndex, [string]$Field) {
    [decimal]$Total = 0
    foreach ($Id in @('O1','O2','O3','O4')) {
        [decimal]$Value = $Results[$Id].Rows[$PeriodIndex].$Field
        $Total += $Results[$Id].Probability * $Value
    }
    # O5 has no stable accounting path; assign zero revenue and net income.
    return $Total
}

[decimal]$ModelWeightedP1Revenue = Weighted-Model-Line 0 'Revenue'
[decimal]$ModelWeightedP1NI = Weighted-Model-Line 0 'NetIncome'
[decimal]$ModelWeightedP2Revenue = Weighted-Model-Line 1 'Revenue'
[decimal]$ModelWeightedP2NI = Weighted-Model-Line 1 'NetIncome'
[decimal]$O2P1Revenue = $Results.O2.Rows[0].Revenue
[decimal]$O2P1NI = $Results.O2.Rows[0].NetIncome
[decimal]$O2P2Revenue = $Results.O2.Rows[1].Revenue
[decimal]$O2P2NI = $Results.O2.Rows[1].NetIncome

# Gap decomposition: consensus minus O2. Basis is an estimate of the two
# identifiable Street/model convention differences at the latest H1 run rate:
# acquisition-related operating adjustments ($469m H1) and recurring non-GAAP
# other income, net ($756m H1), both annualized, plus the model's gross interest
# charge because Street net income uses NVIDIA's net other-income line whereas
# the owner-cash model removes income on excess assets but still charges debt
# interest. Both bases include SBC and exclude equity-security gains.
[decimal]$AnnualOperatingAdjustments = 2 * [decimal]469
[decimal]$AnnualNonGaapOtherIncome = 2 * [decimal]756
[decimal]$BasisP1 = ($AnnualOperatingAdjustments + $AnnualNonGaapOtherIncome + $Results.O2.Rows[0].Interest) * (1 - [decimal]0.17)
[decimal]$BasisP2 = ($AnnualOperatingAdjustments + $AnnualNonGaapOtherIncome + $Results.O2.Rows[1].Interest) * (1 - [decimal]0.17)
[decimal]$GapP1 = $ConsensusP1NI - $O2P1NI
[decimal]$ScaleP1 = ($ConsensusP1Revenue - $O2P1Revenue) * ($O2P1NI / $O2P1Revenue)
[decimal]$MarginP1 = $GapP1 - $BasisP1 - $ScaleP1
[decimal]$GapP2 = $ConsensusP2NI - $O2P2NI
[decimal]$ScaleP2 = ($ConsensusP2Revenue - $O2P2Revenue) * ($O2P2NI / $O2P2Revenue)
[decimal]$MarginP2 = $GapP2 - $BasisP2 - $ScaleP2

# Morningstar convention diagnostic: change terminal marginal RONIC to r,
# one convention at a time, retaining every period 1-10 cash flow, each
# outcome's g, this run's equity hurdle and owner-financing share.
$MorningstarRonic = @{}
[decimal]$WeightedRonicEffect = 0
foreach ($Id in @('O1','O2','O3','O4')) {
    $Res = $Results[$Id]
    [decimal]$TerminalNopat = if ($Res.TerminalReinvestmentRate -ne 0) { $Res.TerminalNetInvestment / $Res.TerminalReinvestmentRate } else { 0 }
    [decimal]$RequiredInvestment = if ($Res.G -eq 0) { 0 } else { $Res.G * $TerminalNopat / $Hurdle }
    [decimal]$AdjustedOwnerCash = $Res.TerminalOwnerCash + (1-$L)*($Res.TerminalNetInvestment-$RequiredInvestment)
    [decimal]$AdjustedTV = $AdjustedOwnerCash / ($Hurdle-$Res.G)
    [decimal]$AdjustedTerminalPV = $AdjustedTV / (Discount-Factor $Hurdle 10)
    [decimal]$AdjustedEquity = $Res.OperatingEquityValue - $Res.TerminalPV + $AdjustedTerminalPV + $ExcessAssets
    [decimal]$AdjustedPS = if ($AdjustedEquity -gt 0) { $AdjustedEquity/$Shares } else { 0 }
    [decimal]$Effect = $AdjustedPS - $Res.PerShare
    $MorningstarRonic[$Id] = [pscustomobject]@{RequiredInvestment=$RequiredInvestment;AdjustedOwnerCash=$AdjustedOwnerCash;AdjustedPS=$AdjustedPS;Effect=$Effect}
    $WeightedRonicEffect += $Res.Probability*$Effect
}

# Additional diagnostic for the only numerical Morningstar convention that is
# fully specified in the public methodology. The outside $310 value itself is
# not used as a target and the diagnostic is not applied.

"KNOWN_TEST|100/1.10=$Known"
"INTERPOLATION|FY28Q3Revenue=$C_FY28_Q3_Revenue|FY28Q4Revenue=$C_FY28_Q4_Revenue|FY28Q3EPS=$C_FY28_Q3_EPS|FY28Q4EPS=$C_FY28_Q4_EPS|FY29RevenueQoQ=$RevGrowth29|FY29EPSQoQ=$EpsGrowth29"
"CONSENSUS|P1|Revenue=$ConsensusP1Revenue|NI=$ConsensusP1NI|EPS=$($ConsensusP1NI/$Shares)"
"CONSENSUS|P2|Revenue=$ConsensusP2Revenue|NI=$ConsensusP2NI|EPS=$($ConsensusP2NI/$Shares)"
"MODEL|Weighted|P1|Revenue=$ModelWeightedP1Revenue|NI=$ModelWeightedP1NI|EPS=$($ModelWeightedP1NI/$Shares)"
"MODEL|Weighted|P2|Revenue=$ModelWeightedP2Revenue|NI=$ModelWeightedP2NI|EPS=$($ModelWeightedP2NI/$Shares)"
"MODEL|O2|P1|Revenue=$O2P1Revenue|NI=$O2P1NI|EPS=$($O2P1NI/$Shares)"
"MODEL|O2|P2|Revenue=$O2P2Revenue|NI=$O2P2NI|EPS=$($O2P2NI/$Shares)"
"GAP|P1|Total=$GapP1|Basis=$BasisP1|Scale=$ScaleP1|Margin=$MarginP1|Check=$(($BasisP1+$ScaleP1+$MarginP1)-$GapP1)"
"GAP|P2|Total=$GapP2|Basis=$BasisP2|Scale=$ScaleP2|Margin=$MarginP2|Check=$(($BasisP2+$ScaleP2+$MarginP2)-$GapP2)"
foreach ($Id in @('O1','O2','O3','O4')) { "RONIC|$Id|AdjustedPS=$($MorningstarRonic[$Id].AdjustedPS)|Effect=$($MorningstarRonic[$Id].Effect)|RequiredInvestment=$($MorningstarRonic[$Id].RequiredInvestment)|AdjustedOwnerCash=$($MorningstarRonic[$Id].AdjustedOwnerCash)" }
"RONIC|Weighted|Base=$weightedPerShare|Adjusted=$($weightedPerShare+$WeightedRonicEffect)|Effect=$WeightedRonicEffect"
