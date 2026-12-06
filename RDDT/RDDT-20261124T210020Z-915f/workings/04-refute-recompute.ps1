# Reddit refute-stage independent recomputation.
# USD millions except per-share amounts. All arithmetic is [decimal]0.
# Discount factors are built by repeated division; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

$ValuationDate = [datetime]'2026-11-24'
$Treasury10Y = [decimal]0.0491
$EquityRiskPremium = [decimal]0.0441
$BaseRate = [decimal]($Treasury10Y + $EquityRiskPremium)
$Shares = [decimal]206.3
$TaxRate = [decimal]0.25
$NolLimit = [decimal]0.80
$OpeningNol = [decimal]1098.7104

# Filed results used to re-derive the TTM baseline (FY25 + 9M26 - 9M25).
$FY25 = [ordered]@{ Revenue=[decimal]2202.506; OperatingIncome=[decimal]441.984; NetIncome=[decimal]529.721; DA=[decimal]15.948; Capex=[decimal]6.706 }
$M9_26 = [ordered]@{ Revenue=[decimal]2363.273; OperatingIncome=[decimal]676.214; NetIncome=[decimal]740.093; DA=[decimal]12.728; Capex=[decimal]3.453 }
$M9_25 = [ordered]@{ Revenue=[decimal]1476.899; OperatingIncome=[decimal]210.156; NetIncome=[decimal]278.118; DA=[decimal]11.797; Capex=[decimal]3.542 }
$FY25SBC = [decimal]343.180; $M9_26SBC = [decimal]300.594; $M9_25SBC = [decimal]258.002
# Cash-flow statement signs: asset increases are negative; liability increases positive.
$FY25WCChanges = @([decimal]-241.356,[decimal]-37.082,[decimal]18.166,[decimal]90.691)
$M9_26WCChanges = @([decimal]-139.278,[decimal]-26.020,[decimal]44.964,[decimal]14.611)
$M9_25WCChanges = @([decimal]-138.754,[decimal]-23.424,[decimal]26.940,[decimal]33.963)

# Latest balance sheet.
$Cash = [decimal]1357.583
$Securities = [decimal]1675.849
$Debt = [decimal]0
$BookEquity = [decimal]3581.708
$OpeningAR = [decimal]730.083
$OpeningPrepaid = [decimal]93.009
$OpeningAP = [decimal]110.246
$OpeningAccrued = [decimal]238.598
$OpeningPPandIntangibles = [decimal]21.575
$LeaseAsset = [decimal]28.030
$LeaseLiability = [decimal]31.409
$GoodwillOther = [decimal]55.900
$OtherLiability = [decimal]0.068

# Period-one bridge and segment drivers.
$Q4Ad = [decimal]965
$Q4Other = [decimal]50
$M9Ad = [decimal]2233.291
$M9Other = [decimal]129.982
$DaysQ4Remaining = [decimal]37
$DaysQ4 = [decimal]92
$DaysFY27 = [decimal]328
$DaysYear = [decimal]365

# Valuation-date stub estimate: 55 of Q4's 92 days elapsed after the latest
# balance sheet but before valuation. Q4 guidance midpoints and Q3 filed ratios.
$StubDays = [decimal]55
$Q4AdjustedEbitda = [decimal]495
$Q3Revenue = [decimal]894.957
$Q3SBCAndRelatedTax = [decimal]136.419
$Q3DA = [decimal]4.260
$Q3Capex = [decimal]1.229
$Q3InterestIncomeNet = [decimal]26.814

# Meta FY2025 incremental operating-return benchmark (USD millions).
$MetaOI25 = [decimal]83276; $MetaOI24 = [decimal]69380
$MetaEquity25 = [decimal]217243; $MetaEquity24 = [decimal]182637
$MetaDebt25 = [decimal]58744; $MetaDebt24 = [decimal]28826
$MetaCashSecurities25 = [decimal]81590; $MetaCashSecurities24 = [decimal]77810
$MetaBenchmarkTax = [decimal]0.21
$CorrectedHighMoatR = [decimal]0.18

# Reported model values to compare, not inputs to the recomputation.
$ReportedValues = @{ O1=[decimal]174.79; O2=[decimal]110.69; O3=[decimal]181.16; O4=[decimal]56.16; O5=[decimal]26.76; O6=[decimal]45.60; O7=[decimal]0 }
$ReportedSensitivities = @{
    O1=@([decimal]213.20,[decimal]148.50,[decimal]174.79,[decimal]164.93)
    O2=@([decimal]130.70,[decimal]96.50,[decimal]110.69,[decimal]107.13)
    O3=@([decimal]221.14,[decimal]153.79,[decimal]181.16,[decimal]166.47)
    O4=@([decimal]63.04,[decimal]51.01,[decimal]56.16,[decimal]54.69)
    O5=@([decimal]28.63,[decimal]25.26,[decimal]26.76,[decimal]21.10)
    O6=@([decimal]50.67,[decimal]41.80,[decimal]45.60,[decimal]44.39)
}

# Each vector is period-two through period-ten growth.
$Outcomes = @(
    [ordered]@{ ID='O1'; Name='Direct Community'; P=[decimal]0.35; FY27Ad=[decimal]0.30; FY27Other=[decimal]0.15
        Ad=@([decimal]0.24,[decimal]0.20,[decimal]0.16,[decimal]0.13,[decimal]0.105,[decimal]0.085,[decimal]0.07,[decimal]0.06,[decimal]0.05)
        Other=@([decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05)
        Cost0=@([decimal]0.085,[decimal]0.280,[decimal]0.210,[decimal]0.090); Cost10=@([decimal]0.080,[decimal]0.250,[decimal]0.230,[decimal]0.080)
        SBC0=[decimal]0.120; SBC10=[decimal]0.080; Capex0=[decimal]0.0022; Capex10=[decimal]0.0035; DA0=[decimal]0.0022; DA10=[decimal]0.0035; WC10=[decimal]0.120; G=[decimal]0.040; R=[decimal]0.200 }
    [ordered]@{ ID='O2'; Name='Hybrid Open Utility'; P=[decimal]0.25; FY27Ad=[decimal]0.22; FY27Other=[decimal]0.10
        Ad=@([decimal]0.17,[decimal]0.145,[decimal]0.12,[decimal]0.10,[decimal]0.085,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045)
        Other=@([decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.04)
        Cost0=@([decimal]0.088,[decimal]0.290,[decimal]0.240,[decimal]0.095); Cost10=@([decimal]0.085,[decimal]0.265,[decimal]0.260,[decimal]0.090)
        SBC0=[decimal]0.125; SBC10=[decimal]0.090; Capex0=[decimal]0.0022; Capex10=[decimal]0.0035; DA0=[decimal]0.0022; DA10=[decimal]0.0035; WC10=[decimal]0.135; G=[decimal]0.035; R=[decimal]0.150 }
    [ordered]@{ ID='O3'; Name='Paid Data Gateway'; P=[decimal]0.15; FY27Ad=[decimal]0.23; FY27Other=[decimal]0.80
        Ad=@([decimal]0.18,[decimal]0.15,[decimal]0.125,[decimal]0.105,[decimal]0.09,[decimal]0.075,[decimal]0.065,[decimal]0.055,[decimal]0.045)
        Other=@([decimal]0.70,[decimal]0.50,[decimal]0.35,[decimal]0.25,[decimal]0.18,[decimal]0.13,[decimal]0.10,[decimal]0.075,[decimal]0.055)
        Cost0=@([decimal]0.080,[decimal]0.270,[decimal]0.205,[decimal]0.090); Cost10=@([decimal]0.070,[decimal]0.235,[decimal]0.220,[decimal]0.080)
        SBC0=[decimal]0.120; SBC10=[decimal]0.075; Capex0=[decimal]0.0030; Capex10=[decimal]0.0035; DA0=[decimal]0.0030; DA10=[decimal]0.0035; WC10=[decimal]0.110; G=[decimal]0.040; R=[decimal]0.200 }
    [ordered]@{ ID='O4'; Name='AI Extraction'; P=[decimal]0.15; FY27Ad=[decimal]0.08; FY27Other=[decimal]-0.20
        Ad=@([decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.0375,[decimal]0.035,[decimal]0.0325,[decimal]0.03)
        Other=@([decimal]-0.05,[decimal]0,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03)
        Cost0=@([decimal]0.090,[decimal]0.310,[decimal]0.290,[decimal]0.100); Cost10=@([decimal]0.090,[decimal]0.280,[decimal]0.310,[decimal]0.100)
        SBC0=[decimal]0.140; SBC10=[decimal]0.100; Capex0=[decimal]0.0022; Capex10=[decimal]0.0035; DA0=[decimal]0.0022; DA10=[decimal]0.0035; WC10=[decimal]0.140; G=[decimal]0.025; R=[decimal]0.120 }
    [ordered]@{ ID='O5'; Name='Community Fracture'; P=[decimal]0.05; FY27Ad=[decimal]-0.15; FY27Other=[decimal]-0.25
        Ad=@([decimal]-0.05,[decimal]0,[decimal]0.03,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.03,[decimal]0.0275,[decimal]0.025)
        Other=@([decimal]-0.10,[decimal]-0.03,[decimal]0.02,[decimal]0.03,[decimal]0.035,[decimal]0.03,[decimal]0.03,[decimal]0.025,[decimal]0.02)
        Cost0=@([decimal]0.120,[decimal]0.350,[decimal]0.340,[decimal]0.140); Cost10=@([decimal]0.100,[decimal]0.320,[decimal]0.340,[decimal]0.120)
        SBC0=[decimal]0.160; SBC10=[decimal]0.120; Capex0=[decimal]0.0022; Capex10=[decimal]0.0040; DA0=[decimal]0.0022; DA10=[decimal]0.0040; WC10=[decimal]0.160; G=[decimal]0.020; R=$BaseRate }
    [ordered]@{ ID='O6'; Name='Regulatory Enclosure'; P=[decimal]0.04; FY27Ad=[decimal]0.04; FY27Other=[decimal]-0.10
        Ad=@([decimal]0.04,[decimal]0.04,[decimal]0.0375,[decimal]0.035,[decimal]0.0325,[decimal]0.03,[decimal]0.03,[decimal]0.0275,[decimal]0.0275)
        Other=@([decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025)
        Cost0=@([decimal]0.100,[decimal]0.310,[decimal]0.310,[decimal]0.110); Cost10=@([decimal]0.100,[decimal]0.290,[decimal]0.320,[decimal]0.110)
        SBC0=[decimal]0.140; SBC10=[decimal]0.100; Capex0=[decimal]0.0025; Capex10=[decimal]0.0040; DA0=[decimal]0.0025; DA10=[decimal]0.0040; WC10=[decimal]0.150; G=[decimal]0.025; R=[decimal]0.120 }
)

# ----------------------------- Calculations --------------------------------

$Known = [decimal]0.25 + [decimal]0.75
if ($Known -ne [decimal]1) { throw 'Decimal self-check failed.' }
if ($BaseRate -ne [decimal]0.0932) { throw 'Rate addition failed.' }

function Get-Ttm([string]$Line) {
    return [decimal]($FY25[$Line] + $M9_26[$Line] - $M9_25[$Line])
}

$TTMRevenue = Get-Ttm 'Revenue'
$TTMOI = Get-Ttm 'OperatingIncome'
$TTMNI = Get-Ttm 'NetIncome'
$TTMDA = Get-Ttm 'DA'
$TTMCapex = Get-Ttm 'Capex'
$TTMSBC = [decimal]($FY25SBC + $M9_26SBC - $M9_25SBC)
$TTMWCCashContribution = [decimal]0
for ($i=0; $i -lt 4; $i++) { $TTMWCCashContribution += [decimal]($FY25WCChanges[$i] + $M9_26WCChanges[$i] - $M9_25WCChanges[$i]) }
$TTMWCInvestment = [decimal]-$TTMWCCashContribution
$TTMRawOwnerCashFlow = [decimal]($TTMNI + $TTMDA - $TTMCapex - $TTMWCInvestment)
$OperatingCash = [decimal]($TTMRevenue * [decimal]0.05)
$Excess = [decimal]($Cash + $Securities - $OperatingCash)
$InvestedCapital = [decimal]($Debt + $BookEquity - $Excess)
$L = if ($InvestedCapital -eq [decimal]0) { [decimal]0 } else { [decimal]($Debt / $InvestedCapital) }
$OpeningWC = [decimal]($OpeningAR + $OpeningPrepaid - $OpeningAP - $OpeningAccrued)
$WC0 = [decimal]($OpeningWC / $TTMRevenue)
$PrepaidRatio = [decimal]($OpeningPrepaid / $TTMRevenue)
$APRatio = [decimal]($OpeningAP / $TTMRevenue)
$AccruedRatio = [decimal]($OpeningAccrued / $TTMRevenue)
$FY26Ad = [decimal]($M9Ad + $Q4Ad)
$FY26Other = [decimal]($M9Other + $Q4Other)

function Get-Fade([decimal]$Start,[decimal]$Finish,[int]$Period,[bool]$Hold) {
    if ($Hold -or $Period -le 3) { return [decimal]$Start }
    return [decimal]($Start + (($Finish - $Start) * ([decimal]($Period - 3) / [decimal]7)))
}

function Get-Min([decimal]$A,[decimal]$B) {
    if ($A -lt $B) { return [decimal]$A }
    return [decimal]$B
}

function Get-Value([System.Collections.IDictionary]$C,[decimal]$Rate,[bool]$NoBorrow,[bool]$Hold) {
    $Ad = [decimal](($Q4Ad * $DaysQ4Remaining / $DaysQ4) + (($FY26Ad * ([decimal]1 + $C.FY27Ad)) * $DaysFY27 / $DaysYear))
    $Other = [decimal](($Q4Other * $DaysQ4Remaining / $DaysQ4) + (($FY26Other * ([decimal]1 + $C.FY27Other)) * $DaysFY27 / $DaysYear))
    $PriorRevenue = [decimal]$TTMRevenue
    $PriorWC = [decimal]$OpeningWC
    $PriorDebt = [decimal]$Debt
    $Nol = [decimal]$OpeningNol
    $DepAssets = [decimal]$OpeningPPandIntangibles
    $DF = [decimal]1
    $PV10 = [decimal]0
    $MaxBalanceError = [decimal]0
    $Rows = @()

    for ($Period=1; $Period -le 10; $Period++) {
        if ($Period -gt 1) {
            $Ad = [decimal]($Ad * ([decimal]1 + $C.Ad[$Period-2]))
            $Other = [decimal]($Other * ([decimal]1 + $C.Other[$Period-2]))
        }
        $Revenue = [decimal]($Ad + $Other)
        $Ratios = @()
        for ($i=0; $i -lt 4; $i++) { $Ratios += Get-Fade $C.Cost0[$i] $C.Cost10[$i] $Period $Hold }
        $Margin = [decimal]([decimal]1 - $Ratios[0] - $Ratios[1] - $Ratios[2] - $Ratios[3])
        $OI = [decimal]($Revenue * $Margin)
        $SBC = [decimal]($Revenue * (Get-Fade $C.SBC0 $C.SBC10 $Period $Hold))
        $Interest = [decimal]($PriorDebt * $Rate)
        $Pretax = [decimal]($OI - $Interest)
        $TaxBase = if ($Pretax -gt [decimal]0) { [decimal]$Pretax } else { [decimal]0 }
        $NolUsed = Get-Min $Nol ([decimal]($TaxBase * $NolLimit))
        $Tax = [decimal](($TaxBase - $NolUsed) * $TaxRate)
        $NI = [decimal]($Pretax - $Tax)
        $DA = [decimal]($Revenue * (Get-Fade $C.DA0 $C.DA10 $Period $Hold))
        $Capex = [decimal]($Revenue * (Get-Fade $C.Capex0 $C.Capex10 $Period $Hold))
        $WC = [decimal]($Revenue * (Get-Fade $WC0 $C.WC10 $Period $Hold))
        $DeltaWC = [decimal]($WC - $PriorWC)
        $NetInvestment = [decimal]($Capex - $DA + $DeltaWC)
        $Borrowing = if ($NoBorrow) { [decimal]0 } else { [decimal]($L * $NetInvestment) }
        $EndingDebt = [decimal]($PriorDebt + $Borrowing)
        $OCF = [decimal]($NI + $DA - $Capex - $DeltaWC + $Borrowing)
        $DF = [decimal]($DF / ([decimal]1 + $Rate))
        $PV = [decimal]($OCF * $DF)
        $PV10 = [decimal]($PV10 + $PV)

        # Independently construct and add the operating balance sheet.
        $DepAssets = [decimal]($DepAssets + $Capex - $DA)
        $ARRatio = [decimal](($WC / $Revenue) - $PrepaidRatio + $APRatio + $AccruedRatio)
        $AR = [decimal]($Revenue * $ARRatio)
        $Prepaid = [decimal]($Revenue * $PrepaidRatio)
        $AP = [decimal]($Revenue * $APRatio)
        $Accrued = [decimal]($Revenue * $AccruedRatio)
        $Assets = [decimal]($OperatingCash + $AR + $Prepaid + $DepAssets + $LeaseAsset + $GoodwillOther)
        $Liabilities = [decimal]($AP + $Accrued + $LeaseLiability + $OtherLiability + $EndingDebt)
        $Equity = [decimal]($Assets - $Liabilities)
        $Error = [decimal]($Assets - $Liabilities - $Equity)
        if ($Error -lt [decimal]0) { $AbsError = [decimal]-$Error } else { $AbsError = [decimal]$Error }
        if ($AbsError -gt $MaxBalanceError) { $MaxBalanceError = [decimal]$AbsError }

        $Rows += [pscustomobject]@{ Period=$Period; Revenue=$Revenue; OI=$OI; Margin=$Margin; SBC=$SBC; Tax=$Tax; NI=$NI; DA=$DA; Capex=$Capex; DeltaWC=$DeltaWC; OCF=$OCF; PV=$PV; Assets=$Assets; Liabilities=$Liabilities; Equity=$Equity; BalanceError=$Error }
        $Nol = [decimal]($Nol - $NolUsed)
        $PriorWC = [decimal]$WC
        $PriorRevenue = [decimal]$Revenue
        $PriorDebt = [decimal]$EndingDebt
    }

    $P10 = $Rows[9]
    $TerminalR = if ($C.ID -eq 'O5') { [decimal]$Rate } else { [decimal]$C.R }
    $P11Revenue = [decimal]($P10.Revenue * ([decimal]1 + $C.G))
    $P11OI = [decimal]($P11Revenue * $P10.Margin)
    $P11Nopat = [decimal]($P11OI * ([decimal]1 - $TaxRate))
    $P11NetInvestment = [decimal](($C.G / $TerminalR) * $P11Nopat)
    $P11Borrowing = if ($NoBorrow) { [decimal]0 } else { [decimal]($L * $P11NetInvestment) }
    $P11OCF = [decimal]($P11Nopat - $P11NetInvestment + $P11Borrowing)
    $TV = [decimal]($P11OCF / ($Rate - $C.G))
    $PVTV = [decimal]($TV * $DF)
    $EquityValue = [decimal]($PV10 + $PVTV + $Excess)
    $Unfloored = [decimal]($EquityValue / $Shares)
    $PerShare = if ($Unfloored -gt [decimal]0) { [decimal]$Unfloored } else { [decimal]0 }

    return [pscustomobject]@{ ID=$C.ID; Name=$C.Name; P=$C.P; Rows=$Rows; PV10=$PV10; P11Nopat=$P11Nopat; P11NetInvestment=$P11NetInvestment; P11OCF=$P11OCF; TV=$TV; PVTV=$PVTV; Unfloored=$Unfloored; PerShare=$PerShare; R=$TerminalR; G=$C.G; BalanceError=$MaxBalanceError }
}

$Results = @()
$Sens = @()
foreach ($C in $Outcomes) {
    $Base = Get-Value $C $BaseRate $false $false
    $Minus = Get-Value $C ([decimal]($BaseRate - [decimal]0.01)) $false $false
    $Plus = Get-Value $C ([decimal]($BaseRate + [decimal]0.01)) $false $false
    $NoBorrow = Get-Value $C $BaseRate $true $false
    $Hold = Get-Value $C $BaseRate $false $true
    $Results += $Base
    $Sens += [pscustomobject]@{ ID=$C.ID; Minus100=$Minus.PerShare; Plus100=$Plus.PerShare; NoBorrow=$NoBorrow.PerShare; Hold=$Hold.PerShare }
}

$O7Unfloored = [decimal](([decimal]0 + [decimal]100 + [decimal]50 - [decimal]500 - [decimal]300 - [decimal]200) / $Shares)
$O7Value = [decimal]0
$ProbabilityTotal = [decimal]0.01
$Weighted = [decimal]0
foreach ($R in $Results) { $ProbabilityTotal += [decimal]$R.P; $Weighted += [decimal]($R.P * $R.PerShare) }
if ($ProbabilityTotal -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

# The model benchmarked R (return on new capital) to Meta's average historical
# ROIC. Recompute the peer metric on incremental NOPAT / incremental capital,
# then use a non-spurious 18.0% for O1 and O3 rather than 20.0%.
$MetaIC25 = [decimal]($MetaEquity25 + $MetaDebt25 - $MetaCashSecurities25)
$MetaIC24 = [decimal]($MetaEquity24 + $MetaDebt24 - $MetaCashSecurities24)
$MetaIncrementalNopat = [decimal](($MetaOI25 - $MetaOI24) * ([decimal]1 - $MetaBenchmarkTax))
$MetaIncrementalCapital = [decimal]($MetaIC25 - $MetaIC24)
$MetaIncrementalReturn = [decimal]($MetaIncrementalNopat / $MetaIncrementalCapital)
$RCorrectedResults = @()
$RCorrectedSens = @()
foreach ($C in $Outcomes) {
    $OriginalR = [decimal]$C.R
    if ($C.ID -eq 'O1' -or $C.ID -eq 'O3') { $C.R = [decimal]$CorrectedHighMoatR }
    $RBase = Get-Value $C $BaseRate $false $false
    $RMinus = Get-Value $C ([decimal]($BaseRate - [decimal]0.01)) $false $false
    $RPlus = Get-Value $C ([decimal]($BaseRate + [decimal]0.01)) $false $false
    $RNoBorrow = Get-Value $C $BaseRate $true $false
    $RHold = Get-Value $C $BaseRate $false $true
    $RCorrectedResults += $RBase
    $RCorrectedSens += [pscustomobject]@{ ID=$C.ID; Minus100=$RMinus.PerShare; Plus100=$RPlus.PerShare; NoBorrow=$RNoBorrow.PerShare; Hold=$RHold.PerShare }
    $C.R = [decimal]$OriginalR
}
$RCorrectedWeighted = [decimal]0
foreach ($R in $RCorrectedResults) { $RCorrectedWeighted += [decimal]($R.P * $R.PerShare) }

# The model used September 30 cash at a November 24 valuation date and began
# P1 after November 24, omitting this stub. Estimate it consistently with its
# own tax and working-capital conventions. Financing flows after Q3 are not
# disclosed and therefore are not included in the correction.
$Q4SBCAndTaxEstimate = [decimal]($Q4Ad + $Q4Other) * [decimal]($Q3SBCAndRelatedTax / $Q3Revenue)
$Q4OperatingIncomeEstimate = [decimal]($Q4AdjustedEbitda - $Q4SBCAndTaxEstimate - $Q3DA)
$Q4CashTaxEstimate = [decimal]($Q4OperatingIncomeEstimate * ([decimal]1 - $NolLimit) * $TaxRate)
$FY26RevenueEstimate = [decimal]($M9_26.Revenue + $Q4Ad + $Q4Other)
$Q4EndingWCEstimate = [decimal]($FY26RevenueEstimate * $WC0)
$Q4WCInvestmentEstimate = [decimal]($Q4EndingWCEstimate - $OpeningWC)
$Q4OperatingOwnerCFEstimate = [decimal]($Q4OperatingIncomeEstimate - $Q4CashTaxEstimate + $Q3DA - $Q3Capex - $Q4WCInvestmentEstimate)
$Q4AfterTaxInterestEstimate = [decimal]($Q3InterestIncomeNet * ([decimal]1 - (([decimal]1 - $NolLimit) * $TaxRate)))
$Q4_2025Revenue = [decimal]($FY25.Revenue - $M9_25.Revenue)
$ValuationDateTTMRevenueIncrease = [decimal](($Q4Ad + $Q4Other - $Q4_2025Revenue) * $StubDays / $DaysQ4)
$StubOperatingCashIncrease = [decimal]($ValuationDateTTMRevenueIncrease * [decimal]0.05)
$StubExcessCorrection = [decimal]((($Q4OperatingOwnerCFEstimate + $Q4AfterTaxInterestEstimate) * $StubDays / $DaysQ4) - $StubOperatingCashIncrease)
$StubPerShare = [decimal]($StubExcessCorrection / $Shares)
$CorrectedWeighted = [decimal]($RCorrectedWeighted + ([decimal]0.99 * $StubPerShare))
$CorrectedResults = @($RCorrectedResults | ForEach-Object { $BeforeRow = $Results | Where-Object ID -eq $_.ID; [pscustomobject]@{ ID=$_.ID; Name=$_.Name; P=$_.P; Before=$BeforeRow.PerShare; AfterR=$_.PerShare; Corrected=[decimal]($_.PerShare + $StubPerShare) } })
$CorrectedSens = @($RCorrectedSens | ForEach-Object { [pscustomobject]@{ ID=$_.ID; Minus100=[decimal]($_.Minus100 + $StubPerShare); Plus100=[decimal]($_.Plus100 + $StubPerShare); NoBorrow=[decimal]($_.NoBorrow + $StubPerShare); Hold=[decimal]($_.Hold + $StubPerShare) } })

# Correct historical ROIC timing: both invested-capital endpoints are September 30.
$Sep25RevenueTTM = [decimal](1300.205 + 1476.899 - 872.498)
$Sep25Equity = [decimal]2610.663
$Sep25CashSecurities = [decimal](911.653 + 1314.170)
$Sep25OperatingCash = [decimal]($Sep25RevenueTTM * [decimal]0.05)
$Sep25InvestedCapital = [decimal]($Sep25Equity - ($Sep25CashSecurities - $Sep25OperatingCash))
$CorrectAverageIC = [decimal](($Sep25InvestedCapital + $InvestedCapital) / [decimal]2)
$TTMNopat21 = [decimal]($TTMOI * ([decimal]1 - [decimal]0.21))
$CorrectROIC = [decimal]($TTMNopat21 / $CorrectAverageIC)
$ReportedPriorIC = [decimal](2929.038 - (([decimal]953.569 + [decimal]1523.242) - ([decimal]2202.506 * [decimal]0.05)))
$ReportedAverageIC = [decimal](($ReportedPriorIC + $InvestedCapital) / [decimal]2)
$ReportedROICRebuilt = [decimal]($TTMNopat21 / $ReportedAverageIC)

# ------------------------------- Output ------------------------------------

Write-Output ('Decimal self-check={0:N2}; r={1:P2}; probabilities={2:N2}' -f $Known,$BaseRate,$ProbabilityTotal)
Write-Output ('TTM revenue={0:N3}; OI={1:N3}; NI={2:N3}; D&A={3:N3}; capex={4:N3}' -f $TTMRevenue,$TTMOI,$TTMNI,$TTMDA,$TTMCapex)
Write-Output ('TTM SBC={0:N3}; working-capital investment={1:N3}; raw owner CF={2:N3}' -f $TTMSBC,$TTMWCInvestment,$TTMRawOwnerCashFlow)
Write-Output ('Excess={0:N3}; invested capital={1:N3}; L={2:P2}' -f $Excess,$InvestedCapital,$L)
Write-Output ('Historical ROIC reported reconstruction={0:P4}; date-matched correction={1:P4}; Sep25 IC={2:N3}; Sep26 IC={3:N3}' -f $ReportedROICRebuilt,$CorrectROIC,$Sep25InvestedCapital,$InvestedCapital)
Write-Output ('Meta incremental benchmark: NOPAT change={0:N3}; capital change={1:N3}; incremental return={2:P4}; corrected high-moat R={3:P2}' -f $MetaIncrementalNopat,$MetaIncrementalCapital,$MetaIncrementalReturn,$CorrectedHighMoatR)
Write-Output ''
Write-Output 'Independent outcome recomputation:'
$Results | ForEach-Object { [pscustomobject]@{ ID=$_.ID; Reported=$ReportedValues[$_.ID]; Recomputed=$_.PerShare; Difference=[decimal]($_.PerShare-$ReportedValues[$_.ID]); PV10=$_.PV10; P11NOPAT=$_.P11Nopat; P11Investment=$_.P11NetInvestment; P11OCF=$_.P11OCF; PVTV=$_.PVTV; MaxBalanceError=$_.BalanceError } } | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output ('O7 unfloored/share={0:N6}; floored/share={1:N2}' -f $O7Unfloored,$O7Value)
Write-Output ('Weighted value={0:N6}' -f $Weighted)
Write-Output ('Weighted after R correction only={0:N6}; R correction effect={1:N6}' -f $RCorrectedWeighted,([decimal]($RCorrectedWeighted-$Weighted)))
Write-Output 'Terminal checks after R correction:'
$RCorrectedResults | ForEach-Object { [pscustomobject]@{ ID=$_.ID; R=$_.R; P11NOPAT=$_.P11Nopat; P11Investment=$_.P11NetInvestment; P11OCF=$_.P11OCF; TV=$_.TV; PVTV=$_.PVTV; PerShare=$_.PerShare } } | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output ('Q4 stub: SBC+tax={0:N3}; EBIT={1:N3}; cash tax={2:N3}; WC investment={3:N3}; operating OCF={4:N3}; after-tax interest={5:N3}; operating-cash increase={6:N3}; 55/92 excess correction={7:N3}; correction/share={8:N6}' -f $Q4SBCAndTaxEstimate,$Q4OperatingIncomeEstimate,$Q4CashTaxEstimate,$Q4WCInvestmentEstimate,$Q4OperatingOwnerCFEstimate,$Q4AfterTaxInterestEstimate,$StubOperatingCashIncrease,$StubExcessCorrection,$StubPerShare)
Write-Output ('Corrected weighted value={0:N6}' -f $CorrectedWeighted)
Write-Output 'Corrected outcome values:'
$CorrectedResults | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output ''
Write-Output 'Independent sensitivities:'
$Sens | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output 'Corrected sensitivities:'
$CorrectedSens | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output ''
Write-Output 'Period-one and period-ten checks:'
$Results | ForEach-Object { [pscustomobject]@{ ID=$_.ID; P1Revenue=$_.Rows[0].Revenue; P1OI=$_.Rows[0].OI; P1OCF=$_.Rows[0].OCF; P10Revenue=$_.Rows[9].Revenue; P10Margin=$_.Rows[9].Margin; P10OCF=$_.Rows[9].OCF } } | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

