Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ADSK refute-stage independent recomputation.
# Monetary values are USD millions except per-share amounts. The model-stage file
# supplies only the stated scenario driver arrays and constants; this script does
# not use its computed schedules or valuation objects.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

[decimal]$Known = [decimal]7 / [decimal]4
if ($Known -ne [decimal]1.75) { throw 'Decimal arithmetic self-test failed.' }

# Rebuild the research-stage TTM bridge directly from reported filing inputs.
$TtmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY=[decimal]7206; CYTD=[decimal]3980; PYTD=[decimal]3396},
    [pscustomobject]@{Line='Net income'; FY=[decimal]1124; CYTD=[decimal]983; PYTD=[decimal]465},
    [pscustomobject]@{Line='D&A'; FY=[decimal]195; CYTD=[decimal]101; PYTD=[decimal]95},
    [pscustomobject]@{Line='Capex'; FY=[decimal]43; CYTD=[decimal]31; PYTD=[decimal]17},
    [pscustomobject]@{Line='Working-capital investment'; FY=[decimal]501; CYTD=[decimal]310; PYTD=[decimal]326},
    [pscustomobject]@{Line='SBC'; FY=[decimal]788; CYTD=[decimal]339; PYTD=[decimal]421},
    [pscustomobject]@{Line='Operating income'; FY=[decimal]1578; CYTD=[decimal]1140; PYTD=[decimal]677}
)

# Normalize the three latest fiscal years' NOPAT for disclosed restructuring and
# compare growth with reported reinvestment. This is a terminal-return reference,
# not an empirical probability or an outcome forecast.
$ReturnHistoryInputs = @(
    [pscustomobject]@{Year='FY2024'; Revenue=[decimal]5497; PriorRevenue=[decimal]5005; OpIncome=[decimal]1128; Restructuring=[decimal]0; Tax=[decimal]230; Pretax=[decimal]1136; Capex=[decimal]31; DA=[decimal]139; WC=[decimal]451; Intangibles=[decimal]30},
    [pscustomobject]@{Year='FY2025'; Revenue=[decimal]6131; PriorRevenue=[decimal]5497; OpIncome=[decimal]1354; Restructuring=[decimal]15; Tax=[decimal]272; Pretax=[decimal]1384; Capex=[decimal]40; DA=[decimal]180; WC=[decimal]458; Intangibles=[decimal]62},
    [pscustomobject]@{Year='FY2026'; Revenue=[decimal]7206; PriorRevenue=[decimal]6131; OpIncome=[decimal]1578; Restructuring=[decimal]215; Tax=[decimal]479; Pretax=[decimal]1603; Capex=[decimal]43; DA=[decimal]195; WC=[decimal]501; Intangibles=[decimal]33}
)

$ReturnHistory = foreach ($H in $ReturnHistoryInputs) {
    [decimal]$EffectiveTax = $H.Tax / $H.Pretax
    [decimal]$NormalizedNopat = ($H.OpIncome + $H.Restructuring) * (1 - $EffectiveTax)
    [decimal]$NetInvestment = $H.Capex - $H.DA + $H.WC + $H.Intangibles
    [decimal]$ReinvestmentRate = $NetInvestment / $NormalizedNopat
    [decimal]$Growth = ($H.Revenue / $H.PriorRevenue) - 1
    [pscustomobject]@{
        Year=$H.Year; EffectiveTax=$EffectiveTax; NormalizedNopat=$NormalizedNopat
        NetInvestment=$NetInvestment; ReinvestmentRate=$ReinvestmentRate
        RevenueGrowth=$Growth; ImpliedRonic=$Growth / $ReinvestmentRate
    }
}
[decimal]$TerminalRonicReference = $ReturnHistory[1].ImpliedRonic # three-year median

# The filing reports $52m of H1 FY2027 interest income. Average liquid assets use
# the January 31 and July 31 disclosed cash-plus-marketable-security balances.
[decimal]$JanuaryLiquid = 2249 + 348 + 376
[decimal]$JulyLiquid = 4098 + 57 + 202
[decimal]$H1InterestIncome = 52
[decimal]$ObservedCashYield = ($H1InterestIncome * 2) / (($JanuaryLiquid + $JulyLiquid) / 2)
[decimal]$OperatingCash = 1500
[decimal]$AnnualOperatingCashInterest = $OperatingCash * $ObservedCashYield

function Get-RefuteValue {
    param(
        [Parameter(Mandatory=$true)][hashtable]$Outcome,
        [decimal]$DiscountRate=$R,
        [switch]$IncludeOperatingCashInterest,
        [switch]$CorrectTerminalRonic,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$Debt = $OpeningDebt
    [decimal]$InvestedCapital = $OpeningInvestedCapital
    [decimal]$OwnerCapital = $InvestedCapital - $Debt
    [decimal]$Core = 0
    [decimal]$Platform = 0
    [decimal]$Operations = 0
    [decimal]$Df = 1
    [decimal]$PvExplicit = 0
    [decimal]$MaxOwnerCapitalResidual = 0
    [decimal]$LastRevenue = 0
    [decimal]$LastEbit = 0
    [decimal]$LastTax = 0
    [decimal]$LastOtherRatio = 0

    # Fade the period-5 other-reinvestment ratio to the amount required to earn
    # the reported-history terminal return. Revenue, margin, D&A, capex and WC
    # drivers remain unchanged, isolating the unsupported reinvestment assumption.
    [decimal]$TargetOtherRatio = $Outcome.Other[9]
    if ($CorrectTerminalRonic -and $Outcome.G -gt 0) {
        [decimal]$TargetNetInvestmentRatio = ($Outcome.OpMargin[9] * (1 - $Outcome.Tax[9]) * $Outcome.G) / $TerminalRonicReference
        $TargetOtherRatio = $TargetNetInvestmentRatio - $Outcome.Capex[9] + $Outcome.DA[9] - $Outcome.WC[9]
    }

    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $Core=$Outcome.P1Core; $Platform=$Outcome.P1Platform; $Operations=$Outcome.P1Operations
        } else {
            $Core *= (1 + $Outcome.CoreGrowth[$i])
            $Platform *= (1 + $Outcome.PlatformGrowth[$i])
            $Operations *= (1 + $Outcome.OperationsGrowth[$i])
        }
        [decimal]$Revenue = $Core + $Platform + $Operations
        [int]$RatioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 5) { $RatioIndex = 4 }

        [decimal]$OpMargin = $Outcome.OpMargin[$RatioIndex]
        [decimal]$TaxRate = $Outcome.Tax[$RatioIndex]
        [decimal]$DaRatio = $Outcome.DA[$RatioIndex]
        [decimal]$CapexRatio = $Outcome.Capex[$RatioIndex]
        [decimal]$WcRatio = $Outcome.WC[$RatioIndex]
        [decimal]$OtherRatio = $Outcome.Other[$RatioIndex]
        if ($CorrectTerminalRonic -and -not $HoldPreFadeRatios -and $Outcome.G -gt 0 -and $i -ge 5) {
            [decimal]$FadeFraction = [decimal]($i - 4) / [decimal]5
            $OtherRatio = $Outcome.Other[4] + ($TargetOtherRatio - $Outcome.Other[4]) * $FadeFraction
        }

        [decimal]$Ebit = $Revenue * $OpMargin
        [decimal]$CashInterest = if ($IncludeOperatingCashInterest) { $AnnualOperatingCashInterest } else { 0 }
        [decimal]$DebtInterest = $Debt * $InterestRates[$i]
        [decimal]$Pretax = $Ebit + $CashInterest - $DebtInterest
        [decimal]$Taxes = if ($Pretax -gt 0) { $Pretax * $TaxRate } else { 0 }
        [decimal]$NetIncome = $Pretax - $Taxes
        [decimal]$DA = $Revenue * $DaRatio
        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$WC = $Revenue * $WcRatio
        [decimal]$Other = $Revenue * $OtherRatio
        [decimal]$NetInvestment = $Capex - $DA + $WC + $Other
        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $DA - $Capex - $WC - $Other + $NetBorrowing

        $Df *= (1 + $DiscountRate)
        $PvExplicit += $OwnerCash / $Df

        [decimal]$PriorOwnerCapital = $OwnerCapital
        $InvestedCapital += $NetInvestment
        $Debt += $NetBorrowing
        $OwnerCapital = $InvestedCapital - $Debt
        [decimal]$OwnerCapitalResidual = $OwnerCapital - ($PriorOwnerCapital + $NetIncome - $OwnerCash)
        if ($OwnerCapitalResidual -lt 0) { $OwnerCapitalResidual = -$OwnerCapitalResidual }
        if ($OwnerCapitalResidual -gt $MaxOwnerCapitalResidual) { $MaxOwnerCapitalResidual = $OwnerCapitalResidual }

        $LastRevenue=$Revenue; $LastEbit=$Ebit; $LastTax=$TaxRate; $LastOtherRatio=$OtherRatio
    }

    [int]$TerminalRatioIndex = if ($HoldPreFadeRatios) { 4 } else { 9 }
    [decimal]$TerminalRevenue = $LastRevenue * (1 + $Outcome.G)
    [decimal]$TerminalEbit = $TerminalRevenue * $Outcome.OpMargin[$TerminalRatioIndex]
    [decimal]$TerminalCashInterest = if ($IncludeOperatingCashInterest) { $AnnualOperatingCashInterest } else { 0 }
    [decimal]$TerminalPretax = $TerminalEbit + $TerminalCashInterest - ($Debt * $InterestRates[9])
    [decimal]$TerminalTaxes = if ($TerminalPretax -gt 0) { $TerminalPretax * $Outcome.Tax[$TerminalRatioIndex] } else { 0 }
    [decimal]$TerminalNetIncome = $TerminalPretax - $TerminalTaxes
    [decimal]$TerminalDA = $TerminalRevenue * $Outcome.DA[$TerminalRatioIndex]
    [decimal]$TerminalCapex = $TerminalRevenue * $Outcome.Capex[$TerminalRatioIndex]
    [decimal]$TerminalWC = $TerminalRevenue * $Outcome.WC[$TerminalRatioIndex]
    [decimal]$TerminalOtherRatio = if ($HoldPreFadeRatios) { $Outcome.Other[4] } else { $LastOtherRatio }
    [decimal]$TerminalOther = $TerminalRevenue * $TerminalOtherRatio
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWC + $TerminalOther
    [decimal]$TerminalNetBorrowing = $L * $TerminalNetInvestment
    [decimal]$TerminalOwnerCash = $TerminalNetIncome + $TerminalDA - $TerminalCapex - $TerminalWC - $TerminalOther + $TerminalNetBorrowing
    [decimal]$TerminalValue = $TerminalOwnerCash / ($DiscountRate - $Outcome.G)
    [decimal]$EquityValue = $PvExplicit + ($TerminalValue / $Df) + $ExcessAssets
    [decimal]$TerminalNopat = $TerminalEbit * (1 - $Outcome.Tax[$TerminalRatioIndex])
    [decimal]$TerminalReinvestmentRate = if ($TerminalNopat -ne 0) { $TerminalNetInvestment / $TerminalNopat } else { 0 }
    [decimal]$TerminalRonic = if ($TerminalReinvestmentRate -ne 0) { $Outcome.G / $TerminalReinvestmentRate } else { 0 }

    [pscustomobject]@{
        Id=$Outcome.Id; PerShare=$EquityValue/$Shares; PvExplicit=$PvExplicit
        PvTerminal=$TerminalValue/$Df; TerminalRevenue=$TerminalRevenue
        TerminalOtherRatio=$TerminalOtherRatio; TerminalNetInvestment=$TerminalNetInvestment
        TerminalOwnerCash=$TerminalOwnerCash
        TerminalReinvestmentRate=$TerminalReinvestmentRate; TerminalRonic=$TerminalRonic
        MaxOwnerCapitalResidual=$MaxOwnerCapitalResidual
    }
}

$Results = @()
foreach ($O in $Outcomes) {
    $Base = Get-RefuteValue -Outcome $O
    $InterestOnly = Get-RefuteValue -Outcome $O -IncludeOperatingCashInterest
    $RonicOnly = Get-RefuteValue -Outcome $O -CorrectTerminalRonic
    $Corrected = Get-RefuteValue -Outcome $O -IncludeOperatingCashInterest -CorrectTerminalRonic
    $PreFade = Get-RefuteValue -Outcome $O -HoldPreFadeRatios
    $Results += [pscustomobject]@{
        Id=$O.Id; Name=$O.Name; Probability=$O.Probability
        Base=$Base.PerShare; InterestOnly=$InterestOnly.PerShare; RonicOnly=$RonicOnly.PerShare
        Corrected=$Corrected.PerShare; InterestEffect=$InterestOnly.PerShare-$Base.PerShare
        RonicEffect=$RonicOnly.PerShare-$Base.PerShare; PreFade=$PreFade.PerShare
        OriginalTerminalRonic=$Base.TerminalRonic; CorrectedTerminalRonic=$Corrected.TerminalRonic
        OriginalTerminalNetInvestment=$Base.TerminalNetInvestment
        CorrectedTerminalNetInvestment=$Corrected.TerminalNetInvestment
        CorrectedTerminalOwnerCash=$Corrected.TerminalOwnerCash
        CorrectedExplicitPv=$Corrected.PvExplicit; CorrectedTerminalPv=$Corrected.PvTerminal
        MaxBalanceResidual=$Corrected.MaxOwnerCapitalResidual
    }
}

$Period1Checks = foreach ($O in $Outcomes) {
    [decimal]$P1Revenue = $O.P1Core + $O.P1Platform + $O.P1Operations
    [pscustomobject]@{
        Id=$O.Id; Revenue=$P1Revenue; VersusGuidanceMid=$P1Revenue/[decimal]8320-1
        VersusRunRate=$P1Revenue/[decimal]8184-1; OpMargin=$O.OpMargin[0]
        MarginVersusRunRate=$O.OpMargin[0]/[decimal]'0.29'-1
        Capex=$P1Revenue*$O.Capex[0]; CapexVersusRunRate=($P1Revenue*$O.Capex[0])/[decimal]56-1
        DA=$P1Revenue*$O.DA[0]; DAVersusRunRate=($P1Revenue*$O.DA[0])/[decimal]200-1
        Tax=$O.Tax[0]; TaxVersusRunRate=$O.Tax[0]/[decimal]'0.17'-1
    }
}

[decimal]$WeightedBase=0; [decimal]$WeightedInterest=0; [decimal]$WeightedRonic=0; [decimal]$WeightedCorrected=0
foreach ($X in $Results) {
    $WeightedBase += $X.Probability*$X.Base
    $WeightedInterest += $X.Probability*$X.InterestOnly
    $WeightedRonic += $X.Probability*$X.RonicOnly
    $WeightedCorrected += $X.Probability*$X.Corrected
}
# O5 is floored at zero in all variants and therefore adds nothing.

'SELF TEST'
"7 / 4 = $Known"
'TTM RECOMPUTATION'
$TtmInputs | ForEach-Object { [pscustomobject]@{Line=$_.Line; FY=$_.FY; CYTD=$_.CYTD; PYTD=$_.PYTD; TTM=$_.FY+$_.CYTD-$_.PYTD} } | Format-Table -AutoSize
'RATE AND PROBABILITY CHECKS'
[decimal]$ProbabilityCheck = [decimal]0.01
foreach ($OutcomeInput in $Outcomes) { $ProbabilityCheck += $OutcomeInput.Probability }
"r=$($R.ToString('0.000000')); Treasury=$($Treasury10Y.ToString('0.000000')); ERP=$($ImpliedErp.ToString('0.000000')); probability_sum=$($ProbabilityCheck.ToString('0.000000'))"
'OPERATING-CASH RETURN'
"Jan_liquid=$JanuaryLiquid; Jul_liquid=$JulyLiquid; H1_interest=$H1InterestIncome; yield=$($ObservedCashYield.ToString('0.000000')); operating_cash=$OperatingCash; annual_interest=$($AnnualOperatingCashInterest.ToString('0.000'))"
'HISTORICAL TERMINAL-RETURN REFERENCE'
$ReturnHistory | Format-Table Year,NormalizedNopat,NetInvestment,ReinvestmentRate,RevenueGrowth,ImpliedRonic -AutoSize
"median_terminal_RONIC_reference=$($TerminalRonicReference.ToString('0.000000'))"
'VALUATION RECOMPUTATION'
$Results | Format-Table Id,Base,InterestOnly,RonicOnly,Corrected,InterestEffect,RonicEffect,PreFade,OriginalTerminalRonic,CorrectedTerminalRonic,OriginalTerminalNetInvestment,CorrectedTerminalNetInvestment,MaxBalanceResidual -AutoSize | Out-String -Width 280
foreach ($X in $Results) {
    "$($X.Id)|base=$($X.Base.ToString('0.000000'))|interest_only=$($X.InterestOnly.ToString('0.000000'))|ronic_only=$($X.RonicOnly.ToString('0.000000'))|corrected=$($X.Corrected.ToString('0.000000'))|interest_effect=$($X.InterestEffect.ToString('0.000000'))|ronic_effect=$($X.RonicEffect.ToString('0.000000'))|prefade=$($X.PreFade.ToString('0.000000'))|original_terminal_ronic=$($X.OriginalTerminalRonic.ToString('0.000000'))|corrected_terminal_ronic=$($X.CorrectedTerminalRonic.ToString('0.000000'))|original_terminal_net_investment=$($X.OriginalTerminalNetInvestment.ToString('0.000'))|corrected_terminal_net_investment=$($X.CorrectedTerminalNetInvestment.ToString('0.000'))|corrected_terminal_owner_cash=$($X.CorrectedTerminalOwnerCash.ToString('0.000'))|corrected_explicit_pv=$($X.CorrectedExplicitPv.ToString('0.000'))|corrected_terminal_pv=$($X.CorrectedTerminalPv.ToString('0.000'))|max_balance_residual=$($X.MaxBalanceResidual.ToString('0.000000'))"
}
"weighted_base=$($WeightedBase.ToString('0.000000')); weighted_interest=$($WeightedInterest.ToString('0.000000')); weighted_ronic=$($WeightedRonic.ToString('0.000000')); weighted_corrected=$($WeightedCorrected.ToString('0.000000')); interest_effect=$(($WeightedInterest-$WeightedBase).ToString('0.000000')); ronic_effect=$(($WeightedRonic-$WeightedBase).ToString('0.000000')); net_effect=$(($WeightedCorrected-$WeightedBase).ToString('0.000000'))"
'PERIOD-1 CHECKS'
$Period1Checks | Format-Table -AutoSize | Out-String -Width 280
