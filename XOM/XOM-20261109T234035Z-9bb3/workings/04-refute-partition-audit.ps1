# ExxonMobil Holdings Corporation (XOM) refute-stage partition audit
# Valuation date: 2026-11-09
# This script independently tests the ordered Boolean partition and each
# representative path using the input arrays in the model-stage test file.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$discardedPartitionOutput = . .\03-model-partition-tests.ps1

function Assign([int]$S,[int]$R,[int]$D,[int]$A,[int]$C) {
    if ($S -eq 1) { return 'O6' }
    if ($R -eq 1) { return 'O5' }
    if ($D -eq 1) { return 'O4' }
    if ($A -eq 0) { return 'O3' }
    if ($C -eq 1) { return 'O1' }
    return 'O2'
}

# Exhaustiveness and exclusivity of the ordered Boolean rule.
$counts = @{'O1'=0;'O2'=0;'O3'=0;'O4'=0;'O5'=0;'O6'=0}
$total = 0
foreach ($S in 0,1) {
    foreach ($R in 0,1) {
        foreach ($D in 0,1) {
            foreach ($A in 0,1) {
                foreach ($C in 0,1) {
                    $id = Assign $S $R $D $A $C
                    $counts[$id]++
                    $total++
                }
            }
        }
    }
}
Write-Output "Boolean combinations = $total"
foreach ($id in 'O1','O2','O3','O4','O5','O6') { Write-Output "$id combinations = $($counts[$id])" }

Write-Output 'Representative-path audit: ID | S | R | D | operational A | stated C | assignment'
foreach ($s in $tests) {
    $rEver = 0
    $dEver = 0
    $priorD = $false
    $aFinal = 0
    $cFinal = 0
    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $rNow = ((($s.RLoss[$i] -ge 10) -and ($s.RMonths[$i] -ge 24)) -or
                 ($s.StabWI[$i] -ge 25) -or
                 (($s.StabCap[$i] -ge 25) -and ($s.RMonths[$i] -ge 12)))
        if ($rNow) { $rEver = 1 }
        $dNow = (($p -ge 4) -and ($s.Stranded[$i] -ge 15) -and ($s.Replacement[$i] -lt 50))
        if ($dNow -and $priorD) { $dEver = 1 }
        $priorD = $dNow

        $permian = (($s.Permian[$i] -ge [decimal]2.2) -and
                    (($s.CostIndex[$i] -le [decimal]1.0) -or ($s.Synergy[$i] -ge [decimal]3.0)))
        $guyana = (($s.GuyanaProjects[$i] -ge 3) -and
                   ($s.GuyanaCapacity[$i] -ge [decimal]1.5) -and ($s.PSA[$i] -eq 1))
        $lng = (($s.LNGTrains[$i] -ge 3) -and ($s.LNGOther[$i] -eq 1) -and ($s.LNGSales[$i] -ge 35))
        $engineCount = @($permian,$guyana,$lng).Where({$_}).Count
        $aFinal = if (($p -ge 5) -and ($engineCount -ge 2)) {1} else {0}

        $product = (($s.ProductGrowth[$i] -ge 6) -and ($s.HighValue[$i] -ge 35))
        $newBusinesses = (($s.CO2[$i] -ge 9) -and ($s.NewBusinesses[$i] -ge 2) -and ($s.NewBizOCF[$i] -gt 0))
        $cFinal = if (($p -ge 5) -and $product -and $newBusinesses) {1} else {0}
    }
    $sFinal = [int]$s.S[9]
    $assignment = Assign $sFinal $rEver $dEver $aFinal $cFinal
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $s.ID,$sFinal,$rEver,$dEver,$aFinal,$cFinal,$assignment)
}

# The written A test also requires passing engines to remain owner-cash-positive
# and avoid more than a 20% execution-driven loss by P10. Neither the partition
# input objects nor the DCF schedules contain engine-level owner cash or an
# execution-loss variable, so the published pass flag tested only the operational
# thresholds above.
$properties = @($tests[0].PSObject.Properties.Name)
$hasEngineOwnerCash = $properties -contains 'EngineOwnerCashPositive'
$hasExecutionLoss = $properties -contains 'ExecutionLossPercent'
Write-Output "A-test engine-owner-cash field present = $hasEngineOwnerCash"
Write-Output "A-test execution-loss field present = $hasExecutionLoss"
if ($hasEngineOwnerCash -or $hasExecutionLoss) { throw 'Unexpected A-test audit result.' }

Write-Output 'Partition audit completed.'
