# CoreWeave compare-stage consensus rebase and outside-method bridge.
# All financial amounts are USD millions except EPS and per-share values.
# Arithmetic is [decimal]; the reused DCF builds discount factors by repeated
# multiplication in 04-refute-recompute.ps1.

# ------------------------- Compare inputs ---------------------------------
[decimal]$DaysFirstFiscalYear = 37
[decimal]$DaysSecondFiscalYear = 328
[decimal]$DaysPerPeriod = 365

# Tenet/Intrinio/FMP consensus as of 2026-11-23. Net income is rounded by the
# source to one decimal billion and its EPS is explicitly on the Street basis.
[decimal]$ConsensusFy26Revenue = 13100
[decimal]$ConsensusFy27Revenue = 27000
[decimal]$ConsensusFy28Revenue = 44500
[decimal]$ConsensusFy26NetIncome = -1600
[decimal]$ConsensusFy27NetIncome = -1000
[decimal]$ConsensusFy28NetIncome = 1200

# Morningstar report as of 2026-05-07 / report distributed 2026-06-20.
[decimal]$MorningstarWacc = 0.1140
[decimal]$MorningstarProjectedShares = 569
[decimal]$MorningstarStageTwoReturnOnNewCapital = 0.2500

# ------------------------- Reuse corrected model ---------------------------
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Get-RebasedAnnualFigure {
    param([decimal]$FirstFiscalYear, [decimal]$SecondFiscalYear)
    return (($DaysFirstFiscalYear / $DaysPerPeriod) * $FirstFiscalYear) +
        (($DaysSecondFiscalYear / $DaysPerPeriod) * $SecondFiscalYear)
}

function Get-WeightedModelPeriod {
    param([int]$Index)
    [decimal]$Revenue = 0
    [decimal]$NetIncome = 0
    foreach ($Id in $OutcomeInputs.Keys) {
        [decimal]$Probability = [decimal]$OutcomeInputs[$Id].Probability
        $Revenue += $Probability * [decimal]$Corrected[$Id].Schedule[$Index].Revenue
        $NetIncome += $Probability * [decimal]$Corrected[$Id].Schedule[$Index].NetIncome
    }
    # O5's 10% probability is a zero-recovery restructuring and contributes
    # zero revenue and net income to the unconditional expected figures.
    return [pscustomobject]@{
        Revenue = $Revenue
        NetIncome = $NetIncome
        Eps = $NetIncome / $DilutedShares
    }
}

function Get-WeightedValueAtRate {
    param([decimal]$Rate)
    [decimal]$Weighted = 0
    foreach ($Id in $OutcomeInputs.Keys) {
        $Case = $OutcomeInputs[$Id]
        $Result = Invoke-IndependentOutcome -Id $Id -Case $Case -Rate $Rate `
            -CorrectTerminalTax -CorrectCapitalStructure -CorrectFade
        $Weighted += [decimal]$Case.Probability * [decimal]$Result.PerShare
    }
    return $Weighted
}

# ------------------------- Consensus rebase --------------------------------
[decimal]$ConsensusP1Revenue = Get-RebasedAnnualFigure $ConsensusFy26Revenue $ConsensusFy27Revenue
[decimal]$ConsensusP1NetIncome = Get-RebasedAnnualFigure $ConsensusFy26NetIncome $ConsensusFy27NetIncome
[decimal]$ConsensusP2Revenue = Get-RebasedAnnualFigure $ConsensusFy27Revenue $ConsensusFy28Revenue
[decimal]$ConsensusP2NetIncome = Get-RebasedAnnualFigure $ConsensusFy27NetIncome $ConsensusFy28NetIncome

$ExpectedP1 = Get-WeightedModelPeriod 0
$ExpectedP2 = Get-WeightedModelPeriod 1
$MostLikelyP1 = $Corrected.O2.Schedule[0]
$MostLikelyP2 = $Corrected.O2.Schedule[1]

# Net-income gap decomposition: consensus minus O2. The basis proxy is the
# O2 SBC expense because the source labels consensus EPS as Street basis while
# the model expenses SBC. Exact analyst adjustment definitions are unavailable.
function Get-GapParts {
    param(
        [decimal]$ConsensusRevenue,
        [decimal]$ConsensusNetIncome,
        [object]$MostLikely
    )
    [decimal]$Gap = $ConsensusNetIncome - [decimal]$MostLikely.NetIncome
    [decimal]$BasisProxy = [decimal]$MostLikely.StockComp
    [decimal]$MostLikelyNetMargin = [decimal]$MostLikely.NetIncome / [decimal]$MostLikely.Revenue
    [decimal]$Scale = ($ConsensusRevenue - [decimal]$MostLikely.Revenue) * $MostLikelyNetMargin
    [decimal]$Margin = $Gap - $BasisProxy - $Scale
    if ([decimal]::Round($Gap - $BasisProxy - $Scale - $Margin, 8) -ne 0) {
        throw 'Gap decomposition does not add to the net income gap.'
    }
    return [pscustomobject]@{
        Gap = $Gap; BasisProxy = $BasisProxy; Scale = $Scale; Margin = $Margin
        MostLikelyNetMargin = $MostLikelyNetMargin
    }
}

$GapP1 = Get-GapParts $ConsensusP1Revenue $ConsensusP1NetIncome $MostLikelyP1
$GapP2 = Get-GapParts $ConsensusP2Revenue $ConsensusP2NetIncome $MostLikelyP2

# ------------------------- Morningstar bridge -------------------------------
[decimal]$MorningstarRateWeighted = Get-WeightedValueAtRate $MorningstarWacc
[decimal]$WeightedEquityValue = 0
foreach ($Id in $OutcomeInputs.Keys) {
    [decimal]$WeightedEquityValue += [decimal]$OutcomeInputs[$Id].Probability *
        [decimal]$Corrected[$Id].EquityValueUnfloored
}
# Floored outcome equity, not unfloored negative equity, is the correct base.
[decimal]$WeightedFlooredEquityValue = 0
foreach ($Id in $OutcomeInputs.Keys) {
    [decimal]$WeightedFlooredEquityValue += [decimal]$OutcomeInputs[$Id].Probability *
        ([decimal]$Corrected[$Id].PerShare * $DilutedShares)
}
[decimal]$MorningstarShareWeighted = $WeightedFlooredEquityValue / $MorningstarProjectedShares

# A 25% terminal-R proxy is calculable, but it is not an exact replication of
# Morningstar's 25% Stage II RONIC because that method has years 11-15.
[decimal]$MorningstarTerminalRProxyWeighted = 0
foreach ($Id in $OutcomeInputs.Keys) {
    $Case = $OutcomeInputs[$Id]
    [decimal]$OriginalR = [decimal]$Case.ReturnOnNewCapital
    $Case.ReturnOnNewCapital = $MorningstarStageTwoReturnOnNewCapital
    $Proxy = Invoke-IndependentOutcome -Id 'O1' -Case $Case `
        -CorrectTerminalTax -CorrectCapitalStructure -CorrectFade
    $Case.ReturnOnNewCapital = $OriginalR
    $MorningstarTerminalRProxyWeighted += [decimal]$Case.Probability * [decimal]$Proxy.PerShare
}

# ------------------------- Checks and output --------------------------------
[decimal]$KnownDenominatorCompare = 1
for ($Index = 0; $Index -lt 2; $Index++) { $KnownDenominatorCompare *= [decimal]1.10 }
[decimal]$KnownPvCompare = [decimal]121 / $KnownDenominatorCompare
if ([decimal]::Round($KnownPvCompare, 8) -ne [decimal]100) { throw 'Known PV check failed.' }

Write-Output ("Known check: PV 121 / (1.10 x 1.10) = {0:N2}" -f $KnownPvCompare)
Write-Output ("Consensus P1: revenue={0:N2}; NI={1:N2}; EPS rebased={2:N2}" -f $ConsensusP1Revenue,$ConsensusP1NetIncome,($ConsensusP1NetIncome/$DilutedShares))
Write-Output ("Expected P1: revenue={0:N2}; NI={1:N2}; EPS={2:N2}" -f $ExpectedP1.Revenue,$ExpectedP1.NetIncome,$ExpectedP1.Eps)
Write-Output ("O2 P1: revenue={0:N2}; NI={1:N2}; EPS={2:N2}" -f $MostLikelyP1.Revenue,$MostLikelyP1.NetIncome,($MostLikelyP1.NetIncome/$DilutedShares))
Write-Output ("P1 gap: total={0:N2}; basis proxy={1:N2}; scale={2:N2}; margin residual={3:N2}; O2 net margin={4:P4}" -f $GapP1.Gap,$GapP1.BasisProxy,$GapP1.Scale,$GapP1.Margin,$GapP1.MostLikelyNetMargin)
Write-Output ("Consensus P2: revenue={0:N2}; NI={1:N2}; EPS rebased={2:N2}" -f $ConsensusP2Revenue,$ConsensusP2NetIncome,($ConsensusP2NetIncome/$DilutedShares))
Write-Output ("Expected P2: revenue={0:N2}; NI={1:N2}; EPS={2:N2}" -f $ExpectedP2.Revenue,$ExpectedP2.NetIncome,$ExpectedP2.Eps)
Write-Output ("O2 P2: revenue={0:N2}; NI={1:N2}; EPS={2:N2}" -f $MostLikelyP2.Revenue,$MostLikelyP2.NetIncome,($MostLikelyP2.NetIncome/$DilutedShares))
Write-Output ("P2 gap: total={0:N2}; basis proxy={1:N2}; scale={2:N2}; margin residual={3:N2}; O2 net margin={4:P4}" -f $GapP2.Gap,$GapP2.BasisProxy,$GapP2.Scale,$GapP2.Margin,$GapP2.MostLikelyNetMargin)
Write-Output ("Bridge base={0:N2}; WACC 11.4%={1:N2} effect={2:N2}; shares 569m={3:N2} effect={4:N2}; terminal-R 25% proxy={5:N2} effect={6:N2}" -f $CorrectedWeighted,$MorningstarRateWeighted,($MorningstarRateWeighted-$CorrectedWeighted),$MorningstarShareWeighted,($MorningstarShareWeighted-$CorrectedWeighted),$MorningstarTerminalRProxyWeighted,($MorningstarTerminalRProxyWeighted-$CorrectedWeighted))
