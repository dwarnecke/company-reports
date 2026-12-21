param([ValidateSet('AsModeled','ReturnGate','Final','Both')][string]$Case='Both',[switch]$Schedules,[switch]$ConsensusInputs)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
# Load input assignments only. No previous valuation functions or computed schedules are called.
$source=[IO.File]::ReadAllText((Join-Path $PSScriptRoot '02-model-dcf.ps1'))
$startAt=$source.IndexOf('# Currency USD')
$endAt=$source.IndexOf('function Sum-Range')
if($startAt -lt 0 -or $endAt -le $startAt){throw 'Cannot locate the forecast input block'}
. ([scriptblock]::Create($source.Substring($startAt,$endAt-$startAt)))
# September filing, USD billions. Reconstruct financing, assets and earnings bases from line items.
$issuedShares=[decimal]0.532047720
$awardUnits=[decimal]0.009352+[decimal]0.002306
$ownerShares=$issuedShares+$awardUnits
$advanceLines=[decimal]0.641
$debtAtQ=[decimal]1.254+[decimal]25.809-$advanceLines
$cashAtQ=[decimal]0.545
$outsideAssets=[decimal]0.109
$minorityCapital=[decimal]0.024
$commonCapital=[decimal]21.060
$capitalShare=$debtAtQ/($debtAtQ+$commonCapital+$minorityCapital-$outsideAssets)
$grossAdvance=[decimal]1.004+[decimal]0.350
$tradeGross=[decimal]3.826+[decimal]3.030-$grossAdvance
$tradePay=[decimal]4.435+[decimal]0.751+[decimal]0.263
$initialContracts=[decimal]1.056
$otherOperatingAssets=[decimal]30.953+[decimal]2.885+[decimal]1.122-$outsideAssets
$otherOperatingLiabilities=[decimal]1.434+[decimal]1.218
$earnedAssetsAtQ=[decimal]3.367+[decimal]4.274+[decimal]5.190
$forecastDiscount=[decimal]0.0490+[decimal]0.0462
$terminalGrow=[decimal]0.0275
$forecastTax=[decimal]0.235
$efficiencyRetention=[decimal]0.015
$beforeDateRepayment=[decimal]0.200
$weights=[decimal[]]@(0.27,0.03,0.03,0.33,0.27,0.07)
$financialShock=[decimal[]]@(0.045,0.035,0.012)
# Each fiscal revenue line is a product of quantities and prices referenced by row number.
$components=@(@(0,1,2),@(0,3),@(0,4),@(5,6),@(7,8),@(9,10),@(11,12),@(13,14),@(15,16),@(17))
$basePrinted=[ordered]@{A=95.41;B=143.27;C=60.68;D=58.35;E=49.14;F=0}
function Sum($x){
    [decimal]$s=0
    foreach($n in $x){$s+=[decimal]$n}
    $s
}
function Interpolate($a,$b,[decimal]$k){(1-$k)*[decimal]$a+$k*[decimal]$b}
function Interpolate-Items($a,$b,[decimal]$k){
    for($i=0;$i -lt $a.Count;$i++){Interpolate $a[$i] $b[$i] $k}
}
function Rounded([decimal]$n){[decimal]::Round($n,2,[MidpointRounding]::AwayFromZero)}
function Check([decimal]$v,[decimal]$target,[string]$label){
    if([Math]::Abs($v-$target) -gt [decimal]0.000000001){throw "$label mismatch ($v vs $target)"}
}
Check ([decimal]121/([decimal]1.1*[decimal]1.1)) 100 'Discount test'
Check (Sum @(2,3,5)) 10 'Sum test'
Check (Sum @($profiles.Values | ForEach-Object {$_.P})) 1 'Probability'
Check (Sum $fy26[0..5]) ([decimal]7.502+(Sum $q4[0..5])) 'FY26 Merchant from nine months'
Check (Sum $fy26[6..8]) ([decimal]6.988+(Sum $q4[6..8])) 'FY26 Financial from nine months'
Check $fy26[9] ([decimal]1.025+[decimal]$q4[9]) 'FY26 Corporate from nine months'

function Independently-Value([string]$Id,[string]$Version,[decimal]$Yield,[string]$Sensitivity){
    $profile=$profiles[$Id]
    if($Id -eq 'F'){
        return @{Value=[decimal]0; Raw=([decimal]14+[decimal]0.65-[decimal]27.063-[decimal]1.10)/$ownerShares}
    }
    $fiscal=[decimal[]]$fy26.Clone()
    $priorMerch=[decimal]0
    $debt=$debtAtQ-$beforeDateRepayment
    $common=$commonCapital-$outsideAssets+$beforeDateRepayment
    $wcBalance=$cashAtQ+$tradeGross-$tradePay+$initialContracts
    $advBalance=$grossAdvance-$advanceLines
    $productive=$earnedAssetsAtQ
    Check ($wcBalance+$advBalance+$productive+$otherOperatingAssets-$otherOperatingLiabilities) ($debt+$common+$minorityCapital) 'Opening book balance'
    [decimal]$accumulatedValue=0
    [decimal]$presentFactor=1
    [decimal]$cycleGap=0
    $rows=[System.Collections.Generic.List[object]]::new()
    for($n=1;$n -le 10;$n++){
        $before=$fiscal.Clone()
        $driver=switch($n){
            1 { $profile.Drivers[0]; break }
            {$_ -le 4} { $profile.Drivers[1]; break }
            {$_ -le 7} { $profile.Drivers[2]; break }
            default { Interpolate-Items $profile.Drivers[2] $profile.Drivers[3] (([decimal]$n-7)/3) }
        }
        for($i=0;$i -lt $components.Count;$i++){
            foreach($j in $components[$i]){$fiscal[$i]*=1+[decimal]$driver[$j]/100}
        }
        $end=[datetime]::new(2026+$n,12,16)
        $daysCurrent=365+[int][datetime]::IsLeapYear($end.Year)
        $daysPrior=365+[int][datetime]::IsLeapYear($end.Year-1)
        $oldWeight=[decimal]15/$daysPrior
        if($n -eq 1){$before=$q4;$oldWeight=[decimal]15/92}
        $newWeight=1-[decimal]15/$daysCurrent
        $line=[decimal[]]@(for($i=0;$i -lt $fiscal.Count;$i++){[decimal]$before[$i]*$oldWeight+$fiscal[$i]*$newWeight})
        $shock=if($n -eq 4){[decimal]1}elseif($n -eq 5){[decimal]0.5}else{[decimal]0}
        if($n -eq 4){$cycleGap=(Sum $line[0..5])-$priorMerch*[decimal]0.907}
        if($shock -gt 0){
            for($i=0;$i -lt 6;$i++){$line[$i]-=$shock*$cycleGap*$weights[$i]}
            for($i=6;$i -lt 9;$i++){$line[$i]*=1-$shock*$financialShock[$i-6]}
        }
        $m=Sum $line[0..5]
        $f=Sum $line[6..8]
        $c=$line[9]
        Check (Sum $line) ($m+$f+$c) "$Id/$n segments"
        if($n -eq 4){Check ($m/$priorMerch) ([decimal]0.907) "$Id cycle"}
        $priorMerch=$m
        $segments=$m+$f
        $sales=$segments+$c
        $phase=$n
        if($Sensitivity -eq 'Hold' -and $n -gt 7){$phase=7}
        if($phase -le 7){
            $fade=([decimal]$phase-1)/6
            $mCosts=@(Interpolate-Items $m27 $profile.M7 $fade)
            $fCosts=@(Interpolate-Items $f27 $profile.F7 $fade)
            $capital=@(Interpolate-Items $profile.Cap27 $profile.Cap7 $fade)
            $purchasing=Interpolate $profile.Other[0] $profile.Other[1] $fade
        }else{
            $fade=([decimal]$phase-7)/3
            $mCosts=@(Interpolate-Items $profile.M7 $profile.M10 $fade)
            $fCosts=@(Interpolate-Items $profile.F7 $profile.F10 $fade)
            $capital=@(Interpolate-Items $profile.Cap7 $profile.Cap10 $fade)
            $purchasing=Interpolate $profile.Other[1] $profile.Other[2] $fade
        }
        $realized=([decimal][Math]::Min($phase,6)-1)/5
        $mCosts[3]-=100*$efficiencyRetention*$realized*[decimal]0.85
        $fCosts[3]-=100*$efficiencyRetention*$realized*[decimal]1.15
        if($n -eq 1){
            $mCosts=@(Interpolate-Items $mCosts $mQ4 ((Sum $q4[0..5])*$oldWeight/$m))
            $fCosts=@(Interpolate-Items $fCosts $fQ4 ((Sum $q4[6..8])*$oldWeight/$f))
        }
        $costShock=if($n -eq 4){[decimal]1}elseif($n -eq 5){[decimal]0.45}else{[decimal]0}
        $costShock*=[decimal]$profile.CycleCost
        $mCosts[0]+= $costShock*[decimal]0.8
        $mCosts[2]+= $costShock
        $fCosts[0]+= $costShock*[decimal]0.35
        $fCosts[3]+= $costShock*[decimal]0.35
        $localInterest=$m*[decimal]0.0095*(Interpolate 1 $profile.AdvanceTail (([decimal]$n-1)/9))
        $mEbit=$m*(1-(Sum $mCosts)/100)-$localInterest
        $fEbit=$f*(1-(Sum $fCosts)/100)
        $corporateDa=$segments*[decimal]0.024+[decimal]$acquiredDA[$n-1]
        $postageContribution=if($Version -eq 'Final'){[decimal]0}else{[decimal]0.012}
        $corpEbit=$c*$postageContribution-$segments*[decimal]0.020-$corporateDa-[decimal]$tempCosts[$n-1]
        $historicSegmentSum=$mEbit+$fEbit+$corpEbit
        $ebit=$historicSegmentSum
        $da=$m*[decimal]$mCosts[4]/100+$f*[decimal]$fCosts[4]/100+$corporateDa
        $cap=($m*[decimal]$capital[0]+$f*[decimal]$capital[1])/100+[decimal]$capital[2]
        $tradeRatio=[decimal]0.031*(Interpolate 1 $profile.WCTail (([decimal]$phase-1)/9))
        $cash=$sales*[decimal]0.026
        $receivables=$segments*([decimal]0.241+$tradeRatio)
        $tradeBills=$segments*[decimal]0.241
        $contract=$segments*[decimal]0.054
        $advances=$m*[decimal]0.067*(Interpolate 1 $profile.AdvanceTail (([decimal]$phase-1)/9))
        $nextWc=$cash+$receivables-$tradeBills+$contract
        $wcUse=$nextWc-$wcBalance
        $purchased=$segments*$purchasing
        $other=$purchased+$advances-$advBalance
        if($Sensitivity -eq 'Hold' -and $n -gt 7){
            $held=$rows[6]
            $ebit=$held.EBIT/$held.Revenue*$sales
            $da=$held.DA/$held.Revenue*$sales
            $cap=$held.Capex/$held.Revenue*$sales
            # Reclassify the consolidated sensitivity override as a Corporate residual.
            $corpEbit=$ebit-$mEbit-$fEbit
            Check ($ebit/$sales) ($held.EBIT/$held.Revenue) "$Id frozen margin"
            Check ($da/$sales) ($held.DA/$held.Revenue) "$Id frozen DA"
            Check ($cap/$sales) ($held.Capex/$held.Revenue) "$Id frozen capex"
        }
        Check ($mEbit+$fEbit+$corpEbit) $ebit "$Id/$n segment earnings"
        $netInvest=$cap+$wcUse+$other-$da
        $rate=if($n -le 6){Interpolate $profile.Refi[0] $profile.Refi[1] (([decimal]$n-1)/5)}else{Interpolate $profile.Refi[1] $profile.Refi[2] (([decimal]$n-6)/4)}
        $interest=$debt*$rate
        $tax=[Math]::Max([decimal]0,($ebit-$interest)*$forecastTax-[decimal]$taxBenefits[$n-1])
        $affiliateGrowth=1+[decimal]0.025*($n-1)
        $affiliateNet=([decimal]$profile.Affiliate-[decimal]$profile.Nci)*$affiliateGrowth
        $ni=$ebit-$interest-$tax+$affiliateNet
        $borrowing=$netInvest*$capitalShare
        if($Sensitivity -eq 'NoNew' -and $borrowing -gt 0){$borrowing=[decimal]0}
        $owner=$ni+$da-$cap-$wcUse-$other+$borrowing
        Check $owner ($ni-$netInvest+$borrowing) "$Id/$n owner cash"
        $presentFactor*=1+$Yield
        $discounted=$owner/$presentFactor
        $accumulatedValue+=$discounted
        $debt+=$borrowing
        $common+=$ni-$owner
        $productive+=$cap+$purchased-$da
        $balance=$cash+$receivables+$contract+$advances+$productive+$otherOperatingAssets
        $operatingLiab=$tradeBills+$otherOperatingLiabilities
        Check $balance ($operatingLiab+$debt+$common+$minorityCapital) "$Id/$n balance"
        $rows.Add(@{P=$n; Revenue=$sales; Postage=$c; EBIT=$ebit; NI=$ni; Interest=$interest; Tax=$tax; WC=$wcUse; Capex=$cap; DA=$da; Other=$other; Borrow=$borrowing; Owner=$owner; PV=$discounted; Debt=$debt; Common=$common; Assets=$balance; OpLiab=$operatingLiab; Rate=$rate; Affiliate=$affiliateNet; FrozenOverride=$ebit-$historicSegmentSum})
        $wcBalance=$nextWc
        $advBalance=$advances
    }
    $endRow=$rows[9]
    $terminalReturn=$Yield
    if($Version -eq 'AsModeled' -and $profile.ReturnPremium){$terminalReturn=[decimal]0.120}
    $nopat=$endRow.EBIT*(1+$terminalGrow)*(1-$forecastTax)
    $terminalIncome=$nopat-$endRow.Debt*$endRow.Rate*(1-$forecastTax)+$endRow.Affiliate*(1+$terminalGrow)
    $terminalInvestment=$terminalGrow*$nopat/$terminalReturn
    Check ($terminalInvestment/$nopat) ($terminalGrow/$terminalReturn) 'Terminal reinvestment share'
    $financing=if($Sensitivity -eq 'NoNew'){[decimal]0}else{$capitalShare}
    $terminalOwner=$terminalIncome-$terminalInvestment*(1-$financing)
    $terminalPV=$terminalOwner/($Yield-$terminalGrow)/$presentFactor
    $value=($accumulatedValue+$terminalPV+$outsideAssets)/$ownerShares
    @{Raw=$value; Value=[Math]::Max([decimal]0,$value); Rows=$rows; R=$terminalReturn; NOPAT=$nopat; Reinvest=$terminalInvestment; TerminalOwner=$terminalOwner; TerminalPV=$terminalPV; OperatingPV=$accumulatedValue}
}

$stages=if($Case -eq 'Both'){@('AsModeled','ReturnGate','Final')}else{@($Case)}
if($Case -in @('Both','AsModeled')){
    foreach($key in $profiles.Keys){Check (Rounded (Independently-Value $key 'AsModeled' $forecastDiscount 'Base').Value) $basePrinted[$key] "$key original printed value"}
}
"Rate=$forecastDiscount; L=$capitalShare; shares=$ownerShares; excess=$outsideAssets"
$referenceCutoff=@{A=@(26.5,33);B=@(31,46);C=@(22,24);D=@(23,27);E=@(23,25)}
foreach($stage in $stages){
    [decimal]$weighted=0
    $s1=[decimal[]]@(0,0); $s2=[decimal[]]@(0,0)
    $comparison=[ordered]@{Shares=$ownerShares; WeightedSales=[decimal[]]@(0,0); WeightedPostage=[decimal[]]@(0,0); WeightedIncome=[decimal[]]@(0,0); A=@()}
    foreach($key in $profiles.Keys){
        $v=Independently-Value $key $stage $forecastDiscount 'Base'
        $weighted+=(Rounded $v.Value)*$profiles[$key].P
        if($key -eq 'F'){ "$stage F | unfloored $(Rounded $v.Raw) | common 0"; continue }
        $lo=Independently-Value $key $stage ($forecastDiscount-[decimal]0.01) 'Base'
        $hi=Independently-Value $key $stage ($forecastDiscount+[decimal]0.01) 'Base'
        $none=Independently-Value $key $stage $forecastDiscount 'NoNew'
        $hold=Independently-Value $key $stage $forecastDiscount 'Hold'
        $s1[0]+=$v.Rows[0].Revenue*$profiles[$key].P; $s1[1]+=$v.Rows[0].NI*$profiles[$key].P
        $s2[0]+=$v.Rows[1].Revenue*$profiles[$key].P; $s2[1]+=$v.Rows[1].NI*$profiles[$key].P
        if($ConsensusInputs -and $stage -eq 'Final'){
            for($i=0;$i -lt 2;$i++){
                $comparison.WeightedSales[$i]+=$v.Rows[$i].Revenue*$profiles[$key].P
                $comparison.WeightedPostage[$i]+=$v.Rows[$i].Postage*$profiles[$key].P
                $comparison.WeightedIncome[$i]+=$v.Rows[$i].NI*$profiles[$key].P
            }
            if($key -eq 'A'){$comparison.A=@($v.Rows[0],$v.Rows[1])}
        }
        $largest=[Math]::Max([Math]::Abs($v.Rows[4].Revenue/[decimal]$referenceCutoff[$key][0]-1),[Math]::Abs($v.Rows[9].Revenue/[decimal]$referenceCutoff[$key][1]-1))
        if($largest -gt 0.25){throw 'Revenue exceeds size tolerance'}
        "$stage $key | $(Rounded $v.Value) | $(Rounded $lo.Value) | $(Rounded $hi.Value) | $(Rounded $none.Value) | $(Rounded $hold.Value) | P1 $(Rounded $v.Rows[0].Revenue)/$(Rounded $v.Rows[0].NI) | P2 $(Rounded $v.Rows[1].Revenue)/$(Rounded $v.Rows[1].NI) | Size $($v.Rows[4].Revenue.ToString('0.00'))/$($v.Rows[9].Revenue.ToString('0.00'))"
        "Terminal $stage $key | R=$($v.R) | NOPAT $(Rounded $v.NOPAT) | investment $(Rounded $v.Reinvest) | owner $(Rounded $v.TerminalOwner) | forecast PV $(Rounded $v.OperatingPV) | terminal PV $(Rounded $v.TerminalPV) | frozen residual P10 $(Rounded $hold.Rows[9].FrozenOverride)"
        if($Schedules -and $stage -eq 'Final'){
            foreach($row in $v.Rows){"P$($row.P) $key | " + ((@($row.Revenue,$row.EBIT,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.Borrow,$row.Owner,$row.PV,$row.Assets,$row.OpLiab,$row.Debt,$row.Common,$row.Tax) | ForEach-Object {$_.ToString('0.00')}) -join ' | ')}
        }
    }
    "Weighted ${stage}: $(Rounded $weighted)"
    "Weighted P1 | $($s1[0].ToString('0.0000')) | $($s1[1].ToString('0.0000')) | $(Rounded ($s1[1]/$ownerShares))"
    "Weighted P2 | $($s2[0].ToString('0.0000')) | $($s2[1].ToString('0.0000')) | $(Rounded ($s2[1]/$ownerShares))"
    if($ConsensusInputs -and $stage -eq 'Final'){$comparison}
}

