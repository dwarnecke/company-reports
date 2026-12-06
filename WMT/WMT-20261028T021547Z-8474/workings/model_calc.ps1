$ErrorActionPreference = 'Stop'

# All amounts are USD millions except per-share data and percentages.
$r = [decimal]0.0919
$shares = [decimal]7957.746241
$excessAssets = [decimal]4867
$baseUS = [decimal]492259
$baseIntl = [decimal]139776
$baseSams = [decimal]96431
$baseOther = [decimal]7374
$baseRevenue = $baseUS + $baseIntl + $baseSams + $baseOther
$initialLongAssets = [decimal]205211
$initialNwc = [decimal]-17964
$initialOtherOp = [decimal]-30072
$initialIc = $initialLongAssets + $initialNwc + $initialOtherOp
$debt = [decimal]57243

function D([string]$x) { return [decimal]$x }
function A([string]$x) { return $x.Split(',') | ForEach-Object { [decimal]$_ } }
function F([decimal]$x, [int]$n = 1) { return $x.ToString("N$n") }
function P([decimal]$x, [int]$n = 2) { return ($x * [decimal]100).ToString("N$n") + '%' }

$outcomes = @(
    @{
        Id='O1'; Name='Platform compounding'; Probability=D '0.280'; G=D '0.030'
        US=A '0.050,0.050,0.048,0.046,0.044,0.042,0.040,0.038,0.036,0.035'
        Intl=A '0.070,0.065,0.060,0.055,0.050,0.048,0.045,0.042,0.040,0.038'
        Sams=A '0.055,0.052,0.050,0.048,0.045,0.042,0.040,0.038,0.035,0.033'
        Other=A '0.140,0.120,0.100,0.090,0.080,0.070,0.060,0.055,0.050,0.045'
        Gross=A '0.244,0.245,0.246,0.247,0.248,0.249,0.250,0.251,0.2515,0.252'
        Op=A '0.0475,0.0485,0.0495,0.0505,0.0515,0.0520,0.0525,0.0530,0.0533,0.0535'
        Tax=A '0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240'
        Da=A '0.0210,0.0215,0.0220,0.0225,0.0230,0.0230,0.0228,0.0225,0.0222,0.0219'
        Capex=A '0.0400,0.0400,0.0380,0.0360,0.0340,0.0320,0.0310,0.0305,0.0303,0.0300'
        Wc=A '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010'
        OtherRe=A '0.0010,0.0010,0.0008,0.0008,0.0007,0.0007,0.0006,0.0006,0.0005,0.0005'
        Sbc=A '0.0045,0.0044,0.0043,0.0042,0.0041,0.0040,0.0039,0.0038,0.0037,0.0036'
        Interest=A '2900,2929,2958,2988,3018,3048,3078,3109,3140,3171'
        Nci=A '0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085'
        Ecom=A '0.200,0.180,0.160,0.140,0.120,0.105,0.090,0.080,0.070,0.065'
        Ads=A '0.300,0.260,0.220,0.180,0.150,0.120,0.100,0.085,0.075,0.070'
        Member=A '0.140,0.120,0.100,0.090,0.080,0.070,0.065,0.060,0.055,0.050'
        Market=A '0.350,0.300,0.250,0.210,0.180,0.150,0.120,0.100,0.085,0.075'
        Comp=A '0.045,0.044,0.042,0.040,0.038,0.036,0.034,0.032,0.030,0.029'
        Txn=A '0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023'
        Network=A '0,0,0,0,0,0,0,0,0,0'; Auto=A '1,1,1,1,1,1,1,1,1,1'; Identity=A '1,1,1,1,1,1,1,1,1,1'; Cost=A '0,0,0,0,0,0,0,0,0,0'; Capital=A '0,0,0,0,0,0,0,0,0,0'
    },
    @{
        Id='O2'; Name='Retail flywheel'; Probability=D '0.500'; G=D '0.025'
        US=A '0.040,0.040,0.038,0.036,0.035,0.034,0.033,0.032,0.031,0.030'
        Intl=A '0.050,0.048,0.045,0.042,0.040,0.038,0.036,0.034,0.032,0.030'
        Sams=A '0.045,0.043,0.041,0.039,0.037,0.035,0.034,0.033,0.032,0.030'
        Other=A '0.100,0.090,0.080,0.070,0.060,0.055,0.050,0.047,0.044,0.040'
        Gross=A '0.2425,0.2430,0.2435,0.2440,0.2442,0.2444,0.2446,0.2448,0.2449,0.2450'
        Op=A '0.0455,0.0458,0.0460,0.0462,0.0464,0.0465,0.0466,0.0468,0.0470,0.0472'
        Tax=A '0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240'
        Da=A '0.0210,0.0213,0.0215,0.0217,0.0218,0.0218,0.0217,0.0215,0.0212,0.0205'
        Capex=A '0.0400,0.0395,0.0390,0.0380,0.0370,0.0360,0.0350,0.0340,0.0335,0.0330'
        Wc=A '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010'
        OtherRe=A '0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005'
        Sbc=A '0.0046,0.0045,0.0045,0.0044,0.0044,0.0043,0.0043,0.0042,0.0041,0.0040'
        Interest=A '2900,2929,2958,2988,3018,3048,3078,3109,3140,3171'
        Nci=A '0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085'
        Ecom=A '0.180,0.155,0.130,0.110,0.095,0.080,0.070,0.060,0.052,0.045'
        Ads=A '0.250,0.210,0.170,0.140,0.115,0.095,0.080,0.065,0.055,0.048'
        Member=A '0.110,0.095,0.080,0.068,0.058,0.050,0.045,0.040,0.037,0.035'
        Market=A '0.280,0.230,0.190,0.155,0.125,0.100,0.085,0.070,0.058,0.050'
        Comp=A '0.037,0.036,0.034,0.032,0.031,0.030,0.029,0.028,0.027,0.026'
        Txn=A '0.028,0.027,0.026,0.025,0.024,0.023,0.022,0.021,0.020,0.020'
        Network=A '0,0,0,0,0,0,0,0,0,0'; Auto=A '1,1,1,1,1,1,1,1,1,1'; Identity=A '1,1,1,1,1,1,1,1,1,1'; Cost=A '0,0,0,0,0,0,0,0,0,0'; Capital=A '0,0,0,0,0,0,0,0,0,0'
    },
    @{
        Id='O3'; Name='Reinvestment squeeze'; Probability=D '0.160'; G=D '0.020'
        US=A '0.025,0.027,0.026,0.025,0.024,0.023,0.022,0.021,0.020,0.020'
        Intl=A '0.040,0.038,0.035,0.032,0.030,0.028,0.027,0.026,0.025,0.025'
        Sams=A '0.035,0.034,0.032,0.030,0.028,0.027,0.026,0.025,0.025,0.025'
        Other=A '0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.038,0.035,0.030'
        Gross=A '0.2390,0.2380,0.2370,0.2370,0.2375,0.2380,0.2385,0.2390,0.2395,0.2400'
        Op=A '0.0385,0.0370,0.0360,0.0360,0.0365,0.0370,0.0375,0.0380,0.0390,0.0400'
        Tax=A '0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240'
        Da=A '0.0210,0.0212,0.0215,0.0217,0.0218,0.0218,0.0216,0.0213,0.0208,0.0200'
        Capex=A '0.0400,0.0400,0.0400,0.0395,0.0390,0.0385,0.0380,0.0370,0.0360,0.0350'
        Wc=A '0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015'
        OtherRe=A '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010'
        Sbc=A '0.0048,0.0049,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050'
        Interest=A '3000,3030,3060,3091,3122,3153,3185,3217,3249,3281'
        Nci=A '0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085'
        Ecom=A '0.150,0.125,0.105,0.090,0.078,0.068,0.060,0.052,0.046,0.042'
        Ads=A '0.220,0.180,0.145,0.120,0.100,0.085,0.072,0.060,0.052,0.045'
        Member=A '0.090,0.078,0.068,0.060,0.052,0.047,0.042,0.038,0.034,0.030'
        Market=A '0.240,0.200,0.165,0.135,0.110,0.090,0.075,0.062,0.052,0.045'
        Comp=A '0.024,0.024,0.023,0.022,0.021,0.020,0.019,0.018,0.018,0.018'
        Txn=A '0.020,0.020,0.019,0.018,0.017,0.016,0.015,0.014,0.014,0.014'
        Network=A '0,0,0,0,0,0,0,0,0,0'; Auto=A '0,0,0,0,0,0,0,0,0,0'; Identity=A '1,1,1,1,1,1,1,1,1,1'; Cost=A '1,1,1,1,1,1,1,1,1,1'; Capital=A '0,0,0,0,0,0,0,0,0,0'
    },
    @{
        Id='O4'; Name='Channel erosion'; Probability=D '0.055'; G=D '0.005'
        US=A '0.010,0.008,0.005,0.000,-0.005,-0.008,-0.010,-0.010,-0.008,-0.005'
        Intl=A '0.020,0.015,0.010,0.005,0.000,-0.005,-0.010,-0.010,-0.008,-0.005'
        Sams=A '0.020,0.015,0.010,0.005,0.000,-0.003,-0.005,-0.005,-0.003,0.000'
        Other=A '0.040,0.030,0.020,0.010,0.000,-0.010,-0.020,-0.020,-0.010,0.000'
        Gross=A '0.2350,0.2320,0.2290,0.2260,0.2230,0.2210,0.2200,0.2220,0.2240,0.2250'
        Op=A '0.0290,0.0260,0.0230,0.0200,0.0180,0.0170,0.0170,0.0190,0.0220,0.0235'
        Tax=A '0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240,0.240'
        Da=A '0.0205,0.0200,0.0195,0.0190,0.0185,0.0180,0.0175,0.0175,0.0178,0.0180'
        Capex=A '0.0360,0.0340,0.0320,0.0300,0.0290,0.0280,0.0270,0.0270,0.0280,0.0280'
        Wc=A '0.0010,0.0008,0.0005,0.0000,-0.0005,-0.0005,-0.0005,-0.0005,0.0000,0.0005'
        OtherRe=A '0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030'
        Sbc=A '0.0050,0.0052,0.0054,0.0056,0.0058,0.0060,0.0060,0.0060,0.0058,0.0055'
        Interest=A '3200,3264,3329,3396,3464,3533,3604,3676,3750,3825'
        Nci=A '0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085,0.00085'
        Ecom=A '0.080,0.060,0.040,0.020,0.000,-0.010,-0.015,-0.020,-0.015,-0.010'
        Ads=A '0.120,0.090,0.060,0.030,0.000,-0.020,-0.030,-0.040,-0.030,-0.020'
        Member=A '0.060,0.040,0.020,0.000,-0.010,-0.020,-0.030,-0.040,-0.030,-0.020'
        Market=A '0.140,0.100,0.070,0.040,0.010,-0.010,-0.030,-0.050,-0.040,-0.030'
        Comp=A '0.008,0.006,0.003,0.000,-0.004,-0.007,-0.010,-0.012,-0.010,-0.006'
        Txn=A '0.005,0.004,0.002,0.000,-0.003,-0.006,-0.009,-0.011,-0.009,-0.006'
        Network=A '0,0,0,0,0,0,0,1,1,1'; Auto=A '0,0,0,0,0,0,0,0,0,0'; Identity=A '1,1,1,1,1,1,1,0,0,0'; Cost=A '1,1,1,1,1,1,1,1,1,1'; Capital=A '0,0,0,0,0,0,0,0,0,0'
    },
    @{
        Id='O5'; Name='Capital failure'; Probability=D '0.005'; G=D '0.000'
        US=A '0.020,-0.150,-1,-1,-1,-1,-1,-1,-1,-1'; Intl=A '0.020,-0.150,-1,-1,-1,-1,-1,-1,-1,-1'; Sams=A '0.020,-0.150,-1,-1,-1,-1,-1,-1,-1,-1'; Other=A '0.020,-0.150,-1,-1,-1,-1,-1,-1,-1,-1'
        Gross=A '0.235,0.200,0,0,0,0,0,0,0,0'; Op=A '0.025,0.000,0,0,0,0,0,0,0,0'; Tax=A '0.240,0.240,0,0,0,0,0,0,0,0'
        Da=A '0.020,0.018,0,0,0,0,0,0,0,0'; Capex=A '0.040,0.030,0,0,0,0,0,0,0,0'; Wc=A '0.003,0.005,0,0,0,0,0,0,0,0'; OtherRe=A '0.010,0.020,0,0,0,0,0,0,0,0'; Sbc=A '0.006,0.008,0,0,0,0,0,0,0,0'; Interest=A '4000,8000,0,0,0,0,0,0,0,0'; Nci=A '0.00085,0.00085,0,0,0,0,0,0,0,0'
        Ecom=A '0.100,-0.100,0,0,0,0,0,0,0,0'; Ads=A '0.150,-0.100,0,0,0,0,0,0,0,0'; Member=A '0.080,-0.100,0,0,0,0,0,0,0,0'; Market=A '0.180,-0.100,0,0,0,0,0,0,0,0'; Comp=A '0.015,-0.150,0,0,0,0,0,0,0,0'; Txn=A '0.010,-0.150,0,0,0,0,0,0,0,0'
        Network=A '0,1,0,0,0,0,0,0,0,0'; Auto=A '0,0,0,0,0,0,0,0,0,0'; Identity=A '1,0,0,0,0,0,0,0,0,0'; Cost=A '1,1,0,0,0,0,0,0,0,0'; Capital=A '0,1,1,1,1,1,1,1,1,1'
    }
)

function Build-Outcome($o) {
    $rows = @()
    $us=$baseUS; $intl=$baseIntl; $sams=$baseSams; $other=$baseOther
    $long=$initialLongAssets; $nwc=$initialNwc; $otherOp=$initialOtherOp
    $discount=[decimal]1; $pv=[decimal]0
    for($i=0; $i -lt 10; $i++) {
        $us=$us*([decimal]1+$o.US[$i]); $intl=$intl*([decimal]1+$o.Intl[$i]); $sams=$sams*([decimal]1+$o.Sams[$i]); $other=$other*([decimal]1+$o.Other[$i])
        $rev=$us+$intl+$sams+$other
        $priorRev=if($i -eq 0){$baseRevenue}else{$rows[$i-1].Revenue}
        $growth=if($priorRev -eq 0){[decimal]0}else{$rev/$priorRev-[decimal]1}
        $gp=$rev*$o.Gross[$i]; $oi=$rev*$o.Op[$i]; $sga=$gp-$oi
        $interest=$o.Interest[$i]; $pretax=$oi-$interest
        $tax=if($pretax -gt 0){$pretax*$o.Tax[$i]}else{[decimal]0}
        $consNi=$pretax-$tax; $nci=$rev*$o.Nci[$i]; $commonNi=$consNi-$nci
        $da=$rev*$o.Da[$i]; $capex=$rev*$o.Capex[$i]; $wc=$rev*$o.Wc[$i]; $otherRe=$rev*$o.OtherRe[$i]
        $owner=$commonNi+$da-$capex-$wc-$otherRe
        if($o.Id -eq 'O5' -and $i -eq 1){ $owner=[decimal]0 }
        if($o.Id -eq 'O5' -and $i -ge 2){ $owner=[decimal]0 }
        $reinvest=$capex-$da+$wc+$otherRe
        $long=$long+$capex-$da+$otherRe; $nwc=$nwc+$wc; $ic=$long+$nwc+$otherOp
        $nopat=$oi*([decimal]1-$o.Tax[$i])
        $discount=$discount*([decimal]1+$r); $pvCf=$owner/$discount; $pv=$pv+$pvCf
        $adMember=($o.Ads[$i]+$o.Member[$i])/[decimal]2
        $channelCount=0
        if($o.Comp[$i] -le 0 -and $o.Txn[$i] -le 0){$channelCount++}
        if($o.Ecom[$i] -le $growth){$channelCount++}
        if($adMember -le $growth){$channelCount++}
        if($o.Network[$i] -eq 1){$channelCount++}
        $channelObs=if($channelCount -ge 2){1}else{0}
        $platformGrowth=if($o.Ads[$i] -gt $growth -and $o.Member[$i] -gt $growth -and $o.Market[$i] -gt $growth){1}else{0}
        $rows += @{
            T=$i+1; End=(Get-Date '2026-10-27').AddYears($i+1).ToString('yyyy-MM-dd'); US=$us; Intl=$intl; Sams=$sams; Other=$other; Revenue=$rev; Growth=$growth
            GrossRate=$o.Gross[$i]; GrossProfit=$gp; Sga=$sga; Sbc=$rev*$o.Sbc[$i]; OpRate=$o.Op[$i]; OperatingIncome=$oi; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$o.Tax[$i]; ConsolidatedNi=$consNi; Nci=$nci; CommonNi=$commonNi
            Da=$da; Capex=$capex; Wc=$wc; OtherRe=$otherRe; Owner=$owner; OwnerMargin=if($rev -eq 0){[decimal]0}else{$owner/$rev}; Reinvest=$reinvest; Nopat=$nopat
            LongAssets=$long; Nwc=$nwc; OtherOp=$otherOp; Ic=$ic; Debt=$debt; OwnerCapital=$ic-$debt
            Ecom=$o.Ecom[$i]; Ads=$o.Ads[$i]; Member=$o.Member[$i]; Market=$o.Market[$i]; Comp=$o.Comp[$i]; Txn=$o.Txn[$i]; Network=$o.Network[$i]; Auto=$o.Auto[$i]; Identity=$o.Identity[$i]; Cost=$o.Cost[$i]; Capital=$o.Capital[$i]; ChannelObs=$channelObs; PlatformGrowth=$platformGrowth
            Discount=$discount; PvCf=$pvCf
        }
    }
    if($o.Id -eq 'O5') {
        # A zero-common-recovery capital event consumes the separately valued
        # investments; they are not an additional receipt to common holders.
        $terminal=[decimal]0; $pvTv=[decimal]0; $unfloored=$pv; $equity=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    } else {
        $terminal=$rows[9].Owner*([decimal]1+$o.G)/($r-$o.G); $pvTv=$terminal/$rows[9].Discount; $unfloored=$pv+$pvTv+$excessAssets; $equity=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    }
    $pre=$rows[6]
    $altPv=[decimal]0
    if($o.Id -eq 'O5'){$altEq=$equity}else{
        for($i=0;$i -lt 10;$i++){
            if($i -lt 7){$altOwner=$rows[$i].Owner}else{
                $altPretax=$rows[$i].Revenue*$pre.OpRate-$rows[$i].Interest
                $altTax=if($altPretax -gt 0){$altPretax*$pre.TaxRate}else{[decimal]0}
                $altNi=$altPretax-$altTax-$rows[$i].Revenue*$o.Nci[6]
                $altOwner=$altNi+$rows[$i].Revenue*$pre.Da/$pre.Revenue-$rows[$i].Revenue*$pre.Capex/$pre.Revenue-$rows[$i].Revenue*$pre.Wc/$pre.Revenue-$rows[$i].Revenue*$pre.OtherRe/$pre.Revenue
            }
            $altPv += $altOwner/$rows[$i].Discount
        }
        $altPretax10=$rows[9].Revenue*$pre.OpRate-$rows[9].Interest
        $altTax10=if($altPretax10 -gt 0){$altPretax10*$pre.TaxRate}else{[decimal]0}
        $altNi10=$altPretax10-$altTax10-$rows[9].Revenue*$o.Nci[6]
        $altOwner10=$altNi10+$rows[9].Revenue*$pre.Da/$pre.Revenue-$rows[9].Revenue*$pre.Capex/$pre.Revenue-$rows[9].Revenue*$pre.Wc/$pre.Revenue-$rows[9].Revenue*$pre.OtherRe/$pre.Revenue
        $altTv=$altOwner10*([decimal]1+$o.G)/($r-$o.G)/$rows[9].Discount
        $altEq=$altPv+$altTv+$excessAssets
        if($altEq -lt 0){$altEq=[decimal]0}
    }
    return @{Outcome=$o; Rows=$rows; PvCf=$pv; Terminal=$terminal; PvTv=$pvTv; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$shares; AltPerShare=$altEq/$shares}
}

function Value-At-Rate($m,[decimal]$rate) {
    $o=$m.Outcome; $factor=[decimal]1; $sum=[decimal]0
    foreach($row in $m.Rows){$factor=$factor*([decimal]1+$rate);$sum=$sum+$row.Owner/$factor}
    if($o.Id -ne 'O5'){$sum=$sum+$m.Rows[9].Owner*([decimal]1+$o.G)/($rate-$o.G)/$factor+$excessAssets}
    if($sum -lt 0){$sum=[decimal]0}
    return $sum/$shares
}

$models=@()
foreach($o in $outcomes){$models += Build-Outcome $o}

Write-Output 'MODEL CHECKS'
$prob=[decimal]0; $weighted=[decimal]0
foreach($m in $models){
    $prob += $m.Outcome.Probability; $weighted += $m.Outcome.Probability*$m.PerShare
    Write-Output ("{0} | PV CF {1} | terminal {2} | PV TV {3} | equity {4} | per share {5} | -100bp {6} | +100bp {7} | P7-ratio {8}" -f $m.Outcome.Id,(F $m.PvCf),(F $m.Terminal),(F $m.PvTv),(F $m.Equity),(F $m.PerShare 2),(F (Value-At-Rate $m (D '0.0819')) 2),(F (Value-At-Rate $m (D '0.1019')) 2),(F $m.AltPerShare 2))
}
Write-Output ("Probability {0}; weighted per share {1}" -f $prob,(F $weighted 2))

foreach($m in $models){
    $o=$m.Outcome
    Write-Output ''
    Write-Output ("### {0} {1}" -f $o.Id,$o.Name)
    Write-Output '|P|End|US|Intl|Sam|Other|Revenue|Growth|Gross profit|SG&A (SBC)|OI|Interest|Pretax|Tax|NI common|D&A|Capex|WC|Other reinv|Owner cash|OCF%|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9} ({10})|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|" -f $x.T,$x.End,(F $x.US),(F $x.Intl),(F $x.Sams),(F $x.Other),(F $x.Revenue),(P $x.Growth),(F $x.GrossProfit),(F $x.Sga),(F $x.Sbc),(F $x.OperatingIncome),(F $x.Interest),(F $x.Pretax),(F $x.Tax),(F $x.CommonNi),(F $x.Da),(F $x.Capex),(F $x.Wc),(F $x.OtherRe),(F $x.Owner),(P $x.OwnerMargin))
    }
    Write-Output '|P|Long op assets|Operating NWC|Other op net assets|Invested capital|Debt|Owner capital|Reinvestment|NOPAT|PV owner cash|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|" -f $x.T,(F $x.LongAssets),(F $x.Nwc),(F $x.OtherOp),(F $x.Ic),(F $x.Debt),(F $x.OwnerCapital),(F $x.Reinvest),(F $x.Nopat),(F $x.PvCf))}
    Write-Output '|P|Rev growth|US comp|Transactions|eCom|Ads|Membership|Marketplace|Platform growth pass|Automation pass|Identity pass|Network loss|Channel observation|Cost attribution|Capital event|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|" -f $x.T,(P $x.Growth),(P $x.Comp),(P $x.Txn),(P $x.Ecom),(P $x.Ads),(P $x.Member),(P $x.Market),$x.PlatformGrowth,$x.Auto,$x.Identity,$x.Network,$x.ChannelObs,$x.Cost,$x.Capital)}
    if($o.Id -ne 'O5'){
        $x=$m.Rows[9]; $terminalReRate=$x.Reinvest/$x.Nopat; $cashRonic=$o.G/$terminalReRate
        $nextNopat=$x.Nopat*([decimal]1+$o.G); $bsRonic=($nextNopat-$x.Nopat)/$x.Reinvest
        Write-Output ("Terminal | g {0} | reinvestment rate {1} | cash RONIC {2} | BS RONIC {3}" -f (P $o.G),(P $terminalReRate),(P $cashRonic),(P $bsRonic))
    }
}
