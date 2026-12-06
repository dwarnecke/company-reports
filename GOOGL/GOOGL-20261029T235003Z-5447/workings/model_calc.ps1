param(
    [string]$Mode = "Summary",
    [string]$Outcome = "O1"
)

$ErrorActionPreference = "Stop"

# All monetary amounts are USD billions unless a table says otherwise.
$r = [decimal]0.0918
$g = [decimal]0.0380
$baseDilutedShares = [decimal]12.406
# 385 million depositary shares / 20 = 19.25 million preferred shares, split evenly.
# Maximum conversion: 9.625m * 2.8160 Class A + 9.625m * 2.8420 Class C = 54.45825m.
# The capped calls begin above the modeled per-share values, so no offset is assumed.
$preferredConversionShares = [decimal]0.05445825
$shares = $baseDilutedShares + $preferredConversionShares
$excessAssetsResearch = [decimal]285.128
# The mandatory convertible is modeled through dividends and conversion dilution, not as
# a cash redemption claim. Keeping a liquidation-preference deduction would double count it.
$preferredClaim = [decimal]0
$existingDebt = [decimal]126.118
# October 2026 subsequent event disclosed in the Q3 10-Q: Waymo borrowed $5B
# at Term SOFR + 5.25%.  Use the 2026-10-28 three-month CME Term SOFR fixing.
$waymoDebt = [decimal]5.000
$waymoTermSofr = [decimal]0.0406202
$waymoSpread = [decimal]0.0525
$debt = $existingDebt + $waymoDebt
$debtRate = [decimal]0.0400
$interestExpense = $existingDebt * $debtRate + $waymoDebt * ($waymoTermSofr + $waymoSpread)
$operatingCash = [decimal]40.000
$startingNwc = [decimal]-24.934
$startingFixed = [decimal]460.034

# Estimate the unreported 2026-10-01 through 2026-10-29 stub from Q3 operating run rates.
# It is not a future receipt. It updates research's 2026-09-30 excess assets to the valuation date.
$stubDays = [decimal]29
$yearDays = [decimal]365
$stubOpIncome = ([decimal]40.576 * [decimal]4) * $stubDays / $yearDays
$stubInterest = $interestExpense * $stubDays / $yearDays
$stubTax = ($stubOpIncome - $stubInterest) * [decimal]0.20
$stubPref = ([decimal]1.203125) * $stubDays / $yearDays
$stubNiCommon = $stubOpIncome - $stubInterest - $stubTax - $stubPref
$stubDa = ([decimal]8.369 * [decimal]4) * $stubDays / $yearDays
$stubCapex = ([decimal]51.355 * [decimal]4) * $stubDays / $yearDays
$stubWc = [decimal]30.491 * $stubDays / $yearDays
$stubOther = ([decimal]0.406 * [decimal]4) * $stubDays / $yearDays
$stubOwnerCash = $stubNiCommon + $stubDa - $stubCapex - $stubWc - $stubOther
$excessAssets = $excessAssetsResearch + $stubOwnerCash
$startingFixed = $startingFixed + $stubCapex + $stubOther - $stubDa
$startingNwc = $startingNwc + $stubWc

$base = @{
    Search = [decimal]250.093
    YouTube = [decimal]43.528
    Network = [decimal]29.557
    Subs = [decimal]53.163
    Cloud = [decimal]93.169
    Other = [decimal]1.588
}

function D([string]$s) { return [decimal]::Parse($s, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$s) {
    $items = @()
    foreach ($x in $s.Split(',')) { $items += (D $x.Trim()) }
    return ,$items
}
function Pct([decimal]$x) { return ('{0:N1}%' -f ($x * [decimal]100)) }
function Pct2([decimal]$x) { return ('{0:N2}%' -f ($x * [decimal]100)) }
function Num([decimal]$x) { return ('{0:N1}' -f $x) }
function Num2([decimal]$x) { return ('{0:N2}' -f $x) }
function Money([decimal]$x) { return ('$' + ('{0:N2}' -f $x)) }

function New-Case(
    [string]$id, [string]$name, [decimal]$prob,
    [string]$sv, [string]$sp, [string]$yv, [string]$yp,
    [string]$nv, [string]$np, [string]$uv, [string]$up,
    [string]$cv, [string]$cp, [string]$ov, [string]$op,
    [string]$sm, [string]$cm, [string]$om, [string]$corp,
    [string]$capex, [string]$da, [string]$wc, [string]$other,
    [string]$tax, [int]$distressYear
) {
    return @{
        Id=$id; Name=$name; Probability=$prob;
        SV=(A $sv); SP=(A $sp); YV=(A $yv); YP=(A $yp);
        NV=(A $nv); NP=(A $np); UV=(A $uv); UP=(A $up);
        CV=(A $cv); CP=(A $cp); OV=(A $ov); OP=(A $op);
        SM=(A $sm); CM=(A $cm); OM=(A $om); Corp=(A $corp);
        Capex=(A $capex); DA=(A $da); WC=(A $wc); OtherReinv=(A $other);
        Tax=(A $tax); DistressYear=$distressYear
    }
}

$cases = @{}
$cases['O1'] = New-Case 'O1' 'Dual Engine' (D '0.34') `
 '0.06,0.06,0.055,0.05,0.045,0.043,0.041,0.039,0.038,0.036' '0.02,0.02,0.02,0.018,0.016,0.014,0.012,0.01,0.01,0.008' `
 '0.08,0.08,0.07,0.07,0.06,0.06,0.055,0.05,0.045,0.04' '0.04,0.04,0.035,0.03,0.025,0.025,0.02,0.02,0.015,0.015' `
 '-0.02,-0.02,-0.01,0,0,0,0,0,0,0' '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01' `
 '0.12,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.03' '0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.015,0.015,0.01' `
 '0.40,0.32,0.26,0.22,0.18,0.15,0.12,0.10,0.08,0.06' '0.04,0.03,0.02,0.02,0.015,0.015,0.01,0.01,0.005,0.005' `
 '0.50,0.50,0.40,0.35,0.30,0.25,0.20,0.15,0.10,0.06' '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
 '0.42,0.42,0.42,0.415,0.41,0.405,0.40,0.395,0.39,0.385' '0.33,0.32,0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31' `
 '-3.0,-2.0,-1.0,-0.5,0,0.10,0.15,0.20,0.20,0.20' '0.06,0.06,0.055,0.05,0.045,0.04,0.038,0.035,0.033,0.032' `
 '0.456,0.40,0.34,0.28,0.23,0.19,0.16,0.14,0.125,0.12' '0.08,0.095,0.11,0.12,0.12,0.115,0.105,0.095,0.085,0.08' `
 '0.05,0.04,0.03,0.02,0.015,0.01,0.008,0.006,0.005,0.004' '0.02,0.02,0.018,0.016,0.014,0.012,0.01,0.01,0.01,0.01' `
 '0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' 0

$cases['O2'] = New-Case 'O2' 'Search Subsidy' (D '0.37') `
 '0.05,0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.022,0.02' '0.01,0.01,0.008,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
 '0.07,0.07,0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.025' '0.03,0.03,0.025,0.025,0.02,0.02,0.015,0.015,0.01,0.01' `
 '-0.03,-0.03,-0.02,-0.01,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.03,0.02' '0.02,0.02,0.02,0.02,0.015,0.015,0.015,0.01,0.01,0.01' `
 '0.38,0.30,0.24,0.20,0.16,0.13,0.10,0.08,0.06,0.04' '0.02,0.01,0,0,-0.005,-0.005,-0.005,0,0,0' `
 '0.30,0.30,0.25,0.22,0.18,0.15,0.12,0.10,0.08,0.05' '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01' `
 '0.41,0.40,0.39,0.38,0.37,0.36,0.35,0.34,0.33,0.32' '0.28,0.22,0.18,0.16,0.15,0.15,0.16,0.17,0.18,0.18' `
 '-4.0,-3.0,-2.5,-2.0,-1.5,-1.2,-1.0,-0.8,-0.6,-0.5' '0.07,0.07,0.068,0.065,0.062,0.06,0.058,0.055,0.053,0.05' `
 '0.486,0.43,0.38,0.34,0.30,0.26,0.22,0.19,0.17,0.15' '0.08,0.10,0.12,0.13,0.135,0.135,0.13,0.12,0.105,0.09' `
 '0.06,0.05,0.04,0.03,0.02,0.015,0.01,0.008,0.006,0.005' '0.015,0.015,0.014,0.013,0.012,0.011,0.01,0.01,0.01,0.01' `
 '0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' 0

$cases['O3'] = New-Case 'O3' 'Platform Pivot' (D '0.10') `
 '-0.02,-0.04,-0.06,-0.08,-0.10,-0.10,-0.08,-0.06,-0.04,-0.02' '-0.01,-0.02,-0.03,-0.03,-0.02,-0.01,0,0.01,0.02,0.03' `
 '0.06,0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.025,0.02' '0.02,0.02,0.02,0.02,0.015,0.015,0.015,0.01,0.01,0.01' `
 '-0.05,-0.08,-0.10,-0.10,-0.08,-0.06,-0.04,-0.02,0,0' '-0.01,-0.01,-0.01,0,0,0,0,0,0.01,0.01' `
 '0.08,0.08,0.075,0.07,0.065,0.06,0.05,0.04,0.03,0.02' '0.02,0.02,0.02,0.02,0.02,0.015,0.015,0.01,0.01,0.01' `
 '0.40,0.34,0.28,0.24,0.20,0.17,0.14,0.11,0.08,0.06' '0.03,0.03,0.025,0.02,0.02,0.015,0.01,0.01,0.005,0.005' `
 '0.50,0.50,0.45,0.40,0.35,0.30,0.25,0.20,0.15,0.10' '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
 '0.38,0.34,0.30,0.26,0.23,0.21,0.21,0.24,0.26,0.27' '0.30,0.30,0.30,0.30,0.31,0.32,0.34,0.38,0.40,0.41' `
 '-3.0,-2.0,-1.0,-0.5,0,0.10,0.15,0.20,0.25,0.30' '0.065,0.06,0.055,0.05,0.045,0.04,0.038,0.036,0.035,0.034' `
 '0.489,0.42,0.35,0.29,0.24,0.20,0.17,0.15,0.14,0.13' '0.08,0.10,0.115,0.125,0.125,0.12,0.11,0.10,0.09,0.08' `
 '0.045,0.035,0.025,0.018,0.012,0.01,0.008,0.006,0.005,0.004' '0.02,0.02,0.018,0.016,0.014,0.012,0.01,0.01,0.01,0.01' `
 '0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19' 0

$cases['O4'] = New-Case 'O4' 'Franchise Erosion' (D '0.18') `
 '-0.03,-0.06,-0.10,-0.12,-0.12,-0.10,-0.08,-0.06,-0.04,-0.02' '-0.02,-0.03,-0.05,-0.05,-0.03,-0.02,-0.01,0,0.01,0.02' `
 '0.04,0.04,0.035,0.03,0.025,0.02,0.015,0.01,0.01,0.01' '0.01,0.01,0.01,0.01,0.005,0.005,0.005,0.005,0.005,0.005' `
 '-0.08,-0.10,-0.12,-0.12,-0.10,-0.08,-0.06,-0.04,-0.02,0' '-0.02,-0.02,-0.02,-0.01,-0.01,0,0,0,0,0' `
 '0.05,0.05,0.045,0.04,0.035,0.03,0.025,0.02,0.02,0.02' '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01' `
 '0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.03' '0,-0.01,-0.02,-0.02,-0.01,-0.01,0,0,0.005,0.005' `
 '0.20,0.20,0.18,0.16,0.14,0.12,0.10,0.08,0.06,0.04' '0,0,0,0,0,0,0,0,0,0' `
 '0.34,0.28,0.22,0.17,0.14,0.12,0.11,0.10,0.10,0.10' '0.15,0.10,0.05,0,0,0.02,0.03,0.04,0.05,0.05' `
 '-5.0,-4.0,-3.0,-2.5,-2.0,-1.8,-1.6,-1.4,-1.2,-1.0' '0.075,0.075,0.072,0.07,0.068,0.066,0.064,0.062,0.061,0.06' `
 '0.475,0.40,0.34,0.29,0.25,0.22,0.20,0.18,0.16,0.14' '0.075,0.09,0.105,0.115,0.12,0.12,0.115,0.105,0.09,0.075' `
 '0.03,0.025,0.02,0.015,0.01,0.008,0.006,0.005,0.004,0.004' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
 '0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18' 0

$cases['O5'] = New-Case 'O5' 'Financial Distress' (D '0.01') `
 '-0.05,-0.15,-0.30,0,0,0,0,0,0,0' '-0.03,-0.10,-0.20,0,0,0,0,0,0,0' `
 '0,-0.10,-0.25,0,0,0,0,0,0,0' '0,-0.05,-0.15,0,0,0,0,0,0,0' `
 '-0.10,-0.25,-0.50,0,0,0,0,0,0,0' '-0.05,-0.10,-0.20,0,0,0,0,0,0,0' `
 '0,-0.10,-0.25,0,0,0,0,0,0,0' '0,-0.05,-0.15,0,0,0,0,0,0,0' `
 '0.15,-0.10,-0.40,0,0,0,0,0,0,0' '-0.05,-0.10,-0.20,0,0,0,0,0,0,0' `
 '0,-0.20,-0.50,0,0,0,0,0,0,0' '0,-0.10,-0.20,0,0,0,0,0,0,0' `
 '0.25,0.15,0.05,0,0,0,0,0,0,0' '0.10,0,-0.10,0,0,0,0,0,0,0' `
 '-6.0,-8.0,-10.0,0,0,0,0,0,0,0' '0.10,0.12,0.15,0,0,0,0,0,0,0' `
 '0.40,0.30,0.10,0,0,0,0,0,0,0' '0.07,0.08,0.08,0,0,0,0,0,0,0' `
 '0.02,0.01,0,0,0,0,0,0,0,0' '0.005,0.005,0,0,0,0,0,0,0,0' `
 '0.15,0.10,0,0,0,0,0,0,0,0' 3

function Build-Schedule($c,[bool]$holdP5=$false) {
    $rows = @()
    $s=$base.Search; $y=$base.YouTube; $n=$base.Network; $u=$base.Subs; $cl=$base.Cloud; $o=$base.Other
    $fixed=$startingFixed; $nwc=$startingNwc; $fund=[decimal]0
    $infl=[decimal]1
    $df=[decimal]1
    for ($i=0; $i -lt 10; $i++) {
        $t=$i+1
        $j=$i
        if($holdP5 -and $i -gt 4){$j=4}
        $endDate = ('{0}-10-29' -f (2026+$t))
        $distressed = ($c.DistressYear -gt 0 -and $t -ge $c.DistressYear)
        if ($c.DistressYear -gt 0 -and $t -gt $c.DistressYear) {
            $rows += [pscustomobject]@{T=$t; End=$endDate; Distress=1; Active=0}
            continue
        }
        $sg=(1+$c.SV[$j])*(1+$c.SP[$j])-1; $s=$s*(1+$sg)
        $yg=(1+$c.YV[$j])*(1+$c.YP[$j])-1; $y=$y*(1+$yg)
        $ng=(1+$c.NV[$j])*(1+$c.NP[$j])-1; $n=$n*(1+$ng)
        $ug=(1+$c.UV[$j])*(1+$c.UP[$j])-1; $u=$u*(1+$ug)
        $cg=(1+$c.CV[$j])*(1+$c.CP[$j])-1; $cl=$cl*(1+$cg)
        $og=(1+$c.OV[$j])*(1+$c.OP[$j])-1; $o=$o*(1+$og)
        $services=$s+$y+$n+$u
        $rev=$services+$cl+$o
        $servicesOI=$services*$c.SM[$j]
        $cloudOI=$cl*$c.CM[$j]
        $otherOI=$o*$c.OM[$j]
        $corpCost=$rev*$c.Corp[$j]
        $opIncome=$servicesOI+$cloudOI+$otherOI-$corpCost
        $pretax=$opIncome-$interestExpense
        if ($pretax -gt 0) { $tax=$pretax*$c.Tax[$j] } else { $tax=[decimal]0 }
        if ($t -le 2) {
            $pref=[decimal]1.203125
        } elseif ($t -eq 3) {
            # The final accrual runs from the 2028-10-29 period boundary to the
            # mandatory-conversion date, 2029-05-15: 198/365 of the annual dividend.
            $pref=[decimal]1.203125*[decimal]198/[decimal]365
        } else {
            $pref=[decimal]0
        }
        $niCommon=$pretax-$tax-$pref
        $da=$rev*$c.DA[$j]
        $capex=$rev*$c.Capex[$j]
        $wc=$rev*$c.WC[$j]
        $other=$rev*$c.OtherReinv[$j]
        $owner=$niCommon+$da-$capex-$wc-$other
        $ownerMargin=$owner/$rev
        $fixed=$fixed+$capex+$other-$da
        $nwc=$nwc+$wc
        $invested=$fixed+$nwc+$operatingCash
        if ($owner -lt 0) {
            $fund=$fund*(1+$r)+(-$owner)
        } else {
            $fund=$fund*(1+$r)-$owner
            if($fund -lt 0){$fund=[decimal]0}
        }
        $nonSearchServicesShare=($y+$n+$u)/$services
        # The partition metric compares positive Search and platform profit pools. Clipping a
        # negative pool to zero avoids meaningless shares above 100% when consolidated profit
        # is close to zero. Shared corporate/AI cost is allocated 40% Search, 60% platform.
        $searchOI=$servicesOI*($s/$services)-($corpCost*[decimal]0.40)
        $platformOI=$servicesOI*$nonSearchServicesShare+$cloudOI+$otherOI-($corpCost*[decimal]0.60)
        if($searchOI -gt 0){$searchPositive=$searchOI}else{$searchPositive=[decimal]0}
        if($platformOI -gt 0){$platformPositive=$platformOI}else{$platformPositive=[decimal]0}
        $positiveProfitPool=$searchPositive+$platformPositive
        if ($positiveProfitPool -gt 0) { $platformShare=$platformPositive/$positiveProfitPool } else { $platformShare=[decimal]0 }
        $infl=$infl*[decimal]1.02
        $realSearch=$s/$infl
        $df=$df*(1+$r)
        $pv=$owner/$df
        $rows += [pscustomobject]@{
            T=$t; End=$endDate; Active=1; Distress=([int]$distressed);
            SG=$sg; YG=$yg; NG=$ng; UG=$ug; CG=$cg; OG=$og;
            SV=$c.SV[$j]; SP=$c.SP[$j]; CV=$c.CV[$j]; CP=$c.CP[$j];
            Search=$s; YouTube=$y; Network=$n; Subs=$u; Cloud=$cl; Other=$o;
            Services=$services; Revenue=$rev; ServicesMargin=$c.SM[$j]; CloudMargin=$c.CM[$j];
            ServicesOI=$servicesOI; CloudOI=$cloudOI; OtherOI=$otherOI; CorpCost=$corpCost; OpIncome=$opIncome;
            Interest=$interestExpense; Tax=$tax; TaxRate=$c.Tax[$j]; Pref=$pref; NICommon=$niCommon;
            DA=$da; Capex=$capex; WC=$wc; OtherReinv=$other; OwnerCash=$owner; OwnerMargin=$ownerMargin;
            Fixed=$fixed; NWC=$nwc; OpCash=$operatingCash; Invested=$invested; Debt=$debt; OwnerFunding=$fund;
            PlatformOI=$platformOI; PlatformShare=$platformShare; RealSearch=$realSearch;
            DF=(1/$df); PV=$pv
        }
    }
    return ,$rows
}

function Get-Terminal($c,$rows,[decimal]$rate,[bool]$preFade) {
    if ($c.DistressYear -gt 0) {
        $pv=[decimal]0
        foreach($x in $rows){ if($x.Active -eq 1){ $pv += $x.PV } }
        return @{PVFlows=$pv; TV=[decimal]0; PVTV=[decimal]0; EquityUnfloored=$pv; Equity=[decimal]0; PerShare=[decimal]0; TVOwner=[decimal]0; Reinvest=[decimal]0; ReinvestRate=[decimal]0; Ronic=[decimal]0; BsRonic=[decimal]0; PreFadePerShare=[decimal]0}
    }
    $last=$rows[9]
    $idx=9
    if($preFade){$idx=4}
    $opMargin=$last.OpIncome/$last.Revenue
    # In the no-fade sensitivity the P5 segment and reinvestment ratios are held through
    # P10. The P10 consolidated margin is therefore the correct mix-weighted terminal margin.
    $taxR=$c.Tax[$idx]; $daR=$c.DA[$idx]; $capR=$c.Capex[$idx]; $wcR=$c.WC[$idx]; $othR=$c.OtherReinv[$idx]
    $rev11=$last.Revenue*(1+$g)
    $op11=$rev11*$opMargin
    $pretax11=$op11-$interestExpense
    if($pretax11 -gt 0){$tax11=$pretax11*$taxR}else{$tax11=[decimal]0}
    $ni11=$pretax11-$tax11
    $da11=$rev11*$daR; $cap11=$rev11*$capR; $wc11=$rev11*$wcR; $oth11=$rev11*$othR
    $owner11=$ni11+$da11-$cap11-$wc11-$oth11
    $tv=$owner11/($rate-$g)
    $pvFlows=[decimal]0; $factor=[decimal]1
    foreach($x in $rows){
        $factor=$factor*(1+$rate)
        if($x.Active -eq 1){$pvFlows += $x.OwnerCash/$factor}
    }
    $pvTv=$tv/$factor
    $unfloored=$pvFlows+$pvTv+$excessAssets-$preferredClaim
    if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
    $per=$equity/$shares
    $nopat10=$last.OpIncome*(1-$c.Tax[9])
    $nopat11=$op11*(1-$taxR)
    $reinvest=$cap11-$da11+$wc11+$oth11
    if($nopat10 -ne 0){$reinvRate=$reinvest/$nopat10}else{$reinvRate=[decimal]0}
    if($reinvRate -ne 0){$ronic=$g/$reinvRate}else{$ronic=[decimal]0}
    if($reinvest -ne 0){$bsRonic=($nopat11-$nopat10)/$reinvest}else{$bsRonic=[decimal]0}
    return @{PVFlows=$pvFlows; TV=$tv; PVTV=$pvTv; EquityUnfloored=$unfloored; Equity=$equity; PerShare=$per; TVOwner=$owner11; Revenue11=$rev11; OpMargin=$opMargin; DA11=$da11; Capex11=$cap11; WC11=$wc11; Other11=$oth11; NI11=$ni11; Reinvest=$reinvest; ReinvestRate=$reinvRate; Ronic=$ronic; BsRonic=$bsRonic}
}

function Get-ThreeYearOwnerMargin($rows,[int]$i){
    $start=$i-2; if($start -lt 0){$start=0}
    $oc=[decimal]0; $rv=[decimal]0
    for($j=$start;$j -le $i;$j++){ if($rows[$j].Active -eq 1){$oc+=$rows[$j].OwnerCash;$rv+=$rows[$j].Revenue} }
    if($rv -eq 0){return [decimal]-99}; return $oc/$rv
}

function Write-Outcome($c){
    $rows=Build-Schedule $c
    $term=Get-Terminal $c $rows $r $false
    $low=Get-Terminal $c $rows ($r-[decimal]0.01) $false
    $high=Get-Terminal $c $rows ($r+[decimal]0.01) $false
    $preFadeRows=Build-Schedule $c $true
    $prefade=Get-Terminal $c $preFadeRows $r $true
    Write-Output ("### {0} - {1}" -f $c.Id,$c.Name)
    Write-Output ""
    Write-Output "#### Segment drivers and revenue (USD billions)"
    Write-Output ""
    Write-Output "| End date | Search vol | Search price | Search rev | YouTube rev | Network rev | Subs/devices rev | Cloud vol | Cloud price/mix | Cloud rev | Other rev | Total rev |"
    Write-Output "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach($x in $rows){
        if($x.Active -eq 0){Write-Output ("| {0} | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A |" -f $x.End);continue}
        Write-Output ("| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} |" -f $x.End,(Pct $x.SV),(Pct $x.SP),(Num $x.Search),(Num $x.YouTube),(Num $x.Network),(Num $x.Subs),(Pct $x.CV),(Pct $x.CP),(Num $x.Cloud),(Num $x.Other),(Num $x.Revenue))
    }
    Write-Output ""
    Write-Output "Revenue formula in every row: prior segment revenue * (1 + volume growth) * (1 + price/mix growth). YouTube, Network, subscriptions/devices and Other Bets use the same two-driver formula; their annual driver pairs are in the assumption register."
    Write-Output ""
    Write-Output "#### Income statement and owner-cash bridge (USD billions)"
    Write-Output ""
    Write-Output "| End date | Services margin | Cloud margin | Operating income | Interest | Tax | NI to common | D&A | Capex | WC investment | Other reinvestment | Owner cash | Owner-cash margin |"
    Write-Output "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach($x in $rows){
        if($x.Active -eq 0){Write-Output ("| {0} | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A |" -f $x.End);continue}
        Write-Output ("| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |" -f $x.End,(Pct $x.ServicesMargin),(Pct $x.CloudMargin),(Num $x.OpIncome),(Num $x.Interest),(Num $x.Tax),(Num $x.NICommon),(Num $x.DA),(Num $x.Capex),(Num $x.WC),(Num $x.OtherReinv),(Num $x.OwnerCash),(Pct $x.OwnerMargin))
    }
    Write-Output ""
    Write-Output "Owner cash = NI attributable to common + D&A - capex - working-capital investment - other identified reinvestment. SBC remains in operating expense and is not added back."
    Write-Output ""
    Write-Output "#### Operating balance sheet and discount schedule (USD billions)"
    Write-Output ""
    Write-Output "| End date | Operating NWC | Fixed/intangible operating assets | Minimum operating cash | Invested capital | Debt refinanced | Cumulative owner funding | Owner cash | Discount factor | PV owner cash |"
    Write-Output "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach($x in $rows){
        if($x.Active -eq 0){Write-Output ("| {0} | N/A | N/A | N/A | N/A | {1} | N/A | N/A | N/A | N/A |" -f $x.End,(Num $debt));continue}
        Write-Output ("| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} |" -f $x.End,(Num $x.NWC),(Num $x.Fixed),(Num $x.OpCash),(Num $x.Invested),(Num $x.Debt),(Num $x.OwnerFunding),(Num $x.OwnerCash),(Num2 $x.DF),(Num $x.PV))
    }
    Write-Output ""
    Write-Output "Fixed/intangible assets roll as prior balance + capex + other reinvestment - D&A; NWC rolls as prior NWC + WC investment. Debt stays at `$126.118 billion under zero net borrowing and sustainable refinancing. Cumulative owner funding is a shadow future-value balance: negative owner cash compounds at 9.18% and later positive owner cash reduces it. It is not separately deducted because every flow is already discounted, and it never changes shares."
    Write-Output ""
    Write-Output "#### Partition-rule tests"
    Write-Output ""
    Write-Output "| End date | Distress flag | Real Search rev | Rev >= `$200.074B | Services margin | Margin >= 30% | Platform profit share | Share >= 30% | 3-year owner-cash margin | Cash >= 18% |"
    Write-Output "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    for($i=0;$i -lt 10;$i++){
        $x=$rows[$i]
        if($x.Active -eq 0){Write-Output ("| {0} | 1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A |" -f $x.End);continue}
        $rp=0;if($x.RealSearch -ge [decimal]200.0744){$rp=1};$mp=0;if($x.ServicesMargin -ge [decimal]0.30){$mp=1};$pp=0;if($x.PlatformShare -ge [decimal]0.30){$pp=1};$tm=Get-ThreeYearOwnerMargin $rows $i;$cp=0;if($tm -ge [decimal]0.18){$cp=1}
        Write-Output ("| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} |" -f $x.End,$x.Distress,(Num $x.RealSearch),$rp,(Pct $x.ServicesMargin),$mp,(Pct $x.PlatformShare),$pp,(Pct $tm),$cp)
    }
    Write-Output ""
    if($c.DistressYear -eq 0){
        Write-Output "#### Terminal value and valuation"
        Write-Output ""
        Write-Output "| Terminal item | Value |"
        Write-Output "|---|---:|"
        Write-Output ("| P10 revenue / growth / operating margin | {0} / {1} / {2} |" -f (Num $rows[9].Revenue),(Pct (($rows[9].Revenue/$rows[8].Revenue)-1)),(Pct ($rows[9].OpIncome/$rows[9].Revenue)))
        Write-Output ("| P11 terminal revenue / NI to common | {0} / {1} |" -f (Num $term.Revenue11),(Num $term.NI11))
        Write-Output ("| P11 D&A / capex / WC / other reinvestment | {0} / {1} / {2} / {3} |" -f (Num $term.DA11),(Num $term.Capex11),(Num $term.WC11),(Num $term.Other11))
        Write-Output ("| P11 owner cash / g / r | {0} / {1} / {2} |" -f (Num $term.TVOwner),(Pct $g),(Pct $r))
        Write-Output ("| Terminal net reinvestment / reinvestment rate | {0} / {1} |" -f (Num $term.Reinvest),(Pct $term.ReinvestRate))
        Write-Output ("| Implied RONIC g/reinvestment rate / balance-sheet delta-NOPAT/delta-IC | {0} / {1} |" -f (Pct $term.Ronic),(Pct $term.BsRonic))
        Write-Output ("| PV explicit owner cash / PV terminal value | {0} / {1} |" -f (Num $term.PVFlows),(Num $term.PVTV))
        Write-Output ("| Valuation-date excess assets / preferred claim | {0} / {1} |" -f (Num $excessAssets),(Num $preferredClaim))
        Write-Output ("| Common equity value / diluted shares | {0} / {1}B |" -f (Num $term.Equity),(Num $shares))
        Write-Output ("| **Per-share value** | **{0}** |" -f (Money $term.PerShare))
        Write-Output ""
        Write-Output "Rate and fade sensitivity:"
        Write-Output ""
        Write-Output "| Case | Per-share value |"
        Write-Output "|---|---:|"
        Write-Output ("| r = 8.18% | {0} |" -f (Money $low.PerShare))
        Write-Output ("| r = 9.18% | {0} |" -f (Money $term.PerShare))
        Write-Output ("| r = 10.18% | {0} |" -f (Money $high.PerShare))
        Write-Output ("| P5 margin/capex/D&A/WC/other ratios held into terminal instead of the P6-P10 fade | {0} |" -f (Money $prefade.PerShare))
    } else {
        Write-Output "#### Distress valuation"
        Write-Output ""
        Write-Output ("The representative path defaults at P{0}. PV of pre-event owner cash (including required owner funding) is {1} billion. Excess assets are consumed before the trigger and common recovery is a labeled `$0 judgment. Unfloored common value is {2} billion; the common-equity floor binds, so per-share value is **`$0.00**." -f $c.DistressYear,(Num $term.PVFlows),(Num $term.EquityUnfloored))
    }
    Write-Output ""
}

function Write-Summary {
    Write-Output "CALCULATION SUMMARY"
    Write-Output ("Known decimal test 2+2={0}" -f ((D '2')+(D '2')))
    Write-Output ("Q3 annualized: revenue={0}; op margin={1}; capex={2}; D&A floor={3}; effective tax={4}" -f (Num ([decimal]127.577*4)),(Pct ([decimal]40.576/[decimal]127.577)),(Num ([decimal]51.355*4)),(Num ([decimal]8.369*4)),(Pct ([decimal]5.887/[decimal]32.355)))
    Write-Output ("Valuation-date stub: NIcommon={0}; D&A={1}; capex={2}; WC={3}; other={4}; owner cash={5}; excess assets updated={6}" -f (Num $stubNiCommon),(Num $stubDa),(Num $stubCapex),(Num $stubWc),(Num $stubOther),(Num $stubOwnerCash),(Num $excessAssets))
    $sum=[decimal]0;$weighted=[decimal]0
    Write-Output "ID|Probability|PerShare|UnflooredEquity|PVFlows|PVTV|RONIC|BSRONIC|PreFadePS|LowRatePS|HighRatePS|P10Growth|P10SearchReal|P10ServicesMargin|P10PlatformShare|P8P10OwnerMargin"
    foreach($id in @('O1','O2','O3','O4','O5')){
        $c=$cases[$id];$rows=Build-Schedule $c;$t=Get-Terminal $c $rows $r $false;$pfRows=Build-Schedule $c $true;$pf=Get-Terminal $c $pfRows $r $true;$lo=Get-Terminal $c $rows ($r-[decimal]0.01) $false;$hi=Get-Terminal $c $rows ($r+[decimal]0.01) $false
        $sum+=$c.Probability;$weighted+=$c.Probability*$t.PerShare
        if($c.DistressYear -eq 0){$last=$rows[9];$tm=Get-ThreeYearOwnerMargin $rows 9;$gr=($rows[9].Revenue/$rows[8].Revenue)-1;Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}" -f $id,$c.Probability,(Num2 $t.PerShare),(Num $t.EquityUnfloored),(Num $t.PVFlows),(Num $t.PVTV),(Pct2 $t.Ronic),(Pct2 $t.BsRonic),(Num2 $pf.PerShare),(Num2 $lo.PerShare),(Num2 $hi.PerShare),(Pct2 $gr),(Num $last.RealSearch),(Pct2 $last.ServicesMargin),(Pct2 $last.PlatformShare),(Pct2 $tm))}else{Write-Output ("{0}|{1}|0.00|{2}|{3}|0|N/A|N/A|0.00|0.00|0.00|N/A|N/A|N/A|N/A|N/A" -f $id,$c.Probability,(Num $t.EquityUnfloored),(Num $t.PVFlows))}
    }
    Write-Output ("ProbabilitySum={0}; WeightedPerShare={1}" -f $sum,(Num2 $weighted))
}

function Write-Period1 {
    $q3RevRun=[decimal]127.577*[decimal]4
    $q3OpMargin=[decimal]40.576/[decimal]127.577
    $q3CapexRun=[decimal]51.355*[decimal]4
    $q3DaRun=[decimal]8.369*[decimal]4
    $q3Tax=[decimal]5.887/[decimal]32.355
    $q4Days=[decimal]63;$p1Days=[decimal]365;$nextDays=[decimal]302;$q4QuarterDays=[decimal]92
    $q4Revenue=$q3RevRun*$q4Days/$p1Days
    $q4OpIncome=$q4Revenue*$q3OpMargin
    $q4CapexMid=(([decimal]63.047+[decimal]73.047)/[decimal]2)*$q4Days/$q4QuarterDays
    $q4Da=$q3DaRun*$q4Days/$p1Days
    Write-Output "## Period-1 construction and comparison"
    Write-Output ""
    Write-Output ("Common latest-quarter annualized run rates: revenue {0}, operating margin {1}, capex {2}, D&A floor {3}, effective tax {4}. The 63-day Q4 revenue/D&A components use those run rates; the capex component uses the midpoint of Q4 capex implied by FY2026 guidance." -f (Num $q3RevRun),(Pct $q3OpMargin),(Num $q3CapexRun),(Num $q3DaRun),(Pct $q3Tax))
    Write-Output ""
    foreach($id in @('O1','O2','O3','O4','O5')){
        $c=$cases[$id];$rows=Build-Schedule $c;$x=$rows[0]
        $opMargin=$x.OpIncome/$x.Revenue
        Write-Output ("### {0} - {1}: P1 comparison" -f $id,$c.Name)
        Write-Output ""
        Write-Output "| Metric | Outcome P1 | Management guidance | Q3 annualized run rate excluding non-operating one-offs | Management target / signed-contract evidence |"
        Write-Output "|---|---:|---|---:|---|"
        Write-Output ("| Revenue | {0} | No consolidated numerical target; Q4 Search faces tougher comparisons/FX | {1} | Cloud expected to recognize >55% of backlog within 24 months; TPU systems ramp in 2027 |" -f (Num $x.Revenue),(Num $q3RevRun))
        Write-Output ("| Operating margin | {0} | Third-party compute and depreciation are near-term headwinds | {1} | No numerical target |" -f (Pct $opMargin),(Pct $q3OpMargin))
        Write-Output ("| Capex | {0} | FY2026 `$195-205B; Q4 implied `$63.047-73.047B; 2027 'increase significantly' | {1} | Capacity and TPU contracts/backlog support the build, but no P1 target |" -f (Num $x.Capex),(Num $q3CapexRun))
        Write-Output ("| D&A | {0} | Higher depreciation expected; no numerical target | {1} floor | Six-year servers/network and 7-40 year data centers |" -f (Num $x.DA),(Num $q3DaRun))
        Write-Output ("| Tax rate | {0} | No numerical target | {1} reported effective rate | U.S./foreign mix and security gains create uncertainty |" -f (Pct $x.TaxRate),(Pct $q3Tax))
        Write-Output ""
        $nextRev=$x.Revenue-$q4Revenue;$nextOp=$x.OpIncome-$q4OpIncome;$nextCap=$x.Capex-$q4CapexMid;$nextDa=$x.DA-$q4Da
        if($nextRev -ne 0){$nextMargin=$nextOp/$nextRev}else{$nextMargin=[decimal]0}
        Write-Output "| P1 component | 2026-10-30 to 2026-12-31 (63 days) | 2027-01-01 to 2027-10-29 (302 days) | P1 total |"
        Write-Output "|---|---:|---:|---:|"
        Write-Output ("| Revenue | {0} | {1} | {2} |" -f (Num $q4Revenue),(Num $nextRev),(Num $x.Revenue))
        Write-Output ("| Operating income / margin | {0} / {1} | {2} / {3} | {4} / {5} |" -f (Num $q4OpIncome),(Pct $q3OpMargin),(Num $nextOp),(Pct $nextMargin),(Num $x.OpIncome),(Pct $opMargin))
        Write-Output ("| Capex | {0} | {1} | {2} |" -f (Num $q4CapexMid),(Num $nextCap),(Num $x.Capex))
        Write-Output ("| D&A | {0} | {1} | {2} |" -f (Num $q4Da),(Num $nextDa),(Num $x.DA))
        Write-Output ("| Tax expense / rate | {0} / {1} | {2} / {3} | {4} / {5} |" -f (Num (($q4OpIncome-($interestExpense*$q4Days/$p1Days))*$x.TaxRate)),(Pct $x.TaxRate),(Num ($x.Tax-(($q4OpIncome-($interestExpense*$q4Days/$p1Days))*$x.TaxRate))),(Pct $x.TaxRate),(Num $x.Tax),(Pct $x.TaxRate))
        Write-Output ""
    }
}

if($Mode -eq 'Summary'){Write-Summary}
elseif($Mode -eq 'Outcome'){Write-Outcome $cases[$Outcome]}
elseif($Mode -eq 'All'){foreach($id in @('O1','O2','O3','O4','O5')){Write-Outcome $cases[$id]}}
elseif($Mode -eq 'Period1'){Write-Period1}
elseif($Mode -eq 'Library'){}
else{throw "Unknown Mode"}
