$ErrorActionPreference = 'Stop'

# SPCX stage 5 comparison calculations.
# Units: USD billions except per-share amounts, ratios, dates, and share counts.
# Inputs are stated here so calendar re-basing and convention bridges can be rerun.

$decimalControl = [decimal]10 / [decimal]4
if ($decimalControl -ne [decimal]2.5) { throw 'Decimal arithmetic control failed.' }

. .\04-refute-recompute.ps1 | Out-Null

$modelRate = [decimal]0.0939
$morningstarWacc = [decimal]0.093
$morganStanleyCostOfEquity = [decimal]0.121
$modelShares = [decimal]14.114063709
$outsideIssuedShares = [decimal]13.581063709
$morningstarCashPerShare = [decimal]7

# MarketScreener 40-analyst consensus as retrieved 2026-11-11.
# Q4 2028 is the annual estimate less the published Q1-Q3 estimates.
$consensusRevenue = [ordered]@{
    Q4_2026 = [decimal]22.956
    Q1_2027 = [decimal]33.302
    Q2_2027 = [decimal]40.945
    Q3_2027 = [decimal]50.115
    Q4_2027 = [decimal]57.869
    FY_2028 = [decimal]335.221
    Q1_2028 = [decimal]55.367
    Q2_2028 = [decimal]70.609
    Q3_2028 = [decimal]84.980
}
$consensusNetIncome = [ordered]@{
    Q4_2026 = [decimal]4.707
    Q1_2027 = [decimal]10.295
    Q2_2027 = [decimal]13.260
    Q3_2027 = [decimal]16.927
    Q4_2027 = [decimal]22.828
    FY_2028 = [decimal]125.728
    Q1_2028 = [decimal]22.961
    Q2_2028 = [decimal]31.474
    Q3_2028 = [decimal]43.304
}

$consensusRevenue.Q4_2028 = $consensusRevenue.FY_2028 - $consensusRevenue.Q1_2028 - $consensusRevenue.Q2_2028 - $consensusRevenue.Q3_2028
$consensusNetIncome.Q4_2028 = $consensusNetIncome.FY_2028 - $consensusNetIncome.Q1_2028 - $consensusNetIncome.Q2_2028 - $consensusNetIncome.Q3_2028

# Period 1 starts after 2026-11-11: 50/92 of Q4 2026 and 42/92 of Q4 2027.
# Period 2 repeats that day weighting for Q4 2027 and Q4 2028.
$openingQ4Fraction = [decimal]50 / [decimal]92
$closingQ4Fraction = [decimal]42 / [decimal]92

function Get-RebasedPeriod {
    param(
        [decimal]$OpeningQ4,
        [decimal]$Q1,
        [decimal]$Q2,
        [decimal]$Q3,
        [decimal]$ClosingQ4
    )
    return $openingQ4Fraction * $OpeningQ4 + $Q1 + $Q2 + $Q3 + $closingQ4Fraction * $ClosingQ4
}

$consensus = [ordered]@{}
$consensus.P1Revenue = Get-RebasedPeriod $consensusRevenue.Q4_2026 $consensusRevenue.Q1_2027 $consensusRevenue.Q2_2027 $consensusRevenue.Q3_2027 $consensusRevenue.Q4_2027
$consensus.P1NetIncome = Get-RebasedPeriod $consensusNetIncome.Q4_2026 $consensusNetIncome.Q1_2027 $consensusNetIncome.Q2_2027 $consensusNetIncome.Q3_2027 $consensusNetIncome.Q4_2027
$consensus.P2Revenue = Get-RebasedPeriod $consensusRevenue.Q4_2027 $consensusRevenue.Q1_2028 $consensusRevenue.Q2_2028 $consensusRevenue.Q3_2028 $consensusRevenue.Q4_2028
$consensus.P2NetIncome = Get-RebasedPeriod $consensusNetIncome.Q4_2027 $consensusNetIncome.Q1_2028 $consensusNetIncome.Q2_2028 $consensusNetIncome.Q3_2028 $consensusNetIncome.Q4_2028
$consensus.P1Eps = $consensus.P1NetIncome / $modelShares
$consensus.P2Eps = $consensus.P2NetIncome / $modelShares

function Get-CorrectedDetailAtCurrentRate {
    param($InputOutcome)
    $base = Audit-Outcome $InputOutcome $false $lIncludingUpdatedOperatingCash $correctedExcessAssets
    $terminalEffect = [decimal]0
    if ($InputOutcome.Id -in @('O1','O2')) {
        $terminalEffect = (Get-ComputeMoatEffect $InputOutcome $base $lIncludingUpdatedOperatingCash).PerShareEffect
    }
    $unflooredPerShare = $base.UnflooredEquity / $modelShares + $terminalEffect
    $perShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { [decimal]0 }
    return [pscustomobject]@{
        Audit = $base
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
    }
}

$currentDetail = [ordered]@{}
$weightedModel = [ordered]@{ P1Revenue = [decimal]0; P1NetIncome = [decimal]0; P1Capex = [decimal]0; P2Revenue = [decimal]0; P2NetIncome = [decimal]0; P2Capex = [decimal]0 }
foreach ($outcome in $outcomes) {
    $detail = Get-CorrectedDetailAtCurrentRate $outcome
    $currentDetail[$outcome.Id] = $detail
    $probability = $probabilities[$outcome.Id]
    $weightedModel.P1Revenue += $probability * $detail.Audit.Rows[0].Revenue
    $weightedModel.P1NetIncome += $probability * $detail.Audit.Rows[0].NetIncome
    $weightedModel.P1Capex += $probability * $detail.Audit.Rows[0].Capex
    $weightedModel.P2Revenue += $probability * $detail.Audit.Rows[1].Revenue
    $weightedModel.P2NetIncome += $probability * $detail.Audit.Rows[1].NetIncome
    $weightedModel.P2Capex += $probability * $detail.Audit.Rows[1].Capex
}
$weightedModel.P1Eps = $weightedModel.P1NetIncome / $modelShares
$weightedModel.P2Eps = $weightedModel.P2NetIncome / $modelShares

$o3 = $currentDetail.O3
$o3P1 = $o3.Audit.Rows[0]
$o3P2 = $o3.Audit.Rows[1]
$o3P1Eps = $o3P1.NetIncome / $modelShares
$o3P2Eps = $o3P2.NetIncome / $modelShares

# Consensus-minus-O3 net-income gap decomposition. Basis is left algebraically
# unknown because the aggregator supplies no estimate reconciliation.
$p1Gap = $consensus.P1NetIncome - $o3P1.NetIncome
$p2Gap = $consensus.P2NetIncome - $o3P2.NetIncome
$p1Scale = ($consensus.P1Revenue - $o3P1.Revenue) * ($o3P1.NetIncome / $o3P1.Revenue)
$p2Scale = ($consensus.P2Revenue - $o3P2.Revenue) * ($o3P2.NetIncome / $o3P2.Revenue)
$p1MarginResidualIfBasisZero = $p1Gap - $p1Scale
$p2MarginResidualIfBasisZero = $p2Gap - $p2Scale

function Get-CorrectedValuesAtRate {
    param([decimal]$InputRate)
    $script:r = $InputRate
    $values = [ordered]@{}
    $weighted = [decimal]0
    foreach ($outcome in $outcomes) {
        $base = Audit-Outcome $outcome $false $lIncludingUpdatedOperatingCash $correctedExcessAssets
        $terminalEffect = [decimal]0
        if ($outcome.Id -in @('O1','O2')) {
            $terminalEffect = (Get-ComputeMoatEffect $outcome $base $lIncludingUpdatedOperatingCash).PerShareEffect
        }
        $unfloored = $base.UnflooredEquity / $modelShares + $terminalEffect
        $value = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
        $values[$outcome.Id] = $value
        $weighted += $probabilities[$outcome.Id] * $value
    }
    return [pscustomobject]@{ Values = $values; Weighted = $weighted }
}

$atModelRate = Get-CorrectedValuesAtRate $modelRate
$atMorningstarRate = Get-CorrectedValuesAtRate $morningstarWacc
$atMorganStanleyRate = Get-CorrectedValuesAtRate $morganStanleyCostOfEquity
$script:r = $modelRate

# One-at-a-time share-denominator and cash-convention diagnostics.
$shareConvention = [ordered]@{}
$cashConvention = [ordered]@{}
$shareWeightedEffect = [decimal]0
$cashWeightedEffect = [decimal]0
$modelExcessCashPerShare = $correctedExcessAssets / $modelShares
$morningstarCashDelta = $morningstarCashPerShare - $modelExcessCashPerShare
foreach ($outcome in $outcomes) {
    $id = $outcome.Id
    $current = $currentDetail[$id]
    $shareValue = if ($current.UnflooredPerShare -gt 0) { ($current.UnflooredPerShare * $modelShares) / $outsideIssuedShares } else { [decimal]0 }
    $shareEffect = $shareValue - $current.PerShare
    $cashUnfloored = $current.UnflooredPerShare + $morningstarCashDelta
    $cashValue = if ($cashUnfloored -gt 0) { $cashUnfloored } else { [decimal]0 }
    $cashEffect = $cashValue - $current.PerShare
    $shareConvention[$id] = [pscustomobject]@{ Value = $shareValue; Effect = $shareEffect }
    $cashConvention[$id] = [pscustomobject]@{ Value = $cashValue; Effect = $cashEffect }
    $shareWeightedEffect += $probabilities[$id] * $shareEffect
    $cashWeightedEffect += $probabilities[$id] * $cashEffect
}

Write-Output ('DECIMAL CONTROL|10/4={0}' -f $decimalControl)
Write-Output ('REBASE FRACTIONS|opening Q4={0:N12}|closing Q4={1:N12}|sum={2:N12}' -f $openingQ4Fraction, $closingQ4Fraction, ($openingQ4Fraction+$closingQ4Fraction))
Write-Output ('CONSENSUS IMPLIED Q4 2028|revenue={0:N6}|net income={1:N6}' -f $consensusRevenue.Q4_2028, $consensusNetIncome.Q4_2028)
Write-Output ('CONSENSUS P1|revenue={0:N6}|net income={1:N6}|EPS rebased={2:N6}' -f $consensus.P1Revenue, $consensus.P1NetIncome, $consensus.P1Eps)
Write-Output ('CONSENSUS P2|revenue={0:N6}|net income={1:N6}|EPS rebased={2:N6}' -f $consensus.P2Revenue, $consensus.P2NetIncome, $consensus.P2Eps)
Write-Output ('MODEL WEIGHTED P1|revenue={0:N6}|net income={1:N6}|EPS={2:N6}' -f $weightedModel.P1Revenue, $weightedModel.P1NetIncome, $weightedModel.P1Eps)
Write-Output ('MODEL WEIGHTED P2|revenue={0:N6}|net income={1:N6}|EPS={2:N6}' -f $weightedModel.P2Revenue, $weightedModel.P2NetIncome, $weightedModel.P2Eps)
Write-Output ('MODEL WEIGHTED CAPEX|P1={0:N6}|P2={1:N6}|O3 P1={2:N6}|O3 P2={3:N6}' -f $weightedModel.P1Capex, $weightedModel.P2Capex, $o3P1.Capex, $o3P2.Capex)
Write-Output ('MODEL O3 P1|revenue={0:N6}|net income={1:N6}|EPS={2:N6}|net margin={3:P6}' -f $o3P1.Revenue, $o3P1.NetIncome, $o3P1Eps, ($o3P1.NetIncome/$o3P1.Revenue))
Write-Output ('MODEL O3 P2|revenue={0:N6}|net income={1:N6}|EPS={2:N6}|net margin={3:P6}' -f $o3P2.Revenue, $o3P2.NetIncome, $o3P2Eps, ($o3P2.NetIncome/$o3P2.Revenue))
Write-Output ('GAP P1|total={0:N6}|scale={1:N6}|margin residual if basis=0={2:N6}' -f $p1Gap, $p1Scale, $p1MarginResidualIfBasisZero)
Write-Output ('GAP P2|total={0:N6}|scale={1:N6}|margin residual if basis=0={2:N6}' -f $p2Gap, $p2Scale, $p2MarginResidualIfBasisZero)
Write-Output ('RATE BRIDGE|model weighted={0:N8}|Morningstar WACC weighted={1:N8}|effect={2:N8}' -f $atModelRate.Weighted, $atMorningstarRate.Weighted, ($atMorningstarRate.Weighted-$atModelRate.Weighted))
Write-Output ('RATE BRIDGE MS|model weighted={0:N8}|Morgan Stanley cost of equity weighted={1:N8}|effect={2:N8}' -f $atModelRate.Weighted, $atMorganStanleyRate.Weighted, ($atMorganStanleyRate.Weighted-$atModelRate.Weighted))
foreach ($outcome in $outcomes) {
    $id = $outcome.Id
    Write-Output ('RATE {0}|model={1:N8}|at 9.3%={2:N8}|effect={3:N8}' -f $id, $atModelRate.Values[$id], $atMorningstarRate.Values[$id], ($atMorningstarRate.Values[$id]-$atModelRate.Values[$id]))
    Write-Output ('RATE MS {0}|model={1:N8}|at 12.1%={2:N8}|effect={3:N8}' -f $id, $atModelRate.Values[$id], $atMorganStanleyRate.Values[$id], ($atMorganStanleyRate.Values[$id]-$atModelRate.Values[$id]))
}
Write-Output ('SHARE BRIDGE|model shares={0:N9}|outside issued shares={1:N9}|weighted effect={2:N8}' -f $modelShares, $outsideIssuedShares, $shareWeightedEffect)
Write-Output ('CASH BRIDGE|model excess cash/share={0:N8}|Morningstar cash/share={1:N8}|delta={2:N8}|weighted effect after floors={3:N8}' -f $modelExcessCashPerShare, $morningstarCashPerShare, $morningstarCashDelta, $cashWeightedEffect)
foreach ($outcome in $outcomes) {
    $id = $outcome.Id
    Write-Output ('CONVENTIONS {0}|share effect={1:N8}|cash effect={2:N8}' -f $id, $shareConvention[$id].Effect, $cashConvention[$id].Effect)
}
