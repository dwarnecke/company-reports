# Independent refutation-stage rebuild of the COST model.
# This script does not call or dot-source 03-model-dcf.ps1.
# Units: USD millions except per-share values and explicit rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Common inputs, re-entered from filings and the stated model ----------
[decimal]$riskFree = 0.0485
[decimal]$erp = 0.0441
[decimal]$r = $riskFree + $erp
[decimal]$shares = 443.603349
[decimal]$taxRate = 0.25
[decimal]$operatingCash = 8000
[decimal]$cashYield = 0.04
[decimal]$excessAssets = 1
[decimal]$openingDebt = 6162 + 1413
[decimal]$investedCapital = 30077
[decimal]$L = $openingDebt / $investedCapital

[decimal]$baseUS = 219823
[decimal]$baseCanada = 40561
[decimal]$baseInternational = 42770
[decimal]$baseRevenue = $baseUS + $baseCanada + $baseInternational
[decimal]$openingPPE = 35633
[decimal]$openingNWC = 3959 + 19324 + 1998 - 22591 - 5641 - 3037 - 3006 - 7143

[decimal]$receivablesRatio = 3959 / $baseRevenue
[decimal]$otherCurrentAssetRatio = 1998 / $baseRevenue
[decimal]$salaryRatio = 5641 / $baseRevenue
[decimal]$rewardRatio = 3037 / $baseRevenue
[decimal]$deferredFeeRatio = 3006 / $baseRevenue
[decimal]$otherCurrentOperatingLiabilityRatio = 7143 / $baseRevenue
[decimal]$operatingLeaseAssetRatio = 2697 / $baseRevenue
[decimal]$operatingLeaseLiabilityRatio = 2606 / $baseRevenue
[decimal]$otherLongTermAssetRatio = 4133 / $baseRevenue
[decimal]$otherLongTermOperatingLiabilityRatio = 1643 / $baseRevenue

# Filed FY2026 baseline and actual debt cash flows.
[decimal]$reportedNetIncome = 9226
[decimal]$tariffEPSBenefit = 0.15
[decimal]$fy2026DilutedShares = 444.427
[decimal]$normalizedNetIncome = $reportedNetIncome - ($tariffEPSBenefit * $fy2026DilutedShares)
[decimal]$fy2026DA = 2674
[decimal]$fy2026Capex = 6435
[decimal]$fy2026WorkingCapitalInvestment = -(-1153 + 2755 + 718)
[decimal]$fy2025FinancingDebt = (75 + 5713) + (78 + 1401)
[decimal]$fy2026FinancingDebt = (2248 + 3914) + (94 + 1319)
[decimal]$fy2026ActualNetBorrowing = $fy2026FinancingDebt - $fy2025FinancingDebt
[decimal]$fy2026CashFlowDebtProxy = 553 - 577 + 496 - 69 - 91
[decimal]$fy2026OwnerCashFlow = $normalizedNetIncome + $fy2026DA - $fy2026Capex - $fy2026WorkingCapitalInvestment + $fy2026ActualNetBorrowing

function Get-P1Growth([decimal]$FY27, [decimal]$FY28) {
    return ((1 + $FY27) * (1 + (0.25 * $FY28))) - 1
}

# FY2026 12-week first-quarter total revenue divided by FY2026 total revenue,
# by reportable segment. These weights replace the model's 25% shortcut in
# the corrected annual period ending 2027-11-26.
[decimal]$q1USWeight = 48569 / $baseUS
[decimal]$q1CanadaWeight = 9073 / $baseCanada
[decimal]$q1InternationalWeight = 9665 / $baseInternational
function Get-SeasonalP1Growth([decimal]$FY27, [decimal]$FY28, [decimal]$Q1Weight) {
    return ((1 + $FY27) * (1 + ($Q1Weight * $FY28))) - 1
}

$cases = @(
    [pscustomobject]@{
        Id='O1'; Probability=[decimal]0.30; ModelValue=[decimal]406.15
        FY27US=[decimal]0.085; FY28US=[decimal]0.080; FY27Canada=[decimal]0.085; FY28Canada=[decimal]0.080; FY27International=[decimal]0.100; FY28International=[decimal]0.095
        USGrowth=[decimal[]]@((Get-P1Growth 0.085 0.080),0.080,0.075,0.070,0.065,0.060,0.055,0.050,0.045,0.040)
        CanadaGrowth=[decimal[]]@((Get-P1Growth 0.085 0.080),0.085,0.080,0.075,0.070,0.065,0.060,0.055,0.050,0.0425)
        InternationalGrowth=[decimal[]]@((Get-P1Growth 0.100 0.095),0.100,0.095,0.090,0.085,0.075,0.065,0.060,0.0525,0.045)
        OpMargin=[decimal[]]@(0.0386,0.0390,0.0394,0.0398,0.0402,0.0405,0.0408,0.0410,0.0410,0.0410)
        MerchGP=[decimal[]]@(0.1088,0.1089,0.1090,0.1091,0.1092,0.1093,0.1094,0.1095,0.1095,0.1095)
        FeeRatio=[decimal[]]@(0.0196,0.0197,0.0198,0.0199,0.0200,0.0201,0.0202,0.0203,0.0203,0.0203)
        CapexRatio=[decimal[]]@(0.0228,0.0230,0.0228,0.0225,0.0220,0.0212,0.0203,0.0194,0.0185,0.0178)
        DARatio=[decimal[]]@(0.0090,0.0093,0.0096,0.0099,0.0102,0.0105,0.0108,0.0110,0.0112,0.0114)
        InventoryRatio=[decimal[]]@(0.0635,0.0630,0.0625,0.0620,0.0615,0.0610,0.0605,0.0600,0.0595,0.0590)
        APRatio=[decimal[]]@(0.0750,0.0752,0.0754,0.0756,0.0758,0.0760,0.0762,0.0764,0.0766,0.0770)
        DebtRate=[decimal[]]@(0.0350,0.0475,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525)
        g=[decimal]0.035; R=[decimal]0.18; Moat=$true
    },
    [pscustomobject]@{
        Id='O2'; Probability=[decimal]0.50; ModelValue=[decimal]322.42
        FY27US=[decimal]0.075; FY28US=[decimal]0.062; FY27Canada=[decimal]0.075; FY28Canada=[decimal]0.065; FY27International=[decimal]0.085; FY28International=[decimal]0.075
        USGrowth=[decimal[]]@((Get-P1Growth 0.075 0.062),0.062,0.058,0.054,0.050,0.047,0.044,0.041,0.038,0.035)
        CanadaGrowth=[decimal[]]@((Get-P1Growth 0.075 0.065),0.065,0.061,0.057,0.053,0.050,0.047,0.044,0.040,0.035)
        InternationalGrowth=[decimal[]]@((Get-P1Growth 0.085 0.075),0.075,0.071,0.067,0.063,0.059,0.055,0.050,0.044,0.037)
        OpMargin=[decimal[]]@(0.0383,0.0384,0.0384,0.0383,0.0382,0.0381,0.0380,0.0379,0.0378,0.0378)
        MerchGP=[decimal[]]@(0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087)
        FeeRatio=[decimal[]]@(0.0195,0.0195,0.0195,0.0195,0.0195,0.0194,0.0194,0.0194,0.0193,0.0193)
        CapexRatio=[decimal[]]@(0.0228,0.0225,0.0218,0.0210,0.0202,0.0194,0.0186,0.0178,0.0170,0.0164)
        DARatio=[decimal[]]@(0.0090,0.0093,0.0096,0.0099,0.0102,0.0104,0.0106,0.0108,0.0110,0.0111)
        InventoryRatio=[decimal[]]@(0.0637,0.0635,0.0633,0.0631,0.0629,0.0627,0.0625,0.0623,0.0621,0.0620)
        APRatio=[decimal[]]@(0.0745,0.0746,0.0747,0.0748,0.0749,0.0750,0.0751,0.0752,0.0753,0.0755)
        DebtRate=[decimal[]]@(0.0350,0.0475,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525)
        g=[decimal]0.0325; R=[decimal]0.14; Moat=$true
    },
    [pscustomobject]@{
        Id='O3'; Probability=[decimal]0.15; ModelValue=[decimal]128.79
        FY27US=[decimal]0.055; FY28US=[decimal]0.030; FY27Canada=[decimal]0.055; FY28Canada=[decimal]0.035; FY27International=[decimal]0.060; FY28International=[decimal]0.040
        USGrowth=[decimal[]]@((Get-P1Growth 0.055 0.030),0.030,0.010,-0.010,-0.020,-0.010,0.000,0.010,0.015,0.020)
        CanadaGrowth=[decimal[]]@((Get-P1Growth 0.055 0.035),0.035,0.015,-0.005,-0.015,-0.005,0.005,0.012,0.018,0.022)
        InternationalGrowth=[decimal[]]@((Get-P1Growth 0.060 0.040),0.040,0.020,0.000,-0.010,-0.005,0.005,0.015,0.020,0.025)
        OpMargin=[decimal[]]@(0.0370,0.0350,0.0310,0.0270,0.0250,0.0245,0.0245,0.0250,0.0255,0.0260)
        MerchGP=[decimal[]]@(0.1080,0.1070,0.1055,0.1035,0.1020,0.1015,0.1015,0.1020,0.1025,0.1030)
        FeeRatio=[decimal[]]@(0.0194,0.0190,0.0185,0.0180,0.0175,0.0170,0.0167,0.0166,0.0165,0.0165)
        CapexRatio=[decimal[]]@(0.02325,0.0225,0.0215,0.0210,0.0205,0.0195,0.0185,0.0170,0.0155,0.0145)
        DARatio=[decimal[]]@(0.0090,0.0093,0.0097,0.0102,0.0107,0.0111,0.0114,0.0116,0.0117,0.0118)
        InventoryRatio=[decimal[]]@(0.0650,0.0670,0.0690,0.0710,0.0720,0.0725,0.0725,0.0720,0.0710,0.0700)
        APRatio=[decimal[]]@(0.0735,0.0725,0.0715,0.0695,0.0680,0.0675,0.0675,0.0678,0.0682,0.0685)
        DebtRate=[decimal[]]@(0.0400,0.0550,0.0625,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)
        g=[decimal]0.025; R=$r; Moat=$false
    }
)

function Invoke-IndependentValuation {
    param(
        [Parameter(Mandatory)]$Case,
        [decimal]$DiscountRate=$r,
        [decimal]$TerminalR=0,
        [decimal]$BorrowingFraction=$L,
        [bool]$HoldYear5Ratios=$false,
        [bool]$SeasonalP1=$false,
        [bool]$IncludeOtherReinvestment=$false
    )
    if ($TerminalR -eq 0) { $TerminalR = [decimal]$Case.R }
    [decimal]$us=$baseUS; [decimal]$ca=$baseCanada; [decimal]$intl=$baseInternational
    [decimal]$priorNWC=$openingNWC; [decimal]$ppe=$openingPPE; [decimal]$debt=$openingDebt
    [decimal]$priorOtherNetOperatingAssets=2697+4133-2606-1643
    [decimal]$df=1; [decimal]$oneYear=1/(1+$DiscountRate); [decimal]$pvExplicit=0
    [decimal]$maximumBalanceError=0; [decimal]$maximumEquityRollError=0; [decimal]$priorEquity=22502; $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        $j = if ($HoldYear5Ratios -and $i -ge 5) { 4 } else { $i }
        [decimal]$usGrowth = if($SeasonalP1 -and $i -eq 0){Get-SeasonalP1Growth $Case.FY27US $Case.FY28US $q1USWeight}else{[decimal]$Case.USGrowth[$i]}
        [decimal]$canadaGrowth = if($SeasonalP1 -and $i -eq 0){Get-SeasonalP1Growth $Case.FY27Canada $Case.FY28Canada $q1CanadaWeight}else{[decimal]$Case.CanadaGrowth[$i]}
        [decimal]$internationalGrowth = if($SeasonalP1 -and $i -eq 0){Get-SeasonalP1Growth $Case.FY27International $Case.FY28International $q1InternationalWeight}else{[decimal]$Case.InternationalGrowth[$i]}
        $us *= 1 + $usGrowth
        $ca *= 1 + $canadaGrowth
        $intl *= 1 + $internationalGrowth
        [decimal]$sales=$us+$ca+$intl
        [decimal]$ebit=$sales*[decimal]$Case.OpMargin[$j]
        [decimal]$interest=$debt*[decimal]$Case.DebtRate[$i]
        [decimal]$pretax=$ebit+($operatingCash*$cashYield)-$interest
        [decimal]$netIncome=$pretax*(1-$taxRate)
        [decimal]$da=$sales*[decimal]$Case.DARatio[$j]
        [decimal]$capex=$sales*[decimal]$Case.CapexRatio[$j]

        [decimal]$receivables=$sales*$receivablesRatio
        [decimal]$inventory=$sales*[decimal]$Case.InventoryRatio[$j]
        [decimal]$otherCA=$sales*$otherCurrentAssetRatio
        [decimal]$ap=$sales*[decimal]$Case.APRatio[$j]
        [decimal]$salary=$sales*$salaryRatio
        [decimal]$rewards=$sales*$rewardRatio
        [decimal]$deferredFees=$sales*$deferredFeeRatio
        [decimal]$otherCL=$sales*$otherCurrentOperatingLiabilityRatio
        [decimal]$nwc=$receivables+$inventory+$otherCA-$ap-$salary-$rewards-$deferredFees-$otherCL
        [decimal]$wcInvestment=$nwc-$priorNWC
        [decimal]$otherNetOperatingAssets=($sales*$operatingLeaseAssetRatio)+($sales*$otherLongTermAssetRatio)-($sales*$operatingLeaseLiabilityRatio)-($sales*$otherLongTermOperatingLiabilityRatio)
        [decimal]$otherReinvestment=if($IncludeOtherReinvestment){$otherNetOperatingAssets-$priorOtherNetOperatingAssets}else{0}
        [decimal]$netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$netBorrow=$BorrowingFraction*$netInvestment
        [decimal]$endingDebt=$debt+$netBorrow
        [decimal]$ownerCF=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrow

        $ppe += $capex-$da
        [decimal]$assets=$operatingCash+$receivables+$inventory+$otherCA+$ppe+($sales*$operatingLeaseAssetRatio)+($sales*$otherLongTermAssetRatio)
        [decimal]$operatingLiabilities=$ap+$salary+$rewards+$deferredFees+$otherCL+($sales*$operatingLeaseLiabilityRatio)+($sales*$otherLongTermOperatingLiabilityRatio)
        [decimal]$equity=$assets-$operatingLiabilities-$endingDebt
        [decimal]$balanceError=$assets-($operatingLiabilities+$endingDebt+$equity)
        [decimal]$equityRollError=$equity-($priorEquity+$netIncome-$ownerCF)
        [decimal]$absError=if($balanceError -lt 0){-$balanceError}else{$balanceError}
        if($absError -gt $maximumBalanceError){$maximumBalanceError=$absError}
        [decimal]$absEquityRollError=if($equityRollError -lt 0){-$equityRollError}else{$equityRollError}
        if($absEquityRollError -gt $maximumEquityRollError){$maximumEquityRollError=$absEquityRollError}

        $df *= $oneYear
        [decimal]$pv=$ownerCF*$df
        $pvExplicit += $pv
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$sales;EBIT=$ebit;NI=$netIncome;DA=$da;Capex=$capex;WCI=$wcInvestment;OtherReinvestment=$otherReinvestment;Borrow=$netBorrow;OCF=$ownerCF;PV=$pv;Debt=$endingDebt;BalanceError=$balanceError}
        $priorNWC=$nwc; $priorOtherNetOperatingAssets=$otherNetOperatingAssets; $priorEquity=$equity; $debt=$endingDebt
    }

    $year10=$rows[9]
    [decimal]$revenue11=[decimal]$year10.Revenue*(1+[decimal]$Case.g)
    [decimal]$ebit11=$revenue11*[decimal]$Case.OpMargin[9]
    if($HoldYear5Ratios){$ebit11=$revenue11*[decimal]$Case.OpMargin[4]}
    [decimal]$nopat11=$ebit11*(1-$taxRate)
    [decimal]$ni11=($ebit11+($operatingCash*$cashYield)-([decimal]$year10.Debt*[decimal]$Case.DebtRate[9]))*(1-$taxRate)
    [decimal]$terminalInvestment=([decimal]$Case.g/$TerminalR)*$nopat11
    [decimal]$terminalBorrow=$BorrowingFraction*$terminalInvestment
    [decimal]$ocf11=$ni11-$terminalInvestment+$terminalBorrow
    [decimal]$tv=$ocf11/($DiscountRate-[decimal]$Case.g)
    [decimal]$pvTV=$tv*$df
    [decimal]$equityValue=$pvExplicit+$pvTV+$excessAssets
    [decimal]$perShare=$equityValue/$shares
    [decimal]$terminalFormulaError=$terminalInvestment-(([decimal]$Case.g/$TerminalR)*$nopat11)
    return [pscustomobject]@{Rows=$rows;PVExplicit=$pvExplicit;PVTV=$pvTV;EquityValue=$equityValue;PerShare=$perShare;TerminalInvestment=$terminalInvestment;TerminalFormulaError=$terminalFormulaError;MaxBalanceError=$maximumBalanceError;MaxEquityRollError=$maximumEquityRollError}
}

# Small decimal check: two successive 10% discount factors must equal 100/121.
[decimal]$checkFactor=1/(1+[decimal]0.10)
[decimal]$checkTwoYears=1
$checkTwoYears*=$checkFactor
$checkTwoYears*=$checkFactor
[decimal]$expectedTwoYears=100/[decimal]121
[decimal]$checkDifference=$checkTwoYears-$expectedTwoYears
if($checkDifference -lt 0){$checkDifference=-$checkDifference}
if($checkDifference -gt [decimal]0.000000000000000000000000001){throw 'Known discount calculation failed.'}

[decimal]$probabilitySum=0
[decimal]$weightedValue=0
[decimal]$correctedWeightedValue=0
Write-Output ("Known decimal check: {0:N12} versus {1:N12}" -f $checkTwoYears,$expectedTwoYears)
Write-Output ("r={0:P4}; FY2026 normalized NI={1:N3}; balance-sheet net borrowing={2:N1}; cash-flow proxy={3:N1}; owner cash flow={4:N3}" -f $r,$normalizedNetIncome,$fy2026ActualNetBorrowing,$fy2026CashFlowDebtProxy,$fy2026OwnerCashFlow)

foreach($case in $cases){
    $probabilitySum += [decimal]$case.Probability
    $base=Invoke-IndependentValuation -Case $case
    [decimal]$rMinus=$r-0.01; [decimal]$rPlus=$r+0.01
    [decimal]$rForMinus=if($case.Moat){[decimal]$case.R}else{$rMinus}
    [decimal]$rForPlus=if($case.Moat){[decimal]$case.R}else{$rPlus}
    $minus=Invoke-IndependentValuation -Case $case -DiscountRate $rMinus -TerminalR $rForMinus
    $plus=Invoke-IndependentValuation -Case $case -DiscountRate $rPlus -TerminalR $rForPlus
    $noBorrow=Invoke-IndependentValuation -Case $case -BorrowingFraction 0
    $held=Invoke-IndependentValuation -Case $case -HoldYear5Ratios $true
    $seasonal=Invoke-IndependentValuation -Case $case -SeasonalP1 $true
    $corrected=Invoke-IndependentValuation -Case $case -SeasonalP1 $true -IncludeOtherReinvestment $true
    $correctedMinus=Invoke-IndependentValuation -Case $case -DiscountRate $rMinus -TerminalR $rForMinus -SeasonalP1 $true -IncludeOtherReinvestment $true
    $correctedPlus=Invoke-IndependentValuation -Case $case -DiscountRate $rPlus -TerminalR $rForPlus -SeasonalP1 $true -IncludeOtherReinvestment $true
    $correctedNoBorrow=Invoke-IndependentValuation -Case $case -BorrowingFraction 0 -SeasonalP1 $true -IncludeOtherReinvestment $true
    $correctedHeld=Invoke-IndependentValuation -Case $case -HoldYear5Ratios $true -SeasonalP1 $true -IncludeOtherReinvestment $true
    $weightedValue += [decimal]$case.Probability*$base.PerShare
    $correctedWeightedValue += [decimal]$case.Probability*$corrected.PerShare
    Write-Output (("{0}: model={1:N2}; recomputed={2:N6}; delta={3:N6}; r-100={4:N2}; r+100={5:N2}; no-borrow={6:N2}; held={7:N2}; P1 revenue={8:N1}; max BS error={9}; max equity-roll error={10:N1}; terminal formula error={11}") -f $case.Id,$case.ModelValue,$base.PerShare,($base.PerShare-$case.ModelValue),$minus.PerShare,$plus.PerShare,$noBorrow.PerShare,$held.PerShare,$base.Rows[0].Revenue,$base.MaxBalanceError,$base.MaxEquityRollError,$base.TerminalFormulaError)
    Write-Output (("{0} seasonal only: value={1:N6}; effect={2:N6}; P1 revenue={3:N1}; P1 effect={4:N1}") -f $case.Id,$seasonal.PerShare,($seasonal.PerShare-$base.PerShare),$seasonal.Rows[0].Revenue,($seasonal.Rows[0].Revenue-$base.Rows[0].Revenue))
    Write-Output (("{0} fully corrected: value={1:N6}; cumulative effect={2:N6}; other reinvestment effect={3:N6}; r-100={4:N2}; r+100={5:N2}; no-borrow={6:N2}; held={7:N2}; P1 other reinvestment={8:N1}; explicit PV={9:N1}; terminal PV={10:N1}; P11 net investment={11:N1}; max equity-roll error={12}") -f $case.Id,$corrected.PerShare,($corrected.PerShare-$base.PerShare),($corrected.PerShare-$seasonal.PerShare),$correctedMinus.PerShare,$correctedPlus.PerShare,$correctedNoBorrow.PerShare,$correctedHeld.PerShare,$corrected.Rows[0].OtherReinvestment,$corrected.PVExplicit,$corrected.PVTV,$corrected.TerminalInvestment,$corrected.MaxEquityRollError)
}

# O4 recovery, independently rebuilt.
[decimal]$o4Gross=(21301-13300)+(3959*0.90)+(19324*0.65)+(1998*0.25)+(35633*0.60)+(2697*0)+(4133*0.20)
[decimal]$o4Unfloored=$o4Gross-($o4Gross*0.10)-53242
[decimal]$o4UnflooredPerShare=$o4Unfloored/$shares
[decimal]$o4Floored=if($o4UnflooredPerShare -gt 0){$o4UnflooredPerShare}else{0}
$weightedValue += [decimal]0.05*$o4Floored
$correctedWeightedValue += [decimal]0.05*$o4Floored
$probabilitySum += [decimal]0.05
Write-Output ("O4: gross={0:N3}; unfloored/share={1:N6}; floored/share={2:N2}" -f $o4Gross,$o4UnflooredPerShare,$o4Floored)
Write-Output ("Probability sum={0:N2}; recomputed weighted value={1:N6}" -f $probabilitySum,$weightedValue)
Write-Output ("Corrected weighted value={0:N6}; correction effect={1:N6}" -f $correctedWeightedValue,($correctedWeightedValue-$weightedValue))
if($probabilitySum -ne 1){throw 'Probabilities do not sum to one.'}
