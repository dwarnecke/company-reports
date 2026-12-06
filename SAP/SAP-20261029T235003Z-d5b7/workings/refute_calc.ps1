$ErrorActionPreference = 'Stop'

# Independent refutation calculations. All arithmetic inputs and intermediate
# values are System.Decimal; discount factors use repeated multiplication.
$known = [decimal]2 + [decimal]3
Write-Output "Known decimal test: 2 + 3 = $known"

function DA([object[]]$x) {
    $a = @()
    foreach ($v in $x) { $a += [decimal]$v }
    return $a
}
function N2([decimal]$x) { return ('{0:N2}' -f $x) }
function N4([decimal]$x) { return ('{0:N4}' -f $x) }

$r = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]1157
$debt = [decimal]8550
$baseRevenue = [decimal]39387
$baseNwc = $baseRevenue * [decimal]0.01
$baseOperatingCash = [decimal]5000
$stubFcf = ([decimal]10000 - [decimal]7968) * [decimal]29 / [decimal]92
$liquidExcess = [decimal]5763 + $stubFcf
$equityInvestments = [decimal]6574 + [decimal]142
$fy26CcRevenue = [decimal]36800 * ([decimal]1 + [decimal]0.106)
$reported9mRevenue = [decimal]29703
$constantCurrency9mRevenue = [decimal]30300
$q4Weight = [decimal]63 / [decimal]92
$fy27Weight = [decimal]302 / [decimal]365

$baseSegments = @{
    ERP=[decimal]21523; OtherCloud=[decimal]2998; Support=[decimal]9898
    License=[decimal]847; Services=[decimal]4121
}
$segmentNames = @('ERP','OtherCloud','Support','License','Services')

$cases = @{}
$cases.O1 = @{
    Probability=[decimal]0.180; Fy27Growth=[decimal]0.119; G=[decimal]0.025; Tax=[decimal]0.29
    P1=@{ERP=[decimal]0.27;OtherCloud=[decimal]0.35;Support=[decimal]-0.09;License=[decimal]-0.25;Services=[decimal]-0.04}
    ERP=DA @(0.20,0.17,0.14,0.12,0.10,0.08,0.07,0.06,0.05)
    OtherCloud=DA @(0.30,0.27,0.24,0.20,0.17,0.14,0.12,0.10,0.08)
    Support=DA @(-0.10,-0.11,-0.12,-0.13,-0.14,-0.14,-0.13,-0.12,-0.10)
    License=DA @(-0.30,-0.30,-0.28,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12)
    Services=DA @(-0.02,-0.01,0,0.01,0.02,0.02,0.02,0.02,0.02)
    Margin=DA @(0.300,0.315,0.330,0.345,0.360,0.370,0.375,0.380,0.380,0.380)
    MarginCap=DA @(0.300,0.310,0.320,0.325,0.330,0.330,0.330,0.330,0.330,0.330)
    DA=DA @(0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022)
    Capex=DA @(0.024,0.024,0.024,0.024,0.024,0.023,0.023,0.023,0.022,0.022)
    Other=DA @(0.025,0.025,0.024,0.023,0.022,0.020,0.018,0.017,0.016,0.015)
    Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006)
    Nwc=DA @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
    DebtRate=DA @(0.060,0.058,0.056,0.055,0.054,0.054,0.054,0.054,0.054,0.054)
}
$cases.O2 = @{
    Probability=[decimal]0.490; Fy27Growth=[decimal]0.108; G=[decimal]0.0225; Tax=[decimal]0.29
    P1=@{ERP=[decimal]0.25;OtherCloud=[decimal]0.15;Support=[decimal]-0.09;License=[decimal]-0.25;Services=[decimal]-0.04}
    ERP=DA @(0.17,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04)
    OtherCloud=DA @(0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.04,0.03)
    Support=DA @(-0.11,-0.12,-0.13,-0.14,-0.14,-0.13,-0.12,-0.10,-0.08)
    License=DA @(-0.30,-0.30,-0.28,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12)
    Services=DA @(-0.03,-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01)
    Margin=DA @(0.295,0.305,0.315,0.325,0.330,0.335,0.340,0.345,0.350,0.355)
    MarginCap=DA @(0.295,0.300,0.305,0.310,0.315,0.320,0.320,0.320,0.320,0.320)
    DA=DA @(0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022)
    Capex=DA @(0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022)
    Other=DA @(0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.010,0.011,0.012)
    Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006)
    Nwc=DA @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
    DebtRate=DA @(0.060,0.058,0.056,0.055,0.054,0.054,0.054,0.054,0.054,0.054)
}
$cases.O3 = @{
    Probability=[decimal]0.220; Fy27Growth=[decimal]0.050; G=[decimal]0.015; Tax=[decimal]0.29
    P1=@{ERP=[decimal]0.18;OtherCloud=[decimal]0.05;Support=[decimal]-0.04;License=[decimal]-0.15;Services=[decimal]-0.03}
    ERP=DA @(0.07,0.05,0.04,0.03,0.02,0.02,0.02,0.02,0.02)
    OtherCloud=DA @(0.03,0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01)
    Support=DA @(-0.03,-0.03,-0.03,-0.04,-0.04,-0.04,-0.03,-0.03,-0.02)
    License=DA @(-0.15,-0.15,-0.12,-0.10,-0.08,-0.07,-0.06,-0.05,-0.04)
    Services=DA @(-0.02,-0.01,0,0,0,0,0,0,0)
    Margin=DA @(0.280,0.275,0.270,0.265,0.260,0.255,0.255,0.250,0.250,0.250)
    MarginCap=DA @(0.280,0.275,0.270,0.265,0.260,0.255,0.255,0.250,0.250,0.250)
    DA=DA @(0.032,0.032,0.031,0.031,0.030,0.029,0.028,0.027,0.026,0.025)
    Capex=DA @(0.020,0.020,0.021,0.022,0.023,0.024,0.025,0.025,0.025,0.025)
    Other=DA @(0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008)
    Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007)
    Nwc=DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    DebtRate=DA @(0.060,0.060,0.061,0.062,0.063,0.064,0.065,0.065,0.065,0.065)
}
$cases.O4 = @{
    Probability=[decimal]0.105; Fy27Growth=[decimal]-0.030; G=[decimal]0; Tax=[decimal]0.29
    P1=@{ERP=[decimal]0.05;OtherCloud=[decimal]0;Support=[decimal]-0.10;License=[decimal]-0.25;Services=[decimal]-0.06}
    ERP=DA @(-0.01,-0.03,-0.05,-0.06,-0.06,-0.05,-0.04,-0.02,-0.015)
    OtherCloud=DA @(0,-0.02,-0.04,-0.05,-0.05,-0.04,-0.03,-0.015,-0.01)
    Support=DA @(-0.12,-0.12,-0.12,-0.10,-0.08,-0.07,-0.06,-0.03,-0.02)
    License=DA @(-0.25,-0.22,-0.20,-0.18,-0.16,-0.14,-0.12,-0.07,-0.05)
    Services=DA @(-0.05,-0.05,-0.05,-0.04,-0.03,-0.02,-0.02,0,0)
    Margin=DA @(0.220,0.180,0.120,0.060,0.020,-0.020,-0.010,0.010,0.030,0.050)
    MarginCap=DA @(0.220,0.180,0.120,0.060,0.020,-0.020,-0.010,0.010,0.030,0.050)
    DA=DA @(0.033,0.034,0.035,0.036,0.036,0.035,0.034,0.033,0.032,0.031)
    Capex=DA @(0.018,0.018,0.020,0.022,0.024,0.025,0.025,0.024,0.023,0.022)
    Other=DA @(0.020,0.025,0.030,0.025,0.020,0.015,0.010,0.008,0.005,0.003)
    Lease=DA @(0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007)
    Nwc=DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    DebtRate=DA @(0.070,0.072,0.075,0.078,0.080,0.082,0.085,0.087,0.089,0.090)
}

function Value-OperatingCase(
    [string]$id, [bool]$fixCurrency, [bool]$addEquityInvestments,
    [bool]$capMargins, [bool]$scaleOperatingCash, [bool]$zeroStub) {
    $o = $cases[$id]
    if ($fixCurrency) { $nineMonth = $constantCurrency9mRevenue } else { $nineMonth = $reported9mRevenue }
    $q4 = $fy26CcRevenue - $nineMonth
    $fy27 = $fy26CcRevenue * ([decimal]1 + $o.Fy27Growth)
    $p1Total = $q4 * $q4Weight + $fy27 * $fy27Weight

    $raw = @{}; $rawTotal = [decimal]0
    foreach ($s in $segmentNames) {
        $raw[$s] = $baseSegments[$s] * ([decimal]1 + $o.P1[$s])
        $rawTotal += $raw[$s]
    }
    $scale = $p1Total / $rawTotal
    $seg = @{}
    foreach ($s in $segmentNames) {
        $seg[$s] = @($raw[$s] * $scale)
        for ($t=1; $t -lt 10; $t++) { $seg[$s] += $seg[$s][$t-1] * ([decimal]1 + $o[$s][$t-1]) }
    }

    if ($capMargins) { $margins = $o.MarginCap } else { $margins = $o.Margin }
    $priorNwc = $baseNwc
    $priorCash = $baseOperatingCash
    $rows = @(); $df = [decimal]1; $pvFlows = [decimal]0
    for ($t=0; $t -lt 10; $t++) {
        $rev = [decimal]0
        foreach ($s in $segmentNames) { $rev += $seg[$s][$t] }
        $ebit = $rev * $margins[$t]
        $pbt = $ebit - ($debt * $o.DebtRate[$t]) - [decimal]50
        if ($pbt -gt 0) { $tax = $pbt * $o.Tax } else { $tax = [decimal]0 }
        $pat = $pbt - $tax
        if ($pat -gt 0) { $nci = $pat * [decimal]0.01 } else { $nci = [decimal]0 }
        $ni = $pat - $nci
        $da = $rev * $o.DA[$t]
        $capex = $rev * $o.Capex[$t]
        $nwc = $rev * $o.Nwc[$t]
        $wc = $nwc - $priorNwc
        $lease = $rev * $o.Lease[$t]
        $other = $rev * $o.Other[$t]
        if ($scaleOperatingCash) { $cash = $baseOperatingCash * $rev / $baseRevenue } else { $cash = $baseOperatingCash }
        $cashInv = $cash - $priorCash
        $ocf = $ni + $da - $capex - $wc - $lease - $other - $cashInv
        $df = $df * ([decimal]1 + $r)
        $pvFlows += $ocf / $df
        $rows += @{Revenue=$rev;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Lease=$lease;Other=$other;CashInv=$cashInv;OCF=$ocf;NWC=$nwc;Cash=$cash;EBIT=$ebit}
        $priorNwc = $nwc; $priorCash = $cash
    }
    $last = $rows[9]
    $rev11 = $last.Revenue * ([decimal]1 + $o.G)
    $pbt11 = $rev11 * $margins[9] - ($debt * $o.DebtRate[9]) - [decimal]50
    if ($pbt11 -gt 0) { $tax11 = $pbt11 * $o.Tax } else { $tax11 = [decimal]0 }
    $pat11 = $pbt11 - $tax11
    if ($pat11 -gt 0) { $nci11 = $pat11 * [decimal]0.01 } else { $nci11 = [decimal]0 }
    $ni11 = $pat11 - $nci11
    $nwc11 = $rev11 * $o.Nwc[9]
    if ($scaleOperatingCash) { $cash11 = $baseOperatingCash * $rev11 / $baseRevenue } else { $cash11 = $baseOperatingCash }
    $ocf11 = $ni11 + $rev11*$o.DA[9] - $rev11*$o.Capex[9] - ($nwc11-$last.NWC) - $rev11*$o.Lease[9] - $rev11*$o.Other[9] - ($cash11-$last.Cash)
    $pvTerminal = ($ocf11 / ($r - $o.G)) / $df

    if ($zeroStub) { $excess = [decimal]5763 } else { $excess = $liquidExcess }
    if ($addEquityInvestments) { $excess += $equityInvestments }
    $equity = $pvFlows + $pvTerminal + $excess
    return @{Value=$equity/$shares;Equity=$equity;PVFlows=$pvFlows;PVTerminal=$pvTerminal;P1=$p1Total;Rows=$rows;TerminalRevenue=$rev11;TerminalOCF=$ocf11}
}

function Value-O5([bool]$addEquityInvestments, [bool]$removeUnsupportedRescue, [bool]$zeroStub) {
    $revenues = DA @(39500,33575,25181.25)
    $margins = DA @(0.15,0,-0.25)
    $priorNwc = $baseNwc; $df=[decimal]1; $pv=[decimal]0
    for ($t=0; $t -lt 3; $t++) {
        $rev=$revenues[$t]; $pbt=$rev*$margins[$t]-$debt*[decimal](0.08+0.01*$t)-[decimal]50
        if ($pbt -gt 0) {$tax=$pbt*[decimal]0.25} else {$tax=[decimal]0}
        $ni=$pbt-$tax; $da=$rev*[decimal](0.035+0.005*$t); $capex=$rev*[decimal]0.02
        $nwc=$rev*[decimal]0.005; $wc=$nwc-$priorNwc; $lease=$rev*[decimal]0.007; $other=$rev*[decimal](0.03+0.02*$t)
        $cf=$ni+$da-$capex-$wc-$lease-$other
        $df=$df*([decimal]1+$r); $pv += $cf/$df; $priorNwc=$nwc
    }
    $df=$df*([decimal]1+$r)
    if (-not $removeUnsupportedRescue) { $pv += [decimal]-5000/$df }
    if ($zeroStub) { $excess=[decimal]5763 } else { $excess=$liquidExcess }
    if ($addEquityInvestments) { $excess += $equityInvestments }
    $unfloored=$pv+$excess
    if ($unfloored -gt 0) {$floored=$unfloored} else {$floored=[decimal]0}
    return @{Value=$floored/$shares;Unfloored=$unfloored/$shares;PV=$pv;RescuePV=[decimal]5000/$df}
}

function Value-HoldP5([string]$id) {
    # Rebuild on the corrected revenue path, then hold P5 operating, D&A,
    # capex, NWC, lease, other-reinvestment and debt-cost ratios through P10
    # and the terminal year.
    $base=Value-OperatingCase $id $true $true $false $false $false
    $o=$cases[$id]; $priorNwc=$baseNwc; $df=[decimal]1; $pv=[decimal]0
    for($t=0;$t -lt 10;$t++) {
        $rev=$base.Rows[$t].Revenue
        if($t -lt 5) {$cf=$base.Rows[$t].OCF; $nwc=$base.Rows[$t].NWC}
        else {
            $pbt=$rev*$o.Margin[4]-$debt*$o.DebtRate[4]-[decimal]50
            if($pbt -gt 0){$tax=$pbt*$o.Tax}else{$tax=[decimal]0}
            $pat=$pbt-$tax; if($pat -gt 0){$nci=$pat*[decimal]0.01}else{$nci=[decimal]0}; $ni=$pat-$nci
            $nwc=$rev*$o.Nwc[4]
            $cf=$ni+$rev*$o.DA[4]-$rev*$o.Capex[4]-($nwc-$priorNwc)-$rev*$o.Lease[4]-$rev*$o.Other[4]
        }
        $df=$df*([decimal]1+$r); $pv += $cf/$df; $priorNwc=$nwc
    }
    $rev11=$base.TerminalRevenue
    $pbt11=$rev11*$o.Margin[4]-$debt*$o.DebtRate[4]-[decimal]50
    if($pbt11 -gt 0){$tax11=$pbt11*$o.Tax}else{$tax11=[decimal]0}
    $pat11=$pbt11-$tax11; if($pat11 -gt 0){$nci11=$pat11*[decimal]0.01}else{$nci11=[decimal]0}; $ni11=$pat11-$nci11
    $nwc11=$rev11*$o.Nwc[4]
    $cf11=$ni11+$rev11*$o.DA[4]-$rev11*$o.Capex[4]-($nwc11-$priorNwc)-$rev11*$o.Lease[4]-$rev11*$o.Other[4]
    $pv += ($cf11/($r-$o.G))/$df
    return ($pv+$liquidExcess+$equityInvestments)/$shares
}

function Weighted([hashtable]$v) {
    return $v.O1*[decimal]0.180 + $v.O2*[decimal]0.490 + $v.O3*[decimal]0.220 + $v.O4*[decimal]0.105 + $v.O5*[decimal]0.005
}

# TTM baseline independently reconstructed from FY25 + 9M26 - 9M25.
$ttmRevenue=[decimal]36800+[decimal]29703-[decimal]27116
$ttmNi=[decimal]7161+[decimal]6360-[decimal]5481
$ttmDa=[decimal]1311+[decimal]954-[decimal]986
$ttmCapex=[decimal]739+[decimal]521-[decimal]559
$fy25Wc=[decimal]388+[decimal]1315+[decimal]308-[decimal]1336
$nine26Wc=[decimal]142+[decimal]55+[decimal]564-[decimal]1371
$nine25Wc=[decimal]-679+[decimal]365+[decimal]1676-[decimal]1492
$ttmWc=$fy25Wc+$nine26Wc-$nine25Wc
$ttmLease=[decimal]299+[decimal]182-[decimal]204
$ttmOwnerCash=$ttmNi+$ttmDa-$ttmCapex-$ttmWc-$ttmLease
Write-Output ("TTM revenue={0}; NI common={1}; D&A={2}; capex={3}; WC investment={4}; lease={5}; owner cash={6}" -f $ttmRevenue,$ttmNi,$ttmDa,$ttmCapex,$ttmWc,$ttmLease,$ttmOwnerCash)
Write-Output ("r = 0.0498 + 0.0420 = {0}" -f $r)
Write-Output ("P1 unit correction = (30300-29703)*(63/92) = {0}" -f (N4 (($constantCurrency9mRevenue-$reported9mRevenue)*$q4Weight)))

$modeled=@{}; $assetStep=@{}; $currencyStep=@{}; $marginOnly=@{}; $cashOnly=@{}; $stubOnly=@{}; $joint=@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $modeled[$id]=Value-OperatingCase $id $false $false $false $false $false
    $assetStep[$id]=Value-OperatingCase $id $false $true $false $false $false
    $currencyStep[$id]=Value-OperatingCase $id $true $true $false $false $false
    $marginOnly[$id]=Value-OperatingCase $id $true $true $true $false $false
    $cashOnly[$id]=Value-OperatingCase $id $true $true $false $true $false
    $stubOnly[$id]=Value-OperatingCase $id $true $true $false $false $true
    $joint[$id]=Value-OperatingCase $id $true $true $true $true $true
}
$modeled.O5=Value-O5 $false $false $false
$assetStep.O5=Value-O5 $true $false $false
$currencyStep.O5=Value-O5 $true $true $false
$marginOnly.O5=$currencyStep.O5
$cashOnly.O5=$currencyStep.O5
$stubOnly.O5=Value-O5 $true $true $true
$joint.O5=Value-O5 $true $true $true

$modeledV=@{}; $assetV=@{}; $correctedV=@{}; $jointV=@{}
foreach($id in @('O1','O2','O3','O4','O5')) {
    $modeledV[$id]=$modeled[$id].Value
    $assetV[$id]=$assetStep[$id].Value
    $correctedV[$id]=$currencyStep[$id].Value
    $jointV[$id]=$joint[$id].Value
}

Write-Output 'Outcome|Recomputed model|After investments|Corrected final|Asset effect|Currency/rescue effect|Joint unapplied'
foreach($id in @('O1','O2','O3','O4','O5')) {
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $id,(N4 $modeledV[$id]),(N4 $assetV[$id]),(N4 $correctedV[$id]),(N4 ($assetV[$id]-$modeledV[$id])),(N4 ($correctedV[$id]-$assetV[$id])),(N4 $jointV[$id]))
}
Write-Output ("Weighted|{0}|{1}|{2}|{3}|{4}|{5}" -f (N4 (Weighted $modeledV)),(N4 (Weighted $assetV)),(N4 (Weighted $correctedV)),(N4 ((Weighted $assetV)-(Weighted $modeledV))),(N4 ((Weighted $correctedV)-(Weighted $assetV))),(N4 (Weighted $jointV)))
Write-Output 'Unapplied component effects versus corrected final:'
foreach($id in @('O1','O2','O3','O4','O5')) {
    Write-Output ("{0}|margin={1}|cash={2}|stub={3}" -f $id,(N4 ($marginOnly[$id].Value-$currencyStep[$id].Value)),(N4 ($cashOnly[$id].Value-$currencyStep[$id].Value)),(N4 ($stubOnly[$id].Value-$currencyStep[$id].Value)))
}
$marginV=@{}; $cashV=@{}; $stubV=@{}
foreach($id in @('O1','O2','O3','O4','O5')) {$marginV[$id]=$marginOnly[$id].Value; $cashV[$id]=$cashOnly[$id].Value; $stubV[$id]=$stubOnly[$id].Value}
Write-Output ("Weighted components|margin={0}|cash={1}|stub={2}" -f (N4 ((Weighted $marginV)-(Weighted $correctedV))),(N4 ((Weighted $cashV)-(Weighted $correctedV))),(N4 ((Weighted $stubV)-(Weighted $correctedV))))
Write-Output ("O5 rescue PV={0}; per-share rescue effect={1}" -f (N4 $modeled.O5.RescuePV),(N4 ($modeled.O5.RescuePV/$shares)))
Write-Output ("Probability sum={0}" -f ([decimal]0.180+[decimal]0.490+[decimal]0.220+[decimal]0.105+[decimal]0.005))
Write-Output 'Corrected P5-ratios-held fade sensitivity:'
foreach($id in @('O1','O2','O3','O4')) {$pf=Value-HoldP5 $id; Write-Output ("{0}|held={1}|corrected={2}|fade effect={3}" -f $id,(N4 $pf),(N4 $currencyStep[$id].Value),(N4 ($currencyStep[$id].Value-$pf)))}
