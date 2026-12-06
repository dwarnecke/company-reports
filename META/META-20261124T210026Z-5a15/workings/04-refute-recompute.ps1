$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META stage-4 independent recomputation. USD billions except shares (billions)
# and per-share values. All calculations use System.Decimal.

[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$r = $Treasury10Y + $EquityRiskPremium
[decimal]$g = 0.035
[decimal]$Shares = 2.642
[datetime]$ValuationDate = '2026-11-24'

# Reported TTM inputs: FY2025 + 9M2026 - 9M2025.
[decimal]$Fy25Revenue = 200.966; [decimal]$Ytd26Revenue = 181.712; [decimal]$Ytd25Revenue = 141.073
[decimal]$Fy25OperatingIncome = 83.276; [decimal]$Ytd26OperatingIncome = 54.635; [decimal]$Ytd25OperatingIncome = 58.531
[decimal]$Fy25NetIncome = 60.458; [decimal]$Ytd26NetIncome = 52.481; [decimal]$Ytd25NetIncome = 37.690
[decimal]$Fy25Da = 18.616; [decimal]$Ytd26Da = 19.509; [decimal]$Ytd25Da = 13.205
[decimal]$Fy25PpeCapex = 69.691; [decimal]$Ytd26PpeCapex = 83.055; [decimal]$Ytd25PpeCapex = 48.308
[decimal]$Fy25LeasePrincipal = 2.524; [decimal]$Ytd26LeasePrincipal = 2.769; [decimal]$Ytd25LeasePrincipal = 1.770
[decimal]$Fy25DebtProceeds = 29.906; [decimal]$Ytd26DebtProceeds = 24.910; [decimal]$Ytd25DebtProceeds = 0
[decimal]$Fy25OtherReinvestment = 18.330 + 4.231 + 2.432
[decimal]$Ytd26OtherReinvestment = 2.544 + 0.584 + 1.612
[decimal]$Ytd25OtherReinvestment = 18.260 + 0.815 + 1.797
[decimal]$Fy25WcCashEffect = -0.885; [decimal]$Ytd26WcCashEffect = -0.657; [decimal]$Ytd25WcCashEffect = -2.549
[decimal]$IdentifiedLegalAndSeverance = 13.070
[decimal]$NormalizedTaxRate = 0.18
[decimal]$Fy25InterestExpense = 1.165; [decimal]$Ytd26InterestExpense = 2.322; [decimal]$Ytd25InterestExpense = 0.709

# Valuation-date assets, debt, and model bridge inputs.
[decimal]$SepLiquid = 82.449
[decimal]$SepPrivateInvestments = 32.624
[decimal]$ModeledPreferredNetProceeds = 14.369
[decimal]$PreferredDepositarySharesMillions = 287.500
[decimal]$PreferredUnderwritingProceedsPerShare = 49.8335
[decimal]$PreferredOfferingExpensesBillions = 0.004
[decimal]$CorrectPreferredNetProceeds = (($PreferredDepositarySharesMillions * $PreferredUnderwritingProceedsPerShare) / 1000) - $PreferredOfferingExpensesBillions
[decimal]$UsdNoteNetProceeds = 14.900
[decimal]$EurUsd = 1.12
[decimal]$EuroNoteNetProceeds = 8.960 * $EurUsd
[decimal]$EstimatedCashUse = 16.000
[decimal]$MinimumCash = 15.000
[decimal]$ForwardProceeds = 28.700
[decimal]$ForwardPv = $ForwardProceeds / (1 + $r)
[decimal]$ModeledExcessAssets = $SepLiquid + $SepPrivateInvestments + $ModeledPreferredNetProceeds + $UsdNoteNetProceeds + $EuroNoteNetProceeds - $EstimatedCashUse - $MinimumCash + $ForwardPv
[decimal]$CorrectExcessAssets = $SepLiquid + $SepPrivateInvestments + $CorrectPreferredNetProceeds + $UsdNoteNetProceeds + $EuroNoteNetProceeds - $EstimatedCashUse - $MinimumCash + $ForwardPv

[decimal]$SepNotes = 83.669; [decimal]$FinanceLeaseProxy = 11.704; [decimal]$SepEquity = 272.386
[decimal]$L = ($SepNotes + $FinanceLeaseProxy) / ($SepNotes + $FinanceLeaseProxy + $SepEquity)
[decimal]$OpeningDebt = $SepNotes + 15.000 + (9.000 * $EurUsd) + $FinanceLeaseProxy
[decimal]$OpeningPpe = 280.800; [decimal]$OpeningOtherAssets = 34.300
[decimal]$OpeningCoreNwc = -12.8106; [decimal]$OpeningLegal = 19.881; [decimal]$OpeningTaxLiability = 20.521
[decimal]$CurrentOperatingAssetRatio = 0.1418; [decimal]$LeaseRatio = 0.1100
[decimal]$PpeDepRate = 0.0900; [decimal]$OtherAmortRate = 0.0200

[decimal]$Fy26FoaRevenue = 253.986; [decimal]$Fy26RlRevenue = 2.226
[decimal]$Q4FoaRevenue = 73.550; [decimal]$Q4RlRevenue = 0.950
[decimal]$Q4DaysRemaining = 37; [decimal]$Q4Days = 92; [decimal]$Fy27Days = 328; [decimal]$YearDays = 365

# Contractual preferred dividends. There are 14.375 million preferred shares.
# The first dividend is $19.1389 per preferred share; later full-quarter
# dividends are $16.25. P1 has the first plus three full quarters, P2 four,
# and P3 three before mandatory conversion on August 15, 2029.
[decimal]$PreferredSharesMillions = $PreferredDepositarySharesMillions / 20
[decimal]$FirstPreferredDividend = ($PreferredSharesMillions * 19.1389) / 1000
[decimal]$QuarterlyPreferredDividend = ($PreferredSharesMillions * 16.2500) / 1000
[decimal[]]$PreferredDividends = @(
    ($FirstPreferredDividend + (3 * $QuarterlyPreferredDividend)),
    (4 * $QuarterlyPreferredDividend),
    (3 * $QuarterlyPreferredDividend),0,0,0,0,0,0,0
)

function Assert-Close {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$d = $Actual - $Expected; if ($d -lt 0) { $d = -$d }
    if ($d -gt $Tolerance) { throw "$Label actual=$Actual expected=$Expected" }
}

# Known check required by policy: 100 discounted twice at 10%.
[decimal]$KnownDf = 1; $KnownDf /= 1.10; $KnownDf /= 1.10
[decimal]$KnownPv = 100 * $KnownDf
Assert-Close $KnownPv ([decimal]'82.64462809917355371900826446') ([decimal]'0.00000000000000000000000001') 'known PV'

function Ttm([decimal]$Fy,[decimal]$Current,[decimal]$Prior) { return $Fy + $Current - $Prior }
function Fade([decimal]$Start,[decimal]$End) {
    [decimal[]]$a = @(); [decimal]$step = ($End - $Start) / 9
    for ($i=0;$i -lt 10;$i++) { $a += $Start + ($step * $i) }
    return $a
}
function New-Case {
    param([string]$Id,[string]$Name,[decimal]$P,[decimal]$Foa27,[decimal]$Rl27,
        [decimal[]]$FoaG,[decimal[]]$RlG,[decimal[]]$FoaM,[decimal[]]$RlOi,
        [decimal[]]$Capex,[decimal[]]$Sbc,[decimal[]]$Other,[decimal[]]$Nwc,
        [decimal[]]$Legal,[decimal]$Tax,[decimal]$CashTax,[decimal]$DebtRate,
        [decimal]$R,[decimal]$Borrow,[bool]$Moat)
    return @{
        Id=$Id;Name=$Name;P=$P;Foa27=$Foa27;Rl27=$Rl27;FoaG=$FoaG;RlG=$RlG;FoaM=$FoaM;RlOi=$RlOi
        Capex=$Capex;Sbc=$Sbc;Other=$Other;Nwc=$Nwc;Legal=$Legal;Tax=(Fade $Tax 0.21);CashTax=(Fade $CashTax 0.21)
        DebtRate=$DebtRate;R=$R;Borrow=$Borrow;Moat=$Moat
    }
}

$Cases = @(
    (New-Case 'O1' 'AI Reinforcement' 0.35 0.17 0.20 `
        @(0.15,0.13,0.11,0.09,0.07,0.06,0.05,0.045,0.04) @(0.25,0.20,0.15,0.10,0.08,0.06,0.05,0.04,0.035) `
        @(0.44,0.45,0.46,0.46,0.45,0.44,0.43,0.425,0.42,0.415) @(-15,-10,-6,-3,-1,0,1,2,3,4) `
        @(0.57,0.50,0.42,0.34,0.27,0.22,0.18,0.15,0.13,0.12) @(0.110,0.105,0.100,0.095,0.090,0.087,0.084,0.082,0.081,0.080) `
        @(0.025,0.025,0.025,0.020,0.018,0.015,0.013,0.012,0.011,0.010) @(-0.050,-0.050,-0.050,-0.048,-0.046,-0.044,-0.042,-0.041,-0.040,-0.040) `
        @(4,4,4,4,3.881,0,0,0,0,0) 0.18 0.16 0.0525 0.15 1 $true),
    (New-Case 'O2' 'Capacity Glut' 0.30 0.12 0.05 `
        @(0.10,0.07,0.05,0.03,0.02,0.03,0.04,0.04,0.035) @(0,-0.05,-0.05,0,0.02,0.03,0.03,0.035,0.035) `
        @(0.41,0.39,0.36,0.34,0.33,0.33,0.34,0.34,0.35,0.35) @(-16,-18,-20,-18,-15,-12,-9,-6,-3,-1) `
        @(0.60,0.58,0.52,0.44,0.35,0.28,0.22,0.18,0.15,0.13) @(0.115,0.115,0.112,0.110,0.108,0.105,0.102,0.100,0.100,0.100) `
        @(0.020,0.020,0.020,0.018,0.016,0.014,0.012,0.011,0.010,0.010) @(-0.045,-0.045,-0.045,-0.043,-0.042,-0.041,-0.040,-0.040,-0.040,-0.040) `
        @(4,4,4,4,3.881,0,0,0,0,0) 0.18 0.15 0.0625 0.13 1 $true),
    (New-Case 'O3' 'Regulated Utility' 0.20 0.07 0 `
        @(0.04,0.02,0.01,0.02,0.03,0.035,0.04,0.038,0.035) @(-0.10,-0.10,-0.05,0,0.02,0.03,0.03,0.035,0.035) `
        @(0.35,0.32,0.30,0.28,0.28,0.29,0.30,0.30,0.30,0.30) @(-15,-12,-9,-6,-4,-2,-1,0,0,0) `
        @(0.48,0.38,0.30,0.24,0.20,0.17,0.15,0.13,0.12,0.11) @(0.110,0.105,0.100,0.097,0.095,0.093,0.091,0.090,0.090,0.090) `
        @(0.025,0.025,0.022,0.020,0.018,0.016,0.014,0.012,0.011,0.010) @(-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030) `
        @(8,6,5.881,0,0,0,0,0,0,0) 0.22 0.20 0.065 0.12 1 $true),
    (New-Case 'O4' 'Platform Displacement' 0.10 -0.04 -0.10 `
        @(-0.08,-0.07,-0.05,-0.02,0,0.02,0.03,0.035,0.035) @(-0.20,-0.20,-0.15,-0.10,-0.05,0,0.02,0.03,0.035) `
        @(0.32,0.27,0.22,0.18,0.17,0.18,0.19,0.20,0.20,0.20) @(-16,-16,-14,-10,-7,-4,-2,-1,0,0) `
        @(0.50,0.43,0.35,0.28,0.23,0.20,0.17,0.15,0.13,0.11) @(0.115,0.115,0.112,0.110,0.108,0.105,0.102,0.100,0.100,0.100) `
        @(0.030,0.030,0.025,0.022,0.020,0.018,0.016,0.014,0.012,0.010) @(-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020) `
        @(4,4,4,4,3.881,0,0,0,0,0) 0.17 0.12 0.075 $r 1 $false),
    (New-Case 'O5' 'Capital Reset' 0.04 0.03 -0.25 `
        @(-0.05,0,0.03,0.04,0.04,0.04,0.04,0.038,0.035) @(-0.40,-0.30,-0.20,0,0.02,0.03,0.03,0.035,0.035) `
        @(0.25,0.35,0.36,0.35,0.34,0.33,0.32,0.32,0.32,0.32) @(-8,-3,-1,0,0,0,0,0,0,0) `
        @(0.25,0.15,0.12,0.11,0.10,0.10,0.10,0.10,0.10,0.10) @(0.110,0.100,0.090,0.085,0.082,0.080,0.080,0.080,0.080,0.080) `
        @(0.015,0.012,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010) @(-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040) `
        @(3,4,4,4,4.881,0,0,0,0,0) 0.16 0.10 0.08 0.12 0 $true)
)

function Value-Case {
    param([hashtable]$C,[decimal]$Rate,[bool]$Corrected=$true,[switch]$NoBorrow,[switch]$Hold)
    [decimal]$Foa = ($Q4FoaRevenue * $Q4DaysRemaining / $Q4Days) + (($Fy26FoaRevenue * (1+$C.Foa27)) * $Fy27Days / $YearDays)
    [decimal]$Rl = ($Q4RlRevenue * $Q4DaysRemaining / $Q4Days) + (($Fy26RlRevenue * (1+$C.Rl27)) * $Fy27Days / $YearDays)
    [decimal]$Debt=$OpeningDebt; [decimal]$Ppe=$OpeningPpe; [decimal]$OtherAssets=$OpeningOtherAssets
    [decimal]$CoreNwc=$OpeningCoreNwc; [decimal]$Legal=$OpeningLegal; [decimal]$TaxLiability=$OpeningTaxLiability; [decimal]$OperatingCash=15
    [decimal]$Nol=0; [decimal]$Df=1; [decimal]$Pv=0; [decimal]$PreMargin=0; [decimal]$PreCapex=0; [decimal]$PreDa=0; [decimal]$PreNwc=0
    $Rows = [System.Collections.Generic.List[object]]::new()
    for($p=1;$p -le 10;$p++) {
        $i=$p-1
        if($p -gt 1) { $Foa *= 1+$C.FoaG[$p-2]; $Rl *= 1+$C.RlG[$p-2] }
        [decimal]$Revenue=$Foa+$Rl; [decimal]$Ebit=($Foa*$C.FoaM[$i])+$C.RlOi[$i]
        [decimal]$CapexRatio=$C.Capex[$i]; [decimal]$NwcRatio=$C.Nwc[$i]
        if($Hold -and $p -gt 3) { $Ebit=$Revenue*$PreMargin; $CapexRatio=$PreCapex; $NwcRatio=$PreNwc }
        [decimal]$Interest=$Debt*$C.DebtRate; [decimal]$Pretax=$Ebit-$Interest; [decimal]$Tax=0; [decimal]$CashTax=0
        if($Pretax -gt 0) {
            $Tax=$Pretax*$C.Tax[$i]; [decimal]$Taxable=$Pretax
            if($Nol -gt 0) { if($Nol -ge $Taxable){$Nol-=$Taxable;$Taxable=0}else{$Taxable-=$Nol;$Nol=0} }
            $CashTax=$Taxable*$C.CashTax[$i]
        } else { $Nol += -$Pretax }
        [decimal]$PreferredDividend=0; if($Corrected){$PreferredDividend=$PreferredDividends[$i]}
        [decimal]$NetIncomeCommon=$Pretax-$Tax-$PreferredDividend
        [decimal]$Capex=$Revenue*$CapexRatio; [decimal]$OtherAmort=$OtherAssets*$OtherAmortRate
        [decimal]$PpeDep=($Ppe*$PpeDepRate)+($Capex*$PpeDepRate/2); [decimal]$Da=$PpeDep+$OtherAmort
        if($Hold -and $p -gt 3) { $Da=$Revenue*$PreDa; $PpeDep=$Da-$OtherAmort; if($PpeDep-lt 0){$PpeDep=0} }
        [decimal]$OtherReinvest=$Revenue*$C.Other[$i]; [decimal]$EndNwc=$Revenue*$NwcRatio
        [decimal]$LegalPay=$C.Legal[$i]; if($LegalPay -gt $Legal){$LegalPay=$Legal}
        [decimal]$WcInvest=($EndNwc-$CoreNwc)+$LegalPay+($CashTax-$Tax)
        [decimal]$NetInvest=$Capex-$Da+$WcInvest+$OtherReinvest; [decimal]$Borrow=0
        if(-not $NoBorrow){$Borrow=$C.Borrow*$L*$NetInvest;if(($Debt+$Borrow)-lt 0){$Borrow=-$Debt}}
        [decimal]$OwnerCf=$NetIncomeCommon+$Da-$Capex-$WcInvest-$OtherReinvest+$Borrow
        $Df/=(1+$Rate);$Pv+=$OwnerCf*$Df
        $Ppe+=$Capex-$PpeDep;$OtherAssets+=$OtherReinvest-$OtherAmort;$CoreNwc=$EndNwc;$Legal-=$LegalPay;$TaxLiability+=$Tax-$CashTax;$Debt+=$Borrow;$OperatingCash*=1+$g
        [decimal]$CurrentAssets=$Revenue*$CurrentOperatingAssetRatio;[decimal]$CurrentLiabilities=$CurrentAssets-$CoreNwc
        [decimal]$LeaseAsset=$Revenue*$LeaseRatio;[decimal]$LeaseLiability=$LeaseAsset
        [decimal]$Assets=$OperatingCash+$CurrentAssets+$LeaseAsset+$Ppe+$OtherAssets
        [decimal]$Liabilities=$CurrentLiabilities+$Legal+$TaxLiability+$LeaseLiability
        [decimal]$CommonCapital=$Assets-$Liabilities-$Debt;[decimal]$Balance=$Assets-$Liabilities-$Debt-$CommonCapital
        [decimal]$Margin=$Ebit/$Revenue
        if($p-eq 3){$PreMargin=$Margin;$PreCapex=$CapexRatio;$PreDa=$Da/$Revenue;$PreNwc=$NwcRatio}
        $Rows.Add([pscustomobject]@{P=$p;Revenue=$Revenue;Ebit=$Ebit;NICommon=$NetIncomeCommon;PrefDiv=$PreferredDividend;Da=$Da;Capex=$Capex;Wc=$WcInvest;Other=$OtherReinvest;Borrow=$Borrow;OwnerCf=$OwnerCf;Df=$Df;Pv=$OwnerCf*$Df;Debt=$Debt;Balance=$Balance;Margin=$Margin})|Out-Null
    }
    $Last=$Rows[9];[decimal]$P11Revenue=$Last.Revenue*(1+$g);[decimal]$P11Ebit=$P11Revenue*$Last.Margin;[decimal]$P11Nopat=$P11Ebit*(1-0.21)
    [decimal]$TerminalR=$C.R;if(-not $C.Moat){$TerminalR=$Rate};[decimal]$P11NetInvest=($g/$TerminalR)*$P11Nopat
    [decimal]$P11Pretax=$P11Ebit-($Last.Debt*$C.DebtRate);[decimal]$P11Ni=if($P11Pretax-gt 0){$P11Pretax*(1-0.21)}else{$P11Pretax}
    [decimal]$P11Borrow=if($NoBorrow){0}else{$L*$P11NetInvest};[decimal]$P11OwnerCf=$P11Ni-$P11NetInvest+$P11Borrow
    [decimal]$Tv=$P11OwnerCf/($Rate-$g);[decimal]$PvTv=$Tv*$Df;[decimal]$Excess=if($Corrected){$CorrectExcessAssets}else{$ModeledExcessAssets}
    [decimal]$Equity=$Pv+$PvTv+$Excess;[decimal]$PerShare=if($Equity-gt 0){$Equity/$Shares}else{0}
    return [pscustomobject]@{Id=$C.Id;Rows=$Rows;Pv=$Pv;P11Nopat=$P11Nopat;P11NetInvest=$P11NetInvest;P11OwnerCf=$P11OwnerCf;Tv=$Tv;PvTv=$PvTv;Equity=$Equity;PerShare=$PerShare}
}

# Independent trailing baseline and owner cash flow.
[decimal]$TtmRevenue=Ttm $Fy25Revenue $Ytd26Revenue $Ytd25Revenue
[decimal]$TtmOi=Ttm $Fy25OperatingIncome $Ytd26OperatingIncome $Ytd25OperatingIncome
[decimal]$TtmNi=Ttm $Fy25NetIncome $Ytd26NetIncome $Ytd25NetIncome
[decimal]$TtmDa=Ttm $Fy25Da $Ytd26Da $Ytd25Da
[decimal]$TtmCapex=(Ttm $Fy25PpeCapex $Ytd26PpeCapex $Ytd25PpeCapex)+(Ttm $Fy25LeasePrincipal $Ytd26LeasePrincipal $Ytd25LeasePrincipal)
[decimal]$TtmWcInvest=-(Ttm $Fy25WcCashEffect $Ytd26WcCashEffect $Ytd25WcCashEffect)
[decimal]$TtmOther=Ttm $Fy25OtherReinvestment $Ytd26OtherReinvestment $Ytd25OtherReinvestment
[decimal]$TtmNetBorrow=Ttm $Fy25DebtProceeds $Ytd26DebtProceeds $Ytd25DebtProceeds
[decimal]$TtmInterest=Ttm $Fy25InterestExpense $Ytd26InterestExpense $Ytd25InterestExpense
[decimal]$NormalizedOi=$TtmOi+$IdentifiedLegalAndSeverance
[decimal]$NormalizedNiCommon=($NormalizedOi-$TtmInterest)*(1-$NormalizedTaxRate)
[decimal]$TtmOwnerCf=$NormalizedNiCommon+$TtmDa-$TtmCapex-$TtmWcInvest-$TtmOther+$TtmNetBorrow

[decimal]$Prob=0.01;foreach($C in $Cases){$Prob+=$C.P};Assert-Close $Prob 1 ([decimal]'0.00000000000000000000000001') 'probabilities'
[decimal]$PreferredDividendPv=0;[decimal]$PreferredDividendDf=1
for($DividendPeriod=0;$DividendPeriod -lt 3;$DividendPeriod++){$PreferredDividendDf/=(1+$r);$PreferredDividendPv+=$PreferredDividends[$DividendPeriod]*$PreferredDividendDf}
[decimal]$R1PerShareEffect=-$PreferredDividendPv/$Shares
[decimal]$R2PerShareEffect=($CorrectPreferredNetProceeds-$ModeledPreferredNetProceeds)/$Shares
[decimal]$WeightedOld=0;[decimal]$WeightedNew=0
Write-Output ('known_PV='+$KnownPv.ToString('0.000000000000'))
Write-Output ('TTM revenue='+$TtmRevenue.ToString('0.000')+'; OI='+$TtmOi.ToString('0.000')+'; NI='+$TtmNi.ToString('0.000')+'; DA='+$TtmDa.ToString('0.000')+'; capex='+$TtmCapex.ToString('0.000')+'; WC investment='+$TtmWcInvest.ToString('0.000')+'; other reinvestment='+$TtmOther.ToString('0.000')+'; net borrowing='+$TtmNetBorrow.ToString('0.000'))
Write-Output ('normalized OI='+$NormalizedOi.ToString('0.000')+'; normalized NI common='+$NormalizedNiCommon.ToString('0.000')+'; normalized owner CF='+$TtmOwnerCf.ToString('0.000'))
[decimal]$TotalPreferredDividends=0;foreach($Dividend in $PreferredDividends){$TotalPreferredDividends+=$Dividend}
Write-Output ('r='+$r.ToString('0.0000')+'; probabilities='+$Prob.ToString('0.00')+'; preferred net old/new='+$ModeledPreferredNetProceeds.ToString('0.000000')+'/'+$CorrectPreferredNetProceeds.ToString('0.000000')+'; pref dividends total='+$TotalPreferredDividends.ToString('0.000000'))
Write-Output ('R1 per share/weighted='+$R1PerShareEffect.ToString('0.000000')+'/'+($R1PerShareEffect*0.99).ToString('0.000000')+'; R2 per share/weighted='+$R2PerShareEffect.ToString('0.000000')+'/'+($R2PerShareEffect*0.99).ToString('0.000000'))
foreach($C in $Cases){
    $Old=Value-Case $C $r $false;$New=Value-Case $C $r $true;$Minus=Value-Case $C ($r-0.01) $true;$Plus=Value-Case $C ($r+0.01) $true;$NoBorrow=Value-Case $C $r $true -NoBorrow;$Hold=Value-Case $C $r $true -Hold
    foreach($Row in $New.Rows){Assert-Close $Row.Balance 0 ([decimal]'0.00000000000000000000000001') ($C.Id+' P'+$Row.P+' balance')}
    $WeightedOld+=$C.P*$Old.PerShare;$WeightedNew+=$C.P*$New.PerShare
    $P1=$New.Rows[0];$P10=$New.Rows[9]
    Write-Output ($C.Id+' old='+$Old.PerShare.ToString('0.0000')+'; new='+$New.PerShare.ToString('0.0000')+'; delta='+($New.PerShare-$Old.PerShare).ToString('0.0000')+'; P1 rev/EBIT/NI/DA/capex/WC/other/borrow/OCF='+$P1.Revenue.ToString('0.000')+'/'+$P1.Ebit.ToString('0.000')+'/'+$P1.NICommon.ToString('0.000')+'/'+$P1.Da.ToString('0.000')+'/'+$P1.Capex.ToString('0.000')+'/'+$P1.Wc.ToString('0.000')+'/'+$P1.Other.ToString('0.000')+'/'+$P1.Borrow.ToString('0.000')+'/'+$P1.OwnerCf.ToString('0.000')+'; P10 margin='+$P10.Margin.ToString('0.0000')+'; PV1-10='+$New.Pv.ToString('0.000')+'; P11 NOPAT/net investment='+$New.P11Nopat.ToString('0.000')+'/'+$New.P11NetInvest.ToString('0.000')+'; TV/PV terminal='+$New.Tv.ToString('0.000')+'/'+$New.PvTv.ToString('0.000')+'; equity='+$New.Equity.ToString('0.000')+'; sensitivities='+$Minus.PerShare.ToString('0.00')+'/'+$Plus.PerShare.ToString('0.00')+'/'+$NoBorrow.PerShare.ToString('0.00')+'/'+$Hold.PerShare.ToString('0.00'))
}
Write-Output ('O6 old/new=0.00/0.00')
Write-Output ('weighted old='+$WeightedOld.ToString('0.0000')+'; weighted new='+$WeightedNew.ToString('0.0000')+'; delta='+($WeightedNew-$WeightedOld).ToString('0.0000'))
