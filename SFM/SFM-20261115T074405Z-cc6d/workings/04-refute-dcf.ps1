# SFM stage 04 refutation and corrected valuation, 2026-11-15
# USD millions except shares and per-share amounts.
# All material arithmetic uses [decimal]; discount factors are repeated multiplications.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Known = ([decimal]2 + [decimal]3) * [decimal]4
"DECIMAL_TEST=$Known (expected 20)"

# ---------- Filed baseline: FY2025 + YTD 2026 - YTD 2025 ----------
$FY25 = [ordered]@{Revenue=[decimal]8806.159; NetIncome=[decimal]523.670; DA=[decimal]157.722; Capex=[decimal]248.267; WC=[decimal]-14.591}
$Y26  = [ordered]@{Revenue=[decimal]6959.703; NetIncome=[decimal]406.340; DA=[decimal]137.671; Capex=[decimal]284.210; WC=[decimal]39.365}
$Y25  = [ordered]@{Revenue=[decimal]6657.468; NetIncome=[decimal]433.845; DA=[decimal]116.003; Capex=[decimal]176.081; WC=[decimal]-23.242}
$TTM = [ordered]@{}
foreach ($k in $FY25.Keys) { $TTM[$k] = $FY25[$k] + $Y26[$k] - $Y25[$k] }

# Cash-rent timing adjustment omitted in research: lease-asset amortization plus the
# cash-flow-statement change in operating-lease liabilities.
[decimal]$LeaseAssetAmortTTM = [decimal]146.599 + [decimal]121.171 - [decimal]107.866
[decimal]$LeaseLiabilityCashTTM = [decimal]-166.206 + [decimal]-102.885 - ([decimal]-123.680)
[decimal]$LeaseTimingAdjustment = $LeaseAssetAmortTTM + $LeaseLiabilityCashTTM

# Other operating assets and long-term operating liabilities also omitted from the bridge.
[decimal]$OtherAssetCashTTM = [decimal]-5.433 + [decimal]-3.647 - ([decimal]-3.928)
[decimal]$OtherLiabilityCashTTM = [decimal]1.810 + [decimal]6.607 - [decimal]0.923
[decimal]$OtherOperatingAdjustment = $OtherAssetCashTTM + $OtherLiabilityCashTTM
[decimal]$FinancePrincipalTTM = [decimal]1.017 + [decimal]0.598 - [decimal]0.793

[decimal]$ReportedBridgeOwnerCash = $TTM.NetIncome + $TTM.DA - $TTM.Capex - $TTM.WC - $FinancePrincipalTTM
[decimal]$CorrectedBridgeOwnerCash = $ReportedBridgeOwnerCash + $LeaseTimingAdjustment + $OtherOperatingAdjustment

"TTM_INPUTS"
foreach ($k in $FY25.Keys) { "$k|FY25=$($FY25[$k])|YTD26=$($Y26[$k])|YTD25=$($Y25[$k])|TTM=$($TTM[$k])" }
"TTM_LEASE_ASSET_AMORT=$LeaseAssetAmortTTM"
"TTM_LEASE_LIABILITY_CASH_EFFECT=$LeaseLiabilityCashTTM"
"TTM_LEASE_TIMING_ADJUSTMENT=$LeaseTimingAdjustment"
"TTM_OTHER_OPERATING_ADJUSTMENT=$OtherOperatingAdjustment"
"TTM_OWNER_CASH_REPORTED_METHOD=$ReportedBridgeOwnerCash"
"TTM_OWNER_CASH_CORRECTED=$CorrectedBridgeOwnerCash"
"TTM_OWNER_CASH_MARGIN_REPORTED=$($ReportedBridgeOwnerCash/$TTM.Revenue)"
"TTM_OWNER_CASH_MARGIN_CORRECTED=$($CorrectedBridgeOwnerCash/$TTM.Revenue)"

# ---------- Valuation constants independently re-entered from primary sources ----------
[decimal]$Treasury = 0.0515
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury + $ERP
[decimal]$G = 0.0250
[decimal]$Shares = 92.232635 + (93.666 - 93.128)
[decimal]$ExcessAssetsReportedDate = 228.664 - 125.000
[decimal]$KnownPostQuarterRepurchase = 30.000
[decimal]$ExcessAssetsCorrectedDateConvention = $ExcessAssetsReportedDate - $KnownPostQuarterRepurchase

[decimal]$Debt = 3.509 + 129.577
[decimal]$OperatingAssets = 4459.061 - $ExcessAssetsReportedDate
[decimal]$OperatingLiabilities = 224.740 + 272.845 + 65.501 + 192.553 + 1909.922 + 44.656 + 86.430
[decimal]$OpeningIC = $OperatingAssets - $OperatingLiabilities
[decimal]$L = $Debt / $OpeningIC
[decimal]$OpeningPPE = 1246.011
[decimal]$OpeningOWC = 31.539 + 440.434 + 35.229 - 224.740 - 272.845 - 65.501
[decimal]$OpeningOtherCapital = $OpeningIC - $OpeningPPE - $OpeningOWC

[decimal]$FY26NormalizedRevenue = [decimal]8806.159 * (1 + [decimal]0.043)
[decimal]$FY26TotalRevenue = $FY26NormalizedRevenue + [decimal]190.000
[decimal]$Q4Revenue = $FY26TotalRevenue - [decimal]6959.703
[decimal]$SevenWeekRevenue = $Q4Revenue / 2
[decimal]$SevenWeekEBIT = (([decimal]605.000 + [decimal]20.000) - [decimal]542.266) / 2
[decimal]$SevenWeekDA = ([decimal]137.671 - [decimal]89.951) * 7 / 13
[decimal]$FY26CashCapexEstimate = [decimal]310.000 + ([decimal]284.210 - [decimal]275.000) * 53 / 39
[decimal]$SevenWeekCapex = ($FY26CashCapexEstimate - [decimal]284.210) / 2

# Approximate valuation-date trailing revenue by rolling the reported TTM forward seven weeks:
# add half of guided 14-week Q4 2026 and remove 7/13 of reported Q4 2025.
[decimal]$Q4FY25Revenue = [decimal]8806.159 - [decimal]6657.468
[decimal]$ValuationDateTTMRevenue = $TTM.Revenue + $SevenWeekRevenue - $Q4FY25Revenue * 7 / 13

[decimal]$TaxRate = 0.25
[decimal[]]$DebtRates = @(0.0760,0.0725,0.0690,0.0650,0.0610,0.0580,0.0550,0.0520,0.0500,0.0485)

$Outcomes = @(
    [pscustomobject]@{ID='O1';Name='Engagement Flywheel';P=[decimal]0.20;
        Unit=[decimal[]]@(0.10,0.10,0.10,0.09,0.09,0.08,0.07,0.06,0.04,0.025);
        Comp=[decimal[]]@(0.02,0.03,0.03,0.03,0.025,0.02,0.018,0.015,0.008,0.005);
        Margin=[decimal[]]@(0.055,0.062,0.068,0.072,0.074,0.072,0.069,0.066,0.063,0.060);
        DA=[decimal[]]@(0.0200,0.0200,0.0195,0.0190,0.0185,0.0182,0.0180,0.0178,0.0176,0.0175);
        Capex=[decimal[]]@(0.0380,0.0380,0.0370,0.0360,0.0350,0.0340,0.0330,0.0320,0.0310,0.0300);
        WCF=[decimal]0.10;FutureFirstYear=[decimal]13.0;FutureMaturity=[decimal]0.225},
    [pscustomobject]@{ID='O2';Name='Store Resilience';P=[decimal]0.40;
        Unit=[decimal[]]@(0.09,0.09,0.09,0.08,0.08,0.07,0.06,0.05,0.04,0.03);
        Comp=[decimal[]]@(0.00,0.005,0.010,0.010,0.010,0.008,0.007,0.005,0.003,0.002);
        Margin=[decimal[]]@(0.053,0.056,0.060,0.062,0.063,0.061,0.059,0.057,0.055,0.053);
        DA=[decimal[]]@(0.0200,0.0200,0.0195,0.0190,0.0185,0.0182,0.0180,0.0178,0.0176,0.0175);
        Capex=[decimal[]]@(0.0360,0.0360,0.0350,0.0340,0.0330,0.0320,0.0310,0.0300,0.0295,0.0290);
        WCF=[decimal]0.10;FutureFirstYear=[decimal]13.0;FutureMaturity=[decimal]0.225},
    [pscustomobject]@{ID='O3';Name='Margin Repair';P=[decimal]0.30;
        Unit=[decimal[]]@(0.06,0.06,0.06,0.05,0.05,0.04,0.035,0.03,0.025,0.02);
        Comp=[decimal[]]@(-0.01,0.00,0.01,0.015,0.015,0.012,0.010,0.008,0.005,0.003);
        Margin=[decimal[]]@(0.048,0.050,0.052,0.054,0.055,0.053,0.051,0.049,0.047,0.045);
        DA=[decimal[]]@(0.0200,0.0200,0.0198,0.0195,0.0192,0.0190,0.0188,0.0185,0.0182,0.0180);
        Capex=[decimal[]]@(0.0320,0.0320,0.0310,0.0300,0.0290,0.0285,0.0280,0.0275,0.0270,0.0270);
        WCF=[decimal]0.08;FutureFirstYear=[decimal]13.0;FutureMaturity=[decimal]0.225},
    [pscustomobject]@{ID='O4';Name='Format Retrenchment';P=[decimal]0.10;
        Unit=[decimal[]]@(0.01,0.00,-0.01,-0.01,0.00,0.01,0.015,0.02,0.02,0.02);
        Comp=[decimal[]]@(-0.03,-0.02,-0.01,0.00,0.005,0.010,0.010,0.008,0.005,0.003);
        Margin=[decimal[]]@(-0.010,0.010,0.020,0.028,0.035,0.038,0.040,0.041,0.042,0.042);
        DA=[decimal[]]@(0.0210,0.0230,0.0230,0.0220,0.0210,0.0205,0.0200,0.0197,0.0193,0.0190);
        Capex=[decimal[]]@(0.0230,0.0180,0.0150,0.0170,0.0200,0.0220,0.0240,0.0255,0.0265,0.0270);
        WCF=[decimal]0.05;FutureFirstYear=[decimal]11.05;FutureMaturity=[decimal]0.10}
)

function Get-Index([int]$i,[bool]$PreFade) { if ($PreFade -and $i -ge 5) { return 4 }; return $i }

function Get-DiscountedValue {
    param($Rows,$Terminal,[decimal]$ExcessAssets)
    [decimal]$Factor=1; [decimal]$PV=0
    foreach($row in $Rows){ $Factor *= (1+$R); $PV += $row.OwnerCash/$Factor }
    [decimal]$TV=$Terminal.OwnerCash/($R-$G)
    $PV += $TV/$Factor + $ExcessAssets
    return $PV/$Shares
}

function Complete-DCF {
    param($Outcome,[decimal[]]$Revenue,[decimal]$StartingRevenue,[bool]$UseNOL,[bool]$PreFade,[decimal]$ExcessAssets,[bool]$NoBorrow=$false)
    $Rows=[System.Collections.Generic.List[object]]::new()
    [decimal]$PriorRevenue=$StartingRevenue; [decimal]$BeginDebt=$Debt
    [decimal]$PPE=$OpeningPPE; [decimal]$OWC=$OpeningOWC; [decimal]$NOL=0
    for($i=0;$i -lt 10;$i++){
        $j=Get-Index $i $PreFade
        [decimal]$Rev=$Revenue[$i]
        if($i -eq 0){
            [decimal]$FutureFYPortion=$Rev-$SevenWeekRevenue
            [decimal]$EBIT=$SevenWeekEBIT+$FutureFYPortion*$Outcome.Margin[$j]
            [decimal]$DA=$SevenWeekDA+$FutureFYPortion*$Outcome.DA[$j]
            [decimal]$Capex=$SevenWeekCapex+$FutureFYPortion*$Outcome.Capex[$j]
        } else {
            [decimal]$EBIT=$Rev*$Outcome.Margin[$j]
            [decimal]$DA=$Rev*$Outcome.DA[$j]
            [decimal]$Capex=$Rev*$Outcome.Capex[$j]
        }
        [decimal]$Interest=$BeginDebt*$DebtRates[$i]
        [decimal]$Pretax=$EBIT-$Interest
        [decimal]$CashTax=0
        if($Pretax -lt 0){ if($UseNOL){$NOL += -$Pretax} }
        else {
            [decimal]$Taxable=$Pretax
            if($UseNOL -and $NOL -gt 0){ [decimal]$Used=if($NOL -lt $Taxable){$NOL}else{$Taxable}; $Taxable-=$Used; $NOL-=$Used }
            $CashTax=$Taxable*$TaxRate
        }
        [decimal]$NI=$Pretax-$CashTax
        [decimal]$WC=($Rev-$PriorRevenue)*$Outcome.WCF
        [decimal]$NetInvestment=$Capex-$DA+$WC
        [decimal]$Borrow=if($NoBorrow){0}else{$L*$NetInvestment}
        [decimal]$Owner=$NI+$DA-$Capex-$WC+$Borrow
        [decimal]$EndDebt=$BeginDebt+$Borrow
        $PPE += $Capex-$DA; $OWC += $WC
        [decimal]$IC=$PPE+$OWC+$OpeningOtherCapital
        [decimal]$BridgeCheck=$NI+$DA-$Capex-$WC+$Borrow-$Owner
        [decimal]$ICCheck=$IC-($OpeningOtherCapital+$PPE+$OWC)
        if($BridgeCheck -ne 0 -or $ICCheck -ne 0){ throw "roll check failed $($Outcome.ID) P$($i+1)" }
        $Rows.Add([pscustomobject]@{Period=$i+1;Revenue=$Rev;EBIT=$EBIT;Interest=$Interest;CashTax=$CashTax;NetIncome=$NI;DA=$DA;Capex=$Capex;WC=$WC;NetInvestment=$NetInvestment;Borrow=$Borrow;OwnerCash=$Owner;Debt=$EndDebt;IC=$IC;NOL=$NOL})
        $PriorRevenue=$Rev; $BeginDebt=$EndDebt
    }
    $Last=$Rows[9]
    [decimal]$TRev=$Last.Revenue*(1+$G)
    [decimal]$TEBIT=$TRev*($Last.EBIT/$Last.Revenue)
    [decimal]$TInterest=$Last.Debt*$DebtRates[9]
    [decimal]$TPretax=$TEBIT-$TInterest
    [decimal]$TTaxable=$TPretax
    if($UseNOL -and $NOL -gt 0){ [decimal]$TUsed=if($NOL -lt $TTaxable){$NOL}else{$TTaxable};$TTaxable-=$TUsed;$NOL-=$TUsed }
    [decimal]$TCashTax=if($TTaxable -gt 0){$TTaxable*$TaxRate}else{0}
    [decimal]$TNI=$TPretax-$TCashTax
    [decimal]$TDA=$TRev*($Last.DA/$Last.Revenue)
    [decimal]$TWC=($TRev-$Last.Revenue)*$Outcome.WCF
    if($PreFade){
        [decimal]$TCapex=$TRev*$Outcome.Capex[4]
        [decimal]$TargetNetInvestment=$TCapex-$TDA+$TWC
    } else {
        [decimal]$TargetOwnerReinvestment=$TNI*($G/$R)
        [decimal]$TargetNetInvestment=if($NoBorrow){$TargetOwnerReinvestment}else{$TargetOwnerReinvestment/(1-$L)}
        [decimal]$TCapex=$TDA+$TargetNetInvestment-$TWC
    }
    [decimal]$TBorrow=if($NoBorrow){0}else{$L*$TargetNetInvestment}
    [decimal]$TOwner=$TNI+$TDA-$TCapex-$TWC+$TBorrow
    [decimal]$TNOPAT=$TEBIT*(1-$TaxRate)
    [decimal]$LastNOPAT=$Last.EBIT*(1-$TaxRate)
    [decimal]$NOPATRONIC=($TNOPAT-$LastNOPAT)/$TargetNetInvestment
    $Terminal=[pscustomobject]@{Revenue=$TRev;EBIT=$TEBIT;NetIncome=$TNI;DA=$TDA;Capex=$TCapex;WC=$TWC;NetInvestment=$TargetNetInvestment;Borrow=$TBorrow;OwnerCash=$TOwner;NOPATRONIC=$NOPATRONIC}
    [decimal]$Value=Get-DiscountedValue $Rows $Terminal $ExcessAssets
    return [pscustomobject]@{Rows=$Rows;Terminal=$Terminal;Value=$Value}
}

# Reproduce the model-stage aggregate-average-store revenue method from stated drivers.
function Get-AggregateRevenue {
    param($Outcome,[bool]$PreFade)
    [decimal[]]$Revenue=[decimal[]]::new(10)
    [decimal]$BeginStores=519; [decimal]$AUV=$FY26NormalizedRevenue/((477+519)/2)
    for($i=0;$i -lt 10;$i++){
        $j=Get-Index $i $PreFade
        if($i -eq 0){
            [decimal]$EndStores=$BeginStores*(1+$Outcome.Unit[$j]*45/52)
            $AUV *= (1+$Outcome.Comp[$j])
            $Revenue[$i]=$SevenWeekRevenue+45/52*(($BeginStores+$EndStores)/2)*$AUV
        } else {
            [decimal]$EndStores=$BeginStores*(1+$Outcome.Unit[$j])
            $AUV *= (1+$Outcome.Comp[$j])
            $Revenue[$i]=(($BeginStores+$EndStores)/2)*$AUV
        }
        $BeginStores=$EndStores
    }
    return $Revenue
}

function Get-PerStoreRevenue {
    param([decimal]$FirstYear,[decimal]$CumulativeGrowth,[int]$OpenFY,[int]$FY,$Outcome,[bool]$PreFade)
    [int]$Age=$FY-$OpenFY
    if($Age -eq 0){return $FirstYear/2}
    if($Age -le 5){return $FirstYear*(1+$CumulativeGrowth*($Age-1)/4)}
    [decimal]$AUV=$FirstYear*(1+$CumulativeGrowth)
    for($year=$OpenFY+6;$year -le $FY;$year++){
        [int]$raw=$year-2027
        if($raw -ge 0){$j=Get-Index $raw $PreFade;$AUV*=(1+$Outcome.Comp[$j])}
    }
    return $AUV
}

# Corrected store-vintage revenue: calibrate pre-2022 core revenue to the FY26 52-week guide,
# age the 2022-26 net-add cohorts, and give future cohorts the disclosed target economics.
function Get-CohortRevenue {
    param($Outcome,[bool]$PreFade)
    $Cohorts=[System.Collections.Generic.List[object]]::new()
    foreach($h in @(
        [pscustomobject]@{FY=2022;Count=[decimal]16},
        [pscustomobject]@{FY=2023;Count=[decimal]30},
        [pscustomobject]@{FY=2024;Count=[decimal]33},
        [pscustomobject]@{FY=2025;Count=[decimal]37},
        [pscustomobject]@{FY=2026;Count=[decimal]43}
    )){$Cohorts.Add([pscustomobject]@{FY=$h.FY;Count=$h.Count;First=[decimal]13.0;Maturity=[decimal]0.225})}
    [decimal]$HistoricalCohortRevenue=0
    foreach($c in $Cohorts){$HistoricalCohortRevenue += $c.Count*(Get-PerStoreRevenue $c.First $c.Maturity $c.FY 2026 $Outcome $PreFade)}
    # The pre-2022 core is reduced for 2022 (4), 2023 (11), and 2026 (1) closures
    # and increased for the two stores acquired in 2023: 374 - 4 - 11 - 1 + 2 = 360.
    [decimal]$CoreStores=360
    [decimal]$CoreAUV=($FY26NormalizedRevenue-$HistoricalCohortRevenue)/$CoreStores
    [decimal]$TotalStores=519
    [decimal[]]$FiscalRevenue=[decimal[]]::new(10)
    for($i=0;$i -lt 10;$i++){
        $j=Get-Index $i $PreFade; [int]$FY=2027+$i
        [decimal]$DeltaStores=$TotalStores*$Outcome.Unit[$j]
        [decimal]$CoreEnd=$CoreStores
        if($DeltaStores -gt 0){$Cohorts.Add([pscustomobject]@{FY=$FY;Count=$DeltaStores;First=$Outcome.FutureFirstYear;Maturity=$Outcome.FutureMaturity})}
        elseif($DeltaStores -lt 0){$CoreEnd=$CoreStores+$DeltaStores}
        $CoreAUV *= (1+$Outcome.Comp[$j])
        [decimal]$Rev=(($CoreStores+$CoreEnd)/2)*$CoreAUV
        foreach($c in $Cohorts){$Rev += $c.Count*(Get-PerStoreRevenue $c.First $c.Maturity $c.FY $FY $Outcome $PreFade)}
        $FiscalRevenue[$i]=$Rev
        $CoreStores=$CoreEnd; $TotalStores*=(1+$Outcome.Unit[$j])
    }
    [decimal[]]$PeriodRevenue=[decimal[]]::new(10)
    $PeriodRevenue[0]=$SevenWeekRevenue+45/52*$FiscalRevenue[0]
    for($i=1;$i -lt 10;$i++){$PeriodRevenue[$i]=7/52*$FiscalRevenue[$i-1]+45/52*$FiscalRevenue[$i]}
    return [pscustomobject]@{Period=$PeriodRevenue;Fiscal=$FiscalRevenue;CoreAUV26=($FY26NormalizedRevenue-$HistoricalCohortRevenue)/360}
}

$Results=[System.Collections.Generic.List[object]]::new()
foreach($o in $Outcomes){
    $AggregateRevenue=Get-AggregateRevenue $o $false
    $Recomputed=Complete-DCF $o $AggregateRevenue $TTM.Revenue $false $false $ExcessAssetsReportedDate
    $Cohort=Get-CohortRevenue $o $false
    $CohortOnly=Complete-DCF $o $Cohort.Period $TTM.Revenue $false $false $ExcessAssetsReportedDate
    $TimingCorrected=Complete-DCF $o $Cohort.Period $ValuationDateTTMRevenue $false $false $ExcessAssetsReportedDate
    $CashCorrected=Complete-DCF $o $Cohort.Period $ValuationDateTTMRevenue $false $false $ExcessAssetsCorrectedDateConvention
    $Final=Complete-DCF $o $Cohort.Period $ValuationDateTTMRevenue ($o.ID -eq 'O4') $false $ExcessAssetsCorrectedDateConvention
    $NoBorrow=Complete-DCF $o $Cohort.Period $ValuationDateTTMRevenue ($o.ID -eq 'O4') $false $ExcessAssetsCorrectedDateConvention $true
    $AggregatePreFadeRevenue=Get-AggregateRevenue $o $true
    $OriginalPreFade=Complete-DCF $o $AggregatePreFadeRevenue $TTM.Revenue $false $true $ExcessAssetsReportedDate
    $PreFadeRevenue=(Get-CohortRevenue $o $true).Period
    $PreFade=Complete-DCF $o $PreFadeRevenue $ValuationDateTTMRevenue ($o.ID -eq 'O4') $true $ExcessAssetsCorrectedDateConvention
    $Results.Add([pscustomobject]@{Outcome=$o;Recomputed=$Recomputed;CohortOnly=$CohortOnly;Timing=$TimingCorrected;Cash=$CashCorrected;Final=$Final;NoBorrow=$NoBorrow;OriginalPreFade=$OriginalPreFade;PreFade=$PreFade;Cohort=$Cohort})
}

"CONSTANTS|r=$R|shares=$Shares|excess_reported=$ExcessAssetsReportedDate|excess_corrected=$ExcessAssetsCorrectedDateConvention|IC=$OpeningIC|debt=$Debt|L=$L"
"TIMING|reported_TTM_revenue=$($TTM.Revenue)|valuation_date_TTM_estimate=$ValuationDateTTMRevenue|seven_week_revenue=$SevenWeekRevenue"
"VALUES"
[decimal]$W0=0;[decimal]$W1=0;[decimal]$W2=0;[decimal]$W3=0;[decimal]$WF=0;[decimal]$WPF=0
foreach($x in $Results){
    $o=$x.Outcome
    $W0+=$o.P*$x.Recomputed.Value;$W1+=$o.P*$x.CohortOnly.Value;$W2+=$o.P*$x.Timing.Value;$W3+=$o.P*$x.Cash.Value;$WF+=$o.P*$x.Final.Value;$WPF+=$o.P*$x.PreFade.Value
    "$($o.ID)|model_recompute=$($x.Recomputed.Value)|cohort=$($x.CohortOnly.Value)|timing=$($x.Timing.Value)|cash=$($x.Cash.Value)|final=$($x.Final.Value)|no_borrow=$($x.NoBorrow.Value)|original_prefade=$($x.OriginalPreFade.Value)|corrected_prefade=$($x.PreFade.Value)|terminal_NOPAT_RONIC=$($x.Final.Terminal.NOPATRONIC)"
    "REVENUE_$($o.ID)|"+([string]::Join('|',($x.Final.Rows|ForEach-Object {$_.Revenue})))
    "OCF_$($o.ID)|"+([string]::Join('|',($x.Final.Rows|ForEach-Object {$_.OwnerCash})))
    [decimal]$RunRevenue=[decimal]2304.720*4
    [decimal]$RunCapex=([decimal]284.210-[decimal]189.907)*4
    [decimal]$RunDA=([decimal]137.671-[decimal]89.951)*4
    [decimal]$RunMargin=[decimal]152.785/[decimal]2304.720
    $p1=$x.Final.Rows[0]
    "P1_ANCHOR_$($o.ID)|revenue_delta=$($p1.Revenue/$RunRevenue-1)|margin=$($p1.EBIT/$p1.Revenue)|margin_delta=$((($p1.EBIT/$p1.Revenue)/$RunMargin)-1)|capex_delta=$($p1.Capex/$RunCapex-1)|da_delta=$($p1.DA/$RunDA-1)"
}
"WEIGHTED|model_recompute=$W0|cohort=$W1|timing=$W2|cash=$W3|final=$WF|prefade=$WPF|probability_sum=$((($Outcomes|ForEach-Object P)|Measure-Object -Sum).Sum)"

"FINDING_EFFECTS"
foreach($x in $Results){
    "$($x.Outcome.ID)|R1_cohort=$($x.CohortOnly.Value-$x.Recomputed.Value)|R2_timing=$($x.Timing.Value-$x.CohortOnly.Value)|R3_cash=$($x.Cash.Value-$x.Timing.Value)|R4_NOL=$($x.Final.Value-$x.Cash.Value)"
}
"WEIGHTED_EFFECTS|R1=$($W1-$W0)|R2=$($W2-$W1)|R3=$($W3-$W2)|R4=$($WF-$W3)|total=$($WF-$W0)"

"FINAL_SCHEDULES"
foreach($x in $Results){
    $o=$x.Outcome; $m=$x.Final
    "SCHEDULE_$($o.ID)|P|Revenue|EBIT|Interest|CashTax|NetIncome|DA|Capex|WC|Borrow|OwnerCash"
    foreach($row in $m.Rows){
        "SCHEDULE_$($o.ID)|$($row.Period)|$($row.Revenue)|$($row.EBIT)|$($row.Interest)|$($row.CashTax)|$($row.NetIncome)|$($row.DA)|$($row.Capex)|$($row.WC)|$($row.Borrow)|$($row.OwnerCash)"
    }
    [decimal]$Factor=1;[decimal]$PVFlows=0
    foreach($row in $m.Rows){$Factor*=(1+$R);$PVFlows+=$row.OwnerCash/$Factor}
    [decimal]$TV=$m.Terminal.OwnerCash/($R-$G);[decimal]$PVTV=$TV/$Factor
    "TERMINAL_$($o.ID)|Revenue=$($m.Terminal.Revenue)|EBIT=$($m.Terminal.EBIT)|NI=$($m.Terminal.NetIncome)|DA=$($m.Terminal.DA)|Capex=$($m.Terminal.Capex)|WC=$($m.Terminal.WC)|NetInvestment=$($m.Terminal.NetInvestment)|Borrow=$($m.Terminal.Borrow)|OwnerCash=$($m.Terminal.OwnerCash)|NOPAT_RONIC=$($m.Terminal.NOPATRONIC)"
    "VALUATION_$($o.ID)|PV_flows=$PVFlows|TV=$TV|PV_TV=$PVTV|excess=$ExcessAssetsCorrectedDateConvention|equity=$($PVFlows+$PVTV+$ExcessAssetsCorrectedDateConvention)|per_share=$($m.Value)"
}

# Independent controls for the recomputed schedules.
foreach($x in $Results){
    for($i=0;$i -lt 10;$i++){
        $row=$x.Recomputed.Rows[$i]
        [decimal]$check=$row.NetIncome+$row.DA-$row.Capex-$row.WC+$row.Borrow-$row.OwnerCash
        if($check -ne 0){throw "independent OCF recomputation failed $($x.Outcome.ID) P$($i+1)"}
        if($i -gt 0){
            [decimal]$debtRoll=$row.Debt-($x.Recomputed.Rows[$i-1].Debt+$row.Borrow)
            [decimal]$icRoll=$row.IC-($x.Recomputed.Rows[$i-1].IC+$row.NetInvestment)
            [decimal]$Tol=[decimal]0.00000000000000000001
            [decimal]$AbsDebt=if($debtRoll -lt 0){-$debtRoll}else{$debtRoll}
            [decimal]$AbsIC=if($icRoll -lt 0){-$icRoll}else{$icRoll}
            if($AbsDebt -gt $Tol -or $AbsIC -gt $Tol){throw "roll failed $($x.Outcome.ID) P$($i+1): debt=$debtRoll IC=$icRoll"}
        }
    }
}
"ALL_CONTROLS=PASS"
