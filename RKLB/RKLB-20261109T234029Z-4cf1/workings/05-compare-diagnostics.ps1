# RKLB stage 05 outside-comparison diagnostics.
# USD millions except shares (millions), EPS, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import the independently corrected stage-04 schedules and suppress its report.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Calculation test required by policy.
[decimal]$Known = [decimal]0.1 + [decimal]0.2
if ($Known -ne [decimal]0.3) { throw 'Decimal test failed' }

# Reported actuals through 2026-09-30, used only to isolate the remaining FY2026 stub.
[decimal]$Actual9mRevenue = 702.248
[decimal]$Actual9mNetIncome = -173.957

# Two accessible post-Q3 consensus aggregators. The reference series uses exact figures
# displayed by PerpEquities; QDD is retained as a vintage/definition cross-check.
$ConsensusSeries = @(
    [pscustomobject]@{
        Name='PerpEquities reference'; Fy26Revenue=[decimal]959; Fy26Eps=[decimal](-0.29)
        Fy27Revenue=[decimal]1360; Fy27Eps=[decimal](-0.04)
        Fy28Revenue=[decimal]1830; Fy28Eps=[decimal]0.26
    },
    [pscustomobject]@{
        Name='QDD alternative'; Fy26Revenue=[decimal]960; Fy26Eps=[decimal](-0.29)
        Fy27Revenue=[decimal]1326; Fy27Eps=[decimal](-0.10)
        Fy28Revenue=[decimal]1717; Fy28Eps=[decimal]0.13
    }
)

# Period fractions: P1 is 2026-11-09 to 2027-11-09; P2 ends 2028-11-09.
[decimal]$P1Fy26 = [decimal]52 / [decimal]92
[decimal]$P1Fy27 = [decimal]313 / [decimal]365
[decimal]$P2Fy27 = [decimal]52 / [decimal]365
[decimal]$P2Fy28 = [decimal]314 / [decimal]366

function Rebase-Consensus([pscustomobject]$Series) {
    [decimal]$Fy26Ni = $Series.Fy26Eps * $ModelShares
    [decimal]$Fy27Ni = $Series.Fy27Eps * $ModelShares
    [decimal]$Fy28Ni = $Series.Fy28Eps * $ModelShares
    [decimal]$Q4Revenue = $Series.Fy26Revenue - $Actual9mRevenue
    [decimal]$Q4Ni = $Fy26Ni - $Actual9mNetIncome
    [decimal]$P1Revenue = $P1Fy26 * $Q4Revenue + $P1Fy27 * $Series.Fy27Revenue
    [decimal]$P1Ni = $P1Fy26 * $Q4Ni + $P1Fy27 * $Fy27Ni
    [decimal]$P2Revenue = $P2Fy27 * $Series.Fy27Revenue + $P2Fy28 * $Series.Fy28Revenue
    [decimal]$P2Ni = $P2Fy27 * $Fy27Ni + $P2Fy28 * $Fy28Ni
    return @(
        [pscustomobject]@{ Series=$Series.Name; Period=1; Revenue=$P1Revenue; NetIncome=$P1Ni; Eps=$P1Ni/$ModelShares },
        [pscustomobject]@{ Series=$Series.Name; Period=2; Revenue=$P2Revenue; NetIncome=$P2Ni; Eps=$P2Ni/$ModelShares }
    )
}

$ConsensusRows = @()
foreach ($Series in $ConsensusSeries) { $ConsensusRows += Rebase-Consensus $Series }

# Corrected model rows from stage 04.
$Corrected = $Stages[3]
function Weighted-Period([object[]]$Results, [int]$Period) {
    [decimal]$Revenue = 0
    [decimal]$NetIncome = 0
    foreach ($Result in $Results) {
        $Row = $Result.Rows | Where-Object Period -eq $Period
        if ($null -ne $Row) {
            $Revenue += $Result.Probability * $Row.Revenue
            $NetIncome += $Result.Probability * $Row.NetIncome
        }
    }
    [pscustomobject]@{ Series='Probability-weighted model'; Period=$Period; Revenue=$Revenue; NetIncome=$NetIncome; Eps=$NetIncome/$ModelShares }
}

$ModelRows = @(Weighted-Period $Corrected 1; Weighted-Period $Corrected 2)
$O3 = $Corrected | Where-Object Id -eq 'O3'
$O3Rows = @()
foreach ($Period in 1..2) {
    $Row = $O3.Rows | Where-Object Period -eq $Period
    $O3Rows += [pscustomobject]@{ Series='O3 Network integrator'; Period=$Period; Revenue=$Row.Revenue; NetIncome=$Row.NetIncome; Eps=$Row.NetIncome/$ModelShares }
}

# Gap convention: outside consensus minus O3. Basis is not numerically identifiable
# because aggregators do not disclose GAAP/adjusted definitions or acquisition perimeter.
# A zero placeholder makes the scale plus constrained residual reconcile exactly to the gap.
$GapRows = @()
foreach ($Consensus in $ConsensusRows) {
    $Model = $O3Rows | Where-Object Period -eq $Consensus.Period
    [decimal]$Gap = $Consensus.NetIncome - $Model.NetIncome
    [decimal]$O3Margin = $Model.NetIncome / $Model.Revenue
    [decimal]$Scale = ($Consensus.Revenue - $Model.Revenue) * $O3Margin
    [decimal]$BasisPlaceholder = 0
    [decimal]$Residual = $Gap - $BasisPlaceholder - $Scale
    $GapRows += [pscustomobject]@{
        Series=$Consensus.Series; Period=$Consensus.Period; Gap=$Gap
        Basis=$BasisPlaceholder; Scale=$Scale; Residual=$Residual; O3Margin=$O3Margin
    }
}

function Build-CompareStage {
    param([decimal]$Rate, [bool]$OverrideGrowth, [decimal]$Growth)
    $Results = @()
    foreach ($Config in $configs) {
        [decimal]$OldGrowth = $Config.TerminalGrowth
        if ($OverrideGrowth) { $Config.TerminalGrowth = $Growth }
        [decimal]$Excess = if ($Config.Close) { $CloseExcess } else { $NoCloseExcess }
        $Results += Recompute-Outcome -Config $Config -Rate $Rate -MarginalDebtShare $BaselineL -Excess $Excess -ShareCount $ModelShares
        $Config.TerminalGrowth = $OldGrowth
    }
    return ,$Results
}

function Five-Year-Stage([decimal]$Rate) {
    $Source = Build-CompareStage -Rate $Rate -OverrideGrowth $true -Growth 0
    $Factors = Get-RefuteFactors $Rate
    $Results = @()
    foreach ($Result in $Source) {
        [decimal]$PvCash = 0
        foreach ($Row in ($Result.Rows | Where-Object Period -le 5)) { $PvCash += $Row.Pv }
        [decimal]$PvTerminal = 0
        if ($Result.Id -ne 'O5') {
            $Config = $configs | Where-Object Id -eq $Result.Id
            $Last = $Result.Rows | Where-Object Period -eq 5
            [decimal]$TerminalRevenue = $Last.Revenue
            [decimal]$TerminalEbit = $TerminalRevenue * $Config.EbitMargin[4]
            [decimal]$TerminalInterest = $Last.Debt * $Config.DebtRate[4]
            [decimal]$TerminalPretax = $TerminalEbit - $TerminalInterest
            [decimal]$TerminalTax = if ($TerminalPretax -gt 0) { $TerminalPretax * $Config.TaxRate[4] } else { 0 }
            [decimal]$TerminalNi = $TerminalPretax - $TerminalTax
            [decimal]$TerminalDa = $TerminalRevenue * $Config.DaRate[4]
            [decimal]$TerminalCapex = $TerminalRevenue * $Config.CapexRate[4]
            [decimal]$TerminalNwc = $TerminalRevenue * $Config.NwcRate[4]
            [decimal]$TerminalWcInvestment = $TerminalNwc - $Last.Nwc
            [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDa + $TerminalWcInvestment
            [decimal]$TerminalBorrowing = $BaselineL * $TerminalNetInvestment
            [decimal]$TerminalCash = $TerminalNi + $TerminalDa - $TerminalCapex - $TerminalWcInvestment + $TerminalBorrowing
            [decimal]$TerminalValue = $TerminalCash / $Rate
            $PvTerminal = $TerminalValue / $Factors[4]
        }
        [decimal]$Unfloored = $PvCash + $PvTerminal + $Result.Excess
        [decimal]$Equity = if ($Unfloored -gt 0) { $Unfloored } else { 0 }
        $Results += [pscustomobject]@{
            Id=$Result.Id; Probability=$Result.Probability; PerShare=$Equity/$ModelShares
            Equity=$Equity; PvCash=$PvCash; PvTerminal=$PvTerminal
        }
    }
    return ,$Results
}

# Alpha Spread convention bridge: one convention at a time.
[decimal]$BaselineWeighted = Weighted $Corrected
$AlphaRateOnly = Build-CompareStage -Rate ([decimal]0.10) -OverrideGrowth $false -Growth 0
$AlphaRateAndGrowth = Build-CompareStage -Rate ([decimal]0.10) -OverrideGrowth $true -Growth 0
$AlphaFiveYear = Five-Year-Stage ([decimal]0.10)
[decimal]$AlphaRateOnlyWeighted = Weighted $AlphaRateOnly
[decimal]$AlphaRateGrowthWeighted = Weighted $AlphaRateAndGrowth
[decimal]$AlphaFiveYearWeighted = Weighted $AlphaFiveYear
[decimal]$AlphaDisplayedValue = -1.39

# P5 is the nearest model date to Alpha Spread's stated 2031 endpoint.
[decimal]$P5WeightedRevenue = 0
[decimal]$P5WeightedNetIncome = 0
[decimal]$P5WeightedOwnerCash = 0
foreach ($Result in $Corrected) {
    $P5 = $Result.Rows | Where-Object Period -eq 5
    if ($null -ne $P5) {
        $P5WeightedRevenue += $Result.Probability * $P5.Revenue
        $P5WeightedNetIncome += $Result.Probability * $P5.NetIncome
        $P5WeightedOwnerCash += $Result.Probability * $P5.OwnerCash
    }
}

# Evercore's merger fairness material used a future-price method rather than a DCF.
$Rate15 = Build-CompareStage -Rate ([decimal]0.15) -OverrideGrowth $false -Growth 0
$Rate18 = Build-CompareStage -Rate ([decimal]0.18) -OverrideGrowth $false -Growth 0
[decimal]$Rate15Weighted = Weighted $Rate15
[decimal]$Rate18Weighted = Weighted $Rate18

function Future-Price-Weighted([decimal]$RevenueMultiple, [decimal]$DiscountRate) {
    [decimal]$Factor = 1
    1..5 | ForEach-Object { $Factor *= (1 + $DiscountRate) }
    [decimal]$WeightedValue = 0
    foreach ($Result in $Corrected) {
        [decimal]$PerShare = 0
        if ($Result.Id -ne 'O5') {
            $P5 = $Result.Rows | Where-Object Period -eq 5
            [decimal]$FutureEquity = $P5.Revenue * $RevenueMultiple + $Result.Excess - $P5.Debt
            if ($FutureEquity -lt 0) { $FutureEquity = 0 }
            $PerShare = ($FutureEquity / $Factor) / $ModelShares
        }
        $WeightedValue += $Result.Probability * $PerShare
    }
    return $WeightedValue
}

[decimal]$Future20x15 = Future-Price-Weighted -RevenueMultiple 20 -DiscountRate ([decimal]0.15)
[decimal]$Future40x18 = Future-Price-Weighted -RevenueMultiple 40 -DiscountRate ([decimal]0.18)

Write-Output "DECIMAL_TEST 0.1+0.2=$Known PASS"
Write-Output ("FRACTIONS P1_FY26={0} P1_FY27={1} P2_FY27={2} P2_FY28={3}" -f (F6 $P1Fy26),(F6 $P1Fy27),(F6 $P2Fy27),(F6 $P2Fy28))
Write-Output 'CONSENSUS_REBASED'
foreach ($Row in $ConsensusRows) {
    Write-Output ("  P{0} {1} revenue={2} netIncome={3} eps={4}" -f $Row.Period,$Row.Series,(F6 $Row.Revenue),(F6 $Row.NetIncome),(F6 $Row.Eps))
}
Write-Output 'MODEL_COMPARATORS'
foreach ($Row in ($ModelRows + $O3Rows | Sort-Object Period,Series)) {
    Write-Output ("  P{0} {1} revenue={2} netIncome={3} eps={4}" -f $Row.Period,$Row.Series,(F6 $Row.Revenue),(F6 $Row.NetIncome),(F6 $Row.Eps))
}
Write-Output 'NET_INCOME_GAPS consensus_minus_O3'
foreach ($Row in $GapRows) {
    Write-Output ("  P{0} {1} gap={2} basisPlaceholder={3} scale={4} residual={5} o3Margin={6}" -f $Row.Period,$Row.Series,(F6 $Row.Gap),(F6 $Row.Basis),(F6 $Row.Scale),(F6 $Row.Residual),(P6 $Row.O3Margin))
}
Write-Output 'ALPHA_BRIDGE sequential'
Write-Output ("  baseline_r9.29_10y_outcome_g={0}" -f (F6 $BaselineWeighted))
Write-Output ("  r10_effect={0} value={1}" -f (F6 ($AlphaRateOnlyWeighted-$BaselineWeighted)),(F6 $AlphaRateOnlyWeighted))
Write-Output ("  g0_effect_after_r10={0} value={1}" -f (F6 ($AlphaRateGrowthWeighted-$AlphaRateOnlyWeighted)),(F6 $AlphaRateGrowthWeighted))
Write-Output ("  horizon5_effect_after_r10_g0={0} value={1}" -f (F6 ($AlphaFiveYearWeighted-$AlphaRateGrowthWeighted)),(F6 $AlphaFiveYearWeighted))
Write-Output ("  remaining_to_displayed_value={0} displayed={1}" -f (F6 ($AlphaDisplayedValue-$AlphaFiveYearWeighted)),(F6 $AlphaDisplayedValue))
Write-Output ("  model_P5 revenue={0} netIncome={1} ownerCash={2}" -f (F6 $P5WeightedRevenue),(F6 $P5WeightedNetIncome),(F6 $P5WeightedOwnerCash))
Write-Output 'EVERCORE_DIAGNOSTICS'
Write-Output ("  r15_same_dcf effect={0} value={1}" -f (F6 ($Rate15Weighted-$BaselineWeighted)),(F6 $Rate15Weighted))
Write-Output ("  r18_same_dcf effect={0} value={1}" -f (F6 ($Rate18Weighted-$BaselineWeighted)),(F6 $Rate18Weighted))
Write-Output ("  future_price_20x_after_r15 effect={0} value={1}" -f (F6 ($Future20x15-$Rate15Weighted)),(F6 $Future20x15))
Write-Output ("  future_price_40x_after_r18 effect={0} value={1}" -f (F6 ($Future40x18-$Rate18Weighted)),(F6 $Future40x18))
Write-Output ("CHECK probability={0} baselineWeighted={1}" -f (F6 $ProbabilityTotal),(F6 $BaselineWeighted))
