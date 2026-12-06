[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions except per-share values.  Re-run the retained operating drivers,
# then independently reapply the two findings that changed values: R1's share
# denominator and C1's operating-cash interest.  No outside target or stock
# price is an input.
$ModelOutput = . (Join-Path $PSScriptRoot '03-model-dcf.ps1') -SummaryOnly

function AbsD([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Assert-Close([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance = [decimal]'0.000000001') {
    if ((AbsD ($Actual - $Expected)) -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected"
    }
}

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

# Required known arithmetic check. Discount factors below are built by repeated
# division; [math]::Pow is not used.
[decimal]$KnownDiscount = [decimal]1 / ([decimal]1 + [decimal]'0.10')
[decimal]$KnownExpected = [decimal]'0.9090909090909090909090909091'
Assert-Close 'Known one-period 10% discount factor' $KnownDiscount $KnownExpected ([decimal]'0.00000000000000000001')

# R1 primary-source inputs (Q3 2026 Form 10-Q, Note 15, in millions).
[decimal]$ReportedBasicShares = [decimal]'294.757'
[decimal]$ReportedAwardShares = [decimal]'15.610'
[decimal]$ReportedConvertibleShares = [decimal]'13.922'
[decimal]$ReportedDilutedShares = [decimal]'324.289'
[decimal]$ReviewedShares = $ReportedBasicShares + $ReportedAwardShares
Assert-Close 'Reported diluted-share bridge' ($ReviewedShares + $ReportedConvertibleShares) $ReportedDilutedShares

# C1 primary-source inputs (Q3 2026 Form 10-Q, balance sheet, Note 4 and MD&A).
[decimal]$Q3InterestIncome = [decimal]'22.129'
[decimal]$ReportedUnrestrictedCash = [decimal]'2486.702'
[decimal]$ReportedMoneyMarketFunds = [decimal]'2367.804'
[decimal]$ReviewedOperatingCash = [decimal]'450.000'
[decimal]$ReviewedExcessCash = $ReportedUnrestrictedCash - $ReviewedOperatingCash
[decimal]$AnnualizedCashYield = ($Q3InterestIncome * [decimal]4) / $ReportedUnrestrictedCash
[decimal]$OperatingCashInterest = $ReviewedOperatingCash * $AnnualizedCashYield
[decimal]$ExcessCashInterest = $ReviewedExcessCash * $AnnualizedCashYield

Assert-Close 'Model unrestricted cash versus filing' $UnrestrictedCash $ReportedUnrestrictedCash
Assert-Close 'Model operating-cash minimum' $MinimumOperatingCash $ReviewedOperatingCash
Assert-Close 'Model excess cash' $ExcessAssets $ReviewedExcessCash

function Recompute-ReviewedOutcome {
    param(
        [pscustomobject]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [decimal]$BorrowingShare = $DebtShare,
        [bool]$HoldPreFadeRatios = $false
    )

    # This call reruns the segment drivers, tax/NOL schedule, operating balance
    # sheet, debt, and owner-cash-flow schedule from the model-stage inputs.
    $Base = Invoke-Valuation -Scenario $Scenario -Rate $Rate -BorrowingShare $BorrowingShare -HoldPreFadeRatios $HoldPreFadeRatios -CollectSchedule $true

    [decimal]$FederalNOL = $OpeningFederalNOL
    [decimal]$StateNOL = $OpeningStateNOL
    [decimal]$DiscountFactor = 1
    [decimal]$PVForecast = 0

    foreach ($Row in $Base.Rows) {
        # Independently verify the retained owner-cash-flow identity and balance
        # sheet before applying C1.
        [decimal]$BaseOwnerCashFlow = [decimal]$Row.NetIncomeCommon + [decimal]$Row.DA -
            [decimal]$Row.Capex - [decimal]$Row.WCInvestment - [decimal]$Row.OtherReinvestment +
            [decimal]$Row.NetBorrowing
        Assert-Close "$($Scenario.Id) P$($Row.Period) base owner cash flow" $BaseOwnerCashFlow ([decimal]$Row.OwnerCashFlow)
        Assert-Close "$($Scenario.Id) P$($Row.Period) balance sheet" ([decimal]$Row.TotalAssets) ([decimal]$Row.LiabilitiesAndEquity)

        # Recompute cash taxes and NCI after retaining only the interest on the
        # fixed operating-cash minimum. Interest on excess cash remains excluded.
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
        if ($NetIncomeCommon -gt 0) {
            $NetIncomeCommon *= ([decimal]1 - $NCIShareOfPositiveIncome)
        }
        [decimal]$CorrectedOwnerCashFlow = [decimal]$Row.OwnerCashFlow +
            ($NetIncomeCommon - [decimal]$Row.NetIncomeCommon)

        $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
        Assert-Close "$($Scenario.Id) P$($Row.Period) discount timing" $DiscountFactor ([decimal]$Row.DiscountFactor)
        $PVForecast += $CorrectedOwnerCashFlow * $DiscountFactor
    }

    # Independently rebuild the original terminal value and add C1's level
    # after-tax operating-cash stream. The $450m minimum does not grow at g.
    [decimal]$RecomputedTerminalNetInvestment = ($LongTermGrowth / [decimal]$Base.R) * [decimal]$Base.Period11NOPAT
    Assert-Close "$($Scenario.Id) terminal net investment" $RecomputedTerminalNetInvestment ([decimal]$Base.Period11NetInvestment)
    [decimal]$BaseTerminalValue = [decimal]$Base.Period11OwnerCashFlow / ($Rate - $LongTermGrowth)
    Assert-Close "$($Scenario.Id) base terminal value" $BaseTerminalValue ([decimal]$Base.TerminalValue)

    [decimal]$TerminalInterestNetIncome = $OperatingCashInterest *
        ([decimal]1 - $NormalizedTaxRate) * ([decimal]1 - $NCIShareOfPositiveIncome)
    [decimal]$TerminalValue = $BaseTerminalValue + ($TerminalInterestNetIncome / $Rate)
    [decimal]$PVTerminal = $TerminalValue * $DiscountFactor
    [decimal]$EquityValue = $PVForecast + $PVTerminal + $ReviewedExcessCash
    [decimal]$UnflooredPerShare = $EquityValue / $ReviewedShares
    [decimal]$PerShare = $UnflooredPerShare
    if ($PerShare -lt 0) { $PerShare = 0 }

    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=[decimal]$Scenario.Probability
        BaseEquityValue=[decimal]$Base.FlooredEquityValue
        PVForecast=$PVForecast; TerminalValue=$TerminalValue; PVTerminal=$PVTerminal
        EquityValue=$EquityValue; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

$CompareStated = [ordered]@{
    O1=[decimal]'86.96'; O2=[decimal]'33.32'; O3=[decimal]'7.68'; O4=[decimal]'48.58'; O5=[decimal]'0.00'
}
$RefuteStated = [ordered]@{
    O1=[decimal]'86.55'; O2=[decimal]'32.90'; O3=[decimal]'7.19'; O4=[decimal]'48.16'; O5=[decimal]'0.00'
}
$ModelStated = [ordered]@{
    O1=[decimal]'82.83'; O2=[decimal]'31.49'; O3=[decimal]'6.88'; O4=[decimal]'46.09'; O5=[decimal]'0.00'
}

$BaseResults = @()
$SensitivityResults = @()
foreach ($Scenario in $Scenarios) {
    $BaseResult = Recompute-ReviewedOutcome -Scenario $Scenario
    $MinusResult = Recompute-ReviewedOutcome -Scenario $Scenario -Rate ($DiscountRate - [decimal]'0.0100')
    $PlusResult = Recompute-ReviewedOutcome -Scenario $Scenario -Rate ($DiscountRate + [decimal]'0.0100')
    $NoBorrowingResult = Recompute-ReviewedOutcome -Scenario $Scenario -BorrowingShare ([decimal]0)
    $HeldResult = Recompute-ReviewedOutcome -Scenario $Scenario -HoldPreFadeRatios $true

    Assert-Close "$($Scenario.Id) Compare value at printed cents" (Round-Cents $BaseResult.PerShare) $CompareStated[$Scenario.Id] ([decimal]0)
    $BaseResults += $BaseResult
    $SensitivityResults += [pscustomobject]@{
        Id=$Scenario.Id; Minus=$MinusResult.PerShare; Plus=$PlusResult.PerShare
        NoBorrowing=$NoBorrowingResult.PerShare; Held=$HeldResult.PerShare
    }
}

# Reproduce the reported effects of R1 and C1 from full-precision values.
[decimal]$R1BeforeWeighted = 0
[decimal]$R1AfterWeighted = 0
[decimal]$C1AfterWeighted = 0
foreach ($Result in $BaseResults) {
    [decimal]$Probability = $Result.Probability
    [decimal]$ModelPerShare = [decimal]$Result.BaseEquityValue / $ReportedDilutedShares
    [decimal]$RefutePerShare = [decimal]$Result.BaseEquityValue / $ReviewedShares
    Assert-Close "$($Result.Id) model-stage value at printed cents" (Round-Cents $ModelPerShare) $ModelStated[$Result.Id] ([decimal]0)
    Assert-Close "$($Result.Id) R1 value at printed cents" (Round-Cents $RefutePerShare) $RefuteStated[$Result.Id] ([decimal]0)
    $R1BeforeWeighted += $Probability * $ModelPerShare
    $R1AfterWeighted += $Probability * $RefutePerShare
    $C1AfterWeighted += $Probability * [decimal]$Result.PerShare
}
[decimal]$R1Effect = $R1AfterWeighted - $R1BeforeWeighted
[decimal]$C1Effect = $C1AfterWeighted - $R1AfterWeighted
Assert-Close 'R1 weighted effect at printed cents' (Round-Cents $R1Effect) ([decimal]'1.71') ([decimal]0)
Assert-Close 'C1 weighted effect at printed cents' (Round-Cents $C1Effect) ([decimal]'0.38') ([decimal]0)

# O5: independently rerun the liquidation waterfall with the reviewed share
# denominator. Its unfloored equity is negative, so every reported value is zero.
[decimal]$ReviewedLiquidationGross = $UnrestrictedCash + $RestrictedCash +
    ([decimal]'0.70' * $ReceivablesAndContractAssets) + ([decimal]'0.40' * $Inventory) +
    ([decimal]'0.50' * $OpeningNetPPE) + ([decimal]'0.20' * $OtherLiquidationAssets)
[decimal]$ReviewedLiquidationCosts = [decimal]'0.10' * $ReviewedLiquidationGross
[decimal]$ReviewedLiquidationEquity = $ReviewedLiquidationGross - $ReviewedLiquidationCosts - $TotalLiabilities
[decimal]$ReviewedLiquidationPerShare = $ReviewedLiquidationEquity / $ReviewedShares
[decimal]$ReviewedLiquidationFloored = $ReviewedLiquidationPerShare
if ($ReviewedLiquidationFloored -lt 0) { $ReviewedLiquidationFloored = 0 }
Assert-Close 'O5 Compare value at printed cents' (Round-Cents $ReviewedLiquidationFloored) $CompareStated.O5 ([decimal]0)

$FinalOutcomes = @(
    [pscustomobject]@{ Id='O1'; Name='Onsite Standard'; Probability=[decimal]'0.25'; Value=(Round-Cents (($BaseResults | Where-Object Id -eq 'O1').PerShare)) },
    [pscustomobject]@{ Id='O2'; Name='Competitive Supplier'; Probability=[decimal]'0.45'; Value=(Round-Cents (($BaseResults | Where-Object Id -eq 'O2').PerShare)) },
    [pscustomobject]@{ Id='O3'; Name='Gas Retreat'; Probability=[decimal]'0.15'; Value=(Round-Cents (($BaseResults | Where-Object Id -eq 'O3').PerShare)) },
    [pscustomobject]@{ Id='O4'; Name='Hydrogen Pivot'; Probability=[decimal]'0.05'; Value=(Round-Cents (($BaseResults | Where-Object Id -eq 'O4').PerShare)) },
    [pscustomobject]@{ Id='O5'; Name='Contract Restructuring'; Probability=[decimal]'0.10'; Value=(Round-Cents $ReviewedLiquidationFloored) }
)

# Check final table structure, probability precision, and recomputation from the
# values as printed. The latter is intentionally separate from hidden-precision
# scenario values.
[decimal]$ProbabilitySum = 0
[decimal]$PrintedWeightedValue = 0
foreach ($Outcome in $FinalOutcomes) {
    if ([string]::IsNullOrWhiteSpace($Outcome.Id) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) {
        throw 'Every outcome must have an ID and name.'
    }
    $ProbabilitySum += [decimal]$Outcome.Probability
    $PrintedWeightedValue += [decimal]$Outcome.Probability * [decimal]$Outcome.Value
    [decimal]$ProbabilitySteps = [decimal]$Outcome.Probability / [decimal]'0.05'
    if (($ProbabilitySteps % [decimal]1) -ne 0) { throw "$($Outcome.Id) probability is not in 0.05 steps." }
}
Assert-Close 'Probability sum' $ProbabilitySum ([decimal]1) ([decimal]'0.000000001')
[decimal]$PrintedWeightedValueRounded = Round-Cents $PrintedWeightedValue

# Audit the two value-changing stage change logs at their printed cents.
foreach ($Outcome in $FinalOutcomes | Where-Object Id -ne 'O5') {
    $Id = $Outcome.Id
    if (-not $ModelStated.Contains($Id) -or -not $RefuteStated.Contains($Id) -or -not $CompareStated.Contains($Id)) {
        throw "$Id is missing from an applied-finding change log."
    }
    Assert-Close "$Id final table versus C1 change log" ([decimal]$Outcome.Value) $CompareStated[$Id] ([decimal]0)
}

# Validate the exact final JSON shape and its agreement with the printed table.
$JsonText = @'
[
  {"name": "Onsite Standard", "probability": 0.25, "fair_value": 86.96},
  {"name": "Competitive Supplier", "probability": 0.45, "fair_value": 33.32},
  {"name": "Gas Retreat", "probability": 0.15, "fair_value": 7.68},
  {"name": "Hydrogen Pivot", "probability": 0.05, "fair_value": 48.58},
  {"name": "Contract Restructuring", "probability": 0.10, "fair_value": 0.00}
]
'@
$ParsedJson = $JsonText | ConvertFrom-Json
if (@($ParsedJson).Count -ne $FinalOutcomes.Count) { throw 'JSON outcome count mismatch.' }
for ($Index = 0; $Index -lt $FinalOutcomes.Count; $Index++) {
    $PropertyNames = @($ParsedJson[$Index].PSObject.Properties.Name)
    if ($PropertyNames.Count -ne 3 -or 'name' -notin $PropertyNames -or 'probability' -notin $PropertyNames -or 'fair_value' -notin $PropertyNames) {
        throw "JSON object $Index does not have exactly the required fields."
    }
    Assert-Close "JSON probability $Index" ([decimal]$ParsedJson[$Index].probability) ([decimal]$FinalOutcomes[$Index].Probability) ([decimal]0)
    Assert-Close "JSON fair value $Index" ([decimal]$ParsedJson[$Index].fair_value) ([decimal]$FinalOutcomes[$Index].Value) ([decimal]0)
    if ([string]$ParsedJson[$Index].name -ne [string]$FinalOutcomes[$Index].Name) { throw "JSON name $Index mismatch." }
}

Write-Output "KNOWN CHECK | 1/1.10=$($KnownDiscount.ToString('N10')) | PASS"
Write-Output "SOURCE CHECKS | shares=$($ReviewedShares.ToString('N3')); cash=$($ReportedUnrestrictedCash.ToString('N3')); money markets=$($ReportedMoneyMarketFunds.ToString('N3')); annualized yield=$($AnnualizedCashYield.ToString('P4')); retained interest=$($OperatingCashInterest.ToString('N3')); excluded interest=$($ExcessCashInterest.ToString('N3'))"
Write-Output "APPLIED FINDING CHECKS | R1 weighted effect=$($R1Effect.ToString('+0.000000;-0.000000;0.000000')) (reported +1.71); C1 weighted effect=$($C1Effect.ToString('+0.000000;-0.000000;0.000000')) (reported +0.38) | PASS"
Write-Output ''
Write-Output 'OUTCOME RECOMPUTATION'
foreach ($Result in $BaseResults) {
    Write-Output "$($Result.Id) | PV P1-P10=$($Result.PVForecast.ToString('N6')) | terminal=$($Result.TerminalValue.ToString('N6')) | PV terminal=$($Result.PVTerminal.ToString('N6')) | equity=$($Result.EquityValue.ToString('N6')) | per share=$($Result.PerShare.ToString('N9')) | printed=$((Round-Cents $Result.PerShare).ToString('N2'))"
}
Write-Output "O5 | gross=$($ReviewedLiquidationGross.ToString('N6')) | costs=$($ReviewedLiquidationCosts.ToString('N6')) | unfloored equity=$($ReviewedLiquidationEquity.ToString('N6')) | unfloored/share=$($ReviewedLiquidationPerShare.ToString('N9')) | printed=$((Round-Cents $ReviewedLiquidationFloored).ToString('N2'))"
Write-Output ''
Write-Output 'SENSITIVITY RECOMPUTATION'
foreach ($Sensitivity in $SensitivityResults) {
    Write-Output "$($Sensitivity.Id) | r-100bp=$((Round-Cents $Sensitivity.Minus).ToString('N2')) | r+100bp=$((Round-Cents $Sensitivity.Plus).ToString('N2')) | no borrowing=$((Round-Cents $Sensitivity.NoBorrowing).ToString('N2')) | ratios held=$((Round-Cents $Sensitivity.Held).ToString('N2'))"
}
Write-Output 'O5 | r-100bp=0.00 | r+100bp=0.00 | no borrowing=0.00 | ratios held=0.00'
Write-Output ''
Write-Output "FINAL CHECKS | probability sum=$($ProbabilitySum.ToString('N10')); printed weighted raw=$($PrintedWeightedValue.ToString('N6')); printed weighted cents=$($PrintedWeightedValueRounded.ToString('N2')); JSON=PASS"
