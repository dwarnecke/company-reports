[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions except per-share values.  This script deliberately reuses the
# model-stage drivers and formulas, then changes only the stated comparison
# conventions.  It does not feed consensus or outside fair values into the DCF.
$ModelOutput = . (Join-Path $PSScriptRoot '03-model-dcf.ps1') -SummaryOnly

# Refute-stage correction: remove the 13.922m if-converted note shares because
# the model retains/refinances the notes as debt and charges their interest.
[decimal]$DilutedShares = [decimal]'310.367'
[decimal]$DefaultProbability = [decimal]'0.10'

function Sqrt-Decimal([decimal]$Value) {
    if ($Value -lt 0) { throw 'Decimal square root requires a non-negative input.' }
    if ($Value -eq 0) { return [decimal]0 }
    [decimal]$Guess = $Value
    for ($Index = 0; $Index -lt 40; $Index++) {
        $Guess = ($Guess + ($Value / $Guess)) / [decimal]2
    }
    return $Guess
}

function Abs-Decimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

# Independent known checks before any report calculation.
[decimal]$KnownDiscount = [decimal]1 / ([decimal]1 + [decimal]'0.10')
[decimal]$KnownDiscountExpected = [decimal]'0.9090909090909090909090909091'
if ((Abs-Decimal ($KnownDiscount - $KnownDiscountExpected)) -gt [decimal]'0.00000000000000000001') {
    throw 'Known 10% one-period discount-factor check failed.'
}
[decimal]$KnownRoot = Sqrt-Decimal ([decimal]'1.21')
if ((Abs-Decimal ($KnownRoot - [decimal]'1.10')) -gt [decimal]'0.00000000000000000001') {
    throw 'Known decimal square-root check failed.'
}

function Get-ScenarioResults([decimal]$Rate) {
    $ScenarioResults = @()
    foreach ($Scenario in $Scenarios) {
        $ScenarioResults += Invoke-Valuation -Scenario $Scenario -Rate $Rate -CollectSchedule $true
    }
    return $ScenarioResults
}

# Compare-stage correction.  Bloom earned $22.129m of interest in Q3 2026.
# The model removes all interest income, although policy adds only cash above
# the $450m operating minimum to value.  Allocate the current yield pro rata;
# retain the income earned on operating cash and continue to exclude income on
# excess cash.  This is a judgment because Bloom does not identify which cash
# accounts generated the interest.
[decimal]$Q3InterestIncome = [decimal]'22.129'
[decimal]$CurrentCashYield = ($Q3InterestIncome * [decimal]4) / $UnrestrictedCash
[decimal]$OperatingCashInterest = $MinimumOperatingCash * $CurrentCashYield
[decimal]$ExcessCashInterest = $ExcessAssets * $CurrentCashYield

function Add-OperatingCashIncome($Result, [decimal]$Rate) {
    [decimal]$FederalNOL = $OpeningFederalNOL
    [decimal]$StateNOL = $OpeningStateNOL
    [decimal]$DiscountFactor = 1
    [decimal]$PVForecast = 0
    $CorrectedRows = @()

    foreach ($Row in $Result.Rows) {
        [decimal]$PretaxIncome = [decimal]$Row.OperatingIncome - [decimal]$Row.Interest + $OperatingCashInterest
        [decimal]$Tax = 0
        if ($PretaxIncome -gt 0) {
            [decimal]$FederalNOLUsed = MinD $FederalNOL $PretaxIncome
            [decimal]$StateNOLUsed = MinD $StateNOL $PretaxIncome
            $FederalNOL -= $FederalNOLUsed
            $StateNOL -= $StateNOLUsed
            $Tax = (($PretaxIncome - $FederalNOLUsed) * $FederalTaxRate) +
                (($PretaxIncome - $StateNOLUsed) * $StateTaxRate) +
                ($PretaxIncome * $ForeignMinimumTaxRate)
        }
        [decimal]$NetIncomeCommon = $PretaxIncome - $Tax
        if ($NetIncomeCommon -gt 0) { $NetIncomeCommon *= ([decimal]1 - $NCIShareOfPositiveIncome) }
        [decimal]$DeltaNetIncome = $NetIncomeCommon - [decimal]$Row.NetIncomeCommon
        [decimal]$OwnerCashFlow = [decimal]$Row.OwnerCashFlow + $DeltaNetIncome
        $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
        $PVForecast += $OwnerCashFlow * $DiscountFactor
        $CorrectedRows += [pscustomobject]@{
            Period=$Row.Period; Revenue=[decimal]$Row.Revenue
            PretaxIncome=$PretaxIncome; Tax=$Tax
            NetIncomeCommon=$NetIncomeCommon; OwnerCashFlow=$OwnerCashFlow
        }
    }

    [decimal]$TerminalDeltaNetIncome = $OperatingCashInterest *
        ([decimal]1 - $NormalizedTaxRate) * ([decimal]1 - $NCIShareOfPositiveIncome)
    # The policy minimum is a fixed $450m, so its interest stream does not grow
    # at g.  Add a level perpetuity to the model's existing growing terminal
    # value rather than capitalizing it at (r-g).
    [decimal]$Period11OwnerCashFlow = [decimal]$Result.Period11OwnerCashFlow + $TerminalDeltaNetIncome
    [decimal]$TerminalValue = [decimal]$Result.TerminalValue + ($TerminalDeltaNetIncome / $Rate)
    [decimal]$PVTerminal = $TerminalValue * $DiscountFactor
    [decimal]$EquityValue = $PVForecast + $PVTerminal + $ExcessAssets
    if ($EquityValue -lt 0) { $EquityValue = 0 }

    return [pscustomobject]@{
        Scenario=$Result.Scenario; SourceResult=$Result; Rows=$CorrectedRows
        PVForecast=$PVForecast; PVTerminal=$PVTerminal
        EquityValue=$EquityValue; PerShare=($EquityValue / $DilutedShares)
    }
}

function Get-CorrectedResults($ScenarioResults, [decimal]$Rate) {
    $Corrected = @()
    foreach ($Result in $ScenarioResults) { $Corrected += Add-OperatingCashIncome $Result $Rate }
    return $Corrected
}

function Get-WeightedPerShare($CorrectedResults) {
    [decimal]$Weighted = 0
    foreach ($Result in $CorrectedResults) {
        $Weighted += [decimal]$Result.Scenario.Probability * [decimal]$Result.PerShare
    }
    return $Weighted
}

function Get-MidyearWeightedPerShare($CorrectedResults, [decimal]$Rate) {
    [decimal]$HalfYearFactor = Sqrt-Decimal ([decimal]1 + $Rate)
    [decimal]$Weighted = 0
    foreach ($Result in $CorrectedResults) {
        # Annual operating cash flows move from year-end to mid-year.  The
        # terminal value remains at the end of period 10, matching Sonde.
        [decimal]$Equity = ([decimal]$Result.PVForecast * $HalfYearFactor) +
            [decimal]$Result.PVTerminal + $ExcessAssets
        if ($Equity -lt 0) { $Equity = 0 }
        $Weighted += [decimal]$Result.Scenario.Probability * ($Equity / $DilutedShares)
    }
    return $Weighted
}

function Get-UnleveredBridge($ScenarioResults, [decimal]$Rate, [bool]$Midyear = $true) {
    [decimal]$HalfYearFactor = 1
    if ($Midyear) { $HalfYearFactor = Sqrt-Decimal ([decimal]1 + $Rate) }
    [decimal]$WeightedEnterpriseValue = 0
    [decimal]$WeightedEquityValue = 0

    foreach ($Result in $ScenarioResults) {
        [decimal]$DiscountFactor = 1
        [decimal]$PVForecast = 0
        foreach ($Row in $Result.Rows) {
            # Convert owner cash flow to consolidated FCFF without changing the
            # operating schedule: remove net borrowing, add after-tax interest,
            # and add back the small NCI allocation.  The row's cash-tax rate is
            # used so the NOL schedule remains the model's schedule.
            [decimal]$Pretax = [decimal]$Row.OperatingIncome - [decimal]$Row.Interest
            [decimal]$EffectiveCashTaxRate = 0
            if ($Pretax -gt 0) { $EffectiveCashTaxRate = [decimal]$Row.Tax / $Pretax }
            [decimal]$NCIAddback = 0
            if ([decimal]$Row.NetIncomeCommon -gt 0) {
                $NCIAddback = ([decimal]$Row.NetIncomeCommon / ([decimal]1 - $NCIShareOfPositiveIncome)) - [decimal]$Row.NetIncomeCommon
            }
            [decimal]$FCFF = [decimal]$Row.OwnerCashFlow - [decimal]$Row.NetBorrowing +
                ([decimal]$Row.Interest * ([decimal]1 - $EffectiveCashTaxRate)) + $NCIAddback

            # Repeated multiplication/division only; no [math]::Pow.
            $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
            $PVForecast += $FCFF * $DiscountFactor * $HalfYearFactor
        }

        [decimal]$Period11FCFF = [decimal]$Result.Period11NOPAT - [decimal]$Result.Period11NetInvestment
        [decimal]$TerminalValue = $Period11FCFF / ($Rate - $LongTermGrowth)
        [decimal]$PVTerminal = $TerminalValue * $DiscountFactor
        [decimal]$EnterpriseValue = $PVForecast + $PVTerminal
        [decimal]$EquityValue = $EnterpriseValue + $ExcessAssets - $OpeningDebt - $OpeningNCI
        if ($EquityValue -lt 0) { $EquityValue = 0 }

        $WeightedEnterpriseValue += [decimal]$Result.Scenario.Probability * $EnterpriseValue
        $WeightedEquityValue += [decimal]$Result.Scenario.Probability * $EquityValue
    }

    return [pscustomobject]@{
        WeightedEnterpriseValue = $WeightedEnterpriseValue
        WeightedEquityValue = $WeightedEquityValue
        PerShare = $WeightedEquityValue / $DilutedShares
    }
}

$BaseSourceResults = Get-ScenarioResults -Rate $DiscountRate
$CorrectedBaseResults = Get-CorrectedResults -ScenarioResults $BaseSourceResults -Rate $DiscountRate
$PreCorrectionWeightedValue = 0
foreach ($Result in $BaseSourceResults) {
    $PreCorrectionWeightedValue += [decimal]$Result.Scenario.Probability * ([decimal]$Result.FlooredEquityValue / $DilutedShares)
}
$BaseWeightedValue = Get-WeightedPerShare $CorrectedBaseResults

[decimal]$OutsideRate = [decimal]'0.10'
$RateSourceResults = Get-ScenarioResults -Rate $OutsideRate
$RateResults = Get-CorrectedResults -ScenarioResults $RateSourceResults -Rate $OutsideRate
$RateStep = Get-WeightedPerShare $RateResults
$MidyearStep = Get-MidyearWeightedPerShare -CorrectedResults $RateResults -Rate $OutsideRate
$UnleveredStep = Get-UnleveredBridge -ScenarioResults $RateSourceResults -Rate $OutsideRate
$MorningstarNoMoatSourceResults = @()
foreach ($Scenario in $Scenarios) {
    $NoMoatScenario = $Scenario.PSObject.Copy()
    $NoMoatScenario.HasTerminalMoat = $false
    $NoMoatScenario.ReturnOnNewCapital = $DiscountRate
    $MorningstarNoMoatSourceResults += Invoke-Valuation -Scenario $NoMoatScenario -Rate $DiscountRate -CollectSchedule $true
}
$MorningstarNoMoatCorrectedResults = Get-CorrectedResults -ScenarioResults $MorningstarNoMoatSourceResults -Rate $DiscountRate
$MorningstarNoMoatStep = Get-WeightedPerShare $MorningstarNoMoatCorrectedResults
$MorningstarFCFFStep = Get-UnleveredBridge -ScenarioResults $MorningstarNoMoatSourceResults -Rate $DiscountRate -Midyear $false

# Sonde's disclosed below-conversion balance-sheet convention: cash, option
# proceeds and JV stakes of 2,577; less 2,500 of notes and 218 of financing
# obligations, other debt and NCI.  The values are rounded as published.
[decimal]$SondeNetBalanceSheet = [decimal]'2577' - [decimal]'2500' - [decimal]'218'
[decimal]$ModelUnleveredNetBalanceSheet = $ExcessAssets - $OpeningDebt - $OpeningNCI
[decimal]$GoingConcernProbability = [decimal]1 - $DefaultProbability
[decimal]$SondeBalanceSheetWeightedEquity = $UnleveredStep.WeightedEquityValue +
    ($GoingConcernProbability * ($SondeNetBalanceSheet - $ModelUnleveredNetBalanceSheet))
[decimal]$SondeBalanceSheetStep = $SondeBalanceSheetWeightedEquity / $DilutedShares
[decimal]$SondeBaseShares = [decimal]'301.73'
[decimal]$SondeShareStep = $SondeBalanceSheetWeightedEquity / $SondeBaseShares

# Consensus: S&P Global Market Intelligence aggregate carried by Simply Wall St
# as of 2026-11-23.  FY2026 revenue is shown at 4.5bn there and 4.53bn by the
# same provider through StockAnalysis; 4.530bn is used.  Earnings are GAAP.
[decimal]$FY2026ConsensusRevenue = [decimal]'4530'
[decimal]$FY2027ConsensusRevenue = [decimal]'7187'
[decimal]$FY2028ConsensusRevenue = [decimal]'10595'
[decimal]$FY2026ConsensusNetIncome = [decimal]'830.68'
[decimal]$FY2027ConsensusNetIncome = [decimal]'1498'
[decimal]$FY2028ConsensusNetIncome = [decimal]'2197'
[decimal]$NineMonthActualRevenue = [decimal]'3052.256'
[decimal]$NineMonthActualNetIncome = [decimal]'517.214'
[decimal]$Q4RemainingFraction = [decimal]37 / [decimal]92
[decimal]$FY2027P1Fraction = [decimal]328 / [decimal]365
[decimal]$FY2027P2Fraction = [decimal]37 / [decimal]365
[decimal]$FY2028P2Fraction = [decimal]329 / [decimal]366

[decimal]$ConsensusP1Revenue = (($FY2026ConsensusRevenue - $NineMonthActualRevenue) * $Q4RemainingFraction) +
    ($FY2027ConsensusRevenue * $FY2027P1Fraction)
[decimal]$ConsensusP2Revenue = ($FY2027ConsensusRevenue * $FY2027P2Fraction) +
    ($FY2028ConsensusRevenue * $FY2028P2Fraction)
[decimal]$ConsensusP1NetIncome = (($FY2026ConsensusNetIncome - $NineMonthActualNetIncome) * $Q4RemainingFraction) +
    ($FY2027ConsensusNetIncome * $FY2027P1Fraction)
[decimal]$ConsensusP2NetIncome = ($FY2027ConsensusNetIncome * $FY2027P2Fraction) +
    ($FY2028ConsensusNetIncome * $FY2028P2Fraction)

$ModalResult = $CorrectedBaseResults | Where-Object { $_.Scenario.Id -eq 'O2' }
[decimal]$ModalP1Revenue = $ModalResult.Rows[0].Revenue
[decimal]$ModalP2Revenue = $ModalResult.Rows[1].Revenue
[decimal]$ModalP1NetIncome = $ModalResult.Rows[0].NetIncomeCommon
[decimal]$ModalP2NetIncome = $ModalResult.Rows[1].NetIncomeCommon

[decimal]$WeightedP1Revenue = 0
[decimal]$WeightedP2Revenue = 0
[decimal]$WeightedP1NetIncome = 0
[decimal]$WeightedP2NetIncome = 0
foreach ($Result in $CorrectedBaseResults) {
    [decimal]$Probability = $Result.Scenario.Probability
    $WeightedP1Revenue += $Probability * [decimal]$Result.Rows[0].Revenue
    $WeightedP2Revenue += $Probability * [decimal]$Result.Rows[1].Revenue
    $WeightedP1NetIncome += $Probability * [decimal]$Result.Rows[0].NetIncomeCommon
    $WeightedP2NetIncome += $Probability * [decimal]$Result.Rows[1].NetIncomeCommon
}

# Gap = consensus GAAP NI minus O2 NI.  Basis is the identifiable excess-cash
# income that policy removes from the model, tax-effected at O2's modeled
# cash-tax rate.  Exact consensus non-operating
# components are not disclosed; the residual therefore is not a pure margin
# forecast even though it makes the arithmetic add.
[decimal]$ModalP1Pretax = [decimal]$ModalResult.Rows[0].PretaxIncome
[decimal]$ModalP2Pretax = [decimal]$ModalResult.Rows[1].PretaxIncome
[decimal]$ModalP1TaxRate = [decimal]$ModalResult.Rows[0].Tax / $ModalP1Pretax
[decimal]$ModalP2TaxRate = [decimal]$ModalResult.Rows[1].Tax / $ModalP2Pretax
[decimal]$BasisP1 = $ExcessCashInterest * ([decimal]1 - $ModalP1TaxRate)
[decimal]$BasisP2 = $ExcessCashInterest * ([decimal]1 - $ModalP2TaxRate)
[decimal]$GapP1 = $ConsensusP1NetIncome - $ModalP1NetIncome
[decimal]$GapP2 = $ConsensusP2NetIncome - $ModalP2NetIncome
[decimal]$ScaleP1 = ($ConsensusP1Revenue - $ModalP1Revenue) * ($ModalP1NetIncome / $ModalP1Revenue)
[decimal]$ScaleP2 = ($ConsensusP2Revenue - $ModalP2Revenue) * ($ModalP2NetIncome / $ModalP2Revenue)
[decimal]$MarginP1 = $GapP1 - $BasisP1 - $ScaleP1
[decimal]$MarginP2 = $GapP2 - $BasisP2 - $ScaleP2

function Out-Row([string]$Label, [decimal]$Revenue, [decimal]$NetIncome) {
    [decimal]$EPS = $NetIncome / $DilutedShares
    Write-Output "$Label | revenue=$($Revenue.ToString('N1')) | net income=$($NetIncome.ToString('N1')) | EPS=$($EPS.ToString('N2'))"
}

Write-Output "KNOWN CHECKS | 1/1.10=$($KnownDiscount.ToString('N10')); sqrt(1.21)=$($KnownRoot.ToString('N10')) | PASS"
Write-Output "OPERATING-CASH CORRECTION | cash yield=$($CurrentCashYield.ToString('P4')); retained interest=$($OperatingCashInterest.ToString('N3')); excluded excess-cash interest=$($ExcessCashInterest.ToString('N3')); weighted value $($PreCorrectionWeightedValue.ToString('N2')) -> $($BaseWeightedValue.ToString('N2')); effect=$(($BaseWeightedValue-$PreCorrectionWeightedValue).ToString('+0.00;-0.00;0.00'))"
Write-Output ""
Write-Output "CONSENSUS REBASE"
Out-Row 'P1 consensus' $ConsensusP1Revenue $ConsensusP1NetIncome
Out-Row 'P1 probability-weighted model' $WeightedP1Revenue $WeightedP1NetIncome
Out-Row 'P1 O2 modal model' $ModalP1Revenue $ModalP1NetIncome
Out-Row 'P2 consensus' $ConsensusP2Revenue $ConsensusP2NetIncome
Out-Row 'P2 probability-weighted model' $WeightedP2Revenue $WeightedP2NetIncome
Out-Row 'P2 O2 modal model' $ModalP2Revenue $ModalP2NetIncome
Write-Output ""
Write-Output "GAPS (consensus NI minus O2 NI)"
Write-Output "P1 | gap=$($GapP1.ToString('N1')) | basis=$($BasisP1.ToString('N1')) | scale=$($ScaleP1.ToString('N1')) | margin residual=$($MarginP1.ToString('N1')) | check=$(($BasisP1+$ScaleP1+$MarginP1-$GapP1).ToString('N6'))"
Write-Output "P2 | gap=$($GapP2.ToString('N1')) | basis=$($BasisP2.ToString('N1')) | scale=$($ScaleP2.ToString('N1')) | margin residual=$($MarginP2.ToString('N1')) | check=$(($BasisP2+$ScaleP2+$MarginP2-$GapP2).ToString('N6'))"
Write-Output ""
Write-Output "SONDE CONVENTION BRIDGE (sequential)"
Write-Output "Start corrected probability-weighted model | value=$($BaseWeightedValue.ToString('N2'))"
Write-Output "Discount rate 9.32% -> 10.00% | value=$($RateStep.ToString('N2')) | effect=$(($RateStep-$BaseWeightedValue).ToString('+0.00;-0.00;0.00'))"
Write-Output "Annual owner cash flows at mid-year | value=$($MidyearStep.ToString('N2')) | effect=$(($MidyearStep-$RateStep).ToString('+0.00;-0.00;0.00'))"
Write-Output "Owner cash flow -> FCFF; deduct model debt/NCI | value=$($UnleveredStep.PerShare.ToString('N2')) | effect=$(($UnleveredStep.PerShare-$MidyearStep).ToString('+0.00;-0.00;0.00'))"
Write-Output "Sonde published net balance sheet convention | value=$($SondeBalanceSheetStep.ToString('N2')) | effect=$(($SondeBalanceSheetStep-$UnleveredStep.PerShare).ToString('+0.00;-0.00;0.00'))"
Write-Output "Fixed 310.367m shares -> Sonde base 301.73m | value=$($SondeShareStep.ToString('N2')) | effect=$(($SondeShareStep-$SondeBalanceSheetStep).ToString('+0.00;-0.00;0.00'))"
Write-Output "Published Sonde probability-weighted value | value=131.33 | remaining operating/scenario gap=$(([decimal]'131.33'-$SondeShareStep).ToString('+0.00;-0.00;0.00'))"
Write-Output "Morningstar no-moat terminal R: 16% -> r in O1 | value=$($MorningstarNoMoatStep.ToString('N2')) | effect=$(($MorningstarNoMoatStep-$BaseWeightedValue).ToString('+0.00;-0.00;0.00'))"
Write-Output "Morningstar owner cash flow -> FCFF at model r/end-year | value=$($MorningstarFCFFStep.PerShare.ToString('N2')) | effect=$(($MorningstarFCFFStep.PerShare-$MorningstarNoMoatStep).ToString('+0.00;-0.00;0.00')) | company WACC, five-year forecast/fade, cash flows and shares undisclosed"
Write-Output ""
Write-Output "CORRECTED OUTCOMES AND SENSITIVITIES"
foreach ($Scenario in $Scenarios) {
    $OldBase = $BaseSourceResults | Where-Object { $_.Scenario.Id -eq $Scenario.Id }
    $NewBase = $CorrectedBaseResults | Where-Object { $_.Scenario.Id -eq $Scenario.Id }
    $MinusSource = Invoke-Valuation -Scenario $Scenario -Rate ($DiscountRate - [decimal]'0.0100') -CollectSchedule $true
    $Minus = Add-OperatingCashIncome $MinusSource ($DiscountRate - [decimal]'0.0100')
    $PlusSource = Invoke-Valuation -Scenario $Scenario -Rate ($DiscountRate + [decimal]'0.0100') -CollectSchedule $true
    $Plus = Add-OperatingCashIncome $PlusSource ($DiscountRate + [decimal]'0.0100')
    $NoBorrowingSource = Invoke-Valuation -Scenario $Scenario -BorrowingShare ([decimal]0) -CollectSchedule $true
    $NoBorrowing = Add-OperatingCashIncome $NoBorrowingSource $DiscountRate
    $HeldSource = Invoke-Valuation -Scenario $Scenario -HoldPreFadeRatios $true -CollectSchedule $true
    $Held = Add-OperatingCashIncome $HeldSource $DiscountRate
    Write-Output "$($Scenario.Id) | base $($OldBase.PerShare.ToString('N2')) -> $($NewBase.PerShare.ToString('N2')) | r-100bp=$($Minus.PerShare.ToString('N2')) | r+100bp=$($Plus.PerShare.ToString('N2')) | no borrowing=$($NoBorrowing.PerShare.ToString('N2')) | ratios held=$($Held.PerShare.ToString('N2'))"
}
Write-Output "O5 | base 0.00 -> 0.00 | r-100bp=0.00 | r+100bp=0.00 | no borrowing=0.00 | ratios held=0.00"
