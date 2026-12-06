# Klarna refute-stage independent valuation recomputation.
# USD millions except per-share values and rates. All monetary arithmetic is [decimal].
# The schedules are rebuilt from the model stage's stated drivers; this script does not import its results.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: market and capital structure.
[decimal]$treasuryModel = 0.0492       # 2026-11-23, used by the model stage.
[decimal]$treasuryCorrected = 0.0491   # 2026-11-24, now shown by Treasury for the valuation date.
[decimal]$erp = 0.0441                 # Damodaran, 2026-11-01, TTM adjusted-payout implied ERP.
[decimal]$rModel = $treasuryModel + $erp
[decimal]$rCorrected = $treasuryCorrected + $erp
[decimal]$shares = 386.040853
[decimal]$excessAssets = 0
[decimal]$openingInvestedCapital = 3328
[decimal]$openingDebt = 965
[decimal]$debtShare = $openingDebt / $openingInvestedCapital
[decimal]$openingNetFixedAssets = 347
[decimal]$openingWorkingCapital = 41.45
[decimal]$openingOtherCapital = $openingInvestedCapital - $openingNetFixedAssets - $openingWorkingCapital
[decimal]$openingNol = 2100
[decimal]$normalTax = 0.24
[decimal]$taxFloorOnRevenue = 0.005
[decimal]$taxWhileNol = 0.15

# Inputs: period-one bridge. Period one is 2026-11-24 through 2027-11-24.
[decimal]$q4Fraction = 37 / 92
[decimal]$fy2027Fraction = 328 / 365
[decimal]$q4Transaction = 712
[decimal]$q4Gains = 60
[decimal]$q4Interest = 285
[decimal]$fy2026Transaction = 2061 + $q4Transaction
[decimal]$fy2026Gains = 179 + $q4Gains
[decimal]$fy2026Interest = 823 + $q4Interest

# Inputs: resolution case.
[decimal]$resolutionAssets = 18939
[decimal]$resolutionLiabilities = 16345
[decimal]$resolutionNci = 231
[decimal]$resolutionRecoveryRate = 0.90
[decimal]$resolutionCostRate = 0.03

# Decimal arithmetic sanity check.
[decimal]$known = 100 / (1 + [decimal]0.10)
if ([decimal]::Round($known, 6) -ne [decimal]90.909091) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Known decimal check: 100 / 1.10 = 90.909091 (PASS)'

function D([string]$Text) { [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$Text) {
    [decimal[]]$Values = @()
    foreach ($Item in $Text) { $Values += D $Item }
    $Values
}
function MaxD([decimal]$Left, [decimal]$Right) { if ($Left -gt $Right) { $Left } else { $Right } }
function MinD([decimal]$Left, [decimal]$Right) { if ($Left -lt $Right) { $Left } else { $Right } }
function AbsD([decimal]$Value) { if ($Value -lt 0) { -$Value } else { $Value } }

function New-Case {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [string[]]$Fy2027Growth, [string[]]$TransactionGrowth, [string[]]$GainsGrowth, [string[]]$InterestGrowth,
        [string[]]$ContributionRatio, [string[]]$CashOpexRatio, [string[]]$DaRatio, [string[]]$SbcRatio,
        [string[]]$CapexRatio, [string[]]$WorkingCapitalRatio, [string[]]$InvestedCapitalRatio,
        [string[]]$OperatingLiabilityRatio, [string[]]$ConsumerReceivableRatio,
        [decimal]$FinanceRate, [decimal]$TerminalGrowth, [decimal]$TerminalReturn,
        [bool]$TerminalMoat, [bool]$Constrained
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Fy2027Growth=A $Fy2027Growth; TransactionGrowth=A $TransactionGrowth; GainsGrowth=A $GainsGrowth; InterestGrowth=A $InterestGrowth
        ContributionRatio=A $ContributionRatio; CashOpexRatio=A $CashOpexRatio; DaRatio=A $DaRatio; SbcRatio=A $SbcRatio
        CapexRatio=A $CapexRatio; WorkingCapitalRatio=A $WorkingCapitalRatio; InvestedCapitalRatio=A $InvestedCapitalRatio
        OperatingLiabilityRatio=A $OperatingLiabilityRatio; ConsumerReceivableRatio=A $ConsumerReceivableRatio
        FinanceRate=$FinanceRate; TerminalGrowth=$TerminalGrowth; TerminalReturn=$TerminalReturn
        TerminalMoat=$TerminalMoat; Constrained=$Constrained
    }
}

$cases = @(
    (New-Case -Id 'O1' -Name 'Network compounds' -Probability (D '0.30') `
        -Fy2027Growth @('0.14','0.15','0.25') `
        -TransactionGrowth @('0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.052','0.045') `
        -GainsGrowth @('0.10','0.08','0.07','0.06','0.05','0.045','0.04','0.038','0.035') `
        -InterestGrowth @('0.20','0.17','0.14','0.12','0.10','0.08','0.07','0.06','0.05') `
        -ContributionRatio @('0.415','0.425','0.435','0.445','0.453','0.460','0.465','0.470','0.473','0.475') `
        -CashOpexRatio @('0.305','0.300','0.295','0.290','0.286','0.282','0.280','0.278','0.275','0.275') `
        -DaRatio @('0.022','0.022','0.021','0.021','0.021','0.020','0.020','0.020','0.020','0.020') `
        -SbcRatio @('0.035','0.034','0.033','0.032','0.031','0.031','0.030','0.030','0.030','0.030') `
        -CapexRatio @('0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.019','0.020') `
        -WorkingCapitalRatio @('0.015','0.0125','0.010','0.009','0.008','0.007','0.006','0.0055','0.005','0.005') `
        -InvestedCapitalRatio @('0.75','0.70','0.67','0.64','0.62','0.60','0.585','0.57','0.56','0.55') `
        -OperatingLiabilityRatio @('3.50','3.35','3.20','3.05','2.90','2.78','2.68','2.60','2.52','2.45') `
        -ConsumerReceivableRatio @('2.20','2.10','2.00','1.90','1.80','1.72','1.65','1.60','1.55','1.50') `
        -FinanceRate (D '0.065') -TerminalGrowth (D '0.035') -TerminalReturn (D '0.14') -TerminalMoat $true -Constrained $false),
    (New-Case -Id 'O2' -Name 'Competitive utility' -Probability (D '0.45') `
        -Fy2027Growth @('0.08','0.00','0.12') `
        -TransactionGrowth @('0.075','0.070','0.065','0.060','0.055','0.050','0.045','0.040','0.035') `
        -GainsGrowth @('0.00','-0.02','-0.02','-0.01','0.00','0.01','0.02','0.025','0.03') `
        -InterestGrowth @('0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035') `
        -ContributionRatio @('0.405','0.410','0.415','0.420','0.423','0.426','0.428','0.430','0.430','0.430') `
        -CashOpexRatio @('0.315','0.313','0.310','0.308','0.306','0.304','0.302','0.300','0.300','0.300') `
        -DaRatio @('0.022','0.022','0.021','0.021','0.021','0.020','0.020','0.020','0.020','0.020') `
        -SbcRatio @('0.035','0.034','0.033','0.032','0.031','0.031','0.030','0.030','0.030','0.030') `
        -CapexRatio @('0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.019','0.020') `
        -WorkingCapitalRatio @('0.015','0.015','0.015','0.014','0.013','0.012','0.011','0.010','0.010','0.010') `
        -InvestedCapitalRatio @('0.78','0.77','0.76','0.75','0.74','0.73','0.72','0.71','0.70','0.70') `
        -OperatingLiabilityRatio @('3.60','3.50','3.40','3.30','3.20','3.10','3.05','3.00','2.95','2.90') `
        -ConsumerReceivableRatio @('2.30','2.25','2.20','2.15','2.10','2.05','2.00','1.95','1.85','1.80') `
        -FinanceRate (D '0.075') -TerminalGrowth (D '0.030') -TerminalReturn 0 -TerminalMoat $false -Constrained $false),
    (New-Case -Id 'O3' -Name 'Credit retrenchment' -Probability (D '0.20') `
        -Fy2027Growth @('-0.05','-0.40','-0.15') `
        -TransactionGrowth @('-0.05','0.00','0.02','0.03','0.03','0.03','0.028','0.025','0.022') `
        -GainsGrowth @('-0.30','-0.10','-0.05','0.00','0.01','0.02','0.02','0.02','0.02') `
        -InterestGrowth @('-0.15','-0.05','0.00','0.02','0.03','0.03','0.03','0.025','0.025') `
        -ContributionRatio @('0.300','0.315','0.340','0.360','0.375','0.385','0.390','0.395','0.395','0.395') `
        -CashOpexRatio @('0.350','0.340','0.330','0.325','0.320','0.318','0.315','0.315','0.315','0.315') `
        -DaRatio @('0.022','0.022','0.021','0.021','0.021','0.020','0.020','0.020','0.020','0.020') `
        -SbcRatio @('0.040','0.038','0.035','0.033','0.032','0.031','0.030','0.030','0.030','0.030') `
        -CapexRatio @('0.005','0.005','0.005','0.008','0.010','0.012','0.014','0.016','0.018','0.020') `
        -WorkingCapitalRatio @('0.030','0.030','0.025','0.025','0.024','0.023','0.022','0.021','0.020','0.020') `
        -InvestedCapitalRatio @('0.70','0.60','0.52','0.48','0.46','0.45','0.45','0.45','0.45','0.45') `
        -OperatingLiabilityRatio @('3.00','2.60','2.30','2.10','1.95','1.85','1.80','1.75','1.70','1.65') `
        -ConsumerReceivableRatio @('1.70','1.45','1.30','1.20','1.15','1.10','1.08','1.05','1.02','1.00') `
        -FinanceRate (D '0.10') -TerminalGrowth (D '0.020') -TerminalReturn 0 -TerminalMoat $false -Constrained $true)
)

function Get-Tax {
    param([decimal]$Revenue, [decimal]$PreTax, [decimal]$Nol)
    [decimal]$Used = 0
    [decimal]$Tax = $Revenue * $taxFloorOnRevenue
    if ($PreTax -gt 0) {
        $Used = MinD $PreTax $Nol
        [decimal]$Outside = $PreTax - $Used
        [decimal]$Candidate = ($PreTax * $taxWhileNol) + ($Outside * ($normalTax - $taxWhileNol))
        $Tax = MaxD $Tax $Candidate
    }
    [pscustomobject]@{ Tax=$Tax; ClosingNol=$Nol-$Used }
}

function Invoke-IndependentDcf {
    param([pscustomobject]$Case, [decimal]$DiscountRate, [bool]$NoNewBorrowing, [bool]$HoldPreFade)

    [decimal]$Transaction = ($q4Transaction * $q4Fraction) + (($fy2026Transaction * (1 + $Case.Fy2027Growth[0])) * $fy2027Fraction)
    [decimal]$Gains = ($q4Gains * $q4Fraction) + (($fy2026Gains * (1 + $Case.Fy2027Growth[1])) * $fy2027Fraction)
    [decimal]$Interest = ($q4Interest * $q4Fraction) + (($fy2026Interest * (1 + $Case.Fy2027Growth[2])) * $fy2027Fraction)
    [decimal]$Debt = $openingDebt
    [decimal]$InvestedCapital = $openingInvestedCapital
    [decimal]$NetFixedAssets = $openingNetFixedAssets
    [decimal]$WorkingCapital = $openingWorkingCapital
    [decimal]$OtherCapital = $openingOtherCapital
    [decimal]$Nol = $openingNol
    [decimal]$DiscountFactor = 1
    [decimal]$PvExplicit = 0
    [object[]]$Rows = @()

    for ($Period=1; $Period -le 10; $Period++) {
        [int]$i = $Period - 1
        if ($Period -gt 1) {
            $Transaction *= 1 + $Case.TransactionGrowth[$i-1]
            $Gains *= 1 + $Case.GainsGrowth[$i-1]
            $Interest *= 1 + $Case.InterestGrowth[$i-1]
        }
        [decimal]$Revenue = $Transaction + $Gains + $Interest
        [int]$ri = $i
        if ($HoldPreFade -and $Period -ge 4) { $ri = 2 }

        [decimal]$Contribution = $Revenue * $Case.ContributionRatio[$ri]
        [decimal]$CashOpex = $Revenue * $Case.CashOpexRatio[$ri]
        [decimal]$Da = $Revenue * $Case.DaRatio[$ri]
        [decimal]$Sbc = $Revenue * $Case.SbcRatio[$ri]
        [decimal]$OperatingIncome = $Contribution - $CashOpex - $Da - $Sbc
        [decimal]$FinanceCost = $Debt * $Case.FinanceRate
        [decimal]$PreTax = $OperatingIncome - $FinanceCost
        $TaxResult = Get-Tax -Revenue $Revenue -PreTax $PreTax -Nol $Nol
        [decimal]$Tax = $TaxResult.Tax
        $Nol = $TaxResult.ClosingNol
        [decimal]$NetIncome = $PreTax - $Tax

        [decimal]$Capex = $Revenue * $Case.CapexRatio[$ri]
        [decimal]$NewWorkingCapital = $Revenue * $Case.WorkingCapitalRatio[$ri]
        [decimal]$WorkingCapitalInvestment = $NewWorkingCapital - $WorkingCapital
        [decimal]$NewNetFixedAssets = $NetFixedAssets + $Capex - $Da
        [decimal]$NewInvestedCapital = $Revenue * $Case.InvestedCapitalRatio[$i]
        [decimal]$NewOtherCapital = $NewInvestedCapital - $NewNetFixedAssets - $NewWorkingCapital
        [decimal]$OtherReinvestment = $NewOtherCapital - $OtherCapital
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $OtherReinvestment

        [decimal]$NetBorrowing = $debtShare * $NetInvestment
        if (($NoNewBorrowing -or $Case.Constrained) -and $NetBorrowing -gt 0) { $NetBorrowing = 0 }
        if (($Debt + $NetBorrowing) -lt 0) { $NetBorrowing = -$Debt }
        [decimal]$NewDebt = $Debt + $NetBorrowing
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        [decimal]$OperatingLiabilities = $Revenue * $Case.OperatingLiabilityRatio[$i]
        [decimal]$OperatingAssets = $OperatingLiabilities + $NewInvestedCapital
        [decimal]$CommonEquity = $NewInvestedCapital - $NewDebt
        [decimal]$BalanceError = $OperatingAssets - ($OperatingLiabilities + $NewDebt + $CommonEquity)
        [decimal]$RollError = $NetInvestment - ($NewInvestedCapital - $InvestedCapital)
        if ((AbsD $BalanceError) -gt (D '0.000001')) { throw "$($Case.Id) period $Period balance error" }
        if ((AbsD $RollError) -gt (D '0.000001')) { throw "$($Case.Id) period $Period roll error" }

        $DiscountFactor /= 1 + $DiscountRate
        [decimal]$Pv = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $Pv
        $Rows += [pscustomobject]@{
            Period=$Period; Revenue=$Revenue; OperatingIncome=$OperatingIncome; OperatingMargin=$OperatingIncome/$Revenue
            NetIncome=$NetIncome; Da=$Da; Capex=$Capex; WorkingCapitalInvestment=$WorkingCapitalInvestment
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCashFlow=$OwnerCashFlow; Pv=$Pv; InvestedCapital=$NewInvestedCapital; Debt=$NewDebt
            OperatingAssets=$OperatingAssets; OperatingLiabilities=$OperatingLiabilities; CommonEquity=$CommonEquity
            BalanceError=$BalanceError; RollError=$RollError
        }

        $Debt=$NewDebt; $InvestedCapital=$NewInvestedCapital; $NetFixedAssets=$NewNetFixedAssets
        $WorkingCapital=$NewWorkingCapital; $OtherCapital=$NewOtherCapital
    }

    $P10 = $Rows[9]
    [decimal]$R = $DiscountRate
    if ($Case.TerminalMoat) { $R = $Case.TerminalReturn }
    [decimal]$P11Revenue = $P10.Revenue * (1 + $Case.TerminalGrowth)
    [decimal]$P11OperatingIncome = $P11Revenue * $P10.OperatingMargin
    [decimal]$P11Nopat = $P11OperatingIncome * (1 - $normalTax)
    [decimal]$P11FinanceCost = $P10.Debt * $Case.FinanceRate
    [decimal]$P11PreTax = $P11OperatingIncome - $P11FinanceCost
    [decimal]$P11Tax = MaxD ($P11Revenue * $taxFloorOnRevenue) ($P11PreTax * $normalTax)
    [decimal]$P11NetIncome = $P11PreTax - $P11Tax
    [decimal]$P11NetInvestment = ($Case.TerminalGrowth / $R) * $P11Nopat
    [decimal]$P11NetBorrowing = $debtShare * $P11NetInvestment
    if (($NoNewBorrowing -or $Case.Constrained) -and $P11NetBorrowing -gt 0) { $P11NetBorrowing = 0 }
    [decimal]$P11OwnerCashFlow = $P11NetIncome - $P11NetInvestment + $P11NetBorrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($DiscountRate - $Case.TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactor
    [decimal]$Unfloored = ($PvExplicit + $PvTerminal + $excessAssets) / $shares
    [decimal]$Floored = MaxD 0 $Unfloored
    [pscustomobject]@{
        Rows=$Rows; PvExplicit=$PvExplicit; R=$R; P11Nopat=$P11Nopat; ReinvestmentShare=$Case.TerminalGrowth/$R
        P11NetInvestment=$P11NetInvestment; P11NetBorrowing=$P11NetBorrowing; P11OwnerCashFlow=$P11OwnerCashFlow
        TerminalValue=$TerminalValue; PvTerminal=$PvTerminal; Unfloored=$Unfloored; PerShare=$Floored
    }
}

# Recompute research baseline directly from filed annual and nine-month values.
[decimal]$ttmRevenue = 3509 + 3063 - 2427
[decimal]$ttmOperatingIncome = -230 + -9 - (-218)
[decimal]$ttmNetIncomeTotal = -273 + -55 - (-246)
[decimal]$ttmNetIncomeCommon = -294 + -72 - (-247)
[decimal]$ttmDa = 125 + 64 - 102
[decimal]$ttmSbc = 156 + 120 - 125 # Expense; 2025 YTD cost was 124, plus 1 recorded as a revenue reduction.
[decimal]$ttmCapex = (3 + 1 - 1) + (27 + 25 - 21)
[decimal]$ttmWcInvestment = 1223
[decimal]$ttmOtherReinvestment = 4444
[decimal]$sep2025FinancingClaims = 319 + 182 + 53 + 171
[decimal]$sep2026FinancingClaims = 457 + 177 + 100 + 231
[decimal]$ttmNetBorrowing = $sep2026FinancingClaims - $sep2025FinancingClaims
[decimal]$ttmOwnerCashFlowMechanical = $ttmNetIncomeCommon + $ttmDa - $ttmCapex - $ttmWcInvestment - $ttmOtherReinvestment + $ttmNetBorrowing

[decimal]$probabilitySum = 0.05 # O4 bank resolution.
foreach ($Case in $cases) { $probabilitySum += $Case.Probability }
$modelPublished = @{ O1=(D '23.24'); O2=(D '5.96'); O3=(D '0.22'); O4=(D '0.00') }
$runs = @{}
foreach ($Case in $cases) {
    $AtModelR = Invoke-IndependentDcf -Case $Case -DiscountRate $rModel -NoNewBorrowing $false -HoldPreFade $false
    $RateOnly = Invoke-IndependentDcf -Case $Case -DiscountRate $rCorrected -NoNewBorrowing $false -HoldPreFade $false
    # Refute correction: O1 has no established present moat that can support R above r.
    $CorrectedCase = $Case.PSObject.Copy()
    if ($Case.Id -eq 'O1') { $CorrectedCase.TerminalMoat = $false }
    $Base = Invoke-IndependentDcf -Case $CorrectedCase -DiscountRate $rCorrected -NoNewBorrowing $false -HoldPreFade $false
    $Minus = Invoke-IndependentDcf -Case $CorrectedCase -DiscountRate ($rCorrected-0.01) -NoNewBorrowing $false -HoldPreFade $false
    $Plus = Invoke-IndependentDcf -Case $CorrectedCase -DiscountRate ($rCorrected+0.01) -NoNewBorrowing $false -HoldPreFade $false
    $NoBorrow = Invoke-IndependentDcf -Case $CorrectedCase -DiscountRate $rCorrected -NoNewBorrowing $true -HoldPreFade $false
    $Held = Invoke-IndependentDcf -Case $CorrectedCase -DiscountRate $rCorrected -NoNewBorrowing $false -HoldPreFade $true
    $runs[$Case.Id] = [pscustomobject]@{ AtModelR=$AtModelR; RateOnly=$RateOnly; Base=$Base; Minus=$Minus; Plus=$Plus; NoBorrow=$NoBorrow; Held=$Held }
}
[decimal]$resolutionUnfloored = (($resolutionAssets*$resolutionRecoveryRate)-$resolutionLiabilities-$resolutionNci-($resolutionAssets*$resolutionCostRate))/$shares
[decimal]$resolutionFloored = MaxD 0 $resolutionUnfloored

Write-Output ''
Write-Output 'BASELINE'
Write-Output ("Revenue={0}|OperatingIncome={1}|NetIncomeTotal={2}|NetIncomeCommon={3}|DA={4}|SBC={5}|Capex={6}|WCInvestment={7}|OtherReinvestment={8}|NetBorrowing={9}|MechanicalOwnerCF={10}" -f `
    $ttmRevenue,$ttmOperatingIncome,$ttmNetIncomeTotal,$ttmNetIncomeCommon,$ttmDa,$ttmSbc,$ttmCapex,$ttmWcInvestment,$ttmOtherReinvestment,$ttmNetBorrowing,$ttmOwnerCashFlowMechanical)
Write-Output ("RATES|Model={0}|Corrected={1}|ProbabilitySum={2}|L={3}" -f $rModel,$rCorrected,$probabilitySum,$debtShare)

Write-Output ''
Write-Output 'RECOMPUTATION'
Write-Output 'ID|Published|IndependentAtModelR|RateOnly|Corrected|DifferenceFromPublished|P1Revenue|P1OwnerCF|P10Revenue|P10Margin|P10NetInvestment|P11NetInvestment|TerminalValue|Unfloored'
foreach ($Case in $cases) {
    $Old = $runs[$Case.Id].AtModelR
    $New = $runs[$Case.Id].Base
    Write-Output ("{0}|{1:F2}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F3}|{7:F3}|{8:F3}|{9:P4}|{10:F3}|{11:F3}|{12:F3}|{13:F6}" -f `
        $Case.Id,$modelPublished[$Case.Id],$Old.PerShare,$runs[$Case.Id].RateOnly.PerShare,$New.PerShare,($New.PerShare-$modelPublished[$Case.Id]),$New.Rows[0].Revenue,$New.Rows[0].OwnerCashFlow,$New.Rows[9].Revenue,$New.Rows[9].OperatingMargin,$New.Rows[9].NetInvestment,$New.P11NetInvestment,$New.TerminalValue,$New.Unfloored)
}
Write-Output ("O4|{0:F2}|{0:F6}|{0:F6}|{0:F6}|{1:F6}|NA|NA|NA|NA|NA|NA|NA|{2:F6}" -f $resolutionFloored,($resolutionFloored-$modelPublished.O4),$resolutionUnfloored)

Write-Output ''
Write-Output 'CORRECTED SENSITIVITIES'
Write-Output 'ID|Minus100bp|Plus100bp|NoNewBorrowing|HeldPreFadeRatios'
foreach ($Case in $cases) {
    $Run=$runs[$Case.Id]
    Write-Output ("{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}" -f $Case.Id,$Run.Minus.PerShare,$Run.Plus.PerShare,$Run.NoBorrow.PerShare,$Run.Held.PerShare)
}
Write-Output ("O4|{0:F6}|{0:F6}|{0:F6}|{0:F6}" -f $resolutionFloored)

Write-Output ''
Write-Output 'CORRECTED TERMINAL DETAILS'
Write-Output 'ID|PVExplicit|R|ReinvestmentShare|P11NOPAT|P11NetInvestment|P11NetBorrowing|P11OwnerCF|TerminalValue|PVTerminal|EquityValue'
foreach ($Case in $cases) {
    $New=$runs[$Case.Id].Base
    [decimal]$EquityValue=$New.PvExplicit+$New.PvTerminal+$excessAssets
    Write-Output ("{0}|{1:F6}|{2:P6}|{3:P6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F6}|{10:F6}" -f `
        $Case.Id,$New.PvExplicit,$New.R,$New.ReinvestmentShare,$New.P11Nopat,$New.P11NetInvestment,$New.P11NetBorrowing,$New.P11OwnerCashFlow,$New.TerminalValue,$New.PvTerminal,$EquityValue)
}

[decimal]$weightedBefore = (D '0.30')*$modelPublished.O1 + (D '0.45')*$modelPublished.O2 + (D '0.20')*$modelPublished.O3
[decimal]$weightedAfter = 0
foreach ($Case in $cases) { $weightedAfter += $Case.Probability*$runs[$Case.Id].Base.PerShare }
Write-Output ''
Write-Output ("WEIGHTED|BeforePublished={0:F6}|AfterCorrected={1:F6}|Effect={2:F6}" -f $weightedBefore,$weightedAfter,($weightedAfter-$weightedBefore))
Write-Output ("ISOLATED|R1_rate_O1={0:F6}|R1_rate_O2={1:F6}|R1_rate_O3={2:F6}|R2_moat_O1={3:F6}" -f `
    ($runs.O1.RateOnly.PerShare-$runs.O1.AtModelR.PerShare),($runs.O2.RateOnly.PerShare-$runs.O2.AtModelR.PerShare),($runs.O3.RateOnly.PerShare-$runs.O3.AtModelR.PerShare),($runs.O1.Base.PerShare-$runs.O1.RateOnly.PerShare))
