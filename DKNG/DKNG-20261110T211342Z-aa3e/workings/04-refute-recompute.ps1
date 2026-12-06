$ErrorActionPreference = 'Stop'

# DKNG refute-stage independent recomputation. USD millions except per-share data.
# The disclosed operating drivers are imported from the prior stage's input register;
# no modeled schedule, cash flow, value or tax output is reused.
. .\03-model-dcf.ps1 | Out-Null

[decimal]$R_Treasury = 0.0498
[decimal]$R_ERP = 0.0441
[decimal]$R_Hurdle = $R_Treasury + $R_ERP
[decimal]$R_Shares = 545.37809
[decimal]$R_ExcessAssets = 563.679
[decimal]$R_OpeningDebt = 2236.000
[decimal]$R_TaxRate = 0.27
[decimal]$R_L = [decimal]2236.000 / [decimal]2460.899
[decimal]$R_OpeningNWC = [decimal]100.449 + [decimal]121.519 - [decimal]858.953
[decimal]$R_OpeningCapitalAssets = [decimal]90.734 + [decimal]809.503

# TTM inputs independently restated from FY25, 9M26 and 9M25 filings.
$ttmInputs = @(
    @{Line='Revenue'; FY=[decimal]6054.525; CY=[decimal]4418.374; PY=[decimal]4065.332},
    @{Line='Net income attributable to common'; FY=[decimal]3.710; CY=[decimal]-515.260; PY=[decimal]-132.716},
    @{Line='D&A'; FY=[decimal]275.488; CY=[decimal]229.383; PY=[decimal]201.486},
    @{Line='Capex (PPE + capitalized software)'; FY=[decimal]146.506; CY=[decimal]168.891; PY=[decimal]104.828},
    @{Line='Working-capital investment'; FY=[decimal]-58.064; CY=[decimal]-123.380; PY=[decimal]-12.218}
)

function R-DF([decimal]$Rate,[int]$Period) {
    [decimal]$f=1
    if($Period -gt 0){1..$Period|ForEach-Object{$f=$f*(1+$Rate)}}
    return $f
}

function R-Min([decimal]$A,[decimal]$B) { if($A -lt $B){return $A}; return $B }

function R-TaxOriginal([decimal]$Pretax,[decimal]$NOL) {
    [decimal]$used=0; [decimal]$tax=0
    if($Pretax -gt 0){$used=R-Min $NOL ($Pretax*[decimal]0.80);$tax=($Pretax-$used)*$R_TaxRate}
    [pscustomobject]@{Tax=$tax;Pre=0;Post=($NOL-$used)}
}

function R-TaxCorrected([decimal]$Pretax,[decimal]$PreNOL,[decimal]$PostNOL) {
    [decimal]$preUsed=0;[decimal]$postUsed=0;[decimal]$tax=0
    if($Pretax -gt 0){
        $preUsed=R-Min $PreNOL $Pretax
        [decimal]$afterPre=$Pretax-$preUsed
        $postUsed=R-Min $PostNOL ($afterPre*[decimal]0.80)
        $tax=($Pretax-$preUsed-$postUsed)*$R_TaxRate
    }
    [pscustomobject]@{Tax=$tax;Pre=($PreNOL-$preUsed);Post=($PostNOL-$postUsed)}
}

function R-Simulate($o,[string]$TaxMode='Corrected',[string]$Finance='Policy',[string]$RatioMode='Faded') {
    [decimal]$debt=$R_OpeningDebt;[decimal]$nwc=$R_OpeningNWC
    [decimal]$preNOL=600;[decimal]$postNOL=3700;[decimal]$oldNOL=4300
    [decimal]$pv=0; $rows=@()
    for($i=0;$i -lt 10;$i++){
        [int]$ri=$i;if($RatioMode -eq 'HoldP5' -and $i -gt 4){$ri=4}
        [decimal]$sports=$o.SportsVolume[$i]*$o.SportsNRM[$i]*1000
        [decimal]$ig=$o.IGIndex[$i]*$o.IGRevPerIndex
        [decimal]$other=$o.OtherIndex[$i]*$o.OtherRevPerIndex
        [decimal]$pred=$o.PredCustomers[$i]*$o.PredRevPerCustomer[$i]
        [decimal]$rev=$sports+$ig+$other+$pred
        [decimal]$adj=$rev*$o.AdjEBITDAMargin[$ri]
        [decimal]$sbc=$rev*$o.SBCRatio[$ri]
        [decimal]$da=$rev*$o.DARatio[$ri]
        [decimal]$ebit=$adj-$sbc-$da
        [decimal]$interest=$debt*$DebtRate[$i]
        [decimal]$pretax=$ebit-$interest
        if($TaxMode -eq 'Original'){$ts=R-TaxOriginal $pretax $oldNOL;$oldNOL=$ts.Post}
        else{$ts=R-TaxCorrected $pretax $preNOL $postNOL;$preNOL=$ts.Pre;$postNOL=$ts.Post}
        [decimal]$ni=$pretax-$ts.Tax
        [decimal]$capex=$rev*$o.CapexRatio[$ri]
        [decimal]$newNWC=$rev*$o.NWCRatio[$ri]
        [decimal]$wc=$newNWC-$nwc
        [decimal]$otherReinvest=$rev*$o.OtherReinvestRatio[$ri]
        [decimal]$netInvest=$capex-$da+$wc+$otherReinvest
        [decimal]$borrow=0;if($Finance -eq 'Policy'){$borrow=$R_L*$netInvest}
        [decimal]$ocf=$ni+$da-$capex-$wc-$otherReinvest+$borrow
        [decimal]$df=R-DF $R_Hurdle ($i+1);$pv+=$ocf/$df
        [decimal]$openingDebt=$debt;$debt+=$borrow;$nwc=$newNWC
        $rows+=[pscustomobject]@{P=($i+1);Revenue=$rev;AdjEBITDA=$adj;SBC=$sbc;DA=$da;EBIT=$ebit;OpeningDebt=$openingDebt;Interest=$interest;Pretax=$pretax;Tax=$ts.Tax;NI=$ni;PreNOL=$preNOL;PostNOL=$postNOL;Capex=$capex;NWC=$newNWC;WC=$wc;Other=$otherReinvest;NetInvestment=$netInvest;Borrow=$borrow;OCF=$ocf;DF=$df;Debt=$debt}
    }
    [int]$ti=9;if($RatioMode -eq 'HoldP5'){$ti=4}
    $p10=$rows[9];[decimal]$rev11=$p10.Revenue*(1+$o.G)
    [decimal]$adj11=$rev11*$o.AdjEBITDAMargin[$ti];[decimal]$sbc11=$rev11*$o.SBCRatio[$ti]
    [decimal]$da11=$rev11*$o.DARatio[$ti];[decimal]$ebit11=$adj11-$sbc11-$da11
    [decimal]$int11=$p10.Debt*$DebtRate[9];[decimal]$pretax11=$ebit11-$int11
    if($TaxMode -eq 'Original'){$ts11=R-TaxOriginal $pretax11 $oldNOL}
    else{$ts11=R-TaxCorrected $pretax11 $preNOL $postNOL}
    [decimal]$ni11=$pretax11-$ts11.Tax;[decimal]$capex11=$rev11*$o.CapexRatio[$ti]
    [decimal]$nwc11=$rev11*$o.NWCRatio[$ti];[decimal]$wc11=$nwc11-$p10.NWC
    [decimal]$other11=$rev11*$o.OtherReinvestRatio[$ti]
    [decimal]$netInvest11=$capex11-$da11+$wc11+$other11
    [decimal]$borrow11=0;if($Finance -eq 'Policy'){$borrow11=$R_L*$netInvest11}
    [decimal]$ocf11=$ni11+$da11-$capex11-$wc11-$other11+$borrow11
    [decimal]$tv=$ocf11/($R_Hurdle-$o.G);[decimal]$pvTV=$tv/(R-DF $R_Hurdle 10)
    [decimal]$unfloored=($pv+$pvTV+$R_ExcessAssets)/$R_Shares
    [decimal]$value=$unfloored;if($value-lt0){$value=0}
    [pscustomobject]@{Id=$o.Id;Probability=$o.Probability;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$rev11;EBIT=$ebit11;Interest=$int11;Tax=$ts11.Tax;NI=$ni11;DA=$da11;Capex=$capex11;NWC=$nwc11;WC=$wc11;Other=$other11;NetInvestment=$netInvest11;Borrow=$borrow11;OCF=$ocf11};PV=$pv;PVTV=$pvTV;Unfloored=$unfloored;Value=$value}
}

function R-OldNoBorrow($corrected,$o) {
    [decimal]$pv=0
    foreach($x in $corrected.Rows){$pv+=($x.OCF-$x.Borrow)/$x.DF}
    [decimal]$term=$corrected.Terminal.OCF-$corrected.Terminal.Borrow
    [decimal]$v=($pv+$term/($R_Hurdle-$o.G)/(R-DF $R_Hurdle 10)+$R_ExcessAssets)/$R_Shares
    if($v-lt0){$v=0};return $v
}

function R-OldPreFade($corrected,$o) {
    $p10=$corrected.Rows[9];[decimal]$rev11=$p10.Revenue*(1+$o.G);[int]$i=4
    [decimal]$adj=$rev11*$o.AdjEBITDAMargin[$i];[decimal]$sbc=$rev11*$o.SBCRatio[$i]
    [decimal]$da=$rev11*$o.DARatio[$i];[decimal]$ebit=$adj-$sbc-$da
    [decimal]$pretax=$ebit-$p10.Debt*$DebtRate[9]
    $ts=R-TaxCorrected $pretax $p10.PreNOL $p10.PostNOL
    [decimal]$ni=$pretax-$ts.Tax;[decimal]$capex=$rev11*$o.CapexRatio[$i]
    [decimal]$nwc=$rev11*$o.NWCRatio[$i];[decimal]$wc=$nwc-$p10.NWC
    [decimal]$other=$rev11*$o.OtherReinvestRatio[$i]
    [decimal]$netInv=$capex-$da+$wc+$other;[decimal]$ocf=$ni-$netInv+$R_L*$netInv
    [decimal]$v=($corrected.PV+$ocf/($R_Hurdle-$o.G)/(R-DF $R_Hurdle 10)+$R_ExcessAssets)/$R_Shares
    if($v-lt0){$v=0};return $v
}

function R-NoMoatTerminalBound($corrected,$o) {
    # Bound: terminal return on new capital capped at r; explicit periods unchanged.
    [decimal]$nopat=$corrected.Terminal.EBIT*(1-$R_TaxRate)
    [decimal]$requiredNetInvest=$nopat*$o.G/$R_Hurdle
    [decimal]$termOCF=$corrected.Terminal.NI-(1-$R_L)*$requiredNetInvest
    [decimal]$v=($corrected.PV+$termOCF/($R_Hurdle-$o.G)/(R-DF $R_Hurdle 10)+$R_ExcessAssets)/$R_Shares
    if($v-lt0){$v=0};return $v
}

function R-RateValue($corrected,$o,[decimal]$Rate) {
    [decimal]$pv=0
    foreach($x in $corrected.Rows){$pv+=$x.OCF/(R-DF $Rate $x.P)}
    [decimal]$v=($pv+$corrected.Terminal.OCF/($Rate-$o.G)/(R-DF $Rate 10)+$R_ExcessAssets)/$R_Shares
    if($v-lt0){$v=0};return $v
}

# Recompute O1-O4 from the disclosed product drivers.
$audit=@()
foreach($o in $outcomes){
    $original=R-Simulate $o 'Original' 'Policy' 'Faded'
    $corrected=R-Simulate $o 'Corrected' 'Policy' 'Faded'
    $zeroDebtCorrect=R-Simulate $o 'Corrected' 'Zero' 'Faded'
    $holdP5Correct=R-Simulate $o 'Corrected' 'Policy' 'HoldP5'
    $audit+=[pscustomobject]@{Id=$o.Id;Probability=$o.Probability;Original=$original;Corrected=$corrected;OldNoBorrow=(R-OldNoBorrow $corrected $o);CorrectNoBorrow=$zeroDebtCorrect.Value;OldPreFade=(R-OldPreFade $corrected $o);CorrectPreFade=$holdP5Correct.Value;NoMoatBound=(R-NoMoatTerminalBound $corrected $o);RateMinus=(R-RateValue $corrected $o ($R_Hurdle-[decimal]0.01));RatePlus=(R-RateValue $corrected $o ($R_Hurdle+[decimal]0.01))}
}

# O5: reproduce prior value, then make the disclosed P2 income/cash rows obey the owner-cash bridge.
[decimal]$o5Revenue1=6510;[decimal]$o5Adj1=-130.2;[decimal]$o5SBC1=358.05;[decimal]$o5DA1=292.95
[decimal]$o5EBIT1=$o5Adj1-$o5SBC1-$o5DA1;[decimal]$o5Int1=$R_OpeningDebt*[decimal]0.0324
[decimal]$o5NI1=$o5EBIT1-$o5Int1;[decimal]$o5Capex1=195.3
[decimal]$o5NWC1=-325.5;[decimal]$o5WC1=$o5NWC1-$R_OpeningNWC;[decimal]$o5Other1=65.1
[decimal]$o5NetInv1=$o5Capex1-$o5DA1+$o5WC1+$o5Other1;[decimal]$o5Borrow1=$R_L*$o5NetInv1
[decimal]$o5OCF1=$o5NI1+$o5DA1-$o5Capex1-$o5WC1-$o5Other1+$o5Borrow1
[decimal]$stub=125/[decimal]366
[decimal]$o5ManualOCF2=-900*$stub
[decimal]$o5BridgeOCF2=($o5NI1+$o5DA1-$o5Capex1-$o5WC1-$o5Other1)*$stub
[decimal]$df1=R-DF $R_Hurdle 1;[decimal]$df2=R-DF $R_Hurdle 2
[decimal]$o5OldUnfloored=($o5OCF1/$df1+$o5ManualOCF2/$df2+$R_ExcessAssets)/$R_Shares
[decimal]$o5BridgeUnfloored=($o5OCF1/$df1+$o5BridgeOCF2/$df2+$R_ExcessAssets)/$R_Shares
[decimal]$correctStub=126/[decimal]366 # 2027-11-10 through 2028-03-15 is 126 elapsed days
[decimal]$o5CorrectBridgeOCF2=($o5NI1+$o5DA1-$o5Capex1-$o5WC1-$o5Other1)*$correctStub
[decimal]$eventYears=1+$correctStub
[decimal]$eventDF=[decimal][math]::Pow([double](1+$R_Hurdle),[double]$eventYears)
[decimal]$o5CorrectUnfloored=($o5OCF1/$df1+$o5CorrectBridgeOCF2/$eventDF+$R_ExcessAssets)/$R_Shares
[decimal]$o5Value=0

[decimal]$pSum=0;[decimal]$oldWeighted=0;[decimal]$correctWeighted=0
[decimal]$oldNBW=0;[decimal]$correctNBW=0;[decimal]$oldPFW=0;[decimal]$correctPFW=0;[decimal]$noMoatW=0
[decimal]$rateMinusW=0;[decimal]$ratePlusW=0
foreach($a in $audit){$pSum+=$a.Probability;$oldWeighted+=$a.Probability*$a.Original.Value;$correctWeighted+=$a.Probability*$a.Corrected.Value;$oldNBW+=$a.Probability*$a.OldNoBorrow;$correctNBW+=$a.Probability*$a.CorrectNoBorrow;$oldPFW+=$a.Probability*$a.OldPreFade;$correctPFW+=$a.Probability*$a.CorrectPreFade;$noMoatW+=$a.Probability*$a.NoMoatBound;$rateMinusW+=$a.Probability*$a.RateMinus;$ratePlusW+=$a.Probability*$a.RatePlus}
$pSum+=[decimal]0.03

Write-Output ('KNOWN TEST 1.25 + 2.75 = {0:N2}' -f ([decimal]1.25+[decimal]2.75))
Write-Output ('RATE Treasury={0:N4}; ERP={1:N4}; r={2:N4}; L={3:N9}; probability={4:N9}' -f $R_Treasury,$R_ERP,$R_Hurdle,$R_L,$pSum)
Write-Output 'TTM'
foreach($x in $ttmInputs){Write-Output ('{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}' -f $x.Line,$x.FY,$x.CY,$x.PY,($x.FY+$x.CY-$x.PY))}
[decimal]$ttmNI=-378.834;[decimal]$ttmDA=303.385;[decimal]$ttmCapex=210.569
[decimal]$ttmWC=-169.226;[decimal]$ttmOther=5.681;[decimal]$ttmBorrow=381.419
[decimal]$ttmOCF=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$ttmOther+$ttmBorrow
Write-Output ('TTM_OWNER_CASH|NI={0:N3}|DA={1:N3}|Capex={2:N3}|WC={3:N3}|Other={4:N3}|Borrow={5:N3}|OCF={6:N3}' -f $ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmOther,$ttmBorrow,$ttmOCF)
Write-Output 'OUTCOME|OLD_MAIN|CORRECT_MAIN|NOL_EFFECT|OLD_NB|CORRECT_NB|NB_FORMULA_EFFECT|OLD_PF|CORRECT_PF|PF_FORMULA_EFFECT|NO_MOAT_BOUND|MOAT_EFFECT|R_MINUS|R_PLUS'
foreach($a in $audit){Write-Output ('{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N6}|{9:N6}|{10:N6}|{11:N6}|{12:N6}|{13:N6}' -f $a.Id,$a.Original.Value,$a.Corrected.Value,($a.Corrected.Value-$a.Original.Value),$a.OldNoBorrow,$a.CorrectNoBorrow,($a.CorrectNoBorrow-$a.OldNoBorrow),$a.OldPreFade,$a.CorrectPreFade,($a.CorrectPreFade-$a.OldPreFade),$a.NoMoatBound,($a.NoMoatBound-$a.Corrected.Value),$a.RateMinus,$a.RatePlus)}
Write-Output ('O5|manualOCF2={0:N6}|bridgeOCF2={1:N6}|correctBridgeOCF2={2:N6}|oldUnfloored={3:N6}|bridgeUnfloored={4:N6}|eventYears={5:N9}|eventDF={6:N9}|correctUnfloored={7:N6}|floor={8:N2}' -f $o5ManualOCF2,$o5BridgeOCF2,$o5CorrectBridgeOCF2,$o5OldUnfloored,$o5BridgeUnfloored,$eventYears,$eventDF,$o5CorrectUnfloored,$o5Value)
Write-Output ('WEIGHTED|oldMain={0:N6}|correctMain={1:N6}|NOL_effect={2:N6}|oldNB={3:N6}|correctNB={4:N6}|NB_effect={5:N6}|oldPF={6:N6}|correctPF={7:N6}|PF_effect={8:N6}|noMoat={9:N6}|moatEffect={10:N6}' -f $oldWeighted,$correctWeighted,($correctWeighted-$oldWeighted),$oldNBW,$correctNBW,($correctNBW-$oldNBW),$oldPFW,$correctPFW,($correctPFW-$oldPFW),$noMoatW,($noMoatW-$correctWeighted))
Write-Output ('RATE_SENSITIVITY|minus={0:N6}|plus={1:N6}' -f $rateMinusW,$ratePlusW)

# Detailed checks required by the stage.
foreach($a in $audit){
    $x=$a.Corrected
    [decimal]$pvSum=0;[decimal]$capitalAssets=$R_OpeningCapitalAssets
    [decimal]$priorIC=2460.899;[decimal]$maxRollError=0
    foreach($row in $x.Rows){
        $pvSum+=$row.OCF/$row.DF
        $capitalAssets+=$row.Capex+$row.Other-$row.DA
        [decimal]$ic=600+1597.647+$capitalAssets+$row.NWC
        [decimal]$rollError=($ic-$priorIC)-$row.NetInvestment
        if($rollError-lt0){$rollError=-$rollError};if($rollError-gt$maxRollError){$maxRollError=$rollError}
        $priorIC=$ic
    }
    Write-Output ('CHECK {0}: PV-diff={1:N12}; terminal-identity={2:N12}; BS-roll-max-error={3:N12}; value={4:N6}' -f $a.Id,($pvSum-$x.PV),($x.Terminal.OCF-($x.Terminal.NI+$x.Terminal.DA-$x.Terminal.Capex-$x.Terminal.WC-$x.Terminal.Other+$x.Terminal.Borrow)),$maxRollError,$x.Value)
}
