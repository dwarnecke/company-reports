Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# OPEN review-stage independent recomputation. USD millions except per share.
# Model and corrected-source inputs are stated here so later stages can rerun it.
[decimal]$RiskFreeRate = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $RiskFreeRate + $EquityRiskPremium
[decimal]$LongGrowth = 0.04
[decimal]$TaxRate = 0.25
[decimal]$NolUseLimit = 0.80
[decimal]$OpeningNol = 3000
[decimal]$RefinanceRate = 0.07
[decimal]$ReportedEquity = 592
[decimal]$ReportedCash = 910
[decimal]$MinimumCash = 300
[decimal]$NetFixedAndOther = 111
[decimal]$Q4RevenueFloor = 736 * 1.40
[decimal]$Q4Weight = 37 / 92
[decimal]$Fy27Weight = 328 / 365
[decimal]$CashUseToValuationDate = (77.5 + 36 + 4 + 4) * 55 / 92
[decimal]$ValuationDateCash = $ReportedCash - $CashUseToValuationDate
[decimal]$ExcessAssets = $ValuationDateCash - $MinimumCash

# R1: operating NWC excludes $4m of VIE interest payable; $2m is financing.
[decimal]$CorrectedOperatingNwc = 2568 + 14 + 30 + 98 - 71 - 2364 - 4
[decimal]$NonVieInterestPayable = 2

# R2: use note principal and cash coupon, not carrying value/effective interest.
[decimal]$ConvertiblePrincipal = 62 + 650
[decimal]$CorrectedFinancingDebt = $ConvertiblePrincipal + $NonVieInterestPayable
[decimal]$CorrectedEarlyCashRate = (62 * 0.07) / $CorrectedFinancingDebt
[decimal]$CorrectedDebtShare = $CorrectedFinancingDebt / ($CorrectedFinancingDebt + $ReportedEquity)

# R4: conversion shares cannot coexist with the forecast's debt refinancing.
[decimal]$PreRefuteShares = 1346.426719
[decimal]$ConvertAShares = 62 * 637.105 / 1000
[decimal]$ConvertBShares = 650 * 212.2466 / 1000
[decimal]$CorrectedShares = $PreRefuteShares - $ConvertAShares - $ConvertBShares

function DecimalArray([string]$Text) {
    [decimal[]]$Values = @()
    foreach ($Item in ($Text -split ',')) { $Values += [decimal]$Item.Trim() }
    return ,$Values
}

function MaximumDecimal([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function MinimumDecimal([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function AbsoluteDecimal([decimal]$A) { if ($A -lt 0) { return -$A }; return $A }

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Scaled platform'; Probability=[decimal]0.25; TerminalReturn=[decimal]0.14
        Fy27Revenue=[decimal]5200; PrincipalShare=[decimal]0.98; HomePrice=[decimal]0.375; ServiceFee=[decimal]0.012
        UnitGrowth=(DecimalArray '0,0.15,0.12,0.10,0.08,0.06,0.04,0.03,0.02,0.01')
        PriceGrowth=(DecimalArray '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        ServiceVolumeGrowth=(DecimalArray '0,0.25,0.20,0.15,0.12,0.09,0.07,0.05,0.03,0.01')
        ServiceFeeGrowth=(DecimalArray '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        Margin=(DecimalArray '-0.12,-0.05,0,0.03,0.05,0.06,0.065,0.07,0.07,0.07')
        SbcRatio=(DecimalArray '0.07,0.05,0.04,0.03,0.025,0.02,0.02,0.02,0.02,0.02')
        DaRatio=(DecimalArray '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        CapexRatio=(DecimalArray '0.012,0.012,0.011,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        NwcRatio=(DecimalArray '0.080,0.080,0.080,0.080,0.075,0.075,0.070,0.070,0.070,0.070')
        OtherRatio=(DecimalArray '0.005,0.005,0.004,0.003,0.002,0.002,0.001,0.001,0.001,0.001')
    },
    [pscustomobject]@{
        Id='O2'; Name='Cyclical merchant'; Probability=[decimal]0.45; TerminalReturn=$DiscountRate
        Fy27Revenue=[decimal]4600; PrincipalShare=[decimal]0.98; HomePrice=[decimal]0.375; ServiceFee=[decimal]0.012
        UnitGrowth=(DecimalArray '0,0.05,0.04,0.03,0.03,0.02,0.02,0.015,0.01,0.01')
        PriceGrowth=(DecimalArray '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        ServiceVolumeGrowth=(DecimalArray '0,0.08,0.06,0.05,0.04,0.03,0.02,0.015,0.01,0.01')
        ServiceFeeGrowth=(DecimalArray '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        Margin=(DecimalArray '-0.14,-0.08,-0.04,-0.01,0.005,0.010,0.0125,0.015,0.015,0.015')
        SbcRatio=(DecimalArray '0.07,0.05,0.04,0.03,0.025,0.025,0.02,0.02,0.02,0.02')
        DaRatio=(DecimalArray '0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009')
        CapexRatio=(DecimalArray '0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008')
        NwcRatio=(DecimalArray '0.090,0.090,0.090,0.090,0.090,0.085,0.085,0.085,0.085,0.085')
        OtherRatio=(DecimalArray '0.002,0.002,0.001,0.001,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Asset-light pivot'; Probability=[decimal]0.20; TerminalReturn=$DiscountRate
        Fy27Revenue=[decimal]3800; PrincipalShare=[decimal]0.96; HomePrice=[decimal]0.375; ServiceFee=[decimal]0.012
        UnitGrowth=(DecimalArray '0,-0.20,-0.20,-0.15,-0.10,-0.08,-0.05,-0.03,-0.01,0')
        PriceGrowth=(DecimalArray '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        ServiceVolumeGrowth=(DecimalArray '0,0.35,0.30,0.25,0.20,0.15,0.10,0.07,0.04,0.01')
        ServiceFeeGrowth=(DecimalArray '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        Margin=(DecimalArray '-0.16,-0.10,-0.05,-0.01,0.02,0.035,0.045,0.05,0.05,0.05')
        SbcRatio=(DecimalArray '0.09,0.08,0.06,0.05,0.04,0.03,0.025,0.02,0.02,0.02')
        DaRatio=(DecimalArray '0.012,0.012,0.012,0.011,0.011,0.010,0.010,0.010,0.010,0.010')
        CapexRatio=(DecimalArray '0.018,0.018,0.015,0.013,0.012,0.011,0.010,0.010,0.010,0.010')
        NwcRatio=(DecimalArray '0.070,0.060,0.050,0.040,0.035,0.030,0.025,0.025,0.025,0.025')
        OtherRatio=(DecimalArray '0.010,0.010,0.008,0.005,0.003,0.002,0.001,0.001,0.001,0.001')
    }
)

function RecomputeOutcome {
    param(
        [object]$Outcome,
        [decimal]$Rate = $DiscountRate,
        [decimal]$Shares = $CorrectedShares,
        [decimal]$OpeningDebt = $CorrectedFinancingDebt,
        [decimal]$OpeningNwc = $CorrectedOperatingNwc,
        [decimal]$DebtShare = $CorrectedDebtShare,
        [decimal]$EarlyRate = $CorrectedEarlyCashRate,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldRatios = $false,
        [bool]$CreditTerminalLossTax = $false
    )
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$NetFixed = $NetFixedAndOther
    [decimal]$Equity = $ValuationDateCash + $Nwc + $NetFixed - $Debt
    [decimal]$Nol = $OpeningNol
    [decimal]$PvFlows = 0
    [decimal]$DiscountDivisor = 1

    [decimal]$Revenue = $Q4RevenueFloor * $Q4Weight + $Outcome.Fy27Revenue * $Fy27Weight
    [decimal]$PrincipalRevenue = $Revenue * $Outcome.PrincipalShare
    [decimal]$ServiceRevenue = $Revenue - $PrincipalRevenue
    [decimal]$HomePrice = $Outcome.HomePrice
    [decimal]$ServiceFee = $Outcome.ServiceFee
    [decimal]$Units = $PrincipalRevenue / $HomePrice
    [decimal]$ServiceVolume = $ServiceRevenue / $ServiceFee
    $Schedule = @()

    for ($Period = 1; $Period -le 10; $Period++) {
        if ($Period -gt 1) {
            [int]$GrowthIndex = $Period - 1
            $Units *= 1 + $Outcome.UnitGrowth[$GrowthIndex]
            $HomePrice *= 1 + $Outcome.PriceGrowth[$GrowthIndex]
            $ServiceVolume *= 1 + $Outcome.ServiceVolumeGrowth[$GrowthIndex]
            $ServiceFee *= 1 + $Outcome.ServiceFeeGrowth[$GrowthIndex]
            $PrincipalRevenue = $Units * $HomePrice
            $ServiceRevenue = $ServiceVolume * $ServiceFee
            $Revenue = $PrincipalRevenue + $ServiceRevenue
        }
        [int]$RatioIndex = $Period - 1
        if ($HoldRatios -and $Period -ge 6) { $RatioIndex = 4 }
        [decimal]$OperatingIncome = $Revenue * $Outcome.Margin[$RatioIndex]
        [decimal]$InterestRate = if ($Period -le 3) { $EarlyRate } else { $RefinanceRate }
        [decimal]$Interest = $Debt * $InterestRate
        [decimal]$Pretax = $OperatingIncome - $Interest
        [decimal]$Tax = 0
        if ($Pretax -gt 0) {
            [decimal]$NolUse = MinimumDecimal $Nol ($Pretax * $NolUseLimit)
            $Nol -= $NolUse
            $Tax = ($Pretax - $NolUse) * $TaxRate
        } else {
            $Nol += -$Pretax
        }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$Da = $Revenue * $Outcome.DaRatio[$RatioIndex]
        [decimal]$Capex = $Revenue * $Outcome.CapexRatio[$RatioIndex]
        [decimal]$TargetNwc = $Revenue * $Outcome.NwcRatio[$RatioIndex]
        [decimal]$NwcInvestment = $TargetNwc - $Nwc
        [decimal]$OtherInvestment = $Revenue * $Outcome.OtherRatio[$Period - 1]
        [decimal]$NetInvestment = $Capex - $Da + $NwcInvestment + $OtherInvestment
        [decimal]$NetBorrowing = if ($AllowNewBorrowing) { $DebtShare * $NetInvestment } else { 0 }
        [decimal]$OwnerCashFlow = $NetIncome - $NetInvestment + $NetBorrowing

        $Debt += $NetBorrowing
        $Nwc = $TargetNwc
        $NetFixed += $Capex - $Da + $OtherInvestment
        $Equity += $NetIncome - $OwnerCashFlow
        [decimal]$Assets = $ValuationDateCash + $Nwc + $NetFixed
        [decimal]$Claims = $Debt + $Equity
        if ((AbsoluteDecimal ($Assets - $Claims)) -gt 0.000001) { throw "$($Outcome.Id) P$Period does not balance" }

        $DiscountDivisor *= 1 + $Rate
        [decimal]$PresentValue = $OwnerCashFlow / $DiscountDivisor
        $PvFlows += $PresentValue
        $Schedule += [pscustomobject]@{
            Period=$Period; Revenue=$Revenue; OperatingIncome=$OperatingIncome; NetIncome=$NetIncome;
            OwnerCashFlow=$OwnerCashFlow; Debt=$Debt; Nwc=$Nwc; PresentValue=$PresentValue
        }
    }

    $P10 = $Schedule[-1]
    [decimal]$Revenue11 = $P10.Revenue * (1 + $LongGrowth)
    [int]$TerminalRatioIndex = if ($HoldRatios) { 4 } else { 9 }
    [decimal]$Ebit11 = $Revenue11 * $Outcome.Margin[$TerminalRatioIndex]
    [decimal]$Pretax11 = $Ebit11 - $P10.Debt * $RefinanceRate
    [decimal]$Tax11 = if ($Pretax11 -gt 0 -or $CreditTerminalLossTax) { $Pretax11 * $TaxRate } else { 0 }
    [decimal]$NetIncome11 = $Pretax11 - $Tax11
    [decimal]$Nopat11 = $Ebit11 * (1 - $TaxRate)
    [decimal]$TerminalReturn = if ($Outcome.Id -eq 'O1') { $Outcome.TerminalReturn } else { $Rate }
    [decimal]$NetInvestment11 = ($LongGrowth / $TerminalReturn) * $Nopat11
    [decimal]$NetBorrowing11 = if ($AllowNewBorrowing) { $DebtShare * $NetInvestment11 } else { 0 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $NetBorrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $LongGrowth)
    [decimal]$PvTerminal = $TerminalValue / $DiscountDivisor
    [decimal]$UnflooredEquity = $PvFlows + $PvTerminal + $ExcessAssets
    [decimal]$UnflooredPerShare = $UnflooredEquity / $Shares
    [decimal]$PerShare = MaximumDecimal 0 $UnflooredPerShare
    return [pscustomobject]@{
        Id=$Outcome.Id; Schedule=$Schedule; PvFlows=$PvFlows; Nopat11=$Nopat11;
        NetInvestment11=$NetInvestment11; TerminalValue=$TerminalValue; PvTerminal=$PvTerminal;
        UnflooredEquity=$UnflooredEquity; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

# Independent check of repeated-multiplication discounting.
[decimal]$CheckDivisor = 1
for ($CheckPeriod = 1; $CheckPeriod -le 2; $CheckPeriod++) { $CheckDivisor *= 1.10 }
[decimal]$CheckDf = 1 / $CheckDivisor
[decimal]$ExpectedDf = 1 / 1.10 / 1.10
if ((AbsoluteDecimal ($CheckDf - $ExpectedDf)) -gt 0.0000000001) { throw 'Discount test failed' }

$FinalResults = @{}
[decimal]$WeightedExact = 0
foreach ($Outcome in $Outcomes) {
    $Result = RecomputeOutcome $Outcome
    $FinalResults[$Outcome.Id] = $Result
    $WeightedExact += $Outcome.Probability * $Result.PerShare
}
# O4 has a 10% probability and a zero floored recovery.
[decimal]$ProbabilitySum = ($Outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum + 0.10
if ((AbsoluteDecimal ($ProbabilitySum - 1)) -gt 0.000000001) { throw 'Probabilities do not sum to one' }

# Reproduce the sequential effects of R1, R2 and R4.
[decimal]$OriginalDebt = 704
[decimal]$OriginalNwc = 275
[decimal]$OriginalDebtShare = $OriginalDebt / ($OriginalDebt + $ReportedEquity)
[decimal]$OriginalEffectiveRate = (59 * 0.0948 + 639 * 0.0045) / (59 + 639)
[decimal]$AfterR1Debt = 700
[decimal]$AfterR1DebtShare = $AfterR1Debt / ($AfterR1Debt + $ReportedEquity)
[decimal]$WeightedOriginal = 0
[decimal]$WeightedR1 = 0
[decimal]$WeightedR2 = 0
foreach ($Outcome in $Outcomes) {
    $WeightedOriginal += $Outcome.Probability * (RecomputeOutcome $Outcome -Shares $PreRefuteShares -OpeningDebt $OriginalDebt -OpeningNwc $OriginalNwc -DebtShare $OriginalDebtShare -EarlyRate $OriginalEffectiveRate).PerShare
    $WeightedR1 += $Outcome.Probability * (RecomputeOutcome $Outcome -Shares $PreRefuteShares -OpeningDebt $AfterR1Debt -OpeningNwc $CorrectedOperatingNwc -DebtShare $AfterR1DebtShare -EarlyRate $OriginalEffectiveRate).PerShare
    $WeightedR2 += $Outcome.Probability * (RecomputeOutcome $Outcome -Shares $PreRefuteShares).PerShare
}

# Reproduce final sensitivities and R3's O2 held-ratio tax correction.
$Sensitivities = @{}
foreach ($Outcome in $Outcomes) {
    $Sensitivities[$Outcome.Id] = [pscustomobject]@{
        Minus=(RecomputeOutcome $Outcome -Rate ($DiscountRate - 0.01))
        Plus=(RecomputeOutcome $Outcome -Rate ($DiscountRate + 0.01))
        NoBorrow=(RecomputeOutcome $Outcome -AllowNewBorrowing $false)
        Held=(RecomputeOutcome $Outcome -HoldRatios $true)
    }
}
$O2 = $Outcomes | Where-Object Id -eq 'O2'
$R3Bad = RecomputeOutcome $O2 -Shares $PreRefuteShares -HoldRatios $true -CreditTerminalLossTax $true
$R3Good = RecomputeOutcome $O2 -Shares $PreRefuteShares -HoldRatios $true

# Validate exact prior-stage values before any review conclusion.
$PriorValues = @{ O1=[decimal]4.482547; O2=[decimal]0; O3=[decimal]0.056695 }
foreach ($Outcome in $Outcomes) {
    if ((AbsoluteDecimal ($FinalResults[$Outcome.Id].PerShare - $PriorValues[$Outcome.Id])) -gt 0.0000006) {
        throw "$($Outcome.Id) differs from the prior value"
    }
}

# Validate the exact JSON shape and cent-rounded reconciliation.
[decimal]$O1Cents = [decimal]::Round($FinalResults['O1'].PerShare, 2, [MidpointRounding]::AwayFromZero)
[decimal]$O2Cents = [decimal]::Round($FinalResults['O2'].PerShare, 2, [MidpointRounding]::AwayFromZero)
[decimal]$O3Cents = [decimal]::Round($FinalResults['O3'].PerShare, 2, [MidpointRounding]::AwayFromZero)
[decimal]$O4Cents = 0
[decimal]$WeightedFromPrinted = 0.25*$O1Cents + 0.45*$O2Cents + 0.20*$O3Cents + 0.10*$O4Cents
[decimal]$WeightedExactCents = [decimal]::Round($WeightedExact, 2, [MidpointRounding]::AwayFromZero)
[decimal]$WeightedPrintedCents = [decimal]::Round($WeightedFromPrinted, 2, [MidpointRounding]::AwayFromZero)
if ($WeightedExactCents -ne $WeightedPrintedCents) { throw 'Printed table does not reconcile to weighted value at cents' }

$JsonText = @"
[
  {"name":"Scaled platform","probability":0.25,"fair_value":$($O1Cents.ToString('0.00'))},
  {"name":"Cyclical merchant","probability":0.45,"fair_value":$($O2Cents.ToString('0.00'))},
  {"name":"Asset-light pivot","probability":0.20,"fair_value":$($O3Cents.ToString('0.00'))},
  {"name":"Capital restructuring","probability":0.10,"fair_value":$($O4Cents.ToString('0.00'))}
]
"@
$ParsedJson = $JsonText | ConvertFrom-Json
if ($ParsedJson.Count -ne 4) { throw 'JSON outcome count is wrong' }
foreach ($Row in $ParsedJson) {
    $Keys = @($Row.PSObject.Properties.Name | Sort-Object)
    if (($Keys -join ',') -ne 'fair_value,name,probability') { throw 'JSON keys are wrong' }
}

function Six([decimal]$Value) { return $Value.ToString('0.000000') }
Write-Output "DF check=$(Six $CheckDf); NWC=$(Six $CorrectedOperatingNwc); debt=$(Six $CorrectedFinancingDebt); shares=$(Six $CorrectedShares); L=$(Six $CorrectedDebtShare)"
foreach ($Outcome in $Outcomes) {
    $Result = $FinalResults[$Outcome.Id]
    Write-Output "$($Outcome.Id): value=$(Six $Result.PerShare); unfloored=$(Six $Result.UnflooredPerShare); PV flows=$(Six $Result.PvFlows); PV terminal=$(Six $Result.PvTerminal); TV=$(Six $Result.TerminalValue); P11 NOPAT=$(Six $Result.Nopat11); P11 investment=$(Six $Result.NetInvestment11)"
}
[decimal]$O4LiquidationAssets = $ValuationDateCash + 98 + 2568*0.80 + 164*0.50
[decimal]$O4LiquidationClaims = 3148 + 2568*0.05
[decimal]$O4Unfloored = ($O4LiquidationAssets - $O4LiquidationClaims) / $CorrectedShares
Write-Output "O4: assets=$(Six $O4LiquidationAssets); claims=$(Six $O4LiquidationClaims); unfloored=$(Six $O4Unfloored); value=0.000000"
Write-Output "Weighted original=$(Six $WeightedOriginal); R1=$(Six $WeightedR1) effect=$(Six ($WeightedR1-$WeightedOriginal)); R2=$(Six $WeightedR2) effect=$(Six ($WeightedR2-$WeightedR1)); R4=$(Six $WeightedExact) effect=$(Six ($WeightedExact-$WeightedR2))"
Write-Output "R3 held unfloored pre-fix=$(Six $R3Bad.UnflooredPerShare); post-fix=$(Six $R3Good.UnflooredPerShare)"
foreach ($Outcome in $Outcomes) {
    $S = $Sensitivities[$Outcome.Id]
    Write-Output "$($Outcome.Id) sensitivities: minus=$(Six $S.Minus.PerShare)[$(Six $S.Minus.UnflooredPerShare)]; plus=$(Six $S.Plus.PerShare)[$(Six $S.Plus.UnflooredPerShare)]; noBorrow=$(Six $S.NoBorrow.PerShare)[$(Six $S.NoBorrow.UnflooredPerShare)]; held=$(Six $S.Held.PerShare)[$(Six $S.Held.UnflooredPerShare)]"
}
Write-Output "Probability sum=$(Six $ProbabilitySum); weighted exact=$(Six $WeightedExact); weighted from printed=$(Six $WeightedFromPrinted); weighted cents=$($WeightedExactCents.ToString('0.00'))"
Write-Output $JsonText
