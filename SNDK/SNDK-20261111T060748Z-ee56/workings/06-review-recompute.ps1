# Sandisk (SNDK) stage 06 final independent review
# All money is USD millions except per-share values. Calculations use decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function ReviewDecimal([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function RF([decimal]$Value, [int]$Digits = 2) {
    return $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}

$known=[decimal]1+[decimal]2
if($known -ne [decimal]3){throw 'Decimal arithmetic test failed.'}

# Load only the recorded driver register and constants. The calculations below do
# not call the Refute model-building or valuation functions.
. .\04-refute-recompute.ps1 | Out-Null

function Review-Copy([decimal[]]$x){$r=@();foreach($v in $x){$r+=$v};return ,$r}

function Review-Revenue($c){
    $p1=$c.Q[0]*(ReviewDecimal '52')/(ReviewDecimal '91')+$c.Q[1]+$c.Q[2]+$c.Q[3]+$c.Q[4]*(ReviewDecimal '40')/(ReviewDecimal '91')
    $d=@($p1*$c.Mix[0]);$e=@($p1*$c.Mix[1]);$u=@($p1*$c.Mix[2]);$t=@($p1)
    foreach($i in 1..9){
        if($c.Name -eq 'Formal Restructuring' -and $i -ge 3){$d+=[decimal]0;$e+=[decimal]0;$u+=[decimal]0;$t+=[decimal]0}
        else{$d+=$d[-1]*([decimal]1+$c.DG[$i]);$e+=$e[-1]*([decimal]1+$c.EG[$i]);$u+=$u[-1]*([decimal]1+$c.CG[$i]);$t+=$d[-1]+$e[-1]+$u[-1]}
    }
    return ,$t
}

function Review-Gross([string]$Id,[decimal[]]$InputGross,[bool]$ApplyCorrection){
    $x=Review-Copy $InputGross
    if(-not $ApplyCorrection){return ,$x}
    $median=(ReviewDecimal '2212')/(ReviewDecimal '7355')
    if($Id -eq 'O2'){
        $s=$x[4];foreach($i in 5..7){$x[$i]=$s+($median-$s)*(ReviewDecimal (($i-4).ToString()))/(ReviewDecimal '3')}
    }elseif($Id -eq 'O3' -or $Id -eq 'O6'){
        $s=$x[4];foreach($i in 5..9){$x[$i]=$s+($median-$s)*(ReviewDecimal (($i-4).ToString()))/(ReviewDecimal '5')}
    }elseif($Id -eq 'O4' -or $Id -eq 'O5'){$x[9]=$median}
    return ,$x
}

function Review-Build([string]$Id,[bool]$TimingCorrection,[bool]$MarginCorrection){
    $c=$cfg[$Id];$rev=Review-Revenue $c;$gross=Review-Gross $Id $c.Gross $MarginCorrection
    $priorNwc=$openingNwc;$priorCapital=$openingCapital
    if($TimingCorrection){
        $targetNwc=$rev[0]*$c.Nwc[0]
        $priorNwc=$openingNwc+($targetNwc-$openingNwc)*(ReviewDecimal '39')/(ReviewDecimal '404')
        $capitalFlow=$rev[0]*($c.Capex[0]+$c.Other[0]-$c.DA[0])
        $priorCapital=$openingCapital+$capitalFlow*(ReviewDecimal '39')/(ReviewDecimal '365')
    }
    $rows=@()
    foreach($i in 0..9){
        if($Id -eq 'O1' -and $i -ge 3){
            $rows += [pscustomobject]@{P=$i+1;End=(Get-Date '2027-11-10').AddYears($i).ToString('yyyy-MM-dd');Revenue=[decimal]0;Gross=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;OCF=[decimal]0;NWC=[decimal]0;Capital=[decimal]0;IC=[decimal]0}
            continue
        }
        $ebit=$rev[$i]*($gross[$i]-$c.Opex[$i]);$tax=if($ebit -gt 0){$ebit*$c.Tax[$i]}else{[decimal]0};$ni=$ebit-$tax
        $da=$rev[$i]*$c.DA[$i];$capex=$rev[$i]*$c.Capex[$i];$nwc=$rev[$i]*$c.Nwc[$i];$wc=$nwc-$priorNwc;$other=$rev[$i]*$c.Other[$i]
        if($i -eq 9 -and $c.Terminal -and $ni -gt 0){$required=$ni*$g/$r;$other=$required-($capex-$da+$wc);if($other -lt 0){$other=[decimal]0}}
        $ocf=$ni+$da-$capex-$wc-$other;$capital=$priorCapital+$capex+$other-$da;$ic=$operatingCash+$nwc+$capital+$goodwill
        $rows += [pscustomobject]@{P=$i+1;End=(Get-Date '2027-11-10').AddYears($i).ToString('yyyy-MM-dd');Revenue=$rev[$i];Gross=$gross[$i];NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;OCF=$ocf;NWC=$nwc;Capital=$capital;IC=$ic}
        $priorNwc=$nwc;$priorCapital=$capital
    }
    $terminalOcf=[decimal]0;$terminalValue=[decimal]0
    if($c.Terminal){
        $z=$rows[9];$rev11=$z.Revenue*([decimal]1+$g);$ebit11=$rev11*($gross[9]-$c.Opex[9]);$tax11=if($ebit11 -gt 0){$ebit11*$c.Tax[9]}else{[decimal]0};$ni11=$ebit11-$tax11
        $da11=$rev11*$c.DA[9];$capex11=$rev11*$c.Capex[9];$nwc11=$rev11*$c.Nwc[9];$wc11=$nwc11-$z.NWC
        if($ni11 -gt 0){$other11=$ni11*$g/$r-($capex11-$da11+$wc11);if($other11 -lt 0){$other11=[decimal]0}}else{$other11=$rev11*$c.Other[9]}
        $terminalOcf=$ni11+$da11-$capex11-$wc11-$other11;$terminalValue=$terminalOcf/($r-$g)
    }
    $pvExplicit=[decimal]0;$df=[decimal]1
    foreach($z in $rows){$df*=([decimal]1+$r);$z|Add-Member NoteProperty DF $df;$z|Add-Member NoteProperty PV ($z.OCF/$df);$pvExplicit+=$z.PV}
    $pvTerminal=if($c.Terminal){$terminalValue/$df}else{[decimal]0};$unfloored=$pvExplicit+$pvTerminal+$excessAssets;$equity=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    return [pscustomobject]@{ID=$Id;Name=$c.Name;Probability=$c.Probability;Rows=$rows;PVExplicit=$pvExplicit;TerminalOCF=$terminalOcf;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;Unfloored=$unfloored;PerShare=$equity/$shares}
}

$review=[ordered]@{};$originalReview=[ordered]@{};$timingReview=[ordered]@{}
foreach($id in $cfg.Keys){$originalReview[$id]=Review-Build $id $false $false;$timingReview[$id]=Review-Build $id $true $false;$review[$id]=Review-Build $id $true $true}

$published=[ordered]@{O1=ReviewDecimal '198.99';O2=ReviewDecimal '868.17';O3=ReviewDecimal '2341.23';O4=ReviewDecimal '688.41';O5=ReviewDecimal '942.66';O6=ReviewDecimal '1908.90'}
$names=[ordered]@{O1='Formal Restructuring';O2='Supply Fracture';O3='HBF Platform';O4='Competitive Displacement';O5='Contract Reset';O6='Contracted Incumbent'}
$descriptions=[ordered]@{
    O1='A formal default, restructuring or liquidation occurs by P4 after cash and ordinary funding prove insufficient.'
    O2='Operations continue until the 2034 Flash Ventures boundary, when inadequate replacement wafer rights cause a material supply fracture.'
    O3='HBF reaches at least two commercial customers, 10% of revenue and positive gross profit by P5 before fading to cycle economics.'
    O4='Firm-specific qualification and customer losses cause Sandisk to undergrow NAND demand and contract before stabilizing.'
    O5='NBM expiry or renegotiation returns most bits and earnings to cyclical market pricing while Sandisk remains solvent and supplied.'
    O6='NBMs renew, wafer supply continues and conventional data-center NAND remains the main earnings engine without a structural terminal moat.'
}

$probSum=[decimal]0;$weightedExact=[decimal]0;$weightedDisplayed=[decimal]0;$maxValueDifference=[decimal]0
$weightedOriginalReview=[decimal]0;$weightedTimingReview=[decimal]0
$maxBridgeError=[decimal]0;$maxBalanceError=[decimal]0
foreach($id in $cfg.Keys){
    $probSum+=$cfg[$id].Probability;$weightedExact+=$cfg[$id].Probability*$review[$id].PerShare;$weightedDisplayed+=$cfg[$id].Probability*$published[$id]
    $weightedOriginalReview+=$cfg[$id].Probability*$originalReview[$id].PerShare;$weightedTimingReview+=$cfg[$id].Probability*$timingReview[$id].PerShare
    $diff=[math]::Abs([double]($review[$id].PerShare-$published[$id]));if([decimal]$diff -gt $maxValueDifference){$maxValueDifference=[decimal]$diff}
    if([math]::Round($review[$id].PerShare,2,[MidpointRounding]::AwayFromZero) -ne $published[$id]){throw "Published value mismatch for $id"}
    foreach($z in $review[$id].Rows){
        $be=$z.OCF-($z.NI+$z.DA-$z.Capex-$z.WC-$z.Other);if($be -lt 0){$be=-$be};if($be -gt $maxBridgeError){$maxBridgeError=$be}
        if($z.IC -ne 0){$ae=$z.IC-($operatingCash+$z.NWC+$z.Capital+$goodwill);if($ae -lt 0){$ae=-$ae};if($ae -gt $maxBalanceError){$maxBalanceError=$ae}}
    }
}
if([math]::Abs([double]($probSum-[decimal]1)) -gt 1e-9){throw 'Probability total fails tolerance.'}
if([math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero) -ne (ReviewDecimal '1588.28')){throw 'Exact weighted value fails.'}
if([math]::Round($weightedDisplayed,2,[MidpointRounding]::AwayFromZero) -ne (ReviewDecimal '1588.28')){throw 'Displayed weighted value fails.'}

# Validate the exact JSON structure to be printed in the final response.
$jsonObjects=@()
foreach($id in $cfg.Keys){$jsonObjects += [ordered]@{id=$id;name=$names[$id];description=$descriptions[$id];probability=[decimal]$cfg[$id].Probability;fair_value=[decimal]$published[$id]}}
$jsonText=$jsonObjects|ConvertTo-Json -Depth 4
$parsed=$jsonText|ConvertFrom-Json
if($parsed.Count -ne 6){throw 'JSON outcome count fails.'}
if((($parsed.id|Sort-Object -Unique).Count) -ne 6){throw 'JSON IDs are not unique.'}
foreach($j in $parsed){
    if($j.id -notmatch '^O[1-6]$'){throw 'JSON ID fails.'}
    if($j.name -isnot [string] -or $j.description -isnot [string]){throw 'JSON string field fails.'}
    if($j.probability -isnot [ValueType] -or $j.fair_value -isnot [ValueType]){throw 'JSON numeric field fails.'}
    if([decimal]$j.probability -ne $cfg[$j.id].Probability -or [decimal]$j.fair_value -ne $published[$j.id]){throw 'JSON/table mismatch.'}
}

Write-Output "DECIMAL_TEST|1+2=$known"
Write-Output ("CHECKS|Probability={0}|WeightedExact={1}|WeightedDisplayed={2}|MaxUnroundedValueDifference={3}|BridgeError={4}|BalanceError={5}|JSONCount={6}|UniqueIDs={7}" -f (RF $probSum 9),(RF $weightedExact 6),(RF $weightedDisplayed 6),(RF $maxValueDifference 6),(RF $maxBridgeError 8),(RF $maxBalanceError 8),$parsed.Count,(($parsed.id|Sort-Object -Unique).Count))
Write-Output ("WEIGHTED_CHANGES|Original={0}|TimingOnly={1}|Corrected={2}|R1={3}|R2={4}|Total={5}" -f (RF $weightedOriginalReview 6),(RF $weightedTimingReview 6),(RF $weightedExact 6),(RF ($weightedTimingReview-$weightedOriginalReview) 6),(RF ($weightedExact-$weightedTimingReview) 6),(RF ($weightedExact-$weightedOriginalReview) 6))
Write-Output 'VALUES|ID|Stage04Published|ReviewRecomputed|Original|TimingOnly|R1Effect|R2Effect|TotalEffect'
foreach($id in $cfg.Keys){Write-Output ("VALUES|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $id,(RF $published[$id] 2),(RF $review[$id].PerShare 6),(RF $originalReview[$id].PerShare 6),(RF $timingReview[$id].PerShare 6),(RF ($timingReview[$id].PerShare-$originalReview[$id].PerShare) 6),(RF ($review[$id].PerShare-$timingReview[$id].PerShare) 6),(RF ($review[$id].PerShare-$originalReview[$id].PerShare) 6))}
Write-Output 'SCHEDULE|ID|P|End|Revenue|Gross|NI|DA|Capex|WC|Other|OCF|NWC|Capital|IC|DF|PV'
foreach($id in $cfg.Keys){foreach($z in $review[$id].Rows){Write-Output ("SCHEDULE|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}" -f $id,$z.P,$z.End,(RF $z.Revenue 1),(RF $z.Gross 6),(RF $z.NI 1),(RF $z.DA 1),(RF $z.Capex 1),(RF $z.WC 1),(RF $z.Other 1),(RF $z.OCF 1),(RF $z.NWC 1),(RF $z.Capital 1),(RF $z.IC 1),(RF $z.DF 8),(RF $z.PV 1))}}
Write-Output 'TERMINAL|ID|PVExplicit|TerminalOCF|TerminalValue|PVTerminal|ExcessAssets|Unfloored|PerShare'
foreach($id in $cfg.Keys){$x=$review[$id];Write-Output ("TERMINAL|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $id,(RF $x.PVExplicit 2),(RF $x.TerminalOCF 2),(RF $x.TerminalValue 2),(RF $x.PVTerminal 2),(RF $excessAssets 2),(RF $x.Unfloored 2),(RF $x.PerShare 6))}
Write-Output 'JSON_BEGIN';Write-Output $jsonText;Write-Output 'JSON_END'
