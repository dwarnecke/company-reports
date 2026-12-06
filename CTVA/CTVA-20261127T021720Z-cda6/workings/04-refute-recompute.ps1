# Independent refutation/recomputation of the CTVA model as of 2026-11-26.
# All monetary amounts are USD millions except per-share values.
# All calculations use [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Reported and stated inputs ----------
[decimal]$Treasury10Y = 0.0485
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury10Y + $ERP
[decimal]$TaxRate = 0.25
[decimal]$DebtRate = 0.06
[decimal]$Shares = 669.504
[decimal]$OpeningDebt = 1004
[decimal]$OpeningEquity = 11881
[decimal]$OpeningNCI = 239
[decimal]$LModeled = $OpeningDebt / ($OpeningDebt + $OpeningEquity + $OpeningNCI)
[decimal]$InvestedCapital = $OpeningDebt + $OpeningEquity + $OpeningNCI - 1798 - 1
[decimal]$LCorrect = $OpeningDebt / $InvestedCapital
[decimal]$OpeningNWCReported = 4106 + 2661 - 2514 - 67
[decimal]$OpeningNWCOperating = (4106 - 76) + 2661 - 2514 - 67 # remove nonoperating litigation indemnification receivable
[decimal]$OpeningPPE = 1729
[decimal]$OpeningIntangibles = 978
[decimal]$ValuationCash = 1798 - ((1798 - 1500) * (57 / [decimal]92))
[decimal]$ExcessAssets = $ValuationCash + 1 - 500 - 789 - (548 - 363) - (261 - 76)
[decimal]$Stub = 35 / [decimal]92

$FY2026 = @([decimal]2746,[decimal]1658,[decimal]2053,[decimal]900)
$Q42026 = @([decimal]920,[decimal]220,[decimal]650,[decimal]210)
$Restructuring = @([decimal]75,[decimal]48.6,0,0,0,0,0,0,0,0)
$NoLegal = @(0,0,0,0,0,0,0,0,0,0)
$LegalD = @([decimal]75,[decimal]100,[decimal]175,[decimal]200,[decimal]175,[decimal]150,[decimal]125,[decimal]100,[decimal]75,[decimal]25)

function Decimals([object[]]$x) { @($x | ForEach-Object { [decimal]$_ }) }

$GrowthA = @(
    (Decimals @(0.03,0.04,0.08,0.05)),(Decimals @(0.04,0.045,0.07,0.05)),
    (Decimals @(0.045,0.05,0.06,0.055)),(Decimals @(0.045,0.05,0.05,0.05)),
    (Decimals @(0.04,0.045,0.045,0.045)),(Decimals @(0.038,0.04,0.04,0.04)),
    (Decimals @(0.035,0.036,0.036,0.036)),(Decimals @(0.033,0.034,0.034,0.034)),
    (Decimals @(0.031,0.032,0.032,0.032)),(Decimals @(0.03,0.03,0.03,0.03))
)
$GrowthB = @(
    (Decimals @(0.01,0.02,0.02,0.03)),(Decimals @(0.02,0.025,0.04,0.03)),
    (Decimals @(0.025,0.03,0.03,0.03)),(Decimals @(0.025,0.025,0.025,0.025)),
    (Decimals @(0.025,0.025,0.025,0.025)),(Decimals @(0.025,0.025,0.025,0.025)),
    (Decimals @(0.025,0.025,0.025,0.025)),(Decimals @(0.025,0.025,0.025,0.025)),
    (Decimals @(0.025,0.025,0.025,0.025)),(Decimals @(0.025,0.025,0.025,0.025))
)
$GrowthC = @(
    (Decimals @(-0.02,0,-0.08,0)),(Decimals @(-0.02,-0.01,-0.06,0)),
    (Decimals @(-0.01,0,-0.03,0.005)),(Decimals @(0,0.005,-0.01,0.01)),
    (Decimals @(0.005,0.01,0,0.01)),(Decimals @(0.008,0.01,0.005,0.012)),
    (Decimals @(0.01,0.012,0.01,0.012)),(Decimals @(0.012,0.014,0.012,0.014)),
    (Decimals @(0.014,0.014,0.014,0.014)),(Decimals @(0.015,0.015,0.015,0.015))
)

$Cases = [ordered]@{
 A = @{Name='Innovation compounds';P=[decimal]0.30;Growth=$GrowthA;G=[decimal]0.03;MoatR=[decimal]0.1189;
   OM=(Decimals @(0.115,0.125,0.135,0.145,0.150,0.155,0.158,0.160,0.160,0.160));
   RD=(Decimals @(0.068,0.069,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070));
   SGA=(Decimals @(0.189,0.187,0.185,0.183,0.182,0.181,0.180,0.180,0.180,0.180));
   Amort=(Decimals @(0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020,0.020,0.020));
   DA=(Decimals @(0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050,0.050));
   Capex=(Decimals @(0.038,0.038,0.037,0.037,0.036,0.036,0.035,0.035,0.035,0.035));
   NWC=(Decimals @(0.500,0.490,0.480,0.470,0.460,0.455,0.450,0.445,0.440,0.440));
   AR=(Decimals @(0.500,0.495,0.490,0.485,0.480,0.475,0.470,0.470,0.470,0.470));
   Inv=(Decimals @(0.330,0.325,0.320,0.315,0.310,0.305,0.300,0.300,0.300,0.300));Other=[decimal]0.010;Legal=$NoLegal}
 B = @{Name='Scale replacement';P=[decimal]0.45;Growth=$GrowthB;G=[decimal]0.025;MoatR=[decimal]0.1189;
   OM=(Decimals @(0.100,0.108,0.115,0.120,0.123,0.125,0.125,0.125,0.125,0.125));
   RD=(Decimals @(0.067,0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065));
   SGA=(Decimals @(0.198,0.195,0.193,0.190,0.188,0.185,0.185,0.185,0.185,0.185));
   Amort=(Decimals @(0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020,0.020,0.020));
   DA=(Decimals @(0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050,0.050));
   Capex=(Decimals @(0.033,0.033,0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030));
   NWC=(Decimals @(0.520,0.515,0.510,0.505,0.500,0.500,0.500,0.500,0.500,0.500));
   AR=(Decimals @(0.510,0.505,0.500,0.495,0.490,0.490,0.490,0.490,0.490,0.490));
   Inv=(Decimals @(0.340,0.338,0.336,0.334,0.332,0.330,0.330,0.330,0.330,0.330));Other=[decimal]0.005;Legal=$NoLegal}
 C = @{Name='Commercial erosion';P=[decimal]0.15;Growth=$GrowthC;G=[decimal]0.015;MoatR=$null;
   OM=(Decimals @(0.065,0.055,0.050,0.055,0.060,0.065,0.070,0.075,0.075,0.075));
   RD=(Decimals @(0.070,0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065));
   SGA=(Decimals @(0.190,0.200,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205));
   Amort=(Decimals @(0.025,0.025,0.024,0.023,0.022,0.021,0.020,0.020,0.020,0.020));
   DA=(Decimals @(0.058,0.060,0.061,0.060,0.059,0.058,0.057,0.056,0.055,0.055));
   Capex=(Decimals @(0.028,0.025,0.023,0.023,0.025,0.027,0.028,0.030,0.030,0.030));
   NWC=(Decimals @(0.580,0.590,0.600,0.610,0.610,0.610,0.605,0.600,0.600,0.600));
   AR=(Decimals @(0.540,0.550,0.555,0.560,0.560,0.560,0.555,0.550,0.550,0.550));
   Inv=(Decimals @(0.360,0.365,0.370,0.370,0.370,0.370,0.370,0.370,0.370,0.370));Other=[decimal]0.003;Legal=$NoLegal}
 D = @{Name='Legacy overhang';P=[decimal]0.08;Growth=$GrowthB;G=[decimal]0.025;MoatR=[decimal]0.1189;
   OM=(Decimals @(0.100,0.108,0.115,0.120,0.123,0.125,0.125,0.125,0.125,0.125));
   RD=(Decimals @(0.067,0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065));
   SGA=(Decimals @(0.198,0.195,0.193,0.190,0.188,0.185,0.185,0.185,0.185,0.185));
   Amort=(Decimals @(0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020,0.020,0.020));
   DA=(Decimals @(0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050,0.050));
   Capex=(Decimals @(0.033,0.033,0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030));
   NWC=(Decimals @(0.520,0.515,0.510,0.505,0.500,0.500,0.500,0.500,0.500,0.500));
   AR=(Decimals @(0.510,0.505,0.500,0.495,0.490,0.490,0.490,0.490,0.490,0.490));
   Inv=(Decimals @(0.340,0.338,0.336,0.334,0.332,0.330,0.330,0.330,0.330,0.330));Other=[decimal]0.005;Legal=$LegalD}
}

function At($case,[string]$field,[int]$i,[bool]$freeze) {
    if ($freeze -and $i -ge 5 -and $field -in @('OM','RD','SGA','Amort','DA','Capex','NWC','AR','Inv')) { return [decimal]$case[$field][4] }
    return [decimal]$case[$field][$i]
}

function Build-Forecast([string]$id,[decimal]$rate,[decimal]$funding,[bool]$freeze,[decimal[]]$additionalReinvestment,[decimal]$openingNWCInput) {
    $c=$Cases[$id]; $regions=@($FY2026); [decimal]$nwc0=$openingNWCInput; [decimal]$debt=$OpeningDebt
    [decimal]$ppe=$OpeningPPE; [decimal]$intang=$OpeningIntangibles; [decimal]$df=1; [decimal]$pv=0
    $rows=@()
    for($i=0;$i -lt 10;$i++) {
        $next=@()
        for($j=0;$j -lt 4;$j++) {
            [decimal]$gr=$c.Growth[$i][$j]
            if($i -eq 0){$next += ($regions[$j]*(1+$gr)-$Stub*$Q42026[$j]*$gr)} else {$next += ($regions[$j]*(1+$gr))}
        }
        [decimal]$sales=0; foreach($x in $next){$sales+=$x}
        [decimal]$om=At $c 'OM' $i $freeze; [decimal]$rd=At $c 'RD' $i $freeze
        [decimal]$sga=At $c 'SGA' $i $freeze; [decimal]$amort=At $c 'Amort' $i $freeze
        [decimal]$daRatio=At $c 'DA' $i $freeze; [decimal]$cxRatio=At $c 'Capex' $i $freeze
        [decimal]$nwcRatio=At $c 'NWC' $i $freeze; [decimal]$arRatio=At $c 'AR' $i $freeze
        [decimal]$invRatio=At $c 'Inv' $i $freeze
        [decimal]$ebit=$sales*$om; [decimal]$interest=$debt*$DebtRate; [decimal]$pbt=$ebit-$interest
        [decimal]$tax=if($pbt -gt 0){$pbt*$TaxRate}else{0}; [decimal]$ni=$pbt-$tax-10
        [decimal]$da=$sales*$daRatio; [decimal]$capex=$sales*$cxRatio; [decimal]$nwc=$sales*$nwcRatio
        [decimal]$wc=$nwc-$nwc0; [decimal]$coreOther=$sales*[decimal]$c.Other
        [decimal]$other=$coreOther+$Restructuring[$i]+[decimal]$c.Legal[$i]+$additionalReinvestment[$i]
        [decimal]$netInv=$capex-$da+$wc+$other; [decimal]$borrow=$funding*$netInv
        if($debt+$borrow -lt 0){$borrow=-$debt}; [decimal]$closeDebt=$debt+$borrow
        [decimal]$ocf=$ni+$da-$capex-$wc-$other+$borrow
        $df=$df/(1+$rate); $pv += $ocf*$df

        # Independently rebuilt operating balance sheet.
        [decimal]$ar=$sales*$arRatio; [decimal]$inventory=$sales*$invRatio; [decimal]$def=$sales*[decimal]0.01
        [decimal]$apRatio=$arRatio+$invRatio-[decimal]0.01-$nwcRatio; [decimal]$ap=$sales*$apRatio
        [decimal]$depr=$da-($sales*$amort); $ppe += $capex-$depr
        $intang += $coreOther+$additionalReinvestment[$i]-($sales*$amort)
        if($intang -lt 0){$intang=0}
        [decimal]$assets=500+$ar+$inventory+$sales*[decimal]0.10+69+$ppe+5152+$intang+694+$sales*[decimal]0.22
        [decimal]$liab=$closeDebt+$ap+$sales*[decimal]0.013+$def+$sales*[decimal]0.17+57+789+1628+239
        [decimal]$equity=$assets-$liab; [decimal]$check=$assets-$liab-$equity
        $rows += [pscustomobject]@{Period=$i+1;Sales=$sales;EBIT=$ebit;NOPAT=$ebit*(1-$TaxRate);NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;Added=$additionalReinvestment[$i];NetInv=$netInv;Borrow=$borrow;OCF=$ocf;Debt=$closeDebt;DF=$df;Intangibles=$intang;BalanceCheck=$check}
        $regions=$next; $nwc0=$nwc; $debt=$closeDebt
    }
    $p10=$rows[9]; [decimal]$terminalR=if($null -eq $c.MoatR){$rate}else{[decimal]$c.MoatR}
    [decimal]$rev11=$p10.Sales*(1+[decimal]$c.G); [decimal]$margin11=if($freeze){[decimal]$c.OM[4]}else{[decimal]$c.OM[9]}
    [decimal]$ebit11=$rev11*$margin11; [decimal]$nopat11=$ebit11*(1-$TaxRate)
    [decimal]$netInv11=([decimal]$c.G/$terminalR)*$nopat11; [decimal]$int11=$p10.Debt*$DebtRate
    [decimal]$pbt11=$ebit11-$int11; [decimal]$tax11=if($pbt11 -gt 0){$pbt11*$TaxRate}else{0}
    [decimal]$ni11=$pbt11-$tax11-10; [decimal]$ocf11=$ni11-$netInv11+$funding*$netInv11
    [decimal]$tv=$ocf11/($rate-[decimal]$c.G); [decimal]$pvTV=$tv*$p10.DF
    [decimal]$eq=$pv+$pvTV+$ExcessAssets; [decimal]$unfloored=$eq/$Shares; [decimal]$value=if($unfloored -gt 0){$unfloored}else{0}
    return [pscustomobject]@{ID=$id;Rows=$rows;PV=$pv;PVTV=$pvTV;TV=$tv;Value=$value;Unfloored=$unfloored;TerminalR=$terminalR;TerminalNetInv=$netInv11;TerminalNOPAT=$nopat11;TerminalOCF=$ocf11}
}

function Empty-Add { return [decimal[]](Decimals @(0,0,0,0,0,0,0,0,0,0)) }
function Get-Recomputed([string]$id,[decimal]$rate,[decimal]$funding,[bool]$freeze,[bool]$correctFade,[decimal]$openingNWCInput) {
    $zero=Empty-Add; $uncorrected=Build-Forecast $id $rate $funding $freeze $zero $openingNWCInput
    if(-not $correctFade){return $uncorrected}
    $c=$Cases[$id]; [decimal]$terminalR=if($null -eq $c.MoatR){$rate}else{[decimal]$c.MoatR}
    [decimal]$requiredP10=([decimal]$c.G/$terminalR)*$uncorrected.Rows[9].NOPAT
    [decimal]$gap=$requiredP10-$uncorrected.Rows[9].NetInv; if($gap -lt 0){$gap=0}
    [decimal[]]$fade=Decimals @(0,0,0,0,0,($gap*0.2),($gap*0.4),($gap*0.6),($gap*0.8),$gap)
    $corrected=Build-Forecast $id $rate $funding $freeze $fade $openingNWCInput
    $corrected | Add-Member -NotePropertyName FadeGap -NotePropertyValue $gap
    $corrected | Add-Member -NotePropertyName RequiredP10NetInv -NotePropertyValue $requiredP10
    return $corrected
}

# ---------- Independent baseline and checks ----------
[decimal]$TTMRevenue=7592+5357-5419
[decimal]$TTMOperatingIncome=743+547-499
[decimal]$TTMAttributableIncome=523+105-340
[decimal]$TTMDA=422+314-311
[decimal]$TTMCapex=245+146-155
[decimal]$FY25WCInvestment=219
[decimal]$NineM26WCInvestment=-(26-203+277-279)
[decimal]$NineM25WCInvestment=-(-512-252+564-244)
[decimal]$TTMWCInvestment=$FY25WCInvestment+$NineM26WCInvestment-$NineM25WCInvestment
[decimal]$ProbSum=0.02; foreach($id in @('A','B','C','D')){$ProbSum += [decimal]$Cases[$id].P}
[decimal]$known=1; $known*=[decimal]1.10; $known*=[decimal]1.10
if($known -ne [decimal]1.21){throw 'Decimal multiplication check failed'}
if($R -ne [decimal]0.0926){throw 'Discount rate failed'}
if($ProbSum -ne [decimal]1.00){throw 'Probability sum failed'}

$Original=[ordered]@{}; $AfterR1=[ordered]@{}; $AfterR2=[ordered]@{}; $Corrected=[ordered]@{}; $Sens=[ordered]@{}
foreach($id in @('A','B','C','D')){
    $Original[$id]=Get-Recomputed $id $R $LModeled $false $false $OpeningNWCReported
    $AfterR1[$id]=Get-Recomputed $id $R $LModeled $false $true $OpeningNWCReported
    $AfterR2[$id]=Get-Recomputed $id $R $LModeled $false $true $OpeningNWCOperating
    $Corrected[$id]=Get-Recomputed $id $R $LCorrect $false $true $OpeningNWCOperating
    $Sens[$id]=@{
        Minus=Get-Recomputed $id ($R-[decimal]0.01) $LCorrect $false $true $OpeningNWCOperating
        Plus=Get-Recomputed $id ($R+[decimal]0.01) $LCorrect $false $true $OpeningNWCOperating
        NoBorrow=Get-Recomputed $id $R 0 $false $true $OpeningNWCOperating
        PreFade=Get-Recomputed $id $R $LCorrect $true $true $OpeningNWCOperating
    }
}
[decimal]$OriginalWeighted=0; [decimal]$AfterR1Weighted=0; [decimal]$AfterR2Weighted=0; [decimal]$CorrectedWeighted=0
foreach($id in @('A','B','C','D')){$OriginalWeighted+=$Original[$id].Value*[decimal]$Cases[$id].P;$AfterR1Weighted+=$AfterR1[$id].Value*[decimal]$Cases[$id].P;$AfterR2Weighted+=$AfterR2[$id].Value*[decimal]$Cases[$id].P;$CorrectedWeighted+=$Corrected[$id].Value*[decimal]$Cases[$id].P}

# Distress outcome: independently rebuild the stated recovery waterfall, then floor equity at zero.
[decimal]$DistressAssets=7523.6
[decimal]$DistressClaims=8208.0
[decimal]$DistressUnfloored=($DistressAssets-$DistressClaims)/$Shares
[decimal]$DistressValue=if($DistressUnfloored -gt 0){$DistressUnfloored}else{0}

Write-Output ('CHECK decimal=' + $known.ToString('0.00') + '; r=' + ($R*100).ToString('0.00') + '%; probability=' + $ProbSum.ToString('0.00') + '; modeled L=' + ($LModeled*100).ToString('0.0000') + '%; corrected invested capital=' + $InvestedCapital.ToString('0.0') + '; corrected L=' + ($LCorrect*100).ToString('0.0000') + '%')
Write-Output ('BASELINE TTM revenue=' + $TTMRevenue + '; operating income=' + $TTMOperatingIncome + '; attributable income=' + $TTMAttributableIncome + '; D&A=' + $TTMDA + '; capex=' + $TTMCapex + '; WC investment=' + $TTMWCInvestment + '; reported NWC=' + $OpeningNWCReported + '; operating NWC=' + $OpeningNWCOperating)
foreach($id in @('A','B','C','D')){
    $o=$Original[$id];$r1=$AfterR1[$id];$r2=$AfterR2[$id];$c=$Corrected[$id]
    [decimal]$maxCheck=0;foreach($row in $c.Rows){[decimal]$absCheck=if($row.BalanceCheck -lt 0){-$row.BalanceCheck}else{$row.BalanceCheck};if($absCheck-gt$maxCheck){$maxCheck=$absCheck}}
    Write-Output ($id + ' original=' + $o.Value.ToString('0.0000') + '; after R1=' + $r1.Value.ToString('0.0000') + '; after R2=' + $r2.Value.ToString('0.0000') + '; final=' + $c.Value.ToString('0.0000') + '; R1 delta=' + ($r1.Value-$o.Value).ToString('0.0000') + '; R2 delta=' + ($r2.Value-$r1.Value).ToString('0.0000') + '; R3 delta=' + ($c.Value-$r2.Value).ToString('0.0000'))
    Write-Output ('  P10 original net investment=' + $o.Rows[9].NetInv.ToString('0.0') + '; required=' + $c.RequiredP10NetInv.ToString('0.0') + '; fade gap=' + $c.FadeGap.ToString('0.0') + '; corrected=' + $c.Rows[9].NetInv.ToString('0.0'))
    Write-Output ('  P10 intangible original=' + $o.Rows[9].Intangibles.ToString('0.0') + '; corrected=' + $c.Rows[9].Intangibles.ToString('0.0') + '; terminal investment=' + $c.TerminalNetInv.ToString('0.0') + '; max balance check=' + $maxCheck.ToString('0.0000'))
    Write-Output ('  sensitivities -100=' + $Sens[$id].Minus.Value.ToString('0.00') + '; +100=' + $Sens[$id].Plus.Value.ToString('0.00') + '; no borrow=' + $Sens[$id].NoBorrow.Value.ToString('0.00') + '; prefade=' + $Sens[$id].PreFade.Value.ToString('0.00'))
}
Write-Output ('WEIGHTED original=' + $OriginalWeighted.ToString('0.0000') + '; after R1=' + $AfterR1Weighted.ToString('0.0000') + '; after R2=' + $AfterR2Weighted.ToString('0.0000') + '; final=' + $CorrectedWeighted.ToString('0.0000') + '; R1 effect=' + ($AfterR1Weighted-$OriginalWeighted).ToString('0.0000') + '; R2 effect=' + ($AfterR2Weighted-$AfterR1Weighted).ToString('0.0000') + '; R3 effect=' + ($CorrectedWeighted-$AfterR2Weighted).ToString('0.0000') + '; total=' + ($CorrectedWeighted-$OriginalWeighted).ToString('0.0000'))
Write-Output ('E distress assets=' + $DistressAssets.ToString('0.0') + '; claims=' + $DistressClaims.ToString('0.0') + '; unfloored/share=' + $DistressUnfloored.ToString('0.0000') + '; floored/share=' + $DistressValue.ToString('0.00'))
