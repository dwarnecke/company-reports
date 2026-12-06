$ErrorActionPreference = 'Stop'

# Review-stage recomputation. Monetary values are USD billions.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Load final drivers and suppress the model's formatted report.
$modelOutput = . .\model.ps1

function Recompute-Outcome($c, [decimal]$openingNwcInput, [decimal]$interestInput) {
    $rows = @()
    $prevNwc = $openingNwcInput
    $factor = [decimal]1
    $pvFlows = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -lt [int]$c.Active) {
            $revenue = [decimal]$c.AI[$i] + [decimal]$c.NonAI[$i] + [decimal]$c.SW[$i]
            $op = $revenue * [decimal]$c.OPM[$i]
            $pretax = $op - $interestInput
            if ($pretax -gt 0) { $tax = $pretax * [decimal]$c.Tax[$i] } else { $tax=[decimal]0 }
            $ni = $pretax - $tax
            $dep = $revenue * [decimal]$c.Dep[$i]
            $am = [decimal]$amort[$i]
            $da = $dep + $am
            $capex = $revenue * [decimal]$c.Capex[$i]
            $nwc = $revenue * [decimal]$c.WC[$i]
            $deltaWc = $nwc - $prevNwc
            $other = [decimal]$c.Other[$i]
            $ownerCash = $ni + $da - $capex - $deltaWc - $other
            $prevNwc = $nwc
        } else {
            $revenue=[decimal]0; $op=[decimal]0; $pretax=[decimal]0; $tax=[decimal]0; $ni=[decimal]0
            $dep=[decimal]0; $am=[decimal]0; $da=[decimal]0; $capex=[decimal]0; $nwc=[decimal]0
            $deltaWc=[decimal]0; $other=[decimal]0; $ownerCash=[decimal]0
        }
        $factor *= ([decimal]1 + $r)
        $pv = $ownerCash / $factor
        $pvFlows += $pv
        $rows += ,@{P=$i+1;Date=$dates[$i];Revenue=$revenue;NI=$ni;DA=$da;Capex=$capex;DeltaWC=$deltaWc;Other=$other;OCF=$ownerCash;DF=$factor;PV=$pv;NWC=$nwc;Op=$op}
    }

    $terminalOcf=[decimal]0; $tv=[decimal]0; $pvTv=[decimal]0
    if ($c.Id -ne 'O6') {
        $last=$rows[9]
        $terminalRevenue=$last.Revenue*([decimal]1+[decimal]$c.G)
        $terminalOp=$terminalRevenue*[decimal]$c.OPM[9]
        $terminalPretax=$terminalOp-$interestInput
        if($terminalPretax -gt 0){$terminalTax=$terminalPretax*[decimal]$c.Tax[9]}else{$terminalTax=[decimal]0}
        $terminalNi=$terminalPretax-$terminalTax
        $terminalDep=$terminalRevenue*[decimal]$c.Dep[9]
        $terminalCapex=$terminalRevenue*[decimal]$c.Capex[9]
        $terminalNwc=$terminalRevenue*[decimal]$c.WC[9]
        $terminalOcf=$terminalNi+$terminalDep-$terminalCapex-($terminalNwc-$last.NWC)
        $tv=$terminalOcf/($r-[decimal]$c.G)
        $pvTv=$tv/$last.DF
    }
    $unfloored=$pvFlows+$pvTv+$excessCash
    if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
    @{Rows=$rows;PVFlows=$pvFlows;TerminalOCF=$terminalOcf;TV=$tv;PVTV=$pvTv;Unfloored=$unfloored;PerShare=$equity/$shares}
}

"TEST|2+3|$known"
"BASELINE|Rate|$r|Shares|$shares|ExcessCash|$excessCash|Interest|$interest|OpeningNWC|12.205"

$recomputed=@{}
$maxDifference=[decimal]0
foreach($result in $results){
    $audit=Recompute-Outcome $result.Config ([decimal]12.205) ([decimal]3.112)
    $recomputed[$result.Config.Id]=$audit
    $difference=$audit.PerShare-[decimal]$result.PerShare
    if($difference -lt 0){$absolute=-$difference}else{$absolute=$difference}
    if($absolute -gt $maxDifference){$maxDifference=$absolute}
    "VALUE|$($result.Config.Id)|Earlier|$($result.PerShare)|Review|$($audit.PerShare)|Difference|$difference|PVFlows|$($audit.PVFlows)|TerminalOCF|$($audit.TerminalOCF)|TV|$($audit.TV)|PVTV|$($audit.PVTV)|Unfloored|$($audit.Unfloored)"
    for($i=0;$i -lt 10;$i++){
        $a=$audit.Rows[$i];$m=$result.Rows[$i]
        $checks=@(
            @('Revenue',$a.Revenue,$m.Revenue),@('NI',$a.NI,$m.NI),@('DA',$a.DA,$m.DA),
            @('Capex',$a.Capex,$m.Capex),@('DeltaWC',$a.DeltaWC,$m.WCInv),@('Other',$a.Other,$m.Other),
            @('OCF',$a.OCF,$m.OCF),@('DF',$a.DF,$m.DF),@('PV',$a.PV,$m.PV)
        )
        foreach($check in $checks){
            $rowDifference=[decimal]$check[1]-[decimal]$check[2]
            if($rowDifference -ne 0){throw "Schedule mismatch $($result.Config.Id) P$($i+1) $($check[0]): $rowDifference"}
        }
    }
}
"MAX_VALUE_DIFFERENCE|$maxDifference"

# Sequentially reproduce the Refute change log from the same drivers.
$oldOpeningNwc=[decimal]9.612
$newOpeningNwc=[decimal]12.205
$oldInterest=[decimal]61.079*[decimal]0.04
$newInterest=[decimal]0.778*[decimal]4
$oldProb=@{O1=[decimal]0.30;O2=[decimal]0.10;O3=[decimal]0.32;O4=[decimal]0.13;O5=[decimal]0.11;O6=[decimal]0.04}
$oldWeighted=[decimal]0;$nwcWeighted=[decimal]0;$interestWeighted=[decimal]0
foreach($result in $results){
    $id=$result.Config.Id
    if($id -eq 'O7'){continue}
    $p=[decimal]($oldProb[$id])
    $old=Recompute-Outcome $result.Config $oldOpeningNwc $oldInterest
    $afterNwc=Recompute-Outcome $result.Config $newOpeningNwc $oldInterest
    $afterInterest=Recompute-Outcome $result.Config $newOpeningNwc $newInterest
    $oldWeighted += $p*$old.PerShare
    $nwcWeighted += $p*$afterNwc.PerShare
    $interestWeighted += $p*$afterInterest.PerShare
    "CHANGE|$id|Old|$($old.PerShare)|AfterNWC|$($afterNwc.PerShare)|NWC_Effect|$($afterNwc.PerShare-$old.PerShare)|AfterInterest|$($afterInterest.PerShare)|Interest_Effect|$($afterInterest.PerShare-$afterNwc.PerShare)"
}
$splitWeighted=$interestWeighted+[decimal]0.07*([decimal]($recomputed['O7'].PerShare)-[decimal]($recomputed['O3'].PerShare))
"CHANGE_WEIGHTED|Old|$oldWeighted|AfterNWC|$nwcWeighted|NWC_Effect|$($nwcWeighted-$oldWeighted)|AfterInterest|$interestWeighted|Interest_Effect|$($interestWeighted-$nwcWeighted)|AfterSplit|$splitWeighted|Split_Effect|$($splitWeighted-$interestWeighted)"

$probability=[decimal]0;$weightedFull=[decimal]0;$weightedDisplayed=[decimal]0
foreach($result in $results){
    $p=[decimal]$result.Config.Probability
    $probability += $p
    $weightedFull += $p*[decimal]$recomputed[$result.Config.Id].PerShare
    $displayed=[decimal]('{0:F2}' -f [decimal]$recomputed[$result.Config.Id].PerShare)
    $weightedDisplayed += $p*$displayed
}
"FINAL|Probability|$probability|FullPrecisionWeighted|$weightedFull|DisplayedValueWeighted|$weightedDisplayed"

# Verify partition schedule flags from their observable tests.
foreach($result in $results){
    $id=$result.Config.Id
    $rows=$result.Rows
    $aiPass=[int]$rows[4].AIPass
    $softwarePass=[int]$rows[3].SWPass
    $restruct=[int]$rows[1].Restruct
    $funding=[int]$rows[2].Funding
    $peak=$rows[0].AI
    if($rows[1].AI -gt $peak){$peak=$rows[1].AI}
    if($rows[2].AI -gt $peak){$peak=$rows[2].AI}
    $displacement=0
    if($rows[4].AI -lt ([decimal]0.5*$peak)){$displacement=1}
    "PARTITION|$id|Restruct|$restruct|Funding|$funding|AIPassP5|$aiPass|SoftwarePassP4|$softwarePass|DisplacementP5|$displacement"
}
