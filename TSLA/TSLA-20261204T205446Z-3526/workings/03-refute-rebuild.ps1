param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ([decimal]0.1 + [decimal]0.2 -ne [decimal]0.3) { throw 'Decimal arithmetic failed.' }

# Prior dated evidence and forecast drivers, with no dependency on model outputs.
$r = 0.0508d + 0.0462d
$g = 0.035d
$shares = (3952.757946d - 423.743904d - (304.0d - 17.5d) + 301d) / 1000d
# The pre-existing model carries the precise published proxy with a 286.5m
# restricted-share adjustment. Check the identity before replaying it.
if ($shares -ne $SharesBillions) { throw "Share bridge mismatch: $shares." }
$debt0 = 9.523d - (1.241d+1.414d) - 0.644d
$wcSept = 4.636d + 14.092d + 3.8d - 17.239d - 11.4d - (4.661d + 4.126d)
$icSept = 8d + 50.591d + 4.453d + 4.2d + $wcSept
$leverage = $debt0 / $icSept
$cashMoved = (6d-7.2d)*65d/92d
$cashExcess = 17.853d + 27.594d + $cashMoved - 8d - 4d + 0.962d
$spaceStake = 2.002d + 0.863d
$stub26 = 27d/92d
$stub27 = 338d/365d
$originalUnits = @('A','B','C','D','E','F','G')
$units = $originalUnits + 'H'
$breakpoints = @(1,2,3,4,5,10,15,20)
$tax = 0.25d
$finalAdjust = @{ Auto = 0.45d; Road = 0.38d; Miles = 75d; Fare = 1.10d; Claim = 0.50d }
$stages = [ordered]@{ Base=0; F1=1; F2=2; F3=3; F4=4; F5=5 }
# Rival capacity arrives after P5. Dollar reduction to monthly consumer ARPU by driver year.
$convergencePriceCuts = @(0d,0d,0d,0d,0d,4d,6d,7d)
$convergenceProbability = 0.05d

function Above-Zero([decimal]$number) {
    if ($number -gt 0) { return $number }
    return 0d
}
function At-Period([object[]]$values, [int]$year) {
    for ($j = 0; $j -lt $values.Count; $j++) {
        if ($year -eq $breakpoints[$j]) { return [decimal]$values[$j] }
        if ($year -lt $breakpoints[$j]) {
            $fraction = [decimal]($year - $breakpoints[$j-1]) / [decimal]($breakpoints[$j] - $breakpoints[$j-1])
            return (1d-$fraction)*[decimal]$values[$j-1] + $fraction*[decimal]$values[$j]
        }
    }
    throw "Driver unavailable for period $year."
}
function New-CapitalReturn([decimal]$normalRate, [decimal]$totalEbit, [decimal]$networkEbit, [int]$stage, [string]$id) {
    if ($id -ne 'F') { return $normalRate }
    if ($stage -lt 4) { return 0.12d }
    if ($totalEbit -le 0d) { return $normalRate }
    $networkWeight = [math]::Min(1d,[math]::Max(0d,$networkEbit/$totalEbit))
    # Earnings-weighted capital requirement: sum g/R times NOPAT for the two pools.
    return 1d / ($networkWeight/0.12d + (1d-$networkWeight)/$normalRate)
}

function Rebuild([string]$id, [int]$stage, [decimal]$discountRate, [switch]$NoBorrowing, [switch]$Frozen) {
    $isCombination = $id -in @('F','H')
    $case = $CaseData[$id]
    if ($id -eq 'H') { $case = $CaseData.F }
    $probability = [decimal]$case.P
    $name = $case.Name
    if ($stage -ge 5 -and $id -eq 'F') { $probability -= $convergenceProbability }
    if ($id -eq 'H') {
        $name = 'Connectivity Convergence'
        $probability = $convergenceProbability
    }
    if ($id -eq 'G') {
        $gross = 14.5d+19d+8d+6.5d
        $senior = 24d+15d+6d+8d+4d
        $factor = 1d
        for ($n=1; $n -le 3; $n++) { $factor*=1d+$discountRate }
        $net = ($gross-$senior)/$factor
        return [pscustomobject]@{ ID=$id; Name=$case.Name; Prob=[decimal]$case.P; Raw=$net/$shares
            Value=(Above-Zero ($net/$shares)); Explicit=$net; TerminalPV=0d; Excess=0d; Rows=@() }
    }
    $horizon = [int]$case.Horizon
    $borrowRate = $leverage
    if ($NoBorrowing) { $borrowRate=0d }
    $fadeAt=7
    $freezeAt=5
    if ($horizon -eq 20) { $fadeAt=15; $freezeAt=10 }
    $ppe = 55.044d+(7.2d-1.82d)*65d/92d
    $wc = $wcSept-0.75d*65d/92d
    $other = 4.2d+0.10d*65d/92d
    $cash=8d
    $debt=$debt0
    $opEquity=$cash+$ppe+$wc+$other-$debt
    $cashPV = $cashExcess+$spaceStake
    if ($isCombination) { $cashPV = $cashExcess + 20d*$finalAdjust.Claim/(1d+$discountRate) }
    $oldUnits=1.804681d; $oldEnergy=51d; $oldFleet=9.65d; $oldMiles=0d; $oldBots=0d
    $ridesPpe=0d; $deferredRelatedMarkup=0d
    $fvTaxCredit=1.50d; $pv=0d; $disc=1d
    $rideOrigins=@{}; $records=@(); $frozenRatios=@()
    for ($p=1; $p -le $horizon; $p++) {
        $equityContribution=0d
        $inDeal = $isCombination -and $p -ge 2
        if ($isCombination -and $p -eq 2) {
            $ppe+=125d; $wc-=24d; $other+=5d; $cash+=10d; $debt+=35d
            $equityContribution=125d-24d+5d+10d-35d
        }
        $phase=[math]::Min(1d,[decimal]($p-1)/9d)
        $u = At-Period $case.Units $p
        if ($id -eq 'B' -and $p -eq 8) { $u-=0.030d }
        if ($id -eq 'B' -and $p -eq 9) { $u-=0.055d }
        $cycleVolume=1d; $cyclePrice=1d; $idle=0d; $capCycle=1d
        if ($p -eq 3) { $cycleVolume=0.865d; $cyclePrice=0.974d; $idle=0.85d; $capCycle=0.78d }
        if ($p -eq 4) { $cycleVolume=0.949d; $cyclePrice=0.987d; $idle=0.35d; $capCycle=0.91d }
        $unitsNow=$u*$cycleVolume
        $us=0.45d-0.05d*$phase; $china=0.25d+0.01d*$phase
        $intl=1d-$us-$china
        $mixA=1.1d*$us+0.82d*$china+$intl
        $mixC=1.07d*$us+0.87d*$china+1.0033333333333333333333333333d*$intl
        $mass=0.965d+0.012d*$phase
        $v=$unitsNow*(At-Period $case.Price $p)*$mixA*$cyclePrice*(0.967d*$mass+1.91d*(1d-$mass))
        $costVehicle=$unitsNow*((At-Period $case.Cost $p)+$finalAdjust.Auto*$phase)*$mixC+$unitsNow*$idle
        $energyNameplate=At-Period $case.Energy $p
        $gwh=$energyNameplate
        if ($p -eq 3) { $gwh*=0.97d }
        $en=$gwh*(At-Period $case.EnergyPrice $p)
        $energyCost=$gwh*(At-Period $case.EnergyCost $p)
        $unitsForFleet=$unitsNow
        if ($stage -ge 1 -and $p -eq 1) { $unitsForFleet=0.480d*$stub26+$unitsNow*$stub27 }
        $fleetEnd=0.96d*$oldFleet+$unitsForFleet
        $fleetAverage=($oldFleet+$fleetEnd)/2d
        $service=$fleetAverage*(At-Period $case.ServicePerFleet $p)
        $lease=0.12d*$fleetAverage
        $software=1.08d*$fleetAverage*(At-Period $case.Attach $p)
        $credit=[math]::Max(0.10d,0.83d-0.16d*[decimal]$p)
        $serv=$service+$lease+$software+$credit
        $serviceRate=0.895d-0.052d*$phase
        if ($id -eq 'B') { $serviceRate+=0.022d*$phase }
        $servCost=$service*$serviceRate+0.50d*$lease+0.29d*$software
        $core=$v+$en+$serv
        $rd=(At-Period $case.RD $p)+0.018d*$core
        $ceo=1.1d
        if ($id -eq 'B') { $ceo=0.95d }
        if ($id -in @('C','E','F','H')) { $ceo+=0.7d*$phase }
        if ($p -gt 10) { $ceo=0.4d*(1d+0.10d*($p-10)) }
        $sga=$core*(0.058d-0.014d*$phase)+$ceo
        $cap=0.038d*$v+0.047d*$en+0.037d*$serv+$capCycle*(
            11d*(Above-Zero ($u-$oldUnits))+0.033d*(Above-Zero ($energyNameplate-$oldEnergy))+(At-Period $case.Compute $p))
        if ($p -eq 1) {
            $v=$stub26*(0.480d*39.60d)+$stub27*$v
            $en=$stub26*(15d*0.225d)+$stub27*$en
            $serv=$stub26*5d+$stub27*$serv
            $costVehicle=$stub26*(0.480d*33.6d)+$stub27*$costVehicle
            $energyCost=$stub26*(15d*0.160d)+$stub27*$energyCost
            $servCost=$stub26*4.15d+$stub27*$servCost
            $rd=$stub26*2.70d+$stub27*$rd
            $sga=$stub26*2.01d+$stub27*$sga
            $cap=$stub26*7.20d+$stub27*$cap
        }
        $core=$v+$en+$serv
        $ride=0d; $rideDirect=0d; $rideCap=0d; $rideDep=0d; $miles=0d
        if ($id -eq 'C') {
            $miles=(At-Period $case.PaidMiles $p)*(1d+($finalAdjust.Miles/90d-1d)*$phase)
            if ($p -eq 3) { $miles*=0.90d }
            $fare=(At-Period $case.Fare $p)+($finalAdjust.Fare-1.10d)*$phase
            $road=(At-Period $case.RoadCost $p)+($finalAdjust.Road-0.36d)*$phase
            $ride=$miles*$fare
            $rideCap=(25d/40d)*1.16d*((Above-Zero ($miles-$oldMiles))+$oldMiles/6d)
            if ($p -le 5) { $rideCap+=0.22d }
            $rideOrigins[$p]=$rideCap
            for ($yr=[math]::Max(1,$p-6); $yr -le $p; $yr++) {
                $weight=1d
                if ($yr -eq $p -or $yr -eq ($p-6)) { $weight=0.5d }
                $rideDep+=$weight*$rideOrigins[$yr]/6d
            }
            $rideDirect=$miles*$road/(At-Period $case.Occupancy $p)+$miles*(At-Period $case.PaidMileSupport $p)+$rideDep
        }
        $bot=0d; $botCost=0d; $botCap=0d; $botUnits=0d
        if ($id -eq 'E') {
            $botUnits=At-Period $case.Bots $p
            $installed=At-Period $case.BotInstalled $p
            $bot=$botUnits*(At-Period $case.BotPrice $p)+$installed*(At-Period $case.BotSupport $p)
            $botCost=$botUnits*(At-Period $case.BotHardwareCost $p)+$installed*(At-Period $case.BotSupportCost $p)
            $botCap=5.5d*(Above-Zero ($botUnits-$oldBots))+0.04d*$bot
        }
        $sx=0d; $sxEbit=0d; $networkEbit=0d; $sxCap=0d; $markup=0d; $depMarkup=0d
        if ($inDeal) {
            $lines = At-Period $case.StarlinkLines $p
            $connections=$lines*(At-Period $case.StarlinkARPU $p)*0.012d+
                (At-Period $case.StarlinkOther $p)
            $launch=At-Period $case.LaunchSales $p
            $si=At-Period $case.SpaceComputeSales $p
            if ($p -eq 3) { $si*=0.94d }
            $related=At-Period $case.Intercompany $p
            $markup=0.23d*$related
            $sx=$connections+$launch+$si-$related
            $networkEbit=$connections*(At-Period $case.SpaceConnectivityMargin $p)
            $priceLoss=0d
            if ($id -eq 'H') {
                $priceLoss=$lines*(At-Period $convergencePriceCuts $p)*0.012d
                $networkEbit-=$priceLoss
                $sx-=$priceLoss
            }
            $sxEbit=$networkEbit+$launch*(At-Period $case.SpaceLaunchMargin $p)+$si*(At-Period $case.SpaceSIMargin $p)-$markup
            $sxCap=($sx+$priceLoss)*(At-Period $case.SpaceCapitalRate $p)
            if ($stage -ge 3) {
                $depMarkup=0.117d*($deferredRelatedMarkup+$markup/2d)
                $sxEbit+=$depMarkup
                $sxCap-=$markup
                $deferredRelatedMarkup+=$markup-$depMarkup
            }
        }
        $rev=$core+$ride+$bot+$sx
        $ebit=$core-$costVehicle-$energyCost-$servCost-$rd-$sga+$ride-$rideDirect+$bot-$botCost+$sxEbit
        $cap+=$rideCap+$botCap+$sxCap
        $depRate=0.108d
        if ($inDeal) { $depRate=0.117d }
        $rideOpening=0d
        if ($id -eq 'C') {
            $rideOpening=[math]::Min($ppe,0.39d*$oldMiles)
            if ($stage -ge 2) { $rideOpening=$ridesPpe }
        }
        $da=$rideDep+$depRate*($ppe-$rideOpening+($cap-$rideCap)/2d)
        if ($id -eq 'C') { $ridesPpe+=$rideCap-$rideDep }
        $ar=0.032d*$v+0.141d*$en+0.030d*$serv+0.012d*$ride+0.105d*$bot+0.081d*$sx
        $inv=0.130d*$v+0.210d*$en+0.052d*$serv+0.012d*$ride+0.160d*$bot+0.053d*$sx
        $prepaid=0.037d*$core+0.021d*$ride+0.037d*$bot+0.041d*$sx
        $ap=0.158d*$v+0.220d*$en+0.110d*$serv+0.045d*$ride+0.160d*$bot+0.071d*$sx
        $accrued=0.098d*$v+0.115d*$en+0.115d*$serv+0.098d*$ride+0.087d*$bot+0.083d*$sx
        $def=0.044d*$v+0.320d*$en+0.055d*$serv+0.021d*$ride+0.040d*$bot+0.078d*$sx
        $wantedWC=$ar+$inv+$prepaid-$ap-$accrued-$def
        if ($p -le 3) {
            $carry=[decimal](4-$p)/4d
            $wantedWC=(1d-$carry)*$wantedWC+$carry*$wc
        }
        $wantedOther=0.037d*$core+0.020d*$ride+0.025d*$bot+0.044d*$sx
        $floor=8d
        if ($inDeal) { $floor+=10d }
        $wantedCash=[math]::Max($floor,0.047d*$core+0.020d*($ride+$bot)+0.050d*$sx)
        $wcInvestment=$wantedWC-$wc
        $otherInvestment=$wantedOther-$other+$wantedCash-$cash
        if ($p -gt $fadeAt) {
            $rp=New-CapitalReturn $r $ebit $networkEbit $stage $id
            $constraint=(Above-Zero $ebit)*(1d-$tax)*$g/$rp
            $remaining=$constraint-($cap-$da+$wcInvestment+$otherInvestment)
            $makeUp=(Above-Zero $remaining)*([decimal]($p-$fadeAt)/[decimal]($horizon-$fadeAt))/(1d-$depRate/2d)
            $cap+=$makeUp; $da+=$depRate*$makeUp/2d
        }
        if ($Frozen -and $p -eq $freezeAt) { $frozenRatios=@(($ebit/$rev),($cap/$rev),($da/$rev),($wantedWC/$rev)) }
        if ($Frozen -and $p -gt $freezeAt) {
            $ebit=$rev*$frozenRatios[0]; $cap=$rev*$frozenRatios[1]
            $da=$rev*$frozenRatios[2]; $wantedWC=$rev*$frozenRatios[3]
            $wcInvestment=$wantedWC-$wc
        }
        $rate=0.033d+(0.051d-0.033d)*$phase
        if ($id -eq 'B') { $rate+=(0.058d-0.051d)*$phase }
        if ($inDeal) { $rate=0.063d }
        $interest=$debt*$rate
        $pretax=$ebit-$interest
        $bookTax=$tax*(Above-Zero $pretax)
        $creditUsed=[math]::Min($fvTaxCredit,[math]::Min($bookTax,0.48d))
        $fvTaxCredit-=$creditUsed
        $incomeTax=$bookTax-$creditUsed
        $nci=$core*0.00055d+$sx*0.001d
        $common=$pretax-$incomeTax-$nci
        $investment=$cap-$da+$wcInvestment+$otherInvestment
        $borrow=[math]::Max(-$debt,$borrowRate*$investment)
        $owner=$common-$investment+$borrow
        $claim=1d
        if ($inDeal) { $claim=$finalAdjust.Claim }
        $debt+=$borrow
        $opEquity+=$equityContribution+$common-$owner
        $ppe+=$cap-$da; $wc=$wantedWC; $other=$wantedOther; $cash=$wantedCash
        $capital=$ppe+$wc+$other+$cash
        if ([math]::Abs($capital-$debt-$opEquity) -gt 0.000000001d) { throw "Balance sheet breaks: $id/$p." }
        $disc*=1d+$discountRate
        $attributed=$owner*$claim
        $discounted=$attributed/$disc
        $pv+=$discounted
        $records+= [pscustomobject]@{ ID=$id; P=$p; Revenue=$rev; Vehicle=$v; Energy=$en; OtherSales=$serv
            NewSales=$ride+$bot+$sx; RD=$rd; SGA=$sga; Ebit=$ebit; Margin=$ebit/$rev; Interest=$interest
            CashTax=$incomeTax; BookIncome=$pretax-$bookTax-$nci; Nci=$nci; Common=$common; DA=$da; Capex=$cap
            WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment
            Borrow=$borrow; Owner=$attributed; PV=$discounted; Cash=$cash; PPE=$ppe; WC=$wc; OtherAsset=$other
            Debt=$debt; Equity=$opEquity; Fleet=$fleetEnd; RidePPE=$ridesPpe; AffiliateMarkup=$deferredRelatedMarkup }
        $oldFleet=$fleetEnd; $oldUnits=$u; $oldEnergy=$energyNameplate; $oldBots=$botUnits; $oldMiles=$miles
    }
    $return=New-CapitalReturn $discountRate $ebit $networkEbit $stage $id
    $termNOPAT=$ebit*(1d+$g)*(1d-$tax)
    $termNetInvestment=$termNOPAT*$g/$return
    $termPretax=$ebit*(1d+$g)-$debt*$rate
    $termNI=$termPretax-$tax*(Above-Zero $termPretax)-$nci*(1d+$g)
    $termDebt=[math]::Max(-$debt,$borrowRate*$termNetInvestment)
    $termOwner=($termNI-$termNetInvestment+$termDebt)*$claim
    $termPV=$termOwner/($discountRate-$g)/$disc
    $raw=($pv+$termPV+$cashPV)/$shares
    return [pscustomobject]@{ ID=$id; Name=$name; Prob=$probability; Raw=$raw; Value=(Above-Zero $raw)
        Explicit=$pv; TerminalPV=$termPV; Excess=$cashPV; R=$return; ReinvestRate=$g/$return
        NOPAT=$termNOPAT; TermNI=$termNI; TermInvestment=$termNetInvestment; TermBorrow=$termDebt; TermOwner=$termOwner
        EndMargin=$ebit/$rev; EndingGrowth=$rev/$records[$records.Count-2].Revenue-1d; P1=$records[0].Revenue
        P5=$records[4].Revenue; P10=$records[9].Revenue; NetworkEBIT=$networkEbit; Rows=$records }
}

$staged = @{}
foreach ($entry in $stages.GetEnumerator()) {
    $stageUnits = $originalUnits
    if ($entry.Key -eq 'F5') { $stageUnits = $units }
    $staged[$entry.Key] = @(foreach ($id in $stageUnits) { Rebuild $id $entry.Value $r })
}
$original=$staged.Base
$final=$staged.F5
$savedOriginal=Import-Csv 02-model-valuations.csv
$anchors=@{ A=132.4d,184.2d; B=83.75d,85.375d; C=135.5d,244d; D=120.15d,162.6d; E=129.5d,243.4d; F=226.7d,439.2d; H=226.7d,430.8d }
foreach ($entry in $original) {
    $saved=$savedOriginal | Where-Object ID -eq $entry.ID
    if ([math]::Abs([decimal]$saved.Value-$entry.Value) -gt 0.0000001d) {
        throw "Independent baseline differs for $($entry.ID): saved $($saved.Value), replay $($entry.Value)."
    }
}
foreach ($entry in $final | Where-Object ID -ne G) {
    $size=$anchors[$entry.ID]
    if ([math]::Abs($entry.P5/$size[0]-1d) -gt 0.25d -or [math]::Abs($entry.P10/$size[1]-1d) -gt 0.25d) {
        throw "Revenue anchor gap above 25% in $($entry.ID)."
    }
    if ([math]::Abs($entry.TermInvestment-$g/$entry.R*$entry.NOPAT) -gt 0.000000001d) {
        throw "Terminal reinvestment fails identity in $($entry.ID)."
    }
}
$changes=@()
$effects=@()
$before=$original
foreach ($finding in @('F1','F2','F3','F4','F5')) {
    $after=$staged[$finding]
    $effect=0d
    foreach ($revised in $after) {
        $prior=$before | Where-Object ID -eq $revised.ID
        $oldProb=0d
        $oldValue=$null
        $oldWeighted=0d
        if ($null -ne $prior) {
            $oldProb=$prior.Prob
            $oldValue=$prior.Value
            $oldWeighted=$oldProb*$oldValue
        }
        $effect+=$revised.Value*$revised.Prob-$oldWeighted
        if ($oldProb -ne $revised.Prob -or [math]::Abs($revised.Value-$oldValue) -gt 0.000000001d) {
            $changes+=[pscustomobject]@{Finding=$finding; ID=$revised.ID; Before=$oldValue
                After=$revised.Value; PriorProbability=$oldProb; Probability=$revised.Prob}
        }
    }
    $effects+=[pscustomobject]@{ID=$finding; Effect=$effect}
    $before=$after
}
$sensitivity=@(foreach ($id in $units) {
    $frozenBefore=$null
    if ($id -ne 'H') { $frozenBefore=(Rebuild $id 0 $r -Frozen).Value }
    [pscustomobject]@{ ID=$id; Minus=(Rebuild $id 5 ($r-0.01d)).Value; Plus=(Rebuild $id 5 ($r+0.01d)).Value
        NoNewBorrow=(Rebuild $id 5 $r -NoBorrowing).Value; Frozen=(Rebuild $id 5 $r -Frozen).Value
        BaseFrozen=$frozenBefore }
})
[decimal]$totalProb=0
[decimal]$weighted=0
[decimal]$weightedPrinted=0
$jsonLines=@()
for ($n=0; $n -lt $units.Count; $n++) {
    $entry=$final[$n]
    $totalProb+=$entry.Prob
    $weighted+=$entry.Prob*$entry.Value
    $printed=[decimal]::Round($entry.Value,2)
    $weightedPrinted+=$entry.Prob*$printed
    if (($entry.Prob -ge 0.10d -and $entry.Prob % 0.05d -ne 0d) -or ($entry.Prob % 0.01d -ne 0d)) {
        throw "Invalid probability step for $($entry.ID)."
    }
    $jsonLines+= '  {"name": "'+$entry.Name+'", "probability": '+$entry.Prob.ToString('0.00',[cultureinfo]::InvariantCulture)+
        ', "fair_value": '+$printed.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'
}
if ([math]::Abs($totalProb-1d) -gt 0.000000001d) { throw 'Probabilities do not sum to one.' }
$json="[`n"+($jsonLines -join ",`n")+"`n]"
$parsed=ConvertFrom-Json $json
if ($parsed.Count -ne $units.Count) { throw 'JSON length mismatch.' }
for ($ix=0; $ix -lt $units.Count; $ix++) {
    if ($parsed[$ix].PSObject.Properties.Name.Count -ne 3 -or $parsed[$ix].name -ne $final[$ix].Name -or
        [decimal]$parsed[$ix].probability -ne $final[$ix].Prob -or
        [decimal]$parsed[$ix].fair_value -ne [decimal]::Round($final[$ix].Value,2)) { throw 'JSON outcome mismatch.' }
}
if ($WriteFiles) {
    $original | Select-Object * -ExcludeProperty Rows | Export-Csv 03-refute-original.csv -NoTypeInformation -Encoding UTF8
    $final | Select-Object * -ExcludeProperty Rows | Export-Csv 03-refute-outcomes.csv -NoTypeInformation -Encoding UTF8
    $final | ForEach-Object { $_.Rows } | Export-Csv 03-refute-schedules.csv -NoTypeInformation -Encoding UTF8
    $sensitivity | Export-Csv 03-refute-sensitivities.csv -NoTypeInformation -Encoding UTF8
    $changes | Export-Csv 03-refute-changes.csv -NoTypeInformation -Encoding UTF8
    $effects | Export-Csv 03-refute-effects.csv -NoTypeInformation -Encoding UTF8
    $json | Set-Content 03-refute-outcomes.json -Encoding UTF8
}
$original | Format-Table ID,Value,Explicit,TerminalPV,Excess
$final | Format-Table ID,Value,Explicit,TerminalPV,Excess,R,TermInvestment
$effects | Format-Table -AutoSize
$changes | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
[pscustomobject]@{R=$r; Prob=$totalProb; WeightedFull=$weighted; WeightedPrinted=$weightedPrinted; Shares=$shares; Leverage=$leverage} | Format-List
Write-Output $json
