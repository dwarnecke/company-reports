$ErrorActionPreference = 'Stop'

# Final-review reconstruction from the recorded drivers. USD millions except per-share data.
# All compounding and discounting use repeated decimal multiplication; no Math.Pow.
$r = [decimal]0.0499 + [decimal]0.0420
$shares = [decimal]461.774889
$excessAssets = [decimal]3462
$taxRate = [decimal]0.23
$fixedInterest = [decimal]529
$salesInterestRate = [decimal]0.007
$baselineRevenue = [decimal]74729
$guide2026 = [decimal]67589 * [decimal]1.17
$daysOld = [decimal]65
$daysNew = [decimal]300
$daysYear = [decimal]365
$baseSegments = @([decimal]11787,[decimal]17416,[decimal]28896,[decimal]13088,[decimal]3542)
$openingNwc = [decimal]10752
$openingPpe = [decimal]15628
$openingFinanceAssets = [decimal]25208
$minimumCash = [decimal]4000
$debt = [decimal]45146

function DecimalArray([string]$values) {
    $result = @()
    foreach ($value in ($values -split ',')) { $result += [decimal]$value }
    return $result
}

function NewOutcome(
    [string]$id,[string]$name,[decimal]$probability,[decimal]$terminalGrowth,
    [string]$pg,[string]$otherPe,[string]$ci,[string]$ri,[string]$fp,
    [string]$operatingMargin,[string]$da,[string]$capex,[string]$workingCapital,[string]$otherReinvestment
) {
    return @{
        id=$id; name=$name; probability=$probability; terminalGrowth=$terminalGrowth
        growth=@((DecimalArray $pg),(DecimalArray $otherPe),(DecimalArray $ci),(DecimalArray $ri),(DecimalArray $fp))
        operatingMargin=(DecimalArray $operatingMargin); da=(DecimalArray $da); capex=(DecimalArray $capex)
        workingCapital=(DecimalArray $workingCapital); otherReinvestment=(DecimalArray $otherReinvestment)
    }
}

$outcomes = @()
$outcomes += NewOutcome 'O1' 'Power platform' 0.30 0.025 `
 '0.35,0.22,0.18,0.14,0.10,0.07,0.05,0.04,0.035,0.03' `
 '0.12,0.08,0.06,0.05,0.04,0.035,0.03,0.0275,0.025,0.025' `
 '0.07,0.035,0.03,0.025,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.06,0.04,0.035,0.03,0.03,0.03,0.0275,0.025,0.025,0.025' `
 '0.03,0.04,0.04,0.035,0.035,0.03,0.03,0.0275,0.025,0.025' `
 '0.19,0.195,0.20,0.205,0.21,0.215,0.215,0.2125,0.2075,0.2075' `
 '0.032,0.032,0.032,0.032,0.0315,0.031,0.0305,0.03,0.03,0.03' `
 '0.070,0.068,0.070,0.077,0.053,0.049,0.049,0.0475,0.0445,0.045' `
 '0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15,0.15' `
 '0.022,0.022,0.021,0.020,0.019,0.018,0.017,0.0165,0.016,0.0155'

$outcomes += NewOutcome 'O2' 'Core persists' 0.39 0.025 `
 '0.20,0.10,0.08,0.06,0.05,0.04,0.035,0.03,0.0275,0.025' `
 '0.05,0.03,0.03,0.0275,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.02,0.025,0.025,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
 '0.02,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025' `
 '0.02,0.03,0.03,0.03,0.03,0.03,0.0275,0.025,0.025,0.025' `
 '0.185,0.18,0.175,0.18,0.185,0.185,0.1825,0.175,0.175,0.175' `
 '0.032,0.032,0.032,0.0315,0.031,0.03,0.03,0.03,0.03,0.03' `
 '0.055,0.052,0.050,0.048,0.046,0.045,0.045,0.045,0.045,0.045' `
 '0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14' `
 '0.020,0.020,0.019,0.018,0.017,0.016,0.0155,0.015,0.015,0.015'

$outcomes += NewOutcome 'O3' 'Cycle resets' 0.19 0.025 `
 '0.15,-0.06,0.05,0.10,0.08,0.06,0.04,0.03,0.025,0.025' `
 '-0.03,-0.12,0.03,0.06,0.05,0.04,0.03,0.025,0.025,0.025' `
 '-0.15,-0.22,0.08,0.12,0.08,0.05,0.03,0.025,0.025,0.025' `
 '-0.12,-0.20,0.08,0.10,0.08,0.05,0.03,0.025,0.025,0.025' `
 '-0.03,-0.12,0.02,0.04,0.04,0.03,0.025,0.025,0.025,0.025' `
 '0.13,0.06,0.11,0.15,0.17,0.18,0.18,0.175,0.175,0.175' `
 '0.033,0.034,0.034,0.033,0.032,0.031,0.03,0.03,0.03,0.03' `
 '0.055,0.050,0.042,0.043,0.045,0.045,0.045,0.045,0.045,0.045' `
 '0.15,0.15,0.15,0.15,0.14,0.14,0.14,0.14,0.14,0.14' `
 '0.015,0.010,0.010,0.012,0.014,0.015,0.015,0.015,0.015,0.015'

$outcomes += NewOutcome 'O4' 'Power overbuild' 0.07 0.015 `
 '0.30,0.20,-0.25,-0.30,-0.10,0.00,0.05,0.04,0.03,0.025' `
 '0.10,0.08,-0.10,-0.12,-0.04,0.00,0.02,0.02,0.02,0.02' `
 '0.05,0.02,-0.05,-0.05,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.04,0.02,-0.05,-0.05,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.03,0.03,-0.02,-0.03,0.00,0.02,0.02,0.02,0.02,0.02' `
 '0.19,0.17,0.10,0.06,0.08,0.10,0.12,0.145,0.145,0.145' `
 '0.032,0.034,0.036,0.036,0.035,0.034,0.033,0.032,0.031,0.03' `
 '0.070,0.070,0.060,0.050,0.040,0.035,0.035,0.035,0.035,0.035' `
 '0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12' `
 '0.020,0.020,0.012,0.008,0.008,0.010,0.012,0.013,0.014,0.015'

$outcomes += NewOutcome 'O5' 'Ecosystem erosion' 0.04 0.015 `
 '0.20,0.05,0.02,0.00,-0.02,0.00,0.01,0.015,0.015,0.015' `
 '0.05,0.01,-0.01,-0.02,-0.02,0.00,0.01,0.015,0.015,0.015' `
 '0.03,0.01,-0.01,-0.02,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.02,0.01,-0.01,-0.02,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.02,0.02,0.00,-0.01,-0.01,0.00,0.01,0.015,0.015,0.015' `
 '0.18,0.17,0.16,0.15,0.14,0.12,0.115,0.11,0.11,0.11' `
 '0.032,0.032,0.032,0.032,0.031,0.03,0.03,0.03,0.03,0.03' `
 '0.050,0.048,0.046,0.044,0.042,0.040,0.038,0.036,0.035,0.035' `
 '0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13' `
 '0.020,0.020,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015'

$outcomes += NewOutcome 'O6' 'Solvency break' 0.01 0 `
 '0.10,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.05,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.08,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.07,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.05,-0.40,-1,0,0,0,0,0,0,0' `
 '0.05,-0.08,0,0,0,0,0,0,0,0' `
 '0.032,0.030,0,0,0,0,0,0,0,0' `
 '0.045,0.025,0,0,0,0,0,0,0,0' `
 '0.05,0.05,0,0,0,0,0,0,0,0' `
 '0.010,0.005,0,0,0,0,0,0,0,0'

function CopyOutcome($source) {
    $growth=@()
    for($j=0;$j -lt 5;$j++){$a=@();for($i=0;$i -lt 10;$i++){$a += [decimal]$source.growth[$j][$i]};$growth += ,$a}
    $opm=@();for($i=0;$i -lt 10;$i++){$opm += [decimal]$source.operatingMargin[$i]}
    return @{id=$source.id;name=$source.name;probability=$source.probability;terminalGrowth=$source.terminalGrowth;growth=$growth;operatingMargin=$opm;da=$source.da;capex=$source.capex;workingCapital=$source.workingCapital;otherReinvestment=$source.otherReinvestment}
}

function BuildSchedule($outcome,[bool]$useTiming,[bool]$useFixedInterest) {
    $rows=@();$segments=@($baseSegments[0],$baseSegments[1],$baseSegments[2],$baseSegments[3],$baseSegments[4])
    $priorRevenue=$baselineRevenue;if($useTiming){$priorRevenue=$guide2026}
    $nwc=$openingNwc;$ppe=$openingPpe;$financeAssets=$openingFinanceAssets
    $openingEquity=$openingNwc+$openingPpe+$openingFinanceAssets+$minimumCash-$debt
    $equity=$openingEquity;$maxBalanceError=[decimal]0
    for($i=0;$i -lt 10;$i++){
        if($i -eq 0 -and $useTiming){
            for($j=0;$j -lt 5;$j++){
                $guideSegment=$baseSegments[$j]*$guide2026/$baselineRevenue
                $segments[$j]=$guideSegment*$daysOld/$daysYear+$guideSegment*([decimal]1+$outcome.growth[$j][0])*$daysNew/$daysYear
            }
        }else{
            for($j=0;$j -lt 5;$j++){$segments[$j]=$segments[$j]*([decimal]1+$outcome.growth[$j][$i])}
        }
        $revenue=[decimal]0;foreach($segment in $segments){$revenue += $segment}
        $operatingIncome=$revenue*$outcome.operatingMargin[$i]
        $interest=$revenue*$salesInterestRate;if($useFixedInterest){$interest=$fixedInterest}
        if($outcome.id -eq 'O6' -and $i -ge 2){$interest=[decimal]0}
        $netIncome=($operatingIncome-$interest)*([decimal]1-$taxRate)
        $da=$revenue*$outcome.da[$i]
        $capex=$revenue*$outcome.capex[$i]
        $workingCapital=($revenue-$priorRevenue)*$outcome.workingCapital[$i]
        $other=$revenue*$outcome.otherReinvestment[$i]
        $ownerCash=$netIncome+$da-$capex-$workingCapital-$other
        $nwc += $workingCapital;$ppe += $capex-$da;$financeAssets += $other
        $investedCapital=$nwc+$ppe+$financeAssets
        $equity += $netIncome-$ownerCash
        $balanceError=$investedCapital+$minimumCash-$debt-$equity
        if($balanceError -lt 0){$absoluteError=-$balanceError}else{$absoluteError=$balanceError}
        if($absoluteError -gt $maxBalanceError){$maxBalanceError=$absoluteError}
        $ownerMargin=[decimal]0;if($revenue -ne 0){$ownerMargin=$ownerCash/$revenue}
        $rows += @{period=$i+1;segments=@($segments[0],$segments[1],$segments[2],$segments[3],$segments[4]);revenue=$revenue;operatingIncome=$operatingIncome;interest=$interest;netIncome=$netIncome;da=$da;capex=$capex;workingCapital=$workingCapital;other=$other;ownerCash=$ownerCash;ownerMargin=$ownerMargin;balanceError=$balanceError}
        $priorRevenue=$revenue
    }
    return @{rows=$rows;maxBalanceError=$maxBalanceError}
}

function ApplyCashMarginLimits($outcome) {
    $copy=CopyOutcome $outcome
    $initial=BuildSchedule $copy $true $true
    for($i=0;$i -lt 10;$i++){
        $limit=[decimal]-1
        if($copy.id -eq 'O1'){if($i -le 3){$limit=[decimal]0.08}else{$limit=[decimal]0.12}}
        if($copy.id -eq 'O2'){$limit=[decimal]0.09}
        if($copy.id -eq 'O3'){if($i -eq 1){$limit=[decimal]0.04};if($i -ge 3){$limit=[decimal]0.08}}
        if($copy.id -eq 'O4' -and $i -ge 4){$limit=[decimal]0.06}
        if($copy.id -eq 'O5' -and $i -ge 5){$limit=[decimal]0.06}
        if($limit -ge 0 -and $initial.rows[$i].ownerMargin -gt $limit){
            $copy.operatingMargin[$i] -= ($initial.rows[$i].ownerMargin-$limit)/([decimal]1-$taxRate)
        }
    }
    return $copy
}

function PresentValue($outcome,$schedule,[bool]$explicitTerminal) {
    $discountFactor=[decimal]1;$pvExplicit=[decimal]0;$periodLimit=10
    if($outcome.id -eq 'O6'){$periodLimit=2}
    for($i=0;$i -lt $periodLimit;$i++){
        $discountFactor *= ([decimal]1+$r)
        $pvExplicit += $schedule.rows[$i].ownerCash/$discountFactor
    }
    $terminalOwnerCash=[decimal]0;$terminalValue=[decimal]0;$pvTerminal=[decimal]0;$assetsAdded=[decimal]0
    if($outcome.id -ne 'O6'){
        $row10=$schedule.rows[9]
        if($explicitTerminal){
            $revenue11=$row10.revenue*([decimal]1+$outcome.terminalGrowth)
            $operatingIncome11=$revenue11*$outcome.operatingMargin[9]
            $netIncome11=($operatingIncome11-$fixedInterest)*([decimal]1-$taxRate)
            $da11=$revenue11*$outcome.da[9]
            $capex11=$revenue11*$outcome.capex[9]
            $workingCapital11=($revenue11-$row10.revenue)*$outcome.workingCapital[9]
            $other11=$revenue11*$outcome.otherReinvestment[9]
            $terminalOwnerCash=$netIncome11+$da11-$capex11-$workingCapital11-$other11
        }else{
            $terminalOwnerCash=$row10.ownerCash*([decimal]1+$outcome.terminalGrowth)
        }
        $terminalValue=$terminalOwnerCash/($r-$outcome.terminalGrowth)
        $pvTerminal=$terminalValue/$discountFactor
        $assetsAdded=$excessAssets
    }
    $unflooredEquity=$pvExplicit+$pvTerminal+$assetsAdded
    $equity=$unflooredEquity;if($equity -lt 0){$equity=[decimal]0}
    return @{pvExplicit=$pvExplicit;terminalOwnerCash=$terminalOwnerCash;terminalValue=$terminalValue;pvTerminal=$pvTerminal;assetsAdded=$assetsAdded;unflooredEquity=$unflooredEquity;equity=$equity;perShare=($equity/$shares)}
}

# Decimal sanity test and independent TTM baseline reconstruction.
$known=[decimal]17/[decimal]4
$ttmRevenue=[decimal]67589+[decimal]37958-[decimal]30818
$ttmNetIncome=[decimal]8884+[decimal]6142-[decimal]4182
$ttmDa=[decimal]2262+[decimal]1211-[decimal]1094
$ttmCapex=[decimal]4286+[decimal]2162-[decimal]1873
$ttmWorkingCapital=[decimal](-122)+[decimal]1850-[decimal]526
$ttmOther=[decimal]1743+[decimal]546-[decimal]647
$ttmOwnerCash=$ttmNetIncome+$ttmDa-$ttmCapex-$ttmWorkingCapital-$ttmOther
$probabilitySum=[decimal]0
foreach($outcome in $outcomes){$probabilitySum += $outcome.probability}
Write-Output ('CHECK|17/4={0}|r={1}|probability={2}' -f $known,$r,$probabilitySum)
Write-Output ('BASELINE|revenue={0}|netIncome={1}|DA={2}|capex={3}|workingCapital={4}|otherReinvestment={5}|ownerCash={6}' -f $ttmRevenue,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWorkingCapital,$ttmOther,$ttmOwnerCash)

$previousValues=@{O1=[decimal]371.135708358127;O2=[decimal]254.6265604182185;O3=[decimal]182.838436376692;O4=[decimal]126.767909089235;O5=[decimal]152.136773787997;O6=[decimal]0}
$review=@();$weightedPrecise=[decimal]0;$weightedRounded=[decimal]0
foreach($outcome in $outcomes){
    $finalOutcome=ApplyCashMarginLimits $outcome
    $schedule=BuildSchedule $finalOutcome $true $true
    $valuation=PresentValue $finalOutcome $schedule $true
    $rounded=[decimal]('{0:F2}' -f $valuation.perShare)
    $weightedPrecise += $outcome.probability*$valuation.perShare
    $weightedRounded += $outcome.probability*$rounded
    $delta=$valuation.perShare-$previousValues[$outcome.id]
    $review += @{id=$outcome.id;name=$outcome.name;probability=$outcome.probability;outcome=$finalOutcome;schedule=$schedule;valuation=$valuation;rounded=$rounded;delta=$delta}
    Write-Output ('REVIEW|{0}|P1Revenue={1:F6}|P10Revenue={2:F6}|P10OCF={3:F6}|P11OCF={4:F6}|PVExplicit={5:F6}|PVTerminal={6:F6}|Excess={7:F2}|Equity={8:F6}|PerShare={9:F12}|Previous={10:F12}|Delta={11:F12}|BalanceError={12}' -f $outcome.id,$schedule.rows[0].revenue,$schedule.rows[9].revenue,$schedule.rows[9].ownerCash,$valuation.terminalOwnerCash,$valuation.pvExplicit,$valuation.pvTerminal,$valuation.assetsAdded,$valuation.equity,$valuation.perShare,$previousValues[$outcome.id],$delta,$schedule.maxBalanceError)
}
Write-Output ('WEIGHTED|precise={0:F12}|roundedInputs={1:F12}' -f $weightedPrecise,$weightedRounded)

# Reproduce the five applied Refute effects one at a time from the pre-correction schedules.
$weightedStages=@([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
foreach($finalSource in $outcomes){
    $raw=CopyOutcome $finalSource
    if($raw.id -eq 'O3'){
        $raw.growth[0][1]=[decimal]-0.05;$raw.growth[1][1]=[decimal]-0.10;$raw.growth[2][1]=[decimal]-0.20;$raw.growth[3][1]=[decimal]-0.18;$raw.growth[4][1]=[decimal]-0.10
    }
    $s0=BuildSchedule $raw $false $false;$v0=PresentValue $raw $s0 $false
    $s1=BuildSchedule $raw $false $true;$v1=PresentValue $raw $s1 $false
    $s2=BuildSchedule $raw $true $true;$v2=PresentValue $raw $s2 $false
    $v3=PresentValue $raw $s2 $true
    $partitioned=CopyOutcome $raw
    if($partitioned.id -eq 'O3'){
        $partitioned.growth[0][1]=[decimal]-0.06;$partitioned.growth[1][1]=[decimal]-0.12;$partitioned.growth[2][1]=[decimal]-0.22;$partitioned.growth[3][1]=[decimal]-0.20;$partitioned.growth[4][1]=[decimal]-0.12
    }
    $s4=BuildSchedule $partitioned $true $true;$v4=PresentValue $partitioned $s4 $true
    $economic=ApplyCashMarginLimits $partitioned;$s5=BuildSchedule $economic $true $true;$v5=PresentValue $economic $s5 $true
    $values=@($v0.perShare,$v1.perShare,$v2.perShare,$v3.perShare,$v4.perShare,$v5.perShare)
    for($k=0;$k -lt 6;$k++){$weightedStages[$k]+=$raw.probability*$values[$k]}
    Write-Output ('EFFECT|{0}|interest={1:F6}|timing={2:F6}|terminal={3:F6}|partition={4:F6}|economics={5:F6}' -f $raw.id,($values[1]-$values[0]),($values[2]-$values[1]),($values[3]-$values[2]),($values[4]-$values[3]),($values[5]-$values[4]))
}
Write-Output ('EFFECT_WEIGHTED|interest={0:F6}|timing={1:F6}|terminal={2:F6}|partition={3:F6}|economics={4:F6}|start={5:F6}|finish={6:F6}' -f ($weightedStages[1]-$weightedStages[0]),($weightedStages[2]-$weightedStages[1]),($weightedStages[3]-$weightedStages[2]),($weightedStages[4]-$weightedStages[3]),($weightedStages[5]-$weightedStages[4]),$weightedStages[0],$weightedStages[5])

# Partition diagnostics use the recorded observable-path arrays. Precedence is O6, O5, O4, O1, O3, residual O2.
$capacity=@{O1=(DecimalArray '35,45,55,62,65,65,65,65,65,65');O2=(DecimalArray '30,38,45,50,52,52,52,52,52,52');O3=(DecimalArray '28,32,36,40,44,46,48,48,48,48');O4=(DecimalArray '35,50,58,65,65,65,65,65,65,65');O5=(DecimalArray '30,38,44,48,50,50,50,50,50,50');O6=(DecimalArray '25,25,0,0,0,0,0,0,0,0')}
$services=@{O1=(DecimalArray '25,27,29,31,33,35,36.5,38,39,40');O2=(DecimalArray '24.5,25.5,26.5,27.5,28.5,29.5,30.5,31.5,32.5,33.5');O3=(DecimalArray '23,22,23,24.5,26,27.5,29,30,31,32');O4=(DecimalArray '24.5,26,25,23,22,22,22.5,23,23.5,24');O5=(DecimalArray '24,24.5,25,24.5,24,23.5,23.5,23.5,23.5,23.5');O6=(DecimalArray '22,18,0,0,0,0,0,0,0,0')}
$displacement=@{O1=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O2=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O3=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O4=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O5=(DecimalArray '0,0.05,0.12,0.16,0.20,0.23,0.25,0.27,0.29,0.30');O6=(DecimalArray '0,0,0,0,0,0,0,0,0,0')}
$underuse=@{O1=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O2=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O3=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O4=(DecimalArray '0,0,1,1,1,1,1,1,1,1');O5=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O6=(DecimalArray '0,0,0,0,0,0,0,0,0,0')}
$defaultFlag=@{O1=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O2=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O3=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O4=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O5=(DecimalArray '0,0,0,0,0,0,0,0,0,0');O6=(DecimalArray '0,0,1,1,1,1,1,1,1,1')}
$baselineOwnerMargin=$ttmOwnerCash/$ttmRevenue
foreach($item in $review){
    $rows=$item.schedule.rows;$peak=$baselineRevenue;$lowCashSeen=$false;$assigned='O2';$firstPeriod=10
    $previousErosion=$false;$previousUnderuse=$false
    for($i=0;$i -lt 10;$i++){
        $row=$rows[$i];if($row.revenue -gt $peak){$peak=$row.revenue};$draw=($peak-$row.revenue)/$peak
        $erosion=(($i -ge 2) -and (($displacement[$item.id][$i] -ge [decimal]0.15) -or ($row.ownerMargin -le ($baselineOwnerMargin-[decimal]0.02))))
        $erosionPass=$erosion -and $previousErosion
        $underPass=($underuse[$item.id][$i] -eq 1) -and $previousUnderuse
        if($row.ownerMargin -le [decimal]0.05){$lowCashSeen=$true}
        $overbuildPass=($capacity[$item.id][$i] -ge 55) -and ($underPass -or ($row.segments[0] -lt 10275)) -and $lowCashSeen
        $average=$row.ownerMargin;if($i -lt 9){$average=($row.ownerMargin+$rows[$i+1].ownerMargin)/[decimal]2}
        $platformPass=($i -ge 3) -and ($capacity[$item.id][$i] -ge 55) -and ($row.segments[0] -ge 23268) -and ($services[$item.id][$i] -ge 30) -and ($average -ge [decimal]0.09)
        if($i -eq 3){$platformPass=$platformPass -and ($services[$item.id][4] -ge 30)}
        $cyclePass=($draw -ge [decimal]0.15) -or ($row.ownerMargin -le [decimal]0.03)
        $candidate='O2'
        if($cyclePass){$candidate='O3'}
        if($platformPass){$candidate='O1'}
        if($overbuildPass){$candidate='O4'}
        if($erosionPass){$candidate='O5'}
        if($defaultFlag[$item.id][$i] -eq 1){$candidate='O6'}
        if($candidate -eq $item.id -and $assigned -eq 'O2'){$assigned=$candidate;$firstPeriod=$i+1}
        $previousErosion=$erosion;$previousUnderuse=($underuse[$item.id][$i] -eq 1)
    }
    if($item.id -eq 'O2'){$assigned='O2';$firstPeriod=1}
    Write-Output ('PARTITION|{0}|assigned={1}|firstPeriod={2}' -f $item.id,$assigned,$firstPeriod)
}
