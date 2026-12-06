# PulteGroup (PHM) compare-stage calculations at November 10, 2026.
# Money is USD millions except per-share amounts. All calculations use decimal arithmetic.
# The refute script supplies the corrected 9.39% outcome schedules; outside figures below
# are diagnostic inputs only and do not alter those schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$priorOutput = . .\04-refute-recompute.ps1
if (([decimal]2 + [decimal]2) -ne [decimal]4) { throw 'Decimal test failed.' }

# Run constants and corrected outcome probabilities.
$compareShares = [decimal]'185.291754'
$probabilities = [ordered]@{
    O1 = [decimal]'0.49'; O2 = [decimal]'0.20'; O3 = [decimal]'0.24'
    O4 = [decimal]'0.05'; O5 = [decimal]'0.02'
}

# Simply Wall St consensus calendar-year inputs, page updated 2026-11-06.
# Revenue and earnings (net income) are in USD millions.
$consensus = [ordered]@{
    FY2026Revenue = [decimal]'15519'; FY2026NI = [decimal]'1763'
    FY2027Revenue = [decimal]'15603'; FY2027NI = [decimal]'1692'
    FY2028Revenue = [decimal]'16544'; FY2028NI = [decimal]'1963'
}

# PHM-reported nine months ended 2026-09-30, used to derive the calendar Q4 consensus.
$reported9MRevenue = [decimal]'11365.375'
$reported9MNI = [decimal]'1294.726'
$remainingQ4Weight = [decimal]'51' / [decimal]'92'
$janToNov10Weight = [decimal]'314' / [decimal]'365'
$nov11ToDec31Weight = [decimal]'51' / [decimal]'365'

$consensusQ4Revenue = $consensus.FY2026Revenue - $reported9MRevenue
$consensusQ4NI = $consensus.FY2026NI - $reported9MNI
$consensusP1Revenue = $consensusQ4Revenue * $remainingQ4Weight + $consensus.FY2027Revenue * $janToNov10Weight
$consensusP1NI = $consensusQ4NI * $remainingQ4Weight + $consensus.FY2027NI * $janToNov10Weight
$consensusP2Revenue = $consensus.FY2027Revenue * $nov11ToDec31Weight + $consensus.FY2028Revenue * $janToNov10Weight
$consensusP2NI = $consensus.FY2027NI * $nov11ToDec31Weight + $consensus.FY2028NI * $janToNov10Weight

function Get-WeightedPeriod([int]$rowIndex) {
    [decimal]$revenue = 0
    [decimal]$ni = 0
    foreach ($model in $auditModels) {
        $p = [decimal]$probabilities[$model.Id]
        $revenue += $p * [decimal]$model.Rows[$rowIndex].Revenue
        $ni += $p * [decimal]$model.Rows[$rowIndex].NI
    }
    return [pscustomobject]@{ Revenue=$revenue; NI=$ni; EPS=$ni/$compareShares }
}

$weightedP1 = Get-WeightedPeriod 0
$weightedP2 = Get-WeightedPeriod 1
$o1 = $auditModels | Where-Object Id -eq 'O1'
$o1P1 = $o1.Rows[0]
$o1P2 = $o1.Rows[1]

function Get-Gap([decimal]$outsideRevenue, [decimal]$outsideNI, $outcomeRow) {
    $gap = $outsideNI - [decimal]$outcomeRow.NI
    $outcomeMargin = [decimal]$outcomeRow.NI / [decimal]$outcomeRow.Revenue
    $scale = ($outsideRevenue - [decimal]$outcomeRow.Revenue) * $outcomeMargin
    $residual = $gap - $scale
    return [pscustomobject]@{Gap=$gap; Scale=$scale; Residual=$residual; OutcomeMargin=$outcomeMargin}
}

$gapP1 = Get-Gap $consensusP1Revenue $consensusP1NI $o1P1
$gapP2 = Get-Gap $consensusP2Revenue $consensusP2NI $o1P2

function Get-WeightedValueAtRate([decimal]$rate) {
    [decimal]$value = 0
    foreach ($config in $Configs) {
        $model = Audit-Outcome $config $rate
        $value += [decimal]$config.Probability * [decimal]$model.PerShare
    }
    return $value
}

function Get-WeightedExitMultipleValue([decimal]$multiple) {
    [decimal]$value = 0
    foreach ($model in $auditModels) {
        $config = $Configs | Where-Object Id -eq $model.Id
        if ($model.Id -eq 'O5') {
            $perShare = [decimal]0
        } else {
            [decimal]$factor = 1
            1..10 | ForEach-Object { $factor *= ([decimal]1 + $correctedR) }
            $terminalPV = [decimal]$model.Rows[9].OCF * $multiple / $factor
            $equity = [decimal]$model.PVExplicit + $terminalPV + $ExcessAssets
            $perShare = if ($equity -gt 0) { $equity / $compareShares } else { [decimal]0 }
        }
        $value += [decimal]$config.Probability * $perShare
    }
    return $value
}

[decimal]$correctedWeighted = 0
[decimal]$weightedEquity = 0
foreach ($model in $auditModels) {
    $config = $Configs | Where-Object Id -eq $model.Id
    $correctedWeighted += [decimal]$config.Probability * [decimal]$model.PerShare
    $weightedEquity += [decimal]$config.Probability * ([decimal]$model.PerShare * $compareShares)
}

$mchRateValue = Get-WeightedValueAtRate ([decimal]'0.1000')
$stocksXrayRate = [decimal]'0.0486' + [decimal]'0.0430'
$stocksXrayRateValue = Get-WeightedValueAtRate $stocksXrayRate
$mchSharesValue = $weightedEquity / [decimal]'191'
$mchExitValue = Get-WeightedExitMultipleValue ([decimal]'11')

Write-Output 'DECIMAL TEST: 2 + 2 = 4'
Write-Output ("CONSENSUS INPUTS FY: 2026 rev={0:N3} NI={1:N3}; 2027 rev={2:N3} NI={3:N3}; 2028 rev={4:N3} NI={5:N3}" -f $consensus.FY2026Revenue,$consensus.FY2026NI,$consensus.FY2027Revenue,$consensus.FY2027NI,$consensus.FY2028Revenue,$consensus.FY2028NI)
Write-Output ("CONSENSUS Q4 DERIVED: revenue={0:N6}; NI={1:N6}" -f $consensusQ4Revenue,$consensusQ4NI)
Write-Output 'PERIOD|SERIES|REVENUE|NET INCOME|EPS'
Write-Output ("P1|Consensus rebased|{0:N6}|{1:N6}|{2:N6}" -f $consensusP1Revenue,$consensusP1NI,($consensusP1NI/$compareShares))
Write-Output ("P1|Probability-weighted model|{0:N6}|{1:N6}|{2:N6}" -f $weightedP1.Revenue,$weightedP1.NI,$weightedP1.EPS)
Write-Output ("P1|O1 highest-probability|{0:N6}|{1:N6}|{2:N6}" -f $o1P1.Revenue,$o1P1.NI,($o1P1.NI/$compareShares))
Write-Output ("P2|Consensus rebased|{0:N6}|{1:N6}|{2:N6}" -f $consensusP2Revenue,$consensusP2NI,($consensusP2NI/$compareShares))
Write-Output ("P2|Probability-weighted model|{0:N6}|{1:N6}|{2:N6}" -f $weightedP2.Revenue,$weightedP2.NI,$weightedP2.EPS)
Write-Output ("P2|O1 highest-probability|{0:N6}|{1:N6}|{2:N6}" -f $o1P2.Revenue,$o1P2.NI,($o1P2.NI/$compareShares))
Write-Output 'PERIOD|CONSENSUS MINUS O1 NI GAP|SCALE|RESIDUAL (MARGIN PLUS UNALLOCATED BASIS)|O1 NI MARGIN'
Write-Output ("P1|{0:N6}|{1:N6}|{2:N6}|{3:P6}" -f $gapP1.Gap,$gapP1.Scale,$gapP1.Residual,$gapP1.OutcomeMargin)
Write-Output ("P2|{0:N6}|{1:N6}|{2:N6}|{3:P6}" -f $gapP2.Gap,$gapP2.Scale,$gapP2.Residual,$gapP2.OutcomeMargin)
Write-Output 'OUTSIDE-METHOD DIAGNOSTICS|VALUE|EFFECT VS CORRECTED WEIGHTED'
Write-Output ("Corrected run|{0:N6}|{1:N6}" -f $correctedWeighted,[decimal]0)
Write-Output ("MCH rate only: 10.00%|{0:N6}|{1:N6}" -f $mchRateValue,($mchRateValue-$correctedWeighted))
Write-Output 'MCH explicit horizon only: 5 years|N/C|N/C: P5 has not completed the run''s margin and capital-intensity fade; MCH does not publish its annual FCF forecast'
Write-Output ("MCH terminal method only: 11x P10 owner cash|{0:N6}|{1:N6}" -f $mchExitValue,($mchExitValue-$correctedWeighted))
Write-Output ("MCH share count only: 191m|{0:N6}|{1:N6}" -f $mchSharesValue,($mchSharesValue-$correctedWeighted))
Write-Output ("StocksXray rate only: 4.86% + 4.30% = {0:P4}|{1:N6}|{2:N6}" -f $stocksXrayRate,$stocksXrayRateValue,($stocksXrayRateValue-$correctedWeighted))
