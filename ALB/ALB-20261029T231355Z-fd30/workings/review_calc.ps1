$ErrorActionPreference = 'Stop'

# Review-stage check.  Dot-sourcing the independent Refute rebuild reruns all
# six scenarios from their operating drivers and leaves its decimal workpapers
# in scope.  This script then checks the post-Refute edits and final table.
$refuteRebuildOutput = . .\refute_calc.ps1

$decimalTest = [decimal]1
1..2 | ForEach-Object { $decimalTest = $decimalTest * [decimal]1.10 }

$ids = 'R1','R2','R3','R4','R5','R6'
$probabilitySum = [decimal]0
$weighted = [decimal]0
$roundedTableWeighted = [decimal]0
$tableCents = @{
    R1=[decimal]181.53
    R2=[decimal]66.48
    R3=[decimal]19.83
    R4=[decimal]2.58
    R5=[decimal]0
    R6=[decimal]0
}

$allTableValuesPass = 1
foreach ($id in $ids) {
    $probabilitySum += $D[$id].Probability
    $weighted += $D[$id].Probability * $corrected[$id].Reported
    $roundedTableWeighted += $D[$id].Probability * $tableCents[$id]
    $difference = $corrected[$id].Reported - $tableCents[$id]
    if (($difference -gt [decimal]0.005) -or ($difference -lt [decimal]-0.005)) {
        $allTableValuesPass = 0
    }
}

# Recheck each applied valuation movement in change-log order.
$r1AfterF1 = $res.R1.BaseUnfloored - ($r1FiniteMoatReductionPV / $shares)
$r1AfterF2 = $r1AfterF1 + ($knownPostBalanceCash / $shares)
$r2AfterF2 = $res.R2.BaseUnfloored + ($knownPostBalanceCash / $shares)
$r3AfterF2 = $res.R3.BaseUnfloored + ($knownPostBalanceCash / $shares)
$r3AfterF3 = $r3AfterF2 - ($r3CorrectionPV / $shares)
$r4AfterF2 = $res.R4.BaseUnfloored + ($knownPostBalanceCash / $shares)
$r5AfterF2 = $res.R5.BaseUnfloored + ($knownPostBalanceCash / $shares)
$r6AfterF2 = $res.R6.BaseUnfloored + ($knownPostBalanceCash / $shares)

# Equivalent R1 terminal at P10 after the finite demonstrated-moat adjustment.
$r1CorrectedTerminalAtP10 = $res.R1.TerminalValue - $r1FiniteMoatReductionAtP10
$r1CorrectedPvTerminal = ($res.R1.TerminalValue / $res.R1.DF10) - $r1FiniteMoatReductionPV

# The only operating-schedule line altered by the Refute arithmetic is R3 P10.
$r3P10Original = $res.R3.Rows[9]
$r3P10CorrectedOther = $r3P10Original.OtherReinvestment + $r3P10Shortfall
$r3P10CorrectedOwnerCash = $r3P10Original.OwnerCash - $r3P10Shortfall
$r3P10CorrectedInvestedCapital = $r3P10Original.InvestedCapital + $r3P10Shortfall
$r3CorrectedPvFlows = $res.R3.PVFlows - $r3CorrectionPV

# Verify the R5 partition correction from the R5 and R2 volume drivers.
$r5PassCount = 0
$r5P9Pass = 0
$r5P10Pass = 0
for ($i=0; $i -lt 10; $i++) {
    if ($r5Shortfalls[$i] -ge [decimal]0.25) { $r5PassCount += 1 }
    if (($i -eq 8) -and ($r5Shortfalls[$i] -ge [decimal]0.25)) { $r5P9Pass = 1 }
    if (($i -eq 9) -and ($r5Shortfalls[$i] -ge [decimal]0.25)) { $r5P10Pass = 1 }
}

# Check exact values against the Refute/Compare final table.
$weightedDifference = $weighted - [decimal]76.453710771298425059798591978
$probabilityPass = 0
if (($probabilitySum - [decimal]1 -le [decimal]0.000000001) -and
    ($probabilitySum - [decimal]1 -ge [decimal]-0.000000001)) {
    $probabilityPass = 1
}
$weightedPass = 0
if (($weightedDifference -le [decimal]0.000000001) -and
    ($weightedDifference -ge [decimal]-0.000000001)) {
    $weightedPass = 1
}

Write-Output "DECIMAL_TEST|1.1^2=$decimalTest"
Write-Output "BASELINE_TOUCHED|FiledExcessCash=$filedExcessCash|PostBalanceKnownCash=$knownPostBalanceCash|FinalExcessCash=$correctedExcessCash"
Write-Output "DISCOUNTING|Rate=$r|DF10=$($res.R1.DF10)"
Write-Output "FINAL_CHECK|ProbabilitySum=$probabilitySum|ProbabilityPass=$probabilityPass|WeightedExact=$weighted|WeightedPass=$weightedPass|RoundedTableWeighted=$roundedTableWeighted|TableValuesPass=$allTableValuesPass"
Write-Output "CHANGE_STEPS|ID|Original|AfterFirstChange|FinalUnfloored|FinalReported"
Write-Output "R1|$($res.R1.BaseUnfloored)|$r1AfterF1|$r1AfterF2|$($corrected.R1.Reported)"
Write-Output "R2|$($res.R2.BaseUnfloored)|$r2AfterF2|$r2AfterF2|$($corrected.R2.Reported)"
Write-Output "R3|$($res.R3.BaseUnfloored)|$r3AfterF2|$r3AfterF3|$($corrected.R3.Reported)"
Write-Output "R4|$($res.R4.BaseUnfloored)|$r4AfterF2|$r4AfterF2|$($corrected.R4.Reported)"
Write-Output "R5|$($res.R5.BaseUnfloored)|$r5AfterF2|$r5AfterF2|$($corrected.R5.Reported)"
Write-Output "R6|$($res.R6.BaseUnfloored)|$r6AfterF2|$r6AfterF2|$($corrected.R6.Reported)"
Write-Output "TERMINALS|ID|OriginalTVatP10|CorrectedTVatP10|OriginalPVTV|CorrectedPVTV|P11OwnerCash"
Write-Output "R1|$($res.R1.TerminalValue)|$r1CorrectedTerminalAtP10|$($res.R1.TerminalValue/$res.R1.DF10)|$r1CorrectedPvTerminal|$($res.R1.TerminalCash)"
Write-Output "R2|$($res.R2.TerminalValue)|$($res.R2.TerminalValue)|$($res.R2.TerminalValue/$res.R2.DF10)|$($res.R2.TerminalValue/$res.R2.DF10)|$($res.R2.TerminalCash)"
Write-Output "R3|$($res.R3.TerminalValue)|$($res.R3.TerminalValue)|$($res.R3.TerminalValue/$res.R3.DF10)|$($res.R3.TerminalValue/$res.R3.DF10)|$($res.R3.TerminalCash)"
Write-Output "R4|$($res.R4.TerminalValue)|$($res.R4.TerminalValue)|$($res.R4.TerminalValue/$res.R4.DF10)|$($res.R4.TerminalValue/$res.R4.DF10)|$($res.R4.TerminalCash)"
Write-Output "R5|$($res.R5.TerminalValue)|$($res.R5.TerminalValue)|$($res.R5.TerminalValue/$res.R5.DF10)|$($res.R5.TerminalValue/$res.R5.DF10)|$($res.R5.TerminalCash)"
Write-Output "R6|0|0|0|0|0"
Write-Output "R1_FADE_TIMING|P11NOPAT=$($res.R1.TerminalNopat)|P23NOPAT=$r1Nopat23|P23CashReduction=$r1CashReduction23|P10Reduction=$r1FiniteMoatReductionAtP10|PVReduction=$r1FiniteMoatReductionPV"
Write-Output "R3_P10_CORRECTED|OtherBefore=$($r3P10Original.OtherReinvestment)|OtherAfter=$r3P10CorrectedOther|OwnerCashBefore=$($r3P10Original.OwnerCash)|OwnerCashAfter=$r3P10CorrectedOwnerCash|InvestedCapitalBefore=$($r3P10Original.InvestedCapital)|InvestedCapitalAfter=$r3P10CorrectedInvestedCapital|PVFlowsAfter=$r3CorrectedPvFlows"
Write-Output "R5_PARTITION|PassCount=$r5PassCount|P9Pass=$r5P9Pass|P10Pass=$r5P10Pass|ShortfallsPct=$((($r5Shortfalls | ForEach-Object { $_ * 100 }) -join ','))"
Write-Output "FINAL_OUTCOMES|ID|Name|Probability|ExactValue|TableValue"
foreach ($id in $ids) {
    Write-Output "$id|$($D[$id].Name)|$($D[$id].Probability)|$($corrected[$id].Reported)|$($tableCents[$id])"
}
