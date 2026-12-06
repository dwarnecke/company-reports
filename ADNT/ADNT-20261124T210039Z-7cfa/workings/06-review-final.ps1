# ADNT stage-6 final review. USD millions except per-share values.
# Recomputes the Refute-corrected outcomes from their driver arrays, applies the
# Compare-stage amortization split, and validates the final table and JSON.

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Final table inputs to validate.
[decimal]$FinalProbabilityA = 0.60
[decimal]$FinalProbabilityB = 0.35
[decimal]$FinalProbabilityC = 0.05
[decimal]$PrintedValueA = 38.90
[decimal]$PrintedValueB = 0.00
[decimal]$PrintedValueC = 0.00
[decimal]$PrintedWeightedValue = 23.34
[decimal]$ProbabilityTolerance = 0.000000001
[decimal]$CalculationTolerance = 0.000001

# Applied-finding inputs.
[decimal]$OriginalFeeRatio = 0.0010
[decimal]$FiledRestructuringCash = 105
[decimal]$ReserveCashUtilization = 83
[decimal]$BaselineAcquisitionAffiliateCashReview = 17
[decimal]$OldAmortP1 = 45
[decimal]$OldAmortP2 = 40
[decimal]$OldAmortP3 = 35
[decimal]$OldAmortP4 = 30
[decimal]$FiledFY27Amort = 41
[decimal]$FiledFY28Amort = 34
[decimal]$FiledFY29Amort = 34
[decimal]$FiledFY30Amort = 33
[decimal]$FiledFY31Amort = 33

# Load only the recorded stage-4 driver set and constants. The review function
# below independently recomputes the schedules and does not call the stage-4
# valuation function.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Assert-ReviewClose {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected difference=$Difference"
    }
}

function Get-ReviewDriver {
    param($Outcome,[string]$Name,[int]$Index,[bool]$HoldRatios)
    [int]$UseIndex = $Index
    if ($HoldRatios -and $Name -in @(
        'MarginAmericas','MarginEmea','MarginAsia','CorporateRatio',
        'EquityIncomeRatio','DaAmericas','DaEmea','DaAsia','CapexAmericas',
        'CapexEmea','CapexAsia','NwcRatio'
    )) {
        [int]$PreFadeIndex = [int]$Outcome.PreFadePeriod - 1
        if ($Index -gt $PreFadeIndex) { $UseIndex = $PreFadeIndex }
    }
    return [decimal]$Outcome[$Name][$UseIndex]
}

function Get-ReviewDiscountFactor {
    param([decimal]$Rate,[int]$Period)
    [decimal]$Factor = 1
    for ($i = 1; $i -le $Period; $i++) {
        $Factor = $Factor / (1 + $Rate)
    }
    return $Factor
}

function Invoke-ReviewModel {
    param(
        $Outcome,
        [decimal]$Rate,
        [bool]$ExpenseSbc,
        [decimal]$FeeRatio,
        [bool]$NoNewBorrowing,
        [bool]$HoldRatios,
        [decimal[]]$AmortizationSchedule
    )

    [decimal]$Fy28AmericasReview = $Fy27Americas * (1 + [decimal]$Outcome.Fy28Growth.Americas)
    [decimal]$Fy28EmeaReview = $Fy27Emea * (1 + [decimal]$Outcome.Fy28Growth.Emea)
    [decimal]$Fy28AsiaReview = $Fy27Asia * (1 + [decimal]$Outcome.Fy28Growth.Asia)
    [decimal]$Fy28EliminationsReview = -0.005 * ($Fy28AmericasReview + $Fy28EmeaReview + $Fy28AsiaReview)
    [decimal]$AmericasReview = ($Fy27Americas * $Fy27Weight) + ($Fy28AmericasReview * $Fy28Weight)
    [decimal]$EmeaReview = ($Fy27Emea * $Fy27Weight) + ($Fy28EmeaReview * $Fy28Weight)
    [decimal]$AsiaReview = ($Fy27Asia * $Fy27Weight) + ($Fy28AsiaReview * $Fy28Weight)
    [decimal]$EliminationsReview = ($Fy27Eliminations * $Fy27Weight) + ($Fy28EliminationsReview * $Fy28Weight)

    [decimal]$PreviousNwcReview = $OpeningNwc
    [decimal]$GrossBorrowingReview = $OpeningGrossBorrowing
    [decimal]$CarryingBorrowingReview = $OpeningCarryingBorrowing
    [decimal]$NetPpeReview = $OpeningNetPpe
    [decimal]$IntangiblesReview = $OpeningIntangibles
    [decimal]$AffiliateInvestmentReview = $OpeningAffiliateInvestment
    [decimal]$DiscountFactorReview = 1
    [decimal]$PvForecastReview = 0
    [decimal]$MaximumBalanceError = 0
    $RowsReview = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $AmericasReview *= 1 + [decimal]$Outcome.GrowthAmericas[$i]
            $EmeaReview *= 1 + [decimal]$Outcome.GrowthEmea[$i]
            $AsiaReview *= 1 + [decimal]$Outcome.GrowthAsia[$i]
            $EliminationsReview = -0.005 * ($AmericasReview + $EmeaReview + $AsiaReview)
        }

        [decimal]$RevenueReview = $AmericasReview + $EmeaReview + $AsiaReview + $EliminationsReview
        [decimal]$SbcReview = $RevenueReview * $SbcRatio
        [decimal]$EbitdaExEquityReview =
            ($AmericasReview * (Get-ReviewDriver $Outcome 'MarginAmericas' $i $HoldRatios)) +
            ($EmeaReview * (Get-ReviewDriver $Outcome 'MarginEmea' $i $HoldRatios)) +
            ($AsiaReview * (Get-ReviewDriver $Outcome 'MarginAsia' $i $HoldRatios)) -
            ($RevenueReview * (Get-ReviewDriver $Outcome 'CorporateRatio' $i $HoldRatios))
        [decimal]$EquityIncomeReview = $RevenueReview * (Get-ReviewDriver $Outcome 'EquityIncomeRatio' $i $HoldRatios)
        [decimal]$DaReview =
            ($AmericasReview * (Get-ReviewDriver $Outcome 'DaAmericas' $i $HoldRatios)) +
            ($EmeaReview * (Get-ReviewDriver $Outcome 'DaEmea' $i $HoldRatios)) +
            ($AsiaReview * (Get-ReviewDriver $Outcome 'DaAsia' $i $HoldRatios))
        [decimal]$EbitExEquityReview = $EbitdaExEquityReview - $DaReview
        if ($ExpenseSbc) { $EbitExEquityReview -= $SbcReview }

        [decimal]$InterestReview = $GrossBorrowingReview * ($OpeningDebtRate + [decimal]$Outcome.InterestSpread[$i])
        [decimal]$FeesReview = $RevenueReview * $FeeRatio
        [decimal]$TaxableIncomeReview = $EbitExEquityReview - $InterestReview - $FeesReview
        [decimal]$TaxAtRateReview = 0
        if ($TaxableIncomeReview -gt 0) {
            $TaxAtRateReview = $TaxableIncomeReview * [decimal]$Outcome.TaxRate[$i]
        }
        [decimal]$TaxFloorReview = $RevenueReview * [decimal]$Outcome.TaxFloorRatio[$i]
        [decimal]$TaxReview = $TaxAtRateReview
        if ($TaxReview -lt $TaxFloorReview) { $TaxReview = $TaxFloorReview }
        [decimal]$NciIncomeReview = $RevenueReview * [decimal]$Outcome.NciIncomeRatio[$i]
        [decimal]$NiCommonReview = $TaxableIncomeReview + $EquityIncomeReview - $TaxReview - $NciIncomeReview

        [decimal]$CapexReview =
            ($AmericasReview * (Get-ReviewDriver $Outcome 'CapexAmericas' $i $HoldRatios)) +
            ($EmeaReview * (Get-ReviewDriver $Outcome 'CapexEmea' $i $HoldRatios)) +
            ($AsiaReview * (Get-ReviewDriver $Outcome 'CapexAsia' $i $HoldRatios))
        [decimal]$NwcReview = $RevenueReview * (Get-ReviewDriver $Outcome 'NwcRatio' $i $HoldRatios)
        [decimal]$WcInvestmentReview = $NwcReview - $PreviousNwcReview
        [decimal]$AffiliateRetentionReview = $EquityIncomeReview * [decimal]$Outcome.AffiliateRetention[$i]
        [decimal]$OtherReinvestmentReview = $AffiliateRetentionReview + [decimal]$Outcome.RestructuringCash[$i]
        [decimal]$NetInvestmentReview = $CapexReview - $DaReview + $WcInvestmentReview + $OtherReinvestmentReview
        [decimal]$NetBorrowingReview = $DebtShare * $NetInvestmentReview
        if ($NoNewBorrowing -and $NetBorrowingReview -gt 0) { $NetBorrowingReview = 0 }
        [decimal]$OwnerCashFlowReview = $NiCommonReview + $DaReview - $CapexReview - $WcInvestmentReview - $OtherReinvestmentReview + $NetBorrowingReview

        # Operating-balance-sheet roll-forward using the Compare-corrected
        # amortization split. Total D&A and valuation cash flows are unchanged.
        [decimal]$AmortizationReview = $AmortizationSchedule[$i]
        if ($AmortizationReview -gt $IntangiblesReview) { $AmortizationReview = $IntangiblesReview }
        [decimal]$DepreciationReview = $DaReview - $AmortizationReview
        $NetPpeReview += $CapexReview - $DepreciationReview
        $IntangiblesReview -= $AmortizationReview
        $AffiliateInvestmentReview += $AffiliateRetentionReview
        [decimal]$CurrentOpLiabilitiesReview = $RevenueReview * [decimal]$Outcome.CurrentOpLiabilityRatio[$i]
        [decimal]$OperatingCashReview = $RevenueReview * ($MinimumOperatingCash / $Revenue2026)
        [decimal]$OtherCurrentAssetsReview = $NwcReview + $CurrentOpLiabilitiesReview - $OperatingCashReview
        [decimal]$OperatingAssetsReview = $OperatingCashReview + $OtherCurrentAssetsReview + $NetPpeReview + $OpeningGoodwill + $IntangiblesReview + $AffiliateInvestmentReview + $OtherNoncurrentOperatingAssets
        [decimal]$OperatingLiabilitiesReview = $CurrentOpLiabilitiesReview + $OperatingNoncurrentLiabilities
        $GrossBorrowingReview += $NetBorrowingReview
        $CarryingBorrowingReview += $NetBorrowingReview
        [decimal]$DebtReview = $CarryingBorrowingReview + $PensionDebt
        [decimal]$CommonEquityReview = ($OperatingAssetsReview - $OperatingLiabilitiesReview) - $DebtReview - $NciCapital
        [decimal]$BalanceErrorReview = $OperatingAssetsReview - ($OperatingLiabilitiesReview + $DebtReview + $NciCapital + $CommonEquityReview)
        [decimal]$AbsoluteBalanceError = $BalanceErrorReview
        if ($AbsoluteBalanceError -lt 0) { $AbsoluteBalanceError = -$AbsoluteBalanceError }
        if ($AbsoluteBalanceError -gt $MaximumBalanceError) { $MaximumBalanceError = $AbsoluteBalanceError }

        $DiscountFactorReview = $DiscountFactorReview / (1 + $Rate)
        [decimal]$PvReview = $OwnerCashFlowReview * $DiscountFactorReview
        $PvForecastReview += $PvReview
        $RowsReview += [pscustomobject]@{
            Period=$i+1; Revenue=$RevenueReview; EbitExEquity=$EbitExEquityReview; EquityIncome=$EquityIncomeReview
            Sbc=$SbcReview; Interest=$InterestReview; Fees=$FeesReview; Tax=$TaxReview; NiCommon=$NiCommonReview
            Da=$DaReview; Capex=$CapexReview; WcInvestment=$WcInvestmentReview; OtherReinvestment=$OtherReinvestmentReview
            NetInvestment=$NetInvestmentReview; NetBorrowing=$NetBorrowingReview; OwnerCashFlow=$OwnerCashFlowReview
            DiscountFactor=$DiscountFactorReview; Pv=$PvReview; GrossBorrowing=$GrossBorrowingReview
            OperatingMargin=(($EbitExEquityReview + $EquityIncomeReview) / $RevenueReview)
            BalanceError=$BalanceErrorReview; NetPpe=$NetPpeReview; Intangibles=$IntangiblesReview
        }
        $PreviousNwcReview = $NwcReview
    }

    $LastReview = $RowsReview[-1]
    [decimal]$ReturnOnNewCapitalReview = $Rate
    [decimal]$P11RevenueReview = [decimal]$LastReview.Revenue * (1 + $TerminalGrowth)
    [decimal]$P11EbitExEquityReview = [decimal]$LastReview.EbitExEquity * (1 + $TerminalGrowth)
    [decimal]$P11EquityIncomeReview = [decimal]$LastReview.EquityIncome * (1 + $TerminalGrowth)
    [decimal]$P11NopatReview = ($P11EbitExEquityReview * (1 - [decimal]$Outcome.TaxRate[9])) + $P11EquityIncomeReview
    [decimal]$P11NetInvestmentReview = ($TerminalGrowth / $ReturnOnNewCapitalReview) * $P11NopatReview
    [decimal]$P11InterestReview = [decimal]$LastReview.GrossBorrowing * ($OpeningDebtRate + [decimal]$Outcome.InterestSpread[9])
    [decimal]$P11FeesReview = $P11RevenueReview * $FeeRatio
    [decimal]$P11TaxableIncomeReview = $P11EbitExEquityReview - $P11InterestReview - $P11FeesReview
    [decimal]$P11TaxAtRateReview = 0
    if ($P11TaxableIncomeReview -gt 0) {
        $P11TaxAtRateReview = $P11TaxableIncomeReview * [decimal]$Outcome.TaxRate[9]
    }
    [decimal]$P11TaxFloorReview = $P11RevenueReview * [decimal]$Outcome.TaxFloorRatio[9]
    [decimal]$P11TaxReview = $P11TaxAtRateReview
    if ($P11TaxReview -lt $P11TaxFloorReview) { $P11TaxReview = $P11TaxFloorReview }
    [decimal]$P11NciReview = $P11RevenueReview * [decimal]$Outcome.NciIncomeRatio[9]
    [decimal]$P11NiCommonReview = $P11TaxableIncomeReview + $P11EquityIncomeReview - $P11TaxReview - $P11NciReview
    [decimal]$P11NetBorrowingReview = $DebtShare * $P11NetInvestmentReview
    if ($NoNewBorrowing -and $P11NetBorrowingReview -gt 0) { $P11NetBorrowingReview = 0 }
    [decimal]$P11OwnerCashFlowReview = $P11NiCommonReview - $P11NetInvestmentReview + $P11NetBorrowingReview
    [decimal]$TerminalValueReview = $P11OwnerCashFlowReview / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminalReview = $TerminalValueReview * [decimal]$LastReview.DiscountFactor
    [decimal]$UnflooredEquityReview = $PvForecastReview + $PvTerminalReview + $ExcessCash
    [decimal]$UnflooredPerShareReview = $UnflooredEquityReview / $Shares
    [decimal]$PerShareReview = $UnflooredPerShareReview
    if ($PerShareReview -lt 0) { $PerShareReview = 0 }

    return [pscustomobject]@{
        Id=$Outcome.Id; Rows=$RowsReview; PvForecast=$PvForecastReview; P11Nopat=$P11NopatReview
        P11NetInvestment=$P11NetInvestmentReview; P11NiCommon=$P11NiCommonReview
        P11OwnerCashFlow=$P11OwnerCashFlowReview; TerminalValue=$TerminalValueReview
        PvTerminal=$PvTerminalReview; UnflooredPerShare=$UnflooredPerShareReview
        PerShare=$PerShareReview; MaximumBalanceError=$MaximumBalanceError
    }
}

# Decimal arithmetic check.
[decimal]$KnownReview = ([decimal]3 / [decimal]4) * [decimal]100
if ($KnownReview -ne 75) { throw 'Review decimal arithmetic check failed.' }

# Compare-stage calendar amortization correction. Period 5 reaches into an
# undisclosed fiscal year, so only periods 1-4 use the filed run-off.
[decimal]$CorrectedAmortP1 = ($FiledFY27Amort * $Fy27Weight) + ($FiledFY28Amort * $Fy28Weight)
[decimal]$CorrectedAmortP2 = ($FiledFY28Amort * $Fy27Weight) + ($FiledFY29Amort * $Fy28Weight)
[decimal]$CorrectedAmortP3 = ($FiledFY29Amort * $Fy27Weight) + ($FiledFY30Amort * $Fy28Weight)
[decimal]$CorrectedAmortP4 = ($FiledFY30Amort * $Fy27Weight) + ($FiledFY31Amort * $Fy28Weight)
[decimal[]]$CorrectedAmortization = @($CorrectedAmortP1,$CorrectedAmortP2,$CorrectedAmortP3,$CorrectedAmortP4,25,20,15,10,7,5)
[decimal[]]$OldAmortization = @($OldAmortP1,$OldAmortP2,$OldAmortP3,$OldAmortP4,25,20,15,10,7,5)

# Recompute the published model, R1, R2 and final values from the drivers.
$ReviewOriginalA = Invoke-ReviewModel $OutcomeA $BaseRate $false $OriginalFeeRatio $false $false $OldAmortization
$ReviewOriginalB = Invoke-ReviewModel $OutcomeB $BaseRate $false $OriginalFeeRatio $false $false $OldAmortization
$ReviewAfterR1A = Invoke-ReviewModel $OutcomeA $BaseRate $true $OriginalFeeRatio $false $false $OldAmortization
$ReviewAfterR1B = Invoke-ReviewModel $OutcomeB $BaseRate $true $OriginalFeeRatio $false $false $OldAmortization
$ReviewFinalA = Invoke-ReviewModel $OutcomeA $BaseRate $true 0 $false $false $CorrectedAmortization
$ReviewFinalB = Invoke-ReviewModel $OutcomeB $BaseRate $true 0 $false $false $CorrectedAmortization

[decimal]$RecoveryResidualReview = $RecoveryAssets - $RecoveryClaims
[decimal]$RecoveryPvReview = $RecoveryResidualReview * (Get-ReviewDiscountFactor $BaseRate $RecoveryPeriod)
[decimal]$ReviewCUnfloored = $RecoveryPvReview / $Shares
[decimal]$ReviewCValue = $ReviewCUnfloored
if ($ReviewCValue -lt 0) { $ReviewCValue = 0 }

[decimal]$ReviewOriginalWeighted = ($FinalProbabilityA * $ReviewOriginalA.PerShare) + ($FinalProbabilityB * $ReviewOriginalB.PerShare) + ($FinalProbabilityC * $ReviewCValue)
[decimal]$ReviewAfterR1Weighted = ($FinalProbabilityA * $ReviewAfterR1A.PerShare) + ($FinalProbabilityB * $ReviewAfterR1B.PerShare) + ($FinalProbabilityC * $ReviewCValue)
[decimal]$ReviewFinalWeighted = ($FinalProbabilityA * $ReviewFinalA.PerShare) + ($FinalProbabilityB * $ReviewFinalB.PerShare) + ($FinalProbabilityC * $ReviewCValue)

# Independently reproduce the reported value changes.
Assert-ReviewClose $ReviewOriginalA.PerShare 41.1725018098244 $CalculationTolerance 'Original A'
Assert-ReviewClose $ReviewOriginalB.UnflooredPerShare -12.0405524820023 $CalculationTolerance 'Original B unfloored'
Assert-ReviewClose $ReviewOriginalWeighted 24.7035010858946 $CalculationTolerance 'Original weighted value'
Assert-ReviewClose ($ReviewAfterR1Weighted - $ReviewOriginalWeighted) -2.6007 0.0001 'R1 weighted effect'
Assert-ReviewClose ($ReviewFinalWeighted - $ReviewAfterR1Weighted) 1.2391 0.0001 'R2 weighted effect'
Assert-ReviewClose $ReviewFinalA.PerShare $CorrectedA.PerShare $CalculationTolerance 'Final A versus Refute'
Assert-ReviewClose $ReviewFinalB.UnflooredPerShare $CorrectedB.UnflooredPerShare $CalculationTolerance 'Final B versus Refute'
Assert-ReviewClose $ReviewCUnfloored $CorrectedC.UnflooredPerShare $CalculationTolerance 'Final C versus Refute'

# R3 baseline check.
[decimal]$ReviewBaselineOtherReinvestment = $BaselineAcquisitionAffiliateCashReview + $FiledRestructuringCash
[decimal]$ReviewBaselineNetInvestment = $BaselineCapex - $BaselineDa + $BaselineBroadWcInvestment + $ReviewBaselineOtherReinvestment
[decimal]$ReviewBaselineNetBorrowing = $DebtShare * $ReviewBaselineNetInvestment
[decimal]$ReviewBaselineOwnerCashFlow = $BaselineNormalizedNiCommon + $BaselineDa - $BaselineCapex - $BaselineBroadWcInvestment - $ReviewBaselineOtherReinvestment + $ReviewBaselineNetBorrowing
Assert-ReviewClose $ReviewBaselineOtherReinvestment 122 $CalculationTolerance 'Corrected baseline other reinvestment'
Assert-ReviewClose $ReviewBaselineOwnerCashFlow 117.414249828728 $CalculationTolerance 'Corrected baseline owner cash flow'
if ($ReserveCashUtilization -eq $FiledRestructuringCash) { throw 'R3 source distinction disappeared.' }

# C1 diagnostic check and C4 balance/valuation-neutrality check.
[decimal]$OutsideFy27NetIncome = 136.47
[decimal]$OutsideFy27AdjustedEps = 2.71
[decimal]$ImpliedOutsideShares = $OutsideFy27NetIncome / $OutsideFy27AdjustedEps
[decimal]$RebasedOutsideNetIncome = $OutsideFy27AdjustedEps * $Shares
if ($ImpliedOutsideShares -gt 60) { throw 'C1 mixed-basis discrepancy no longer reproduces.' }
Assert-ReviewClose $ReviewFinalA.PerShare $CorrectedA.PerShare $CalculationTolerance 'C4 A value neutrality'
Assert-ReviewClose $ReviewFinalB.UnflooredPerShare $CorrectedB.UnflooredPerShare $CalculationTolerance 'C4 B value neutrality'
if ($ReviewFinalA.MaximumBalanceError -gt $CalculationTolerance -or $ReviewFinalB.MaximumBalanceError -gt $CalculationTolerance) {
    throw 'Compare-corrected operating balance sheet does not balance.'
}

# Sensitivities independently recomputed with the corrected amortization split.
$ReviewSensAminus = Invoke-ReviewModel $OutcomeA ($BaseRate - 0.01) $true 0 $false $false $CorrectedAmortization
$ReviewSensAplus = Invoke-ReviewModel $OutcomeA ($BaseRate + 0.01) $true 0 $false $false $CorrectedAmortization
$ReviewSensAnoBorrow = Invoke-ReviewModel $OutcomeA $BaseRate $true 0 $true $false $CorrectedAmortization
$ReviewSensAhold = Invoke-ReviewModel $OutcomeA $BaseRate $true 0 $false $true $CorrectedAmortization
$ReviewSensBminus = Invoke-ReviewModel $OutcomeB ($BaseRate - 0.01) $true 0 $false $false $CorrectedAmortization
$ReviewSensBplus = Invoke-ReviewModel $OutcomeB ($BaseRate + 0.01) $true 0 $false $false $CorrectedAmortization
$ReviewSensBnoBorrow = Invoke-ReviewModel $OutcomeB $BaseRate $true 0 $true $false $CorrectedAmortization
$ReviewSensBhold = Invoke-ReviewModel $OutcomeB $BaseRate $true 0 $false $true $CorrectedAmortization

Assert-ReviewClose $ReviewSensAminus.PerShare $SensitivityA.Minus100.PerShare $CalculationTolerance 'A minus-100 sensitivity'
Assert-ReviewClose $ReviewSensAplus.PerShare $SensitivityA.Plus100.PerShare $CalculationTolerance 'A plus-100 sensitivity'
Assert-ReviewClose $ReviewSensAnoBorrow.PerShare $SensitivityA.NoBorrow.PerShare $CalculationTolerance 'A no-borrow sensitivity'
Assert-ReviewClose $ReviewSensAhold.PerShare $SensitivityA.HoldRatios.PerShare $CalculationTolerance 'A held-ratios sensitivity'
Assert-ReviewClose $ReviewSensBminus.UnflooredPerShare $SensitivityB.Minus100.UnflooredPerShare $CalculationTolerance 'B minus-100 sensitivity'
Assert-ReviewClose $ReviewSensBplus.UnflooredPerShare $SensitivityB.Plus100.UnflooredPerShare $CalculationTolerance 'B plus-100 sensitivity'
Assert-ReviewClose $ReviewSensBnoBorrow.UnflooredPerShare $SensitivityB.NoBorrow.UnflooredPerShare $CalculationTolerance 'B no-borrow sensitivity'
Assert-ReviewClose $ReviewSensBhold.UnflooredPerShare $SensitivityB.HoldRatios.UnflooredPerShare $CalculationTolerance 'B held-ratios sensitivity'

# Final outcome-table invariants.
[decimal]$ProbabilityTotalReview = $FinalProbabilityA + $FinalProbabilityB + $FinalProbabilityC
Assert-ReviewClose $ProbabilityTotalReview 1 $ProbabilityTolerance 'Final probability total'
foreach ($Probability in @($FinalProbabilityA,$FinalProbabilityB,$FinalProbabilityC)) {
    [decimal]$StepUnits = $Probability / 0.05
    if ($StepUnits -ne [decimal][int]$StepUnits) { throw "Probability $Probability is not in a 0.05 step." }
}
[decimal]$WeightedFromPrintedTable = ($FinalProbabilityA * $PrintedValueA) + ($FinalProbabilityB * $PrintedValueB) + ($FinalProbabilityC * $PrintedValueC)
Assert-ReviewClose $WeightedFromPrintedTable $PrintedWeightedValue 0.000000001 'Printed weighted value'
Assert-ReviewClose ([decimal]::Round($ReviewFinalA.PerShare,2)) $PrintedValueA 0.000000001 'Printed A value'
Assert-ReviewClose ([decimal]::Round($ReviewFinalB.PerShare,2)) $PrintedValueB 0.000000001 'Printed B value'
Assert-ReviewClose ([decimal]::Round($ReviewCValue,2)) $PrintedValueC 0.000000001 'Printed C value'
Assert-ReviewClose ([decimal]::Round($ReviewFinalWeighted,2)) $PrintedWeightedValue 0.000000001 'Printed unrounded weighted value'

# Exact required JSON shape and values.
$FinalJson = @'
[
  {"name": "Program renewal", "probability": 0.6, "fair_value": 38.90},
  {"name": "Buyer squeeze", "probability": 0.35, "fair_value": 0.00},
  {"name": "Financial restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@
$ParsedJson = $FinalJson | ConvertFrom-Json
if ($ParsedJson.Count -ne 3) { throw 'Final JSON does not contain exactly three outcomes.' }
$ExpectedJsonNames = @('Program renewal','Buyer squeeze','Financial restructuring')
$ExpectedJsonProbabilities = @($FinalProbabilityA,$FinalProbabilityB,$FinalProbabilityC)
$ExpectedJsonValues = @($PrintedValueA,$PrintedValueB,$PrintedValueC)
for ($i = 0; $i -lt $ParsedJson.Count; $i++) {
    $Properties = @($ParsedJson[$i].PSObject.Properties.Name | Sort-Object)
    if (($Properties -join ',') -ne 'fair_value,name,probability') { throw "JSON object $i has the wrong fields." }
    if ([string]$ParsedJson[$i].name -ne $ExpectedJsonNames[$i]) { throw "JSON name $i does not match." }
    Assert-ReviewClose ([decimal]$ParsedJson[$i].probability) $ExpectedJsonProbabilities[$i] 0.000000001 "JSON probability $i"
    Assert-ReviewClose ([decimal]$ParsedJson[$i].fair_value) $ExpectedJsonValues[$i] 0.000000001 "JSON value $i"
}

Write-Output ("Known check={0:N2}; probability total={1:N10}; printed weighted={2:N2}; unrounded weighted={3:N6}" -f $KnownReview,$ProbabilityTotalReview,$WeightedFromPrintedTable,$ReviewFinalWeighted)
Write-Output ("A review={0:N6}; Refute={1:N6}; PV forecast={2:N2}; PV terminal={3:N2}; P11 NOPAT={4:N2}; terminal={5:N2}" -f $ReviewFinalA.PerShare,$CorrectedA.PerShare,$ReviewFinalA.PvForecast,$ReviewFinalA.PvTerminal,$ReviewFinalA.P11Nopat,$ReviewFinalA.TerminalValue)
Write-Output ("B review={0:N6} unfloored={1:N6}; Refute unfloored={2:N6}; PV forecast={3:N2}; PV terminal={4:N2}; terminal={5:N2}" -f $ReviewFinalB.PerShare,$ReviewFinalB.UnflooredPerShare,$CorrectedB.UnflooredPerShare,$ReviewFinalB.PvForecast,$ReviewFinalB.PvTerminal,$ReviewFinalB.TerminalValue)
Write-Output ("C review={0:N6} unfloored={1:N6}; Refute unfloored={2:N6}" -f $ReviewCValue,$ReviewCUnfloored,$CorrectedC.UnflooredPerShare)
Write-Output ("R1 weighted effect={0:N6}; R2 weighted effect={1:N6}; baseline owner CF={2:N6}" -f ($ReviewAfterR1Weighted-$ReviewOriginalWeighted),($ReviewFinalWeighted-$ReviewAfterR1Weighted),$ReviewBaselineOwnerCashFlow)
Write-Output ("C1 implied outside shares={0:N6}; rebased adjusted NI={1:N6}" -f $ImpliedOutsideShares,$RebasedOutsideNetIncome)
Write-Output ("Corrected amortization P1-P4={0:N6}, {1:N6}, {2:N6}, {3:N6}; maximum balance error A={4}; B={5}" -f $CorrectedAmortP1,$CorrectedAmortP2,$CorrectedAmortP3,$CorrectedAmortP4,$ReviewFinalA.MaximumBalanceError,$ReviewFinalB.MaximumBalanceError)
Write-Output ("Sensitivity A={0:N2}/{1:N2}/{2:N2}/{3:N2}; B unfloored={4:N2}/{5:N2}/{6:N2}/{7:N2}" -f $ReviewSensAminus.PerShare,$ReviewSensAplus.PerShare,$ReviewSensAnoBorrow.PerShare,$ReviewSensAhold.PerShare,$ReviewSensBminus.UnflooredPerShare,$ReviewSensBplus.UnflooredPerShare,$ReviewSensBnoBorrow.UnflooredPerShare,$ReviewSensBhold.UnflooredPerShare)
Write-Output 'Final JSON parsed and matched the final outcome table.'
