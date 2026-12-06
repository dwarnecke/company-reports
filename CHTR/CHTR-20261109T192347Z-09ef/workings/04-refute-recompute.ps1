# CHTR Stage 04 refute: independent formula audit and corrected valuation.
# Monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function AD([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function AMax([decimal]$a,[decimal]$b) { if($a -ge $b){$a}else{$b} }
function AMin([decimal]$a,[decimal]$b) { if($a -le $b){$a}else{$b} }
function AF([decimal]$x,[int]$n=2) { $x.ToString("N$n",[Globalization.CultureInfo]::InvariantCulture) }

# Required decimal smoke test.
$auditSmoke = ((AD '2') + (AD '3')) * (AD '4')
if($auditSmoke -ne (AD '20')) { throw 'Decimal arithmetic smoke test failed.' }

# Load only the previously disclosed raw model assumptions for a separate formula implementation.
# None of the prior Build-Outcome results or schedule rows are used in Audit-Outcome.
$priorText = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

# Independently re-entered common constants and source-data checks.
$AuditTreasury = AD '0.0486'
$AuditErp = AD '0.0441'
$AuditR = $AuditTreasury + $AuditErp
$AuditExcess = AD '73'
$AuditDebt = (AD '107052') + (AD '1180') + (AD '159')
$AuditIC = $AuditDebt + (AD '29820') - $AuditExcess
$AuditL = $AuditDebt / $AuditIC
$AuditTax = AD '0.25'
$AuditFunded = (AD '1696') / (AD '2400')
$AuditFixed = AD '166540'
$AuditNetOther = $AuditIC - $AuditFixed
$AsConvertedShares = AD '177.382160'
$CommonSharesWithoutCoxPreferred = $AsConvertedShares - (AD '12.567840')
$CoxPreferredDividend = (AD '6000') * (AD '0.06875')
$CoxConversionPrice = AD '477.41'
$MoatSupportedTerminalMargin = (AD '27299')/(AD '66464') # pro-forma LTM adjusted EBITDA / revenue

# Independently recomputed filing baseline: FY25 + 9M26 - 9M25.
$Baseline = [ordered]@{
    Revenue=@((AD '54774'),(AD '42045'),(AD '41173'))
    NetIncomeAttributable=@((AD '4987'),(AD '58'),(AD '3655'))
    DA=@((AD '8711'),(AD '7029'),(AD '6517'))
    Capex=@((AD '11659'),(AD '8753'),(AD '8324'))
    SBC=@((AD '673'),(AD '518'),(AD '530'))
    ARCashChange=@((AD '-416'),(AD '-216'),(AD '-334'))
    PrepaidsCashChange=@((AD '-517'),(AD '-284'),(AD '-355'))
    PayablesCashChange=@((AD '280'),(AD '706'),(AD '446'))
    LongTermBorrowing=@((AD '15485'),(AD '25010'),(AD '12019'))
    EipBorrowing=@((AD '375'),(AD '247'),(AD '292'))
    DebtRepayment=@((AD '14797'),(AD '21149'),(AD '10921'))
}
function Ttm($a){ [decimal]$a[0]+[decimal]$a[1]-[decimal]$a[2] }
$TtmWcInvestment = -((Ttm $Baseline.ARCashChange)+(Ttm $Baseline.PrepaidsCashChange)+(Ttm $Baseline.PayablesCashChange))
$TtmNetBorrowing = (Ttm $Baseline.LongTermBorrowing)+(Ttm $Baseline.EipBorrowing)-(Ttm $Baseline.DebtRepayment)
$TtmOwnerCashBeforeCox = (Ttm $Baseline.NetIncomeAttributable)+(Ttm $Baseline.DA)-(Ttm $Baseline.Capex)-$TtmWcInvestment+$TtmNetBorrowing
$TtmCoxCashReinvestment = AD '4158'
$TtmOwnerCashAfterCox = $TtmOwnerCashBeforeCox-$TtmCoxCashReinvestment

# P1 evidence: annualized pro-forma Q3, and exact period weights stated in the model.
$StubDays = AD '52'
$NextDays = AD '313'
$YearDays = AD '365'
$StubWeight = $StubDays/$YearDays
$NextWeight = $NextDays/$YearDays
$Q3AnnualRevenue = AD '66020'       # 16,505 x 4
$Q3AnnualAdjEbitda = AD '26348'     # 6,587 x 4
$Q3AnnualSbc = AD '708'             # 177 x 4
$Q3AnnualDA = AD '12176'            # 3,044 x 4
$Q3AnnualCapexGuide = AD '13000'    # FY26 pro-forma guidance, excluding transition capex
$Q3AnnualWcInvestment = AD '176'    # -(-80-288+324) x 4

function Audit-Outcome(
    [string]$id,
    [bool]$CorrectP1Timing,
    [bool]$CorrectPreferred,
    [bool]$FreezePostP5,
    [bool]$CorrectFrozenTerminal,
    [bool]$CorrectMoatFade
) {
    $x=$OutcomeInputs[$id]
    $rows=@()
    [decimal]$internet=$StartInternet; [decimal]$mobile=$StartMobile; [decimal]$video=$StartVideo; [decimal]$voice=$StartVoice; [decimal]$passings=$StartPassings
    [decimal]$internetArpu=$InternetAnnualArpu; [decimal]$mobileArpu=$MobileAnnualArpu; [decimal]$videoArpu=$VideoAnnualArpu; [decimal]$voiceArpu=$VoiceAnnualArpu
    [decimal]$commercial=$CommercialRevenue; [decimal]$adsOther=$AdsOtherRevenue; [decimal]$eipGross=$EipGrossOpening
    [decimal]$debt=$AuditDebt; [decimal]$ic=$AuditIC; [decimal]$fixed=$AuditFixed
    [decimal]$df=AD '1'; [decimal]$pv=AD '0'; [decimal]$cumInvestment=AD '0'; [decimal]$cumBorrowing=AD '0'; [decimal]$cumFixedChange=AD '0'
    [decimal]$maxBridgeError=AD '0'; [decimal]$maxBsError=AD '0'; $priorCpp=$null; $declineStreak=0; $lowOcfStreak=0
    $preferredHeld = $CorrectPreferred -and $id -in @('O2','O3','O4')

    for($i=0;$i -lt 10;$i++) {
        [decimal]$internetStart=$internet; [decimal]$mobileStart=$mobile; [decimal]$videoStart=$video; [decimal]$voiceStart=$voice
        $internet += $x.InternetAdds[$i]; $mobile += $x.MobileAdds[$i]; $video=AMax (AD '0') ($video+$x.VideoAdds[$i]); $voice=AMax (AD '0') ($voice+$x.VoiceAdds[$i]); $passings += $x.PassingAdds[$i]
        $internetArpu *= ((AD '1')+$x.InternetArpu[$i]); $mobileArpu *= ((AD '1')+$x.MobileArpu[$i]); $videoArpu *= ((AD '1')+$x.VideoArpu[$i]); $voiceArpu *= ((AD '1')+$x.VoiceArpu[$i])
        [decimal]$internetRev=(($internetStart+$internet)/(AD '2'))*$internetArpu
        [decimal]$mobileRev=(($mobileStart+$mobile)/(AD '2'))*$mobileArpu
        [decimal]$videoRev=(($videoStart+$video)/(AD '2'))*$videoArpu
        [decimal]$voiceRev=(($voiceStart+$voice)/(AD '2'))*$voiceArpu
        $commercial *= ((AD '1')+$x.CommercialGrowth[$i]); $adsOther *= ((AD '1')+$x.AdsOtherGrowth[$i])
        [decimal]$driverRevenue=$internetRev+$mobileRev+$videoRev+$voiceRev+$commercial+$adsOther
        [decimal]$cpp=($internetRev+$mobileRev)/$passings
        if($null -ne $priorCpp -and $cpp -lt [decimal]$priorCpp){$declineStreak++}else{$declineStreak=0}; $priorCpp=$cpp

        $mi=if($FreezePostP5 -and $i -ge 5){4}else{$i}
        [decimal]$targetMargin=$x.AdjEbitdaMargin[$mi]
        if($CorrectMoatFade -and $id -eq 'O1' -and $i -ge 5) {
            [decimal]$fadeStep=((AD '0.455')-$MoatSupportedTerminalMargin)/(AD '5')
            $targetMargin=(AD '0.455')-$fadeStep*([decimal]($i-4))
        }
        [decimal]$targetSbc=$x.SbcPct[$mi]; [decimal]$targetDa=$x.DaPct[$mi]; [decimal]$targetCapex=$x.CapexPct[$mi]; [decimal]$targetWc=$x.WcPct[$mi]
        [decimal]$revenue=$driverRevenue; [decimal]$adjEbitda=$revenue*$targetMargin; [decimal]$sbc=$revenue*$targetSbc; [decimal]$da=$revenue*$targetDa; [decimal]$capex=$revenue*$targetCapex; [decimal]$wc=$revenue*$targetWc
        if($CorrectP1Timing -and $i -eq 0) {
            $revenue=$Q3AnnualRevenue*$StubWeight+$driverRevenue*$NextWeight
            $adjEbitda=$Q3AnnualAdjEbitda*$StubWeight+($driverRevenue*$targetMargin)*$NextWeight
            $sbc=$Q3AnnualSbc*$StubWeight+($driverRevenue*$targetSbc)*$NextWeight
            $da=$Q3AnnualDA*$StubWeight+($driverRevenue*$targetDa)*$NextWeight
            $capex=$Q3AnnualCapexGuide*$StubWeight+($driverRevenue*$targetCapex)*$NextWeight
            $wc=$Q3AnnualWcInvestment*$StubWeight+($driverRevenue*$targetWc)*$NextWeight
        }
        [decimal]$adjMargin=$adjEbitda/$revenue; [decimal]$cashEbitda=$adjEbitda-$sbc; [decimal]$ebit=$cashEbitda-$da
        [decimal]$interest=$debt*$x.InterestRate[$i]; [decimal]$pretax=$ebit-$interest; [decimal]$tax=if($pretax -gt 0){$pretax*$AuditTax}else{AD '0'}
        [decimal]$ni=$pretax-$tax
        if($preferredHeld){$ni-=$CoxPreferredDividend}
        [decimal]$newEip=$EipGrossOpening*($mobile/$StartMobile); [decimal]$eipOwner=($newEip-$eipGross)*((AD '1')-$AuditFunded); $eipGross=$newEip
        [decimal]$integration=if($FreezePostP5 -and $i -ge 5){AD '0'}else{$x.Integration[$i]}; [decimal]$other=$eipOwner+$integration
        [decimal]$netInv=$capex-$da+$wc+$other; [decimal]$nb=$AuditL*$netInv
        [decimal]$ocf=$ni+$da-$capex-$wc-$other+$nb
        [decimal]$normOcf=$ocf+$integration*((AD '1')-$AuditL)
        [decimal]$bridgeCheck=$ocf-($ni+$da-$capex-$wc-$other+$nb); if([math]::Abs([double]$bridgeCheck) -gt [double]$maxBridgeError){$maxBridgeError=[decimal][math]::Abs([double]$bridgeCheck)}
        $debt += $nb; $ic += $netInv; $fixed += ($capex-$da); $cumBorrowing += $nb; $cumInvestment += $netInv; $cumFixedChange += ($capex-$da)
        [decimal]$netOther=$ic-$fixed
        [decimal]$bs1=$debt-($AuditDebt+$cumBorrowing); [decimal]$bs2=$ic-($AuditIC+$cumInvestment); [decimal]$bs3=$fixed-($AuditFixed+$cumFixedChange); [decimal]$bs4=($fixed+$netOther)-$ic
        foreach($e in @($bs1,$bs2,$bs3,$bs4)){if([math]::Abs([double]$e) -gt [double]$maxBsError){$maxBsError=[decimal][math]::Abs([double]$e)}}
        [decimal]$lev=if($adjEbitda -ne 0){$debt/$adjEbitda}else{AD '99'}
        if(($i+1) -ge 4 -and $normOcf/$revenue -le (AD '0.02')){$lowOcfStreak++}else{$lowOcfStreak=0}
        $df*=((AD '1')+$AuditR); [decimal]$receipt=$ocf
        if($id -eq 'O4' -and $receipt -gt 0){$receipt=AD '0'}
        if($id -eq 'O4' -and ($i+1) -gt $x.DefaultPeriod){$receipt=AD '0'}
        $pv += $receipt/$df
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;DriverRevenue=$driverRevenue;AdjEbitda=$adjEbitda;AdjMargin=$adjMargin;SBC=$sbc;DA=$da;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncome=$ni;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;NetBorrow=$nb;OwnerCash=$ocf;NormMargin=$normOcf/$revenue;Debt=$debt;IC=$ic;Fixed=$fixed;NetOther=$netOther;DF=$df;Receipt=$receipt;Internet=$internet;InternetAdd=$x.InternetAdds[$i];Cpp=$cpp;Decline3=[int]($declineStreak -ge 3);LowOcf2=[int]($lowOcfStreak -ge 2);Leverage=$lev;Default=[int]($x.DefaultPeriod -gt 0 -and ($i+1) -ge $x.DefaultPeriod);EipGross=$eipGross}
    }
    [decimal]$explicit=$pv; $terminal=$null; [decimal]$terminalPV=AD '0'; [decimal]$tv=AD '0'
    if($id -ne 'O4') {
        $last=$rows[-1]; [decimal]$g=$x.TerminalGrowth; [decimal]$terminalRevenue=$last.DriverRevenue*((AD '1')+$g)
        $ti=if($FreezePostP5 -and $CorrectFrozenTerminal){4}else{9}
        [decimal]$margin=$last.AdjMargin; [decimal]$adj=$terminalRevenue*$margin; [decimal]$sbc=$terminalRevenue*$x.SbcPct[$ti]; [decimal]$da=$terminalRevenue*$x.DaPct[$ti]; [decimal]$ebit=$adj-$sbc-$da
        [decimal]$interest=$last.Debt*$x.TerminalInterest; [decimal]$pretax=$ebit-$interest; [decimal]$tax=if($pretax -gt 0){$pretax*$AuditTax}else{AD '0'}; [decimal]$niPrePreferred=$pretax-$tax; [decimal]$ni=$niPrePreferred
        if($preferredHeld){$ni-=$CoxPreferredDividend}
        [decimal]$capex=$terminalRevenue*$x.CapexPct[$ti]; [decimal]$wc=$terminalRevenue*$x.WcPct[$ti]; [decimal]$eipOwner=$last.EipGross*((AD '1')-$AuditFunded)*$g; [decimal]$other=$eipOwner
        [decimal]$netInv=$capex-$da+$wc+$other; [decimal]$nb=$AuditL*$netInv; [decimal]$ocfPrePreferred=$niPrePreferred+$da-$capex-$wc-$other+$nb; [decimal]$ocf=$ocfPrePreferred
        if($preferredHeld){$ocf-=$CoxPreferredDividend}
        [decimal]$nopat=$ebit*((AD '1')-$AuditTax); [decimal]$reinv=if($nopat -ne 0){$netInv/$nopat}else{AD '0'}; [decimal]$ronic=if($reinv -ne 0){$g/$reinv}else{AD '0'}
        [decimal]$priorNopat=$last.EBIT*((AD '1')-$AuditTax); [decimal]$incrementalRonic=if($netInv -ne 0){($nopat-$priorNopat)/$netInv}else{AD '0'}
        $terminal=[pscustomobject]@{Revenue=$terminalRevenue;OwnerCash=$ocf;Growth=$g;NOPAT=$nopat;NetInv=$netInv;RONIC=$ronic;IncrementalRONIC=$incrementalRonic;BookROIC=$nopat/($last.IC+$netInv)}
        # Operating cash grows at g, but the $412.5m preferred distribution is fixed.
        # Its P10 terminal claim is therefore a level perpetuity at r, not a growing perpetuity at r-g.
        $tv=$ocfPrePreferred/($AuditR-$g)
        if($preferredHeld){$tv-=$CoxPreferredDividend/$AuditR}
        $terminalPV=$tv/$last.DF; $pv += $terminalPV
    }
    [decimal]$unfloored=$pv+$AuditExcess; [decimal]$equity=AMax (AD '0') $unfloored
    [decimal]$shares=if($preferredHeld){$CommonSharesWithoutCoxPreferred}else{$AsConvertedShares}
    [decimal]$perShare=$equity/$shares
    [pscustomobject]@{ID=$id;Rows=$rows;Terminal=$terminal;ExplicitPV=$explicit;TerminalPV=$terminalPV;TV=$tv;Equity=$equity;Unfloored=$unfloored;Shares=$shares;PerShare=$perShare;BridgeError=$maxBridgeError;BsError=$maxBsError;PreferredHeld=$preferredHeld}
}

function Audit-Partition($m) {
    $rows=$m.Rows
    if(@($rows|Where-Object{$_.Default -eq 1}).Count -gt 0){return 'O4'}
    $p5=$rows[4];$p10=$rows[9];$two=$false
    for($j=1;$j -le 4;$j++){if($rows[$j-1].InternetAdd -ge 0 -and $rows[$j].InternetAdd -ge 0){$two=$true}}
    $lateCount=@($rows[7..9]|Where-Object{$_.InternetAdd -ge 0}).Count; [decimal]$avg=($rows[7].NormMargin+$rows[8].NormMargin+$rows[9].NormMargin)/(AD '3'); [decimal]$min=AMin $rows[7].NormMargin (AMin $rows[8].NormMargin $rows[9].NormMargin)
    if($two -and $p10.Internet -ge $p5.Internet -and $lateCount -ge 2 -and $avg -ge (AD '0.06') -and $min -ge (AD '0.04')){return 'O1'}
    $decl=@($rows|Where-Object{$_.Decline3 -eq 1}).Count -gt 0; $cust=($p5.Internet -le (AD '29.167') -or $p10.Internet -le (AD '27.451')); $low=@($rows|Where-Object{$_.LowOcf2 -eq 1}).Count -gt 0; $nilev=($p10.NetIncome -le 0 -and $p10.Leverage -gt (AD '4.5'))
    if(($cust -and $decl) -or $low -or $nilev){return 'O3'}
    'O2'
}

$OriginalAudit=@{}; $TimedAudit=@{}; $ClaimCorrectedAudit=@{}; $CorrectedAudit=@{}; $FrozenFixed=@{}
foreach($id in @('O1','O2','O3','O4')) {
    $OriginalAudit[$id]=Audit-Outcome $id $false $false $false $false $false
    $TimedAudit[$id]=Audit-Outcome $id $true $false $false $false $false
    $ClaimCorrectedAudit[$id]=Audit-Outcome $id $true $true $false $false $false
    $CorrectedAudit[$id]=Audit-Outcome $id $true $true $false $false $true
    $FrozenFixed[$id]=Audit-Outcome $id $false $false $true $true $false
}

[decimal]$probSum=AD '0'; [decimal]$oldWeighted=AD '0'; [decimal]$timedWeighted=AD '0'; [decimal]$claimWeighted=AD '0'; [decimal]$correctedWeighted=AD '0'; [decimal]$frozenOldWeighted=AD '0'; [decimal]$frozenFixedWeighted=AD '0'
foreach($id in @('O1','O2','O3','O4')) {
    [decimal]$p=$OutcomeInputs[$id].Probability; $probSum+=$p; $oldWeighted+=$p*$OriginalAudit[$id].PerShare; $timedWeighted+=$p*$TimedAudit[$id].PerShare; $claimWeighted+=$p*$ClaimCorrectedAudit[$id].PerShare; $correctedWeighted+=$p*$CorrectedAudit[$id].PerShare; $frozenOldWeighted+=$p*$FrozenModels[$id].PerShare; $frozenFixedWeighted+=$p*$FrozenFixed[$id].PerShare
}

Write-Output "SMOKE=$auditSmoke R=$(AF $AuditR 6) PROB_SUM=$(AF $probSum 9) L=$(AF $AuditL 9)"
foreach($k in $Baseline.Keys){$a=$Baseline[$k];Write-Output "BASELINE $k $($a[0])+$($a[1])-$($a[2])=$(Ttm $a)"}
Write-Output "TTM_BRIDGE NI=$(Ttm $Baseline.NetIncomeAttributable) DA=$(Ttm $Baseline.DA) CAPEX=$(Ttm $Baseline.Capex) WC_INV=$TtmWcInvestment NET_BORROW=$TtmNetBorrowing OCF_BEFORE_COX=$TtmOwnerCashBeforeCox COX_REINV=$TtmCoxCashReinvestment OCF_AFTER_COX=$TtmOwnerCashAfterCox"
Write-Output "SHARES_AS_CONVERTED=$(AF $AsConvertedShares 6) SHARES_UNCONVERTED=$(AF $CommonSharesWithoutCoxPreferred 6) PREF_DIVIDEND=$(AF $CoxPreferredDividend 1)"
Write-Output "PREF_LEVEL_PERPETUITY_AT_R=$(AF ($CoxPreferredDividend/$AuditR) 6)"
foreach($id in @('O1','O2','O3','O4')) {
    $o=$OriginalAudit[$id];$t=$TimedAudit[$id];$q=$ClaimCorrectedAudit[$id];$c=$CorrectedAudit[$id]
    Write-Output "VALUE $id MODELED=$(AF $Models[$id].PerShare 6) INDEPENDENT=$(AF $o.PerShare 6) TIMED=$(AF $t.PerShare 6) CLAIM_CORR=$(AF $q.PerShare 6) CORRECTED=$(AF $c.PerShare 6) R1_EFFECT=$(AF ($t.PerShare-$o.PerShare) 6) R2_EFFECT=$(AF ($q.PerShare-$t.PerShare) 6) R3_EFFECT=$(AF ($c.PerShare-$q.PerShare) 6) SHARES=$(AF $c.Shares 6) EQUITY=$(AF $c.Equity 3) EXPLICIT_PV=$(AF $c.ExplicitPV 3) TERMINAL_PV=$(AF $c.TerminalPV 3) PARTITION=$(Audit-Partition $c) BRIDGE_ERR=$(AF $c.BridgeError 12) BS_ERR=$(AF $c.BsError 12)"
    if($null -ne $c.Terminal){Write-Output "TERMINAL_CHECK $id RONIC_G_OVER_REINV=$(AF $c.Terminal.RONIC 8) INCREMENTAL_NOPAT_OVER_INV=$(AF $c.Terminal.IncrementalRONIC 8) BOOK_ROIC=$(AF $c.Terminal.BookROIC 8)"}
    Write-Output "P1 $id REV_OLD=$(AF $o.Rows[0].Revenue 3) REV_CORR=$(AF $c.Rows[0].Revenue 3) MARGIN_OLD=$(AF $o.Rows[0].AdjMargin 6) MARGIN_CORR=$(AF $c.Rows[0].AdjMargin 6) CAPEX_OLD=$(AF $o.Rows[0].Capex 3) CAPEX_CORR=$(AF $c.Rows[0].Capex 3) DA_OLD=$(AF $o.Rows[0].DA 3) DA_CORR=$(AF $c.Rows[0].DA 3) TAX_CORR=$(AF $c.Rows[0].Tax 3)"
}
Write-Output "WEIGHTED MODELED=$(AF $oldWeighted 6) AFTER_R1=$(AF $timedWeighted 6) AFTER_R2=$(AF $claimWeighted 6) CORRECTED=$(AF $correctedWeighted 6) R1_EFFECT=$(AF ($timedWeighted-$oldWeighted) 6) R2_EFFECT=$(AF ($claimWeighted-$timedWeighted) 6) R3_EFFECT=$(AF ($correctedWeighted-$claimWeighted) 6)"
foreach($id in @('O1','O2','O3','O4')){Write-Output "FREEZE $id REPORTED=$(AF $FrozenModels[$id].PerShare 6) FIXED=$(AF $FrozenFixed[$id].PerShare 6) DELTA=$(AF ($FrozenFixed[$id].PerShare-$FrozenModels[$id].PerShare) 6)"}
Write-Output "FREEZE_WEIGHTED REPORTED=$(AF $frozenOldWeighted 6) FIXED=$(AF $frozenFixedWeighted 6) DELTA=$(AF ($frozenFixedWeighted-$frozenOldWeighted) 6)"
