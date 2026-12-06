# AVGO stage 4 independent refutation audit.
# All monetary figures are USD billions except per-share values.
# Valuation date: 2026-11-24. All arithmetic is [decimal]; discount denominators
# are accumulated by repeated multiplication rather than [math]::Pow.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------
# Inputs and bridges
# -----------------
[decimal]$Treasury = 0.0492d
[decimal]$Erp = 0.0441d
[decimal]$R = $Treasury + $Erp
[decimal]$G = 0.035d
[decimal]$Shares = 4.887d
[decimal]$ExcessAssets = 27.20555d
[decimal]$FiledDebt = 59.419d
[decimal]$FiledEquity = 99.690d
[decimal]$FiledCash = 23.975d
[decimal]$FiledMinimumCash = 4.45520d
[decimal]$InvestedCapital = $FiledDebt + $FiledEquity - ($FiledCash - $FiledMinimumCash)
[decimal]$L = $FiledDebt / $InvestedCapital
[decimal]$OpeningDebt = 57.167d

# Filed NWC reclassification: $0.622bn accrued interest is financing, not operating.
[decimal]$Receivables = 13.707d
[decimal]$Inventory = 4.523d
[decimal]$OtherCurrentAssets = 9.968d
[decimal]$Payables = 4.000d
[decimal]$CompensationPayable = 1.506d
[decimal]$OtherCurrentLiabilities = 13.080d
[decimal]$InterestPayable = 0.622d
[decimal]$ModelFiledNwc = $Receivables + $Inventory + $OtherCurrentAssets - $Payables - $CompensationPayable - $OtherCurrentLiabilities
[decimal]$CorrectFiledOperatingNwc = $Receivables + $Inventory + $OtherCurrentAssets - $Payables - $CompensationPayable - ($OtherCurrentLiabilities - $InterestPayable)
[decimal]$OpeningNwc = 12.70668d
[decimal]$Q4Capex = 1.400d
[decimal]$Q4DandA = 2.100d
[decimal]$CorrectQ4NwcInvestment = $OpeningNwc - $CorrectFiledOperatingNwc
[decimal]$CorrectOpeningOperatingCapital = $InvestedCapital + $Q4Capex - $Q4DandA + $CorrectQ4NwcInvestment

# TTM re-derivation and operating-lease presentation check.
[decimal]$TtmRevenue = 63.887d + 71.089d - 45.872d
[decimal]$TtmOperatingIncome = 25.484d + 35.306d - 17.976d
[decimal]$TtmNetIncome = 23.126d + 29.747d - 14.608d
[decimal]$TtmCombinedIntangibleAndRouAmortization = 8.201d + 6.047d - 6.116d
[decimal]$TtmDepreciation = 0.574d + 0.484d - 0.426d
[decimal]$TtmAccountingDandA = $TtmCombinedIntangibleAndRouAmortization + $TtmDepreciation
[decimal]$TtmAcquisitionIntangibleAmortization = 8.062d + 5.942d - 6.010d
[decimal]$TtmValuationDandA = $TtmAcquisitionIntangibleAmortization + $TtmDepreciation
[decimal]$TtmOperatingRouAndOtherDifference = $TtmAccountingDandA - $TtmValuationDandA
[decimal]$TtmCapex = 0.623d + 1.013d - 0.386d
[decimal]$TtmWorkingCapitalInvestment = 4.882d + 9.996d - 3.860d
[decimal]$TtmOtherOperatingInvestment = 0.287d
[decimal]$TtmSbc = 7.568d + 6.287d - 5.373d
[decimal]$TtmPreBorrowingOwnerCashFlow = $TtmNetIncome + $TtmValuationDandA - $TtmCapex - $TtmWorkingCapitalInvestment - $TtmOtherOperatingInvestment
[decimal]$TtmPolicyNetInvestment = $TtmCapex - $TtmValuationDandA + $TtmWorkingCapitalInvestment + $TtmOtherOperatingInvestment
[decimal]$TtmPolicyNetBorrowing = $L * $TtmPolicyNetInvestment
[decimal]$TtmPolicyOwnerCashFlow = $TtmPreBorrowingOwnerCashFlow + $TtmPolicyNetBorrowing

[decimal[]]$Tax = @(0.16d,0.17d,0.18d,0.19d,0.20d,0.21d,0.21d,0.21d,0.21d,0.21d)
[decimal[]]$DandA = @(0.048d,0.035d,0.030d,0.027d,0.026d,0.026d,0.027d,0.028d,0.029d,0.030d)
[decimal[]]$Sbc = @(0.050d,0.040d,0.035d,0.032d,0.030d,0.030d,0.030d,0.030d,0.030d,0.030d)
[decimal[]]$BaseInterest = @(0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d)
[decimal[]]$StressInterest = @(0.050d,0.065d,0.065d,0.060d,0.055d,0.0525d,0.050d,0.050d,0.050d,0.050d)
[decimal[]]$ZeroReinvestment = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
[decimal[]]$UnwindReinvestment = @(5d,15d,0d,0d,0d,0d,0d,0d,0d,0d)

function New-Case {
    param([string]$Id,[string]$Name,[decimal]$Probability,[decimal[]]$Semi,[decimal[]]$Software,
          [decimal[]]$Margin,[decimal[]]$Capex,[decimal[]]$Nwc,[decimal[]]$Other,[decimal[]]$Interest,
          [decimal]$Roc,[decimal]$OtherDebtShare,[decimal]$ModeledValue)
    [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;Semi=$Semi;Software=$Software;
        Margin=$Margin;Capex=$Capex;Nwc=$Nwc;Other=$Other;Interest=$Interest;Roc=$Roc;
        OtherDebtShare=$OtherDebtShare;ModeledValue=$ModeledValue}
}

# Forecast drivers transcribed from the model document, not imported from its script.
$Cases = @(
    (New-Case 'O1' 'Open Standard' 0.20d `
        @(132.2d,245d,310d,360d,400d,430d,455d,476d,494d,511d) @(35d,39d,43d,47d,51d,55d,59d,63d,67d,70d) `
        @(0.520d,0.540d,0.550d,0.550d,0.540d,0.530d,0.520d,0.510d,0.505d,0.500d) `
        @(0.040d,0.040d,0.038d,0.036d,0.035d,0.034d,0.033d,0.032d,0.032d,0.032d) `
        @(0.125d,0.120d,0.110d,0.100d,0.095d,0.090d,0.085d,0.080d,0.080d,0.080d) `
        $ZeroReinvestment $BaseInterest 0.2053d $L 521.735d),
    (New-Case 'O2' 'Design-In Harvest' 0.45d `
        @(132.2d,205d,235d,250d,260d,270d,278d,286d,295d,305d) @(34.7d,38d,41d,44d,47d,50d,53d,56d,59d,62d) `
        @(0.510d,0.520d,0.520d,0.515d,0.505d,0.495d,0.485d,0.475d,0.465d,0.460d) `
        @(0.035d,0.035d,0.034d,0.033d,0.032d,0.031d,0.030d,0.030d,0.030d,0.030d) `
        @(0.120d,0.115d,0.105d,0.095d,0.090d,0.085d,0.080d,0.080d,0.080d,0.080d) `
        $ZeroReinvestment $BaseInterest 0.1600d $L 318.530d),
    (New-Case 'O3' 'Silicon Displacement' 0.15d `
        @(125d,105d,95d,92d,95d,99d,103d,107d,111d,115d) @(34.7d,37d,39.5d,42d,44.5d,47d,49.5d,52d,54.5d,57d) `
        @(0.490d,0.390d,0.340d,0.350d,0.360d,0.370d,0.380d,0.380d,0.380d,0.380d) `
        @(0.035d,0.034d,0.032d,0.030d,0.029d,0.028d,0.028d,0.028d,0.028d,0.028d) `
        @(0.115d,0.110d,0.100d,0.090d,0.085d,0.080d,0.075d,0.070d,0.070d,0.070d) `
        $ZeroReinvestment $BaseInterest 0.1300d $L 125.045d),
    (New-Case 'O4' 'Software Escape' 0.10d `
        @(132.2d,205d,235d,250d,260d,270d,278d,286d,295d,305d) @(30d,27d,25d,24d,24d,25d,26d,27d,28d,29d) `
        @(0.470d,0.400d,0.370d,0.370d,0.380d,0.390d,0.400d,0.405d,0.410d,0.410d) `
        @(0.035d,0.035d,0.034d,0.033d,0.032d,0.031d,0.030d,0.030d,0.030d,0.030d) `
        @(0.120d,0.110d,0.100d,0.095d,0.090d,0.085d,0.080d,0.080d,0.080d,0.080d) `
        $ZeroReinvestment $BaseInterest 0.1500d $L 247.077d),
    (New-Case 'O5' 'Financing Unwind' 0.07d `
        @(100d,82d,90d,105d,120d,135d,148d,158d,165d,171d) @(34d,37d,40d,43d,46d,49d,52d,55d,58d,61d) `
        @(0.420d,0.300d,0.320d,0.340d,0.360d,0.370d,0.380d,0.380d,0.380d,0.380d) `
        @(0.030d,0.025d,0.026d,0.027d,0.028d,0.028d,0.028d,0.028d,0.028d,0.028d) `
        @(0.140d,0.130d,0.120d,0.110d,0.100d,0.090d,0.085d,0.080d,0.080d,0.080d) `
        $UnwindReinvestment $StressInterest 0.1200d 0d 144.385d)
)

function Copy-Decimals([decimal[]]$Values) {
    [decimal[]]$Result = @()
    foreach ($Value in $Values) { $Result += $Value }
    return $Result
}

function Measure-Case {
    param([pscustomobject]$Case,[decimal]$Rate=$R,[switch]$NoBorrowing,[switch]$HoldRatios)
    [decimal[]]$Margins = Copy-Decimals $Case.Margin
    [decimal[]]$CapexRatios = Copy-Decimals $Case.Capex
    [decimal[]]$DandARatios = Copy-Decimals $DandA
    [decimal[]]$NwcRatios = Copy-Decimals $Case.Nwc
    if ($HoldRatios) {
        for ($Index=3; $Index -lt 10; $Index++) {
            $Margins[$Index]=$Margins[2]; $CapexRatios[$Index]=$CapexRatios[2]
            $DandARatios[$Index]=$DandARatios[2]; $NwcRatios[$Index]=$NwcRatios[2]
        }
    }

    [decimal]$Debt = $OpeningDebt
    [decimal]$OperatingCapital = $CorrectOpeningOperatingCapital
    [decimal]$PriorNwc = $OpeningNwc
    [decimal]$DiscountDenominator = 1d
    [decimal]$PvExplicit = 0d
    [decimal]$MaxBalanceError = 0d
    $Rows = @()

    for ($Index=0; $Index -lt 10; $Index++) {
        [decimal]$Revenue = $Case.Semi[$Index] + $Case.Software[$Index]
        [decimal]$Ebit = $Revenue * $Margins[$Index]
        [decimal]$InterestExpense = $Debt * $Case.Interest[$Index]
        [decimal]$PreTax = $Ebit - $InterestExpense
        [decimal]$TaxExpense = if ($PreTax -gt 0d) { $PreTax * $Tax[$Index] } else { 0d }
        [decimal]$NetIncome = $PreTax - $TaxExpense
        [decimal]$DepreciationAndAmortization = $Revenue * $DandARatios[$Index]
        [decimal]$CapitalExpenditures = $Revenue * $CapexRatios[$Index]
        [decimal]$EndingNwc = $Revenue * $NwcRatios[$Index]
        [decimal]$WorkingCapitalInvestment = $EndingNwc - $PriorNwc
        [decimal]$OtherInvestment = $Case.Other[$Index]
        [decimal]$OrdinaryNetInvestment = $CapitalExpenditures - $DepreciationAndAmortization + $WorkingCapitalInvestment
        [decimal]$TotalNetInvestment = $OrdinaryNetInvestment + $OtherInvestment
        [decimal]$Borrowing = 0d
        if (-not $NoBorrowing) { $Borrowing = $L*$OrdinaryNetInvestment + $Case.OtherDebtShare*$OtherInvestment }
        [decimal]$OwnerCashFlow = $NetIncome + $DepreciationAndAmortization - $CapitalExpenditures - $WorkingCapitalInvestment - $OtherInvestment + $Borrowing
        $Debt += $Borrowing
        $OperatingCapital += $TotalNetInvestment
        [decimal]$OwnersFinancing = $OperatingCapital - $Debt
        [decimal]$BalanceError = $OperatingCapital - ($Debt + $OwnersFinancing)
        if ($BalanceError -lt 0d) { $BalanceError = -$BalanceError }
        if ($BalanceError -gt $MaxBalanceError) { $MaxBalanceError = $BalanceError }
        $DiscountDenominator *= (1d + $Rate)
        [decimal]$PresentValue = $OwnerCashFlow / $DiscountDenominator
        $PvExplicit += $PresentValue
        $Rows += [pscustomobject]@{Period=$Index+1;Revenue=$Revenue;Ebit=$Ebit;NetIncome=$NetIncome;DandA=$DepreciationAndAmortization;
            Capex=$CapitalExpenditures;WorkingCapitalInvestment=$WorkingCapitalInvestment;OtherInvestment=$OtherInvestment;
            Borrowing=$Borrowing;OwnerCashFlow=$OwnerCashFlow;OperatingCapital=$OperatingCapital;Debt=$Debt;
            OwnersFinancing=$OwnersFinancing;PresentValue=$PresentValue}
        $PriorNwc = $EndingNwc
    }

    [decimal]$Revenue11 = $Rows[9].Revenue * (1d + $G)
    [decimal]$Ebit11 = $Revenue11 * $Margins[9]
    [decimal]$Nopat11 = $Ebit11 * (1d - $Tax[9])
    [decimal]$NetIncome11 = ($Ebit11 - $Debt*$Case.Interest[9]) * (1d - $Tax[9])
    [decimal]$NetInvestment11 = ($G / $Case.Roc) * $Nopat11
    [decimal]$BorrowingShare11 = if ($NoBorrowing) { 0d } else { $L }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $BorrowingShare11*$NetInvestment11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $G)
    [decimal]$PvTerminal = $TerminalValue / $DiscountDenominator
    [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$Unfloored = $EquityValue / $Shares
    [decimal]$Floored = if ($Unfloored -gt 0d) { $Unfloored } else { 0d }
    [pscustomobject]@{PerShare=$Floored;Unfloored=$Unfloored;PvExplicit=$PvExplicit;PvTerminal=$PvTerminal;
        TerminalValue=$TerminalValue;Nopat11=$Nopat11;NetInvestment11=$NetInvestment11;OwnerCashFlow11=$OwnerCashFlow11;
        MaxBalanceError=$MaxBalanceError;Rows=$Rows}
}

function F([decimal]$Value) { $Value.ToString('0.000') }

# Known arithmetic check required by policy.
[decimal]$Known = 100d / 1.10d
[decimal]$KnownError = $Known - 90.90909090909090909090909091d
if ($KnownError -lt 0d) { $KnownError = -$KnownError }
if ($KnownError -gt 0.00000000000000000000000001d) { throw 'Known calculation failed.' }
Write-Output ('KNOWN | 100/1.10={0}' -f $Known.ToString('0.000000000000'))
Write-Output ('BASELINE | revenue={0} | operating income={1} | net income={2} | accounting D&A={3} | valuation D&A excluding ROU/other difference={4} | ROU/other difference={5} | capex={6} | WC investment={7} | SBC={8}' -f `
    (F $TtmRevenue),(F $TtmOperatingIncome),(F $TtmNetIncome),(F $TtmAccountingDandA),(F $TtmValuationDandA),(F $TtmOperatingRouAndOtherDifference),(F $TtmCapex),(F $TtmWorkingCapitalInvestment),(F $TtmSbc))
Write-Output ('TTM OWNER CF | other operating investment={0} | before borrowing={1} | policy net investment={2} | policy net borrowing={3} | policy owner CF={4}' -f `
    (F $TtmOtherOperatingInvestment),(F $TtmPreBorrowingOwnerCashFlow),(F $TtmPolicyNetInvestment),(F $TtmPolicyNetBorrowing),(F $TtmPolicyOwnerCashFlow))
Write-Output ('CLASSIFICATION | model filed NWC={0} | corrected operating NWC={1} | correction={2} | corrected Q4 WC investment={3} | corrected opening operating capital={4}' -f `
    (F $ModelFiledNwc),(F $CorrectFiledOperatingNwc),(F ($CorrectFiledOperatingNwc-$ModelFiledNwc)),(F $CorrectQ4NwcInvestment),(F $CorrectOpeningOperatingCapital))

[decimal]$ProbabilitySum = 0d
[decimal]$Weighted = 0d
$AuditResults = @()
foreach ($Case in $Cases) {
    $Base = Measure-Case $Case
    $Minus = Measure-Case $Case -Rate ($R - 0.01d)
    $Plus = Measure-Case $Case -Rate ($R + 0.01d)
    $NoDebt = Measure-Case $Case -NoBorrowing
    $Held = Measure-Case $Case -HoldRatios
    [decimal]$ModelDifference = $Base.PerShare - $Case.ModeledValue
    [decimal]$TerminalCheck = $Base.NetInvestment11 - (($G/$Case.Roc)*$Base.Nopat11)
    $AuditResults += [pscustomobject]@{Id=$Case.Id;Name=$Case.Name;Probability=$Case.Probability;Modeled=$Case.ModeledValue;
        Base=$Base.PerShare;Difference=$ModelDifference;Minus=$Minus.PerShare;Plus=$Plus.PerShare;NoDebt=$NoDebt.PerShare;Held=$Held.PerShare}
    $ProbabilitySum += $Case.Probability
    $Weighted += $Case.Probability*$Base.PerShare
    Write-Output ('AUDIT {0} | modeled={1} | recomputed={2} | difference={3} | r-100bp={4} | r+100bp={5} | no borrowing={6} | held ratios={7} | max balance error={8} | terminal formula error={9}' -f `
        $Case.Id,(F $Case.ModeledValue),(F $Base.PerShare),(F $ModelDifference),(F $Minus.PerShare),(F $Plus.PerShare),(F $NoDebt.PerShare),(F $Held.PerShare), `
        $Base.MaxBalanceError.ToString('0.000000000000'),$TerminalCheck.ToString('0.000000000000'))
}

[decimal]$O6Assets = 31.500d + 14.000d + 8.000d + 70.000d
[decimal]$O6Claims = 57.167d + 25.000d + 75.000d + 5.000d
[decimal]$O6Unfloored = ($O6Assets-$O6Claims)/$Shares
[decimal]$O6Floored = if ($O6Unfloored -gt 0d) { $O6Unfloored } else { 0d }
$ProbabilitySum += 0.03d
$Weighted += 0.03d*$O6Floored
if ($ProbabilitySum -ne 1d) { throw ('Probability sum failed: {0}' -f $ProbabilitySum) }
Write-Output ('O6 | assets={0} | claims={1} | unfloored/share={2} | floored/share={3}' -f (F $O6Assets),(F $O6Claims),(F $O6Unfloored),(F $O6Floored))
Write-Output ('TOTAL | probability={0} | weighted value/share={1}' -f (F $ProbabilitySum),(F $Weighted))
