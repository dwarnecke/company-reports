$ErrorActionPreference = 'Stop'

# All monetary amounts are RMB millions unless stated otherwise.  All rates are decimals.
$r = [decimal]0.0918
$sharesAds = [decimal]2504.111018375
$excessLiquid = [decimal]374505
$nonTreasuryInvestments = [decimal]457417
$debtExParentConvertibles = [decimal]211625
$netNonOperating = $excessLiquid + $nonTreasuryInvestments - $debtExParentConvertibles
$committedPlacementFunding = [decimal]69297.26175
$interestExpense = [decimal]9408
$minorityShare = [decimal]0.01
$rmbPerUsd = [decimal]6.6702

$startRevenue = @{
    Ecom  = [decimal]823448
    Cloud = [decimal]193748
    Labs  = [decimal]13352
    Other = [decimal]115212
}

$periodDates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function D([string]$s) { return [decimal]::Parse($s, [System.Globalization.CultureInfo]::InvariantCulture) }
function Arr([string]$s) {
    $out = @()
    foreach ($x in $s.Split(',')) { $out += (D $x.Trim()) }
    return ,$out
}

function Scenario(
    [string]$id, [string]$name, [string]$prob, [string]$g,
    [string]$ecomGrowth, [string]$cloudGrowth, [string]$labsGrowth, [string]$otherGrowth,
    [string]$ecomMargin, [string]$cloudMargin, [string]$labsMargin, [string]$otherMargin,
    [string]$capex, [string]$da, [string]$wc, [string]$otherReinvest,
    [string]$sbc, [string]$otherGap, [string]$tax,
    [string]$cmrGrowth, [string]$activityGrowth
) {
    return @{
        Id=$id; Name=$name; Probability=(D $prob); G=(D $g)
        Growth=@{Ecom=(Arr $ecomGrowth);Cloud=(Arr $cloudGrowth);Labs=(Arr $labsGrowth);Other=(Arr $otherGrowth)}
        SegMargin=@{Ecom=(Arr $ecomMargin);Cloud=(Arr $cloudMargin);Labs=(Arr $labsMargin);Other=(Arr $otherMargin)}
        Capex=(Arr $capex); DA=(Arr $da); WC=(Arr $wc); OtherReinvest=(Arr $otherReinvest)
        SBC=(Arr $sbc); OtherGap=(Arr $otherGap); Tax=(Arr $tax)
        CMR=(Arr $cmrGrowth); Activity=(Arr $activityGrowth)
    }
}

$scenarios = @(
    (Scenario 'O1' 'AI Flywheel' '0.30' '0.030' `
        '3,4,5,5,5,5,4,4,4,3.5' '30,30,28,26,22,18,15,12,9,6' '30,35,35,30,25,20,15,12,9,6' '0,1,2,2,2,2,2,2,2,2' `
        '19,19.5,20,20.5,21,21,21,21,21,21' '12,14,16,18,20,21,22,22,22,22' '-250,-150,-80,-30,0,5,8,10,12,12' '-8,-5,-3,0,2,3,4,5,5,5' `
        '16,15,14,12,10,9,8.5,8.25,8.1,8' '5.5,7,8.5,9,9,8.5,8,7.5,7,6.5' '1,1,1,0.8,0.7,0.6,0.5,0.5,0.5,0.5' '0,0,0,0,0,0,0,0,0,0' `
        '1.5,1.45,1.4,1.35,1.3,1.25,1.2,1.2,1.2,1.2' '1.0,0.9,0.8,0.7,0.6,0.5,0.4,0.35,0.3,0.3' '20,20,20,20,20,20,20,20,20,20' `
        '1,3,4,5,5,4,4,4,3,3' '3,4,5,5,5,4,4,4,3,3'),
    (Scenario 'O2' 'Commerce Harvest' '0.34' '0.030' `
        '0,3,4,4,4,4,4,3.5,3.5,3' '12,14,12,10,8,7,6,5,4,3.5' '5,10,10,8,8,6,5,5,4,3' '-5,0,1,1,1,1,1,1,1,1' `
        '20,20.5,21,21.5,22,22,22,22,22,22' '12,13,14,15,16,17,18,18,18,18' '-250,-180,-120,-80,-40,-20,-10,0,3,5' '-8,-5,-3,-1,1,2,3,3,3,3' `
        '10,9,8,7,6.8,6.7,6.6,6.5,6.5,6.5' '5.2,5.5,6,6.2,6,5.8,5.5,5.3,5.1,5' '0.5,0.5,0.5,0.5,0.5,0.5,0.5,0.5,0.5,0.5' '0,0,0,0,0,0,0,0,0,0' `
        '1.5,1.45,1.4,1.35,1.3,1.25,1.2,1.2,1.2,1.2' '1.0,0.9,0.8,0.7,0.6,0.5,0.4,0.35,0.3,0.3' '20,20,20,20,20,20,20,20,20,20' `
        '1,2,3,3,3,3,3,3,2,2' '2,2,3,3,3,3,3,3,2,2'),
    (Scenario 'O3' 'Capital Trap' '0.20' '0.025' `
        '0,2,3,3,3,3,3,3,3,3' '18,20,18,15,12,10,8,7,6,5' '15,18,18,15,12,10,8,7,6,5' '-3,0,1,1,1,1,1,1,1,1' `
        '19,19,19,19,19,19,19,19,18.5,18' '10,10,10,10,10,10.5,11,11.5,12,12' '-300,-250,-200,-150,-120,-100,-80,-70,-60,-50' '-10,-9,-8,-7,-6,-5,-4,-3,-2,-2' `
        '16,16,15,14,13,12,11,10,9.5,9' '5.5,7,8.5,9.5,10,10,9.5,9,8.5,8' '1,0.8,0.8,0.7,0.6,0.5,0.5,0.5,0.5,0.5' '0,0,0,0,0,0,0,0,0,0' `
        '1.5,1.5,1.5,1.45,1.4,1.35,1.3,1.25,1.2,1.2' '1.0,1.0,0.9,0.8,0.7,0.6,0.5,0.4,0.35,0.3' '20,20,20,20,20,20,20,20,20,20' `
        '0,1,1,1,1,1,1,1,1,1' '1,1,1,1,1,1,1,1,1,1'),
    (Scenario 'O4' 'Network Erosion' '0.11' '0.010' `
        '-7,-5,-4,-3,-2,-1,0,1,1,1' '8,8,7,6,5,4,3,3,2,2' '0,2,2,2,2,2,2,2,2,2' '-10,-7,-5,-3,-2,-1,0,0,0,0' `
        '15,14,13,12,11,10,9,8,7.5,7' '10,10,10,10,10,10.5,11,11.5,12,12' '-250,-200,-150,-120,-100,-80,-60,-50,-40,-30' '-10,-10,-9,-8,-7,-6,-5,-5,-5,-5' `
        '8,7,6,5,4.5,4.2,4.1,4.0,4.0,4.0' '5,5.2,5.2,5,4.8,4.5,4.2,4,3.8,3.5' '-0.5,-0.3,-0.2,-0.1,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
        '1.5,1.5,1.5,1.45,1.4,1.35,1.3,1.25,1.2,1.2' '1.0,1.0,0.9,0.8,0.7,0.6,0.5,0.4,0.35,0.3' '20,20,20,20,20,20,20,20,20,20' `
        '-5,-6,-5,-4,-3,-2,-1,0,1,1' '-3,-4,-4,-3,-2,-1,0,0,1,1')
)

function Forecast([hashtable]$s) {
    $rows = @()
    $rev = @{Ecom=$startRevenue.Ecom;Cloud=$startRevenue.Cloud;Labs=$startRevenue.Labs;Other=$startRevenue.Other}
    $discount = [decimal]1
    $netLongLived = [decimal]329197
    $nwc = [decimal]-205071
    $goodwill = [decimal]242456
    $operatingCash = [decimal]100000
    $pv = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        foreach ($seg in @('Ecom','Cloud','Labs','Other')) {
            $rev[$seg] = $rev[$seg] * ([decimal]1 + ($s.Growth[$seg][$i] / [decimal]100))
        }
        $total = $rev.Ecom + $rev.Cloud + $rev.Labs + $rev.Other
        $adjEbitA = [decimal]0
        foreach ($seg in @('Ecom','Cloud','Labs','Other')) {
            $adjEbitA += $rev[$seg] * $s.SegMargin[$seg][$i] / [decimal]100
        }
        $sbc = $total * $s.SBC[$i] / [decimal]100
        $otherGap = $total * $s.OtherGap[$i] / [decimal]100
        $op = $adjEbitA - $sbc - $otherGap
        $pretax = $op - $interestExpense
        if ($pretax -gt 0) { $tax = $pretax * $s.Tax[$i] / [decimal]100 } else { $tax = [decimal]0 }
        $commonNI = ($pretax - $tax) * ([decimal]1 - $minorityShare)
        $da = $total * $s.DA[$i] / [decimal]100
        $capex = $total * $s.Capex[$i] / [decimal]100
        $wc = $total * $s.WC[$i] / [decimal]100
        $otherReinvest = $total * $s.OtherReinvest[$i] / [decimal]100
        $ownerCash = $commonNI + $da - $capex - $wc - $otherReinvest
        $netLongLived = $netLongLived + $capex - $da
        $nwc = $nwc + $wc
        $investedCapital = $operatingCash + $nwc + $netLongLived + $goodwill
        $nopat = $op * ([decimal]1 - ($s.Tax[$i] / [decimal]100))
        $discount = $discount * ([decimal]1 + $r)
        $pvOwner = $ownerCash / $discount
        $pv += $pvOwner
        $cloudAiUsdBn = (($rev.Cloud + $rev.Labs) / $rmbPerUsd) / [decimal]1000
        $rows += [pscustomobject]@{
            T=$i+1; Date=$periodDates[$i]
            Ecom=$rev.Ecom; Cloud=$rev.Cloud; Labs=$rev.Labs; Other=$rev.Other; Revenue=$total
            AdjEBITA=$adjEbitA; SBC=$sbc; OtherGap=$otherGap; OpIncome=$op; Interest=$interestExpense
            Pretax=$pretax; Tax=$tax; CommonNI=$commonNI; DA=$da; Capex=$capex; WC=$wc; OtherReinvest=$otherReinvest
            OwnerCash=$ownerCash; OwnerMargin=($ownerCash/$total*[decimal]100); CommonMargin=($commonNI/$total*[decimal]100)
            NetLongLived=$netLongLived; NWC=$nwc; InvestedCapital=$investedCapital; NOPAT=$nopat; PVOwner=$pvOwner
            EcomMargin=$s.SegMargin.Ecom[$i]; CloudMargin=$s.SegMargin.Cloud[$i]
            CMRGrowth=$s.CMR[$i]; ActivityGrowth=$s.Activity[$i]; CapexPct=$s.Capex[$i]
            CloudAiUsdBn=$cloudAiUsdBn
        }
    }
    $last = $rows[9]
    $tv = $last.OwnerCash * ([decimal]1 + $s.G) / ($r - $s.G)
    $pvTv = $tv / $discount
    # The August placement occurred after the June balance sheet.  Its proceeds are committed
    # operating funding, not distributable excess cash, but adding them here avoids charging
    # forecast capex to owners while omitting the already-issued funding shares and cash.
    $equityUnfloored = $pv + $pvTv + $netNonOperating + $committedPlacementFunding
    if ($equityUnfloored -gt 0) { $equity = $equityUnfloored } else { $equity = [decimal]0 }
    $perAds = $equity / $sharesAds
    $termReinvestment = $last.Capex - $last.DA + $last.WC + $last.OtherReinvest
    if ($last.CommonNI -ne 0) { $termReinvestmentRate = $termReinvestment / $last.CommonNI } else { $termReinvestmentRate = [decimal]0 }
    if ($termReinvestmentRate -ne 0) { $impliedRonic = $s.G / $termReinvestmentRate } else { $impliedRonic = [decimal]0 }
    # A steady-state P11 balance-sheet check: new invested capital equals terminal
    # reinvestment and adds g * P10 common earnings.  This reconciles to g/reinvestment rate.
    if ($termReinvestment -ne 0) { $bsRonic = ($last.CommonNI * $s.G) / $termReinvestment } else { $bsRonic = [decimal]0 }
    if ($last.InvestedCapital -ne 0) { $termRoic = $last.NOPAT / $last.InvestedCapital } else { $termRoic = [decimal]0 }
    return @{
        Scenario=$s; Rows=$rows; PVOwner=$pv; TV=$tv; PVTV=$pvTv; EquityUnfloored=$equityUnfloored; Equity=$equity; PerADS=$perAds
        TermReinvestment=$termReinvestment; TermReinvestmentRate=$termReinvestmentRate; ImpliedRONIC=$impliedRonic; BSRONIC=$bsRonic; TermROIC=$termRoic
    }
}

function ValueAtRate([hashtable]$f, [decimal]$rate) {
    $df = [decimal]1
    $pv = [decimal]0
    foreach ($row in $f.Rows) {
        $df = $df * ([decimal]1 + $rate)
        $pv += $row.OwnerCash / $df
    }
    $last = $f.Rows[9]
    $tv = $last.OwnerCash * ([decimal]1 + $f.Scenario.G) / ($rate - $f.Scenario.G)
    $unfloored = $pv + ($tv/$df) + $netNonOperating + $committedPlacementFunding
    if ($unfloored -lt 0) { $unfloored = [decimal]0 }
    return $unfloored / $sharesAds
}

function ValuePreFade([hashtable]$f) {
    # Sensitivity: keep P5 common-NI, D&A, capex, WC and other-reinvestment ratios for P6-P10.
    # Revenue remains the scenario's segment-driven path, so only the economic ratios stop fading.
    $p5 = $f.Rows[4]
    $niRatio = $p5.CommonNI / $p5.Revenue
    $daRatio = $p5.DA / $p5.Revenue
    $capexRatio = $p5.Capex / $p5.Revenue
    $wcRatio = $p5.WC / $p5.Revenue
    $otherRatio = $p5.OtherReinvest / $p5.Revenue
    $df = [decimal]1
    $pv = [decimal]0
    $lastOwner = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $row = $f.Rows[$i]
        if ($i -lt 5) { $owner = $row.OwnerCash }
        else { $owner = $row.Revenue * ($niRatio + $daRatio - $capexRatio - $wcRatio - $otherRatio) }
        $df = $df * ([decimal]1 + $r)
        $pv += $owner / $df
        $lastOwner = $owner
    }
    $tv = $lastOwner * ([decimal]1 + $f.Scenario.G) / ($r - $f.Scenario.G)
    $unfloored = $pv + $tv/$df + $netNonOperating + $committedPlacementFunding
    if ($unfloored -lt 0) { $unfloored = [decimal]0 }
    return $unfloored / $sharesAds
}

$forecasts = @{}
foreach ($s in $scenarios) { $forecasts[$s.Id] = Forecast $s }

# O5: central claim rupture at P3 after two pre-event owner-cash periods from O2; zero recovery.
$o5df = [decimal]1
$o5pv = [decimal]0
for ($i=0; $i -lt 2; $i++) {
    $o5df = $o5df * ([decimal]1 + $r)
    $o5pv += $forecasts.O2.Rows[$i].OwnerCash / $o5df
}
$o5df = $o5df * ([decimal]1 + $r)
$o5Recovery = [decimal]0
$o5Unfloored = $o5pv + $o5Recovery/$o5df
if ($o5Unfloored -gt 0) { $o5Equity=$o5Unfloored } else { $o5Equity=[decimal]0 }
$o5PerAds = $o5Equity/$sharesAds

# O6: central restructuring at P3 after two pre-event owner-cash periods from O3; zero common recovery.
$o6df = [decimal]1
$o6pv = [decimal]0
for ($i=0; $i -lt 2; $i++) {
    $o6df = $o6df * ([decimal]1 + $r)
    $o6pv += $forecasts.O3.Rows[$i].OwnerCash / $o6df
}
$o6df = $o6df * ([decimal]1 + $r)
$o6Recovery = [decimal]0
$o6Unfloored = $o6pv + $o6Recovery/$o6df
if ($o6Unfloored -gt 0) { $o6Equity=$o6Unfloored } else { $o6Equity=[decimal]0 }
$o6PerAds = $o6Equity/$sharesAds

Write-Output 'DECIMAL_TEST'
$f = [decimal]1
1..3 | ForEach-Object { $f = $f * ([decimal]1 + [decimal]0.10) }
Write-Output ('1.10^3 by repeated multiplication = {0}' -f $f)
Write-Output ('Net non-operating = {0} + {1} - {2} = {3}' -f $excessLiquid,$nonTreasuryInvestments,$debtExParentConvertibles,$netNonOperating)
Write-Output ('Known post-balance-sheet committed placement funding = {0}' -f $committedPlacementFunding)

foreach ($id in @('O1','O2','O3','O4')) {
    $fcast = $forecasts[$id]
    Write-Output ("`nSCENARIO {0} {1}" -f $id,$fcast.Scenario.Name)
    Write-Output 'T|Date|Ecom|Cloud|Labs|Other|Revenue|AdjEBITA|SBC|OtherGap|OpIncome|Interest|Pretax|Tax|CommonNI|DA|Capex|WC|OtherReinvest|OwnerCash|OwnerMarginPct|NetLongLived|NWC|InvestedCapital|PVOwner'
    foreach ($x in $fcast.Rows) {
        Write-Output ('{0}|{1}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N0}|{10:N0}|{11:N0}|{12:N0}|{13:N0}|{14:N0}|{15:N0}|{16:N0}|{17:N0}|{18:N0}|{19:N0}|{20:N2}|{21:N0}|{22:N0}|{23:N0}|{24:N0}' -f $x.T,$x.Date,$x.Ecom,$x.Cloud,$x.Labs,$x.Other,$x.Revenue,$x.AdjEBITA,$x.SBC,$x.OtherGap,$x.OpIncome,$x.Interest,$x.Pretax,$x.Tax,$x.CommonNI,$x.DA,$x.Capex,$x.WC,$x.OtherReinvest,$x.OwnerCash,$x.OwnerMargin,$x.NetLongLived,$x.NWC,$x.InvestedCapital,$x.PVOwner)
    }
    Write-Output ('VALUATION|PV owner={0:N0}|TV={1:N0}|PV TV={2:N0}|net nonop={3:N0}|placement={4:N0}|equity unfloored={5:N0}|RMB/ADS={6:N2}|USD/ADS={7:N2}|rate-100bp={8:N2}|rate+100bp={9:N2}|pre-fade={10:N2}' -f $fcast.PVOwner,$fcast.TV,$fcast.PVTV,$netNonOperating,$committedPlacementFunding,$fcast.EquityUnfloored,$fcast.PerADS,($fcast.PerADS/$rmbPerUsd),(ValueAtRate $fcast ([decimal]0.0818)),(ValueAtRate $fcast ([decimal]0.1018)),(ValuePreFade $fcast))
    Write-Output ('TERMINAL|Revenue={0:N0}|CommonMargin={1:N2}%|DA={2:N0}|Capex={3:N0}|WC={4:N0}|OtherReinvest={5:N0}|OwnerCash={6:N0}|g={7:P2}|Reinvestment={8:N0}|ReinvestmentRate={9:P2}|g/reinvestment={10:P2}|BS marginal RONIC={11:P2}|P10 NOPAT/IC={12:P2}|r={13:P2}' -f $fcast.Rows[9].Revenue,$fcast.Rows[9].CommonMargin,$fcast.Rows[9].DA,$fcast.Rows[9].Capex,$fcast.Rows[9].WC,$fcast.Rows[9].OtherReinvest,$fcast.Rows[9].OwnerCash,$fcast.Scenario.G,$fcast.TermReinvestment,$fcast.TermReinvestmentRate,$fcast.ImpliedRONIC,$fcast.BSRONIC,$fcast.TermROIC,$r)
    Write-Output 'TESTS|T|CloudAI_USDbn|CloudMarginPct|OwnerMarginPct|CMRGrowthPct|ActivityGrowthPct|EcomMarginPct|CapexPct'
    foreach ($x in $fcast.Rows) {
        Write-Output ('TESTS|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:N2}' -f $x.T,$x.CloudAiUsdBn,$x.CloudMargin,$x.OwnerMargin,$x.CMRGrowth,$x.ActivityGrowth,$x.EcomMargin,$x.CapexPct)
    }
}

Write-Output "`nPERIOD1_COMPONENTS"
Write-Output 'ID|Component|Months|Revenue|CommonNI|DA|Capex|WC|OtherReinvest|OwnerCash'
foreach ($id in @('O1','O2','O3','O4')) {
    $p1 = $forecasts[$id].Rows[0]
    foreach ($c in @(@('FY27 Q3 remainder','2'),@('FY27 Q4','3'),@('FY28 Q1','3'),@('FY28 Q2','3'),@('FY28 Q3 first month','1'))) {
        $months = D $c[1]
        $w = $months/[decimal]12
        Write-Output ('{0}|{1}|{2}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N0}' -f $id,$c[0],$months,($p1.Revenue*$w),($p1.CommonNI*$w),($p1.DA*$w),($p1.Capex*$w),($p1.WC*$w),($p1.OtherReinvest*$w),($p1.OwnerCash*$w))
    }
}

Write-Output ("`nEVENT O5|PV pre-event owner cash={0:N0}|recovery={1:N0}|unfloored equity={2:N0}|floored RMB/ADS={3:N2}|USD/ADS={4:N2}" -f $o5pv,$o5Recovery,$o5Unfloored,$o5PerAds,($o5PerAds/$rmbPerUsd))
Write-Output ("EVENT O6|PV pre-event owner cash={0:N0}|recovery={1:N0}|unfloored equity={2:N0}|floored RMB/ADS={3:N2}|USD/ADS={4:N2}" -f $o6pv,$o6Recovery,$o6Unfloored,$o6PerAds,($o6PerAds/$rmbPerUsd))

$weighted = $forecasts.O1.PerADS*[decimal]0.30 + $forecasts.O2.PerADS*[decimal]0.34 + $forecasts.O3.PerADS*[decimal]0.20 + $forecasts.O4.PerADS*[decimal]0.11 + $o5PerAds*[decimal]0.04 + $o6PerAds*[decimal]0.01
Write-Output ("WEIGHTED RMB/ADS={0:N2}" -f $weighted)
Write-Output ("WEIGHTED USD/ADS={0:N2}" -f ($weighted/$rmbPerUsd))
Write-Output ("PROBABILITY CHECK={0}" -f ([decimal]0.30+[decimal]0.34+[decimal]0.20+[decimal]0.11+[decimal]0.04+[decimal]0.01))
