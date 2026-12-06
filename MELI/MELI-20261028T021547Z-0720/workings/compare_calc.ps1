$null = . "$PSScriptRoot\refute_calc.ps1"

function C2($v) { return ("{0:N2}" -f $v) }
function C4($v) { return ("{0:N4}" -f $v) }

# Required constrained-language decimal sanity check.
[decimal]$compareKnown = [decimal]1 / [decimal]4
Write-Output ("COMPARE_DECIMAL_TEST|1/4|{0}" -f $compareKnown)

# The refute-stage central values are NOPAT-corrected and exclude the unresolved
# September 2036 note endpoints. Period net income is therefore NIModel.
Write-Output "MODEL_EARNINGS|Outcome|P1_NI|P1_EPS|P2_NI|P2_EPS"
foreach ($result in $results) {
    [decimal]$p1NI = $result.Rows[0].NIModel
    [decimal]$p2NI = $result.Rows[1].NIModel
    Write-Output ("MODEL_EARNINGS|{0}|{1}|{2}|{3}|{4}" -f $result.ID,(C2 $p1NI),(C2 ($p1NI/$shares)),(C2 $p2NI),(C2 ($p2NI/$shares)))
}
Write-Output ("MODEL_EARNINGS|FF|{0}|{1}|n/a|n/a" -f (C2 $ffNIModel),(C2 ($ffNIModel/$shares)))

[decimal]$p1GoingNI = 0
[decimal]$p2GoingNI = 0
foreach ($result in $results) {
    $p1GoingNI += $result.Probability * $result.Rows[0].NIModel
    $p2GoingNI += $result.Probability * $result.Rows[1].NIModel
}
[decimal]$survivalProbability = [decimal]0.98
[decimal]$p1ConditionalNI = $p1GoingNI / $survivalProbability
[decimal]$p2ConditionalNI = $p2GoingNI / $survivalProbability
[decimal]$p1UnconditionalNI = $p1GoingNI + [decimal]0.02 * $ffNIModel

# FactSet annual GAAP net-income and reported-EPS consensus as displayed by
# finanzen.net on 2026-10-27. Rebase annual amounts onto the model's exact
# valuation-date periods using straight-line day weights; this is a disclosed
# approximation because complete quarterly consensus is unavailable for P2.
[decimal]$fy26NI = 1942.63
[decimal]$fy27NI = 2819.67
[decimal]$fy28NI = 3848.71
[decimal]$fy26ReportedEPS = 38.85
[decimal]$fy27ReportedEPS = 56.05
[decimal]$fy28ReportedEPS = 77.22
[decimal]$p1ConsensusNI = [decimal]65/[decimal]365*$fy26NI + [decimal]300/[decimal]365*$fy27NI
[decimal]$p2ConsensusNI = [decimal]65/[decimal]365*$fy27NI + [decimal]301/[decimal]366*$fy28NI
[decimal]$p1ConsensusReportedEPS = [decimal]65/[decimal]365*$fy26ReportedEPS + [decimal]300/[decimal]365*$fy27ReportedEPS
[decimal]$p2ConsensusReportedEPS = [decimal]65/[decimal]365*$fy27ReportedEPS + [decimal]301/[decimal]366*$fy28ReportedEPS
[decimal]$p1ConsensusModelShareEPS = $p1ConsensusNI / $shares
[decimal]$p2ConsensusModelShareEPS = $p2ConsensusNI / $shares
[decimal]$p1QuarterlyEPSBusinessQuant = [decimal]65/[decimal]92*[decimal]10.61 + [decimal]11.40 + [decimal]11.86 + [decimal]13.50
[decimal]$p1QuarterlyImpliedNI = $p1QuarterlyEPSBusinessQuant * $shares

Write-Output "CONSENSUS_REBASE|Period|ConsensusNI|ConsensusReportedEPS|ConsensusEPSOnModelShares|ModelConditionalNI|ModelConditionalEPS|NI_Difference|EPS_Difference"
Write-Output ("CONSENSUS_REBASE|P1|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f (C2 $p1ConsensusNI),(C2 $p1ConsensusReportedEPS),(C2 $p1ConsensusModelShareEPS),(C2 $p1ConditionalNI),(C2 ($p1ConditionalNI/$shares)),(C2 ($p1ConditionalNI-$p1ConsensusNI)),(C2 ($p1ConditionalNI/$shares-$p1ConsensusModelShareEPS)))
Write-Output ("CONSENSUS_REBASE|P2|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f (C2 $p2ConsensusNI),(C2 $p2ConsensusReportedEPS),(C2 $p2ConsensusModelShareEPS),(C2 $p2ConditionalNI),(C2 ($p2ConditionalNI/$shares)),(C2 ($p2ConditionalNI-$p2ConsensusNI)),(C2 ($p2ConditionalNI/$shares-$p2ConsensusModelShareEPS)))
Write-Output ("CONSENSUS_AUX|P1_UnconditionalNI|{0}|P1_UnconditionalEPS|{1}|SurvivalProbability|{2}" -f (C2 $p1UnconditionalNI),(C2 ($p1UnconditionalNI/$shares)),(C4 $survivalProbability))
Write-Output ("CONSENSUS_QUARTERLY_CHECK|P1_EPS|{0}|ImpliedNIOnModelShares|{1}|Q4_2026_RemainingWeight|{2}" -f (C2 $p1QuarterlyEPSBusinessQuant),(C2 $p1QuarterlyImpliedNI),(C4 ([decimal]65/[decimal]92)))

function Get-ValueAtRate($result, [decimal]$newRate) {
    [decimal]$df = 1
    [decimal]$pv = 0
    foreach ($row in $result.Rows) {
        $df = $df * (1 + $newRate)
        $pv = $pv + $row.OCNopat / $df
    }
    [decimal]$terminalValue = $result.TerminalOCNopat / ($newRate - $g)
    return ($pv + $terminalValue/$df + $excessAssets) / $shares
}

function Get-ValueAtGrowth($result, $spec, [decimal]$newGrowth) {
    [decimal]$df = 1
    1..10 | ForEach-Object { $df = $df * (1 + $r) }
    [decimal]$terminalRevenue = $result.Rows[9].Revenue * (1 + $newGrowth)
    [decimal]$terminalOpIncome = $terminalRevenue * $spec.OpM[9]
    [decimal]$terminalOther = $terminalRevenue * $spec.OtherM[9]
    [decimal]$terminalNI = ($terminalOpIncome + $terminalOther) * (1 - $spec.TaxR[9])
    [decimal]$terminalNOPAT = $terminalOpIncome * (1 - $spec.TaxR[9])
    [decimal]$terminalReinvestment = $terminalNOPAT * ($newGrowth/$r)
    [decimal]$terminalOwnerCash = $terminalNI - $terminalReinvestment
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $newGrowth)
    return ($result.PVNopat + $terminalValue/$df + $excessAssets) / $shares
}

function Get-ValueAtHorizon13($result) {
    [decimal]$pv = $result.PVNopat
    [decimal]$df = 1
    1..10 | ForEach-Object { $df = $df * (1 + $r) }
    [decimal]$nextOwnerCash = $result.TerminalOCNopat
    11..13 | ForEach-Object {
        $df = $df * (1 + $r)
        $pv = $pv + $nextOwnerCash/$df
        $nextOwnerCash = $nextOwnerCash * (1 + $g)
    }
    [decimal]$terminalValueAtP13 = $nextOwnerCash / ($r - $g)
    return ($pv + $terminalValueAtP13/$df + $excessAssets) / $shares
}

[decimal]$outsideRate = 0.1361
[decimal]$algorithmRate = 0.07
[decimal]$outsideGrowth = 0.025
[decimal]$outsideShares = 50.7
[decimal]$weightedRateValue = 0
[decimal]$weightedAlgorithmRateValue = 0
[decimal]$weightedGrowthValue = 0
[decimal]$weightedHorizonValue = 0
[decimal]$weightedShareValue = 0
for ($i = 0; $i -lt $results.Count; $i++) {
    $result = $results[$i]
    $spec = $specs[$i]
    $weightedRateValue += $result.Probability * (Get-ValueAtRate $result $outsideRate)
    $weightedAlgorithmRateValue += $result.Probability * (Get-ValueAtRate $result $algorithmRate)
    $weightedGrowthValue += $result.Probability * (Get-ValueAtGrowth $result $spec $outsideGrowth)
    $weightedHorizonValue += $result.Probability * (Get-ValueAtHorizon13 $result)
    [decimal]$equityDollars = $result.NopatValue * $shares
    $weightedShareValue += $result.Probability * ($equityDollars/$outsideShares)
}
# FF is zero under both the model and each convention-only diagnostic.

Write-Output "BRIDGE|Convention|BaseWeighted|DiagnosticWeighted|Effect"
Write-Output ("BRIDGE|DiscountRate_9.19_to_13.61|{0}|{1}|{2}" -f (C2 $weightedNopat),(C2 $weightedRateValue),(C2 ($weightedRateValue-$weightedNopat)))
Write-Output ("BRIDGE|DiscountRate_9.19_to_7.00|{0}|{1}|{2}" -f (C2 $weightedNopat),(C2 $weightedAlgorithmRateValue),(C2 ($weightedAlgorithmRateValue-$weightedNopat)))
Write-Output ("BRIDGE|TerminalGrowth_3.0_to_2.5|{0}|{1}|{2}" -f (C2 $weightedNopat),(C2 $weightedGrowthValue),(C2 ($weightedGrowthValue-$weightedNopat)))
Write-Output ("BRIDGE|ExplicitHorizon_P10_to_P13|{0}|{1}|{2}" -f (C2 $weightedNopat),(C2 $weightedHorizonValue),(C2 ($weightedHorizonValue-$weightedNopat)))
Write-Output ("BRIDGE|Shares_50.696925_to_50.7|{0}|{1}|{2}" -f (C2 $weightedNopat),(C2 $weightedShareValue),(C2 ($weightedShareValue-$weightedNopat)))

[decimal]$probabilityCheck = [decimal]0
foreach ($result in $results) { $probabilityCheck += $result.Probability }
$probabilityCheck += [decimal]0.02
Write-Output ("COMPARE_CHECK|Probability|{0}|CentralWeighted|{1}|RefuteExpected|1240.68" -f (C4 $probabilityCheck),(C2 $weightedNopat))
