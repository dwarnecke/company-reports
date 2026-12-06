# CoreWeave (CRWV) compare-stage consensus rebase and outside-method bridges.
# Valuation date: 2026-11-24. USD millions except per-share data and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs -----------------------------------
[datetime]$CompareValuationDate = [datetime]'2026-11-24'
[decimal]$CompareShares = [decimal]614.125724

# Consensus as of 2026-11-23 from Tenet/Intrinio/FMP. Its net income is
# Street-basis EPS multiplied by the provider's implied share count, not GAAP.
[decimal]$ActualNineMonth2026Revenue = [decimal]8314
[decimal]$ActualNineMonth2026NetIncome = [decimal]-2075
[decimal]$ConsensusFy2026Revenue = [decimal]13100
[decimal]$ConsensusFy2027Revenue = [decimal]27000
[decimal]$ConsensusFy2028Revenue = [decimal]44500
[decimal]$ConsensusFy2026NetIncome = [decimal]-1600
[decimal]$ConsensusFy2027NetIncome = [decimal]-1000
[decimal]$ConsensusFy2028NetIncome = [decimal]1200
[decimal]$StubDays2026 = [decimal]37
[decimal]$DaysInQ4 = [decimal]92
[decimal]$StubDaysNextYear = [decimal]328
[decimal]$DaysInYear = [decimal]365

# Outside-method conventions used only for diagnostic bridges.
[decimal]$SondeRate = [decimal]0.11
[decimal]$SondeGrowth = [decimal]0.03
[decimal]$SondeShares = [decimal]582.1
[decimal]$SondeTerminalReturnA = [decimal]0.12
[decimal]$TonRate = [decimal]0.16
[decimal]$TonShares = [decimal]575
[decimal]$DilikogluRate = [decimal]0.13

# Import the independently recomputed, refute-corrected model and suppress its
# report output. Its functions use decimal arithmetic and repeated discounting.
. (Join-Path $PSScriptRoot '04-refute-audit.ps1') | Out-Null

function N([decimal]$Value, [int]$Digits = 4) { return $Value.ToString("N$Digits") }

function Get-WeightedModelValue {
    param(
        [decimal]$Rate,
        [decimal]$Growth,
        [decimal]$ShareCount,
        [decimal]$TerminalReturnA,
        [hashtable]$Weights
    )

    [decimal]$SavedGrowth = $script:TerminalGrowth
    [decimal]$SavedShares = $script:Shares
    [decimal]$SavedTerminalReturnA = [decimal]$script:Outcomes[0].TerminalR
    try {
        $script:TerminalGrowth = $Growth
        $script:Shares = $ShareCount
        $script:Outcomes[0].TerminalR = $TerminalReturnA
        [decimal]$Weighted = [decimal]0
        $Values = @{}
        foreach ($Outcome in $script:Outcomes) {
            $Result = Get-IndependentValue -Outcome $Outcome -Rate $Rate -ExcessAssets $script:CorrectedExcessAssets -DebtShare $script:CorrectedDebtShare -InvestedCapital $script:CorrectedInvestedCapital
            $Values[$Outcome.Id] = [decimal]$Result.PerShare
            $Weighted += [decimal]$Weights[$Outcome.Id] * [decimal]$Result.PerShare
        }
        # D is the zero-recovery creditor-restructuring outcome.
        return [pscustomobject]@{ Weighted=$Weighted; Values=$Values }
    }
    finally {
        $script:TerminalGrowth = $SavedGrowth
        $script:Shares = $SavedShares
        $script:Outcomes[0].TerminalR = $SavedTerminalReturnA
    }
}

# ------------------------------ Validation --------------------------------
# Known decimal check: $100 one year from now at 10% is $90.9090909...
[decimal]$KnownPv = [decimal]100 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]90.90909090909090909090909091
[decimal]$KnownDifference = $KnownPv - $KnownExpected
if ($KnownDifference -lt [decimal]0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.000001) { throw 'Known decimal discount check failed.' }

$RunWeights = @{ A=[decimal]0.25; B=[decimal]0.40; C=[decimal]0.25; D=[decimal]0.10 }
$TonWeights = @{ A=[decimal]0.20; B=[decimal]0.35; C=[decimal]0.25; D=[decimal]0.20 }
$DilikogluWeights = @{ A=[decimal]0.15; B=[decimal]0.45; C=[decimal]0.30; D=[decimal]0.10 }
foreach ($WeightSet in @($RunWeights,$TonWeights,$DilikogluWeights)) {
    [decimal]$WeightTotal = [decimal]0
    foreach ($Key in $WeightSet.Keys) { $WeightTotal += [decimal]$WeightSet[$Key] }
    if ($WeightTotal -ne [decimal]1) { throw 'A bridge probability set does not sum to one.' }
}

# -------------------------- Consensus rebase ------------------------------
[decimal]$ConsensusQ42026Revenue = $ConsensusFy2026Revenue - $ActualNineMonth2026Revenue
[decimal]$ConsensusQ42026NetIncome = $ConsensusFy2026NetIncome - $ActualNineMonth2026NetIncome
[decimal]$ConsensusP1Revenue = ($ConsensusQ42026Revenue * $StubDays2026 / $DaysInQ4) + ($ConsensusFy2027Revenue * $StubDaysNextYear / $DaysInYear)
[decimal]$ConsensusP1NetIncome = ($ConsensusQ42026NetIncome * $StubDays2026 / $DaysInQ4) + ($ConsensusFy2027NetIncome * $StubDaysNextYear / $DaysInYear)
[decimal]$ConsensusP2Revenue = ($ConsensusFy2027Revenue * $StubDays2026 / $DaysInYear) + ($ConsensusFy2028Revenue * $StubDaysNextYear / $DaysInYear)
[decimal]$ConsensusP2NetIncome = ($ConsensusFy2027NetIncome * $StubDays2026 / $DaysInYear) + ($ConsensusFy2028NetIncome * $StubDaysNextYear / $DaysInYear)

$ModelRows = @{}
foreach ($Outcome in $Outcomes) { $ModelRows[$Outcome.Id] = $CorrectedResults[$Outcome.Id].Rows }

$ConsensusRows = @()
for ($PeriodIndex = 0; $PeriodIndex -lt 2; $PeriodIndex++) {
    [decimal]$WeightedRevenue = [decimal]0
    [decimal]$WeightedNetIncome = [decimal]0
    foreach ($Outcome in $Outcomes) {
        $WeightedRevenue += [decimal]$Outcome.Probability * [decimal]$ModelRows[$Outcome.Id][$PeriodIndex].Revenue
        $WeightedNetIncome += [decimal]$Outcome.Probability * [decimal]$ModelRows[$Outcome.Id][$PeriodIndex].NetIncome
    }
    # D contributes zero revenue and zero net income once restructuring starts.
    [decimal]$OutsideRevenue = if ($PeriodIndex -eq 0) { $ConsensusP1Revenue } else { $ConsensusP2Revenue }
    [decimal]$OutsideNetIncome = if ($PeriodIndex -eq 0) { $ConsensusP1NetIncome } else { $ConsensusP2NetIncome }
    [decimal]$BRevenue = [decimal]$ModelRows['B'][$PeriodIndex].Revenue
    [decimal]$BNetIncome = [decimal]$ModelRows['B'][$PeriodIndex].NetIncome
    [decimal]$BNetMargin = $BNetIncome / $BRevenue
    [decimal]$Gap = $OutsideNetIncome - $BNetIncome
    [decimal]$Scale = ($OutsideRevenue - $BRevenue) * $BNetMargin
    [decimal]$MarginBeforeUnknownBasis = $Gap - $Scale
    $ConsensusRows += [pscustomobject]@{
        Period=$PeriodIndex+1
        OutsideRevenue=$OutsideRevenue; OutsideNetIncome=$OutsideNetIncome; OutsideEps=$OutsideNetIncome/$CompareShares
        WeightedRevenue=$WeightedRevenue; WeightedNetIncome=$WeightedNetIncome; WeightedEps=$WeightedNetIncome/$CompareShares
        BRevenue=$BRevenue; BNetIncome=$BNetIncome; BEps=$BNetIncome/$CompareShares; BNetMargin=$BNetMargin
        Gap=$Gap; Scale=$Scale; MarginBeforeUnknownBasis=$MarginBeforeUnknownBasis
    }
}

# ----------------------- Outside-method bridges ---------------------------
$BaseBridge = Get-WeightedModelValue -Rate $CorrectedDiscountRate -Growth ([decimal]0.035) -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $RunWeights

$Sonde1 = Get-WeightedModelValue -Rate $SondeRate -Growth ([decimal]0.035) -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $RunWeights
$Sonde2 = Get-WeightedModelValue -Rate $SondeRate -Growth $SondeGrowth -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $RunWeights
$Sonde3 = Get-WeightedModelValue -Rate $SondeRate -Growth $SondeGrowth -ShareCount $SondeShares -TerminalReturnA ([decimal]0.15) -Weights $RunWeights
$Sonde4 = Get-WeightedModelValue -Rate $SondeRate -Growth $SondeGrowth -ShareCount $SondeShares -TerminalReturnA $SondeTerminalReturnA -Weights $RunWeights

$Ton1 = Get-WeightedModelValue -Rate $TonRate -Growth ([decimal]0.035) -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $RunWeights
$Ton2 = Get-WeightedModelValue -Rate $TonRate -Growth ([decimal]0.035) -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $TonWeights
$Ton3 = Get-WeightedModelValue -Rate $TonRate -Growth ([decimal]0.035) -ShareCount $TonShares -TerminalReturnA ([decimal]0.15) -Weights $TonWeights

$Dilikoglu1 = Get-WeightedModelValue -Rate $DilikogluRate -Growth ([decimal]0.035) -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $RunWeights
$Dilikoglu2 = Get-WeightedModelValue -Rate $DilikogluRate -Growth ([decimal]0.035) -ShareCount $CompareShares -TerminalReturnA ([decimal]0.15) -Weights $DilikogluWeights

# -------------------------------- Output ----------------------------------
Write-Output ("KNOWN_CHECK={0}" -f (N $KnownPv 12))
Write-Output ("CONSENSUS_STUBS: P1_REV={0}; P1_NI={1}; P1_EPS={2}; P2_REV={3}; P2_NI={4}; P2_EPS={5}" -f (N $ConsensusP1Revenue 4),(N $ConsensusP1NetIncome 4),(N ($ConsensusP1NetIncome/$CompareShares) 4),(N $ConsensusP2Revenue 4),(N $ConsensusP2NetIncome 4),(N ($ConsensusP2NetIncome/$CompareShares) 4))
foreach ($Row in $ConsensusRows) {
    Write-Output ("PERIOD {0}: weighted_rev={1}; weighted_NI={2}; weighted_EPS={3}; B_rev={4}; B_NI={5}; B_EPS={6}; gap={7}; scale={8}; margin_before_unknown_basis={9}" -f $Row.Period,(N $Row.WeightedRevenue 4),(N $Row.WeightedNetIncome 4),(N $Row.WeightedEps 4),(N $Row.BRevenue 4),(N $Row.BNetIncome 4),(N $Row.BEps 4),(N $Row.Gap 4),(N $Row.Scale 4),(N $Row.MarginBeforeUnknownBasis 4))
}
Write-Output ("BRIDGE_BASE={0}" -f (N $BaseBridge.Weighted 4))
Write-Output ("SONDE: rate11={0} effect={1}; g3={2} effect={3}; shares582.1={4} effect={5}; A_R12={6} effect={7}" -f (N $Sonde1.Weighted 4),(N ($Sonde1.Weighted-$BaseBridge.Weighted) 4),(N $Sonde2.Weighted 4),(N ($Sonde2.Weighted-$Sonde1.Weighted) 4),(N $Sonde3.Weighted 4),(N ($Sonde3.Weighted-$Sonde2.Weighted) 4),(N $Sonde4.Weighted 4),(N ($Sonde4.Weighted-$Sonde3.Weighted) 4))
Write-Output ("TON: rate16={0} effect={1}; weights20_35_25_20={2} effect={3}; shares575={4} effect={5}" -f (N $Ton1.Weighted 4),(N ($Ton1.Weighted-$BaseBridge.Weighted) 4),(N $Ton2.Weighted 4),(N ($Ton2.Weighted-$Ton1.Weighted) 4),(N $Ton3.Weighted 4),(N ($Ton3.Weighted-$Ton2.Weighted) 4))
Write-Output ("DILIKOGLU: rate13={0} effect={1}; weights15_45_30_10={2} effect={3}" -f (N $Dilikoglu1.Weighted 4),(N ($Dilikoglu1.Weighted-$BaseBridge.Weighted) 4),(N $Dilikoglu2.Weighted 4),(N ($Dilikoglu2.Weighted-$Dilikoglu1.Weighted) 4))
