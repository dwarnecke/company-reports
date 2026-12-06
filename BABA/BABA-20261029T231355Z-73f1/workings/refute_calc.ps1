$ErrorActionPreference = 'Stop'

# Load only the stated scenario-driver registry and modeled comparison values.  The audit
# below rebuilds every row independently and never reads the modeled forecast rows.
$modelNoise = . .\model_calc.ps1

$auditR = [decimal]0.0918
$auditShares = [decimal]2504.111018375
$auditNetNonOperating = [decimal]620297
$auditFx = [decimal]6.6702
$auditInterest = [decimal]9408
$auditMinority = [decimal]0.01
$auditStart = @{Ecom=[decimal]823448;Cloud=[decimal]193748;Labs=[decimal]13352;Other=[decimal]115212}
$auditDates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

# June filing: segment revenue 205,862 + 48,437 + 3,338 + 28,803,
# plus unallocated 783, less eliminations 18,270 = consolidated 268,953.
$grossQuarter = [decimal]205862+[decimal]48437+[decimal]3338+[decimal]28803
$revenueConsolidationFactor = [decimal]268953/$grossQuarter
$unallocatedRevenueRatio = [decimal]783/$grossQuarter
$eliminationRevenueRatio = [decimal]18270/$grossQuarter

# June filing: gross segment adjusted EBITA 28,173, less unallocated 163 and
# eliminations 681 = consolidated adjusted EBITA 27,329.
$ebitaConsolidationRatio = ([decimal]-163-[decimal]681)/$grossQuarter

# Conservative external-revenue proxy: all reported intersegment elimination is assigned
# to Cloud + AI, consistent with the old external-cloud disclosure and the purpose of the
# elimination.  This is used only to make the O1 partition test measurable.
$cloudAiExternalShare = ([decimal]48437+[decimal]3338-[decimal]18270)/([decimal]48437+[decimal]3338)

function AuditForecast([hashtable]$s, [bool]$correctO1Target, [bool]$holdP5) {
    $rows=@()
    $seg=@{Ecom=$auditStart.Ecom;Cloud=$auditStart.Cloud;Labs=$auditStart.Labs;Other=$auditStart.Other}
    $netLongLived=[decimal]329197
    $nwc=[decimal]-205071
    $goodwill=[decimal]242456
    $operatingCash=[decimal]100000
    $capitalAccount=$operatingCash+$nwc+$netLongLived+$goodwill
    $discount=[decimal]1
    $pv=[decimal]0
    for($i=0;$i -lt 10;$i++) {
        $driverIndex=$i
        if($holdP5 -and $i -ge 5){$driverIndex=4}
        foreach($name in @('Ecom','Cloud','Labs','Other')) {
            $growth=$s.Growth[$name][$driverIndex]
            if($s.Id -eq 'O1' -and $correctO1Target -and ($name -eq 'Cloud' -or $name -eq 'Labs')) {
                if($i -le 4){$growth=[decimal]38}
                elseif($holdP5){$growth=[decimal]38}
                else{$growth=@([decimal]18,[decimal]14,[decimal]10,[decimal]7,[decimal]4)[$i-5]}
            }
            $seg[$name]=$seg[$name]*([decimal]1+$growth/[decimal]100)
        }
        $gross=$seg.Ecom+$seg.Cloud+$seg.Labs+$seg.Other
        $revenue=$gross*$revenueConsolidationFactor
        $adj=[decimal]0
        foreach($name in @('Ecom','Cloud','Labs','Other')) {
            $adj += $seg[$name]*$s.SegMargin[$name][$driverIndex]/[decimal]100
        }
        $adj += $gross*$ebitaConsolidationRatio
        $sbc=$revenue*$s.SBC[$driverIndex]/[decimal]100
        $otherGap=$revenue*$s.OtherGap[$driverIndex]/[decimal]100
        $op=$adj-$sbc-$otherGap
        $pretax=$op-$auditInterest
        if($pretax -gt 0){$tax=$pretax*$s.Tax[$driverIndex]/[decimal]100}else{$tax=[decimal]0}
        $common=($pretax-$tax)*([decimal]1-$auditMinority)
        $da=$revenue*$s.DA[$driverIndex]/[decimal]100
        $capex=$revenue*$s.Capex[$driverIndex]/[decimal]100
        $wc=$revenue*$s.WC[$driverIndex]/[decimal]100
        $other=$revenue*$s.OtherReinvest[$driverIndex]/[decimal]100
        $owner=$common+$da-$capex-$wc-$other
        $netLongLived=$netLongLived+$capex-$da
        $nwc=$nwc+$wc
        $ic=$operatingCash+$nwc+$netLongLived+$goodwill
        $capitalAccount=$capitalAccount+$common-$owner
        $balanceError=$ic-$capitalAccount
        $discount=$discount*([decimal]1+$auditR)
        $pvOwner=$owner/$discount
        $pv+=$pvOwner
        $externalCloudAi=$seg.Cloud+$seg.Labs
        if($s.Id -eq 'O1'){$externalCloudAi=$externalCloudAi*$cloudAiExternalShare}
        $rows += [pscustomobject]@{
            T=$i+1;Date=$auditDates[$i];Ecom=$seg.Ecom;Cloud=$seg.Cloud;Labs=$seg.Labs;Other=$seg.Other
            GrossRevenue=$gross;Revenue=$revenue;AdjustedEBITA=$adj;SBC=$sbc;OtherGap=$otherGap;OpIncome=$op
            Pretax=$pretax;Tax=$tax;CommonNI=$common;DA=$da;Capex=$capex;WC=$wc;OtherReinvest=$other
            OwnerCash=$owner;OwnerMargin=$owner/$revenue;NetLongLived=$netLongLived;NWC=$nwc;InvestedCapital=$ic
            CapitalAccount=$capitalAccount;BalanceError=$balanceError;PVOwner=$pvOwner;NOPAT=$op*([decimal]1-$s.Tax[$driverIndex]/[decimal]100)
            ExternalCloudAiUsdBn=$externalCloudAi/$auditFx/[decimal]1000;CloudMargin=$s.SegMargin.Cloud[$driverIndex]
            EcomMargin=$s.SegMargin.Ecom[$driverIndex];CMRGrowth=$s.CMR[$driverIndex];ActivityGrowth=$s.Activity[$driverIndex]
            CapexPct=$s.Capex[$driverIndex]
        }
    }
    $last=$rows[9]
    $tv=$last.OwnerCash*([decimal]1+$s.G)/($auditR-$s.G)
    $pvTv=$tv/$discount
    $unfloored=$pv+$pvTv+$auditNetNonOperating
    if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
    $reinvestment=$last.Capex-$last.DA+$last.WC+$last.OtherReinvest
    if($last.NOPAT -ne 0){$reinvestmentRateNopat=$reinvestment/$last.NOPAT}else{$reinvestmentRateNopat=[decimal]0}
    if($reinvestment -ne 0){$ronicNopat=$last.NOPAT*$s.G/$reinvestment}else{$ronicNopat=[decimal]0}
    return @{
        Scenario=$s;Rows=$rows;PV=$pv;TV=$tv;PVTV=$pvTv;Unfloored=$unfloored;Equity=$equity;PerADS=$equity/$auditShares
        Reinvestment=$reinvestment;ReinvestmentRateNOPAT=$reinvestmentRateNopat;RONICNOPAT=$ronicNopat
    }
}

$audit=@{}
$preFade=@{}
$auditOriginalDrivers=@{}
foreach($s in $scenarios){
    $fixO1=($s.Id -eq 'O1')
    $audit[$s.Id]=AuditForecast $s $fixO1 $false
    $preFade[$s.Id]=AuditForecast $s $fixO1 $true
    $auditOriginalDrivers[$s.Id]=AuditForecast $s $false $false
}

# Event paths use the corrected O2/O3 pre-event owner-cash flows.
function EventValue([string]$baseId) {
    $df=[decimal]1;$pv=[decimal]0
    for($i=0;$i -lt 2;$i++){$df=$df*([decimal]1+$auditR);$pv+=$audit[$baseId].Rows[$i].OwnerCash/$df}
    if($pv -gt 0){$eq=$pv}else{$eq=[decimal]0}
    return @{PV=$pv;Equity=$eq;PerADS=$eq/$auditShares}
}
$auditO5=EventValue 'O2'
$auditO6=EventValue 'O3'

$modeled=@{O1=[decimal]1554.35;O2=[decimal]1151.14;O3=[decimal]702.15;O4=[decimal]430.24;O5=[decimal]28.23;O6=[decimal]0}
$modeledExact=@{O1=$forecasts.O1.PerADS;O2=$forecasts.O2.PerADS;O3=$forecasts.O3.PerADS;O4=$forecasts.O4.PerADS;O5=$o5PerAds;O6=$o6PerAds}
$prob=@{O1=[decimal]0.30;O2=[decimal]0.34;O3=[decimal]0.20;O4=[decimal]0.11;O5=[decimal]0.04;O6=[decimal]0.01}
$recomputed=@{O1=$audit.O1.PerADS;O2=$audit.O2.PerADS;O3=$audit.O3.PerADS;O4=$audit.O4.PerADS;O5=$auditO5.PerADS;O6=$auditO6.PerADS}
$weightedModeled=[decimal]0;$weightedAudit=[decimal]0
foreach($id in @('O1','O2','O3','O4','O5','O6')){$weightedModeled+=$modeledExact[$id]*$prob[$id];$weightedAudit+=$recomputed[$id]*$prob[$id]}

Write-Output ('CONSOLIDATION|gross quarter={0}|unallocated={1}|elimination={2}|factor={3}|EBITA ratio={4}' -f $grossQuarter,783,18270,$revenueConsolidationFactor,$ebitaConsolidationRatio)
Write-Output ('EXTERNAL_SHARE|{0}|O1 P5 external USDbn={1:N4}' -f $cloudAiExternalShare,$audit.O1.Rows[4].ExternalCloudAiUsdBn)
foreach($id in @('O1','O2','O3','O4')){
    $x=$audit[$id]
    $maxBalance=[decimal]0
    foreach($row in $x.Rows){if($row.BalanceError -lt 0){$abs=-$row.BalanceError}else{$abs=$row.BalanceError};if($abs -gt $maxBalance){$maxBalance=$abs}}
    Write-Output ('AUDIT|{0}|modeled={1:N2}|recomputed={2:N2}|effect={3:N2}|PV={4:N0}|TV={5:N0}|PVTV={6:N0}|maxBalanceError={7}|P1rev={8:N0}|P1owner={9:N0}|P10ownerMargin={10:P2}|RONIC_NOPAT={11:P2}|prefade={12:N2}' -f $id,$modeled[$id],$x.PerADS,($x.PerADS-$modeled[$id]),$x.PV,$x.TV,$x.PVTV,$maxBalance,$x.Rows[0].Revenue,$x.Rows[0].OwnerCash,$x.Rows[9].OwnerMargin,$x.RONICNOPAT,$preFade[$id].PerADS)
}
Write-Output ('AUDIT|O5|modeled={0:N2}|recomputed={1:N2}|effect={2:N2}|unfloored={3:N0}' -f $modeled.O5,$auditO5.PerADS,($auditO5.PerADS-$modeled.O5),$auditO5.PV)
Write-Output ('AUDIT|O6|modeled={0:N2}|recomputed={1:N2}|effect={2:N2}|unfloored={3:N0}' -f $modeled.O6,$auditO6.PerADS,($auditO6.PerADS-$modeled.O6),$auditO6.PV)
Write-Output ('WEIGHTED|modeled={0:N2}|recomputed={1:N2}|effect={2:N2}|prob={3}' -f $weightedModeled,$weightedAudit,($weightedAudit-$weightedModeled),([decimal]0.30+[decimal]0.34+[decimal]0.20+[decimal]0.11+[decimal]0.04+[decimal]0.01))

# Baseline and hurdle independent checks.
$ttmRevenue=[decimal]1023670+[decimal]268953-[decimal]247652
$ttmNI=[decimal]105904+[decimal]10537-[decimal]43116
$ttmDA=[decimal]47118+[decimal]12479-[decimal]7698
$ttmCapex=[decimal]126937+[decimal]67678-[decimal]38676
$ttmWC=[decimal]14272+[decimal]-8734-[decimal]-10237
$ttmOwner=$ttmNI+$ttmDA-$ttmCapex-$ttmWC
$hurdle=[decimal]0.0498+[decimal]0.0420
Write-Output ('BASELINE|Revenue={0}|NI={1}|DA={2}|Capex={3}|WC={4}|Owner={5}|r={6}' -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmOwner,$hurdle)

# Signed components: removal of placement is exact and consolidation/target correction is the residual.
$placementPerAds=[decimal]69297.26175/$auditShares
$placementWeighted=-$placementPerAds*([decimal]0.30+[decimal]0.34+[decimal]0.20+[decimal]0.11)
Write-Output ('PLACEMENT|perADS={0:N4}|weighted={1:N4}' -f (-$placementPerAds),$placementWeighted)

# Carrying-value investment sensitivity, not applied: set the RMB457,417m candidates to zero.
$investmentsPerAds=[decimal]457417/$auditShares
$investmentsWeighted=-$investmentsPerAds*([decimal]0.30+[decimal]0.34+[decimal]0.20+[decimal]0.11)
Write-Output ('INVESTMENT_ZERO_BOUND|perADS={0:N4}|weighted={1:N4}' -f (-$investmentsPerAds),$investmentsWeighted)

# Decompose the applied changes without using the modeled forecast rows.  The modeled
# value less the separately added placement is the comparison point for consolidation.
$effectConsolidation=@{}
$effectTarget=@{O1=($audit.O1.PerADS-$auditOriginalDrivers.O1.PerADS);O2=[decimal]0;O3=[decimal]0;O4=[decimal]0;O5=[decimal]0;O6=[decimal]0}
foreach($id in @('O1','O2','O3','O4')){
    $modeledWithoutPlacement=$modeledExact[$id]-$placementPerAds
    $effectConsolidation[$id]=$auditOriginalDrivers[$id].PerADS-$modeledWithoutPlacement
}
$effectConsolidation.O5=$auditO5.PerADS-$modeledExact.O5
$effectConsolidation.O6=$auditO6.PerADS-$modeledExact.O6
$weightedConsolidation=[decimal]0;$weightedTarget=[decimal]0
foreach($id in @('O1','O2','O3','O4','O5','O6')){
    $weightedConsolidation+=$effectConsolidation[$id]*$prob[$id]
    $weightedTarget+=$effectTarget[$id]*$prob[$id]
    Write-Output ('DECOMPOSE|{0}|consolidation={1:N4}|target={2:N4}|placement={3:N4}' -f $id,$effectConsolidation[$id],$effectTarget[$id],($(if($id -in @('O1','O2','O3','O4')){-$placementPerAds}else{[decimal]0})))
}
Write-Output ('DECOMPOSE_WEIGHTED|consolidation={0:N4}|target={1:N4}|placement={2:N4}|sum={3:N4}' -f $weightedConsolidation,$weightedTarget,$placementWeighted,($weightedConsolidation+$weightedTarget+$placementWeighted))

# Correct rate sensitivities use the rebuilt cash flows, exclude the placement, and retain
# the reported non-operating bridge.  Discount factors use repeated decimal multiplication.
function AuditValueAtRate([hashtable]$x,[decimal]$rate){
    $df=[decimal]1;$pv=[decimal]0
    foreach($row in $x.Rows){$df=$df*([decimal]1+$rate);$pv+=$row.OwnerCash/$df}
    $last=$x.Rows[9]
    $tv=$last.OwnerCash*([decimal]1+$x.Scenario.G)/($rate-$x.Scenario.G)
    $unfloored=$pv+$tv/$df+$auditNetNonOperating
    if($unfloored -lt 0){$unfloored=[decimal]0}
    return $unfloored/$auditShares
}
foreach($id in @('O1','O2','O3','O4')){
    Write-Output ('RATE_SENS|{0}|8.18={1:N2}|9.18={2:N2}|10.18={3:N2}' -f $id,(AuditValueAtRate $audit[$id] ([decimal]0.0818)),$audit[$id].PerADS,(AuditValueAtRate $audit[$id] ([decimal]0.1018)))
}

# One joint, not-applied downside bound: (a) the carrying-value investment candidates have
# no distributable common value, and (b) consolidated terminal NOPAT RONIC is capped at r
# wherever the rebuilt path exceeds r.  The two legs affect separate valuation components.
function TerminalRonicCapEffect([hashtable]$x){
    $last=$x.Rows[9]
    if($x.RONICNOPAT -le $auditR){return [decimal]0}
    $required=$last.NOPAT*$x.Scenario.G/$auditR
    $increment=$required-$x.Reinvestment
    if($increment -lt 0){$increment=[decimal]0}
    $adjustedOwner=$last.OwnerCash-$increment
    $df=[decimal]1
    1..10 | ForEach-Object {$df=$df*([decimal]1+$auditR)}
    $oldTv=$last.OwnerCash*([decimal]1+$x.Scenario.G)/($auditR-$x.Scenario.G)
    $newTv=$adjustedOwner*([decimal]1+$x.Scenario.G)/($auditR-$x.Scenario.G)
    return (-$increment/$df+($newTv-$oldTv)/$df)/$auditShares
}
$joint=@{};$jointWeighted=[decimal]0
foreach($id in @('O1','O2','O3','O4')){
    $ronicEffect=TerminalRonicCapEffect $audit[$id]
    $joint[$id]=$audit[$id].PerADS-$investmentsPerAds+$ronicEffect
    $jointWeighted+=$joint[$id]*$prob[$id]
    Write-Output ('JOINT_BOUND|{0}|central={1:N2}|investment={2:N2}|ronic={3:N2}|joint={4:N2}' -f $id,$audit[$id].PerADS,(-$investmentsPerAds),$ronicEffect,$joint[$id])
}
$joint.O5=$auditO5.PerADS;$joint.O6=$auditO6.PerADS
$jointWeighted+=$joint.O5*$prob.O5+$joint.O6*$prob.O6
Write-Output ('JOINT_BOUND_WEIGHTED|central={0:N2}|joint={1:N2}|effect={2:N2}' -f $weightedAudit,$jointWeighted,($jointWeighted-$weightedAudit))

# Period-one and partition diagnostics.
$annualizedJune=[decimal]268953*[decimal]4
foreach($id in @('O1','O2','O3','O4')){
    $x=$audit[$id]
    $p1=$x.Rows[0];$p5=$x.Rows[4];$p8=$x.Rows[7];$p9=$x.Rows[8];$p10=$x.Rows[9]
    Write-Output ('P1_CHECK|{0}|Revenue={1:N0}|vsJuneRunRate={2:P2}|Owner={3:N0}|Margin={4:P2}|Capex={5:N0}|DA={6:N0}|Tax={7:N0}' -f $id,$p1.Revenue,(($p1.Revenue/$annualizedJune)-[decimal]1),$p1.OwnerCash,$p1.OwnerMargin,$p1.Capex,$p1.DA,$p1.Tax)
    Write-Output ('PARTITION|{0}|P5External={1:N2}|P5CloudMargin={2:N2}|P5OwnerMargin={3:P2}|P8OwnerMargin={4:P2}|P8Capex={5:N2}|P9OwnerMargin={6:P2}|P9Capex={7:N2}|P10OwnerMargin={8:P2}|P10Capex={9:N2}' -f $id,$p5.ExternalCloudAiUsdBn,$p5.CloudMargin,$p5.OwnerMargin,$p8.OwnerMargin,$p8.CapexPct,$p9.OwnerMargin,$p9.CapexPct,$p10.OwnerMargin,$p10.CapexPct)
}

# Full corrected valuation schedule in compact audit form.
foreach($id in @('O1','O2','O3','O4')){
    foreach($x in $audit[$id].Rows){
        Write-Output ('SCHEDULE|{0}|{1}|{2}|Rev={3:N0}|Op={4:N0}|NI={5:N0}|DA={6:N0}|Capex={7:N0}|WC={8:N0}|Owner={9:N0}|IC={10:N0}|Capital={11:N0}' -f $id,$x.T,$x.Date,$x.Revenue,$x.OpIncome,$x.CommonNI,$x.DA,$x.Capex,$x.WC,$x.OwnerCash,$x.InvestedCapital,$x.CapitalAccount)
    }
}
