Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the corrected outcome engine and results without repeating its printed report.
. '.\04-refute-recompute.ps1' | Out-Null

# -------------------- Outside inputs: USD millions except EPS, rates, and shares --------------------
# QDD/S&P-style sell-side consensus, fiscal years ending January 31.
[decimal]$ConsensusFY27Revenue = 3689.000
[decimal]$ConsensusFY28Revenue = 4140.000
[decimal]$ConsensusFY29Revenue = 4648.000
[decimal]$ConsensusFY27AdjustedEPS = 9.23
[decimal]$ConsensusFY28AdjustedEPS = 10.24
[decimal]$ConsensusFY29AdjustedEPS = 11.48
[decimal]$ConsensusQ3FY27Revenue = 935.200
[decimal]$ActualQ1FY27AdjustedEPS = 2.24
[decimal]$ActualQ2FY27AdjustedEPS = 2.35
[decimal]$ConsensusQ3FY27AdjustedEPS = 2.34

# The model's only quantified basis differences versus adjusted consensus.
[decimal]$H1FY27OtherIncomePretax = 148.930
[decimal]$AnnualizedOtherIncomeAfterTax = ($H1FY27OtherIncomePretax * 2) * (1 - $TaxRate)
[decimal[]]$O2SBCRatios = @([decimal]0.135, [decimal]0.110, [decimal]0.080)

# Outside valuation conventions.
[decimal]$HenryFundRate = 0.0977
[decimal]$HenryFundTerminalGrowth = 0.0250
[decimal]$HenryFundShares = 163.700
[decimal]$HenryFundEquityBridgeAssets = 6937.000 # 1,357 cash + 5,140 investments + 440 goodwill
[decimal]$ChargedAlphaRate = 0.0900
[decimal]$ChargedAlphaTerminalGrowth = 0.0300

function Get-WeightedOperatingPeriod {
    param([int]$Period)
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($item in $Corrected) {
        $row = $item.Rows[$Period - 1]
        $revenue += $item.Probability * $row.Revenue
        $netIncome += $item.Probability * $row.NetIncome
    }
    return [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=($netIncome/$DilutedShares) }
}

function Get-OutsideConventionValue {
    param(
        [decimal]$Rate,
        [Nullable[decimal]]$UniformTerminalGrowth,
        [decimal]$Shares,
        [decimal]$Assets
    )
    [decimal]$savedShares = $DilutedShares
    [decimal]$savedAssets = $ExcessAssets
    $savedGrowth = @()
    foreach ($outcome in $Outcomes) { $savedGrowth += $outcome.TerminalGrowth }
    try {
        $script:DilutedShares = $Shares
        $script:ExcessAssets = $Assets
        if ($null -ne $UniformTerminalGrowth) {
            foreach ($outcome in $Outcomes) { $outcome.TerminalGrowth = [decimal]$UniformTerminalGrowth }
        }
        $set = Get-Set $true $true $Rate $false
        return Get-WeightedValue $set
    }
    finally {
        $script:DilutedShares = $savedShares
        $script:ExcessAssets = $savedAssets
        for ($i=0; $i -lt $Outcomes.Count; $i++) { $Outcomes[$i].TerminalGrowth = $savedGrowth[$i] }
    }
}

# -------------------- Rebase consensus to November 24 annual periods --------------------
[decimal]$ConsensusQ4FY27Revenue = $ConsensusFY27Revenue - $H1CommercialSubscription - $H1RDQSubscription - $H1CommercialServices - $H1RDQServices - $ConsensusQ3FY27Revenue
[decimal]$ConsensusP1Revenue = ($ConsensusQ4FY27Revenue * ($RemainingDaysInQ4/$DaysInQ4)) + ($ConsensusFY28Revenue * ($DaysOfFY28InPeriod1/$DaysInYear))
[decimal]$ConsensusP2Revenue = ($ConsensusFY28Revenue * ($RemainingDaysInQ4/$DaysInYear)) + ($ConsensusFY29Revenue * ($DaysOfFY28InPeriod1/$DaysInYear))

[decimal]$ConsensusQ4FY27AdjustedEPS = $ConsensusFY27AdjustedEPS - $ActualQ1FY27AdjustedEPS - $ActualQ2FY27AdjustedEPS - $ConsensusQ3FY27AdjustedEPS
[decimal]$ConsensusP1EPS = ($ConsensusQ4FY27AdjustedEPS * ($RemainingDaysInQ4/$DaysInQ4)) + ($ConsensusFY28AdjustedEPS * ($DaysOfFY28InPeriod1/$DaysInYear))
[decimal]$ConsensusP2EPS = ($ConsensusFY28AdjustedEPS * ($RemainingDaysInQ4/$DaysInYear)) + ($ConsensusFY29AdjustedEPS * ($DaysOfFY28InPeriod1/$DaysInYear))
[decimal]$ConsensusP1NetIncome = $ConsensusP1EPS * $DilutedShares
[decimal]$ConsensusP2NetIncome = $ConsensusP2EPS * $DilutedShares

$WeightedP1 = Get-WeightedOperatingPeriod 1
$WeightedP2 = Get-WeightedOperatingPeriod 2
$O2P1 = $Corrected | Where-Object ID -eq 'O2' | Select-Object -ExpandProperty Rows | Select-Object -First 1
$O2P2 = $Corrected | Where-Object ID -eq 'O2' | Select-Object -ExpandProperty Rows | Select-Object -Skip 1 -First 1

function Get-Gap {
    param([int]$Period, [decimal]$ConsensusRevenue, [decimal]$ConsensusNetIncome, $OutcomeRow)
    [decimal]$gap = $ConsensusNetIncome - $OutcomeRow.NetIncome
    [decimal]$sbcRatio = Get-Rate $O2SBCRatios $Period
    [decimal]$sbcAfterTax = ($OutcomeRow.Revenue * $sbcRatio) * (1 - $TaxRate)
    [decimal]$basis = $sbcAfterTax + $AnnualizedOtherIncomeAfterTax
    [decimal]$outcomeNetMargin = $OutcomeRow.NetIncome / $OutcomeRow.Revenue
    [decimal]$scale = ($ConsensusRevenue - $OutcomeRow.Revenue) * $outcomeNetMargin
    [decimal]$margin = $gap - $basis - $scale
    return [pscustomobject]@{ Gap=$gap; SBC=$sbcAfterTax; Interest=$AnnualizedOtherIncomeAfterTax; Basis=$basis; Scale=$scale; Margin=$margin }
}

$GapP1 = Get-Gap 1 $ConsensusP1Revenue $ConsensusP1NetIncome $O2P1
$GapP2 = Get-Gap 2 $ConsensusP2Revenue $ConsensusP2NetIncome $O2P2

# -------------------- One-convention-at-a-time bridges --------------------
[decimal]$BaseValue = Get-WeightedValue $Corrected
[decimal]$HenryRateValue = Get-OutsideConventionValue $HenryFundRate $null $DilutedShares $ExcessAssets
[decimal]$HenryGrowthValue = Get-OutsideConventionValue $HenryFundRate $HenryFundTerminalGrowth $DilutedShares $ExcessAssets
[decimal]$HenrySharesValue = Get-OutsideConventionValue $HenryFundRate $HenryFundTerminalGrowth $HenryFundShares $ExcessAssets
[decimal]$HenryAssetsValue = Get-OutsideConventionValue $HenryFundRate $HenryFundTerminalGrowth $HenryFundShares $HenryFundEquityBridgeAssets
[decimal]$ChargedRateValue = Get-OutsideConventionValue $ChargedAlphaRate $null $DilutedShares $ExcessAssets
[decimal]$ChargedGrowthValue = Get-OutsideConventionValue $ChargedAlphaRate $ChargedAlphaTerminalGrowth $DilutedShares $ExcessAssets

"Known decimal control from refute script: PV 100 at 10% = {0:N12}" -f $KnownPV
"Consensus inputs FY27/FY28/FY29 revenue={0:N3}/{1:N3}/{2:N3}; adjusted EPS={3:N2}/{4:N2}/{5:N2}" -f $ConsensusFY27Revenue,$ConsensusFY28Revenue,$ConsensusFY29Revenue,$ConsensusFY27AdjustedEPS,$ConsensusFY28AdjustedEPS,$ConsensusFY29AdjustedEPS
"Consensus rebase: Q4 FY27 revenue={0:N3}; Q4 FY27 adjusted EPS={1:N4}" -f $ConsensusQ4FY27Revenue,$ConsensusQ4FY27AdjustedEPS
"P1 consensus revenue={0:N3}; adjusted NI={1:N3}; adjusted EPS={2:N4}" -f $ConsensusP1Revenue,$ConsensusP1NetIncome,$ConsensusP1EPS
"P2 consensus revenue={0:N3}; adjusted NI={1:N3}; adjusted EPS={2:N4}" -f $ConsensusP2Revenue,$ConsensusP2NetIncome,$ConsensusP2EPS
"P1 weighted model revenue={0:N3}; NI={1:N3}; EPS={2:N4}; O2 revenue={3:N3}; NI={4:N3}; EPS={5:N4}" -f $WeightedP1.Revenue,$WeightedP1.NetIncome,$WeightedP1.EPS,$O2P1.Revenue,$O2P1.NetIncome,($O2P1.NetIncome/$DilutedShares)
"P2 weighted model revenue={0:N3}; NI={1:N3}; EPS={2:N4}; O2 revenue={3:N3}; NI={4:N3}; EPS={5:N4}" -f $WeightedP2.Revenue,$WeightedP2.NetIncome,$WeightedP2.EPS,$O2P2.Revenue,$O2P2.NetIncome,($O2P2.NetIncome/$DilutedShares)
"P1 gap={0:N3}; basis={1:N3} (SBC={2:N3}, interest={3:N3}); scale={4:N3}; margin/residual={5:N3}; check={6:N3}" -f $GapP1.Gap,$GapP1.Basis,$GapP1.SBC,$GapP1.Interest,$GapP1.Scale,$GapP1.Margin,($GapP1.Basis+$GapP1.Scale+$GapP1.Margin)
"P2 gap={0:N3}; basis={1:N3} (SBC={2:N3}, interest={3:N3}); scale={4:N3}; margin/residual={5:N3}; check={6:N3}" -f $GapP2.Gap,$GapP2.Basis,$GapP2.SBC,$GapP2.Interest,$GapP2.Scale,$GapP2.Margin,($GapP2.Basis+$GapP2.Scale+$GapP2.Margin)
"Henry bridge: base={0:N4}; rate={1:N4} effect={2:N4}; growth={3:N4} effect={4:N4}; shares={5:N4} effect={6:N4}; assets={7:N4} effect={8:N4}" -f $BaseValue,$HenryRateValue,($HenryRateValue-$BaseValue),$HenryGrowthValue,($HenryGrowthValue-$HenryRateValue),$HenrySharesValue,($HenrySharesValue-$HenryGrowthValue),$HenryAssetsValue,($HenryAssetsValue-$HenrySharesValue)
"Charged Alpha bridge: base={0:N4}; rate={1:N4} effect={2:N4}; growth={3:N4} effect={4:N4}" -f $BaseValue,$ChargedRateValue,($ChargedRateValue-$BaseValue),$ChargedGrowthValue,($ChargedGrowthValue-$ChargedRateValue)
