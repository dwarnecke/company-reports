$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META stage-5 consensus rebase and outside-method bridges.
# USD billions except shares (billions) and per-share values. Decimal arithmetic only.

# Consensus snapshot: Tenet Investing, consensus as of 2026-11-23.
[decimal]$ConsensusFy26Revenue = 256.8
[decimal]$ConsensusFy27Revenue = 313.0
[decimal]$ConsensusFy28Revenue = 373.0
[decimal]$ConsensusFy26NetIncome = 76.2
[decimal]$ConsensusFy27NetIncome = 92.4
[decimal]$ConsensusFy28NetIncome = 110.0

# Reported nine months through 2026-09-30 and date weights.
[decimal]$Reported9m26Revenue = 181.712
[decimal]$Reported9m26NetIncome = 52.481
[decimal]$Q4DaysRemaining = 37
[decimal]$Q4Days = 92
[decimal]$Fy27DaysInPeriod1 = 328
[decimal]$Fy27DaysInPeriod2 = 37
[decimal]$Fy28DaysInPeriod2 = 328
[decimal]$YearDays = 365

# Identifiable basis difference: model removes income on separately valued assets.
# Latest-quarter interest income run rate, after tax; no investment marks are forecast.
[decimal]$Q3InterestIncome = 0.934
[decimal]$P1TaxRate = 0.18
[decimal]$P2TaxRate = 0.21

# Outside valuation conventions to bridge one at a time.
[decimal]$QsiRate = 0.0961
[decimal]$QsiGrowth = 0.025
[decimal]$QsiShares = 2.633
[decimal]$MorningstarWacc = 0.089
[decimal]$MorningstarShares = 2.599
[decimal]$PierceWacc = 0.087
[int]$PierceHorizon = 5

# Reuse the independently checked Stage-4 scenario engine and corrected inputs.
. .\04-refute-recompute.ps1 | Out-Null

function Assert-CloseCompare {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label actual=$Actual expected=$Expected" }
}

# Known check required by policy: 100 discounted twice at 10%.
[decimal]$CheckDf = 1
$CheckDf /= 1.10
$CheckDf /= 1.10
[decimal]$CheckPv = 100 * $CheckDf
Assert-CloseCompare $CheckPv ([decimal]'82.64462809917355371900826446') ([decimal]'0.00000000000000000000000001') 'known PV'

function Get-WeightedModel {
    param([decimal]$Rate)
    [decimal]$WeightedValue = 0
    [decimal]$WeightedP1Revenue = 0
    [decimal]$WeightedP1NetIncome = 0
    [decimal]$WeightedP2Revenue = 0
    [decimal]$WeightedP2NetIncome = 0
    [decimal]$WeightedEquity = 0
    $ByCase = @{}
    foreach ($Case in $Cases) {
        $Valuation = Value-Case $Case $Rate $true
        $WeightedValue += $Case.P * $Valuation.PerShare
        $WeightedEquity += $Case.P * $Valuation.Equity
        $WeightedP1Revenue += $Case.P * $Valuation.Rows[0].Revenue
        $WeightedP1NetIncome += $Case.P * $Valuation.Rows[0].NICommon
        $WeightedP2Revenue += $Case.P * $Valuation.Rows[1].Revenue
        $WeightedP2NetIncome += $Case.P * $Valuation.Rows[1].NICommon
        $ByCase[$Case.Id] = $Valuation
    }
    # O6 has probability 0.01 and zero operating results/value.
    return [pscustomobject]@{
        Value=$WeightedValue; Equity=$WeightedEquity
        P1Revenue=$WeightedP1Revenue; P1NetIncome=$WeightedP1NetIncome
        P2Revenue=$WeightedP2Revenue; P2NetIncome=$WeightedP2NetIncome
        ByCase=$ByCase
    }
}

function Get-WeightedFiveYearTerminal {
    param([decimal]$Rate)
    [decimal]$WeightedValue = 0
    foreach ($Case in $Cases) {
        $Valuation = Value-Case $Case $Rate $true
        [decimal]$PvFirstFive = 0
        for ($Index=0; $Index -lt $PierceHorizon; $Index++) { $PvFirstFive += $Valuation.Rows[$Index].Pv }
        $Last = $Valuation.Rows[$PierceHorizon-1]
        [decimal]$NextRevenue = $Last.Revenue * (1 + $g)
        [decimal]$NextEbit = $NextRevenue * $Last.Margin
        [decimal]$NextNopat = $NextEbit * (1 - 0.21)
        [decimal]$TerminalReturn = $Case.R
        if (-not $Case.Moat) { $TerminalReturn = $Rate }
        [decimal]$NextNetInvestment = ($g / $TerminalReturn) * $NextNopat
        [decimal]$NextPretax = $NextEbit - ($Last.Debt * $Case.DebtRate)
        [decimal]$NextNetIncome = if ($NextPretax -gt 0) { $NextPretax * (1 - 0.21) } else { $NextPretax }
        [decimal]$NextBorrow = $L * $NextNetInvestment
        [decimal]$NextOwnerCashFlow = $NextNetIncome - $NextNetInvestment + $NextBorrow
        [decimal]$TerminalValue = $NextOwnerCashFlow / ($Rate - $g)
        [decimal]$Df = 1
        for ($Period=1; $Period -le $PierceHorizon; $Period++) { $Df /= (1 + $Rate) }
        [decimal]$Equity = $PvFirstFive + ($TerminalValue * $Df) + $CorrectExcessAssets
        [decimal]$PerShare = if ($Equity -gt 0) { $Equity / $Shares } else { 0 }
        $WeightedValue += $Case.P * $PerShare
    }
    return $WeightedValue
}

# Base model and most-likely outcome (O1).
$Base = Get-WeightedModel $r
$O1 = $Base.ByCase['O1']

# Calendar-date rebase: remaining 37/92 of Q4 2026 plus 328/365 of FY2027,
# then 37/365 of FY2027 plus 328/365 of FY2028.
[decimal]$ConsensusQ4Revenue = $ConsensusFy26Revenue - $Reported9m26Revenue
[decimal]$ConsensusQ4NetIncome = $ConsensusFy26NetIncome - $Reported9m26NetIncome
[decimal]$ConsensusP1Revenue = ($ConsensusQ4Revenue * $Q4DaysRemaining / $Q4Days) + ($ConsensusFy27Revenue * $Fy27DaysInPeriod1 / $YearDays)
[decimal]$ConsensusP1NetIncome = ($ConsensusQ4NetIncome * $Q4DaysRemaining / $Q4Days) + ($ConsensusFy27NetIncome * $Fy27DaysInPeriod1 / $YearDays)
[decimal]$ConsensusP2Revenue = ($ConsensusFy27Revenue * $Fy27DaysInPeriod2 / $YearDays) + ($ConsensusFy28Revenue * $Fy28DaysInPeriod2 / $YearDays)
[decimal]$ConsensusP2NetIncome = ($ConsensusFy27NetIncome * $Fy27DaysInPeriod2 / $YearDays) + ($ConsensusFy28NetIncome * $Fy28DaysInPeriod2 / $YearDays)

[decimal]$ConsensusP1EpsRebased = $ConsensusP1NetIncome / $Shares
[decimal]$ConsensusP2EpsRebased = $ConsensusP2NetIncome / $Shares
[decimal]$WeightedP1Eps = $Base.P1NetIncome / $Shares
[decimal]$WeightedP2Eps = $Base.P2NetIncome / $Shares
[decimal]$O1P1Eps = $O1.Rows[0].NICommon / $Shares
[decimal]$O1P2Eps = $O1.Rows[1].NICommon / $Shares

# Gap is consensus minus O1. Scale uses O1's period net margin. Basis is the
# identifiable after-tax interest income on assets separately valued by the DCF.
[decimal]$P1Gap = $ConsensusP1NetIncome - $O1.Rows[0].NICommon
[decimal]$P2Gap = $ConsensusP2NetIncome - $O1.Rows[1].NICommon
[decimal]$P1Basis = (4 * $Q3InterestIncome) * (1 - $P1TaxRate)
[decimal]$P2Basis = (4 * $Q3InterestIncome) * (1 - $P2TaxRate)
[decimal]$P1Scale = ($ConsensusP1Revenue - $O1.Rows[0].Revenue) * ($O1.Rows[0].NICommon / $O1.Rows[0].Revenue)
[decimal]$P2Scale = ($ConsensusP2Revenue - $O1.Rows[1].Revenue) * ($O1.Rows[1].NICommon / $O1.Rows[1].Revenue)
[decimal]$P1Margin = $P1Gap - $P1Basis - $P1Scale
[decimal]$P2Margin = $P2Gap - $P2Basis - $P2Scale
Assert-CloseCompare ($P1Basis+$P1Scale+$P1Margin) $P1Gap ([decimal]'0.00000000000000000000000001') 'P1 gap'
Assert-CloseCompare ($P2Basis+$P2Scale+$P2Margin) $P2Gap ([decimal]'0.00000000000000000000000001') 'P2 gap'

# Bridge rate conventions, including discounting the November 2027 forward proceeds
# at the changed rate. Restore every global input after each diagnostic.
[decimal]$BaseGrowth = $g
[decimal]$BaseShares = $Shares
[decimal]$BaseForwardPv = $ForwardPv
[decimal]$BaseExcessAssets = $CorrectExcessAssets

function Get-ValueAtOutsideRate {
    param([decimal]$OutsideRate)
    $script:ForwardPv = $ForwardProceeds / (1 + $OutsideRate)
    $script:CorrectExcessAssets = $BaseExcessAssets - $BaseForwardPv + $script:ForwardPv
    $Result = Get-WeightedModel $OutsideRate
    $script:ForwardPv = $BaseForwardPv
    $script:CorrectExcessAssets = $BaseExcessAssets
    return $Result.Value
}

[decimal]$QsiRateValue = Get-ValueAtOutsideRate $QsiRate
$script:g = $QsiGrowth
$QsiGrowthResult = Get-WeightedModel $r
[decimal]$QsiGrowthValue = $QsiGrowthResult.Value
$script:g = $BaseGrowth
[decimal]$QsiShareValue = $Base.Equity / $QsiShares
[decimal]$MorningstarRateValue = Get-ValueAtOutsideRate $MorningstarWacc
[decimal]$MorningstarShareValue = $Base.Equity / $MorningstarShares
[decimal]$PierceRateValue = Get-ValueAtOutsideRate $PierceWacc
[decimal]$PierceHorizonValue = Get-WeightedFiveYearTerminal $r

Assert-CloseCompare $Base.Value ([decimal]'427.9828') 0.01 'base weighted value'

Write-Output ('known_PV='+$CheckPv.ToString('0.000000000000'))
Write-Output ('base_weighted_value='+$Base.Value.ToString('0.0000'))
Write-Output ('P1 consensus/model-weighted/O1 revenue='+$ConsensusP1Revenue.ToString('0.000')+'/'+$Base.P1Revenue.ToString('0.000')+'/'+$O1.Rows[0].Revenue.ToString('0.000')+'; NI='+$ConsensusP1NetIncome.ToString('0.000')+'/'+$Base.P1NetIncome.ToString('0.000')+'/'+$O1.Rows[0].NICommon.ToString('0.000')+'; EPS='+$ConsensusP1EpsRebased.ToString('0.00')+'/'+$WeightedP1Eps.ToString('0.00')+'/'+$O1P1Eps.ToString('0.00'))
Write-Output ('P2 consensus/model-weighted/O1 revenue='+$ConsensusP2Revenue.ToString('0.000')+'/'+$Base.P2Revenue.ToString('0.000')+'/'+$O1.Rows[1].Revenue.ToString('0.000')+'; NI='+$ConsensusP2NetIncome.ToString('0.000')+'/'+$Base.P2NetIncome.ToString('0.000')+'/'+$O1.Rows[1].NICommon.ToString('0.000')+'; EPS='+$ConsensusP2EpsRebased.ToString('0.00')+'/'+$WeightedP2Eps.ToString('0.00')+'/'+$O1P2Eps.ToString('0.00'))
Write-Output ('P1 gap/basis/scale/margin='+$P1Gap.ToString('0.000')+'/'+$P1Basis.ToString('0.000')+'/'+$P1Scale.ToString('0.000')+'/'+$P1Margin.ToString('0.000'))
Write-Output ('P2 gap/basis/scale/margin='+$P2Gap.ToString('0.000')+'/'+$P2Basis.ToString('0.000')+'/'+$P2Scale.ToString('0.000')+'/'+$P2Margin.ToString('0.000'))
Write-Output ('QSILabs rate value/effect='+$QsiRateValue.ToString('0.00')+'/'+($QsiRateValue-$Base.Value).ToString('0.00'))
Write-Output ('QSILabs growth value/effect='+$QsiGrowthValue.ToString('0.00')+'/'+($QsiGrowthValue-$Base.Value).ToString('0.00'))
Write-Output ('QSILabs shares value/effect='+$QsiShareValue.ToString('0.00')+'/'+($QsiShareValue-$Base.Value).ToString('0.00'))
Write-Output ('Morningstar rate value/effect='+$MorningstarRateValue.ToString('0.00')+'/'+($MorningstarRateValue-$Base.Value).ToString('0.00'))
Write-Output ('Morningstar shares value/effect='+$MorningstarShareValue.ToString('0.00')+'/'+($MorningstarShareValue-$Base.Value).ToString('0.00'))
Write-Output ('Pierce rate value/effect='+$PierceRateValue.ToString('0.00')+'/'+($PierceRateValue-$Base.Value).ToString('0.00'))
Write-Output ('Pierce 5-year horizon value/effect='+$PierceHorizonValue.ToString('0.00')+'/'+($PierceHorizonValue-$Base.Value).ToString('0.00'))
