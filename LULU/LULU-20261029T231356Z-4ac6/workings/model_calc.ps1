param(
    [decimal]$R = 0.0925,
    [decimal]$ExcessCash = 389.737,
    [decimal]$Shares = 110.801432,
    [decimal]$TerminalRONIC123 = -1,
    [decimal]$TerminalGrowthOverride = -1,
    [decimal]$TerminalMultiple = -1,
    [int]$Horizon = 10
)

$ErrorActionPreference = 'Stop'
if ($TerminalRONIC123 -lt 0) { $TerminalRONIC123 = $R }
if ($Horizon -ne 5 -and $Horizon -ne 10) { throw 'Horizon must be 5 or 10.' }
[decimal]$StartAmericas = 7652.251
[decimal]$StartChina = 1879.290
[decimal]$StartROW = 1562.414
[decimal]$StartNWC = 647.987
[decimal]$StartFixed = 2381.537
$Dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function D([string]$x) { return [decimal]$x }

function New-Case {
    param(
        [string]$ID,[string]$Name,[decimal]$Prob,
        $AComp,$AStore,$CComp,$CStore,$RComp,$RStore,
        $Gross,$SGA,$DA,$CapexFirst6,$Other,$NWCPct,$SBC,$ASegMargin,$FullPrice,
        [decimal]$G,[decimal]$TerminalROIC
    )
    return @{
        ID=$ID;Name=$Name;Prob=$Prob;AComp=$AComp;AStore=$AStore;CComp=$CComp;CStore=$CStore;
        RComp=$RComp;RStore=$RStore;Gross=$Gross;SGA=$SGA;DA=$DA;CapexFirst6=$CapexFirst6;
        Other=$Other;NWCPct=$NWCPct;SBC=$SBC;ASegMargin=$ASegMargin;FullPrice=$FullPrice;
        G=$G;TerminalROIC=$TerminalROIC
    }
}

$Cases = @()
$Cases += New-Case 'O1' 'Product Renewal' (D '.30') `
 @((D '-.06'),(D '-.01'),(D '.025'),(D '.03'),(D '.035'),(D '.03'),(D '.03'),(D '.025'),(D '.022'),(D '.02')) `
 @((D '.011'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.01'),(D '.008'),(D '.005'),(D '.005')) `
 @((D '0'),(D '.04'),(D '.05'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.02')) `
 @((D '.04'),(D '.05'),(D '.05'),(D '.04'),(D '.04'),(D '.03'),(D '.025'),(D '.02'),(D '.015'),(D '.005')) `
 @((D '0'),(D '.03'),(D '.04'),(D '.04'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.02'),(D '.02')) `
 @((D '.05'),(D '.04'),(D '.04'),(D '.035'),(D '.03'),(D '.03'),(D '.025'),(D '.02'),(D '.015'),(D '.005')) `
 @((D '.555'),(D '.56'),(D '.568'),(D '.575'),(D '.58'),(D '.58'),(D '.578'),(D '.575'),(D '.572'),(D '.57')) `
 @((D '.41'),(D '.405'),(D '.398'),(D '.39'),(D '.385'),(D '.385'),(D '.387'),(D '.388'),(D '.389'),(D '.39')) `
 @((D '.052'),(D '.051'),(D '.05'),(D '.049'),(D '.048'),(D '.048'),(D '.047'),(D '.046'),(D '.045'),(D '.045')) `
 @((D '.06'),(D '.062'),(D '.065'),(D '.065'),(D '.065'),(D '.065')) `
 @((D '.007'),(D '.007'),(D '.007'),(D '.006'),(D '.006'),(D '.006'),(D '.0055'),(D '.005'),(D '.005'),(D '.005')) `
 @((D '.065'),(D '.065'),(D '.065'),(D '.065'),(D '.065'),(D '.065'),(D '.065'),(D '.065'),(D '.065'),(D '.065')) `
 @((D '.01'),(D '.0095'),(D '.009'),(D '.0085'),(D '.008'),(D '.008'),(D '.008'),(D '.008'),(D '.008'),(D '.008')) `
 @((D '.29'),(D '.30'),(D '.315'),(D '.32'),(D '.33'),(D '.335'),(D '.335'),(D '.33'),(D '.325'),(D '.325')) `
 @(0,0,0,1,1,1,1,1,1,1) (D '.025') $TerminalRONIC123

$Cases += New-Case 'O2' 'Global Rebalance' (D '.25') `
 @((D '-.07'),(D '-.04'),(D '-.02'),(D '-.01'),(D '0'),(D '0'),(D '0'),(D '.005'),(D '.01'),(D '.01')) `
 @((D '.01'),(D '.01'),(D '.008'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '0'),(D '0')) `
 @((D '.02'),(D '.04'),(D '.05'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.02')) `
 @((D '.06'),(D '.06'),(D '.06'),(D '.05'),(D '.05'),(D '.04'),(D '.04'),(D '.03'),(D '.02'),(D '.005')) `
 @((D '.01'),(D '.03'),(D '.04'),(D '.04'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.02'),(D '.02')) `
 @((D '.06'),(D '.05'),(D '.05'),(D '.05'),(D '.04'),(D '.04'),(D '.03'),(D '.025'),(D '.02'),(D '.005')) `
 @((D '.553'),(D '.555'),(D '.558'),(D '.562'),(D '.565'),(D '.565'),(D '.564'),(D '.563'),(D '.561'),(D '.56')) `
 @((D '.42'),(D '.415'),(D '.41'),(D '.405'),(D '.40'),(D '.398'),(D '.397'),(D '.396'),(D '.395'),(D '.395')) `
 @((D '.052'),(D '.052'),(D '.051'),(D '.05'),(D '.049'),(D '.049'),(D '.048'),(D '.048'),(D '.047'),(D '.047')) `
 @((D '.06'),(D '.065'),(D '.068'),(D '.068'),(D '.065'),(D '.063')) `
 @((D '.007'),(D '.007'),(D '.007'),(D '.0065'),(D '.006'),(D '.006'),(D '.0055'),(D '.005'),(D '.005'),(D '.005')) `
 @((D '.07'),(D '.07'),(D '.07'),(D '.07'),(D '.07'),(D '.07'),(D '.07'),(D '.07'),(D '.07'),(D '.07')) `
 @((D '.01'),(D '.01'),(D '.0095'),(D '.009'),(D '.009'),(D '.009'),(D '.009'),(D '.009'),(D '.009'),(D '.009')) `
 @((D '.28'),(D '.285'),(D '.29'),(D '.295'),(D '.30'),(D '.30'),(D '.305'),(D '.305'),(D '.31'),(D '.31')) `
 @(0,0,0,0,0,0,0,0,0,0) (D '.025') $TerminalRONIC123

$Cases += New-Case 'O3' 'Managed Maturity' (D '.27') `
 @((D '-.06'),(D '-.02'),(D '0'),(D '.01'),(D '.01'),(D '.012'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) `
 @((D '.01'),(D '.008'),(D '.005'),(D '.005'),(D '.005'),(D '.003'),(D '0'),(D '0'),(D '0'),(D '0')) `
 @((D '0'),(D '.02'),(D '.03'),(D '.03'),(D '.03'),(D '.025'),(D '.02'),(D '.02'),(D '.015'),(D '.015')) `
 @((D '.04'),(D '.04'),(D '.03'),(D '.03'),(D '.025'),(D '.02'),(D '.015'),(D '.01'),(D '.005'),(D '.005')) `
 @((D '0'),(D '.02'),(D '.03'),(D '.03'),(D '.025'),(D '.025'),(D '.02'),(D '.015'),(D '.015'),(D '.015')) `
 @((D '.05'),(D '.04'),(D '.03'),(D '.025'),(D '.02'),(D '.015'),(D '.01'),(D '.005'),(D '.005'),(D '0')) `
 @((D '.55'),(D '.55'),(D '.552'),(D '.555'),(D '.555'),(D '.554'),(D '.553'),(D '.552'),(D '.551'),(D '.55')) `
 @((D '.42'),(D '.415'),(D '.41'),(D '.408'),(D '.405'),(D '.405'),(D '.405'),(D '.405'),(D '.405'),(D '.405')) `
 @((D '.052'),(D '.05'),(D '.048'),(D '.047'),(D '.046'),(D '.045'),(D '.045'),(D '.045'),(D '.045'),(D '.045')) `
 @((D '.055'),(D '.05'),(D '.048'),(D '.046'),(D '.045'),(D '.045')) `
 @((D '.006'),(D '.006'),(D '.0055'),(D '.005'),(D '.005'),(D '.0045'),(D '.0045'),(D '.004'),(D '.004'),(D '.004')) `
 @((D '.065'),(D '.065'),(D '.064'),(D '.063'),(D '.062'),(D '.061'),(D '.06'),(D '.06'),(D '.06'),(D '.06')) `
 @((D '.009'),(D '.009'),(D '.0085'),(D '.008'),(D '.0075'),(D '.0075'),(D '.007'),(D '.007'),(D '.007'),(D '.007')) `
 @((D '.28'),(D '.285'),(D '.29'),(D '.295'),(D '.30'),(D '.30'),(D '.305'),(D '.305'),(D '.31'),(D '.31')) `
 @(0,0,0,0,0,0,0,0,0,0) (D '.02') $TerminalRONIC123

$Cases += New-Case 'O4' 'Brand Erosion' (D '.17') `
 @((D '-.10'),(D '-.07'),(D '-.05'),(D '-.04'),(D '-.03'),(D '-.025'),(D '-.02'),(D '-.015'),(D '-.01'),(D '-.01')) `
 @((D '.005'),(D '0'),(D '-.005'),(D '-.01'),(D '-.01'),(D '-.01'),(D '-.01'),(D '-.01'),(D '-.005'),(D '0')) `
 @((D '-.02'),(D '-.02'),(D '-.01'),(D '0'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01'),(D '.01')) `
 @((D '.03'),(D '.02'),(D '.01'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
 @((D '0'),(D '-.01'),(D '-.01'),(D '0'),(D '0'),(D '0'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) `
 @((D '.02'),(D '.01'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
 @((D '.535'),(D '.525'),(D '.515'),(D '.51'),(D '.505'),(D '.50'),(D '.50'),(D '.50'),(D '.50'),(D '.50')) `
 @((D '.44'),(D '.44'),(D '.44'),(D '.435'),(D '.43'),(D '.43'),(D '.43'),(D '.43'),(D '.43'),(D '.43')) `
 @((D '.053'),(D '.052'),(D '.05'),(D '.048'),(D '.045'),(D '.042'),(D '.04'),(D '.038'),(D '.036'),(D '.035')) `
 @((D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.025')) `
 @((D '.004'),(D '.004'),(D '.0035'),(D '.0035'),(D '.003'),(D '.003'),(D '.003'),(D '.0025'),(D '.0025'),(D '.0025')) `
 @((D '.08'),(D '.09'),(D '.08'),(D '.07'),(D '.065'),(D '.06'),(D '.055'),(D '.055'),(D '.055'),(D '.055')) `
 @((D '.008'),(D '.0075'),(D '.007'),(D '.0065'),(D '.006'),(D '.006'),(D '.0055'),(D '.005'),(D '.005'),(D '.005')) `
 @((D '.25'),(D '.22'),(D '.20'),(D '.18'),(D '.16'),(D '.14'),(D '.12'),(D '.10'),(D '.09'),(D '.08')) `
 @(0,0,0,0,0,0,0,0,0,0) (D '.01') (D '.08')

if ($TerminalGrowthOverride -ge 0) {
    foreach ($case in $Cases) { $case.G = $TerminalGrowthOverride }
}

function Run-Case($C) {
    [decimal[]]$Amer = @(); [decimal[]]$China = @(); [decimal[]]$ROW = @(); [decimal[]]$Revenue = @()
    [decimal]$a=$StartAmericas; [decimal]$chinaVal=$StartChina; [decimal]$w=$StartROW
    for($i=0;$i -lt 10;$i++) {
        $a=$a*(1+$C.AComp[$i])*(1+$C.AStore[$i])
        $chinaVal=$chinaVal*(1+$C.CComp[$i])*(1+$C.CStore[$i])
        $w=$w*(1+$C.RComp[$i])*(1+$C.RStore[$i])
        $Amer += $a; $China += $chinaVal; $ROW += $w; $Revenue += ($a+$chinaVal+$w)
    }
    [decimal[]]$OpMargin=@();[decimal[]]$NI=@();[decimal[]]$CapexPct=@()
    for($i=0;$i -lt 10;$i++) { $OpMargin += ($C.Gross[$i]-$C.SGA[$i]); $NI += ($Revenue[$i]*($C.Gross[$i]-$C.SGA[$i])*(D '.70')) }
    [decimal[]]$NWC=@();[decimal[]]$WCI=@();[decimal]$priorNWC=$StartNWC
    for($i=0;$i -lt 10;$i++) { [decimal]$n=$Revenue[$i]*$C.NWCPct[$i]; $NWC += $n; $WCI += ($n-$priorNWC); $priorNWC=$n }
    [decimal]$req10=$NI[9]*$C.G/$C.TerminalROIC
    [decimal]$targetCapex10Pct=(($Revenue[9]*$C.DA[9])-$WCI[9]-($Revenue[9]*$C.Other[9])+$req10)/$Revenue[9]
    for($i=0;$i -lt 6;$i++) { $CapexPct += $C.CapexFirst6[$i] }
    [decimal]$cp6=$C.CapexFirst6[5]
    for($i=7;$i -le 10;$i++) { [decimal]$frac=(D "$($i-6)")/(D '4'); $CapexPct += ($cp6+($targetCapex10Pct-$cp6)*$frac) }

    [decimal[]]$GrossProfitAmt=@();[decimal[]]$SGAAmt=@();[decimal[]]$OpIncomeAmt=@();[decimal[]]$TaxAmt=@();[decimal[]]$DAAmt=@();[decimal[]]$CapexAmt=@();[decimal[]]$OtherAmt=@();[decimal[]]$OCFAmt=@();[decimal[]]$SBCAmt=@();[decimal[]]$FixedAmt=@();[decimal[]]$ICAmt=@();[decimal[]]$CumOCFAmt=@()
    [decimal]$priorFixed=$StartFixed;[decimal]$cum=0
    for($i=0;$i -lt 10;$i++) {
        [decimal]$gp=$Revenue[$i]*$C.Gross[$i];[decimal]$sg=$Revenue[$i]*$C.SGA[$i];[decimal]$op=$gp-$sg
        [decimal]$tx=$op*(D '.30');[decimal]$daVal=$Revenue[$i]*$C.DA[$i];[decimal]$cx=$Revenue[$i]*$CapexPct[$i];[decimal]$ot=$Revenue[$i]*$C.Other[$i]
        [decimal]$flow=$NI[$i]+$daVal-$cx-$WCI[$i]-$ot
        [decimal]$fa=$priorFixed+$cx+$ot-$daVal;[decimal]$icVal=$fa+$NWC[$i];$cum=$cum+$flow
        $GrossProfitAmt += $gp;$SGAAmt += $sg;$OpIncomeAmt += $op;$TaxAmt += $tx;$DAAmt += $daVal;$CapexAmt += $cx;$OtherAmt += $ot;$OCFAmt += $flow;$SBCAmt += ($Revenue[$i]*$C.SBC[$i]);$FixedAmt += $fa;$ICAmt += $icVal;$CumOCFAmt += $cum;$priorFixed=$fa
    }

    [decimal]$rev11=$Revenue[9]*(1+$C.G);[decimal]$ni11=$NI[9]*(1+$C.G);[decimal]$terminalReinv11=$ni11*$C.G/$C.TerminalROIC;[decimal]$ocf11=$ni11-$terminalReinv11
    [decimal]$da11=$rev11*$C.DA[9];[decimal]$nwc11=$rev11*$C.NWCPct[9];[decimal]$wci11=$nwc11-$NWC[9];[decimal]$other11=$rev11*$C.Other[9];[decimal]$capex11=$da11-$wci11-$other11+$terminalReinv11
    [decimal]$tv=0
    [decimal]$disc=1;[decimal]$pvFlows=0
    for($i=0;$i -lt $Horizon;$i++) { $disc=$disc*(1+$R);$pvFlows=$pvFlows+$OCFAmt[$i]/$disc }
    if ($TerminalMultiple -gt 0) {
        $tv=$OCFAmt[$Horizon-1]*$TerminalMultiple
    } elseif ($Horizon -eq 10) {
        $tv=$ocf11/($R-$C.G)
    } else {
        $tv=$OCFAmt[5]/($R-$C.G)
    }
    [decimal]$pvTV=$tv/$disc;[decimal]$equity=$pvFlows+$pvTV+$ExcessCash;[decimal]$perShare=$equity/$Shares

    [decimal]$ic11=$ICAmt[9]+($NI[9]*$C.G/$C.TerminalROIC);[decimal]$bsROIC=($ni11-$NI[9])/($ic11-$ICAmt[9])
    [decimal]$rr=$terminalReinv11/$ni11

    # Sensitivity holding every P6 operating/reinvestment ratio through P7-P11.
    [decimal]$opPct6=$C.Gross[5]-$C.SGA[5];[decimal]$dfpf=1;[decimal]$pvpf=0;[decimal]$priorNWCPF=$StartNWC
    for($i=0;$i -lt 10;$i++) {
        $dfpf=$dfpf*(1+$R)
        if($i -lt 6) {
            $pvpf=$pvpf+$OCFAmt[$i]/$dfpf
            $priorNWCPF=$NWC[$i]
        } else {
            [decimal]$nwcpf=$Revenue[$i]*$C.NWCPct[5];[decimal]$wcipf=$nwcpf-$priorNWCPF
            [decimal]$nipf=$Revenue[$i]*$opPct6*(D '.70');[decimal]$dapf=$Revenue[$i]*$C.DA[5]
            [decimal]$capexpf=$Revenue[$i]*$C.CapexFirst6[5];[decimal]$otherpf=$Revenue[$i]*$C.Other[5]
            [decimal]$ocfpf=$nipf+$dapf-$capexpf-$wcipf-$otherpf
            $pvpf=$pvpf+$ocfpf/$dfpf;$priorNWCPF=$nwcpf
        }
    }
    [decimal]$rev11pf=$Revenue[9]*(1+$C.G);[decimal]$ni11pf=$rev11pf*$opPct6*(D '.70')
    [decimal]$da11pf=$rev11pf*$C.DA[5];[decimal]$capex11pf=$rev11pf*$C.CapexFirst6[5];[decimal]$nwc11pf=$rev11pf*$C.NWCPct[5];[decimal]$other11pf=$rev11pf*$C.Other[5]
    [decimal]$reinvpf=$capex11pf-$da11pf+($nwc11pf-$priorNWCPF)+$other11pf;[decimal]$ocf11pf=$ni11pf-$reinvpf;[decimal]$tvpf=$ocf11pf/($R-$C.G);[decimal]$perSharePF=($pvpf+$tvpf/$dfpf+$ExcessCash)/$Shares

    [decimal[]]$RateValues=@()
    foreach($rate in @(($R-(D '.01')),$R,($R+(D '.01')))) {
        [decimal]$df=1;[decimal]$pv=0
        for($i=0;$i -lt 10;$i++){ $df=$df*(1+$rate);$pv=$pv+$OCFAmt[$i]/$df }
        [decimal]$tvr=$ocf11/($rate-$C.G);[decimal]$eq=$pv+$tvr/$df+$ExcessCash;$RateValues += ($eq/$Shares)
    }
    return @{Case=$C;Amer=$Amer;China=$China;ROW=$ROW;Revenue=$Revenue;GrossProfit=$GrossProfitAmt;SGA=$SGAAmt;OpMargin=$OpMargin;OpIncome=$OpIncomeAmt;Tax=$TaxAmt;NI=$NI;DA=$DAAmt;Capex=$CapexAmt;CapexPct=$CapexPct;WCI=$WCI;Other=$OtherAmt;OCF=$OCFAmt;SBC=$SBCAmt;NWC=$NWC;Fixed=$FixedAmt;IC=$ICAmt;CumOCF=$CumOCFAmt;PVFlows=$pvFlows;TV=$tv;PVTV=$pvTV;Equity=$equity;PerShare=$perShare;PerSharePF=$perSharePF;RateValues=$RateValues;RR=$rr;BSROIC=$bsROIC;OCF11=$ocf11;NI11=$ni11;Rev11=$rev11;DA11=$da11;Capex11=$capex11;WCI11=$wci11;Other11=$other11;TerminalReinv11=$terminalReinv11;TargetCapex10Pct=$targetCapex10Pct}
}

function Run-Distress {
    [decimal[]]$ac=@((D '-.15'),(D '-.20'),(D '-.25'),(D '-.30'))
    [decimal[]]$ast=@((D '0'),(D '-.05'),(D '-.10'),(D '-.20'))
    [decimal[]]$cc=@((D '-.08'),(D '-.15'),(D '-.20'),(D '-.25'))
    [decimal[]]$cst=@((D '0'),(D '-.05'),(D '-.10'),(D '-.20'))
    [decimal[]]$rc=@((D '-.05'),(D '-.10'),(D '-.15'),(D '-.20'))
    [decimal[]]$rst=@((D '0'),(D '-.05'),(D '-.10'),(D '-.20'))
    [decimal[]]$gm=@((D '.51'),(D '.46'),(D '.40'),(D '.30'))
    [decimal[]]$sg=@((D '.48'),(D '.50'),(D '.52'),(D '.55'))
    [decimal[]]$dap=@((D '.052'),(D '.05'),(D '.045'),(D '.035'))
    [decimal[]]$cxp=@((D '.03'),(D '.015'),(D '.005'),(D '0'))
    [decimal[]]$otp=@((D '.002'),(D '.001'),(D '0'),(D '0'))
    [decimal[]]$np=@((D '.10'),(D '.12'),(D '.08'),(D '.08'))
    [decimal[]]$sbcp=@((D '.008'),(D '.006'),(D '.004'),(D '.002'))
    [decimal[]]$Amer=@();[decimal[]]$China=@();[decimal[]]$ROW=@();[decimal[]]$Revenue=@();[decimal[]]$GrossProfitAmt=@();[decimal[]]$SGAAmt=@();[decimal[]]$OpIncomeAmt=@();[decimal[]]$TaxAmt=@();[decimal[]]$OpMargin=@();[decimal[]]$NIAmt=@();[decimal[]]$DAAmt=@();[decimal[]]$CapexAmt=@();[decimal[]]$WCI=@();[decimal[]]$OtherAmt=@();[decimal[]]$OCFAmt=@();[decimal[]]$SBCAmt=@();[decimal[]]$NWC=@();[decimal[]]$FixedAmt=@();[decimal[]]$ICAmt=@();[decimal[]]$CumOCFAmt=@()
    [decimal]$a=$StartAmericas;[decimal]$c=$StartChina;[decimal]$w=$StartROW;[decimal]$pn=$StartNWC;[decimal]$pf=$StartFixed;[decimal]$cum=0
    for($i=0;$i -lt 4;$i++){
        $a=$a*(1+$ac[$i])*(1+$ast[$i]);$c=$c*(1+$cc[$i])*(1+$cst[$i]);$w=$w*(1+$rc[$i])*(1+$rst[$i]);[decimal]$rev=$a+$c+$w;[decimal]$opm=$gm[$i]-$sg[$i];[decimal]$op=$rev*$opm;[decimal]$tax=0;if($op -gt 0){$tax=$op*(D '.30')};[decimal]$ni=$op-$tax;[decimal]$da=$rev*$dap[$i];[decimal]$cx=$rev*$cxp[$i];[decimal]$ot=$rev*$otp[$i];[decimal]$nw=$rev*$np[$i];[decimal]$wi=$nw-$pn;[decimal]$flow=$ni+$da-$cx-$wi-$ot;[decimal]$fa=$pf+$cx+$ot-$da;[decimal]$ic=$fa+$nw;$cum=$cum+$flow
        $Amer+=$a;$China+=$c;$ROW+=$w;$Revenue+=$rev;$GrossProfitAmt+=($rev*$gm[$i]);$SGAAmt+=($rev*$sg[$i]);$OpIncomeAmt+=$op;$TaxAmt+=$tax;$OpMargin+=$opm;$NIAmt+=$ni;$DAAmt+=$da;$CapexAmt+=$cx;$WCI+=$wi;$OtherAmt+=$ot;$OCFAmt+=$flow;$SBCAmt+=($rev*$sbcp[$i]);$NWC+=$nw;$FixedAmt+=$fa;$ICAmt+=$ic;$CumOCFAmt+=$cum;$pn=$nw;$pf=$fa
    }
    [decimal]$df=1;[decimal]$pv=0;for($i=0;$i -lt 4;$i++){$df=$df*(1+$R);$pv=$pv+$OCFAmt[$i]/$df};[decimal]$unfloored=$pv+$ExcessCash;[decimal]$floored=0;if($unfloored -gt 0){$floored=$unfloored};[decimal]$ps=$floored/$Shares
    [decimal[]]$rates=@();foreach($rate in @(($R-(D '.01')),$R,($R+(D '.01')))){[decimal]$d=1;[decimal]$p=0;for($i=0;$i -lt 4;$i++){$d=$d*(1+$rate);$p=$p+$OCFAmt[$i]/$d};[decimal]$e=$p+$ExcessCash;if($e -lt 0){$e=0};$rates+=($e/$Shares)}
    return @{ID='O5';Name='Solvency Event';Prob=(D '.01');AComp=$ac;AStore=$ast;CComp=$cc;CStore=$cst;RComp=$rc;RStore=$rst;Gross=$gm;SGAPct=$sg;Amer=$Amer;China=$China;ROW=$ROW;Revenue=$Revenue;GrossProfit=$GrossProfitAmt;SGA=$SGAAmt;OpIncome=$OpIncomeAmt;Tax=$TaxAmt;OpMargin=$OpMargin;NI=$NIAmt;DA=$DAAmt;Capex=$CapexAmt;WCI=$WCI;Other=$OtherAmt;OCF=$OCFAmt;SBC=$SBCAmt;NWC=$NWC;Fixed=$FixedAmt;IC=$ICAmt;CumOCF=$CumOCFAmt;PVFlows=$pv;Unfloored=$unfloored;Equity=$floored;PerShare=$ps;RateValues=$rates}
}

$Results=@()
foreach($case in $Cases){$Results += ,(Run-Case $case)}
$Distress=Run-Distress

foreach($x in $Results){
    Write-Output ("CASE|{0}|{1}|PROB|{2}|VALUE|{3:N4}|PVFLOWS|{4:N3}|PVTV|{5:N3}|EQUITY|{6:N3}|PFSENS|{7:N4}|RR|{8:P4}|BSROIC|{9:P4}|CAPEX10PCT|{10:P4}|RATEVALUES|{11:N4},{12:N4},{13:N4}" -f $x.Case.ID,$x.Case.Name,$x.Case.Prob,$x.PerShare,$x.PVFlows,$x.PVTV,$x.Equity,$x.PerSharePF,$x.RR,$x.BSROIC,$x.TargetCapex10Pct,$x.RateValues[0],$x.RateValues[1],$x.RateValues[2])
    for($i=0;$i -lt 10;$i++){
        Write-Output ("ROW|{0}|P{1}|{2}|A|{3:N3}|C|{4:N3}|R|{5:N3}|REV|{6:N3}|GM|{7:P2}|GP|{8:N3}|SGAPCT|{9:P2}|SGA|{10:N3}|OPM|{11:P2}|OPINC|{12:N3}|TAX|{13:N3}|NI|{14:N3}|DA|{15:N3}|CAPEX|{16:N3}|WCI|{17:N3}|OTHER|{18:N3}|OCF|{19:N3}|SBC|{20:N3}|NWC|{21:N3}|FIXED|{22:N3}|IC|{23:N3}|CUMOCF|{24:N3}|ACOMP|{25:P2}|ASTORE|{26:P2}|CCOMP|{27:P2}|CSTORE|{28:P2}|RCOMP|{29:P2}|RSTORE|{30:P2}|ASEGM|{31:P2}|FULL|{32}" -f $x.Case.ID,($i+1),$Dates[$i],$x.Amer[$i],$x.China[$i],$x.ROW[$i],$x.Revenue[$i],$x.Case.Gross[$i],$x.GrossProfit[$i],$x.Case.SGA[$i],$x.SGA[$i],$x.OpMargin[$i],$x.OpIncome[$i],$x.Tax[$i],$x.NI[$i],$x.DA[$i],$x.Capex[$i],$x.WCI[$i],$x.Other[$i],$x.OCF[$i],$x.SBC[$i],$x.NWC[$i],$x.Fixed[$i],$x.IC[$i],$x.CumOCF[$i],$x.Case.AComp[$i],$x.Case.AStore[$i],$x.Case.CComp[$i],$x.Case.CStore[$i],$x.Case.RComp[$i],$x.Case.RStore[$i],$x.Case.ASegMargin[$i],$x.Case.FullPrice[$i])
    }
    [decimal]$priorA=$StartAmericas;[decimal]$priorC=$StartChina;[decimal]$priorR=$StartROW;[decimal]$priorIntl=$StartChina+$StartROW;[decimal]$intlGrowthSum=0;[int]$downStreak=0
    for($i=0;$i -lt 10;$i++){
        [decimal]$globalComp=($priorA*$x.Case.AComp[$i]+$priorC*$x.Case.CComp[$i]+$priorR*$x.Case.RComp[$i])/($priorA+$priorC+$priorR)
        [decimal]$intl=$x.China[$i]+$x.ROW[$i];[decimal]$intlShare=$intl/$x.Revenue[$i];[decimal]$intlGrowth=$intl/$priorIntl-1;$intlGrowthSum=$intlGrowthSum+$intlGrowth;[decimal]$intlAvg=$intlGrowthSum/(D "$($i+1)")
        [decimal]$ocm=$x.OCF[$i]/$x.Revenue[$i];[decimal]$ocm2=$ocm;if($i -gt 0){$ocm2=($x.OCF[$i]+$x.OCF[$i-1])/($x.Revenue[$i]+$x.Revenue[$i-1])}
        [int]$triad=0;if(($x.Case.AComp[$i] -ge (D '.02')) -and ($x.Case.ASegMargin[$i] -ge (D '.32')) -and ($x.Case.FullPrice[$i] -eq 1)){$triad=1}
        [int]$twoconsec=0;if(($i -gt 0) -and ($triad -eq 1)){[int]$priorTriad=0;if(($x.Case.AComp[$i-1] -ge (D '.02')) -and ($x.Case.ASegMargin[$i-1] -ge (D '.32')) -and ($x.Case.FullPrice[$i-1] -eq 1)){$priorTriad=1};if($priorTriad -eq 1){$twoconsec=1}}
        [int]$intl40=0;if($intlShare -ge (D '.40')){$intl40=1};[int]$intl6=0;if($intlAvg -ge (D '.06')){$intl6=1};[int]$ocm8=0;if($ocm2 -ge (D '.08')){$ocm8=1}
        if(($x.Case.AComp[$i] -le 0) -and ($globalComp -le 0)){$downStreak=$downStreak+1}else{$downStreak=0};[int]$weakMargin=0;if(($ocm2 -le (D '.07')) -or ($x.OpMargin[$i] -le (D '.12'))){$weakMargin=1};[int]$impair=0;if(($x.Case.ID -eq 'O4') -and ($i -ge 8)){$impair=1}
        Write-Output ("TEST|{0}|P{1}|INTLSHARE|{2:P2}|INTLAVG|{3:P2}|OCM|{4:P2}|OCM2|{5:P2}|GLOBALCOMP|{6:P2}|TRIAD|{7}|TWO|{8}|INTL40|{9}|INTL6|{10}|OCM8|{11}|DOWNSTREAK|{12}|WEAKMARGIN|{13}|IMPAIR|{14}" -f $x.Case.ID,($i+1),$intlShare,$intlAvg,$ocm,$ocm2,$globalComp,$triad,$twoconsec,$intl40,$intl6,$ocm8,$downStreak,$weakMargin,$impair)
        $priorA=$x.Amer[$i];$priorC=$x.China[$i];$priorR=$x.ROW[$i];$priorIntl=$intl
    }
    Write-Output ("TERMINAL|{0}|REV11|{1:N3}|NI11|{2:N3}|DA11|{3:N3}|CAPEX11|{4:N3}|WCI11|{5:N3}|OTHER11|{6:N3}|REINV11|{7:N3}|OCF11|{8:N3}|TV|{9:N3}" -f $x.Case.ID,$x.Rev11,$x.NI11,$x.DA11,$x.Capex11,$x.WCI11,$x.Other11,$x.TerminalReinv11,$x.OCF11,$x.TV)
}

Write-Output ("CASE|O5|Solvency Event|PROB|{0}|VALUE|{1:N4}|PVFLOWS|{2:N3}|UNFLOORED|{3:N3}|EQUITY|{4:N3}|RATEVALUES|{5:N4},{6:N4},{7:N4}" -f $Distress.Prob,$Distress.PerShare,$Distress.PVFlows,$Distress.Unfloored,$Distress.Equity,$Distress.RateValues[0],$Distress.RateValues[1],$Distress.RateValues[2])
for($i=0;$i -lt 4;$i++){Write-Output ("ROW|O5|P{0}|{1}|A|{2:N3}|C|{3:N3}|R|{4:N3}|REV|{5:N3}|GM|{6:P2}|GP|{7:N3}|SGAPCT|{8:P2}|SGA|{9:N3}|OPM|{10:P2}|OPINC|{11:N3}|TAX|{12:N3}|NI|{13:N3}|DA|{14:N3}|CAPEX|{15:N3}|WCI|{16:N3}|OTHER|{17:N3}|OCF|{18:N3}|SBC|{19:N3}|NWC|{20:N3}|FIXED|{21:N3}|IC|{22:N3}|CUMOCF|{23:N3}|ACOMP|{24:P2}|ASTORE|{25:P2}|CCOMP|{26:P2}|CSTORE|{27:P2}|RCOMP|{28:P2}|RSTORE|{29:P2}" -f ($i+1),$Dates[$i],$Distress.Amer[$i],$Distress.China[$i],$Distress.ROW[$i],$Distress.Revenue[$i],$Distress.Gross[$i],$Distress.GrossProfit[$i],$Distress.SGAPct[$i],$Distress.SGA[$i],$Distress.OpMargin[$i],$Distress.OpIncome[$i],$Distress.Tax[$i],$Distress.NI[$i],$Distress.DA[$i],$Distress.Capex[$i],$Distress.WCI[$i],$Distress.Other[$i],$Distress.OCF[$i],$Distress.SBC[$i],$Distress.NWC[$i],$Distress.Fixed[$i],$Distress.IC[$i],$Distress.CumOCF[$i],$Distress.AComp[$i],$Distress.AStore[$i],$Distress.CComp[$i],$Distress.CStore[$i],$Distress.RComp[$i],$Distress.RStore[$i])}

[decimal]$weighted=0
foreach($x in $Results){$weighted=$weighted+$x.Case.Prob*$x.PerShare}
$weighted=$weighted+$Distress.Prob*$Distress.PerShare
Write-Output ("WEIGHTED|{0:N4}" -f $weighted)
