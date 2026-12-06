# Stage 05 Compare: consensus rebasing, gap decomposition and outside-method bridges.
# Monetary inputs and outputs are USD millions except per-share figures and rates.

[decimal]$ValuationYearFraction2026 = 37d / 92d
[decimal]$ValuationYearFraction2027 = 328d / 365d
[decimal]$SecondYearFraction2027 = 37d / 365d
[decimal]$SecondYearFraction2028 = 328d / 365d
[decimal]$ActualNineMonthRevenue2026 = 1962.1d
[decimal]$ActualNineMonthAdjustedNetIncome2026 = -42.6d
[decimal]$ConsensusRevenue2026 = 3142d
[decimal]$ConsensusRevenue2027 = 12304d
[decimal]$ConsensusRevenue2028 = 26434d
[decimal]$ConsensusNormalizedEps2026 = -1.92d
[decimal]$ConsensusNormalizedEps2027 = -2.99d
[decimal]$ConsensusNormalizedEps2028 = -1.53d
[decimal]$O2SbcRatioPeriod1 = 0.030d
[decimal]$O2SbcRatioPeriod2 = 0.027d
[decimal]$MorningstarNoMoat = 1d
[decimal]$BeatingBullDiscountRate = 0.12d
[decimal]$BeatingBullBullShares = 335d
[decimal]$BeatingBullBaseShares = 350d
[decimal]$BeatingBullBearShares = 390d
[decimal]$BeatingBullBullProbability = 0.20d
[decimal]$BeatingBullBaseProbability = 0.48d
[decimal]$BeatingBullBearProbability = 0.32d
[decimal]$BeatingBullNonMarketInvestments = 2500d
[decimal]$ModelNonMarketInvestments = 1603.9d
[decimal]$DilikogluCostCredit = 20500d
[decimal]$SondeDiscountRate = 0.105d
[decimal]$SondeTerminalGrowth = 0.03d
[decimal]$SondeO1ReturnOnNewCapital = 0.12d
[decimal]$SondeShares = 317.4d

# Reuse the corrected valuation engine and inputs from Stage 04.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

function Invoke-CorrectedSet {
    param(
        [decimal]$Rate = $R,
        [decimal]$Shares = $CorrectedShares,
        [switch]$NoO1Moat,
        [decimal]$GoingConcernAssetAdjustment = 0d,
        [decimal]$AllOutcomeAssetAdjustment = 0d,
        [decimal]$TerminalGrowth = -1d,
        [decimal]$O1ReturnOnNewCapital = -1d
    )

    [decimal]$savedExcessAssets = $script:ExcessAssets
    [decimal]$savedTerminalGrowth = $script:G
    [decimal]$savedO1Return = $Outcomes[0].TerminalR
    [bool]$savedMoat = $Outcomes[0].DurableMoat
    $script:ExcessAssets = $savedExcessAssets + $AllOutcomeAssetAdjustment
    if ($TerminalGrowth -ge 0d) { $script:G = $TerminalGrowth }
    if ($O1ReturnOnNewCapital -ge 0d) { $Outcomes[0].TerminalR = $O1ReturnOnNewCapital }
    if ($NoO1Moat) { $Outcomes[0].DurableMoat = $false }

    $values = @()
    foreach ($outcome in $Outcomes) {
        $script:ExcessAssets = $savedExcessAssets + $AllOutcomeAssetAdjustment + $GoingConcernAssetAdjustment
        $result = Get-Value -Outcome $outcome -Rate $Rate -ShareCount $Shares -CorrectCapexTiming
        $script:ExcessAssets = $savedExcessAssets + $AllOutcomeAssetAdjustment
        $values += [pscustomobject]@{ ID = $outcome.ID; Result = $result; Probability = $outcome.Probability }
    }

    $Outcomes[0].DurableMoat = $savedMoat
    $Outcomes[0].TerminalR = $savedO1Return
    $script:G = $savedTerminalGrowth
    $script:ExcessAssets = $savedExcessAssets

    [decimal]$weighted = 0d
    foreach ($value in $values) {
        $weighted += $value.Probability * $value.Result.PerShare
    }
    [pscustomobject]@{ WeightedPerShare = $weighted; Values = $values }
}

function Get-WeightedOperatingPeriod {
    param([int]$PeriodIndex)
    [decimal]$revenue = 0d
    [decimal]$netIncome = 0d
    foreach ($outcome in $Outcomes) {
        $row = $Corrected[$outcome.ID].Rows[$PeriodIndex]
        $revenue += $outcome.Probability * $row.Revenue
        $netIncome += $outcome.Probability * $row.NetIncome
    }
    [pscustomobject]@{
        Revenue = $revenue
        NetIncome = $netIncome
        EPS = $netIncome / $CorrectedShares
    }
}

# Known arithmetic check required by the calculation policy.
[decimal]$knownFactor = 1d
for ($i = 0; $i -lt 2; $i++) { $knownFactor *= 1.10d }
if ($knownFactor -ne 1.21d) { throw "Decimal repeated-multiplication check failed." }

[decimal]$consensusNetIncome2026 = $ConsensusNormalizedEps2026 * $CorrectedShares
[decimal]$consensusNetIncome2027 = $ConsensusNormalizedEps2027 * $CorrectedShares
[decimal]$consensusNetIncome2028 = $ConsensusNormalizedEps2028 * $CorrectedShares

[decimal]$consensusPeriod1Revenue = (($ConsensusRevenue2026 - $ActualNineMonthRevenue2026) * $ValuationYearFraction2026) + ($ConsensusRevenue2027 * $ValuationYearFraction2027)
[decimal]$consensusPeriod2Revenue = ($ConsensusRevenue2027 * $SecondYearFraction2027) + ($ConsensusRevenue2028 * $SecondYearFraction2028)
[decimal]$consensusPeriod1NetIncome = (($consensusNetIncome2026 - $ActualNineMonthAdjustedNetIncome2026) * $ValuationYearFraction2026) + ($consensusNetIncome2027 * $ValuationYearFraction2027)
[decimal]$consensusPeriod2NetIncome = ($consensusNetIncome2027 * $SecondYearFraction2027) + ($consensusNetIncome2028 * $SecondYearFraction2028)

$weightedPeriod1 = Get-WeightedOperatingPeriod -PeriodIndex 0
$weightedPeriod2 = Get-WeightedOperatingPeriod -PeriodIndex 1
$o2Period1 = $Corrected['O2'].Rows[0]
$o2Period2 = $Corrected['O2'].Rows[1]

function Get-Gap {
    param(
        [decimal]$ConsensusRevenue,
        [decimal]$ConsensusNetIncome,
        $OutcomeRow,
        [decimal]$SbcRatio
    )
    [decimal]$gap = $ConsensusNetIncome - $OutcomeRow.NetIncome
    [decimal]$basis = $OutcomeRow.Revenue * $SbcRatio
    [decimal]$scale = ($ConsensusRevenue - $OutcomeRow.Revenue) * ($OutcomeRow.NetIncome / $OutcomeRow.Revenue)
    [decimal]$marginResidual = $gap - $basis - $scale
    [pscustomobject]@{ Gap = $gap; Basis = $basis; Scale = $scale; MarginResidual = $marginResidual }
}

$gap1 = Get-Gap -ConsensusRevenue $consensusPeriod1Revenue -ConsensusNetIncome $consensusPeriod1NetIncome -OutcomeRow $o2Period1 -SbcRatio $O2SbcRatioPeriod1
$gap2 = Get-Gap -ConsensusRevenue $consensusPeriod2Revenue -ConsensusNetIncome $consensusPeriod2NetIncome -OutcomeRow $o2Period2 -SbcRatio $O2SbcRatioPeriod2

$baseSet = Invoke-CorrectedSet
$morningstarNoMoatSet = Invoke-CorrectedSet -NoO1Moat
$beatingBullRateSet = Invoke-CorrectedSet -Rate $BeatingBullDiscountRate
[decimal]$beatingBullWeightedShares = ($BeatingBullBullShares * $BeatingBullBullProbability) + ($BeatingBullBaseShares * $BeatingBullBaseProbability) + ($BeatingBullBearShares * $BeatingBullBearProbability)
$beatingBullSharesSet = Invoke-CorrectedSet -Shares $beatingBullWeightedShares
$beatingBullInvestmentsSet = Invoke-CorrectedSet -AllOutcomeAssetAdjustment ($BeatingBullNonMarketInvestments - $ModelNonMarketInvestments)
$dilikogluCostCreditSet = Invoke-CorrectedSet -GoingConcernAssetAdjustment $DilikogluCostCredit
$sondeRateSet = Invoke-CorrectedSet -Rate $SondeDiscountRate
$sondeGrowthSet = Invoke-CorrectedSet -TerminalGrowth $SondeTerminalGrowth
$sondeReturnSet = Invoke-CorrectedSet -O1ReturnOnNewCapital $SondeO1ReturnOnNewCapital
$sondeSharesSet = Invoke-CorrectedSet -Shares $SondeShares

Write-Output ("Known decimal check: {0:N6}" -f $knownFactor)
Write-Output ("Consensus P1: Revenue={0:N6}; NetIncome={1:N6}; EPS={2:N6}" -f $consensusPeriod1Revenue, $consensusPeriod1NetIncome, ($consensusPeriod1NetIncome / $CorrectedShares))
Write-Output ("Consensus P2: Revenue={0:N6}; NetIncome={1:N6}; EPS={2:N6}" -f $consensusPeriod2Revenue, $consensusPeriod2NetIncome, ($consensusPeriod2NetIncome / $CorrectedShares))
Write-Output ("Weighted model P1: Revenue={0:N6}; NetIncome={1:N6}; EPS={2:N6}" -f $weightedPeriod1.Revenue, $weightedPeriod1.NetIncome, $weightedPeriod1.EPS)
Write-Output ("Weighted model P2: Revenue={0:N6}; NetIncome={1:N6}; EPS={2:N6}" -f $weightedPeriod2.Revenue, $weightedPeriod2.NetIncome, $weightedPeriod2.EPS)
Write-Output ("Most-likely O2 P1: Revenue={0:N6}; NetIncome={1:N6}; EPS={2:N6}" -f $o2Period1.Revenue, $o2Period1.NetIncome, ($o2Period1.NetIncome / $CorrectedShares))
Write-Output ("Most-likely O2 P2: Revenue={0:N6}; NetIncome={1:N6}; EPS={2:N6}" -f $o2Period2.Revenue, $o2Period2.NetIncome, ($o2Period2.NetIncome / $CorrectedShares))
Write-Output ("Gap P1: Total={0:N6}; BasisSBC={1:N6}; Scale={2:N6}; MarginResidual={3:N6}" -f $gap1.Gap, $gap1.Basis, $gap1.Scale, $gap1.MarginResidual)
Write-Output ("Gap P2: Total={0:N6}; BasisSBC={1:N6}; Scale={2:N6}; MarginResidual={3:N6}" -f $gap2.Gap, $gap2.Basis, $gap2.Scale, $gap2.MarginResidual)
Write-Output ("Bridge base weighted value: {0:N6}" -f $baseSet.WeightedPerShare)
Write-Output ("Bridge Morningstar no-moat: Value={0:N6}; Effect={1:N6}" -f $morningstarNoMoatSet.WeightedPerShare, ($morningstarNoMoatSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge BeatingBull 12pct discount: Value={0:N6}; Effect={1:N6}" -f $beatingBullRateSet.WeightedPerShare, ($beatingBullRateSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge BeatingBull shares {0:N6}: Value={1:N6}; Effect={2:N6}" -f $beatingBullWeightedShares, $beatingBullSharesSet.WeightedPerShare, ($beatingBullSharesSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge BeatingBull investments: Value={0:N6}; Effect={1:N6}" -f $beatingBullInvestmentsSet.WeightedPerShare, ($beatingBullInvestmentsSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge Dilikoglu cost credit (going concerns only): Value={0:N6}; Effect={1:N6}" -f $dilikogluCostCreditSet.WeightedPerShare, ($dilikogluCostCreditSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge Sonde 10.5pct discount: Value={0:N6}; Effect={1:N6}" -f $sondeRateSet.WeightedPerShare, ($sondeRateSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge Sonde 3pct terminal growth: Value={0:N6}; Effect={1:N6}" -f $sondeGrowthSet.WeightedPerShare, ($sondeGrowthSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge Sonde O1 12pct return: Value={0:N6}; Effect={1:N6}" -f $sondeReturnSet.WeightedPerShare, ($sondeReturnSet.WeightedPerShare - $baseSet.WeightedPerShare))
Write-Output ("Bridge Sonde 317.4m shares: Value={0:N6}; Effect={1:N6}" -f $sondeSharesSet.WeightedPerShare, ($sondeSharesSet.WeightedPerShare - $baseSet.WeightedPerShare))

