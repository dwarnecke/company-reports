param([switch]$Export)
$ErrorActionPreference='Stop'
# Read only model input declarations. The audit never calls the original forecast functions
# or reads a saved schedule to compute a valuation.
$work=Split-Path -Parent $PSCommandPath
$model=Get-Content (Join-Path $work '02-model-dcf.ps1') -Raw -Encoding UTF8
$inputStart=$model.IndexOf('# USD millions')
$inputEnd=$model.IndexOf('function Blend')
. ([scriptblock]::Create($model.Substring($inputStart,$inputEnd-$inputStart)))

$offeringObserved=[decimal]1990
$liquidObserved=[decimal]209.454+[decimal]788.458+[decimal]664.482
$creditExpiry=2045
# A one-off share grant adjustment is entered only for an incremental disclosed award.
$shareAdjustment=[decimal]0.798258
$firstHistoricalCapital=[decimal]383.862+70.688-54.393-285.896-23.545-2.221+30
$september2025Capital=[decimal]2287.799+1768.232-346.032-736.333-402.603-28-9.495+75

function Total($items) {
    $sum=[decimal]0
    foreach($item in $items) { $sum += [decimal]$item }
    $sum
}
function Mix([decimal]$position,[decimal]$left,[decimal]$right) {
    (1-$position)*$left+$position*$right
}
function Match([decimal]$before,[decimal]$after,[string]$what) {
    if ([Math]::Abs($after-$before) -gt [decimal]0.0000001) {
        throw "$what is out of balance or failed comparison: $before vs $after"
    }
}
# Inputs re-derived against the filing and IRS and Treasury sources.
$discount=[decimal]0.0484+[decimal]0.0462
$oldPeriodDays=([datetime]'2026-12-31'-[datetime]'2026-12-16').Days
$q4Days=([datetime]'2027-01-01'-[datetime]'2026-10-01').Days
$beforeDateDays=$q4Days-$oldPeriodDays
$releaseMidpoint=([decimal]505+[decimal]515)/2
Match ($releaseMidpoint-[decimal]318.549) (Total $q4_26) 'FY26 quarter bridge'
Match $liquidObserved $cashSept 'Treasury cash input'
Match $offeringObserved $offering 'October net financing'
$latestDebt=[decimal]67.114+[decimal]28.392
$tradeOperating=([decimal]175.268-14.034-2.305-3.142)+[decimal]69.581
$netOperatingWC=[decimal]165.076+57.230+317.919-71.598-14.126-$tradeOperating-241.810
$longOperatingNet=[decimal]423.746-178.135-60.252-71.604
$auditedCap=[decimal]120+$netOperatingWC+[decimal]859.423+1145.061+3222.103+$longOperatingNet
$capitalShare=$latestDebt/$auditedCap
$openingNetNonop=$liquidObserved+$offeringObserved-[decimal]240*$beforeDateDays/$q4Days-[decimal]120+
    ([decimal]71.598+178.134)*[decimal]0.50+[decimal]14.126-7.269-3.984
Match $openingExcessAssets $openingNetNonop 'Excess-asset bridge'
Match $latestInvestedCapital $auditedCap 'September invested capital'
$reportedShares=[decimal]462.881896
$shareAudit=$reportedShares+[decimal]29.5+2.783889+18.515487+8.358879+8.703589+0.543152
Match $shares $shareAudit 'Dilution estimate'
$beginDebt=$latestDebt-[decimal]1.998*$beforeDateDays/$q4Days
$oneYearFactor=[decimal]1.10*[decimal]1.10
Match ([decimal]121/$oneYearFactor) 100 'Two-period discount test'

function PathAt($inputAnchors,[int]$year,[decimal[]]$early,[decimal[]]$late) {
    $yr=[Math]::Min(10,$year)
    if ($yr -lt 6) {
        $left=$inputAnchors.First; $right=$inputAnchors.Five; $w=$early[$yr-1]
    } else {
        $left=$inputAnchors.Five; $right=$inputAnchors.Ten; $w=$late[$yr-6]
    }
    $result=[decimal[]]::new($left.Count)
    for($ix=0;$ix -lt $left.Count;$ix++) { $result[$ix]=Mix $w $left[$ix] $right[$ix] }
    return ,$result
}
function SalesPairs([decimal[]]$inputPairs) {
    $lines=for($ix=0;$ix -lt $inputPairs.Count;$ix+=2) { $inputPairs[$ix]*$inputPairs[$ix+1] }
    return ,([decimal[]]$lines)
}
function OpCost($curve,[decimal]$sales,[int]$yr) {
    if($yr -le 5){ Mix (([decimal]$yr-1)/4) $curve[0] ($curve[1]*$sales); return }
    if($yr -le 10){ $sales*(Mix (([decimal]$yr-5)/5) $curve[1] $curve[2]); return }
    $sales*(Mix (([decimal]$yr-10)/10) $curve[2] $curve[3])
}
function Make-Drivers($path,[int]$year,[bool]$cycleFix) {
    $kind=$path.Family
    $go=[decimal[]](0,.17,.38,.65,1)
    $broad=[decimal[]](.12,.29,.50,.75,1)
    $mature=[decimal[]](.26,.50,.71,.88,1)
    $later=if($kind -in 'C1','C2') {$mature} else {$broad}
    $fabEarly=if($path.Retains) {$go} else {[decimal[]](0,.08,.25,.65,1)}
    $systems=PathAt $computing[$kind] $year $go $later
    $services=PathAt $adjacent[$kind] $year $go $later
    $merchant=PathAt $foundry[$path.Id] $year $fabEarly $mature
    $milestoneScale=[decimal]1; $servicesScale=[decimal]1; $fabScale=[decimal]1
    for($step=11;$step -le $year;$step++){
        $fade=([decimal]$step-11)/9
        if($kind -eq 'A') { $dev=.16; $otherDev=.075 } else { $dev=.094; $otherDev=.06 }
        $milestoneScale*=1+(Mix $fade $dev .036)
        $servicesScale*=1+(Mix $fade $otherDev .036)
        $fabScale*=1+(Mix $fade .052 .036)
    }
    foreach($ix in 0,2,4,6){$systems[$ix]*=$milestoneScale}
    foreach($ix in 0,2,4){$services[$ix]*=$servicesScale}
    foreach($ix in 0,4,6){$merchant[$ix]*=$fabScale}
    $qSales=SalesPairs $systems
    $aSales=SalesPairs $services
    $cyclic=[decimal]1
    if($cycle.ContainsKey($year)) {$cyclic=$cycle[$year]}
    $distance=$path.Years-$year
    if($distance -lt 3){
        $normalization=[decimal]0.0232
        if($cycleFix -and $path.Years -eq 20) {
            $normalization=(3-$cycle[13]-$cycle[14]-$cycle[15])/10
        }
        $cyclic*=1-$normalization*(3-$distance)/3
    }
    $load=$merchant[1]*$cyclic
    $rawVolume=$merchant[0]*$load*$merchant[2]
    $fSales=[decimal[]](($rawVolume*$merchant[3]),($merchant[4]*$merchant[5]*$cyclic),($merchant[6]*$cyclic))
    if($year -eq 1){
        $openingSales=for($ix=0;$ix -lt 3;$ix++){
            $fy27[$ix]-$q4_27[$ix]*$oldPeriodDays/$q4Days+$q4_26[$ix]*$oldPeriodDays/$q4Days
        }
        $computeScale=$openingSales[0]/(Total $qSales)
        $otherScale=$openingSales[1]/(Total $aSales)
        $merchantScale=$openingSales[2]/(Total $fSales)
        foreach($ix in 0..3){ $qSales[$ix]*=$computeScale }
        foreach($ix in 0..2){ $aSales[$ix]*=$otherScale; $fSales[$ix]*=$merchantScale }
        foreach($ix in 0,2,4,6){$systems[$ix]*=$computeScale}
        foreach($ix in 0,2,4){$services[$ix]*=$otherScale}
        $load*=$merchantScale
        $rawVolume*=$merchantScale
    }
    [pscustomobject]@{ Q=$qSales; A=$aSales; F=$fSales; Volume=$rawVolume; Rated=$merchant[0]; Load=$load
        Yield=$merchant[2]; WaferPrice=$merchant[3]; SystemUnits=$systems[0]; SystemPrice=$systems[1]
        QpuUnits=$systems[2]; QpuPrice=$systems[3]; SecurityAccounts=$services[0]; SecurityPrice=$services[1] }
}
function Forecast($path,[decimal]$usedRate,[bool]$newDebt,[bool]$freeze,[bool]$cycleFix,[bool]$taxFix,[decimal]$denominator) {
    $id=$path.Id; $family=$path.Family
    $debt=$beginDebt; $ppe=$openingPpe; $intang=$openingIntangibles; $soft=[decimal]0
    $wc=$netOperatingWC
    $fundequip=$openingOperatingLeaseNet+$otherOperatingAssets
    $unearned=$offMarketOpening
    $bookEquity=$operatingCash+$ppe+$intang+$openingGoodwill+$wc+$fundequip-$otherOperatingLiabilities-$debt
    $prevQ=[decimal]260; $prevFab=[decimal]950; $previousSales=[decimal]0
    $oldLoss=$pretaxNol; $newLoss=[decimal]0; $credit=$taxCredits
    $disc=[decimal]1; $explicitPv=[decimal]0
    $prevRatios=$null
    $anchor=if($path.Years -eq 20){10}else{7}
    $targetTen=[decimal]0
    $l=if($newDebt){$capitalShare}else{[decimal]0}
    $series=for($yr=1;$yr -le $path.Years;$yr++){
        $x=Make-Drivers $path $yr $cycleFix
        $q=Total $x.Q; $a=Total $x.A; $f=Total $x.F
        $sales=$q+$a+$f
        if($yr -eq 10){$targetTen=$sales}
        $learning=[Math]::Min([decimal]1,([decimal]$yr-1)/12)
        $resize=[Math]::Min([decimal]1,([decimal]$yr-1)/6)
        $qDirect=[decimal]0; $aDirect=[decimal]0
        for($i=0;$i -lt 4;$i++) {
            $target=$steadyComputeDirect[$family][$i]
            if($family -eq 'A' -and $i -eq 1){$target=$final.AHostedCost}
            $qDirect+=$x.Q[$i]*(Mix $learning $firstComputeDirect[$i] $target)
        }
        for($i=0;$i -lt 3;$i++){
            $aDirect+=$x.A[$i]*(Mix $learning $firstAdjacentDirect[$i] $steadyAdjacentDirect[$i])
        }
        $fixedEnd=if($path.Retains){24}else{13}
        $fabDirect=$x.Volume*$final.FabWaferCost+[decimal]0.62*$x.F[1]+[decimal]0.94*$x.F[2]+
            [decimal]0.05*$x.Rated+(Mix $resize 29 $fixedEnd)
        $totalDirect=$qDirect+$aDirect+$fabDirect
        $qDev=OpCost $computeRd[$family] $q $yr
        $aDev=OpCost $adjRd[$family] $a $yr
        $fDev=[decimal]0.054*$f+(Mix $resize 9 7)
        $sAndM=OpCost $centralSell[$family] $sales $yr
        $ga=OpCost $centralAdmin[$family] $sales $yr
        if($id -in 'A2','B2','C2' -and $yr -in 4,5,6){$ga+=20}
        $stockCurve=$sbc[$family]
        if($yr -le 5){$stockBase=Mix (([decimal]$yr-1)/4) $stockCurve[0] $stockCurve[1]}
        elseif($yr -le 10){$stockBase=Mix (([decimal]$yr-5)/5) $stockCurve[1] $stockCurve[2]}
        else{$stockBase=$sales*(Mix (([decimal]$yr-10)/10) ($stockCurve[2]/$targetTen) $stockCurve[3])}
        $stock=$stockBase*(Mix ([Math]::Min([decimal]1,([decimal]$yr-1)/4)) 1 $final.SBC)
        $qSpend=$final.PlatformCapex*($q*[decimal]0.07+[Math]::Max([decimal]0,$q-$prevQ)*[decimal]0.34)
        $fSpend=$f*[decimal]0.105+[Math]::Max([decimal]0,$x.Rated-$prevFab)*[decimal]0.18
        $tangibleSpend=$qSpend+$fSpend+$x.A[0]*[decimal]0.025+$x.A[1]*[decimal]0.11+$x.A[2]*[decimal]0.19
        $softwareSpend=($q+$a)*[decimal]0.018
        $totalSpend=$tangibleSpend+$softwareSpend
        $step=if($yr -le 5){$ppeStepUp[$yr-1]}else{[decimal]0}
        $dep=[Math]::Min($ppe+$tangibleSpend,($ppe+$tangibleSpend/2)*[decimal]0.165+$step)
        $acqAmort=[Math]::Min($intang,$amortization[$yr-1])
        $softwareDep=[Math]::Min($soft+$softwareSpend,($soft+$softwareSpend/2)*[decimal]0.31)
        $da=$dep+$softwareDep+$acqAmort
        $op=$sales-(Total @($totalDirect,$qDev,$aDev,$fDev,$sAndM,$ga,$stock,$da))
        if($yr -le 3){$unearned-=$offMarketRelease[$yr-1]}
        $ar=$sales*(Mix $resize .174 .13)
        $contract=$sales*(Mix $resize .065 .053)
        $inventory=$totalDirect*(Mix $resize .205 .17)
        $prepaid=$sales*(Mix $resize .085 .05)
        $payables=($totalDirect+$qDev+$aDev+$fDev+$sAndM+$ga)*(Mix $resize .192 .185)
        $advance=$sales*(Mix $resize .198 .17)
        $working=$ar+$contract+$inventory+$prepaid-$payables-$advance-$unearned
        $other=if($yr -le 7){$cashIntegrationAndBuild[$yr-1]}else{[decimal]0}
        if($yr -eq $anchor){$prevRatios=@{ E=$op/$sales; C=$totalSpend/$sales; D=$da/$sales; W=$working/$sales }}
        if($freeze -and $yr -gt $anchor){
            $op=$prevRatios.E*$sales; $totalSpend=$prevRatios.C*$sales
            $tangibleSpend=$totalSpend-$softwareSpend; $da=$prevRatios.D*$sales
            $dep=$da-$softwareDep-$acqAmort
            $working=$prevRatios.W*$sales
        }
        $deltaWorking=$working-$wc
        $netInvestment=$totalSpend+$deltaWorking+$other-$da
        $interest=$debt*$(if($yr -le 4){[decimal]0.07}else{[decimal]0.0684})
        $pretax=$op-$interest
        $baseTax=$pretax+[decimal]0.25*$acqAmort
        $tax=[decimal]1
        if($baseTax -le 0){$newLoss += -$baseTax*[decimal]0.65}
        else{
            $allowed=[decimal]0.80*$baseTax
            $oldOffset=[Math]::Min([decimal]100,[Math]::Min($oldLoss,$allowed)); $oldLoss-=$oldOffset
            $newOffset=[Math]::Min($newLoss,$allowed-$oldOffset); $newLoss-=$newOffset
            $federal=[decimal]0.21*($baseTax-$oldOffset-$newOffset)
            $claim=[Math]::Min([decimal]5,[Math]::Min($credit,$federal)); $credit-=$claim
            $tax=[Math]::Max([decimal]1,$federal-$claim+[decimal]0.03*$baseTax)
        }
        $ni=$pretax-$tax-[decimal]0.0075*$f
        $borrowing=$l*$netInvestment
        $cash=$ni+$da-$totalSpend-$deltaWorking-$other+$borrowing
        $disc*=1+$usedRate; $present=$cash/$disc; $explicitPv+=$present
        $ppe+=$tangibleSpend-$dep; $soft+=$softwareSpend-$softwareDep; $intang-=$acqAmort
        $fundequip+=$other; $wc=$working; $debt+=$borrowing; $bookEquity+=$ni-$cash
        $endCap=$operatingCash+$ppe+$soft+$intang+$openingGoodwill+$wc+$fundequip-$otherOperatingLiabilities
        Match $endCap ($debt+$bookEquity) "$id P$yr operating capital"
        $growth=if($previousSales -gt 0){$sales/$previousSales-1}else{$null}
        [pscustomobject]@{ ID=$id; Period=$yr; Revenue=$sales; Compute=$q; Adjacent=$a; Foundry=$f; EBIT=$op; Margin=$op/$sales; Growth=$growth
            DirectCompute=$qDirect; DirectAdjacent=$aDirect; DirectFoundry=$fabDirect; Engineering=$qDev+$aDev+$fDev; CashSGA=$sAndM+$ga
            Pretax=$pretax; CurrentTax=$tax; NI=$ni; SBC=$stock; DA=$da; Capex=$totalSpend; WCInvestment=$deltaWorking; Other=$other
            NetBorrow=$borrowing; OwnerCF=$cash; PVCF=$present; ReciprocalDiscount=1/$disc; IC=$endCap; Debt=$debt; Equity=$bookEquity; PPE=$ppe
            Systems=$x.SystemUnits; SystemPrice=$x.SystemPrice; QPUs=$x.QpuUnits; QpuPrice=$x.QpuPrice; SecurityAccounts=$x.SecurityAccounts; SecurityPrice=$x.SecurityPrice
            WaferRevenue=$x.F[0]; FabRated=$x.Rated; FabLoad=$x.Load; FabYield=$x.Yield; FabPrice=$x.WaferPrice
            PriorNOL=$oldLoss; NewNOL=$newLoss; RemainingCredits=$credit }
        $previousSales=$sales; $prevQ=$q; $prevFab=$x.Rated
    }
    $last=$series[-1]
    $g=[decimal]0.03
    $terminalEbit=$last.EBIT*(1+$g)
    $terminalNopat=$terminalEbit*[decimal]0.76
    $terminalEbt=$terminalEbit-[decimal]0.0684*$debt
    $terminalTax=[Math]::Max([decimal]1,[decimal]0.24*$terminalEbt)
    $terminalNI=$terminalEbt-$terminalTax-$last.Foundry*(1+$g)*[decimal]0.0075
    $terminalInvest=$terminalNopat*$g/$usedRate
    $terminalOCF=$terminalNI-$terminalInvest*(1-$l)
    $terminalPV=$terminalOCF/($usedRate-$g)/$disc
    $shield=[decimal]0
    if($taxFix -and $terminalEbt -gt 0){
        $yearDate=2026+$path.Years
        $futureFactor=$disc
        $futureEbt=$terminalEbt
        for($k=1;$k -le 200 -and ($oldLoss+$newLoss+$credit) -gt 0;$k++){
            $futureFactor*=1+$usedRate
            $futureAllowed=[decimal]0.8*$futureEbt
            $historicalUse=[Math]::Min([decimal]100,[Math]::Min($oldLoss,$futureAllowed)); $oldLoss-=$historicalUse
            $forecastUse=[Math]::Min($newLoss,$futureAllowed-$historicalUse); $newLoss-=$forecastUse
            $futureFederal=[decimal]0.21*($futureEbt-$historicalUse-$forecastUse)
            if($yearDate+$k -gt $creditExpiry){$credit=0}
            $futureCredit=[Math]::Min([decimal]5,[Math]::Min($credit,$futureFederal)); $credit-=$futureCredit
            $taxWith=[Math]::Max([decimal]1,$futureFederal-$futureCredit+$futureEbt*[decimal]0.03)
            $taxWithout=[Math]::Max([decimal]1,$futureEbt*[decimal]0.24)
            $shield+=($taxWithout-$taxWith)/$futureFactor
            $futureEbt*=1+$g
        }
    }
    $unfloored=($explicitPv+$terminalPV+$shield+$openingNetNonop)/$denominator
    [pscustomobject]@{ ID=$id; Name=$path.Name; Probability=$path.P; Periods=$series; P5=$series[4].Revenue; P10=$series[9].Revenue
        RawValue=$unfloored; Value=[Math]::Max([decimal]0,$unfloored); PVExplicit=$explicitPv; PVTerminal=$terminalPV; TaxShieldPV=$shield
        TerminalSales=$last.Revenue*(1+$g); TerminalNI=$terminalNI; TerminalNOPAT=$terminalNopat; TerminalReinvestment=$terminalInvest
        TerminalBorrowing=$l*$terminalInvest; TerminalCF=$terminalOCF; TerminalGrowth=$last.Growth; Margin=$last.Margin; PreFade=$anchor
        MinPPE=($series | Measure-Object PPE -Minimum).Minimum; EndingOldLoss=$last.PriorNOL; EndingNewLoss=$last.NewNOL; EndingCredits=$last.RemainingCredits }
}
function DistressAudit([decimal]$atRate,[decimal]$denominator) {
    $denom=[decimal]1
    for($y=1;$y -le 5;$y++){$denom*=1+$atRate}
    $residual=[decimal](105+45+18+130+20-110-112-80-78)
    return [pscustomobject]@{ ID='D'; Name='Financial Restructuring'; Probability=[decimal]0.05; RawValue=$residual/$denom/$denominator; Value=0 }
}
$originalFile=Import-Csv (Join-Path $work '02-model-final-valuation.csv')
$originalSensitivity=Import-Csv (Join-Path $work '02-model-final-sensitivity.csv')
$originalAnnual=Import-Csv (Join-Path $work '02-model-final-schedules.csv')
$recomputed=@(foreach($row in $cases){Forecast $row $discount $true $false $false $false $shareAudit}; DistressAudit $discount $shareAudit)
$originalRates=@{}
foreach($case in $cases) {
    $s0=$originalSensitivity | Where-Object ID -eq $case.Id
    $pre=Forecast $case $discount $true $true $false $false $shareAudit
    Match $s0.PreFade $pre.Value "$($case.Id) original frozen value"
    $originalRates[$case.Id]=$pre
}
foreach($calc in $recomputed) {
    $saved=$originalFile | Where-Object ID -eq $calc.ID
    Match $saved.UnflooredPerShare $calc.RawValue "$($calc.ID) original valuation"
    if($calc.ID -eq 'D'){ continue }
    Match $saved.P5 $calc.P5 "$($calc.ID) P5"
    Match $saved.P10 $calc.P10 "$($calc.ID) P10"
    Match $saved.TerminalInvest $calc.TerminalReinvestment "$($calc.ID) original terminal reinvestment"
    $exported=$originalAnnual | Where-Object ID -eq $calc.ID
    foreach($derived in $calc.Periods) {
        $a=$exported[[int]$derived.Period-1]
        Match $a.Revenue $derived.Revenue "$($calc.ID) P$($derived.Period) revenue"
        Match $a.OperatingIncome $derived.EBIT "$($calc.ID) P$($derived.Period) EBIT"
        Match $a.NetCommon $derived.NI "$($calc.ID) P$($derived.Period) net income"
        Match $a.OCF $derived.OwnerCF "$($calc.ID) P$($derived.Period) owner cash flow"
        Match $a.InvestedCapital $derived.IC "$($calc.ID) P$($derived.Period) invested capital"
    }
}
$afterTax=@(foreach($row in $cases){Forecast $row $discount $true $false $false $true $shareAudit}; DistressAudit $discount $shareAudit)
$afterCycle=@(foreach($row in $cases){Forecast $row $discount $true $false $true $true $shareAudit}; DistressAudit $discount $shareAudit)
$correctedShares=$shareAudit+$shareAdjustment
$afterShares=@(foreach($row in $cases){Forecast $row $discount $true $false $true $true $correctedShares}; DistressAudit $discount $correctedShares)
$senses=foreach($case in $cases){
    $minus=Forecast $case ($discount-[decimal]0.01) $true $false $true $true $correctedShares
    $plus=Forecast $case ($discount+[decimal]0.01) $true $false $true $true $correctedShares
    $zeroNew=Forecast $case $discount $false $false $true $true $correctedShares
    $held=Forecast $case $discount $true $true $true $true $correctedShares
    [pscustomobject]@{ ID=$case.Id; Minus=$minus.Value; Plus=$plus.Value; NoNew=$zeroNew.Value; Held=$held.Value
        OldHeldRaw=$originalRates[$case.Id].RawValue; OldHeldMinimumPPE=$originalRates[$case.Id].MinPPE
        HeldRaw=$held.RawValue; MinFrozenPPE=$held.MinPPE }
}
function Weight($paths,[bool]$roundPerShare) {
    $pieces=foreach($path in $paths){
        $perShare=[decimal]$path.Value
        if($roundPerShare){$perShare=[decimal]::Round($perShare,2,[MidpointRounding]::AwayFromZero)}
        $perShare*[decimal]$path.Probability
    }
    Total $pieces
}
$summary=for($i=0;$i -lt $afterShares.Count;$i++){
    $old=$recomputed[$i]; $tax=$afterTax[$i]; $cycleAdjusted=$afterCycle[$i]; $corrected=$afterShares[$i]
    [pscustomobject]@{ ID=$old.ID; Name=$old.Name; Probability=$old.Probability; Recomputed=$old.Value; AfterTax=$tax.Value
        AfterCycle=$cycleAdjusted.Value; Final=$corrected.Value; Raw=$corrected.RawValue; ShieldPV=$corrected.TaxShieldPV
        P5=$corrected.P5; P10=$corrected.P10; PVExplicit=$corrected.PVExplicit; PVTerminal=$corrected.PVTerminal
        TerminalNI=$corrected.TerminalNI; TerminalNOPAT=$corrected.TerminalNOPAT; NetInvest=$corrected.TerminalReinvestment
        TerminalBorrowing=$corrected.TerminalBorrowing; TerminalCF=$corrected.TerminalCF; TerminalSales=$corrected.TerminalSales
        EBITMargin=$corrected.Margin; Growth=$corrected.TerminalGrowth; OldNOLAtHorizon=$corrected.EndingOldLoss
        NewNOLAtHorizon=$corrected.EndingNewLoss; CreditsAtHorizon=$corrected.EndingCredits }
}
Match (Total $summary.Probability) 1 'Final probability sum'
$result=@{
    Base=(Weight $recomputed $false); AfterTax=(Weight $afterTax $false); AfterCycle=(Weight $afterCycle $false)
    Final=(Weight $afterShares $false); Printed=(Weight $afterShares $true); L=$capitalShare; Excess=$openingNetNonop
    DilutedShares=$correctedShares; September2025Capital=$september2025Capital
    HistoricalROIC2025=[decimal]-633.715/(($firstHistoricalCapital+$historicalCapital2025)/2)
    HistoricalROICTTM=[decimal]-1270.456/(($september2025Capital+$auditedCap)/2)
}
[pscustomobject]$result | Format-List
$summary | Select-Object ID,Recomputed,AfterTax,AfterCycle,Final,ShieldPV | Format-Table -AutoSize
$senses | Format-Table -AutoSize
if($Export){
    $summary | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $work '03-refute-valuation.csv')
    $senses | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $work '03-refute-sensitivities.csv')
    $afterShares.Periods | Where-Object {$_} | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $work '03-refute-schedules.csv')
    [pscustomobject]$result | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $work '03-refute-weighted.csv')
}
