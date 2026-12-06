$ErrorActionPreference = 'Stop'

# NTLA Stage 05 outside-comparison calculations.
# All money amounts are USD millions except per-share amounts.  The script loads
# the model and refute calculations so every comparison is reproducible from the
# filed/model inputs rather than retyped output.
$decimalTest = [decimal]'0.10' + [decimal]'0.20'
if ($decimalTest -ne [decimal]'0.30') { throw 'Decimal arithmetic test failed' }

$refuteReport = . .\04-refute-recompute.ps1

# Simply Wall St consensus, updated 2026-11-09 for the future-estimate page.
# The source exposes calendar-fiscal-year revenue and earnings and analyst counts.
$consensusFY = @(
    [pscustomobject]@{Year=2026; Revenue=[decimal]'47';  NetIncome=[decimal]'-434'; Analysts=[int]15},
    [pscustomobject]@{Year=2027; Revenue=[decimal]'139'; NetIncome=[decimal]'-379'; Analysts=[int]14},
    [pscustomobject]@{Year=2028; Revenue=[decimal]'414'; NetIncome=[decimal]'-231'; Analysts=[int]10}
)

function Get-FY([int]$year) {
    return $consensusFY | Where-Object { $_.Year -eq $year }
}

# Rebase fiscal-year estimates onto exact November 10-November 9 model periods.
# P1 has 52 days of FY2026 and 313 days of FY2027.  P2 has 52 days of FY2027
# and 314 days of leap-year FY2028.
$fy26 = Get-FY 2026
$fy27 = Get-FY 2027
$fy28 = Get-FY 2028
$consensus = @(
    [pscustomobject]@{
        Period=1; EndDate=[datetime]'2027-11-09'
        Revenue=$fy26.Revenue*[decimal]52/[decimal]365 + $fy27.Revenue*[decimal]313/[decimal]365
        NetIncome=$fy26.NetIncome*[decimal]52/[decimal]365 + $fy27.NetIncome*[decimal]313/[decimal]365
    },
    [pscustomobject]@{
        Period=2; EndDate=[datetime]'2028-11-09'
        Revenue=$fy27.Revenue*[decimal]52/[decimal]365 + $fy28.Revenue*[decimal]314/[decimal]366
        NetIncome=$fy27.NetIncome*[decimal]52/[decimal]365 + $fy28.NetIncome*[decimal]314/[decimal]366
    }
)
foreach ($row in $consensus) {
    $row | Add-Member -NotePropertyName EPS -NotePropertyValue ($row.NetIncome/$correctedShares)
}

# Model series for the probability-weighted path and highest-probability O2.
$modelSeries = @()
foreach ($period in 1..2) {
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($scenario in $scenarios) {
        $weightedRevenue += $scenario.Definition.Probability * $scenario.Rows[$period-1].Revenue
        $weightedNI += $scenario.Definition.Probability * $scenario.Rows[$period-1].NetIncome
    }
    $o2 = $scenarios | Where-Object { $_.Definition.ID -eq 'O2' }
    $modelSeries += [pscustomobject]@{
        Period=$period; Series='Probability-weighted model'; Revenue=$weightedRevenue
        NetIncome=$weightedNI; EPS=$weightedNI/$correctedShares
    }
    $modelSeries += [pscustomobject]@{
        Period=$period; Series='O2 HAE franchise'; Revenue=$o2.Rows[$period-1].Revenue
        NetIncome=$o2.Rows[$period-1].NetIncome; EPS=$o2.Rows[$period-1].NetIncome/$correctedShares
    }
}

# Gap is O2 less consensus.  Both series appear to be GAAP earnings, but the
# aggregator does not define forecast adjustments; zero basis is therefore an
# explicit judgment, and margin is the arithmetic residual after scale.
$gaps = @()
foreach ($period in 1..2) {
    $c = $consensus[$period-1]
    $m = $modelSeries | Where-Object { $_.Period -eq $period -and $_.Series -eq 'O2 HAE franchise' }
    $gap = $m.NetIncome - $c.NetIncome
    $netMargin = $m.NetIncome / $m.Revenue
    $basisJudgment = [decimal]0
    $scale = ($m.Revenue - $c.Revenue) * $netMargin
    $marginResidual = $gap - $basisJudgment - $scale
    $gaps += [pscustomobject]@{
        Period=$period; Gap=$gap; Basis=$basisJudgment; Scale=$scale
        Margin=$marginResidual; O2NetMargin=$netMargin; Check=$basisJudgment+$scale+$marginResidual-$gap
    }
}

# Wolfe Research operating-path comparison.  The accessible report summary says
# $4.5bn cumulative lonvo-z revenue, $2m net price and about one-third of the HAE
# market cured.  The report does not state the revenue horizon, so this is a
# direct diagnostic against the model's ten-period cumulative product revenue.
$broadHAERevenue = [decimal]0
$broadHAETreatments = [decimal]0
$o2Scenario = $scenarios | Where-Object { $_.Definition.ID -eq 'O2' }
foreach ($row in $o2Scenario.Rows) {
    $broadHAERevenue += $row.HAERevenue
}
foreach ($t in $originalBroadTreatments) { $broadHAETreatments += $t }
$broadAveragePrice = $broadHAERevenue / $broadHAETreatments
$wolfeRevenue = [decimal]'4500'
$wolfeNetPrice = [decimal]'2.0'
$wolfeImpliedPatients = $wolfeRevenue / $wolfeNetPrice

# Current-assets-less-all-liabilities liquidation convention from the Q3 filing.
$q3CurrentAssets = [decimal]'506.350'
$q3TotalLiabilities = [decimal]'289.471'
$q3LiquidationBookProxy = $q3CurrentAssets - $q3TotalLiabilities
$q3LiquidationPerDilutedShare = $q3LiquidationBookProxy / $correctedShares
$q3LiquidationPerCoverShare = $q3LiquidationBookProxy / [decimal]'140.358512'
$q3LiquidationO7WeightedEffect = [decimal]'0.06' * $q3LiquidationPerDilutedShare

# Outside-method bridge diagnostics.  None is applied to the model.
# 1) Simply Wall St says its model divides by shares on issue, so substitute the
# Q3 cover-page basic count for the refute-stage diluted count.
$coverShares = [decimal]'140.358512'
$weightedBasicShares = [decimal]0
foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    $equity = if ($stage4[$id].Unfloored -gt [decimal]0) { $stage4[$id].Unfloored } else { [decimal]0 }
    $weightedBasicShares += $scenario.Definition.Probability * ($equity/$coverShares)
}
$basicShareEffect = $weightedBasicShares - $weighted4

# 2) Simply Wall St's disclosed Gordon-growth method does not impose an economic
# return-on-new-capital cap.  Remove only the refute-stage terminal RONIC cap,
# while retaining corrected excess assets, maturity cash and diluted shares.
$noTerminalCap = @{}
foreach ($scenario in $scenarios) {
    $noTerminalCap[$scenario.Definition.ID] = Get-CorrectedValue $scenario $true $false $true $correctedShares
}
$weightedNoTerminalCap = Get-WeightedValue $noTerminalCap
$noTerminalCapEffect = $weightedNoTerminalCap - $weighted4

# 3) Accounting FCFE commonly adds SBC back through CFO.  The policy owner-cash
# bridge does not.  Add only modeled SBC to the corrected values as a diagnostic,
# including a Gordon terminal add-back where a terminal exists.
$dfs = Get-DiscountFactors $r
$weightedSBCAddback = [decimal]0
$sbcEffects = @{}
foreach ($scenario in $scenarios) {
    $pvSBC = [decimal]0
    foreach ($row in $scenario.Rows) {
        $pvSBC += $row.SBCMemo * $dfs[$row.Period-1]
    }
    if ($scenario.Terminal -ne $null) {
        $terminalSBC = $scenario.Rows[9].SBCMemo * ([decimal]1 + $g)
        $pvSBC += ($terminalSBC / ($r-$g)) * $dfs[9]
    }
    $baseEquity = if ($stage4[$scenario.Definition.ID].Unfloored -gt [decimal]0) { $stage4[$scenario.Definition.ID].Unfloored } else { [decimal]0 }
    $withSBCEquity = $baseEquity + $pvSBC
    $withSBCPerShare = $withSBCEquity / $correctedShares
    $sbcEffects[$scenario.Definition.ID] = $withSBCPerShare - $stage4[$scenario.Definition.ID].PerShare
    $weightedSBCAddback += $scenario.Definition.Probability * $withSBCPerShare
}
$sbcAddbackEffect = $weightedSBCAddback - $weighted4

"Known decimal test: 0.10 + 0.20 = $decimalTest"
"Consensus fiscal-year inputs"
$consensusFY | Format-Table -AutoSize | Out-String
"Rebased consensus"
$consensus | Format-Table -AutoSize | Out-String
"Model comparison series"
$modelSeries | Format-Table -AutoSize | Out-String
"O2 minus consensus gap decomposition; basis=0 is a labeled judgment"
$gaps | Format-Table -AutoSize | Out-String
"Wolfe/model revenue diagnostic"
[pscustomobject]@{Model10YHAERevenue=$broadHAERevenue; ModelTreatments=$broadHAETreatments; ModelAveragePrice=$broadAveragePrice; WolfeCumulativeRevenue=$wolfeRevenue; WolfeNetPrice=$wolfeNetPrice; WolfeImpliedPatients=$wolfeImpliedPatients} | Format-List | Out-String
"Liquidation convention"
[pscustomobject]@{CurrentAssets=$q3CurrentAssets; TotalLiabilities=$q3TotalLiabilities; Net=$q3LiquidationBookProxy; PerDilutedShare=$q3LiquidationPerDilutedShare; PerCoverShare=$q3LiquidationPerCoverShare; O7WeightedEffect=$q3LiquidationO7WeightedEffect} | Format-List | Out-String
"Simply Wall St convention diagnostics from corrected weighted value"
[pscustomobject]@{Corrected=$weighted4; BasicSharesValue=$weightedBasicShares; BasicSharesEffect=$basicShareEffect; NoTerminalCapValue=$weightedNoTerminalCap; NoTerminalCapEffect=$noTerminalCapEffect; SBCAddbackValue=$weightedSBCAddback; SBCAddbackEffect=$sbcAddbackEffect} | Format-List | Out-String
"SBC add-back effects by outcome"
$(foreach ($scenario in $scenarios) { [pscustomobject]@{ID=$scenario.Definition.ID; Effect=$sbcEffects[$scenario.Definition.ID]} }) | Format-Table -AutoSize | Out-String

if (($gaps | Where-Object { $_.Check -ne [decimal]0 }).Count -ne 0) { throw 'Gap decomposition does not add' }
if ($probabilitySum -ne [decimal]1) { throw 'Probability sum changed' }
