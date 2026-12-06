$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]$x }
function A([string]$s) {
    $out = @()
    foreach ($p in ($s -split ',')) { $out += (D $p) }
    return $out
}
function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function P1([decimal]$x) { return ('{0:N1}%' -f ($x * (D '100'))) }

$r = D '0.0918'
$shares = D '2.660'
$fte = D '0.0145'
$q4Weight = (D '63') / (D '365')
$nextWeight = (D '302') / (D '365')
$ends = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

$base = @{ CCB=D '84.684'; CIB=D '90.936'; AWM=D '27.636'; Corp=D '3.004' }
$start = @{ Assets=D '5091.545'; Loans=D '1584.641'; Deposits=D '2780.793'; RWA=D '2183.531'; CET1=D '304.142'; CE=D '351.328' }

$outcomes = @(
    @{ID='O1';Name='Platform breakout';Prob=D '.17';G=D '.030';
      CCB=A '.07,.07,.07,.065,.06,.055,.05,.045,.04,.035'; CIB=A '.06,.065,.065,.06,.055,.05,.045,.04,.035,.03'; AWM=A '.08,.08,.075,.07,.065,.06,.055,.05,.04,.035';
      Exp=A '.53,.52,.51,.505,.50,.495,.49,.487,.485,.485'; Prov=A '.045,.043,.041,.04,.04,.04,.041,.042,.042,.042'; Tax=A '.24,.24,.24,.24,.24,.24,.24,.24,.24,.24';
      DA=A '.047,.047,.0465,.046,.046,.0455,.045,.045,.045,.045'; Capex=A '.057,.056,.054,.052,.05,.048,.046,.045,.045,.045';
      RWA=A '.06,.06,.055,.05,.05,.045,.04,.04,.035,.035'; Assets=A '.05,.05,.045,.04,.04,.035,.035,.03,.03,.03'; Loans=A '.07,.07,.065,.06,.055,.05,.05,.045,.04,.035'; Deposits=A '.05,.05,.045,.04,.04,.035,.03,.03,.03,.03';
      Target=A '.139,.139,.139,.139,.139,.139,.139,.139,.139,.139'; Remed=A '0,0,0,0,0,0,0,0,0,0'; Resolution=$false},
    @{ID='O2';Name='Franchise compounding';Prob=D '.49';G=D '.025';
      CCB=A '.045,.045,.04,.04,.038,.036,.034,.032,.03,.028'; CIB=A '.04,.04,.038,.035,.035,.033,.032,.03,.028,.027'; AWM=A '.055,.05,.048,.045,.042,.04,.038,.035,.032,.03';
      Exp=A '.538,.54,.54,.538,.536,.534,.532,.531,.53,.53'; Prov=A '.05,.048,.047,.046,.045,.045,.045,.045,.045,.045'; Tax=A '.24,.24,.24,.24,.24,.24,.24,.24,.24,.24';
      DA=A '.047,.047,.0465,.046,.046,.0455,.045,.045,.045,.045'; Capex=A '.052,.052,.051,.05,.049,.048,.047,.046,.0455,.045';
      RWA=A '.04,.04,.038,.035,.035,.033,.032,.03,.028,.027'; Assets=A '.035,.035,.033,.03,.03,.028,.027,.025,.024,.023'; Loans=A '.05,.05,.045,.04,.04,.038,.035,.033,.03,.028'; Deposits=A '.04,.04,.038,.035,.033,.032,.03,.028,.027,.025';
      Target=A '.139,.139,.139,.139,.139,.139,.139,.139,.139,.139'; Remed=A '0,0,0,0,0,0,0,0,0,0'; Resolution=$false},
    @{ID='O3';Name='Utility squeeze';Prob=D '.18';G=D '.015';
      CCB=A '.02,.015,.01,.005,0,.005,.01,.01,.012,.015'; CIB=A '.02,.015,.01,.005,0,0,.005,.01,.012,.015'; AWM=A '.03,.025,.02,.015,.01,.01,.012,.015,.015,.015';
      Exp=A '.58,.60,.62,.64,.655,.655,.655,.655,.65,.645'; Prov=A '.055,.055,.06,.06,.065,.065,.065,.065,.06,.06'; Tax=A '.24,.24,.24,.24,.24,.24,.24,.24,.24,.24';
      DA=A '.047,.047,.047,.047,.047,.047,.047,.047,.047,.047'; Capex=A '.05,.049,.048,.047,.047,.047,.047,.047,.047,.047';
      RWA=A '.01,0,-.01,-.01,0,.005,.01,.01,.012,.015'; Assets=A '.01,.005,0,-.005,0,.005,.008,.01,.012,.015'; Loans=A '.015,.01,0,-.01,-.005,0,.005,.008,.01,.012'; Deposits=A '.005,0,-.005,-.01,-.005,0,.005,.008,.01,.012';
      Target=A '.135,.135,.135,.135,.135,.135,.135,.135,.135,.135'; Remed=A '0,0,0,0,0,0,0,0,0,0'; Resolution=$false},
    @{ID='O4';Name='Credit impairment';Prob=D '.10';G=D '.0225';
      CCB=A '-.05,-.08,-.02,.02,.04,.04,.035,.03,.028,.025'; CIB=A '-.08,-.10,-.03,.03,.05,.04,.035,.03,.028,.025'; AWM=A '-.10,-.12,-.05,.04,.06,.05,.04,.035,.03,.025';
      Exp=A '.58,.62,.60,.58,.56,.55,.545,.54,.54,.54'; Prov=A '.35,.45,.25,.12,.08,.06,.052,.05,.048,.048'; Tax=A '.20,.20,.20,.24,.24,.24,.24,.24,.24,.24';
      DA=A '.047,.047,.047,.047,.047,.0465,.046,.046,.046,.046'; Capex=A '.04,.035,.04,.045,.047,.047,.0465,.046,.046,.046';
      RWA=A '-.03,-.08,-.03,.02,.03,.04,.035,.03,.025,.025'; Assets=A '-.02,-.05,-.02,.01,.02,.03,.025,.02,.02,.02'; Loans=A '-.05,-.10,-.04,.01,.03,.04,.035,.03,.025,.025'; Deposits=A '-.02,-.04,-.02,0,.01,.02,.02,.018,.018,.018';
      Target=A '.13,.12,.12,.13,.135,.138,.139,.139,.139,.139'; Remed=A '0,0,0,0,0,0,0,0,0,0'; Resolution=$false},
    @{ID='O5';Name='Franchise fracture';Prob=D '.05';G=D '.010';
      CCB=A '-.05,-.08,-.05,-.02,0,.01,.012,.015,.015,.015'; CIB=A '-.08,-.10,-.06,-.03,0,.005,.01,.012,.015,.015'; AWM=A '-.10,-.12,-.06,-.02,.01,.015,.015,.015,.015,.015';
      Exp=A '.70,.73,.72,.70,.68,.67,.665,.66,.655,.65'; Prov=A '.06,.07,.07,.065,.06,.058,.055,.055,.055,.055'; Tax=A '.24,.24,.24,.24,.24,.24,.24,.24,.24,.24';
      DA=A '.047,.047,.047,.047,.047,.047,.047,.047,.047,.047'; Capex=A '.067,.065,.06,.055,.052,.05,.048,.047,.047,.047';
      RWA=A '-.02,-.05,-.03,-.02,0,.01,.012,.015,.015,.015'; Assets=A '-.02,-.04,-.025,-.01,0,.005,.008,.01,.012,.012'; Loans=A '-.04,-.08,-.05,-.02,0,.005,.01,.012,.012,.012'; Deposits=A '-.05,-.08,-.05,-.02,0,.005,.008,.01,.01,.01';
      Target=A '.13,.13,.132,.135,.137,.139,.139,.139,.139,.139'; Remed=A '5,7,6,4,2,1,0,0,0,0'; Resolution=$false},
    @{ID='O6';Name='Formal resolution';Prob=D '.01';G=D '0';
      CCB=A '-.03,-.30,-1,0,0,0,0,0,0,0'; CIB=A '-.03,-.30,-1,0,0,0,0,0,0,0'; AWM=A '-.03,-.30,-1,0,0,0,0,0,0,0';
      Exp=A '.60,.80,0,0,0,0,0,0,0,0'; Prov=A '.20,.80,0,0,0,0,0,0,0,0'; Tax=A '.20,0,0,0,0,0,0,0,0,0';
      DA=A '.045,.04,0,0,0,0,0,0,0,0'; Capex=A '.045,.02,0,0,0,0,0,0,0,0';
      RWA=A '-.05,-.40,-1,0,0,0,0,0,0,0'; Assets=A '-.03,-.30,-1,0,0,0,0,0,0,0'; Loans=A '-.05,-.35,-1,0,0,0,0,0,0,0'; Deposits=A '-.05,-.40,-1,0,0,0,0,0,0,0';
      Target=A '.13,.10,0,0,0,0,0,0,0,0'; Remed=A '0,0,0,0,0,0,0,0,0,0'; Resolution=$true}
)

function Run-Outcome($o, [decimal]$rate, [bool]$preFade) {
    $rows = @()
    $ccb=$base.CCB; $cib=$base.CIB; $awm=$base.AWM; $corp=$base.Corp
    $assets=$start.Assets; $loans=$start.Loans; $deposits=$start.Deposits; $rwa=$start.RWA; $cet1=$start.CET1; $ce=$start.CE
    $factor = D '1'; $pvCash=D '0'; $lastNI=D '0'
    for ($i=0; $i -lt 10; $i++) {
        $j=$i
        if ($preFade -and $i -ge 5) { $j=4 }
        $gccb=$o.CCB[$j]; $gcib=$o.CIB[$j]; $gawm=$o.AWM[$j]
        if ($i -eq 0) {
            $ccb=$ccb*($q4Weight+$nextWeight*((D '1')+$gccb))
            $cib=$cib*($q4Weight+$nextWeight*((D '1')+$gcib))
            $awm=$awm*($q4Weight+$nextWeight*((D '1')+$gawm))
        } else {
            $ccb=$ccb*((D '1')+$gccb); $cib=$cib*((D '1')+$gcib); $awm=$awm*((D '1')+$gawm)
        }
        if ($i -ge 2 -and $o.Resolution) { $corp=D '0' }
        $managed=$ccb+$cib+$awm+$corp
        $stat=$managed*((D '1')-$fte)
        $exp=$managed*$o.Exp[$j]
        $prov=$managed*$o.Prov[$j]
        $pretax=$stat-$exp-$prov
        $tax=$pretax*$o.Tax[$j]
        $pref=D '1.22'; if ($i -ge 2 -and $o.Resolution) { $pref=D '0' }
        $ni=$pretax-$tax-$pref
        $da=$stat*$o.DA[$j]
        $capex=$stat*$o.Capex[$j]
        $wc=D '0'

        $assets=$assets*((D '1')+$o.Assets[$j]); $loans=$loans*((D '1')+$o.Loans[$j]); $deposits=$deposits*((D '1')+$o.Deposits[$j]); $rwa=$rwa*((D '1')+$o.RWA[$j])
        $newCet1=$rwa*$o.Target[$j]
        $capital=$newCet1-$cet1
        # In impairment/fracture/resolution paths, falling RWA or a lower target is
        # not treated as distributable capital while the stress is unresolved.
        if (($o.ID -eq 'O4' -or $o.ID -eq 'O5' -or $o.ID -eq 'O6') -and $capital -lt 0) {
            $capital=D '0'; $newCet1=$cet1
        }
        $remed=$o.Remed[$j]
        $ocf=$ni+$da-$capex-$wc-$capital-$remed
        $newCE=$ce+$capex-$da+$capital+$remed

        if ($o.Resolution -and $i -eq 1) {
            $newCet1=D '0'; $newCE=D '0'; $assets=D '0'; $loans=D '0'; $deposits=D '0'; $rwa=D '0'
        }
        if ($o.Resolution -and $i -ge 2) {
            $managed=D '0'; $stat=D '0'; $exp=D '0'; $prov=D '0'; $pretax=D '0'; $tax=D '0'; $ni=D '0'; $da=D '0'; $capex=D '0'; $capital=D '0'; $remed=D '0'; $ocf=D '0'; $newCet1=D '0'; $newCE=D '0'; $assets=D '0'; $loans=D '0'; $deposits=D '0'; $rwa=D '0'; $ccb=D '0'; $cib=D '0'; $awm=D '0'; $corp=D '0'
        }

        $factor=$factor*((D '1')+$rate)
        $df=(D '1')/$factor; $pv=$ocf*$df; $pvCash+=$pv
        $margin=D '0'; if ($managed -ne 0) { $margin=$ni/$managed }
        $cetRatio=D '0'; if ($rwa -ne 0) { $cetRatio=$newCet1/$rwa }
        $rows += @{T=$i+1;End=$ends[$i];CCB=$ccb;CIB=$cib;AWM=$awm;Corp=$corp;Managed=$managed;Stat=$stat;Expense=$exp;Provision=$prov;Pretax=$pretax;Tax=$tax;Pref=$pref;NI=$ni;Margin=$margin;DA=$da;Capex=$capex;WC=$wc;Capital=$capital;Remed=$remed;OCF=$ocf;DF=$df;PV=$pv;Assets=$assets;Loans=$loans;Deposits=$deposits;RWA=$rwa;CET1=$newCet1;CETRatio=$cetRatio;CE=$newCE}
        $cet1=$newCet1; $ce=$newCE; $lastNI=$ni
    }

    $tv=D '0'; $pvTV=D '0'; $termOCF=D '0'; $reinvRate=D '0'; $ronic=D '0'; $bsRonic=D '0'; $termNI=D '0'; $termCapital=D '0'; $termManaged=D '0'; $termDA=D '0'; $termCapex=D '0'; $termMargin=D '0'
    if (-not $o.Resolution) {
        $last=$rows[9]; $termManaged=$last.Managed*((D '1')+$o.G); $termStat=$termManaged*((D '1')-$fte)
        $termExp=$termManaged*$o.Exp[9]; $termProv=$termManaged*$o.Prov[9]; $termPretax=$termStat-$termExp-$termProv; $termTax=$termPretax*$o.Tax[9]; $termNI=$termPretax-$termTax-(D '1.22')
        $termDA=$termStat*$o.DA[9]; $termCapex=$termDA
        $termRWA=$last.RWA*((D '1')+$o.G)
        # Perpetual reinvestment is the target-capital intensity times incremental
        # RWA, not a one-time release of any period-10 surplus capital.
        $termCapital=($termRWA-$last.RWA)*$o.Target[9]
        $termOCF=$termNI+$termDA-$termCapex-$termCapital
        $tv=$termOCF/($rate-$o.G); $pvTV=$tv*$last.DF
        if ($termNI -ne 0) { $reinvRate=$termCapital/$termNI }
        if ($termManaged -ne 0) { $termMargin=$termNI/$termManaged }
        if ($reinvRate -ne 0) { $ronic=$o.G/$reinvRate }
        if ($termCapital -ne 0) { $bsRonic=($termNI-$last.NI)/$termCapital }
    }
    $equity=$pvCash+$pvTV
    $per=$equity/$shares; $floor=$per; if ($floor -lt 0) { $floor=D '0' }
    return @{Rows=$rows;PVCash=$pvCash;TV=$tv;PVTV=$pvTV;Equity=$equity;Per=$per;Floor=$floor;TermOCF=$termOCF;TermNI=$termNI;TermCapital=$termCapital;TermManaged=$termManaged;TermDA=$termDA;TermCapex=$termCapex;TermMargin=$termMargin;ReinvRate=$reinvRate;RONIC=$ronic;BSRONIC=$bsRonic}
}

$all=@{}
foreach ($o in $outcomes) {
    $central=Run-Outcome $o $r $false
    $low=Run-Outcome $o ($r-(D '.01')) $false
    $high=Run-Outcome $o ($r+(D '.01')) $false
    $prefade=Run-Outcome $o $r $true
    $all[$o.ID]=@{O=$o;C=$central;Low=$low;High=$high;Pre=$prefade}
}

$weighted=D '0'
foreach($o in $outcomes){$weighted += $o.Prob*$all[$o.ID].C.Floor}
"WEIGHTED|$(F2 $weighted)"
foreach($o in $outcomes){
    $x=$all[$o.ID]; $c=$x.C
    "SUMMARY|$($o.ID)|$($o.Name)|$(F2 $c.Per)|$(F2 $c.Floor)|$(F2 $x.Low.Floor)|$(F2 $x.High.Floor)|$(F2 $x.Pre.Floor)|$(F1 $c.PVCash)|$(F1 $c.PVTV)|$(F1 $c.Equity)|$(P1 $c.ReinvRate)|$(P1 $c.RONIC)|$(P1 $c.BSRONIC)|$(F1 $c.TermNI)|$(F1 $c.TermCapital)|$(F1 $c.TermOCF)|$(F1 $c.TermManaged)|$(P1 $c.TermMargin)|$(F1 $c.TermDA)|$(F1 $c.TermCapex)"
    "INCOME|$($o.ID)"
    foreach($z in $c.Rows){"|$($z.T)|$($z.End)|$(F1 $z.CCB)|$(F1 $z.CIB)|$(F1 $z.AWM)|$(F1 $z.Corp)|$(F1 $z.Managed)|$(F1 $z.Stat)|$(F1 $z.Expense)|$(F1 $z.Provision)|$(F1 $z.Pretax)|$(F1 $z.Tax)|$(F1 $z.Pref)|$(F1 $z.NI)|$(P1 $z.Margin)|"}
    "CASH|$($o.ID)"
    foreach($z in $c.Rows){"|$($z.T)|$($z.End)|$(F1 $z.NI)|$(F1 $z.DA)|$(F1 $z.Capex)|$(F1 $z.WC)|$(F1 $z.Capital)|$(F1 $z.Remed)|$(F1 $z.OCF)|$(F2 $z.DF)|$(F1 $z.PV)|"}
    "BALANCE|$($o.ID)"
    foreach($z in $c.Rows){"|$($z.T)|$($z.End)|$(F1 $z.Assets)|$(F1 $z.Loans)|$(F1 $z.Deposits)|$(F1 $z.RWA)|$(F1 $z.CET1)|$(P1 $z.CETRatio)|$(F1 $z.CE)|"}
}
