# Nicolet Bankshares (NIC) - Stage 05 compare calculations
# All monetary inputs and outputs are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal sanity check required by the analytical policy.
[decimal]$compareKnown = [decimal]9 / [decimal]4
if ($compareKnown -ne [decimal]2.25) { throw 'Decimal arithmetic sanity check failed.' }

# Reuse the independently rebuilt Stage 04 engine and driver inputs. Suppress
# its report; all Stage 05 results are printed below.
. .\04-refute-recompute.ps1 | Out-Null

# -----------------------------
# Stage 05 inputs
# -----------------------------
[decimal]$reportedQ3CoreRevenue = 142.230 + 32.786
[decimal]$reportedQ3ExpenseExMerger = 91.298 - 4.588
[decimal]$reportedQ3ExpenseRatio = $reportedQ3ExpenseExMerger / $reportedQ3CoreRevenue

# C1 correction: O2 period-one expense ratio only. The 52% ratio remains
# above Q3's 49.54% and permits about $28m of annualized expense growth.
[decimal]$o2RevisedP1ExpenseRatio = 0.520

# Consensus inputs. Finviz quarterly revenue reconciles to the company's
# NII + noninterest-income definition. Q4 2027 revenue is unavailable, so
# P1 uses Q3 2027 consensus as a flat proxy for half of Q4 2027.
[decimal]$consRevenueQ4_2026 = 176.72
[decimal]$consRevenueQ1_2027 = 174.66
[decimal]$consRevenueQ2_2027 = 179.04
[decimal]$consRevenueQ3_2027 = 181.26
[decimal]$consRevenueQ4_2027_Proxy = $consRevenueQ3_2027

# The Right Trader adjusted/core EPS consensus.
[decimal]$consEpsQ4_2026 = 3.25
[decimal]$consEpsQ1_2027 = 3.22
[decimal]$consEpsQ2_2027 = 3.34
[decimal]$consEpsQ3_2027 = 3.40
[decimal]$consEpsQ4_2027 = 3.49
[decimal]$consEpsFY2028 = 14.37

# Latest cover-page shares outstanding used by outside basic-share sources.
[decimal]$coverShares = 20.789055

# -----------------------------
# Apply C1 and revalue
# -----------------------------
$o2Original = $outcomes | Where-Object Id -eq 'O2'
$o2Revised = [pscustomobject]@{
    Id=$o2Original.Id; Name=$o2Original.Name; P=$o2Original.P
    Asset=$o2Original.Asset; Fee=$o2Original.Fee; Spread=$o2Original.Spread
    Expense=[decimal[]]@(
        $o2RevisedP1ExpenseRatio,
        $o2Original.Expense[1],$o2Original.Expense[2],$o2Original.Expense[3],$o2Original.Expense[4],
        $o2Original.Expense[5],$o2Original.Expense[6],$o2Original.Expense[7],$o2Original.Expense[8],$o2Original.Expense[9]
    )
    Provision=$o2Original.Provision; Fixed=$o2Original.Fixed; Capex=$o2Original.Capex
    Synergy=$o2Original.Synergy; Restore=$o2Original.Restore
}

$o2Before = $corrected | Where-Object Id -eq 'O2'
$o2After = Recompute-Outcome -O $o2Revised -UseNopatTerminal $true
[decimal]$c1O2Effect = $o2After.PerShare - $o2Before.PerShare
[decimal]$c1WeightedEffect = $c1O2Effect * $o2Original.P
[decimal]$weightedAfterC1 = $weightedCorrected + $c1WeightedEffect

$afterC1 = @()
foreach ($o in $outcomes) {
    if ($o.Id -eq 'O2') { $afterC1 += $o2After }
    else { $afterC1 += ($corrected | Where-Object Id -eq $o.Id) }
}

# -----------------------------
# Period-one and period-two consensus rebase
# -----------------------------
[decimal]$halfQuarter = 0.5
[decimal]$consP1Revenue = $halfQuarter*$consRevenueQ4_2026 + $consRevenueQ1_2027 + $consRevenueQ2_2027 + $consRevenueQ3_2027 + $halfQuarter*$consRevenueQ4_2027_Proxy
[decimal]$consP1Eps = $halfQuarter*$consEpsQ4_2026 + $consEpsQ1_2027 + $consEpsQ2_2027 + $consEpsQ3_2027 + $halfQuarter*$consEpsQ4_2027
[decimal]$consP2Eps = $halfQuarter*$consEpsQ4_2027 + ([decimal]0.875*$consEpsFY2028)
[decimal]$consP1Ni = $consP1Eps * $shares
[decimal]$consP2Ni = $consP2Eps * $shares

# O5 has only a period-one pre-resolution accounting comparator in Stage 03
# (revenue $500m, margin -20%) and no continuing P2 operating company.
[decimal]$o5P1Revenue = 500
[decimal]$o5P1Ni = -100
[decimal]$o5P2Revenue = 0
[decimal]$o5P2Ni = 0

function Get-WeightedPeriod([int]$Period) {
    [decimal]$revenue = 0
    [decimal]$ni = 0
    foreach ($o in $outcomes) {
        $res = $afterC1 | Where-Object Id -eq $o.Id
        $row = $res.Rows[$Period-1]
        $revenue += $row.Revenue * $o.P
        $ni += $row.NI * $o.P
    }
    if ($Period -eq 1) {
        $revenue += $o5P1Revenue * 0.01
        $ni += $o5P1Ni * 0.01
    } else {
        $revenue += $o5P2Revenue * 0.01
        $ni += $o5P2Ni * 0.01
    }
    return [pscustomobject]@{Period=$Period;Revenue=$revenue;NI=$ni;EPS=$ni/$shares}
}

$weightedP1 = Get-WeightedPeriod 1
$weightedP2 = Get-WeightedPeriod 2
$o2P1 = $o2After.Rows[0]
$o2P2 = $o2After.Rows[1]

# Gap is outside consensus minus corrected O2. Both use adjusted/core earnings,
# so the known basis item is zero. Scale is evaluated at O2's net margin.
[decimal]$p1Gap = $consP1Ni - $o2P1.NI
[decimal]$p1GapBeforeC1 = $consP1Ni - $o2Before.Rows[0].NI
[decimal]$p1Basis = 0
[decimal]$p1Scale = ($consP1Revenue - $o2P1.Revenue) * ($o2P1.NI / $o2P1.Revenue)
[decimal]$p1Margin = $p1Gap - $p1Basis - $p1Scale
[decimal]$p2Gap = $consP2Ni - $o2P2.NI

# -----------------------------
# Unapplied basic-share diagnostic
# -----------------------------
$shareEffects = @()
foreach ($o in $outcomes) {
    $res = $afterC1 | Where-Object Id -eq $o.Id
    [decimal]$alt = $res.EquityValue / $coverShares
    $shareEffects += [pscustomobject]@{Id=$o.Id;Effect=$alt-$res.PerShare}
}
$shareEffects += [pscustomobject]@{Id='O5';Effect=[decimal]0}
[decimal]$shareWeightedEffect = 0
foreach ($o in $outcomes) {
    $e = $shareEffects | Where-Object Id -eq $o.Id
    $shareWeightedEffect += $e.Effect * $o.P
}

# -----------------------------
# Piper Sandler discount-rate bridge
# -----------------------------
[decimal]$savedRate = $r
$rateBridge = @()
foreach ($outsideRate in [decimal[]]@(0.080,0.090,0.100)) {
    $r = $outsideRate
    [decimal]$bridgeWeighted = 0
    foreach ($o in $outcomes) {
        $driver = $o
        if ($o.Id -eq 'O2') { $driver = $o2Revised }
        $res = Recompute-Outcome -O $driver -UseNopatTerminal $true
        $bridgeWeighted += $res.PerShare * $o.P
    }
    [decimal]$fraction = 30/[decimal]365
    [decimal]$o5AtRate = [decimal](1/[math]::Pow([double](1+$outsideRate),[double]$fraction))*0.36
    $bridgeWeighted += $o5AtRate * 0.01
    $rateBridge += [pscustomobject]@{Rate=$outsideRate;Value=$bridgeWeighted;Effect=$bridgeWeighted-$weightedAfterC1}
}
$r = $savedRate

# -----------------------------
# Results
# -----------------------------
'DECIMAL CHECK / PRIMARY-EVIDENCE EXPENSE TEST'
[pscustomobject]@{
    Known=$compareKnown
    Q3CoreRevenue=$reportedQ3CoreRevenue
    Q3ExpenseExMerger=$reportedQ3ExpenseExMerger
    Q3ExpenseRatio=$reportedQ3ExpenseRatio
    RevisedO2P1ExpenseRatio=$o2RevisedP1ExpenseRatio
    RevisedP1Expense=$o2P1.Revenue*$o2RevisedP1ExpenseRatio
    Q3ExpenseAnnualized=$reportedQ3ExpenseExMerger*4
    AnnualizedExpenseGrowthAllowed=($o2P1.Revenue*$o2RevisedP1ExpenseRatio)-($reportedQ3ExpenseExMerger*4)
} | Format-List

'C1 VALUE EFFECT'
[pscustomobject]@{
    O2Before=$o2Before.PerShare
    O2After=$o2After.PerShare
    O2Effect=$c1O2Effect
    WeightedBefore=$weightedCorrected
    WeightedAfter=$weightedAfterC1
    WeightedEffect=$c1WeightedEffect
    RevisedO2P1Revenue=$o2P1.Revenue
    RevisedO2P1NI=$o2P1.NI
    RevisedO2P1EPS=$o2P1.NI/$shares
    O2P1MarginBefore=$o2Before.Rows[0].NI/$o2Before.Rows[0].Revenue
    O2P1MarginAfter=$o2P1.NI/$o2P1.Revenue
    O2P1NIIncrease=$o2P1.NI-$o2Before.Rows[0].NI
    ConsensusP1NIGapBeforeC1=$p1GapBeforeC1
    ConsensusP1NIGapAfterC1=$p1Gap
} | Format-List

'CONSENSUS REBASE'
[pscustomobject]@{Period=1;Revenue=$consP1Revenue;NI=$consP1Ni;EPS=$consP1Eps} | Format-Table -AutoSize
[pscustomobject]@{Period=2;Revenue='NC';NI=$consP2Ni;EPS=$consP2Eps} | Format-Table -AutoSize

'MODEL PERIOD COMPARISON AFTER C1'
$weightedP1,$weightedP2 | Format-Table Period,Revenue,NI,EPS -AutoSize
[pscustomobject]@{Series='O2';Period=1;Revenue=$o2P1.Revenue;NI=$o2P1.NI;EPS=$o2P1.NI/$shares},
[pscustomobject]@{Series='O2';Period=2;Revenue=$o2P2.Revenue;NI=$o2P2.NI;EPS=$o2P2.NI/$shares} | Format-Table Series,Period,Revenue,NI,EPS -AutoSize

'GAP SPLIT'
[pscustomobject]@{Period=1;Gap=$p1Gap;Basis=$p1Basis;Scale=$p1Scale;Margin=$p1Margin;Check=$p1Basis+$p1Scale+$p1Margin},
[pscustomobject]@{Period=2;Gap=$p2Gap;Basis=0;Scale='NC';Margin='NC';Check='NC'} | Format-Table -AutoSize

'UNAPPLIED BASIC-SHARE EFFECT'
$shareEffects | Format-Table -AutoSize
"Weighted basic-share effect={0:N6}" -f $shareWeightedEffect

'PIPER SANDLER RATE-CONVENTION BRIDGE'
$rateBridge | Format-Table Rate,Value,Effect -AutoSize

'FINAL OUTCOME VALUES'
$finalOutcomeRows = foreach ($o in $outcomes) {
    $res = $afterC1 | Where-Object Id -eq $o.Id
    [pscustomobject]@{Id=$o.Id;Probability=$o.P;PerShare=$res.PerShare}
}
$finalOutcomeRows | Format-Table -AutoSize
[pscustomobject]@{Id='O5';Probability=[decimal]0.01;PerShare=$o5} | Format-Table -AutoSize
"Final weighted value={0:N6}" -f $weightedAfterC1
