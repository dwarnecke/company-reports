Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# CRM compare-stage calculations. USD millions except EPS and per-share values.
# Reuse the independently rebuilt, refute-corrected schedules rather than retyping them.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function F([decimal]$x) { '{0:N4}' -f $x }
function F2([decimal]$x) { '{0:N2}' -f $x }
function Factor([decimal]$rate,[int]$periods) {
    $f = [decimal]1
    if ($periods -gt 0) { 1..$periods | ForEach-Object { $f *= ([decimal]1 + $rate) } }
    return $f
}

if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'Decimal arithmetic smoke test failed.' }

# Current consensus inputs, fiscal years ending January; QDD Research, retrieved 2026-11-09.
# EPS is broker-adjusted: FY2026 actual 12.52 identifies the series as non-GAAP.
$consFY27Revenue = [decimal]46288
$consFY28Revenue = [decimal]50876
$consFY29Revenue = [decimal]55747
$consFY27EPS = [decimal]16.76
$consFY28EPS = [decimal]16.03
$consFY29EPS = [decimal]18.56

# Inputs needed to remove pre-valuation FY2027 results from annual consensus.
# Salesforce reports six-month actuals; Aephel's 2026-10-28 earnings-calendar consensus
# supplies the unreported Q3 estimate because Q3 ended before the valuation date.
$fy27H1Revenue = [decimal]22478
$fy27H1NonGaapEPS = [decimal]9.73
$fy27Q3Revenue = [decimal]11600
$fy27Q3NonGaapEPS = [decimal]3.47

# Calendar allocation uses days after November 9 through each period end.
$p1FY27Days = [decimal]83
$fy27Q4Days = [decimal]92
$p1FY28Days = [decimal]282
$fy28Days = [decimal]365
$p2FY28Days = [decimal]83
$p2FY29Days = [decimal]283
$fy29Days = [decimal]366

$consFY27Q4Revenue = $consFY27Revenue - $fy27H1Revenue - $fy27Q3Revenue
$consFY27Q4EPS = $consFY27EPS - $fy27H1NonGaapEPS - $fy27Q3NonGaapEPS
$consP1Revenue = $consFY27Q4Revenue * $p1FY27Days / $fy27Q4Days + $consFY28Revenue * $p1FY28Days / $fy28Days
$consP1EPS = $consFY27Q4EPS * $p1FY27Days / $fy27Q4Days + $consFY28EPS * $p1FY28Days / $fy28Days
$consP2Revenue = $consFY28Revenue * $p2FY28Days / $fy28Days + $consFY29Revenue * $p2FY29Days / $fy29Days
$consP2EPS = $consFY28EPS * $p2FY28Days / $fy28Days + $consFY29EPS * $p2FY29Days / $fy29Days
$consP1NI = $consP1EPS * $shares
$consP2NI = $consP2EPS * $shares

$ids = @('O1','O2','O3','O4','O5','O6')
$oldProb = @{O1=[decimal]0.23;O2=[decimal]0.45;O3=[decimal]0.18;O4=[decimal]0.12;O5=[decimal]0.015;O6=[decimal]0.005}
$newProb = @{O1=[decimal]0.23;O2=[decimal]0.43;O3=[decimal]0.20;O4=[decimal]0.12;O5=[decimal]0.015;O6=[decimal]0.005}

function RowOrZero([string]$id,[int]$period,[string]$field) {
    $m = $corrected[$id]
    if ($m.Rows.Count -lt $period) { return [decimal]0 }
    return [decimal]$m.Rows[$period-1].$field
}

$modelWeightedP1Revenue=[decimal]0;$modelWeightedP1NI=[decimal]0
$modelWeightedP2Revenue=[decimal]0;$modelWeightedP2NI=[decimal]0
$modelNewWeightedP1Revenue=[decimal]0;$modelNewWeightedP1NI=[decimal]0
$modelNewWeightedP2Revenue=[decimal]0;$modelNewWeightedP2NI=[decimal]0
foreach($id in $ids){
    $modelWeightedP1Revenue += $oldProb[$id] * (RowOrZero $id 1 'Revenue')
    $modelWeightedP1NI += $oldProb[$id] * (RowOrZero $id 1 'NI')
    $modelWeightedP2Revenue += $oldProb[$id] * (RowOrZero $id 2 'Revenue')
    $modelWeightedP2NI += $oldProb[$id] * (RowOrZero $id 2 'NI')
    $modelNewWeightedP1Revenue += $newProb[$id] * (RowOrZero $id 1 'Revenue')
    $modelNewWeightedP1NI += $newProb[$id] * (RowOrZero $id 1 'NI')
    $modelNewWeightedP2Revenue += $newProb[$id] * (RowOrZero $id 2 'Revenue')
    $modelNewWeightedP2NI += $newProb[$id] * (RowOrZero $id 2 'NI')
}
$o2P1Revenue = RowOrZero 'O2' 1 'Revenue'; $o2P1NI = RowOrZero 'O2' 1 'NI'
$o2P2Revenue = RowOrZero 'O2' 2 'Revenue'; $o2P2NI = RowOrZero 'O2' 2 'NI'

# Primary FY2027 non-GAAP-to-GAAP reconciliation, after tax, converted to revenue basis.
$guideExclusionEPS = [decimal]2.45 + [decimal]4.96 + [decimal]0.42 - [decimal]1.37
$guideShares = [decimal]838
$guideRevenueMid = ([decimal]46100 + [decimal]46400) / [decimal]2
$basisRate = $guideExclusionEPS * $guideShares / $guideRevenueMid

function GapParts([decimal]$consRevenue,[decimal]$consNI,[decimal]$modelRevenue,[decimal]$modelNI) {
    $gap = $consNI - $modelNI
    $basis = $consRevenue * $basisRate
    $scale = ($consRevenue - $modelRevenue) * ($modelNI / $modelRevenue)
    $margin = $gap - $basis - $scale
    return [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin}
}
$gapP1 = GapParts $consP1Revenue $consP1NI $o2P1Revenue $o2P1NI
$gapP2 = GapParts $consP2Revenue $consP2NI $o2P2Revenue $o2P2NI

# Ledger estimates for rejected discrepancies: only P1-P2 effects, no extrapolation.
$revenueOnlyPV = (($consP1Revenue-$o2P1Revenue)*($o2P1NI/$o2P1Revenue))/([decimal]1+$r) + (($consP2Revenue-$o2P2Revenue)*($o2P2NI/$o2P2Revenue))/(Factor $r 2)
$revenueOnlyO2Effect = $revenueOnlyPV / $shares
$basisOnlyPV = $gapP1.Basis/([decimal]1+$r) + $gapP2.Basis/(Factor $r 2)
$basisOnlyO2Effect = $basisOnlyPV / $shares

# Applied C1: the previous $303 excess-cash amount is no longer supportable after two
# additional acquisitions completed before valuation. Retain strategic investments only.
$cashRemovalPerShare = -$excessCash / $shares
$cashRemovalWeighted = $cashRemovalPerShare * ([decimal]0.23+[decimal]0.43+[decimal]0.20+[decimal]0.12)

# Applied C2: two probability points move from residual O2 to O3. Values first reflect C1.
$newValues=@{}
foreach($id in @('O1','O2','O3','O4')){$newValues[$id]=$corrected[$id].PerShare+$cashRemovalPerShare}
$newValues['O5']=[decimal]0;$newValues['O6']=[decimal]0
$probabilityEffect = [decimal]0.02 * ($newValues['O3']-$newValues['O2'])
$newWeighted=[decimal]0;$newProbSum=[decimal]0
foreach($id in $ids){$newWeighted += $newProb[$id]*$newValues[$id];$newProbSum += $newProb[$id]}
if([math]::Abs([double]($newProbSum-[decimal]1)) -gt 1e-9){throw 'Revised probability sum failed.'}

function WeightedAtRate([decimal]$rate) {
    $w=[decimal]0
    foreach($c in $configs){$m=BuildOperating $c $true $rate $true $true;$w += $oldProb[$c.ID]*$m.PerShare}
    foreach($id in @('O5','O6')){$m=BuildDistress $id $true $rate;$w += $oldProb[$id]*$m.PerShare}
    return $w
}
$weightedRate900 = WeightedAtRate ([decimal]0.09)
$weightedRate850 = WeightedAtRate ([decimal]0.085)

function WeightedAtTerminalGrowth([decimal]$terminalGrowth) {
    $w=[decimal]0
    foreach($c in $configs){$clone=$c.PSObject.Copy();$clone.TG=$terminalGrowth;$m=BuildOperating $clone $true $r $true $true;$w += $oldProb[$c.ID]*$m.PerShare}
    return $w
}
$weightedTerminalGrowth250 = WeightedAtTerminalGrowth ([decimal]0.025)

# Morningstar convention diagnostic: terminal RONIC equals its 8.8% WACC.
$weightedRonicEffect=[decimal]0
foreach($c in $configs){
    $m=$corrected[$c.ID]
    $terminalNOPAT=$m.TerminalRevenue*$c.TOM*([decimal]1-$c.TR[9])
    $requiredInvestment=$c.TG/[decimal]0.088*$terminalNOPAT
    $incrementalInvestment=$requiredInvestment-$m.TerminalNetInvestment
    $effect=[decimal]0
    if($incrementalInvestment -gt 0){$effect=-([decimal]1-$L)*$incrementalInvestment/($r-$c.TG)/(Factor $r 10)/$shares}
    $weightedRonicEffect += $oldProb[$c.ID]*$effect
}

# MCH 8x terminal EV/EBITDA convention, substituted one item at a time.
$weightedExit8=[decimal]0
foreach($c in $configs){
    $m=$corrected[$c.ID];$p10=$m.Rows[9]
    $ebitda=$p10.Revenue*$p10.OpMargin+$p10.DandA
    $terminalEquity=[decimal]8*$ebitda-$p10.Debt
    $perShare=($m.PVExplicit+$terminalEquity/(Factor $r 10)+$excessAssets)/$shares
    if($perShare -lt 0){$perShare=[decimal]0}
    $weightedExit8 += $oldProb[$c.ID]*$perShare
}

# Fundamentalytics current 821m diluted-share convention, all else held fixed.
$weightedShares821=$weightedCorrected*$shares/[decimal]821

"SMOKE decimal=2.5 old_probability_sum=$probabilitySum new_probability_sum=$newProbSum rate=$r"
"CONSENSUS_INPUT FY27 revenue=$consFY27Revenue EPS=$consFY27EPS FY28 revenue=$consFY28Revenue EPS=$consFY28EPS FY29 revenue=$consFY29Revenue EPS=$consFY29EPS"
"CONSENSUS_REBASE FY27_Q4 revenue=$(F2 $consFY27Q4Revenue) EPS=$(F $consFY27Q4EPS) P1 revenue=$(F2 $consP1Revenue) NI=$(F2 $consP1NI) EPS=$(F $consP1EPS) P2 revenue=$(F2 $consP2Revenue) NI=$(F2 $consP2NI) EPS=$(F $consP2EPS)"
"MODEL_WEIGHTED P1 revenue=$(F2 $modelWeightedP1Revenue) NI=$(F2 $modelWeightedP1NI) EPS=$(F ($modelWeightedP1NI/$shares)) P2 revenue=$(F2 $modelWeightedP2Revenue) NI=$(F2 $modelWeightedP2NI) EPS=$(F ($modelWeightedP2NI/$shares))"
"MODEL_NEW_WEIGHTED P1 revenue=$(F2 $modelNewWeightedP1Revenue) NI=$(F2 $modelNewWeightedP1NI) EPS=$(F ($modelNewWeightedP1NI/$shares)) P2 revenue=$(F2 $modelNewWeightedP2Revenue) NI=$(F2 $modelNewWeightedP2NI) EPS=$(F ($modelNewWeightedP2NI/$shares))"
"MODEL_O2 P1 revenue=$(F2 $o2P1Revenue) NI=$(F2 $o2P1NI) EPS=$(F ($o2P1NI/$shares)) P2 revenue=$(F2 $o2P2Revenue) NI=$(F2 $o2P2NI) EPS=$(F ($o2P2NI/$shares))"
"BASIS exclusion_EPS=$(F $guideExclusionEPS) after_tax_amount=$(F2 ($guideExclusionEPS*$guideShares)) revenue_rate=$(F ($basisRate*100))pct"
"GAP P1 total=$(F2 $gapP1.Gap) basis=$(F2 $gapP1.Basis) scale=$(F2 $gapP1.Scale) margin=$(F2 $gapP1.Margin) check=$(F2 ($gapP1.Basis+$gapP1.Scale+$gapP1.Margin))"
"GAP P2 total=$(F2 $gapP2.Gap) basis=$(F2 $gapP2.Basis) scale=$(F2 $gapP2.Scale) margin=$(F2 $gapP2.Margin) check=$(F2 ($gapP2.Basis+$gapP2.Scale+$gapP2.Margin))"
"REJECTED_EFFECT revenue_only_O2=$(F2 $revenueOnlyO2Effect) weighted=$(F2 ($revenueOnlyO2Effect*$oldProb['O2'])) basis_only_O2_lower_bound=$(F2 $basisOnlyO2Effect) weighted=$(F2 ($basisOnlyO2Effect*$oldProb['O2']))"
"APPLIED C1 cash_removal_each_solvent=$(F2 $cashRemovalPerShare) weighted=$(F2 $cashRemovalWeighted)"
"APPLIED C2 probability_effect_weighted=$(F2 $probabilityEffect)"
foreach($id in $ids){"OUTCOME $id probability=$(F ($newProb[$id]*100))pct value=$(F2 $newValues[$id])"}
"NEW_WEIGHTED value=$(F2 $newWeighted) exact=$(F $newWeighted) total_effect=$(F2 ($newWeighted-$weightedCorrected))"
"BRIDGE rate_9.00 value=$(F2 $weightedRate900) effect=$(F2 ($weightedRate900-$weightedCorrected)) rate_8.50 value=$(F2 $weightedRate850) effect=$(F2 ($weightedRate850-$weightedCorrected))"
"BRIDGE terminal_growth_2.50 value=$(F2 $weightedTerminalGrowth250) effect=$(F2 ($weightedTerminalGrowth250-$weightedCorrected))"
"BRIDGE terminal_RONIC_8.80 effect=$(F2 $weightedRonicEffect) value=$(F2 ($weightedCorrected+$weightedRonicEffect))"
"BRIDGE shares_821 value=$(F2 $weightedShares821) effect=$(F2 ($weightedShares821-$weightedCorrected))"
"BRIDGE exit_EV_EBITDA_8x value=$(F2 $weightedExit8) effect=$(F2 ($weightedExit8-$weightedCorrected))"
