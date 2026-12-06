param([decimal]$Treasury=0.0508)
$ErrorActionPreference='Stop'
# Rebuild the opening amounts in USD millions from the underlying disclosures.
[decimal]$erp=0.0462
[decimal]$r=$Treasury+$erp
[decimal]$g=0.0275
[decimal]$shares=([decimal]124621715+8050150+761775+251452)/1000000
[decimal]$optionCash=[decimal]761775*12.07/1000000
[decimal]$ttm=[decimal]531.840+496.919-386.534
[decimal]$trailingCost=$ttm+[decimal]49.351-161.940-20.714
[decimal]$reserve=$trailingCost*8/52
[decimal]$liquid=[decimal]75.187+805.701
[decimal]$invested=[decimal]1010.048-$liquid+$reserve
[decimal]$debt=0
[decimal]$q4=[decimal]681-496.919
[decimal]$pQ4=[decimal]27/92
[decimal]$usedQ4=1-$pQ4
[decimal]$y27=1-([decimal]0.28*$pQ4)
[decimal]$stubH=110*$pQ4
[decimal]$stubS=($q4-110)*$pQ4
[decimal]$q4AdjustedOp=([decimal]36.2+38.2)/2
[decimal]$q4AdjustedMargin=$q4AdjustedOp/$q4
[decimal]$q4Selling=1-$q4AdjustedMargin-((110*[decimal]0.210+($q4-110)*[decimal]0.095)/$q4)-[decimal]0.244-[decimal]0.105-[decimal]0.005
[decimal]$fy27Selling=0.260
[decimal]$fy27Engineering=0.239
[decimal]$h1=525*$y27+$stubH
[decimal]$s1=308*$y27+$stubS
[decimal]$asofCash=$liquid+([decimal]52-4)*$usedQ4
[decimal]$excess=$asofCash-$reserve-2+$optionCash
$weight=[ordered]@{ A=[decimal]0.25; B=[decimal]0.55; C=[decimal]0.15; D=[decimal]0.05 }
$caseNames=[ordered]@{ A='Release Governance Standard'; B='Embedded Artifact Platform'; C='Portable Artifact Repositories'; D='Trust Failure Restructuring'}
$years=@{A=20;B=10;C=10}
$preFade=@{A=15;B=7;C=8}
$baseValues=@{A=67.8391;B=21.9768;C=9.8187;D=0}
$reportedAmort=[decimal[]]@(0,10.117,9.733,5.084,0)
$restQ4Amort=[decimal]2.607*$pQ4
$priorEnd=[datetime]'2026-12-04'
# Read the literal driver matrices only. The preceding DCF's code and schedules are never run or read here.
$inputText=Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
function Read-Matrix([string]$name,[string]$caseId) {
    $container=[regex]::Match($inputText,'(?ms)^\$'+$name+' = @\{\s*(?<block>.*?)^\}').Groups['block'].Value
    $caseText=[regex]::Match($container,'(?ms)^\s*'+$caseId+'=@\((?<rows>.*?)(?=^\s*[ABC]=@\(|\z)').Groups['rows'].Value
    $matrix=[System.Collections.Generic.List[object]]::new()
    foreach ($row in [regex]::Matches($caseText,'@\((?<list>[-.\d,\s]+)\)')) {
        $matrix.Add([decimal[]]($row.Groups['list'].Value.Trim().Split(',')))
    }
    if ($matrix.Count -lt 3) { throw "Missing literal $name drivers for $caseId" }
    return ,$matrix
}
function Interpolated-Row($table,[int]$p) {
    if ($p -le $table[0][0]) { return ,$table[0] }
    for ($i=1;$i -lt $table.Count;$i++) {
        $right=$table[$i]
        if ($p -le $right[0]) {
            $left=$table[$i-1]
            [decimal]$mix=($p-$left[0])/($right[0]-$left[0])
            return ,([decimal[]]@(for($j=0;$j -lt $right.Length;$j++){ $left[$j]*(1-$mix)+$right[$j]*$mix }))
        }
    }
    return ,$table[-1]
}
function Small([decimal]$a,[decimal]$b){ if($a -lt $b){$a}else{$b} }
function Large([decimal]$a,[decimal]$b){ if($a -gt $b){$a}else{$b} }
function Days-InYear([int]$year){ ([datetime]::new($year+1,1,1)-[datetime]::new($year,1,1)).Days }
function Round-Price([decimal]$n){ [decimal]::Round($n,2,[MidpointRounding]::AwayFromZero) }

function Case-Value([string]$caseId,[decimal]$rate,[int]$stage,[switch]$Hold) {
    if($caseId -eq 'D'){
        [decimal]$df=1
        for($i=0;$i -lt 5;$i++){$df*=1+$rate}
        [decimal]$waterfall=160+40+60+5-110-85-58-62
        return [pscustomobject]@{ID=$caseId;FV=0;Raw=$waterfall/$df/$shares;Rows=@()}
    }
    $drivers=Read-Matrix drivers $caseId
    $cost=Read-Matrix costs $caseId
    $capital=Read-Matrix capital $caseId
    $periods=$years[$caseId]
    [decimal]$hostedGroups=4050
    [decimal]$selfGroups=3250
    [decimal]$hostedYield=$h1/$hostedGroups
    [decimal]$selfYield=$s1/$selfGroups
    [decimal]$lastSales=$ttm+($q4-($ttm-[decimal]496.919))*$usedQ4
    [decimal]$receivables=[decimal]136.951+7*$usedQ4
    [decimal]$prepaid=[decimal]30.181+2*$usedQ4
    [decimal]$payable=[decimal]15.478+$usedQ4
    [decimal]$accrual=[decimal]88.780+5*$usedQ4
    [decimal]$advanced=[decimal]422.626+25*$usedQ4
    [decimal]$nwc=$reserve+$receivables+$prepaid+[decimal]11.622-$payable-$accrual-$advanced-[decimal]9.810-[decimal]2.723
    [decimal]$commission=[decimal]80.823+6*$usedQ4
    [decimal]$ppe=[decimal]9.947+([decimal]4-0.95)*$usedQ4
    [decimal]$legacy=([decimal]27.541-[decimal]2.607)+$restQ4Amort
    [decimal]$newTech=0
    [decimal]$goodwill=371.512
    [decimal]$lease=[decimal]112.014-[decimal]1.928*$usedQ4+[decimal]112.014*[decimal]0.045*65/365
    [decimal]$equity=$nwc+$commission+$ppe+$legacy+$goodwill
    [decimal]$israel=239.7
    [decimal]$state=76.5
    [decimal]$df=1
    [decimal]$explicitPV=0
    $flow=[System.Collections.Generic.List[object]]::new()
    $purchases=[decimal[]]::new($periods+1)
    for ($p=1;$p -le $periods;$p++){
        $end=$priorEnd.AddYears($p)
        if($p -gt 1){
            $step=$drivers | Where-Object {$p -le $_[0]} | Select-Object -First 1
            [decimal]$selfSurvivors=$selfGroups*$step[2]
            [decimal]$moved=$selfSurvivors*$step[3]
            $selfYield*= (1+$step[9])*(1+$step[10])
            [decimal]$ordinaryHosted=$hostedGroups*$step[1]+$step[4]
            [decimal]$hostedDirect=$ordinaryHosted*$hostedYield*(1+$step[6])*(1+$step[7])*(1+$step[8])
            $hostedGroups=$ordinaryHosted+$moved
            $selfGroups=$selfSurvivors-$moved+$step[5]
            $hostedYield=($hostedDirect+$moved*$selfYield)/$hostedGroups
        }
        [decimal]$hosted=$hostedGroups*$hostedYield
        [decimal]$self=$selfGroups*$selfYield
        [decimal]$sales=$hosted+$self
        $op=Interpolated-Row $cost $p
        $bs=Interpolated-Row $capital $p
        [decimal]$m=[decimal]($p-1)/($periods-1)
        [decimal]$hostCost=$hosted*$op[1]
        [decimal]$support=$hosted*$op[2]+$self*$op[3]
        [decimal]$rd=$sales*$op[4]
        [decimal]$sell=$sales*($op[5]+[decimal]0.025*$m)
        [decimal]$admin=$sales*$op[6]
        [decimal]$sbc=$sales*($op[7]+[decimal]0.015*$m)
        [decimal]$sellingPremium=0
        [decimal]$engineeringPremium=0
        [decimal]$stubSellingRatio=0.248
        if($stage -ge 4 -and $p -lt 5){
            [decimal]$blend=[decimal](5-$p)/4
            $sellingPremium=($fy27Selling-[decimal]0.235)*$blend
            $engineeringPremium=($fy27Engineering-[decimal]0.229)*$blend
            $sell+=$sales*$sellingPremium
            $rd+=$sales*$engineeringPremium
            $stubSellingRatio=$q4Selling
        }
        [decimal]$reserveCost=$hostCost+$support+$rd+$sell+$admin
        if($p -eq 1){
            [decimal]$nonStub=$sales-$stubH-$stubS
            $hostCost=($hosted-$stubH)*$op[1]+$stubH*[decimal]0.158
            $support=($hosted-$stubH)*$op[2]+($self-$stubS)*$op[3]+$stubH*[decimal]0.052+$stubS*[decimal]0.095
            $rd=$nonStub*($op[4]+$engineeringPremium)+($stubH+$stubS)*[decimal]0.244
            $sell=$nonStub*($op[5]+$sellingPremium)+($stubH+$stubS)*$stubSellingRatio
            $admin=$nonStub*$op[6]+($stubH+$stubS)*[decimal]0.105
            $sbc=$nonStub*$op[7]+($stubH+$stubS)*[decimal]0.224
        }
        if($stage -ge 1){$reserveCost=$hostCost+$support+$rd+$sell+$admin}
        [decimal]$cash=$reserveCost*8/52
        $receivables=$sales*$bs[1]
        $prepaid=$sales*$bs[2]
        $payable=$sales*$bs[3]
        $accrual=$sales*$bs[4]
        $advanced=$sales*$bs[5]
        [decimal]$otherAsset=$sales*[decimal]0.017
        [decimal]$otherLiab=$sales*[decimal]0.014
        [decimal]$capex=$sales*$bs[7]
        [decimal]$closingCommission=$sales*$bs[6]
        [decimal]$priorSlice=27
        [decimal]$currentSlice=338
        [decimal]$priorYearDays=365
        [decimal]$currentYearDays=365
        if($stage -ge 2){
            $priorYearDays=Days-InYear ($end.Year-1)
            $currentYearDays=Days-InYear $end.Year
            $currentSlice=$end.DayOfYear
        }
        [decimal]$legacyDA=0
        if($p -le 4){
            [decimal]$leftover=if($p -eq 1){$restQ4Amort}else{$reportedAmort[$p-1]*$priorSlice/$priorYearDays}
            $legacyDA=Small $legacy ($leftover+$reportedAmort[$p]*$currentSlice/$currentYearDays)
        }
        [decimal]$techDA=$newTech/5
        if($stage -ge 3){
            $techDA=0
            for($vintage=[int](Large 1 ($p-5));$vintage -lt $p;$vintage++){$techDA+=$purchases[$vintage]/5}
        }
        if($caseId -eq 'A' -and $p -ge 3){$purchases[$p]=$sales*[decimal]0.005}
        [decimal]$dep=Small ($ppe+$capex) (($ppe+$capex/2)*[decimal]0.30)
        [decimal]$da=$legacyDA+$techDA+$dep
        [decimal]$credit=if($p -le 4){3.6}else{0}
        [decimal]$ebit=$sales-$hostCost-$support-$rd-$sell-$admin-$sbc-$da+$credit
        if($Hold -and $p -gt $preFade[$caseId]){
            $cash=$frozen.Cash*$sales
            $receivables=$frozen.AR*$sales
            $prepaid=$frozen.Prepaid*$sales
            $payable=$frozen.AP*$sales
            $accrual=$frozen.Accrued*$sales
            $advanced=$frozen.Advanced*$sales
            $otherAsset=$frozen.OtherAsset*$sales
            $otherLiab=$frozen.OtherLiab*$sales
            $capex=$frozen.Capex*$sales
            $da=$frozen.DA*$sales
            $ebit=$frozen.Margin*$sales
            $dep=$da-$legacyDA-$techDA
            if($dep -lt 0 -or $dep -gt ($ppe+$capex)){throw 'Frozen depreciation is infeasible'}
        }
        if($p -eq $preFade[$caseId]){
            $frozen=@{ Cash=$cash/$sales; AR=$receivables/$sales; Prepaid=$prepaid/$sales; AP=$payable/$sales
                Accrued=$accrual/$sales; Advanced=$advanced/$sales; OtherAsset=$otherAsset/$sales; OtherLiab=$otherLiab/$sales
                Capex=$capex/$sales; DA=$da/$sales; Margin=$ebit/$sales }
        }
        [decimal]$principal=Large 0 ((Small 18 ($sales*[decimal]0.019))-$lease*[decimal]0.045)
        $lease=Large ($sales*[decimal]0.035) ($lease-(Small $lease $principal))
        $ppe+=$capex-$dep
        $legacy-=$legacyDA
        $newTech+=$purchases[$p]-$techDA
        [decimal]$endingWc=$cash+$receivables+$prepaid+$otherAsset-$payable-$accrual-$advanced-$otherLiab-[decimal]2.723
        [decimal]$deltaWc=$endingWc-$nwc
        [decimal]$otherInv=$closingCommission-$commission+$purchases[$p]
        $commission=$closingCommission
        $nwc=$endingWc
        [decimal]$positive=Large 0 $ebit
        [decimal]$iUse=Small $israel ($positive*[decimal]0.45)
        [decimal]$sUse=Small $state ($positive*[decimal]0.35)
        $israel-= $iUse+(Small 0 $ebit)*[decimal]0.45
        $state-=$sUse
        if($p -eq 18){$state=0}
        [decimal]$tax=Large ($sales*[decimal]0.012) ($positive*[decimal]0.1915-$iUse*[decimal]0.12-$sUse*[decimal]0.04)
        if($p -eq 1){$tax=Large $tax ([decimal]1.25*$pQ4+$sales*[decimal]0.007)}
        [decimal]$ni=$ebit-$tax
        [decimal]$ocf=$ni+$da-$capex-$deltaWc-$otherInv
        $df*=1+$rate
        $explicitPV+=$ocf/$df
        $equity+=$ni-$ocf
        [decimal]$assets=$cash+$receivables+$prepaid+$otherAsset+$commission+$ppe+$legacy+$newTech+$goodwill+$lease-[decimal]2.723
        [decimal]$liab=$payable+$accrual+$advanced+$otherLiab+$lease
        if([math]::Abs($assets-$liab-$equity) -gt [decimal]0.00000001){throw "Balance mismatch $caseId $p"}
        $flow.Add([pscustomobject]@{ID=$caseId;P=$p;Date=$end.ToString('yyyy-MM-dd');Cloud=$hosted;Self=$self;Revenue=$sales;Growth=$sales/$lastSales-1;
            SBC=$sbc;EBIT=$ebit;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$deltaWc;Other=$otherInv;OCF=$ocf;Cash=$cash;
            Assets=$assets;Liabilities=$liab;Equity=$equity;TechDA=$techDA;LegacyDA=$legacyDA;Selling=$sell;Engineering=$rd;NetDebt=0;PV=$ocf/$df})
        $lastSales=$sales
    }
    [decimal]$terminalR=if($caseId -eq 'A'){[decimal]0.15}else{$rate}
    [decimal]$terminalEBIT=$flow[-1].EBIT*(1+$g)
    [decimal]$nopat=$terminalEBIT*(1-[decimal]0.1915)
    [decimal]$reinvest=$nopat*$g/$terminalR
    [decimal]$tv=($nopat-$reinvest)/($rate-$g)
    [decimal]$tailFactor=$df
    [decimal]$tailProfit=$terminalEBIT
    [decimal]$shield=0
    for($j=1;$j -le 20 -and ($israel -gt 0 -or $state -gt 0);$j++){
        $tailFactor*=1+$rate
        $iAmount=Small $israel ($tailProfit*[decimal]0.45)
        [decimal]$sAmount=0
        if($j+$periods -le 18){$sAmount=Small $state ($tailProfit*[decimal]0.35)}else{$state=0}
        $shield+=($iAmount*[decimal]0.12+$sAmount*[decimal]0.04)/$tailFactor
        $israel-=$iAmount
        $state-=$sAmount
        $tailProfit*=1+$g
    }
    [decimal]$raw=($explicitPV+$tv/$df+$shield+$excess)/$shares
    return [pscustomobject]@{ID=$caseId;FV=(Large 0 $raw);Raw=$raw;Rows=$flow;PV=$explicitPV;PVTV=$tv/$df;Shield=$shield;NOPAT=$nopat;Reinvest=$reinvest;TV=$tv;R=$terminalR}
}
function Weighted($table){
    [decimal]$w=0
    foreach($id in $weight.Keys){$w+=$weight[$id]*$table[$id].FV}
    return $w
}

if(([decimal]0.1+[decimal]0.2)*10 -ne 3){throw 'Decimal check failed'}
if ($weight.A+$weight.B+$weight.C+$weight.D -ne 1){throw 'Probability check failed'}
"Date 2026-12-04 | rate $r | Q4 revenue $q4 | period 1 revenue $($h1+$s1) | shares $shares | cash $asofCash | excess $excess | filed IC $invested | L $($debt/$invested)"
$stages=@()
for($stage=0;$stage -le 4;$stage++){
    $cases=[ordered]@{}
    foreach($id in $weight.Keys){$cases[$id]=Case-Value $id $r $stage}
    $stages+=,$cases
    'Stage {0}: A {1:F8} B {2:F8} C {3:F8} D {4:F8} weighted {5:F8}' -f $stage,$cases.A.FV,$cases.B.FV,$cases.C.FV,$cases.D.FV,(Weighted $cases)
    if($stage -gt 0){
        'Change {0}: A {1:F8} B {2:F8} C {3:F8} weighted {4:F8}' -f $stage,($cases.A.FV-$stages[$stage-1].A.FV),($cases.B.FV-$stages[$stage-1].B.FV),($cases.C.FV-$stages[$stage-1].C.FV),((Weighted $cases)-(Weighted $stages[$stage-1]))
    }
}
$old=$stages[0]
if($Treasury -eq [decimal]0.0508){
    foreach($id in $weight.Keys){if([math]::Abs($old[$id].FV-[decimal]$baseValues[$id]) -gt [decimal]0.0001){throw "Published valuation not reproduced for $id"}}
}
$final=$stages[-1]
$bare=@()
[decimal]$printed=0
foreach($id in $weight.Keys){
    $o=$final[$id]
    $minus=Case-Value $id ($r-[decimal]0.01) 4
    $plus=Case-Value $id ($r+[decimal]0.01) 4
    $freeze=Case-Value $id $r 4 -Hold
    '{0} sensitivity | minus {1:F6} plus {2:F6} no borrowing {3:F6} frozen {4:F6} unfloored {5:F6}' -f $id,$minus.FV,$plus.FV,$o.FV,$freeze.FV,$o.Raw
    if($id -ne 'D'){
        '{0} | P1 revenue {1:F6} NI {2:F6} | P2 revenue {3:F6} NI {4:F6} | P5 {5:F6} P10 {6:F6} | terminal NOPAT {7:F6} net investment {8:F6} value {9:F6} | PV explic {10:F6} TV {11:F6} shield {12:F6}' -f $id,$o.Rows[0].Revenue,$o.Rows[0].NI,$o.Rows[1].Revenue,$o.Rows[1].NI,$o.Rows[4].Revenue,$o.Rows[9].Revenue,$o.NOPAT,$o.Reinvest,$o.TV,$o.PV,$o.PVTV,$o.Shield
        $o.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")
    }
    $value=Round-Price $o.FV
    $printed+=$weight[$id]*$value
    $bare+=[ordered]@{name=$caseNames[$id];probability=$weight[$id];fair_value=$value}
}
'Printed-table weighted {0:F6} rounds to {1:F2}' -f $printed,(Round-Price $printed)
$format=[Globalization.CultureInfo]::InvariantCulture
$lines=foreach($entry in $bare){
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -Compress $entry.name),$entry.probability.ToString('0.00',$format),$entry.fair_value.ToString('0.00',$format)
}
$json="["+[Environment]::NewLine+($lines -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json $json
if($parsed.Count -ne 4 -or $parsed[0].PSObject.Properties.Count -eq 0){throw 'JSON did not round trip'}
for($idx=0;$idx -lt 4;$idx++){
    if(($parsed[$idx].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        ([decimal]$parsed[$idx].fair_value -ne $bare[$idx].fair_value) -or
        ([decimal]$parsed[$idx].probability -ne $bare[$idx].probability) -or ($parsed[$idx].name -ne $bare[$idx].name)){
        throw 'JSON mismatch'
    }
}
$json
