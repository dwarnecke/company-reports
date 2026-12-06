$ErrorActionPreference = 'Stop'

# All calculations use System.Decimal. Discount factors are built by repeated
# multiplication; no Math.Pow or floating-point exponentiation is used.
$known = [decimal]2 + [decimal]3
Write-Output "Known decimal test: 2 + 3 = $known"

$r = [decimal]0.0918
$shares = [decimal]1157
$debt = [decimal]8550
$leaseLiability = [decimal]1735
$baseRevenue = [decimal]39387
$baseNwc = $baseRevenue * [decimal]0.01
$baseFixedAssets = [decimal]31216 + [decimal]4549 + [decimal]2796
$operatingCash = [decimal]5000
$stubFcf = ([decimal]10000 - [decimal]7968) * [decimal]29 / [decimal]92
$excessAssets = [decimal]5763 + $stubFcf
$q4Revenue = ([decimal]36800 * ([decimal]1 + [decimal]0.106)) - [decimal]29703
$q4FutureWeight = [decimal]63 / [decimal]92
$fy27Weight = [decimal]302 / [decimal]365
$q3ExOneOffAnnualRevenue = ([decimal]10270 - ([decimal]5290 * [decimal]0.01)) * [decimal]4

$baseSegments = @{
    ERP = [decimal]21523
    OtherCloud = [decimal]2998
    Support = [decimal]9898
    License = [decimal]847
    Services = [decimal]4121
}

function DArray([object[]]$items) {
    $answer = @()
    foreach ($item in $items) { $answer += [decimal]$item }
    return $answer
}

function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function P1([decimal]$x) { return ('{0:N1}%' -f ($x * [decimal]100)) }

$outcomes = @{}

$outcomes['O1'] = @{
    Name='Autonomous Expansion'; Probability=[decimal]0.180; Fy27Growth=[decimal]0.119; G=[decimal]0.025
    P1RawGrowth=@{ERP=[decimal]0.27;OtherCloud=[decimal]0.35;Support=[decimal]-0.09;License=[decimal]-0.25;Services=[decimal]-0.04}
    ERP=DArray @(0.20,0.17,0.14,0.12,0.10,0.08,0.07,0.06,0.05)
    OtherCloud=DArray @(0.30,0.27,0.24,0.20,0.17,0.14,0.12,0.10,0.08)
    Support=DArray @(-0.10,-0.11,-0.12,-0.13,-0.14,-0.14,-0.13,-0.12,-0.10)
    License=DArray @(-0.30,-0.30,-0.28,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12)
    Services=DArray @(-0.02,-0.01,0,0.01,0.02,0.02,0.02,0.02,0.02)
    OpMargin=DArray @(0.300,0.315,0.330,0.345,0.360,0.370,0.375,0.380,0.380,0.380)
    Da=DArray @(0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022)
    Capex=DArray @(0.024,0.024,0.024,0.024,0.024,0.023,0.023,0.023,0.022,0.022)
    OtherReinv=DArray @(0.025,0.025,0.024,0.023,0.022,0.020,0.018,0.017,0.016,0.015)
    Lease=DArray @(0.007,0.007,0.007,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006)
    Nwc=DArray @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
    Sbc=DArray @(0.040,0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.030)
    DebtRate=DArray @(0.060,0.058,0.056,0.055,0.054,0.054,0.054,0.054,0.054,0.054)
    Tax=[decimal]0.29
    AiShare=DArray @(0.03,0.05,0.07,0.09,0.11,0.13,0.15,0.16,0.17,0.18)
    Estate=DArray @(0.45,0.35,0.27,0.20,0.14,0.10,0.07,0.05,0.03,0.02)
}

$outcomes['O2'] = @{
    Name='Cloud Conversion'; Probability=[decimal]0.490; Fy27Growth=[decimal]0.108; G=[decimal]0.0225
    P1RawGrowth=@{ERP=[decimal]0.25;OtherCloud=[decimal]0.15;Support=[decimal]-0.09;License=[decimal]-0.25;Services=[decimal]-0.04}
    ERP=DArray @(0.17,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04)
    OtherCloud=DArray @(0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.04,0.03)
    Support=DArray @(-0.11,-0.12,-0.13,-0.14,-0.14,-0.13,-0.12,-0.10,-0.08)
    License=DArray @(-0.30,-0.30,-0.28,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12)
    Services=DArray @(-0.03,-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01)
    OpMargin=DArray @(0.295,0.305,0.315,0.325,0.330,0.335,0.340,0.345,0.350,0.355)
    Da=DArray @(0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022)
    Capex=DArray @(0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022)
    OtherReinv=DArray @(0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.010,0.011,0.012)
    Lease=DArray @(0.007,0.007,0.007,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006)
    Nwc=DArray @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
    Sbc=DArray @(0.040,0.039,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.030)
    DebtRate=DArray @(0.060,0.058,0.056,0.055,0.054,0.054,0.054,0.054,0.054,0.054)
    Tax=[decimal]0.29
    AiShare=DArray @(0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.08,0.09,0.09)
    Estate=DArray @(0.50,0.40,0.31,0.23,0.17,0.13,0.09,0.06,0.04,0.03)
}

$outcomes['O3'] = @{
    Name='Deferred Estate'; Probability=[decimal]0.220; Fy27Growth=[decimal]0.050; G=[decimal]0.015
    P1RawGrowth=@{ERP=[decimal]0.18;OtherCloud=[decimal]0.05;Support=[decimal]-0.04;License=[decimal]-0.15;Services=[decimal]-0.03}
    ERP=DArray @(0.07,0.05,0.04,0.03,0.02,0.02,0.02,0.02,0.02)
    OtherCloud=DArray @(0.03,0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01)
    Support=DArray @(-0.03,-0.03,-0.03,-0.04,-0.04,-0.04,-0.03,-0.03,-0.02)
    License=DArray @(-0.15,-0.15,-0.12,-0.10,-0.08,-0.07,-0.06,-0.05,-0.04)
    Services=DArray @(-0.02,-0.01,0,0,0,0,0,0,0)
    OpMargin=DArray @(0.280,0.275,0.270,0.265,0.260,0.255,0.255,0.250,0.250,0.250)
    Da=DArray @(0.032,0.032,0.031,0.031,0.030,0.029,0.028,0.027,0.026,0.025)
    Capex=DArray @(0.020,0.020,0.021,0.022,0.023,0.024,0.025,0.025,0.025,0.025)
    OtherReinv=DArray @(0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008)
    Lease=DArray @(0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007)
    Nwc=DArray @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    Sbc=DArray @(0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.028)
    DebtRate=DArray @(0.060,0.060,0.061,0.062,0.063,0.064,0.065,0.065,0.065,0.065)
    Tax=[decimal]0.29
    AiShare=DArray @(0.005,0.010,0.015,0.020,0.025,0.030,0.035,0.040,0.045,0.050)
    Estate=DArray @(0.65,0.60,0.55,0.50,0.45,0.40,0.35,0.30,0.25,0.20)
}

$outcomes['O4'] = @{
    Name='Core Displacement'; Probability=[decimal]0.105; Fy27Growth=[decimal]-0.030; G=[decimal]0.000
    P1RawGrowth=@{ERP=[decimal]0.05;OtherCloud=[decimal]0.00;Support=[decimal]-0.10;License=[decimal]-0.25;Services=[decimal]-0.06}
    ERP=DArray @(-0.01,-0.03,-0.05,-0.06,-0.06,-0.05,-0.04,-0.02,-0.015)
    OtherCloud=DArray @(0,-0.02,-0.04,-0.05,-0.05,-0.04,-0.03,-0.015,-0.01)
    Support=DArray @(-0.12,-0.12,-0.12,-0.10,-0.08,-0.07,-0.06,-0.03,-0.02)
    License=DArray @(-0.25,-0.22,-0.20,-0.18,-0.16,-0.14,-0.12,-0.07,-0.05)
    Services=DArray @(-0.05,-0.05,-0.05,-0.04,-0.03,-0.02,-0.02,0,0)
    OpMargin=DArray @(0.220,0.180,0.120,0.060,0.020,-0.020,-0.010,0.010,0.030,0.050)
    Da=DArray @(0.033,0.034,0.035,0.036,0.036,0.035,0.034,0.033,0.032,0.031)
    Capex=DArray @(0.018,0.018,0.020,0.022,0.024,0.025,0.025,0.024,0.023,0.022)
    OtherReinv=DArray @(0.020,0.025,0.030,0.025,0.020,0.015,0.010,0.008,0.005,0.003)
    Lease=DArray @(0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007)
    Nwc=DArray @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    Sbc=DArray @(0.035,0.034,0.033,0.032,0.030,0.028,0.026,0.024,0.022,0.020)
    DebtRate=DArray @(0.070,0.072,0.075,0.078,0.080,0.082,0.085,0.087,0.089,0.090)
    Tax=[decimal]0.29
    AiShare=DArray @(0.01,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020)
    Estate=DArray @(0.55,0.45,0.35,0.25,0.18,0.12,0.08,0.05,0.03,0.02)
}

$results = @{}
$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

foreach ($id in @('O1','O2','O3','O4')) {
    $o = $outcomes[$id]
    $fy27Revenue = ([decimal]36800 * ([decimal]1 + [decimal]0.106)) * ([decimal]1 + $o.Fy27Growth)
    $p1Total = ($q4Revenue * $q4FutureWeight) + ($fy27Revenue * $fy27Weight)
    $raw = @{}
    $rawSum = [decimal]0
    foreach ($seg in @('ERP','OtherCloud','Support','License','Services')) {
        $raw[$seg] = $baseSegments[$seg] * ([decimal]1 + $o.P1RawGrowth[$seg])
        $rawSum += $raw[$seg]
    }
    $scale = $p1Total / $rawSum
    $segments = @{}
    foreach ($seg in @('ERP','OtherCloud','Support','License','Services')) {
        $segments[$seg] = @($raw[$seg] * $scale)
        $growthArray = $o[$seg]
        for ($t=1; $t -lt 10; $t++) {
            $segments[$seg] += $segments[$seg][$t-1] * ([decimal]1 + $growthArray[$t-1])
        }
    }

    $rows = @()
    $priorRevenue = $baseRevenue
    $priorNwc = $baseNwc
    $fixed = $baseFixedAssets
    $pvFlows = [decimal]0
    $df = [decimal]1
    for ($t=0; $t -lt 10; $t++) {
        $rev = [decimal]0
        foreach ($seg in @('ERP','OtherCloud','Support','License','Services')) { $rev += $segments[$seg][$t] }
        $growth = ($rev / $priorRevenue) - [decimal]1
        $ebit = $rev * $o.OpMargin[$t]
        $finance = -$debt * $o.DebtRate[$t]
        $otherNonOp = [decimal]-50
        $pbt = $ebit + $finance + $otherNonOp
        if ($pbt -gt [decimal]0) { $tax = $pbt * $o.Tax } else { $tax = [decimal]0 }
        $pat = $pbt - $tax
        if ($pat -gt [decimal]0) { $nci = $pat * [decimal]0.01 } else { $nci = [decimal]0 }
        $ni = $pat - $nci
        $da = $rev * $o.Da[$t]
        $capex = $rev * $o.Capex[$t]
        $nwc = $rev * $o.Nwc[$t]
        $wcInv = $nwc - $priorNwc
        $lease = $rev * $o.Lease[$t]
        $otherReinv = $rev * $o.OtherReinv[$t]
        $ocf = $ni + $da - $capex - $wcInv - $lease - $otherReinv
        $sbc = $rev * $o.Sbc[$t]
        $fixed = $fixed + $capex + $otherReinv - $da
        $investedCapital = $fixed + $nwc + $operatingCash - $leaseLiability
        $bookPlug = $investedCapital - $debt
        $df = $df * ([decimal]1 + $r)
        $pv = $ocf / $df
        $pvFlows += $pv
        $rows += @{
            T=$t+1; End=$periodEnds[$t]; Revenue=$rev; Growth=$growth; EBIT=$ebit; OpMargin=$o.OpMargin[$t]
            Finance=$finance; OtherNonOp=$otherNonOp; PBT=$pbt; Tax=$tax; NCI=$nci; NI=$ni; DA=$da; Capex=$capex
            NWC=$nwc; WCInv=$wcInv; Lease=$lease; OtherReinv=$otherReinv; OCF=$ocf; OCFMargin=$ocf/$rev; SBC=$sbc
            Fixed=$fixed; IC=$investedCapital; BookPlug=$bookPlug; PV=$pv; Core=$segments.ERP[$t]+$segments.OtherCloud[$t]+$segments.Support[$t]
            LegacyShare=($segments.Support[$t]+$segments.License[$t])/$rev; AiShare=$o.AiShare[$t]; Estate=$o.Estate[$t]
        }
        $priorRevenue = $rev
        $priorNwc = $nwc
    }

    $last = $rows[9]
    $rev11 = $last.Revenue * ([decimal]1 + $o.G)
    $ebit11 = $rev11 * $o.OpMargin[9]
    $finance11 = -$debt * $o.DebtRate[9]
    $pbt11 = $ebit11 + $finance11 + [decimal]-50
    if ($pbt11 -gt [decimal]0) { $tax11 = $pbt11 * $o.Tax } else { $tax11 = [decimal]0 }
    $pat11 = $pbt11 - $tax11
    if ($pat11 -gt [decimal]0) { $nci11 = $pat11 * [decimal]0.01 } else { $nci11 = [decimal]0 }
    $ni11 = $pat11 - $nci11
    $da11 = $rev11 * $o.Da[9]
    $capex11 = $rev11 * $o.Capex[9]
    $nwc11 = $rev11 * $o.Nwc[9]
    $wcInv11 = $nwc11 - $last.NWC
    $lease11 = $rev11 * $o.Lease[9]
    $otherReinv11 = $rev11 * $o.OtherReinv[9]
    $ocf11 = $ni11 + $da11 - $capex11 - $wcInv11 - $lease11 - $otherReinv11
    $terminal = $ocf11 / ($r - $o.G)
    $pvTerminal = $terminal / $df
    $equity = $pvFlows + $pvTerminal + $excessAssets
    $perShare = $equity / $shares

    $nopat11 = $ebit11 * ([decimal]1 - $o.Tax)
    $netReinv11 = $capex11 + $wcInv11 + $lease11 + $otherReinv11 - $da11
    if ($nopat11 -ne [decimal]0) { $reinvRate = $netReinv11 / $nopat11 } else { $reinvRate = [decimal]0 }
    if ($reinvRate -ne [decimal]0) { $impliedRonic = $o.G / $reinvRate } else { $impliedRonic = [decimal]0 }
    $fixed11 = $last.Fixed + $capex11 + $otherReinv11 - $da11
    $ic11 = $fixed11 + $nwc11 + $operatingCash - $leaseLiability
    $nopat10 = $last.EBIT * ([decimal]1 - $o.Tax)
    $deltaIc = $ic11 - $last.IC
    if ($deltaIc -ne [decimal]0) { $bsRonic = ($nopat11 - $nopat10) / $deltaIc } else { $bsRonic = [decimal]0 }

    $sens = @{}
    foreach ($rateName in @('Low','High')) {
        if ($rateName -eq 'Low') { $rate = $r - [decimal]0.01 } else { $rate = $r + [decimal]0.01 }
        $d = [decimal]1
        $pvf = [decimal]0
        foreach ($row in $rows) { $d = $d * ([decimal]1 + $rate); $pvf += $row.OCF / $d }
        $pvt = ($ocf11 / ($rate - $o.G)) / $d
        $sens[$rateName] = ($pvf + $pvt + $excessAssets) / $shares
    }

    # Pre-fade sensitivity: revenue path is unchanged, but P5 operating,
    # D&A, capex, lease, strategic-reinvestment, debt-rate and tax ratios are
    # held for P6-P10 and terminal cash flow.
    $pfPv = [decimal]0
    $pfDf = [decimal]1
    $pfPriorNwc = $baseNwc
    $pfOcf = @()
    for ($t=0; $t -lt 10; $t++) {
        $rr = $rows[$t].Revenue
        if ($t -lt 5) {
            $pfOcf += $rows[$t].OCF
            $pfPriorNwc = $rows[$t].NWC
        } else {
            $pfEbit = $rr * $o.OpMargin[4]
            $pfPbt = $pfEbit - ($debt * $o.DebtRate[4]) - [decimal]50
            if ($pfPbt -gt [decimal]0) { $pfTax = $pfPbt * $o.Tax } else { $pfTax = [decimal]0 }
            $pfPat = $pfPbt - $pfTax
            if ($pfPat -gt [decimal]0) { $pfNci = $pfPat * [decimal]0.01 } else { $pfNci = [decimal]0 }
            $pfNi = $pfPat - $pfNci
            $pfDa = $rr * $o.Da[4]
            $pfCapex = $rr * $o.Capex[4]
            $pfNwc = $rr * $o.Nwc[4]
            $pfWcInv = $pfNwc - $pfPriorNwc
            $pfLease = $rr * $o.Lease[4]
            $pfOther = $rr * $o.OtherReinv[4]
            $pfOcf += $pfNi + $pfDa - $pfCapex - $pfWcInv - $pfLease - $pfOther
            $pfPriorNwc = $pfNwc
        }
    }
    foreach ($cf in $pfOcf) { $pfDf = $pfDf * ([decimal]1 + $r); $pfPv += $cf / $pfDf }
    $pfRev11 = $last.Revenue * ([decimal]1 + $o.G)
    $pfPbt11 = ($pfRev11 * $o.OpMargin[4]) - ($debt * $o.DebtRate[4]) - [decimal]50
    if ($pfPbt11 -gt [decimal]0) { $pfTax11 = $pfPbt11 * $o.Tax } else { $pfTax11 = [decimal]0 }
    $pfPat11 = $pfPbt11 - $pfTax11
    if ($pfPat11 -gt [decimal]0) { $pfNci11 = $pfPat11 * [decimal]0.01 } else { $pfNci11 = [decimal]0 }
    $pfNi11 = $pfPat11 - $pfNci11
    $pfNwc11 = $pfRev11 * $o.Nwc[4]
    $pfOcf11 = $pfNi11 + ($pfRev11*$o.Da[4]) - ($pfRev11*$o.Capex[4]) - ($pfNwc11-$pfPriorNwc) - ($pfRev11*$o.Lease[4]) - ($pfRev11*$o.OtherReinv[4])
    $pfValue = ($pfPv + (($pfOcf11/($r-$o.G))/$pfDf) + $excessAssets) / $shares

    $results[$id] = @{
        Rows=$rows; Segments=$segments; P1=$p1Total; Fy27=$fy27Revenue; Scale=$scale; PVFlows=$pvFlows; PVTerminal=$pvTerminal
        Equity=$equity; PerShare=$perShare; Rev11=$rev11; Ocf11=$ocf11; Terminal=$terminal; ReinvRate=$reinvRate
        Ronic=$impliedRonic; BsRonic=$bsRonic; Ic11=$ic11; Nopat11=$nopat11; NetReinv11=$netReinv11
        SensLow=$sens.Low; SensHigh=$sens.High; PreFade=$pfValue
    }
}

Write-Output ("Stub FCF accrued to valuation date = {0}; excess assets = {1}; Q3 ex-one-off annualized revenue = {2}" -f (F2 $stubFcf),(F2 $excessAssets),(F2 $q3ExOneOffAnnualRevenue))

foreach ($id in @('O1','O2','O3','O4')) {
    $o = $outcomes[$id]; $res = $results[$id]
    Write-Output ""
    Write-Output "## $id $($o.Name)"
    if ($id -eq 'O1') {
        $price = @{ERP=DArray @(0.03,0.03,0.02);OtherCloud=DArray @(0.04,0.03,0.02);Support=DArray @(0.02,0.02,0.02);License=DArray @(0,0,0);Services=DArray @(0.03,0.03,0.03)}
    } elseif ($id -eq 'O2') {
        $price = @{ERP=DArray @(0.03,0.025,0.02);OtherCloud=DArray @(0.03,0.02,0.02);Support=DArray @(0.02,0.02,0.02);License=DArray @(0,0,0);Services=DArray @(0.03,0.03,0.03)}
    } elseif ($id -eq 'O3') {
        $price = @{ERP=DArray @(0.025,0.02,0.02);OtherCloud=DArray @(0.025,0.02,0.02);Support=DArray @(0.02,0.02,0.02);License=DArray @(0,0,0);Services=DArray @(0.03,0.03,0.03)}
    } else {
        $price = @{ERP=DArray @(0.01,0.01,0.01);OtherCloud=DArray @(0.01,0.01,0.01);Support=DArray @(0.02,0.01,0.01);License=DArray @(0,0,0);Services=DArray @(0.02,0.02,0.02)}
    }
    Write-Output "### Price/volume driver checkpoints"
    Write-Output "Segment|P1 price|P1 volume|P5 price|P5 volume|P10 price|P10 volume"
    Write-Output "---|---:|---:|---:|---:|---:|---:"
    foreach ($seg in @('ERP','OtherCloud','Support','License','Services')) {
        $g1=($res.Segments[$seg][0]/$baseSegments[$seg])-[decimal]1
        $g5=($res.Segments[$seg][4]/$res.Segments[$seg][3])-[decimal]1
        $g10=($res.Segments[$seg][9]/$res.Segments[$seg][8])-[decimal]1
        $v1=([decimal]1+$g1)/([decimal]1+$price[$seg][0])-[decimal]1
        $v5=([decimal]1+$g5)/([decimal]1+$price[$seg][1])-[decimal]1
        $v10=([decimal]1+$g10)/([decimal]1+$price[$seg][2])-[decimal]1
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $seg,(P1 $price[$seg][0]),(P1 $v1),(P1 $price[$seg][1]),(P1 $v5),(P1 $price[$seg][2]),(P1 $v10))
    }
    Write-Output "### Segment revenue and growth (EURm)"
    Write-Output ('Line|' + (($periodEnds | ForEach-Object { $_ }) -join '|'))
    Write-Output ('---|' + (($periodEnds | ForEach-Object { '---:' }) -join '|'))
    foreach ($seg in @('ERP','OtherCloud','Support','License','Services')) {
        Write-Output ($seg + '|' + (($res.Segments[$seg] | ForEach-Object { F1 $_ }) -join '|'))
    }
    Write-Output ('Group revenue|' + (($res.Rows | ForEach-Object { F1 $_.Revenue }) -join '|'))
    Write-Output ('Growth|' + (($res.Rows | ForEach-Object { P1 $_.Growth }) -join '|'))

    Write-Output "### Income statement (EURm except margins)"
    Write-Output ('Line|' + ($periodEnds -join '|'))
    Write-Output ('---|' + (($periodEnds | ForEach-Object { '---:' }) -join '|'))
    foreach ($line in @('Revenue','EBIT','Finance','OtherNonOp','PBT','Tax','NCI','NI','SBC')) {
        Write-Output ($line + '|' + (($res.Rows | ForEach-Object { F1 $_[$line] }) -join '|'))
    }
    Write-Output ('Operating margin|' + (($res.Rows | ForEach-Object { P1 $_.OpMargin }) -join '|'))

    Write-Output "### Owner cash bridge (EURm except margin)"
    Write-Output ('Line|' + ($periodEnds -join '|'))
    Write-Output ('---|' + (($periodEnds | ForEach-Object { '---:' }) -join '|'))
    Write-Output ('Net income common|' + (($res.Rows | ForEach-Object { F1 $_.NI }) -join '|'))
    Write-Output ('+ D&A|' + (($res.Rows | ForEach-Object { F1 $_.DA }) -join '|'))
    Write-Output ('- capex|' + (($res.Rows | ForEach-Object { F1 $_.Capex }) -join '|'))
    Write-Output ('- WC investment|' + (($res.Rows | ForEach-Object { F1 $_.WCInv }) -join '|'))
    Write-Output ('- lease principal|' + (($res.Rows | ForEach-Object { F1 $_.Lease }) -join '|'))
    Write-Output ('- other reinvestment|' + (($res.Rows | ForEach-Object { F1 $_.OtherReinv }) -join '|'))
    Write-Output ('Owner cash|' + (($res.Rows | ForEach-Object { F1 $_.OCF }) -join '|'))
    Write-Output ('Owner-cash margin|' + (($res.Rows | ForEach-Object { P1 $_.OCFMargin }) -join '|'))

    Write-Output "### Operating balance sheet (EURm)"
    Write-Output ('Line|' + ($periodEnds -join '|'))
    Write-Output ('---|' + (($periodEnds | ForEach-Object { '---:' }) -join '|'))
    Write-Output ('Minimum operating cash|' + (($res.Rows | ForEach-Object { F1 $operatingCash }) -join '|'))
    Write-Output ('Operating NWC|' + (($res.Rows | ForEach-Object { F1 $_.NWC }) -join '|'))
    Write-Output ('Operating fixed assets + goodwill|' + (($res.Rows | ForEach-Object { F1 $_.Fixed }) -join '|'))
    Write-Output ('Lease liability|' + (($res.Rows | ForEach-Object { F1 $leaseLiability }) -join '|'))
    Write-Output ('Invested capital net of lease liability|' + (($res.Rows | ForEach-Object { F1 $_.IC }) -join '|'))
    Write-Output ('Financial debt|' + (($res.Rows | ForEach-Object { F1 $debt }) -join '|'))
    Write-Output ('Operating book-equity plug|' + (($res.Rows | ForEach-Object { F1 $_.BookPlug }) -join '|'))

    Write-Output "### Partition variables"
    Write-Output ('Period|Core cloud+support EURm|2y decline|Below P0/checkpoint|Rival cause|Paid AI/data %|OCF positive|Deferred cohort|Legacy %|Unconverted estate %|Outcome pass')
    Write-Output ('---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:')
    for ($t=0; $t -lt 10; $t++) {
        $row=$res.Rows[$t]
        $twoDecline=0
        if ($t -ge 2 -and $row.Core -lt $res.Rows[$t-1].Core -and $res.Rows[$t-1].Core -lt $res.Rows[$t-2].Core) { $twoDecline=1 }
        $below=0
        if (($t -eq 4 -or $t -eq 9) -and $row.Core -lt [decimal]34419) { $below=1 }
        if ($id -eq 'O4' -and $t -ge 1) { $rival=1 } else { $rival=0 }
        if ($id -eq 'O3' -and $t -ge 4) { $deferred=1 } else { $deferred=0 }
        $pass=0
        if ($id -eq 'O1' -and $t -eq 9 -and $o.AiShare[6] -ge [decimal]0.10 -and $o.AiShare[9] -ge [decimal]0.15) { $pass=1 }
        if ($id -eq 'O2' -and $t -eq 9) { $pass=1 }
        if ($id -eq 'O3' -and ($t -eq 6 -or $t -eq 9) -and $deferred -eq 1 -and (($row.LegacyShare -ge [decimal]0.15) -or ($row.Estate -ge [decimal]0.20))) { $pass=1 }
        if ($id -eq 'O4' -and $t -eq 4 -and $below -eq 1 -and $rival -eq 1) { $pass=1 }
        if ($row.OCF -gt [decimal]0) { $ocfPositive=1 } else { $ocfPositive=0 }
        Write-Output ("P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f ($t+1),(F1 $row.Core),$twoDecline,$below,$rival,(P1 $row.AiShare),$ocfPositive,$deferred,(P1 $row.LegacyShare),(P1 $row.Estate),$pass)
    }

    Write-Output "### Valuation and terminal"
    Write-Output ("PV P1-P10 owner cash={0}; PV terminal={1}; excess assets={2}; equity={3}; per share={4}; r-100bp={5}; r+100bp={6}; P5-ratios-held={7}" -f (F1 $res.PVFlows),(F1 $res.PVTerminal),(F1 $excessAssets),(F1 $res.Equity),(F2 $res.PerShare),(F2 $res.SensLow),(F2 $res.SensHigh),(F2 $res.PreFade))
    Write-Output ("Terminal revenue={0}; owner cash={1}; g={2}; net reinvestment={3}; reinvestment rate={4}; g/reinvestment={5}; balance-sheet marginal RONIC={6}; IC={7}" -f (F1 $res.Rev11),(F1 $res.Ocf11),(P1 $o.G),(F1 $res.NetReinv11),(P1 $res.ReinvRate),(P1 $res.Ronic),(P1 $res.BsRonic),(F1 $res.Ic11))
}

# O5 capital-failure mechanism. P4 includes a EUR5bn owner-funded rescue before
# the formal creditor-loss event; common recovery is zero.
$o5Revenue = DArray @(39500,33575,25181.25,0,0,0,0,0,0,0)
$o5OpMargin = DArray @(0.15,0,-0.25,0,0,0,0,0,0,0)
$o5Ocf = @()
$o5Pv = [decimal]0
$o5Df = [decimal]1
$o5PriorRevenue = $baseRevenue
$o5PriorNwc = $baseNwc
for ($t=0; $t -lt 4; $t++) {
    if ($t -lt 3) {
        $rev=$o5Revenue[$t]; $ebit=$rev*$o5OpMargin[$t]; $pbt=$ebit-($debt*[decimal](0.08+0.01*$t))-[decimal]50
        if ($pbt -gt 0) {$tax=$pbt*[decimal]0.25} else {$tax=[decimal]0}
        $ni=$pbt-$tax
        $da=$rev*[decimal](0.035+0.005*$t); $capex=$rev*[decimal]0.02; $nwc=$rev*[decimal]0.005
        $wc=$nwc-$o5PriorNwc; $lease=$rev*[decimal]0.007; $other=$rev*[decimal](0.03+0.02*$t)
        $cf=$ni+$da-$capex-$wc-$lease-$other
        $o5PriorNwc=$nwc; $o5PriorRevenue=$rev
    } else { $cf=[decimal]-5000 }
    $o5Ocf += $cf; $o5Df=$o5Df*([decimal]1+$r); $o5Pv += $cf/$o5Df
}
$o5Unfloored=$o5Pv+$excessAssets
$o5UnflooredPerShare=$o5Unfloored/$shares
$o5Floored=[decimal]0
Write-Output ""
Write-Output "## O5 Capital Failure"
Write-Output ('Line|2027-10-29|2028-10-29|2029-10-29|2030-10-29')
Write-Output ('---|---:|---:|---:|---:')
Write-Output ('Revenue|' + (($o5Revenue[0..3] | ForEach-Object { F1 $_ }) -join '|'))
Write-Output ('Operating margin|' + (($o5OpMargin[0..3] | ForEach-Object { P1 $_ }) -join '|'))
Write-Output ('Owner cash / (funding)|' + (($o5Ocf | ForEach-Object { F1 $_ }) -join '|'))
Write-Output ('Formal capital trigger|0|0|0|1')
Write-Output ("PV pre-event receipts/funding={0}; excess assets={1}; recovery=0; unfloored equity={2}; unfloored/share={3}; reported floor={4}" -f (F1 $o5Pv),(F1 $excessAssets),(F1 $o5Unfloored),(F2 $o5UnflooredPerShare),(F2 $o5Floored))

$weighted = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) { $weighted += $outcomes[$id].Probability * $results[$id].PerShare }
$weighted += [decimal]0.005 * $o5Floored
Write-Output ""
Write-Output "## Outcome values"
foreach ($id in @('O1','O2','O3','O4')) { Write-Output ("{0}|{1}|{2}|{3}" -f $id,$outcomes[$id].Name,(P1 $outcomes[$id].Probability),(F2 $results[$id].PerShare)) }
Write-Output ("O5|Capital Failure|0.5%|{0}" -f (F2 $o5Floored))
Write-Output ("Probability-weighted scenario value per share={0}" -f (F2 $weighted))
