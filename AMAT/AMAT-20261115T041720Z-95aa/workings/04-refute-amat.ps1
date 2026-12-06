$ErrorActionPreference = 'Stop'

# AMAT refute-stage independent recomputation.
# USD millions except per-share amounts. The script does not import or execute
# the model-stage script; its inputs are transcribed from the model report and
# original filings so the formulas are independently reimplemented.

function D([string]$Text) {
    $c = [System.Globalization.CultureInfo]::InvariantCulture
    return @($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $c) })
}
function F2([decimal]$x) { $x.ToString('0.00') }
function F4([decimal]$x) { $x.ToString('0.0000') }
function P2([decimal]$x) { ([decimal]100*$x).ToString('0.00') + '%' }

# Required decimal test.
$known = [decimal]10/[decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal test failed' }
Write-Output "Decimal test: 10 / 4 = $known"

# Independently rechecked constants and reported baseline.
$treasury = [decimal]'0.0515'
$erp = [decimal]'0.0441'
$r = $treasury + $erp
$shares = [decimal]798
$debt0 = [decimal]6532
$opCash = [decimal]3000
$nwc0 = ([decimal]8998+[decimal]6889+[decimal]1913)-([decimal]6696+[decimal]3585)
$ppe0 = [decimal]5854
$other0Reported = ([decimal]3875+[decimal]339+[decimal]3437)-([decimal]1080+[decimal]1401)
$cashInvestments = [decimal]7239+[decimal]2100+[decimal]4756
$originalExcess = $cashInvestments-$opCash
$originalIC = $opCash+$nwc0+$ppe0+$other0Reported
$originalL = $debt0/$originalIC

# Confirmed correction: the latest detailed note reports approximately $1.2bn
# of investment-tax-credit receivables expected to be refunded. It belongs in a
# separately valued asset, not operating invested capital. The amount is rounded
# in the filing, so valuation effects are estimates even though calculations are exact.
$refundableCredit = [decimal]1200
$correctedOther0 = $other0Reported-$refundableCredit
$correctedExcess = $originalExcess+$refundableCredit
$correctedIC = $originalIC-$refundableCredit
$correctedL = $debt0/$correctedIC

# Required TTM bridge, reconstructed directly from reported statements.
$ttm = @(
    [pscustomobject]@{Line='Revenue'; FY=[decimal]28368; CYTD=[decimal]34446; PYTD=[decimal]28368},
    [pscustomobject]@{Line='Net income'; FY=[decimal]6998; CYTD=[decimal]10088; PYTD=[decimal]6998},
    [pscustomobject]@{Line='D&A'; FY=[decimal]435; CYTD=[decimal]571; PYTD=[decimal]435},
    [pscustomobject]@{Line='Capex'; FY=[decimal]2260; CYTD=[decimal]2672; PYTD=[decimal]2260},
    [pscustomobject]@{Line='Working-capital investment'; FY=[decimal]200; CYTD=[decimal]1936; PYTD=[decimal]200}
)
Write-Output "`nTTM checks:"
foreach ($x in $ttm) {
    $v=$x.FY+$x.CYTD-$x.PYTD
    Write-Output ("{0}: {1}+{2}-{3}={4}" -f $x.Line,$x.FY,$x.CYTD,$x.PYTD,$v)
}
$ttmOwnerCash = [decimal]10088+[decimal]571-[decimal]2672-[decimal]1936-([decimal]258-[decimal]6)+[decimal]0
Write-Output "TTM owner cash: 10088+571-2672-1936-(258-6)+0=$ttmOwnerCash"

# FY2026 segment baseline and timing inputs.
$baseSemi=[decimal]26142; $baseAgs=[decimal]6901; $baseOther=[decimal]1403
$q1Semi=[decimal]8700; $q1Ags=[decimal]2000; $q1Other=[decimal]400
$remain=[decimal]78; $q1Days=[decimal]98; $nextStub=[decimal]14; $normalQuarter=[decimal]91
$rates=D '0.0420,0.0455,0.0470,0.0500,0.0520,0.0530,0.0535,0.0540,0.0545,0.0550'

$outcomes=@(
 [pscustomobject]@{ID='W1';Name='Co-innovation leadership';P=[decimal]'.28';G=[decimal]'.035';
  F27=D '.35,.25,0';F28=D '.12,.15,.05';
  GS=D '.12,.10,.09,.08,.07,.06,.05,.045,.040';GA=D '.15,.14,.13,.12,.10,.08,.07,.055,.045';GO=D '.05,.04,.04,.035,.035,.035,.030,.030,.030';
  OM=D '.365,.380,.390,.395,.400,.400,.395,.390,.385,.380';Tax=D '.130,.135,.140,.150,.160,.165,.170,.170,.170,.170';
  DA=D '.017,.020,.022,.024,.025,.025,.025,.025,.025,.025';Cap=D '.080,.080,.070,.060,.050,.045,.042,.040,.038,.037';
  WC=D '.015,.015,.014,.013,.012,.011,.010,.009,.008,.008';Other=D '.003,.003,.003,.003,.003,.003,.003,.003,.003,.003'},
 [pscustomobject]@{ID='W2';Name='Durable incumbency';P=[decimal]'.47';G=[decimal]'.030';
  F27=D '.26,.20,0';F28=D '.07,.09,.03';
  GS=D '.07,.05,-.02,.08,.05,.04,.038,.035,.032';GA=D '.09,.08,.06,.08,.07,.06,.05,.045,.038';GO=D '.03,.02,.02,.02,.02,.02,.02,.02,.02';
  OM=D '.340,.345,.340,.330,.340,.335,.330,.325,.320,.315';Tax=D '.130,.135,.140,.150,.160,.165,.170,.170,.170,.170';
  DA=D '.017,.019,.021,.022,.022,.022,.022,.022,.022,.022';Cap=D '.070,.065,.055,.045,.040,.038,.037,.036,.035,.035';
  WC=D '.015,.012,.008,-.002,.010,.008,.008,.007,.006,.006';Other=D '.003,.003,.003,.003,.003,.003,.003,.003,.003,.003'},
 [pscustomobject]@{ID='W3';Name='China localization';P=[decimal]'.16';G=[decimal]'.030';
  F27=D '.22,.18,0';F28=D '-.01,.05,.02';
  GS=D '-.01,-.04,-.03,-.01,.01,.02,.03,.03,.03';GA=D '.05,.02,0,.01,.02,.03,.04,.04,.035';GO=D '.02,.01,.01,.01,.01,.02,.02,.02,.02';
  OM=D '.310,.240,.235,.240,.250,.260,.270,.275,.275,.270';Tax=D '.135,.140,.145,.150,.160,.165,.170,.170,.170,.170';
  DA=D '.017,.019,.020,.021,.021,.021,.021,.021,.021,.021';Cap=D '.060,.050,.045,.040,.038,.036,.035,.034,.034,.034';
  WC=D '0,0,-.005,0,.003,.005,.006,.006,.005,.005';Other=D '.010,.010,.008,.005,.003,.003,.003,.003,.003,.003'},
 [pscustomobject]@{ID='W4';Name='Global displacement';P=[decimal]'.07';G=[decimal]'.025';
  F27=D '.26,.16,0';F28=D '-.06,.02,0';
  GS=D '-.06,-.08,-.05,-.02,0,.01,.02,.025,.03';GA=D '.02,-.03,-.03,-.01,0,.01,.02,.025,.03';GO=D '0,-.02,-.02,0,.01,.01,.02,.02,.02';
  OM=D '.330,.250,.220,.210,.210,.215,.220,.220,.225,.225';Tax=D '.135,.140,.145,.150,.160,.165,.170,.170,.170,.170';
  DA=D '.017,.019,.020,.020,.020,.020,.020,.020,.020,.020';Cap=D '.070,.060,.045,.035,.032,.032,.033,.034,.034,.034';
  WC=D '.010,-.020,-.010,-.005,0,.002,.003,.004,.004,.004';Other=D '.005,.010,.010,.008,.005,.004,.003,.003,.003,.003'},
 [pscustomobject]@{ID='W5';Name='Compliance exclusion';P=[decimal]'.02';G=[decimal]'.025';
  F27=D '.15,.12,-.05';F28=D '-.22,-.15,-.05';
  GS=D '-.22,-.05,.02,.05,.05,.04,.04,.035,.03';GA=D '-.15,-.03,.01,.04,.05,.05,.04,.035,.03';GO=D '-.05,-.02,0,.01,.02,.02,.02,.02,.02';
  OM=D '.240,.150,.120,.140,.160,.170,.175,.180,.180,.180';Tax=D '.150,.150,.150,.155,.160,.165,.170,.170,.170,.170';
  DA=D '.017,.019,.020,.020,.020,.020,.020,.020,.020,.020';Cap=D '.050,.040,.030,.028,.030,.032,.033,.034,.034,.034';
  WC=D '-.010,-.040,-.020,-.010,.005,.008,.006,.005,.004,.004';Other=D '.010,.020,.020,.015,.010,.008,.005,.004,.003,.003'}
)

function Recompute($o,[decimal]$L,[decimal]$excess,[decimal]$otherOpening) {
    [decimal]$fy27S=$baseSemi*(1+$o.F27[0]); [decimal]$fy27A=$baseAgs*(1+$o.F27[1]); [decimal]$fy27O=$baseOther*(1+$o.F27[2])
    [decimal]$fy28S=$fy27S*(1+$o.F28[0]); [decimal]$fy28A=$fy27A*(1+$o.F28[1]); [decimal]$fy28O=$fy27O*(1+$o.F28[2])
    [decimal]$s=$q1Semi*$remain/$q1Days+($fy27S-$q1Semi)+($fy28S/4)*$nextStub/$normalQuarter
    [decimal]$a=$q1Ags*$remain/$q1Days+($fy27A-$q1Ags)+($fy28A/4)*$nextStub/$normalQuarter
    [decimal]$z=$q1Other*$remain/$q1Days+($fy27O-$q1Other)+($fy28O/4)*$nextStub/$normalQuarter
    [decimal]$debt=$debt0; [decimal]$nwc=$nwc0; [decimal]$ppe=$ppe0; [decimal]$otherBal=$otherOpening
    [decimal]$dfDen=1; [decimal]$explicit=0; [decimal]$explicitZero=0; $rows=@()
    for($i=0;$i-lt 10;$i++) {
        if($i-gt 0){$j=$i-1;$s*=(1+$o.GS[$j]);$a*=(1+$o.GA[$j]);$z*=(1+$o.GO[$j])}
        [decimal]$rev=$s+$a+$z; [decimal]$ebit=$rev*$o.OM[$i]; [decimal]$interest=$debt*$rates[$i]
        [decimal]$pretax=$ebit-$interest; [decimal]$tax=if($pretax-gt 0){$pretax*$o.Tax[$i]}else{0}
        [decimal]$ni=$pretax-$tax; [decimal]$da=$rev*$o.DA[$i]; [decimal]$cap=$rev*$o.Cap[$i]
        [decimal]$wc=$rev*$o.WC[$i]; [decimal]$other=$rev*$o.Other[$i]
        [decimal]$netInv=$cap-$da+$wc+$other; [decimal]$borrow=$L*$netInv
        [decimal]$ocf=$ni+$da-$cap-$wc-$other+$borrow
        [decimal]$interestZero=$debt0*$rates[$i]; [decimal]$pretaxZero=$ebit-$interestZero
        [decimal]$taxZero=if($pretaxZero-gt 0){$pretaxZero*$o.Tax[$i]}else{0}; [decimal]$niZero=$pretaxZero-$taxZero
        [decimal]$ocfZero=$niZero+$da-$cap-$wc-$other
        $nwc+=$wc; $ppe+=($cap-$da); $otherBal+=$other; $debt+=$borrow
        [decimal]$ic=$opCash+$nwc+$ppe+$otherBal
        if ([math]::Abs([double]($debt-$L*$ic)) -gt 0.000001) { throw "$($o.ID) debt share failed in period $($i+1)" }
        if ([math]::Abs([double]($ic-($opCash+$nwc+$ppe+$otherBal))) -gt 0.000001) { throw "$($o.ID) balance failed" }
        if ([math]::Abs([double]($ocf-($ni+$da-$cap-$wc-$other+$borrow))) -gt 0.000001) { throw "$($o.ID) bridge failed" }
        $dfDen*=(1+$r); [decimal]$df=1/$dfDen; [decimal]$pv=$ocf*$df; $explicit+=$pv; $explicitZero+=$ocfZero*$df
        $rows += [pscustomobject]@{P=$i+1;Rev=$rev;EBIT=$ebit;NI=$ni;DA=$da;Cap=$cap;WC=$wc;Other=$other;NetInv=$netInv;Borrow=$borrow;OCF=$ocf;IC=$ic;Debt=$debt;DF=$df;PV=$pv}
    }
    $last=$rows[9]; [decimal]$tr=$last.Rev*(1+$o.G); [decimal]$te=$tr*$o.OM[9]
    [decimal]$ti=$last.Debt*$rates[9]; [decimal]$tp=$te-$ti; [decimal]$tt=if($tp-gt 0){$tp*$o.Tax[9]}else{0}; [decimal]$tni=$tp-$tt
    [decimal]$tda=$tr*$o.DA[9]; [decimal]$tcap=$tr*$o.Cap[9]; [decimal]$twc=$tr*$o.WC[9]; [decimal]$to=$tr*$o.Other[9]
    [decimal]$tnet=$tcap-$tda+$twc+$to; [decimal]$tb=$L*$tnet; [decimal]$tocf=$tni+$tda-$tcap-$twc-$to+$tb
    [decimal]$tv=$tocf/($r-$o.G); [decimal]$pvtv=$tv*$last.DF; [decimal]$value=$explicit+$pvtv+$excess; [decimal]$ps=$value/$shares
    [decimal]$tipZero=$te-$debt0*$rates[9]; [decimal]$ttZero=if($tipZero-gt 0){$tipZero*$o.Tax[9]}else{0}
    [decimal]$tniZero=$tipZero-$ttZero; [decimal]$tocfZero=$tniZero+$tda-$tcap-$twc-$to
    [decimal]$zeroPS=($explicitZero+($tocfZero/($r-$o.G))*$last.DF+$excess)/$shares
    [decimal]$tnopat=$te*(1-$o.Tax[9]); [decimal]$rr=$tnet/$tnopat; [decimal]$ronic=$o.G/$rr

    # Required pre-fade sensitivity: periods 6-10 and terminal hold period-5
    # consolidated growth and period-5 operating/reinvestment ratios.
    [decimal]$g5=$rows[4].Rev/$rows[3].Rev-1; [decimal]$fadePv=0
    0..4|ForEach-Object{$fadePv+=$rows[$_].PV}; [decimal]$fr=$rows[4].Rev; [decimal]$fd=$rows[4].Debt
    for($i=5;$i-lt 10;$i++){
        $fr*=(1+$g5);[decimal]$fe=$fr*$o.OM[4];[decimal]$fi=$fd*$rates[$i];[decimal]$fp=$fe-$fi;[decimal]$ft=if($fp-gt 0){$fp*$o.Tax[4]}else{0}
        [decimal]$fni=$fp-$ft;[decimal]$fda=$fr*$o.DA[4];[decimal]$fc=$fr*$o.Cap[4];[decimal]$fw=$fr*$o.WC[4];[decimal]$fo=$fr*$o.Other[4]
        [decimal]$fnet=$fc-$fda+$fw+$fo;[decimal]$fb=$L*$fnet;[decimal]$focf=$fni+$fda-$fc-$fw-$fo+$fb;$fd+=$fb;$fadePv+=$focf*$rows[$i].DF
    }
    $fr*=(1+$g5);[decimal]$fe=$fr*$o.OM[4];[decimal]$fi=$fd*$rates[9];[decimal]$fp=$fe-$fi;[decimal]$ft=if($fp-gt 0){$fp*$o.Tax[4]}else{0}
    [decimal]$fni=$fp-$ft;[decimal]$fda=$fr*$o.DA[4];[decimal]$fc=$fr*$o.Cap[4];[decimal]$fw=$fr*$o.WC[4];[decimal]$fo=$fr*$o.Other[4]
    [decimal]$fnet=$fc-$fda+$fw+$fo;[decimal]$fb=$L*$fnet;[decimal]$focf=$fni+$fda-$fc-$fw-$fo+$fb
    [decimal]$fadePs=($fadePv+($focf/($r-$g5))*$last.DF+$excess)/$shares
    return [pscustomobject]@{ID=$o.ID;Name=$o.Name;P=$o.P;Rows=$rows;Explicit=$explicit;TV=$tv;PVTV=$pvtv;Value=$value;PS=$ps;ZeroPS=$zeroPS;TerminalOCF=$tocf;TerminalNetInv=$tnet;RONIC=$ronic;FadePS=$fadePs;P1=$rows[0]}
}

$original=@();$corrected=@();foreach($o in $outcomes){$original+=Recompute $o $originalL $originalExcess $other0Reported;$corrected+=Recompute $o $correctedL $correctedExcess $correctedOther0}

[decimal]$prob=0;[decimal]$wo=0;[decimal]$wcorr=0;[decimal]$wzero=0
Write-Output "`nConstants and classification correction:"
Write-Output ("r={0}+{1}={2}; original IC={3}; original L={4}; original excess={5}" -f (P2 $treasury),(P2 $erp),(P2 $r),$originalIC,(P2 $originalL),$originalExcess)
Write-Output ("corrected IC={0}; corrected L={1}; corrected separately valued assets={2}" -f $correctedIC,(P2 $correctedL),$correctedExcess)
Write-Output ("corrected L exact={0}" -f $correctedL)
Write-Output "`nIndependent outcome recomputation:"
Write-Output 'ID|Original PS|Corrected PS|Effect|Corrected zero-borrow PS|Explicit PV corrected|PV terminal corrected|Terminal OCF corrected|Terminal RONIC|No-fade corrected'
for($i=0;$i-lt $outcomes.Count;$i++){
 $o=$original[$i];$c=$corrected[$i];$prob+=$c.P;$wo+=$c.P*$o.PS;$wcorr+=$c.P*$c.PS;$wzero+=$c.P*$c.ZeroPS
 Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $c.ID,(F2 $o.PS),(F2 $c.PS),(F2 ($c.PS-$o.PS)),(F2 $c.ZeroPS),(F2 $c.Explicit),(F2 $c.PVTV),(F2 $c.TerminalOCF),(P2 $c.RONIC),(F2 $c.FadePS))
}
if([math]::Abs([double]($prob-1))-gt 0.000000001){throw 'Probability total failed'}
Write-Output ("Probability={0}; weighted original={1}; weighted corrected={2}; weighted effect={3}; weighted corrected zero-borrow={4}" -f (F4 $prob),(F2 $wo),(F2 $wcorr),(F2 ($wcorr-$wo)),(F2 $wzero))

# Historical ROIC on the model's operating-cash definition, rather than the
# inconsistent research-stage definition that removed all cash.
$oldIC24=[decimal]19001+[decimal]6259-[decimal]12258
$oldIC25=[decimal]20415+[decimal]6555-[decimal]12900
$oldIC26=[decimal]26106+[decimal]6532-[decimal]14095
$newIC24=$oldIC24+$opCash;$newIC25=$oldIC25+$opCash;$newIC26=$oldIC26+$opCash
$nopat25=[decimal]8289*(1-[decimal]2273/[decimal]9271)
$nopat26=[decimal]11087*(1-[decimal]1449/[decimal]11537)
$oldR25=$nopat25/(($oldIC24+$oldIC25)/2);$oldR26=$nopat26/(($oldIC25+$oldIC26)/2)
$newR25=$nopat25/(($newIC24+$newIC25)/2);$newR26=$nopat26/(($newIC25+$newIC26)/2)
$creditAdjustedR26=$nopat26/(($newIC25+$correctedIC)/2)
Write-Output "`nROIC definition check:"
Write-Output ("FY2025 old={0}, consistent operating-cash definition={1}; FY2026 old={2}, consistent={3}" -f (P2 $oldR25),(P2 $newR25),(P2 $oldR26),(P2 $newR26))
Write-Output ("FY2026 including the refundable-credit reclassification at the ending balance={0}" -f (P2 $creditAdjustedR26))

# Period-1 tests against guidance and latest run rate.
$guideAnnual=[decimal]11100*4;$runRevenue=[decimal]10409*4;$guideMargin=([decimal]11100*[decimal]'.508'-[decimal]1700)/[decimal]11100
$runMargin=([decimal]3658-[decimal]4)/[decimal]10409;$runCap=[decimal]684*4;$runDA=[decimal]158*4
Write-Output "`nPeriod-1 deviations (corrected schedule values equal original operating selections apart from financing):"
foreach($c in $corrected){
 $p=$c.P1
 Write-Output ("{0}: revenue={1}, vs guide={2}, vs run={3}; margin={4}, vs guide={5}; capex={6}, vs run={7}; D&A={8}, vs run={9}; bridge OCF={10}" -f $c.ID,(F2 $p.Rev),(P2 ($p.Rev/$guideAnnual-1)),(P2 ($p.Rev/$runRevenue-1)),(P2 ($p.EBIT/$p.Rev)),(P2 (($p.EBIT/$p.Rev)/$guideMargin-1)),(F2 $p.Cap),(P2 ($p.Cap/$runCap-1)),(F2 $p.DA),(P2 ($p.DA/$runDA-1)),(F2 $p.OCF))
}

Write-Output "`nLatest execution time:"
Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'
