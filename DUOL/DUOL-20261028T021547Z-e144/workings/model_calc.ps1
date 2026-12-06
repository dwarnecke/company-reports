$ErrorActionPreference = 'Stop'

# DUOL Model-stage calculation engine. All monetary amounts are USD millions
# except per-share amounts and per-user yields. All arithmetic is [decimal].
$r = [decimal]0.0919
$rLow = [decimal]0.0819
$rHigh = [decimal]0.1019
$tax = [decimal]0.24
$shares = [decimal]50.7
$excessAssets = [decimal]1166.559
$p0Revenue = [decimal]1207
$p0Nwc = [decimal]-322.186
$p0Noa = [decimal]94.246
$operatingCash = [decimal]250
$p0CoreDau = [decimal]55.765
$p0CoreSubBookings = [decimal]1001.264

function D([string]$x) { return [decimal]$x }
function Arr([string]$s) {
    $a = @()
    foreach ($v in ($s -split ',')) { $a += [decimal]$v.Trim() }
    return $a
}
function Factor([decimal]$rate, [int]$n) {
    $f = [decimal]1
    1..$n | ForEach-Object { $f = $f * ([decimal]1 + $rate) }
    return $f
}
function RootRate([decimal]$ending, [decimal]$beginning, [int]$n) {
    $lo=[decimal]-0.99; $hi=[decimal]2
    1..160 | ForEach-Object {
        $mid=($lo+$hi)/[decimal]2
        $test=$beginning*(Factor $mid $n)
        if($test -lt $ending){$lo=$mid}else{$hi=$mid}
    }
    return (($lo+$hi)/[decimal]2)
}
function Pct([decimal]$v) { return ('{0:N2}%' -f ($v * [decimal]100)) }
function Num([decimal]$v) { return ('{0:N3}' -f $v) }

Write-Output ('KNOWN_TEST|' + ([decimal]7 / [decimal]2))

$defs = @{}

$defs['O1'] = @{
 name='Learning platform'; prob=(D '0.15'); g=(D '0.03');
 mau=Arr '158,184.86,214.286,246.429,276.000,303.600,328.000,348.000,365.000,373.200';
 paidPen=Arr '0.095,0.100,0.106,0.112,0.118,0.123,0.128,0.132,0.136,0.138';
 arpp=Arr '81.5,82.0,82.8,83.6,84.5,85.3,86.1,87.0,87.9,88.8';
 adYield=Arr '0.70,0.75,0.80,0.86,0.92,0.98,1.04,1.10,1.16,1.22';
 detTests=Arr '0.610,0.650,0.700,0.750,0.800,0.850,0.900,0.950,1.000,1.050';
 detPrice=Arr '71,72,73,74,75,76,77,78,79,80';
 iapYield=Arr '0.220,0.225,0.230,0.235,0.240,0.245,0.250,0.255,0.260,0.265';
 otherYield=Arr '0.035,0.037,0.039,0.041,0.043,0.045,0.047,0.049,0.051,0.053';
 gm=Arr '0.715,0.720,0.725,0.730,0.735,0.740,0.743,0.746,0.748,0.750';
 rd=Arr '0.310,0.300,0.290,0.280,0.270,0.260,0.255,0.250,0.250,0.250';
 sm=Arr '0.135,0.130,0.125,0.120,0.115,0.110,0.105,0.100,0.100,0.100';
 ga=Arr '0.165,0.163,0.160,0.157,0.154,0.150,0.145,0.140,0.135,0.126';
 dna=Arr '0.0145,0.0145,0.0146,0.0147,0.0148,0.0149,0.0150,0.0150,0.0150,0.0150';
 capex=Arr '0.030,0.032,0.034,0.036,0.038,0.040,0.040,0.040,0.040,0.040';
 wcFactor=Arr '-0.20,-0.20,-0.19,-0.19,-0.18,-0.18,-0.17,-0.16,-0.15,-0.15';
 sbc=Arr '0.150,0.145,0.140,0.135,0.130,0.120,0.110,0.100,0.090,0.080';
 dauMau=Arr '0.420,0.425,0.430,0.435,0.440,0.445,0.447,0.448,0.449,0.450';
 nlDauShare=Arr '0.10,0.13,0.16,0.19,0.22,0.25,0.27,0.29,0.31,0.33';
 nlBookShare=Arr '0.08,0.10,0.12,0.14,0.16,0.18,0.20,0.22,0.24,0.26';
 nlRevShare=Arr '0.07,0.09,0.11,0.13,0.15,0.17,0.19,0.21,0.23,0.25';
 rivalCause=Arr '0,0,0,0,0,0,0,0,0,0'; event=Arr '0,0,0,0,0,0,0,0,0,0'; claims=Arr '0,0,0,0,0,0,0,0,0,0'
}

$defs['O2'] = @{
 name='Language compounder'; prob=(D '0.46'); g=(D '0.03');
 mau=Arr '155,176.7,198.0,217.8,235.2,251.7,266.8,280.1,291.3,298.3';
 paidPen=Arr '0.093,0.097,0.101,0.105,0.109,0.112,0.115,0.118,0.120,0.122';
 arpp=Arr '81.5,82.2,82.9,83.6,84.3,85.0,85.7,86.4,87.1,87.8';
 adYield=Arr '0.68,0.72,0.76,0.80,0.84,0.88,0.92,0.96,1.00,1.04';
 detTests=Arr '0.590,0.620,0.650,0.680,0.710,0.740,0.770,0.800,0.830,0.860';
 detPrice=Arr '71,72,73,74,75,76,77,78,79,80';
 iapYield=Arr '0.220,0.220,0.222,0.224,0.226,0.228,0.230,0.232,0.234,0.236';
 otherYield=Arr '0.035,0.036,0.037,0.038,0.039,0.040,0.041,0.042,0.043,0.044';
 gm=Arr '0.715,0.720,0.724,0.728,0.732,0.735,0.738,0.740,0.740,0.740';
 rd=Arr '0.310,0.300,0.290,0.280,0.270,0.265,0.260,0.255,0.250,0.250';
 sm=Arr '0.135,0.130,0.125,0.120,0.115,0.112,0.110,0.108,0.106,0.105';
 ga=Arr '0.165,0.164,0.162,0.160,0.158,0.156,0.153,0.150,0.147,0.143';
 dna=Arr '0.0145,0.0145,0.0145,0.0144,0.0144,0.0143,0.0142,0.0141,0.0140,0.0140';
 capex=Arr '0.028,0.029,0.030,0.031,0.032,0.033,0.034,0.035,0.035,0.035';
 wcFactor=Arr '-0.20,-0.20,-0.19,-0.19,-0.18,-0.18,-0.17,-0.16,-0.15,-0.15';
 sbc=Arr '0.150,0.145,0.140,0.135,0.130,0.120,0.110,0.100,0.095,0.090';
 dauMau=Arr '0.420,0.423,0.426,0.429,0.432,0.435,0.438,0.440,0.442,0.444';
 nlDauShare=Arr '0.07,0.075,0.08,0.085,0.09,0.095,0.10,0.105,0.11,0.115';
 nlBookShare=Arr '0.05,0.055,0.06,0.065,0.07,0.075,0.08,0.085,0.09,0.095';
 nlRevShare=Arr '0.04,0.045,0.05,0.055,0.06,0.065,0.07,0.075,0.08,0.085';
 rivalCause=Arr '0,0,0,0,0,0,0,0,0,0'; event=Arr '0,0,0,0,0,0,0,0,0,0'; claims=Arr '0,0,0,0,0,0,0,0,0,0'
}

$defs['O3'] = @{
 name='Reach ceiling'; prob=(D '0.27'); g=(D '0.025');
 mau=Arr '150,163.5,173.3,180.2,185.6,190,192,194,196,198';
 paidPen=Arr '0.090,0.089,0.088,0.087,0.086,0.084,0.083,0.082,0.081,0.080';
 arpp=Arr '81.0,81.2,81.4,81.5,81.6,81.7,81.8,81.9,82.0,82.1';
 adYield=Arr '0.67,0.72,0.78,0.84,0.90,0.96,1.02,1.08,1.14,1.20';
 detTests=Arr '0.570,0.575,0.580,0.585,0.590,0.595,0.600,0.605,0.610,0.615';
 detPrice=Arr '70,70,71,71,72,72,73,73,74,74';
 iapYield=Arr '0.220,0.215,0.210,0.205,0.200,0.195,0.190,0.185,0.180,0.175';
 otherYield=Arr '0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035';
 gm=Arr '0.710,0.712,0.714,0.716,0.718,0.720,0.720,0.720,0.720,0.720';
 rd=Arr '0.310,0.305,0.300,0.295,0.290,0.288,0.286,0.284,0.282,0.280';
 sm=Arr '0.140,0.137,0.134,0.131,0.128,0.126,0.124,0.122,0.121,0.120';
 ga=Arr '0.170,0.168,0.166,0.164,0.162,0.165,0.170,0.175,0.178,0.180';
 dna=Arr '0.0145,0.0145,0.0145,0.0144,0.0144,0.0143,0.0142,0.0141,0.0140,0.0140';
 capex=Arr '0.025,0.027,0.029,0.031,0.034,0.037,0.040,0.042,0.044,0.0446775657528066031476419225';
 wcFactor=Arr '-0.15,-0.15,-0.14,-0.14,-0.13,-0.13,-0.12,-0.12,-0.11,-0.10';
 sbc=Arr '0.150,0.148,0.145,0.142,0.140,0.135,0.130,0.125,0.120,0.110';
 dauMau=Arr '0.420,0.415,0.410,0.405,0.400,0.395,0.390,0.385,0.380,0.375';
 nlDauShare=Arr '0.06,0.065,0.07,0.075,0.08,0.085,0.09,0.095,0.10,0.105';
 nlBookShare=Arr '0.04,0.045,0.05,0.055,0.06,0.065,0.07,0.075,0.08,0.085';
 nlRevShare=Arr '0.03,0.035,0.04,0.045,0.05,0.055,0.06,0.065,0.07,0.075';
 rivalCause=Arr '0,0,0,0,0,0,0,0,0,0'; event=Arr '0,0,0,0,0,0,0,0,0,0'; claims=Arr '0,0,0,0,0,0,0,0,0,0'
}

$defs['O4'] = @{
 name='Franchise erosion'; prob=(D '0.11'); g=(D '0.01');
 mau=Arr '143,140,136,132,128,124,121,118,116,115.5';
 paidPen=Arr '0.087,0.086,0.085,0.084,0.083,0.082,0.081,0.080,0.079,0.079';
 arpp=Arr '80,79.8,79.6,79.4,79.2,79.0,78.8,78.6,78.4,78.2';
 adYield=Arr '0.65,0.64,0.63,0.62,0.61,0.60,0.59,0.58,0.57,0.56';
 detTests=Arr '0.550,0.540,0.530,0.520,0.510,0.500,0.490,0.480,0.470,0.460';
 detPrice=Arr '69,69,69,69,68,68,68,68,68,68';
 iapYield=Arr '0.200,0.198,0.196,0.194,0.192,0.190,0.188,0.186,0.184,0.180';
 otherYield=Arr '0.030,0.0295,0.029,0.0285,0.028,0.0275,0.027,0.0265,0.026,0.025';
 gm=Arr '0.690,0.685,0.680,0.675,0.670,0.665,0.660,0.655,0.650,0.650';
 rd=Arr '0.320,0.320,0.320,0.315,0.310,0.305,0.300,0.300,0.300,0.300';
 sm=Arr '0.150,0.150,0.150,0.148,0.146,0.144,0.142,0.140,0.140,0.140';
 ga=Arr '0.200,0.205,0.210,0.210,0.210,0.210,0.210,0.210,0.200,0.200';
 dna=Arr '0.0140,0.0135,0.0130,0.0125,0.0120,0.0115,0.0110,0.0105,0.0100,0.0100';
 capex=Arr '0.0180,0.0175,0.0170,0.0165,0.0160,0.0150,0.0140,0.0130,0.0120,0.0113138473803854814208297870';
 wcFactor=Arr '-0.10,-0.10,-0.09,-0.09,-0.08,-0.08,-0.07,-0.06,-0.05,-0.05';
 sbc=Arr '0.150,0.150,0.148,0.146,0.144,0.142,0.140,0.135,0.130,0.120';
 dauMau=Arr '0.400,0.390,0.380,0.365,0.350,0.335,0.320,0.305,0.290,0.275';
 nlDauShare=Arr '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05';
 nlBookShare=Arr '0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03';
 nlRevShare=Arr '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02';
 rivalCause=Arr '1,1,1,1,1,1,1,1,1,1'; event=Arr '0,0,0,0,0,0,0,0,0,0'; claims=Arr '0,0,0,0,0,0,0,0,0,0'
}

function Build([string]$id, $d) {
    $rows = @()
    $prevRevenue = $p0Revenue
    $nwc = $p0Nwc
    $noa = $p0Noa
    $coreDauPeak = $p0CoreDau
    $coreBookPeak = $p0CoreSubBookings
    $pv = [decimal]0
    $disc = [decimal]1
    for ($i=0; $i -lt 10; $i++) {
        $paid = $d.paidPen[$i] * $d.mau[$i]
        $sub = $paid * $d.arpp[$i]
        $freeMau = $d.mau[$i] - $paid
        $ad = $freeMau * $d.adYield[$i]
        $det = $d.detTests[$i] * $d.detPrice[$i]
        $iap = $d.mau[$i] * $d.iapYield[$i]
        $other = $d.mau[$i] * $d.otherYield[$i]
        $revenue = $sub + $ad + $det + $iap + $other
        $cogs = $revenue * ([decimal]1 - $d.gm[$i])
        $rd = $revenue * $d.rd[$i]
        $sm = $revenue * $d.sm[$i]
        $ga = $revenue * $d.ga[$i]
        $opIncome = $revenue - $cogs - $rd - $sm - $ga
        $taxExpense = $opIncome * $tax
        $netIncome = $opIncome - $taxExpense
        $dna = $revenue * $d.dna[$i]
        $capex = $revenue * $d.capex[$i]
        $wcInv = ($revenue - $prevRevenue) * $d.wcFactor[$i]
        $otherReinv = [decimal]0
        $ownerCash = $netIncome + $dna - $capex - $wcInv - $otherReinv
        $nwc = $nwc + $wcInv
        $noa = $noa + $capex - $dna + $otherReinv
        $ic = $operatingCash + $nwc + $noa
        $sbc = $revenue * $d.sbc[$i]
        $subBookFactor = [decimal]1.02 - ([decimal]0.0022222222222222222222222222 * [decimal]$i)
        $subBookings = $sub * $subBookFactor
        $bookings = $subBookings + $ad + $det + $iap + $other
        $dau = $d.mau[$i] * $d.dauMau[$i]
        $nlDau = $dau * $d.nlDauShare[$i]
        $coreDau = $dau - $nlDau
        $subjectBookings = $bookings * $d.nlBookShare[$i]
        $subjectRevenue = $revenue * $d.nlRevShare[$i]
        $subjectGp = $subjectRevenue * $d.gm[$i]
        $coreSubBookings = $subBookings * ([decimal]1 - $d.nlBookShare[$i])
        if ($coreDau -gt $coreDauPeak -and $i -le 6) { $coreDauPeak = $coreDau }
        if ($coreSubBookings -gt $coreBookPeak -and $i -le 6) { $coreBookPeak = $coreSubBookings }
        $dauDraw = ([decimal]1 - ($coreDau / $coreDauPeak))
        $bookDraw = ([decimal]1 - ($coreSubBookings / $coreBookPeak))
        $realYield = ($subBookings + $ad + $iap) / $d.mau[$i]
        $disc = $disc * ([decimal]1 + $r)
        $pvCash = $ownerCash / $disc
        $pv += $pvCash
        $rows += [pscustomobject]@{
            P=($i+1); EndDate=('10/27/' + (2027+$i)); MAU=$d.mau[$i]; Paid=$paid; PaidPen=$d.paidPen[$i]; ARPP=$d.arpp[$i];
            Sub=$sub; Ad=$ad; DET=$det; IAP=$iap; Other=$other; Revenue=$revenue; Growth=(($revenue/$prevRevenue)-1);
            GM=$d.gm[$i]; COGS=$cogs; RD=$rd; SM=$sm; GA=$ga; OpIncome=$opIncome; OpMargin=($opIncome/$revenue);
            Tax=$taxExpense; NetIncome=$netIncome; DnA=$dna; Capex=$capex; WCInv=$wcInv; OtherReinv=$otherReinv;
            OwnerCash=$ownerCash; OCMargin=($ownerCash/$revenue); SBC=$sbc; NWC=$nwc; NOA=$noa; IC=$ic;
            Discount=$disc; PVCash=$pvCash; Bookings=$bookings; SubBookings=$subBookings; DAU=$dau; NlDAU=$nlDau;
            CoreDAU=$coreDau; NlDauShare=$d.nlDauShare[$i]; NlBookShare=$d.nlBookShare[$i]; NlRevShare=$d.nlRevShare[$i];
            SubjectBookings=$subjectBookings; SubjectRevenue=$subjectRevenue; SubjectGP=$subjectGp; CoreSubBookings=$coreSubBookings;
            DauDraw=$dauDraw; BookDraw=$bookDraw; RivalCause=$d.rivalCause[$i]; Event=$d.event[$i]; Claims=$d.claims[$i];
            RealYield=$realYield
        }
        $prevRevenue = $revenue
    }
    # Rolling outcome tests.
    for ($i=0; $i -lt 10; $i++) {
        $o1Pass = [decimal]0
        $o4Pass = [decimal]0
        if ($i -ge 2) {
            $o1Pass = [decimal]1
            $o4Pass = [decimal]1
            for ($j=$i-2; $j -le $i; $j++) {
                if ($rows[$j].NlDauShare -lt [decimal]0.20 -or $rows[$j].NlBookShare -lt [decimal]0.15 -or $rows[$j].NlRevShare -lt [decimal]0.15) { $o1Pass=[decimal]0 }
                if ($rows[$j].DauDraw -lt [decimal]0.15 -or $rows[$j].BookDraw -lt [decimal]0.15 -or $rows[$j].RivalCause -ne [decimal]1) { $o4Pass=[decimal]0 }
            }
            if ($rows[$i].SubjectGP -le [decimal]0) { $o1Pass=[decimal]0 }
        }
        $rows[$i] | Add-Member -NotePropertyName O1RollPass -NotePropertyValue $o1Pass
        $rows[$i] | Add-Member -NotePropertyName O4RollPass -NotePropertyValue $o4Pass
    }
    $p5=$rows[4]; $p10=$rows[9]
    $o2Pass=[decimal]0
    if ($p10.CoreDAU -ge $p5.CoreDAU -and $p10.RealYield -ge $p5.RealYield -and $p10.Revenue -gt $p5.Revenue -and $p10.OwnerCash -gt $p5.OwnerCash -and $p10.OCMargin -ge [decimal]0.15) { $o2Pass=[decimal]1 }
    $p10 | Add-Member -NotePropertyName O2Pass -NotePropertyValue $o2Pass
    # Terminal-year economics.
    $terminalRevenue = $p10.Revenue * ([decimal]1 + $d.g)
    $termOpMargin = $p10.OpMargin
    $termNI = $terminalRevenue * $termOpMargin * ([decimal]1 - $tax)
    $termDna = $terminalRevenue * $d.dna[9]
    $termCapex = $terminalRevenue * $d.capex[9]
    $termWc = ($terminalRevenue - $p10.Revenue) * $d.wcFactor[9]
    $termReinv = $termCapex - $termDna + $termWc
    $termOCF = $termNI + $termDna - $termCapex - $termWc
    $tv = $termOCF / ($r - $d.g)
    $pvTv = $tv / (Factor $r 10)
    $enterprise = $pv + $pvTv
    $equity = $enterprise + $excessAssets
    $perShare = $equity / $shares
    # Rate sensitivity.
    $pvLow=[decimal]0; $pvHigh=[decimal]0
    foreach($row in $rows) { $pvLow += $row.OwnerCash/(Factor $rLow $row.P); $pvHigh += $row.OwnerCash/(Factor $rHigh $row.P) }
    $pvTvLow=($termOCF/($rLow-$d.g))/(Factor $rLow 10)
    $pvTvHigh=($termOCF/($rHigh-$d.g))/(Factor $rHigh 10)
    $psLow=($pvLow+$pvTvLow+$excessAssets)/$shares
    $psHigh=($pvHigh+$pvTvHigh+$excessAssets)/$shares
    # Terminal RONIC check from terminal years 11 to 12.
    $rev12=$terminalRevenue*([decimal]1+$d.g)
    $ni12=$rev12*$termOpMargin*([decimal]1-$tax)
    $dna12=$rev12*$d.dna[9]
    $capex12=$rev12*$d.capex[9]
    $wc12=($rev12-$terminalRevenue)*$d.wcFactor[9]
    $reinv12=$capex12-$dna12+$wc12
    $reinvRate=$reinv12/$termNI
    $ronic=$d.g/$reinvRate
    $balanceRonic=($ni12-$termNI)/$reinv12
    # Pre-fade sensitivity: P1-P5 as modeled; hold P5 growth, operating
    # margin, D&A/capex ratios and WC conversion through P10; terminal g is
    # unchanged so the sensitivity remains finite and comparable.
    $altPv=[decimal]0
    for($i=0;$i -lt 5;$i++){$altPv += $rows[$i].OwnerCash/(Factor $r ($i+1))}
    $altRev=$p5.Revenue
    $altPrev=$altRev
    $p5Growth=$p5.Growth
    $p5DnaRatio=$d.dna[4]
    $p5CapexRatio=$d.capex[4]
    $p5WcFactor=$d.wcFactor[4]
    for($p=6;$p -le 10;$p++){
        $altRev=$altPrev*([decimal]1+$p5Growth)
        $altNI=$altRev*$p5.OpMargin*([decimal]1-$tax)
        $altDna=$altRev*$p5DnaRatio
        $altCapex=$altRev*$p5CapexRatio
        $altWc=($altRev-$altPrev)*$p5WcFactor
        $altOcf=$altNI+$altDna-$altCapex-$altWc
        $altPv += $altOcf/(Factor $r $p)
        $altPrev=$altRev
    }
    $altTermRev=$altRev*([decimal]1+$d.g)
    $altTermNI=$altTermRev*$p5.OpMargin*([decimal]1-$tax)
    $altTermDna=$altTermRev*$p5DnaRatio
    $altTermCapex=$altTermRev*$p5CapexRatio
    $altTermWc=($altTermRev-$altRev)*$p5WcFactor
    $altTermOcf=$altTermNI+$altTermDna-$altTermCapex-$altTermWc
    $altPvTv=($altTermOcf/($r-$d.g))/(Factor $r 10)
    $preFadePs=($altPv+$altPvTv+$excessAssets)/$shares
    $cagr15=RootRate $p5.Revenue $p0Revenue 5
    $cagr610=RootRate $p10.Revenue $p5.Revenue 5
    return [pscustomobject]@{Id=$id; Def=$d; Rows=$rows; SumPv=$pv; TermRevenue=$terminalRevenue; TermNI=$termNI; TermDna=$termDna; TermCapex=$termCapex; TermWc=$termWc; TermReinv=$termReinv; TermOCF=$termOCF; TV=$tv; PvTV=$pvTv; Enterprise=$enterprise; Equity=$equity; PerShare=$perShare; PSLow=$psLow; PSHigh=$psHigh; ReinvRate=$reinvRate; RONIC=$ronic; BalanceRONIC=$balanceRonic; O2Pass=$o2Pass; PreFadePS=$preFadePs; CAGR15=$cagr15; CAGR610=$cagr610}
}

$models=@{}
foreach($id in @('O1','O2','O3','O4')) { $models[$id]=Build $id $defs[$id] }

# Wind-down is valued on event cash flows, not a terminal DCF. Recovery includes
# all remaining common recovery, so the research excess asset is not added again.
$o5Mau1=D '130'; $o5Paid1=$o5Mau1*(D '0.08'); $o5Sub1=$o5Paid1*(D '78')
$o5Ad1=($o5Mau1-$o5Paid1)*(D '0.60'); $o5Det1=(D '0.45')*(D '65')
$o5Iap1=$o5Mau1*(D '0.15'); $o5Other1=$o5Mau1*(D '0.02')
$o5Revenue1=$o5Sub1+$o5Ad1+$o5Det1+$o5Iap1+$o5Other1
$o5Revenue2=(D '320')+(D '40')+(D '20')+(D '15')+(D '5')
$o5Rows=@(
    [pscustomobject]@{P=1;EndDate='10/27/2027';Revenue=$o5Revenue1;NetIncome=(D '-95');DnA=(D '12');Capex=(D '25');WCInv=(D '12');OtherReinv=(D '0');OwnerCash=(D '-120');Event=(D '0');Claims=(D '0')},
    [pscustomobject]@{P=2;EndDate='10/27/2028';Revenue=$o5Revenue2;NetIncome=(D '-215');DnA=(D '8');Capex=(D '15');WCInv=(D '28');OtherReinv=(D '0');OwnerCash=(D '-250');Event=(D '1');Claims=(D '700')}
)
$o5Pv=[decimal]0
foreach($row in $o5Rows) { $o5Pv += $row.OwnerCash/(Factor $r $row.P) }
$o5Recovery=(D '300')
$o5PvRecovery=$o5Recovery/(Factor $r 2)
$o5Unfloored=$o5Pv+$o5PvRecovery
$o5PerShare=$o5Unfloored/$shares
$o5Reported=[decimal]0
if($o5PerShare -gt [decimal]0){$o5Reported=$o5PerShare}

foreach($id in @('O1','O2','O3','O4')) {
    $m=$models[$id]
    Write-Output ('SUMMARY|' + $id + '|' + $m.Def.name + '|CAGR15=' + (Pct $m.CAGR15) + '|CAGR610=' + (Pct $m.CAGR610) + '|PV10=' + (Num $m.SumPv) + '|PVTV=' + (Num $m.PvTV) + '|EV=' + (Num $m.Enterprise) + '|EXCESS=' + (Num $excessAssets) + '|EQUITY=' + (Num $m.Equity) + '|PS=' + (Num $m.PerShare) + '|PS_LOW=' + (Num $m.PSLow) + '|PS_HIGH=' + (Num $m.PSHigh) + '|PREFADE_PS=' + (Num $m.PreFadePS) + '|RONIC=' + (Pct $m.RONIC) + '|BS_RONIC=' + (Pct $m.BalanceRONIC) + '|RI_RATE=' + (Pct $m.ReinvRate) + '|O2PASS=' + $m.O2Pass)
    Write-Output ('SCHEDULE|' + $id + '|P|End|Sub|Ads|DET|IAP|Other|Revenue|Growth|GM|OpMargin|NI|DnA|Capex|WCInv|OCF|OCMargin|SBC|NWC|NOA|IC|DF|PV')
    foreach($x in $m.Rows) {
        Write-Output ('SCHEDULE|' + $id + '|' + $x.P + '|' + $x.EndDate + '|' + (Num $x.Sub) + '|' + (Num $x.Ad) + '|' + (Num $x.DET) + '|' + (Num $x.IAP) + '|' + (Num $x.Other) + '|' + (Num $x.Revenue) + '|' + (Pct $x.Growth) + '|' + (Pct $x.GM) + '|' + (Pct $x.OpMargin) + '|' + (Num $x.NetIncome) + '|' + (Num $x.DnA) + '|' + (Num $x.Capex) + '|' + (Num $x.WCInv) + '|' + (Num $x.OwnerCash) + '|' + (Pct $x.OCMargin) + '|' + (Num $x.SBC) + '|' + (Num $x.NWC) + '|' + (Num $x.NOA) + '|' + (Num $x.IC) + '|' + (Num $x.Discount) + '|' + (Num $x.PVCash))
    }
    Write-Output ('DRIVER|' + $id + '|P|MAU|Paid|PaidPen|ARPP|AdYieldFreeMAU|DETTests|DETPrice|IAPYieldMAU|OtherYieldMAU')
    for($i=0;$i -lt 10;$i++){
        $x=$m.Rows[$i]
        Write-Output('DRIVER|' + $id + '|' + ($i+1) + '|' + (Num $m.Def.mau[$i]) + '|' + (Num $x.Paid) + '|' + (Pct $m.Def.paidPen[$i]) + '|' + (Num $m.Def.arpp[$i]) + '|' + (Num $m.Def.adYield[$i]) + '|' + (Num $m.Def.detTests[$i]) + '|' + (Num $m.Def.detPrice[$i]) + '|' + (Num $m.Def.iapYield[$i]) + '|' + (Num $m.Def.otherYield[$i]))
    }
    Write-Output ('INCOME|' + $id + '|P|COGS|R&D|S&M|G&A|OpIncome|Tax|NetIncome')
    foreach($x in $m.Rows){Write-Output('INCOME|' + $id + '|' + $x.P + '|' + (Num $x.COGS) + '|' + (Num $x.RD) + '|' + (Num $x.SM) + '|' + (Num $x.GA) + '|' + (Num $x.OpIncome) + '|' + (Num $x.Tax) + '|' + (Num $x.NetIncome))}
    Write-Output ('TERMINAL|' + $id + '|g=' + (Pct $m.Def.g) + '|Revenue11=' + (Num $m.TermRevenue) + '|NI11=' + (Num $m.TermNI) + '|DnA11=' + (Num $m.TermDna) + '|Capex11=' + (Num $m.TermCapex) + '|WCInv11=' + (Num $m.TermWc) + '|Reinvest11=' + (Num $m.TermReinv) + '|OCF11=' + (Num $m.TermOCF) + '|TV=' + (Num $m.TV))
    Write-Output ('TEST|' + $id + '|P|Status|Claims|DAU|CoreDAU|NlDAU|NlDauPct|PaidMauPct|BookingsCC|RevenueCC|OCF|SubjBookings|SubjRevenue|SubjGP|CoreSubBookings|DauDraw|BookDraw|Cause|Yield|O1Roll|O4Roll|O2P10')
    foreach($x in $m.Rows) {
        $o2=''
        if($x.P -eq 10){$o2=$m.O2Pass}
        Write-Output ('TEST|' + $id + '|' + $x.P + '|G|' + (Num $x.Claims) + '|' + (Num $x.DAU) + '|' + (Num $x.CoreDAU) + '|' + (Num $x.NlDAU) + '|' + (Pct $x.NlDauShare) + '|' + (Pct $x.PaidPen) + '|' + (Num $x.Bookings) + '|' + (Num $x.Revenue) + '|' + (Num $x.OwnerCash) + '|' + (Num $x.SubjectBookings) + '|' + (Num $x.SubjectRevenue) + '|' + (Num $x.SubjectGP) + '|' + (Num $x.CoreSubBookings) + '|' + (Pct $x.DauDraw) + '|' + (Pct $x.BookDraw) + '|' + $x.RivalCause + '|' + (Num $x.RealYield) + '|' + $x.O1RollPass + '|' + $x.O4RollPass + '|' + $o2)
    }
}
Write-Output ('SUMMARY|O5|Wind-down|PV_PRE_EVENT=' + (Num $o5Pv) + '|PV_RECOVERY=' + (Num $o5PvRecovery) + '|UNFLOORED=' + (Num $o5Unfloored) + '|UNFLOORED_PS=' + (Num $o5PerShare) + '|REPORTED_PS=' + (Num $o5Reported))
Write-Output ('DRIVER|O5|P1|MAU=' + (Num $o5Mau1) + '|Paid=' + (Num $o5Paid1) + '|ARPP=78.000|Sub=' + (Num $o5Sub1) + '|Ads=' + (Num $o5Ad1) + '|DET=' + (Num $o5Det1) + '|IAP=' + (Num $o5Iap1) + '|Other=' + (Num $o5Other1) + '|Revenue=' + (Num $o5Revenue1))
Write-Output ('TEST|O5|P1|Status=G|Claims=0|DAU=50.000|CoreDAU=47.500|NlDAU=2.500|PaidMauPct=8.00%|BookingsCC=950.534|RevenueCC=934.310|OCF=-120.000|NlShares=5%/3%/2%|Event=0')
Write-Output ('TEST|O5|P2|Status=L|Claims=700.000|DAU=15.000|CoreDAU=14.250|NlDAU=0.750|PaidMauPct=6.00%|BookingsCC=350.000|RevenueCC=400.000|OCF=-250.000|Event=1')
foreach($x in $o5Rows){Write-Output('SCHEDULE|O5|' + $x.P + '|' + $x.EndDate + '|Revenue=' + (Num $x.Revenue) + '|NI=' + (Num $x.NetIncome) + '|DnA=' + (Num $x.DnA) + '|Capex=' + (Num $x.Capex) + '|WCInv=' + (Num $x.WCInv) + '|OCF=' + (Num $x.OwnerCash) + '|Event=' + $x.Event + '|Claims=' + (Num $x.Claims))}

$scenario=[decimal]0
foreach($id in @('O1','O2','O3','O4')){$scenario += $defs[$id].prob*$models[$id].PerShare}
$scenario += $defs['O5'].prob*$o5Reported
Write-Output ('SCENARIO_VALUE|' + (Num $scenario))
$probSum=(D '0.15')+(D '0.46')+(D '0.27')+(D '0.11')+(D '0.01')
Write-Output ('PROB_SUM|' + $probSum)
