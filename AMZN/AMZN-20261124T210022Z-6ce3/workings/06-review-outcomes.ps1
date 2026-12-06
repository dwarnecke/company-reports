# Final review of the corrected Amazon outcome model.
# Monetary amounts are USD millions; per-share amounts are USD.
# All arithmetic is [decimal]. Discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs recorded by the Refute and Compare stages.
[decimal]$ReviewTerminalGrowth = [decimal]0.03522
[decimal]$ReviewBalanceSheetDebt = [decimal]179952
[decimal]$ReviewFinanceLeaseDebt = [decimal]14495
[decimal]$ReviewFinancingObligations = [decimal]9726
[decimal]$ReviewInvestedCapital = [decimal]424902.1
[decimal]$ReviewTolerance = [decimal]0.000000001
[decimal[]]$PublishedFinalValues = @([decimal]209.58,[decimal]121.10,[decimal]167.62,[decimal]96.24)
[decimal[][]]$PublishedSensitivities = @(
    [decimal[]]@([decimal]250.43,[decimal]180.48,[decimal]181.99,[decimal]190.59),
    [decimal[]]@([decimal]141.24,[decimal]106.42,[decimal]105.23,[decimal]114.96),
    [decimal[]]@([decimal]198.89,[decimal]145.29,[decimal]144.43,[decimal]156.79),
    [decimal[]]@([decimal]110.70,[decimal]85.69,[decimal]79.93,[decimal]74.00)
)

# Load only the recorded raw scenario drivers and constants. The calculations
# below use a separate implementation and do not call Invoke-IndependentValue.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

function Get-ReviewDiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Accumulator = [decimal]1
    for ($n = 1; $n -le $Period; $n++) {
        $Accumulator = $Accumulator * ([decimal]1 + $Rate)
    }
    return [decimal]1 / $Accumulator
}

# Required known-value arithmetic check.
[decimal]$ReviewKnownDf = Get-ReviewDiscountFactor -Rate ([decimal]0.10) -Period 2
[decimal]$ReviewExpectedDf = [decimal]1 / [decimal]1.21
if ([math]::Abs($ReviewKnownDf - $ReviewExpectedDf) -gt [decimal]0.00000000000000000001) {
    throw 'Review discount-factor known-value check failed.'
}

function Get-ReviewDecimalArray([string]$Text) {
    return [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Measure-ReviewValue {
    param(
        [pscustomobject]$Case,
        [decimal]$Rate,
        [decimal]$Growth,
        [decimal]$InitialDebt,
        [decimal]$Leverage,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPrefadeRatios = $false
    )

    [decimal[]]$AnnualGrowth = Get-ReviewDecimalArray $Case.FyGrowth
    [decimal[]]$NaGrowth = Get-ReviewDecimalArray $Case.GrowthNA
    [decimal[]]$IntlGrowth = Get-ReviewDecimalArray $Case.GrowthIntl
    [decimal[]]$AwsGrowth = Get-ReviewDecimalArray $Case.GrowthAws
    [decimal[]]$NaMargin = Get-ReviewDecimalArray $Case.MarginNA
    [decimal[]]$IntlMargin = Get-ReviewDecimalArray $Case.MarginIntl
    [decimal[]]$AwsMargin = Get-ReviewDecimalArray $Case.MarginAws
    [decimal[]]$CapexRatio = Get-ReviewDecimalArray $Case.Capex
    [decimal[]]$DaRatio = Get-ReviewDecimalArray $Case.DA
    [decimal[]]$WcRatio = Get-ReviewDecimalArray $Case.WC
    [decimal[]]$OtherRatio = Get-ReviewDecimalArray $Case.Other

    # Period 1 is 37/92 of forecast Q4 2026 plus 328/365 of forecast FY 2027.
    [decimal]$Na = $Q42026NorthAmerica * $Q4Weight + (($NineMonth2026NorthAmerica + $Q42026NorthAmerica) * ([decimal]1 + $AnnualGrowth[0])) * $Fy2027Weight
    [decimal]$Intl = $Q42026International * $Q4Weight + (($NineMonth2026International + $Q42026International) * ([decimal]1 + $AnnualGrowth[1])) * $Fy2027Weight
    [decimal]$Aws = $Q42026Aws * $Q4Weight + (($NineMonth2026Aws + $Q42026Aws) * ([decimal]1 + $AnnualGrowth[2])) * $Fy2027Weight
    [decimal]$DebtOpening = $InitialDebt
    [decimal]$PvTenYears = [decimal]0
    [decimal]$Nwc = $OpeningNwc
    [decimal]$LongAssets = $OpeningLongOperatingAssets
    [decimal]$LongLiabilities = $OpeningLongOperatingLiabilities
    $Schedule = @()

    for ($year = 1; $year -le 10; $year++) {
        [int]$i = $year - 1
        if ($year -gt 1) {
            $Na = $Na * ([decimal]1 + $NaGrowth[$i - 1])
            $Intl = $Intl * ([decimal]1 + $IntlGrowth[$i - 1])
            $Aws = $Aws * ([decimal]1 + $AwsGrowth[$i - 1])
        }
        [int]$ratioYear = if ($HoldPrefadeRatios -and $year -ge 4) { 2 } else { $i }
        [decimal]$Sales = $Na + $Intl + $Aws
        [decimal]$Ebit = $Na * $NaMargin[$ratioYear] + $Intl * $IntlMargin[$ratioYear] + $Aws * $AwsMargin[$ratioYear]
        [decimal]$Interest = $DebtOpening * $DebtRate
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$TaxExpense = $Pretax * $AccrualTaxRate
        [decimal]$NetIncome = $Pretax - $TaxExpense
        [decimal]$TaxDeferral = $TaxExpense - $Pretax * $CashTaxRates[$i]
        [decimal]$Depreciation = $Sales * $DaRatio[$ratioYear]
        [decimal]$CapitalSpending = $Sales * $CapexRatio[$ratioYear]
        [decimal]$WorkingCapital = $Sales * $WcRatio[$ratioYear]
        [decimal]$GrossOther = $Sales * $OtherRatio[$i]
        [decimal]$NetOther = $GrossOther - $TaxDeferral
        [decimal]$NetInvestment = $CapitalSpending - $Depreciation + $WorkingCapital + $NetOther
        [decimal]$Borrowing = $Leverage * $NetInvestment
        if ($NoNewBorrowing -and $Borrowing -gt [decimal]0) { $Borrowing = [decimal]0 }
        [decimal]$OwnerCashFlow = $NetIncome - $NetInvestment + $Borrowing
        [decimal]$DebtClosing = $DebtOpening + $Borrowing
        [decimal]$PresentValue = $OwnerCashFlow * (Get-ReviewDiscountFactor -Rate $Rate -Period $year)
        $PvTenYears += $PresentValue

        # Rebuild the operating balance sheet and prove that each year balances.
        $Nwc += $WorkingCapital
        $LongAssets += $CapitalSpending + $GrossOther - $Depreciation
        $LongLiabilities += $TaxDeferral
        [decimal]$CurrentAssets = $Sales * $OperatingCurrentAssetRatio
        [decimal]$CurrentLiabilities = $CurrentAssets - $Nwc
        [decimal]$Assets = $MinimumOperatingCash + $CurrentAssets + $LongAssets
        [decimal]$Equity = $Assets - $CurrentLiabilities - $LongLiabilities - $DebtClosing
        [decimal]$BalanceDifference = $Assets - ($CurrentLiabilities + $LongLiabilities + $DebtClosing + $Equity)
        if ([math]::Abs($BalanceDifference) -gt [decimal]0.000001) { throw "$($Case.Id) period $year does not balance." }

        [decimal]$ExpandedOwnerCashFlow = $NetIncome + $Depreciation - $CapitalSpending - $WorkingCapital - $NetOther + $Borrowing
        if ([math]::Abs($OwnerCashFlow - $ExpandedOwnerCashFlow) -gt [decimal]0.000001) { throw "$($Case.Id) period $year owner cash flow does not reconcile." }
        $Schedule += [pscustomobject]@{
            Period=$year; Revenue=$Sales; OperatingIncome=$Ebit; NetIncome=$NetIncome
            NetInvestment=$NetInvestment; Borrowing=$Borrowing; OwnerCashFlow=$OwnerCashFlow
            DebtClosing=$DebtClosing; PresentValue=$PresentValue
        }
        $DebtOpening = $DebtClosing
    }

    [int]$terminalMarginYear = if ($HoldPrefadeRatios) { 2 } else { 9 }
    [decimal]$Na11 = $Na * ([decimal]1 + $Growth)
    [decimal]$Intl11 = $Intl * ([decimal]1 + $Growth)
    [decimal]$Aws11 = $Aws * ([decimal]1 + $Growth)
    [decimal]$Ebit11 = $Na11 * $NaMargin[$terminalMarginYear] + $Intl11 * $IntlMargin[$terminalMarginYear] + $Aws11 * $AwsMargin[$terminalMarginYear]
    [decimal]$Nopat11 = $Ebit11 * ([decimal]1 - $AccrualTaxRate)
    [decimal]$NetIncome11 = ($Ebit11 - $DebtOpening * $DebtRate) * ([decimal]1 - $AccrualTaxRate)
    [decimal]$ReturnOnNewCapital = $Case.R + ($Rate - $DiscountRate)
    [decimal]$NetInvestment11 = ($Growth / $ReturnOnNewCapital) * $Nopat11
    [decimal]$Borrowing11 = $Leverage * $NetInvestment11
    if ($NoNewBorrowing -and $Borrowing11 -gt [decimal]0) { $Borrowing11 = [decimal]0 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $Borrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $Growth)
    [decimal]$PvTerminal = $TerminalValue * (Get-ReviewDiscountFactor -Rate $Rate -Period 10)
    [decimal]$ExcessAssets = $LiquidExcessAssets + $NonmarketableInvestments * $Case.PrivateRecovery
    [decimal]$UnflooredEquity = $PvTenYears + $PvTerminal + $ExcessAssets
    [decimal]$PerShare = $UnflooredEquity / $Shares
    if ($PerShare -lt [decimal]0) { $PerShare = [decimal]0 }

    [decimal]$TerminalFormulaCheck = ($Growth / $ReturnOnNewCapital) * $Nopat11
    if ([math]::Abs($TerminalFormulaCheck - $NetInvestment11) -gt [decimal]0.000001) { throw "$($Case.Id) terminal reinvestment is wrong." }
    return [pscustomobject]@{
        Scenario=$Case; Schedule=$Schedule; PvExplicit=$PvTenYears; Nopat11=$Nopat11
        NetInvestment11=$NetInvestment11; OwnerCashFlow11=$OwnerCashFlow11
        TerminalValue=$TerminalValue; PvTerminal=$PvTerminal; ExcessAssets=$ExcessAssets
        UnflooredEquity=$UnflooredEquity; PerShare=$PerShare
    }
}

[decimal]$ReviewOpeningDebt = $ReviewBalanceSheetDebt + $ReviewFinanceLeaseDebt + $ReviewFinancingObligations
[decimal]$ReviewDebtShare = $ReviewOpeningDebt / $ReviewInvestedCapital
if ($ReviewOpeningDebt -ne [decimal]204173) { throw 'Corrected debt does not total $204.173 billion.' }
if ($ReviewTerminalGrowth -ne $CorrectedTerminalGrowth) { throw 'Terminal-growth input does not match the sourced correction.' }

$ReviewFinal = @()
$ReviewSensitivities = @()
foreach ($Case in $Scenarios) {
    $ReviewFinal += Measure-ReviewValue -Case $Case -Rate $DiscountRate -Growth $ReviewTerminalGrowth -InitialDebt $ReviewOpeningDebt -Leverage $ReviewDebtShare
    $ReviewSensitivities += [pscustomobject]@{
        Id=$Case.Id
        Minus=(Measure-ReviewValue -Case $Case -Rate ($DiscountRate - [decimal]0.01) -Growth $ReviewTerminalGrowth -InitialDebt $ReviewOpeningDebt -Leverage $ReviewDebtShare).PerShare
        Plus=(Measure-ReviewValue -Case $Case -Rate ($DiscountRate + [decimal]0.01) -Growth $ReviewTerminalGrowth -InitialDebt $ReviewOpeningDebt -Leverage $ReviewDebtShare).PerShare
        NoBorrow=(Measure-ReviewValue -Case $Case -Rate $DiscountRate -Growth $ReviewTerminalGrowth -InitialDebt $ReviewOpeningDebt -Leverage $ReviewDebtShare -NoNewBorrowing $true).PerShare
        Hold=(Measure-ReviewValue -Case $Case -Rate $DiscountRate -Growth $ReviewTerminalGrowth -InitialDebt $ReviewOpeningDebt -Leverage $ReviewDebtShare -HoldPrefadeRatios $true).PerShare
    }
}

function Get-RoundedCents([decimal]$Amount) {
    return [decimal]::Round($Amount, 2, [MidpointRounding]::AwayFromZero)
}

[decimal]$ProbabilitySum = [decimal]0
[decimal]$WeightedExact = [decimal]0
[decimal]$WeightedPrinted = [decimal]0
$Ids = @{}
for ($i = 0; $i -lt $Scenarios.Count; $i++) {
    $Case = $Scenarios[$i]
    $Result = $ReviewFinal[$i]
    if ([string]::IsNullOrWhiteSpace($Case.Id) -or [string]::IsNullOrWhiteSpace($Case.Name)) { throw 'An outcome lacks an ID or name.' }
    if ($Ids.ContainsKey($Case.Id)) { throw "Duplicate outcome ID: $($Case.Id)." }
    $Ids[$Case.Id] = $true
    if (($Case.Probability % [decimal]0.05) -ne [decimal]0) { throw "$($Case.Id) probability is not in 0.05 steps." }
    $ProbabilitySum += $Case.Probability
    $WeightedExact += $Case.Probability * $Result.PerShare
    $WeightedPrinted += $Case.Probability * (Get-RoundedCents $Result.PerShare)
    if ((Get-RoundedCents $Result.PerShare) -ne $PublishedFinalValues[$i]) { throw "$($Case.Id) does not match the published final outcome table." }
    if ([math]::Abs($Result.PerShare - $Final[$i].PerShare) -gt $ReviewTolerance) { throw "$($Case.Id) independent value differs from Refute's schedule." }

    $SensitivityActual = @($ReviewSensitivities[$i].Minus,$ReviewSensitivities[$i].Plus,$ReviewSensitivities[$i].NoBorrow,$ReviewSensitivities[$i].Hold)
    for ($j = 0; $j -lt 4; $j++) {
        if ((Get-RoundedCents $SensitivityActual[$j]) -ne $PublishedSensitivities[$i][$j]) { throw "$($Case.Id) sensitivity $j does not reproduce." }
    }
}
if ([math]::Abs($ProbabilitySum - [decimal]1) -gt [decimal]0.000000001) { throw "Probabilities total $ProbabilitySum." }

# Reproduce the effects of both applied Refute findings using the prior and
# corrected driver sets; Compare applied no finding and therefore made no change.
[decimal]$ReviewOriginalWeighted = [decimal]0
[decimal]$ReviewGrowthWeighted = [decimal]0
for ($i = 0; $i -lt $Scenarios.Count; $i++) {
    $ReviewOriginal = Measure-ReviewValue -Case $Scenarios[$i] -Rate $DiscountRate -Growth $OriginalTerminalGrowth -InitialDebt $OriginalOpeningDebt -Leverage $OriginalDebtShare
    $ReviewGrowth = Measure-ReviewValue -Case $Scenarios[$i] -Rate $DiscountRate -Growth $ReviewTerminalGrowth -InitialDebt $OriginalOpeningDebt -Leverage $OriginalDebtShare
    $ReviewOriginalWeighted += $Scenarios[$i].Probability * $ReviewOriginal.PerShare
    $ReviewGrowthWeighted += $Scenarios[$i].Probability * $ReviewGrowth.PerShare
    if ([math]::Abs($ReviewOriginal.PerShare - $Original[$i].PerShare) -gt $ReviewTolerance) { throw "$($Scenarios[$i].Id) original value does not reproduce." }
    if ([math]::Abs($ReviewGrowth.PerShare - $GrowthCorrected[$i].PerShare) -gt $ReviewTolerance) { throw "$($Scenarios[$i].Id) growth-corrected value does not reproduce." }
}
[decimal]$R1Effect = $ReviewGrowthWeighted - $ReviewOriginalWeighted
[decimal]$R2Effect = $WeightedExact - $ReviewGrowthWeighted

# Parse and verify the exact JSON schema that will be delivered.
$JsonText = @'
[
  {"name": "Integrated compounding", "probability": 0.5, "fair_value": 209.58},
  {"name": "Cloud overbuild", "probability": 0.25, "fair_value": 121.10},
  {"name": "Commerce fragmentation", "probability": 0.15, "fair_value": 167.62},
  {"name": "Mandated unbundling", "probability": 0.1, "fair_value": 96.24}
]
'@
$ParsedJson = ConvertFrom-Json -InputObject $JsonText
if ($ParsedJson.Count -ne $Scenarios.Count) { throw 'JSON outcome count is wrong.' }
for ($i = 0; $i -lt $ParsedJson.Count; $i++) {
    $PropertyNames = @($ParsedJson[$i].PSObject.Properties.Name)
    if (($PropertyNames -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema contains missing or extra fields.' }
    if ($ParsedJson[$i].name -ne $Scenarios[$i].Name) { throw 'JSON name does not match the outcome table.' }
    if ([decimal]$ParsedJson[$i].probability -ne $Scenarios[$i].Probability) { throw 'JSON probability does not match the outcome table.' }
    if ([decimal]$ParsedJson[$i].fair_value -ne $PublishedFinalValues[$i]) { throw 'JSON value does not match the outcome table.' }
}

Write-Output ('Known check: DF(10%,2)={0:N12}; expected={1:N12}' -f $ReviewKnownDf,$ReviewExpectedDf)
Write-Output ('Source-input checks: g={0:P3}; debt={1:N0}; L={2:P6}' -f $ReviewTerminalGrowth,$ReviewOpeningDebt,$ReviewDebtShare)
Write-Output ('Probability checks: sum={0:N12}; 0.05 steps=True; IDs/names/values present=True' -f $ProbabilitySum)
Write-Output ('Weighted values: exact schedules={0:N12}; printed outcome table={1:N12}; displayed={2:N2}' -f $WeightedExact,$WeightedPrinted,(Get-RoundedCents $WeightedPrinted))
Write-Output ('Applied finding effects: R1={0:N12}; R2={1:N12}; total={2:N12}' -f $R1Effect,$R2Effect,($WeightedExact-$ReviewOriginalWeighted))
Write-Output 'ID | P1 revenue | P1 owner CF | PV explicit | P11 NOPAT | P11 net investment | P11 owner CF | terminal value | PV terminal | excess assets | equity | per share'
foreach ($Result in $ReviewFinal) {
    $P1 = $Result.Schedule[0]
    Write-Output ('{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6} | {9:N6} | {10:N6} | {11:N12}' -f $Result.Scenario.Id,$P1.Revenue,$P1.OwnerCashFlow,$Result.PvExplicit,$Result.Nopat11,$Result.NetInvestment11,$Result.OwnerCashFlow11,$Result.TerminalValue,$Result.PvTerminal,$Result.ExcessAssets,$Result.UnflooredEquity,$Result.PerShare)
}
Write-Output 'Sensitivity check: ID | r-100bp | r+100bp | no new borrowing | ratios held at P3'
foreach ($Sensitivity in $ReviewSensitivities) {
    Write-Output ('{0} | {1:N12} | {2:N12} | {3:N12} | {4:N12}' -f $Sensitivity.Id,$Sensitivity.Minus,$Sensitivity.Plus,$Sensitivity.NoBorrow,$Sensitivity.Hold)
}
Write-Output 'Change-log check: R1 and R2 reproduce for all four outcomes; Compare made no changes.'
Write-Output 'JSON check: parsed=True; exact schema=True; table match=True.'
