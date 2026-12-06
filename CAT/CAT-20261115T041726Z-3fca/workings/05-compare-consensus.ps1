# Caterpillar Stage 05 compare: consensus rebasing and outside-method bridge
# USD millions except EPS and per-share values. Decimal arithmetic throughout.

$ErrorActionPreference = 'Stop'
if (([decimal]2 + [decimal]2) -ne [decimal]4) { throw 'Decimal arithmetic self-test failed.' }
$null = . .\04-refute-recompute.ps1

# Data-aggregator consensus, QDD Research page retrieved 2026-11-14.
# The EPS series is explicitly normalized EPS, not GAAP EPS.
[decimal]$ConsRevenue2026 = 79464
[decimal]$ConsRevenue2027 = 88639
[decimal]$ConsRevenue2028 = 97836
[decimal]$ConsEps2026 = 27.38
[decimal]$ConsEps2027 = 32.51
[decimal]$ConsEps2028 = 38.43

# Primary-source actual-to-date values. QDD labels its annual series basic,
# normalized EPS, so derive quarterly adjusted basic EPS from Caterpillar's
# adjusted profit and basic weighted-average shares rather than subtracting the
# company's published adjusted diluted EPS.
[decimal]$ActualRevenue9m2026 = 58640
[decimal]$AdjustedProfitQ1 = 2581
[decimal]$BasicSharesQ1 = 463.4
[decimal]$AdjustedProfitQ2 = 3780
[decimal]$BasicSharesQ2 = 460.4
[decimal]$AdjustedProfitQ3 = 3319
[decimal]$BasicSharesQ3 = 459.1
[decimal]$AdjustedBasicEpsQ1 = $AdjustedProfitQ1 / $BasicSharesQ1
[decimal]$AdjustedBasicEpsQ2 = $AdjustedProfitQ2 / $BasicSharesQ2
[decimal]$AdjustedBasicEpsQ3 = $AdjustedProfitQ3 / $BasicSharesQ3
[decimal]$ConsRevenueQ4 = $ConsRevenue2026 - $ActualRevenue9m2026
[decimal]$ConsEpsQ4 = $ConsEps2026 - $AdjustedBasicEpsQ1 - $AdjustedBasicEpsQ2 - $AdjustedBasicEpsQ3

# Period 1: 47 days of Q4 2026 plus 318 days of calendar 2027.
# Period 2: 47 days of calendar 2027 plus 319 days of leap-year 2028.
[decimal]$ConsRevenueP1 = $ConsRevenueQ4 * 47 / 92 + $ConsRevenue2027 * 318 / 365
[decimal]$ConsEpsP1 = $ConsEpsQ4 * 47 / 92 + $ConsEps2027 * 318 / 365
[decimal]$ConsNiP1 = $ConsEpsP1 * $Shares
[decimal]$ConsNetMarginP1 = $ConsNiP1 / $ConsRevenueP1
[decimal]$ConsRevenueP2 = $ConsRevenue2027 * 47 / 365 + $ConsRevenue2028 * 319 / 366
[decimal]$ConsEpsP2 = $ConsEps2027 * 47 / 365 + $ConsEps2028 * 319 / 366
[decimal]$ConsNiP2 = $ConsEpsP2 * $Shares
[decimal]$ConsNetMarginP2 = $ConsNiP2 / $ConsRevenueP2

# Corrected model series. O6 has no forecast income statement, so the weighted
# operating series below contains O1-O5's 99% probability mass without rescaling.
[decimal]$WeightedRevenueP1 = 0; [decimal]$WeightedNiP1 = 0
[decimal]$WeightedRevenueP2 = 0; [decimal]$WeightedNiP2 = 0
foreach ($o in $Outcomes) {
    $WeightedRevenueP1 += $o.Probability * $Audit[$o.Id].Corrected.Rows[0].Revenue
    $WeightedNiP1 += $o.Probability * $Audit[$o.Id].Corrected.Rows[0].NetIncome
    $WeightedRevenueP2 += $o.Probability * $Audit[$o.Id].Corrected.Rows[1].Revenue
    $WeightedNiP2 += $o.Probability * $Audit[$o.Id].Corrected.Rows[1].NetIncome
}
[decimal]$WeightedEpsP1 = $WeightedNiP1 / $Shares
[decimal]$WeightedEpsP2 = $WeightedNiP2 / $Shares

$O1 = $Audit['O1'].Corrected
[decimal]$O1RevenueP1 = $O1.Rows[0].Revenue
[decimal]$O1NiP1 = $O1.Rows[0].NetIncome
[decimal]$O1EpsP1 = $O1NiP1 / $Shares
[decimal]$O1RevenueP2 = $O1.Rows[1].Revenue
[decimal]$O1NiP2 = $O1.Rows[1].NetIncome
[decimal]$O1EpsP2 = $O1NiP2 / $Shares

# Gap = consensus normalized NI less O1 common NI.
# Share count is already aligned. No outside forecast is available for ordinary
# nonoperating income or future normalization adjustments, so the arithmetic
# remainder cannot be called a pure operating-margin difference.
[decimal]$GapP1 = $ConsNiP1 - $O1NiP1
[decimal]$O1NetMarginP1 = $O1NiP1 / $O1RevenueP1
[decimal]$ScaleP1 = ($ConsRevenueP1 - $O1RevenueP1) * $O1NetMarginP1
[decimal]$ResidualP1 = $GapP1 - $ScaleP1
[decimal]$GapP2 = $ConsNiP2 - $O1NiP2
[decimal]$O1NetMarginP2 = $O1NiP2 / $O1RevenueP2
[decimal]$ScaleP2 = ($ConsRevenueP2 - $O1RevenueP2) * $O1NetMarginP2
[decimal]$ResidualP2 = $GapP2 - $ScaleP2

# Trefis method bridge diagnostics: its public page states FCFF/WACC, 9.50%
# discounting and 3.00% effective terminal growth. Only rate and terminal growth
# can be changed in this FCFE model without inventing unavailable Trefis inputs.
[decimal]$CorrectedWeightedBase = 0
[decimal]$WeightedRate950 = 0
[decimal]$WeightedTerminalG3 = 0
$BridgeByOutcome = [ordered]@{}
foreach ($o in $Outcomes) {
    $CorrectedWeightedBase += $o.Probability * $Audit[$o.Id].Corrected.PerShare
    $at950 = Invoke-IndependentModel -O $o -Rate (D '.095') -CorrectLeaseFunding $true
    $WeightedRate950 += $o.Probability * $at950.PerShare
    $g3 = $o | Select-Object *
    $g3.TerminalGrowth = D '.03'
    $atG3 = Invoke-IndependentModel -O $g3 -Rate $R -CorrectLeaseFunding $true
    $WeightedTerminalG3 += $o.Probability * $atG3.PerShare
    $BridgeByOutcome[$o.Id] = [pscustomobject]@{
        Rate950Effect = $at950.PerShare - $Audit[$o.Id].Corrected.PerShare
        TerminalG3Effect = $atG3.PerShare - $Audit[$o.Id].Corrected.PerShare
    }
}
# O6 remains floored at zero under all three diagnostics.
[decimal]$MorningstarFairValue = 760
[decimal]$TrefisFairValue = 890.19
[decimal]$MorningstarRawGap = $MorningstarFairValue - $CorrectedWeightedBase
[decimal]$TrefisRawGap = $TrefisFairValue - $CorrectedWeightedBase

"Consensus inputs | 2026 revenue {0}; EPS {1} | 2027 revenue {2}; EPS {3} | 2028 revenue {4}; EPS {5}" -f `
    $ConsRevenue2026,$ConsEps2026,$ConsRevenue2027,$ConsEps2027,$ConsRevenue2028,$ConsEps2028
"Adjusted basic actual EPS | Q1 {0:N9} | Q2 {1:N9} | Q3 {2:N9}" -f `
    $AdjustedBasicEpsQ1,$AdjustedBasicEpsQ2,$AdjustedBasicEpsQ3
"Q4 implied | revenue {0}; normalized EPS {1}" -f $ConsRevenueQ4,$ConsEpsQ4
"Period | Consensus revenue | Consensus NI | Consensus EPS | Weighted O1-O5 revenue | Weighted O1-O5 NI | Weighted O1-O5 EPS | O1 revenue | O1 NI | O1 EPS"
"P1 | {0:N6} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6}" -f `
    $ConsRevenueP1,$ConsNiP1,$ConsEpsP1,$WeightedRevenueP1,$WeightedNiP1,$WeightedEpsP1,$O1RevenueP1,$O1NiP1,$O1EpsP1
"P2 | {0:N6} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6}" -f `
    $ConsRevenueP2,$ConsNiP2,$ConsEpsP2,$WeightedRevenueP2,$WeightedNiP2,$WeightedEpsP2,$O1RevenueP2,$O1NiP2,$O1EpsP2
"Gap | Total | O1 net margin | Scale | Residual (margin plus unquantified basis)"
"P1 | {0:N6} | {1:P6} | {2:N6} | {3:N6}" -f $GapP1,$O1NetMarginP1,$ScaleP1,$ResidualP1
"P2 | {0:N6} | {1:P6} | {2:N6} | {3:N6}" -f $GapP2,$O1NetMarginP2,$ScaleP2,$ResidualP2
"Consensus-derived normalized NI margin | P1 {0:P6} | P2 {1:P6}" -f $ConsNetMarginP1,$ConsNetMarginP2
"Bridge base {0:N6}; rate 9.50% {1:N6}, effect {2:+0.000000;-0.000000;0.000000}; all terminal g 3.00% {3:N6}, effect {4:+0.000000;-0.000000;0.000000}" -f `
    $CorrectedWeightedBase,$WeightedRate950,($WeightedRate950-$CorrectedWeightedBase),$WeightedTerminalG3,($WeightedTerminalG3-$CorrectedWeightedBase)
foreach ($id in $BridgeByOutcome.Keys) {
    "Bridge {0} | rate 9.50% {1:+0.000000;-0.000000;0.000000} | terminal g 3.00% {2:+0.000000;-0.000000;0.000000}" -f `
        $id,$BridgeByOutcome[$id].Rate950Effect,$BridgeByOutcome[$id].TerminalG3Effect
}
"Outside fair-value gaps | Morningstar 760: {0:+0.000000;-0.000000;0.000000} | Trefis 890.19: {1:+0.000000;-0.000000;0.000000}" -f `
    $MorningstarRawGap,$TrefisRawGap
