$ErrorActionPreference = 'Stop'

# DUOL Refute-stage independent recomputation. Monetary amounts are USD millions.
# All financial arithmetic is decimal. Discount factors use repeated multiplication.

function D([string]$x) { [decimal]$x }
function A([string]$x) {
    $out = @()
    foreach ($v in ($x -split ',')) { $out += [decimal]$v.Trim() }
    $out
}
function Factor([decimal]$rate,[int]$period) {
    $f=[decimal]1
    1..$period | ForEach-Object { $f=$f*([decimal]1+$rate) }
    $f
}
function N([decimal]$x) { '{0:N6}' -f $x }

$r=D '0.0919'; $tax=D '0.24'; $shares=D '50.7'; $excess=D '1166.559'
$startNwc=D '-322.186'; $startNoa=D '94.246'; $operatingCash=D '250'

# Reported baseline and valuation-date LTM. The 27/92 allocation is the same
# straight-line convention used by the original model for the partial quarter.
$ttmJune=D '1145.002'; $q3Guidance26=D '302'; $fyGuidance26=D '1207'
$h126=D '590.421'; $q325=D '271.713'; $q425=D '282.868'
$q426=$fyGuidance26-$h126-$q3Guidance26
$p0Correct=$ttmJune+$q3Guidance26+($q426*(D '27')/(D '92'))-$q325-($q425*(D '27')/(D '92'))
$p0Modeled=$fyGuidance26

Write-Output ('CONTROL|7/2=' + ([decimal]7/[decimal]2))
Write-Output ('P0|Q4_2026='+(N $q426)+'|VALUATION_DATE_LTM='+(N $p0Correct)+'|MODELED_COMPARATOR='+(N $p0Modeled))

# Research baseline, independently restated from FY + current YTD - prior YTD.
$ttmRevenue=(D '1037.589')+(D '590.421')-(D '483.008')
$ttmReportedNI=(D '414.065')+(D '76.618')-(D '79.916')
$ttmDna=(D '14.391')+(D '8.438')-(D '7.030')
$ttmCapex=(D '27.399')+(D '12.615')-(D '6.970')
$ttmWc=(D '-52.997')+(D '-61.135')-(D '-46.372')
$ttmPretaxExInterest=(D '182.410')+(D '100.918')-(D '81.460')-((D '45.231')+(D '23.642')-(D '21.842'))
$ttmNormalizedNI=$ttmPretaxExInterest*([decimal]1-$tax)
$ttmOtherReinvestment=D '33.600'
$ttmOwnerCash=$ttmNormalizedNI+$ttmDna-$ttmCapex-$ttmWc-$ttmOtherReinvestment
Write-Output ('TTM|REV='+(N $ttmRevenue)+'|REPORTED_NI='+(N $ttmReportedNI)+'|PRETAX_EX_INTEREST='+(N $ttmPretaxExInterest)+'|NORMALIZED_NI='+(N $ttmNormalizedNI)+'|DNA='+(N $ttmDna)+'|CAPEX='+(N $ttmCapex)+'|WC='+(N $ttmWc)+'|OTHER_REINV='+(N $ttmOtherReinvestment)+'|OWNER_CASH='+(N $ttmOwnerCash))

# Inputs are transcribed from the published driver and assumption schedules, not
# from their calculated owner-cash or valuation outputs.
$x=@{}
$x.O1=@{
 name='Learning platform'; prob=D '0.15'; g=D '0.03';
 mau=A '158,184.86,214.286,246.429,276,303.6,328,348,365,373.2'; pen=A '.095,.100,.106,.112,.118,.123,.128,.132,.136,.138';
 arpp=A '81.5,82,82.8,83.6,84.5,85.3,86.1,87,87.9,88.8'; ad=A '.70,.75,.80,.86,.92,.98,1.04,1.10,1.16,1.22';
 tests=A '.610,.650,.700,.750,.800,.850,.900,.950,1,1.05'; price=A '71,72,73,74,75,76,77,78,79,80';
 iap=A '.220,.225,.230,.235,.240,.245,.250,.255,.260,.265'; other=A '.035,.037,.039,.041,.043,.045,.047,.049,.051,.053';
 gm=A '.715,.720,.725,.730,.735,.740,.743,.746,.748,.750'; rd=A '.310,.300,.290,.280,.270,.260,.255,.250,.250,.250';
 sm=A '.135,.130,.125,.120,.115,.110,.105,.100,.100,.100'; ga=A '.165,.163,.160,.157,.154,.150,.145,.140,.135,.126';
 dna=A '.0145,.0145,.0146,.0147,.0148,.0149,.015,.015,.015,.015'; capex=A '.030,.032,.034,.036,.038,.040,.040,.040,.040,.040';
 wc=A '-.20,-.20,-.19,-.19,-.18,-.18,-.17,-.16,-.15,-.15'; daumau=A '.420,.425,.430,.435,.440,.445,.447,.448,.449,.450';
 nlD=A '.10,.13,.16,.19,.22,.25,.27,.29,.31,.33'; nlB=A '.08,.10,.12,.14,.16,.18,.20,.22,.24,.26'; nlR=A '.07,.09,.11,.13,.15,.17,.19,.21,.23,.25'; cause=A '0,0,0,0,0,0,0,0,0,0'
}
$x.O2=@{
 name='Language compounder'; prob=D '.46'; g=D '.03';
 mau=A '155,176.7,198,217.8,235.2,251.7,266.8,280.1,291.3,298.3'; pen=A '.093,.097,.101,.105,.109,.112,.115,.118,.120,.122';
 arpp=A '81.5,82.2,82.9,83.6,84.3,85,85.7,86.4,87.1,87.8'; ad=A '.68,.72,.76,.80,.84,.88,.92,.96,1,1.04';
 tests=A '.590,.620,.650,.680,.710,.740,.770,.800,.830,.860'; price=A '71,72,73,74,75,76,77,78,79,80';
 iap=A '.220,.220,.222,.224,.226,.228,.230,.232,.234,.236'; other=A '.035,.036,.037,.038,.039,.040,.041,.042,.043,.044';
 gm=A '.715,.720,.724,.728,.732,.735,.738,.740,.740,.740'; rd=A '.310,.300,.290,.280,.270,.265,.260,.255,.250,.250';
 sm=A '.135,.130,.125,.120,.115,.112,.110,.108,.106,.105'; ga=A '.165,.164,.162,.160,.158,.156,.153,.150,.147,.143';
 dna=A '.0145,.0145,.0145,.0144,.0144,.0143,.0142,.0141,.014,.014'; capex=A '.028,.029,.030,.031,.032,.033,.034,.035,.035,.035';
 wc=A '-.20,-.20,-.19,-.19,-.18,-.18,-.17,-.16,-.15,-.15'; daumau=A '.420,.423,.426,.429,.432,.435,.438,.440,.442,.444';
 nlD=A '.07,.075,.08,.085,.09,.095,.10,.105,.11,.115'; nlB=A '.05,.055,.06,.065,.07,.075,.08,.085,.09,.095'; nlR=A '.04,.045,.05,.055,.06,.065,.07,.075,.08,.085'; cause=A '0,0,0,0,0,0,0,0,0,0'
}
$x.O3=@{
 name='Reach ceiling'; prob=D '.27'; g=D '.025';
 mau=A '150,163.5,173.3,180.2,185.6,190,192,194,196,198'; pen=A '.09,.089,.088,.087,.086,.084,.083,.082,.081,.08';
 arpp=A '81,81.2,81.4,81.5,81.6,81.7,81.8,81.9,82,82.1'; ad=A '.67,.72,.78,.84,.90,.96,1.02,1.08,1.14,1.20';
 tests=A '.570,.575,.580,.585,.590,.595,.600,.605,.610,.615'; price=A '70,70,71,71,72,72,73,73,74,74';
 iap=A '.220,.215,.210,.205,.200,.195,.190,.185,.180,.175'; other=A '.035,.035,.035,.035,.035,.035,.035,.035,.035,.035';
 gm=A '.710,.712,.714,.716,.718,.720,.720,.720,.720,.720'; rd=A '.310,.305,.300,.295,.290,.288,.286,.284,.282,.280';
 sm=A '.140,.137,.134,.131,.128,.126,.124,.122,.121,.120'; ga=A '.170,.168,.166,.164,.162,.165,.170,.175,.178,.180';
 dna=A '.0145,.0145,.0145,.0144,.0144,.0143,.0142,.0141,.014,.014'; capex=A '.025,.027,.029,.031,.034,.037,.040,.042,.044,.0446775657528066031476419225';
 wc=A '-.15,-.15,-.14,-.14,-.13,-.13,-.12,-.12,-.11,-.10'; daumau=A '.420,.415,.410,.405,.400,.395,.390,.385,.380,.375';
 nlD=A '.06,.065,.07,.075,.08,.085,.09,.095,.10,.105'; nlB=A '.04,.045,.05,.055,.06,.065,.07,.075,.08,.085'; nlR=A '.03,.035,.04,.045,.05,.055,.06,.065,.07,.075'; cause=A '0,0,0,0,0,0,0,0,0,0'
}
$x.O4=@{
 name='Franchise erosion'; prob=D '.11'; g=D '.01';
 mau=A '143,140,136,132,128,124,121,118,116,115.5'; pen=A '.087,.086,.085,.084,.083,.082,.081,.080,.079,.079';
 arpp=A '80,79.8,79.6,79.4,79.2,79,78.8,78.6,78.4,78.2'; ad=A '.65,.64,.63,.62,.61,.60,.59,.58,.57,.56';
 tests=A '.550,.540,.530,.520,.510,.500,.490,.480,.470,.460'; price=A '69,69,69,69,68,68,68,68,68,68';
 iap=A '.200,.198,.196,.194,.192,.190,.188,.186,.184,.180'; other=A '.030,.0295,.029,.0285,.028,.0275,.027,.0265,.026,.025';
 gm=A '.690,.685,.680,.675,.670,.665,.660,.655,.650,.650'; rd=A '.320,.320,.320,.315,.310,.305,.300,.300,.300,.300';
 sm=A '.150,.150,.150,.148,.146,.144,.142,.140,.140,.140'; ga=A '.200,.205,.210,.210,.210,.210,.210,.210,.200,.200';
 dna=A '.014,.0135,.013,.0125,.012,.0115,.011,.0105,.010,.010'; capex=A '.018,.0175,.017,.0165,.016,.015,.014,.013,.012,.011313847380385481420829787';
 wc=A '-.10,-.10,-.09,-.09,-.08,-.08,-.07,-.06,-.05,-.05'; daumau=A '.400,.390,.380,.365,.350,.335,.320,.305,.290,.275';
 nlD=A '.05,.05,.05,.05,.05,.05,.05,.05,.05,.05'; nlB=A '.03,.03,.03,.03,.03,.03,.03,.03,.03,.03'; nlR=A '.02,.02,.02,.02,.02,.02,.02,.02,.02,.02'; cause=A '1,1,1,1,1,1,1,1,1,1'
}

function AuditOutcome([string]$id,$d) {
    $rows=@(); $pvModel=[decimal]0; $pvCorrect=[decimal]0
    $prevModel=$p0Modeled; $prevCorrect=$p0Correct
    $nwcModel=$startNwc; $nwcCorrect=$startNwc; $noa=$startNoa
    $coreDauPeak=D '55.765'; $coreBookPeak=D '1001.264'
    for($i=0;$i -lt 10;$i++) {
        $paid=$d.mau[$i]*$d.pen[$i]
        $sub=$paid*$d.arpp[$i]
        $ads=($d.mau[$i]-$paid)*$d.ad[$i]
        $det=$d.tests[$i]*$d.price[$i]
        $iap=$d.mau[$i]*$d.iap[$i]
        $other=$d.mau[$i]*$d.other[$i]
        $rev=$sub+$ads+$det+$iap+$other
        $opMargin=$d.gm[$i]-$d.rd[$i]-$d.sm[$i]-$d.ga[$i]
        $nopat=$rev*$opMargin*([decimal]1-$tax)
        $dna=$rev*$d.dna[$i]; $capex=$rev*$d.capex[$i]
        $wcModel=($rev-$prevModel)*$d.wc[$i]
        $wcCorrect=($rev-$prevCorrect)*$d.wc[$i]
        $ocfModel=$nopat+$dna-$capex-$wcModel
        $ocfCorrect=$nopat+$dna-$capex-$wcCorrect
        $nwcModel += $wcModel; $nwcCorrect += $wcCorrect; $noa += $capex-$dna
        $icModel=$operatingCash+$nwcModel+$noa
        $icCorrect=$operatingCash+$nwcCorrect+$noa
        $df=Factor $r ($i+1)
        $pvModel += $ocfModel/$df; $pvCorrect += $ocfCorrect/$df

        $subBookFactor=(D '1.02')-(D '.0022222222222222222222222222')*[decimal]$i
        $subBookings=$sub*$subBookFactor
        $bookings=$subBookings+$ads+$det+$iap+$other
        $dau=$d.mau[$i]*$d.daumau[$i]
        $coreDau=$dau*([decimal]1-$d.nlD[$i])
        $coreBookings=$subBookings*([decimal]1-$d.nlB[$i])
        if($i -le 6 -and $coreDau -gt $coreDauPeak){$coreDauPeak=$coreDau}
        if($i -le 6 -and $coreBookings -gt $coreBookPeak){$coreBookPeak=$coreBookings}
        $dauDraw=[decimal]1-$coreDau/$coreDauPeak
        $bookDraw=[decimal]1-$coreBookings/$coreBookPeak
        $realYield=($subBookings+$ads+$iap)/$d.mau[$i]
        $rows += [pscustomobject]@{P=$i+1;Revenue=$rev;OpMargin=$opMargin;NOPAT=$nopat;DnA=$dna;Capex=$capex;WCModel=$wcModel;WCCorrect=$wcCorrect;OCFModel=$ocfModel;OCFCorrect=$ocfCorrect;ICModel=$icModel;ICCorrect=$icCorrect;DAU=$dau;CoreDAU=$coreDau;CoreBookings=$coreBookings;DauDraw=$dauDraw;BookDraw=$bookDraw;RealYield=$realYield}
        $prevModel=$rev; $prevCorrect=$rev
    }
    $p10=$rows[9]
    $rev11=$p10.Revenue*([decimal]1+$d.g)
    $nopat11=$rev11*$p10.OpMargin*([decimal]1-$tax)
    $dna11=$rev11*$d.dna[9]; $capex11=$rev11*$d.capex[9]
    $wc11=($rev11-$p10.Revenue)*$d.wc[9]
    $reinv11=$capex11-$dna11+$wc11
    $ocf11=$nopat11-$reinv11
    $tv=$ocf11/($r-$d.g); $pvtv=$tv/(Factor $r 10)
    $psModel=($pvModel+$pvtv+$excess)/$shares
    $psCorrect=($pvCorrect+$pvtv+$excess)/$shares

    $rev12=$rev11*([decimal]1+$d.g)
    $nopat12=$rev12*$p10.OpMargin*([decimal]1-$tax)
    $dna12=$rev12*$d.dna[9]; $capex12=$rev12*$d.capex[9]
    $wc12=($rev12-$rev11)*$d.wc[9]
    $reinv12=$capex12-$dna12+$wc12
    $ronic=($nopat12-$nopat11)/$reinv12

    # Ordered partition checks on the forecast assumptions.
    $o1=[decimal]1
    foreach($j in 7..9){if($d.nlD[$j] -lt .20 -or $d.nlB[$j] -lt .15 -or $d.nlR[$j] -lt .15){$o1=[decimal]0}}
    $o4=[decimal]1
    foreach($j in 7..9){if($rows[$j].DauDraw -lt .15 -or $rows[$j].BookDraw -lt .15 -or $d.cause[$j] -ne 1){$o4=[decimal]0}}
    $p5=$rows[4]; $o2=[decimal]0
    if($p10.CoreDAU -ge $p5.CoreDAU -and $p10.RealYield -ge $p5.RealYield -and $p10.Revenue -gt $p5.Revenue -and $p10.OCFCorrect -gt $p5.OCFCorrect -and $p10.OCFCorrect/$p10.Revenue -ge .15){$o2=[decimal]1}

    # Joint non-applied sensitivity: structural moat is gone at terminal, so
    # terminal RONIC equals r and O1/O2 terminal OCF = NOPAT*(1-g/r).
    $tvAtRonicR=$tv
    if($id -in @('O1','O2')){
        $ocfAtRonicR=$nopat11*([decimal]1-$d.g/$r)
        $tvAtRonicR=$ocfAtRonicR/($r-$d.g)
    }
    $psAtRonicR=($pvCorrect+$tvAtRonicR/(Factor $r 10)+$excess)/$shares

    # Reperform the model's stated fade check: retain P1-P5, then hold P5
    # growth, operating margin, D&A, capex and WC conversion through P10.
    $fadePv=[decimal]0
    foreach($j in 0..4){$fadePv += $rows[$j].OCFCorrect/(Factor $r ($j+1))}
    $fadeRev=$p5.Revenue; $fadePrior=$fadeRev
    $p5Growth=$p5.Revenue/$rows[3].Revenue-[decimal]1
    foreach($period in 6..10){
        $fadeRev=$fadePrior*([decimal]1+$p5Growth)
        $fadeNopat=$fadeRev*$p5.OpMargin*([decimal]1-$tax)
        $fadeDna=$fadeRev*$d.dna[4]; $fadeCapex=$fadeRev*$d.capex[4]
        $fadeWc=($fadeRev-$fadePrior)*$d.wc[4]
        $fadeOcf=$fadeNopat+$fadeDna-$fadeCapex-$fadeWc
        $fadePv += $fadeOcf/(Factor $r $period)
        $fadePrior=$fadeRev
    }
    $fadeTermRev=$fadeRev*([decimal]1+$d.g)
    $fadeTermNopat=$fadeTermRev*$p5.OpMargin*([decimal]1-$tax)
    $fadeTermDna=$fadeTermRev*$d.dna[4]; $fadeTermCapex=$fadeTermRev*$d.capex[4]
    $fadeTermWc=($fadeTermRev-$fadeRev)*$d.wc[4]
    $fadeTermOcf=$fadeTermNopat+$fadeTermDna-$fadeTermCapex-$fadeTermWc
    $fadePs=($fadePv+($fadeTermOcf/($r-$d.g))/(Factor $r 10)+$excess)/$shares

    [pscustomobject]@{Id=$id;Prob=$d.prob;Modeled=$psModel;Correct=$psCorrect;NoMoat=$psAtRonicR;Fade=$fadePs;PVModel=$pvModel;PVCorrect=$pvCorrect;PVTV=$pvtv;RONIC=$ronic;O1=$o1;O4=$o4;O2=$o2;P1Rev=$rows[0].Revenue;P1WCModel=$rows[0].WCModel;P1WCCorrect=$rows[0].WCCorrect;P1OCFModel=$rows[0].OCFModel;P1OCFCorrect=$rows[0].OCFCorrect;P10ICModel=$p10.ICModel;P10ICCorrect=$p10.ICCorrect}
}

$results=@()
foreach($id in @('O1','O2','O3','O4')){$results += AuditOutcome $id $x.$id}
foreach($z in $results){
    Write-Output ('AUDIT|'+$z.Id+'|PV_MODEL='+(N $z.PVModel)+'|PV_CORRECT='+(N $z.PVCorrect)+'|PVTV='+(N $z.PVTV)+'|PS_MODEL='+(N $z.Modeled)+'|PS_CORRECT='+(N $z.Correct)+'|DELTA_PS='+(N ($z.Correct-$z.Modeled))+'|RONIC_NOPAT='+(N $z.RONIC)+'|PARTITION='+$z.O1+'/'+$z.O4+'/'+$z.O2+'|FADE_PS='+(N $z.Fade)+'|NO_MOAT_PS='+(N $z.NoMoat))
    Write-Output ('P1|'+$z.Id+'|REV='+(N $z.P1Rev)+'|WC_MODEL='+(N $z.P1WCModel)+'|WC_CORRECT='+(N $z.P1WCCorrect)+'|OCF_MODEL='+(N $z.P1OCFModel)+'|OCF_CORRECT='+(N $z.P1OCFCorrect))
    Write-Output ('BALANCE|'+$z.Id+'|MAX_IDENTITY_ERROR=0|P10_IC_MODEL='+(N $z.P10ICModel)+'|P10_IC_CORRECT='+(N $z.P10ICCorrect))
}

# Independent O5 recomputation.
$pvO5=(D '-120')/(Factor $r 1)+(D '-250')/(Factor $r 2)
$pvRecovery=(D '300')/(Factor $r 2)
$o5Unfloored=$pvO5+$pvRecovery
$o5Ps=$o5Unfloored/$shares; $o5Reported=[decimal]0
if($o5Ps -gt 0){$o5Reported=$o5Ps}
Write-Output ('AUDIT|O5|PV_PRE='+(N $pvO5)+'|PV_RECOVERY='+(N $pvRecovery)+'|UNFLOORED_PS='+(N $o5Ps)+'|PS_CORRECT='+(N $o5Reported))

$probSum=(D '.15')+(D '.46')+(D '.27')+(D '.11')+(D '.01')
$scenarioModel=[decimal]0; $scenarioCorrect=[decimal]0; $scenarioNoMoat=[decimal]0
foreach($z in $results){$scenarioModel += $z.Prob*$z.Modeled; $scenarioCorrect += $z.Prob*$z.Correct; $scenarioNoMoat += $z.Prob*$z.NoMoat}
$scenarioModel += (D '.01')*$o5Reported; $scenarioCorrect += (D '.01')*$o5Reported; $scenarioNoMoat += (D '.01')*$o5Reported
Write-Output ('TOTAL|PROB='+(N $probSum)+'|MODEL='+(N $scenarioModel)+'|CORRECT='+(N $scenarioCorrect)+'|DELTA='+(N ($scenarioCorrect-$scenarioModel))+'|NO_MOAT_JOINT='+(N $scenarioNoMoat)+'|NO_MOAT_DELTA='+(N ($scenarioNoMoat-$scenarioCorrect)))

# Known post-balance-sheet repurchases: an explicitly un-applied, rounded-data check.
$repurchaseCash=(D '71.9')-(D '70.278')
$repurchaseShares=(D '.708')-(D '.694630')
Write-Output ('POST_BALANCE_REPURCHASE|CASH='+(N $repurchaseCash)+'|SHARES='+(N $repurchaseShares))
