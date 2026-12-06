# LEN compare-stage diagnostics
# Units: USD millions except per-share amounts, margins, and rates.
# Valuation date: 2026-11-10. Period ends: 2027-11-10 and 2028-11-10.

# Reuse the refute-stage model functions and corrected scenario inputs.
. .\04-refute-recompute.ps1 | Out-Null

# Decimal arithmetic self-test required by the policy.
$selfTest = ([decimal]1 + [decimal]2) / [decimal]3
if ($selfTest -ne [decimal]1) { throw 'Decimal arithmetic self-test failed.' }

# Corrected outcome probabilities.
$prob = @{
    O1 = [decimal]'0.25'
    O2 = [decimal]'0.47'
    O3 = [decimal]'0.20'
    O4 = [decimal]'0.06'
    O5 = [decimal]'0.02'
}

# FactSet consensus as displayed by Finanzen.net, retrieved 2026-11-10.
# Fiscal years end November 30. EPS is retained only to disclose the outside
# convention; the period consensus EPS below is recomputed on 237.9m shares.
$consensusFY = @(
    [pscustomobject]@{ FY = 2026; Revenue = [decimal]'31428.99'; NetIncome = [decimal]'1165.01'; EPS = [decimal]'4.81' },
    [pscustomobject]@{ FY = 2027; Revenue = [decimal]'31663.79'; NetIncome = [decimal]'1152.64'; EPS = [decimal]'4.99' },
    [pscustomobject]@{ FY = 2028; Revenue = [decimal]'33038.91'; NetIncome = [decimal]'1343.35'; EPS = [decimal]'6.01' }
)

# Linear date interpolation: each model period end is 20 days before the
# November 30 fiscal year end. P2 crosses leap day 2028, so it contains 346
# of FY2028's 366 days rather than 345 of 365.
function Rebase-Consensus([object]$prior, [object]$current, [decimal]$priorDays, [decimal]$currentDays, [decimal]$currentIncludedDays) {
    $priorWeight = [decimal]20 / $priorDays
    $currentWeight = $currentIncludedDays / $currentDays
    $rev = $prior.Revenue * $priorWeight + $current.Revenue * $currentWeight
    $ni = $prior.NetIncome * $priorWeight + $current.NetIncome * $currentWeight
    [pscustomobject]@{
        Revenue = $rev
        NetIncome = $ni
        EPS = $ni / $shares
    }
}
$consensusP1 = Rebase-Consensus $consensusFY[0] $consensusFY[1] ([decimal]365) ([decimal]365) ([decimal]345)
$consensusP2 = Rebase-Consensus $consensusFY[1] $consensusFY[2] ([decimal]365) ([decimal]366) ([decimal]346)

# Probability-weighted and highest-probability (O2) model periods. O5 is a
# default/restructuring mechanism with no continuing revenue or net income.
function Get-ModelPeriod([int]$period) {
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $entry = $out | Where-Object { $_.S.ID -eq $id }
        $row = $entry.Corrected.Rows[$period - 1]
        $weightedRevenue += $prob[$id] * $row.Revenue
        $weightedNI += $prob[$id] * $row.NI
    }
    $o2Entry = $out | Where-Object { $_.S.ID -eq 'O2' }
    $o2Row = $o2Entry.Corrected.Rows[$period - 1]
    [pscustomobject]@{
        WeightedRevenue = $weightedRevenue
        WeightedNI = $weightedNI
        WeightedEPS = $weightedNI / $shares
        O2Revenue = $o2Row.Revenue
        O2NI = $o2Row.NI
        O2EPS = $o2Row.NI / $shares
    }
}
$modelP1 = Get-ModelPeriod 1
$modelP2 = Get-ModelPeriod 2

# Gap bridge: O2 net income less consensus. No quantified basis adjustment is
# supportable from the aggregator; margin is the exact residual and therefore
# includes any undisclosed consensus accounting-basis difference.
function Get-Gap([object]$model, [object]$consensus) {
    $gap = $model.O2NI - $consensus.NetIncome
    $o2NetMargin = $model.O2NI / $model.O2Revenue
    $scale = ($model.O2Revenue - $consensus.Revenue) * $o2NetMargin
    $basis = [decimal]0
    $marginResidual = $gap - $basis - $scale
    [pscustomobject]@{
        Gap = $gap
        Basis = $basis
        Scale = $scale
        Margin = $marginResidual
        Check = $basis + $scale + $marginResidual
    }
}
$gapP1 = Get-Gap $modelP1 $consensusP1
$gapP2 = Get-Gap $modelP2 $consensusP2

# Base corrected weighted value/equity.
$baseWeightedValue = [decimal]0
$baseWeightedEquity = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $entry = $out | Where-Object { $_.S.ID -eq $id }
    $baseWeightedValue += $prob[$id] * $entry.Corrected.PerShare
    $baseWeightedEquity += $prob[$id] * $entry.Corrected.Equity
}

function Get-WeightedValueAtRate([decimal]$newRate) {
    $savedRate = $script:r
    $script:r = $newRate
    $value = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $scenario = ($out | Where-Object { $_.S.ID -eq $id }).S
        $evaluation = Evaluate $scenario $gaCorrected[$id]
        $value += $prob[$id] * $evaluation.PerShare
    }
    $script:r = $savedRate
    return $value
}

function Get-WeightedValueAtGrowth([decimal]$newGrowth) {
    $savedGrowth = $script:g
    $script:g = $newGrowth
    $value = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $scenario = ($out | Where-Object { $_.S.ID -eq $id }).S
        $evaluation = Evaluate $scenario $gaCorrected[$id]
        $value += $prob[$id] * $evaluation.PerShare
    }
    $script:g = $savedGrowth
    return $value
}

# Five-year explicit horizon diagnostic. Years 1-5 remain the corrected model;
# the period-6 owner cash from the model's P5-ratio hold sensitivity becomes the
# first perpetuity cash flow and is discounted from the end of period 5.
function Get-WeightedFiveYearValue {
    $value = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $entry = $out | Where-Object { $_.S.ID -eq $id }
        $scenario = $entry.S
        $hold = Evaluate $scenario $gaCorrected[$id] -HoldP5
        $explicit = [decimal]0
        foreach ($row in ($entry.Corrected.Rows | Where-Object { $_.P -le 5 })) {
            $explicit += $row.Owner / (DF $r $row.P)
        }
        $p6Owner = $hold.Rows[5].Owner
        $terminalPV = ($p6Owner / ($r - $g)) / (DF $r 5)
        $equity = $explicit + $terminalPV + $excessAssets
        if ($equity -lt [decimal]0) { $equity = [decimal]0 }
        $value += $prob[$id] * ($equity / $shares)
    }
    return $value
}

# Henry Fund continuing RONIC diagnostic. This changes only the terminal net
# investment needed for 2.5% growth; all explicit cash flows remain unchanged.
function Get-WeightedRonicValue([decimal]$terminalRonic) {
    $value = [decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $entry = $out | Where-Object { $_.S.ID -eq $id }
        $terminal = $entry.Corrected.Terminal
        $netInvestment = ($g / $terminalRonic) * $terminal.NOPAT
        $terminalOwner = $terminal.NI - ([decimal]1 - $L) * $netInvestment
        $terminalPV = ($terminalOwner / ($r - $g)) / (DF $r 10)
        $equity = $entry.Corrected.PVExplicit + $terminalPV + $excessAssets
        if ($equity -lt [decimal]0) { $equity = [decimal]0 }
        $value += $prob[$id] * ($equity / $shares)
    }
    return $value
}

$bridgeRate = Get-WeightedValueAtRate ([decimal]'0.0986')
$bridgeRateLocalAlpha = Get-WeightedValueAtRate ([decimal]'0.0900')
$bridgeRateSweetValue = Get-WeightedValueAtRate ([decimal]'0.0857')
$bridgeRateMarketFairValue = Get-WeightedValueAtRate ([decimal]'0.1010')
$bridgeGrowth = Get-WeightedValueAtGrowth ([decimal]'0.0200')
$bridgeHorizon = Get-WeightedFiveYearValue
$bridgeRonic = Get-WeightedRonicValue ([decimal]'0.1172')
$bridgeShares = $baseWeightedEquity / [decimal]'260.3'
$bridgeSafetyCushion = $baseWeightedValue * [decimal]'0.85'

Write-Output ('SELF_TEST={0}' -f $selfTest)
foreach ($fy in $consensusFY) {
    $impliedShares = $fy.NetIncome / $fy.EPS
    Write-Output ('CONSENSUS_FY{0}: Revenue={1:N3}; NI={2:N3}; EPS={3:N3}; ImpliedShares={4:N3}' -f $fy.FY,$fy.Revenue,$fy.NetIncome,$fy.EPS,$impliedShares)
}
Write-Output ('CONSENSUS_P1: Revenue={0:N3}; NI={1:N3}; EPS_on_237.9={2:N4}' -f $consensusP1.Revenue,$consensusP1.NetIncome,$consensusP1.EPS)
Write-Output ('CONSENSUS_P2: Revenue={0:N3}; NI={1:N3}; EPS_on_237.9={2:N4}' -f $consensusP2.Revenue,$consensusP2.NetIncome,$consensusP2.EPS)
Write-Output ('MODEL_WEIGHTED_P1: Revenue={0:N3}; NI={1:N3}; EPS={2:N4}' -f $modelP1.WeightedRevenue,$modelP1.WeightedNI,$modelP1.WeightedEPS)
Write-Output ('MODEL_WEIGHTED_P2: Revenue={0:N3}; NI={1:N3}; EPS={2:N4}' -f $modelP2.WeightedRevenue,$modelP2.WeightedNI,$modelP2.WeightedEPS)
Write-Output ('MODEL_O2_P1: Revenue={0:N3}; NI={1:N3}; EPS={2:N4}' -f $modelP1.O2Revenue,$modelP1.O2NI,$modelP1.O2EPS)
Write-Output ('MODEL_O2_P2: Revenue={0:N3}; NI={1:N3}; EPS={2:N4}' -f $modelP2.O2Revenue,$modelP2.O2NI,$modelP2.O2EPS)
Write-Output ('GAP_P1: Gap={0:N3}; Basis={1:N3}; Scale={2:N3}; MarginResidual={3:N3}; Check={4:N3}' -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.Check)
Write-Output ('GAP_P2: Gap={0:N3}; Basis={1:N3}; Scale={2:N3}; MarginResidual={3:N3}; Check={4:N3}' -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.Check)
Write-Output ('BRIDGE_BASE={0:N4}' -f $baseWeightedValue)
Write-Output ('BRIDGE_RATE_9.86={0:N4}; Effect={1:N4}' -f $bridgeRate,($bridgeRate-$baseWeightedValue))
Write-Output ('BRIDGE_RATE_9.00={0:N4}; Effect={1:N4}' -f $bridgeRateLocalAlpha,($bridgeRateLocalAlpha-$baseWeightedValue))
Write-Output ('BRIDGE_RATE_8.57={0:N4}; Effect={1:N4}' -f $bridgeRateSweetValue,($bridgeRateSweetValue-$baseWeightedValue))
Write-Output ('BRIDGE_RATE_10.10={0:N4}; Effect={1:N4}' -f $bridgeRateMarketFairValue,($bridgeRateMarketFairValue-$baseWeightedValue))
Write-Output ('BRIDGE_G_2.0={0:N4}; Effect={1:N4}' -f $bridgeGrowth,($bridgeGrowth-$baseWeightedValue))
Write-Output ('BRIDGE_HORIZON_5={0:N4}; Effect={1:N4}' -f $bridgeHorizon,($bridgeHorizon-$baseWeightedValue))
Write-Output ('BRIDGE_RONIC_11.72={0:N4}; Effect={1:N4}' -f $bridgeRonic,($bridgeRonic-$baseWeightedValue))
Write-Output ('BRIDGE_SHARES_260.3={0:N4}; Effect={1:N4}' -f $bridgeShares,($bridgeShares-$baseWeightedValue))
Write-Output ('BRIDGE_SAFETY_CUSHION_15={0:N4}; Effect={1:N4}' -f $bridgeSafetyCushion,($bridgeSafetyCushion-$baseWeightedValue))
