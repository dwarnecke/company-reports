# Independent reconstruction from the source bridge and stated operating inputs.
# Project inputs are USD millions, kilotonnes and USD thousands per tonne.
param([switch]$Detail)

$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$r = $treasury + $erp
$g = [decimal]0.02
$shareCount = [decimal]173.1
$p = [decimal[]]@(0.35,0.35,0.15,0.05,0.05,0.05)
$j = [decimal]0.448
$s = [decimal]0.33 * [decimal]0.80
$rc = [decimal]0.11
$jCash = [decimal]30
$holdingCash = [decimal]35
$stableCash = $holdingCash + $j*$jCash
$parentNote = [decimal]180
$priorNote = [decimal]258.750
$remainingNote = [decimal]58.750
$collected = [decimal]13.692
$excess = [decimal]312.332 - [decimal]198.400 - [decimal]0.943 + $collected - $holdingCash - $remainingNote*(1+[decimal]0.0175/2)
$nonRepoDebt = [decimal]357.570 - [decimal]112.5
$initialWC = [decimal]398.514 - [decimal]59.505 - [decimal]112.5 + [decimal]111.6
$holdWC = [decimal]57.461 + [decimal]0.748 - [decimal]60.002 - [decimal]6.196
$oldSaltaBasis = [decimal]532.049 - [decimal]0.944 - [decimal]50.988
$initialFixed = $j*[decimal]1374.536 + [decimal]0.670 + [decimal]1.400 + $oldSaltaBasis
$longOpLiabs = $j*[decimal]175.002 + [decimal]0.247
$baseCapital = $initialFixed + $j*$initialWC + $holdWC + $stableCash - $longOpLiabs
$leverage = ($parentNote+$priorNote+$j*$nonRepoDebt)/$baseCapital
$legacyProject = [decimal]845.291
$legacyLAR = [decimal]295.995
$loanShare = $legacyLAR/$legacyProject
$firstLegacy = ($legacyLAR-$collected)/$loanShare
$netLoanShare = $loanShare-$j
$initialJemse = [decimal]8.674
$drawLimitJ = [decimal]134
$drawLimitS = [decimal]330
$exportDuty = [decimal]0.0431
$jujuyExportRelief = ([datetime]'2026-05-09').AddYears(3)
$jemseOwnership = [decimal]0.085
$jemseDividendFraction = [decimal]1/3
$larShareOfAssignment = [decimal]0.49
$q4 = [decimal]9.5
$ytd = [decimal]28.490
$decVol = $q4/3
$nextVol = [decimal]35.9
$vol1 = $decVol+$nextVol
$px1 = ($decVol*13+$nextVol*[decimal]13.8)/$vol1
$cx1 = ($decVol*[decimal]6.85+$nextVol*[decimal]6.95)/$vol1

# Period 1 to 10, re-entered from the same driving assumptions, without prior schedules.
$prices = [decimal[]]@($px1,14,14.7,15.2,15.45,15.5,15.5,15.6,15.912,16.23024)
$existingVolume = [decimal[]]@($vol1,39.5,40,40,40,40,40,40,40,40)
$limitedVolume = [decimal[]]@($vol1,34,31,31,32,32,32,32,32,32)
$existingC2 = [decimal[]]@($cx1,7,7.03,7.08,7.13,7.27,7.42,7.6,7.752,7.90704)
$limitedC2Penalty = [decimal[]]@(0,.5,.8,.9,.8,.76,.70,.70,.714,.72828)
$existingDep = [decimal[]]@(61,57,53,49,47,45,44,43,42,42.84)
$existingCapex = [decimal[]]@(26,28,27,28,29,30,33,36,42,0)
$existingWcFraction = [decimal[]]@(.25,.25,.25,.25,.25,.25,.245,.24,.235,.235)
$limitedCapex = [decimal[]]@(0,12,15,12,9,6,6,5,5,0)
$jujuyVolume = [decimal[]]@(0,3,9,16,30,40,44,45,45,45)
$jujuyC2 = [decimal[]]@(0,8.6,7.8,7.3,6.85,6.65,6.72,6.9,7.038,7.17876)
$jujuyBuild = [decimal[]]@(60,150,185,255,265,100,0,0,0,0)
$jujuyStartExpense = [decimal[]]@(3,4,3,2,1,0,0,0,0,0)
$ppgVolume = [decimal[]]@(0,0,0,0,0,15,34,45,49,49)
$ppgC2 = [decimal[]]@(0,0,0,0,0,8.9,7.5,7.1,7.242,7.38684)
$ppgBuild = [decimal[]]@(5,75,250,375,300,95,0,0,0,0)
$ppgInventory = [decimal[]]@(0,0,0,10,25,0,0,0,0,0)
$prebuild = [decimal[]]@(8,7,0,0,0,0,0,0,0,0)
$datedPrincipal = [decimal[]]@(0,0,1.557,31.426,31.597,41.261,52.814,44.218,93.122,0)

$exarFY25 = [decimal[]]@(271.467,32.954,20.575,11.000,-38.761,54.252,10.158,10.771,14.994)
$exarYTD26 = [decimal[]]@(526.797,325.081,40.356,3.756,113.061,47.7,6.465,272.552,36.146)
$exarYTD25 = [decimal[]]@(179.942,5.913,13.994,5.596,-69.951,38.9,9.643,-33.688,0)
$parentNI = [decimal[]]@(-76.880,21.723,-75.744)
$parentSbcHistory = [decimal[]]@(15.055,13.183,11.792)
$parentDAHistory = [decimal[]]@(.489,.344,.369)
$parentCashHistory = [decimal[]]@(-29.956,-22.627,-27.760)
$parentParentNI = [decimal[]]@(-75.449,23.268,-75.711)
$parentDirectExpense = [decimal[]]@(37.456,30.527,28.517)
$parentProjectShare = [decimal[]]@(-39.766,51.076,-53.422)
$parentOtherEquity = [decimal[]]@(-.256,-.234,-.127)
$parentInvestmentHistory = [decimal[]]@(1.270,.832,4.980)

function Factor([decimal]$Rate,[int]$Count) {
    $product = [decimal]1
    for ($i = 0; $i -lt $Count; $i++) { $product *= (1+$Rate) }
    $product
}

function Positive([decimal]$Value) { [Math]::Max([decimal]0,$Value) }
function RollTTM([decimal[]]$Value) { $Value[0]+$Value[1]-$Value[2] }

function ExemptFraction([int]$Period,[datetime]$Effective) {
    $begin = [datetime]::new(2025+$Period,12,1)
    $end = $begin.AddYears(1)
    if ($Effective -ge $end) { return [decimal]0 }
    if ($Effective -le $begin) { return [decimal]1 }
    return [decimal]($end-$Effective).Days/[decimal]($end-$begin).Days
}

if (((Factor ([decimal]0.10) 2) -ne [decimal]1.21) -or (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30)) { throw 'Known decimal check failed.' }
$sumP = [decimal]0
foreach ($amount in $p) { $sumP += $amount }
if ($sumP -ne 1) { throw 'Probabilities do not sum to one.' }

function ValueCase([string]$Id,[decimal]$Rate,[string]$Sensitivity,[int]$Corrections) {
    $expand = $Id -in 'B','C'; $buildSalta = $Id -eq 'C'; $damage = $Id -eq 'D'; $givePartner = $Id -eq 'E'
    $return = $rc
    if ($damage) { $return = $Rate }
    $funding = $leverage
    if ($Sensitivity -eq 'Cash') { $funding = [decimal]0 }
    $qJ = $initialWC; $qS = [decimal]0; $fundJ = $nonRepoDebt; $fundS = [decimal]0
    $previousHoldWC = $holdWC
    $claim = $firstLegacy; $jemse = $initialJemse; $newClaims = [decimal]0; $due = [decimal]0
    $jTaxLoss = [decimal]0; $sTaxLoss = [decimal]0
    $fixed = $initialFixed
    $equity = $baseCapital+$netLoanShare*$claim+$jemse-$parentNote-$j*$fundJ
    $pv = [decimal]0; $all = @()
    for ($n=0;$n -lt 10;$n++) {
        $k=$n+1; $f=Factor $g $n
        $tv = $existingVolume[$n]; $tc = $existingC2[$n]; $extras = $prebuild[$n]
        if ($expand) { $extras = [decimal]0 }
        if ($damage) { $tv=$limitedVolume[$n]; $tc+=$limitedC2Penalty[$n]; $extras=$limitedCapex[$n] }
        $ship = [decimal[]]@($tv,0,0)
        $dep = [decimal[]]@(($existingDep[$n]*$tv/$existingVolume[$n]),0,0)
        $capital = [decimal[]]@(($existingCapex[$n]+$extras),0,0)
        $sales = [decimal[]]@(($tv*$prices[$n]),0,0)
        $siteCashExpense = [decimal[]]@(($tc*$tv),0,0)
        if ($expand) {
            $ship[1]=$jujuyVolume[$n]; $sales[1]=$ship[1]*$prices[$n]; $dep[1]=$ship[1]*[decimal]0.75*$f
            $capital[1]=$jujuyBuild[$n]+$ship[1]*[decimal]0.60*$f
            $siteCashExpense[1]=$ship[1]*$jujuyC2[$n]+$jujuyStartExpense[$n]
            if ($Corrections -band 1) { $siteCashExpense[1]-=$sales[1]*$exportDuty*(ExemptFraction $k $jujuyExportRelief) }
        }
        if ($buildSalta) {
            $ship[2]=$ppgVolume[$n]; $sales[2]=$ship[2]*$prices[$n]; $dep[2]=$ship[2]*[decimal]0.70*$f
            $capital[2]=$ppgBuild[$n]+$ship[2]*[decimal]0.41*$f
            $siteCashExpense[2]=$ship[2]*$ppgC2[$n]
        }
        $salesLAR=$j*($sales[0]+$sales[1])+$s*$sales[2]
        $ebit = [decimal[]]@(0,0,0)
        for ($v=0;$v -lt 3;$v++) { $ebit[$v]=$sales[$v]-$siteCashExpense[$v]-$dep[$v] }
        $hqDep=[decimal]0.30*$f
        $hq=[decimal]37*$f
        if (!$buildSalta) { $hq+=[decimal]1.5*$f }
        if ($damage -and $k -ge 3) { $hq-=10*$f }
        if ($givePartner -and $k -ge 3) { $hq-=3*$f }
        $wJ=180*$f+$sales[0]*$existingWcFraction[$n]+$sales[1]*[decimal]0.24
        $wS=$sales[2]*[decimal]0.24
        if ($buildSalta) { $wS+=$ppgInventory[$n] }

        if ($k -eq 8) {
            $frozen=[pscustomobject]@{Sales=$salesLAR; EBIT=$ebit.Clone(); Dep=$dep.Clone(); Spend=$capital.Clone(); HQ=$hq; HQDep=$hqDep; J=$wJ; S=$wS}
        }
        $forecastHoldWC = $holdWC
        if ($Sensitivity -eq 'Frozen' -and $k -gt 8) {
            $sc=$salesLAR/$frozen.Sales
            for ($v=0;$v -lt 3;$v++) { $ebit[$v]=$frozen.EBIT[$v]*$sc; $dep[$v]=$frozen.Dep[$v]*$sc; $capital[$v]=$frozen.Spend[$v]*$sc }
            $hq=$frozen.HQ*$sc; $hqDep=$frozen.HQDep*$sc; $wJ=$frozen.J*$sc; $wS=$frozen.S*$sc
            if ($Corrections -band 4) { $forecastHoldWC=$holdWC*$sc }
        }
        $earn=$j*($ebit[0]+$ebit[1])+$s*$ebit[2]-$hq
        $unleveredTax=$j*((Positive $ebit[0])*[decimal]0.35+(Positive $ebit[1])*[decimal]0.25)+$s*(Positive $ebit[2])*[decimal]0.25
        $nopat=$earn-$unleveredTax
        $changeJ=$wJ-$qJ; $changeS=$wS-$qS
        $nwc=$j*$wJ+$s*$wS+$forecastHoldWC; $delta=$j*$changeJ+$s*$changeS+$forecastHoldWC-$previousHoldWC
        $depreciation=$j*($dep[0]+$dep[1])+$s*$dep[2]+$hqDep
        if ($k -eq 10 -and $Sensitivity -ne 'Frozen') {
            $capital[0]=Positive (($depreciation+$nopat*$g/$return-$delta-$j*$capital[1]-$s*$capital[2]-$hqDep)/$j)
        }
        $capex=$j*($capital[0]+$capital[1])+$s*$capital[2]+$hqDep

        $projectInt=$fundJ*[decimal]0.07; $saltaInt=$fundS*[decimal]0.08; $corpInt=$parentNote*[decimal]0.04
        if ($k -ge 7) { $corpInt=$parentNote*[decimal]0.08 }
        $claimInt=$claim*[decimal]0.086
        $tx0=(Positive ($ebit[0]-$projectInt-$claimInt))*[decimal]0.35
        $tx1=(Positive $ebit[1])*[decimal]0.25
        $tx2=(Positive ($ebit[2]-$saltaInt))*[decimal]0.25
        if ($Corrections -band 8) {
            $jTaxable=$ebit[1]-$jTaxLoss
            $sTaxable=$ebit[2]-$saltaInt-$sTaxLoss
            $tx1=(Positive $jTaxable)*[decimal]0.25
            $tx2=(Positive $sTaxable)*[decimal]0.25
            $jTaxLoss=Positive (-$jTaxable)
            $sTaxLoss=Positive (-$sTaxable)
        }
        $investmentJ=$capital[0]+$capital[1]-$dep[0]-$dep[1]+$changeJ
        $investmentS=$capital[2]-$dep[2]+$changeS
        $advanceJ=[decimal]0; $advanceS=[decimal]0
        if ($Sensitivity -ne 'Cash') {
            $room=Positive ($nonRepoDebt+$drawLimitJ-$fundJ)
            if ($damage -or $givePartner) { $room=[decimal]0 }
            $advanceJ=[Math]::Max(-$fundJ,[Math]::Min($room,$funding*$investmentJ))
            if ($buildSalta -and $k -le 6) { $advanceS=[Math]::Min($drawLimitS-$fundS,[decimal]0.30*(Positive $investmentS)) }
            if ($buildSalta -and $k -ge 8) { $advanceS=-$fundS*[decimal]0.10 }
        }

        $cashAvailable=Positive ($ebit[0]+$ebit[1]-$projectInt-$tx0-$tx1-$investmentJ+$advanceJ)
        $interestPaid=[Math]::Min($claimInt,$cashAvailable)
        $cashAfterInterest=$cashAvailable-$interestPaid
        $due+=$datedPrincipal[$n]*($legacyLAR-$collected)/$legacyLAR/$loanShare
        $allocation=[Math]::Max($due,[decimal]0.30*$cashAfterInterest)
        $principalPaid=[Math]::Min($claim,[Math]::Min($cashAfterInterest,$allocation))
        $due=Positive ($due-$principalPaid)
        $newClaim=$claim+$claimInt-$interestPaid-$principalPaid
        $jemseIn=[decimal]0
        if ($k -ge 4 -and !$damage -and !$givePartner) { $jemseIn=[Math]::Min($jemse,[decimal]1.5) }
        if ($k -ge 7 -and ($damage -or $givePartner)) { $jemseIn=[Math]::Min($jemse,[decimal]0.75) }
        if ($Corrections -band 16) {
            $dividendCap=$jemseOwnership*$jemseDividendFraction*$larShareOfAssignment*(Positive ($cashAfterInterest-$principalPaid))
            $jemseIn=[Math]::Min($jemseIn,$dividendCap)
        }
        $jemse-=$jemseIn
        $otherFunding=[decimal]0
        if ($expand) { $otherFunding=([decimal]0.49-$j)*$jujuyBuild[$n] }
        $newClaims+=$otherFunding
        $otherInvestment=($newClaim-$claim)*$netLoanShare-$jemseIn+$otherFunding
        $whtJ=[decimal]0.07; $whtS=[decimal]0.07
        if ($expand -and $k -ge 8) { $whtJ-=[decimal]0.035*$sales[1]/($sales[0]+$sales[1]) }
        if ($buildSalta -and $k -ge 9) { $whtS=[decimal]0.035 }
        $wht=$whtJ*$j*(Positive ($cashAfterInterest-$principalPaid))+$whtS*$s*(Positive ($ebit[2]-$saltaInt-$tx2-$investmentS+$advanceS))
        $concession=[decimal]0
        if ($givePartner -and $k -ge 3) { $concession=[decimal]0.18*$j*(Positive ($ebit[0]-$projectInt-$tx0)) }
        $ownerIncome=$earn-$corpInt-$j*($projectInt+$tx0+$tx1)-$s*($saltaInt+$tx2)+$claimInt*$netLoanShare-$wht-$concession
        $movement=$j*$advanceJ+$s*$advanceS
        $fcfe=$ownerIncome+$depreciation-$capex-$delta-$otherInvestment+$movement
        $pv+=$fcfe/(Factor $Rate $k)

        $equity+=$ownerIncome-$fcfe
        $fixed+=$capex-$depreciation
        $fundJ+=$advanceJ; $fundS+=$advanceS; $claim=$newClaim
        $remainingAssets=$fixed+$nwc+$stableCash-$longOpLiabs+$netLoanShare*$claim+$jemse+$newClaims
        $debt=$parentNote+$j*$fundJ+$s*$fundS
        if ([Math]::Abs($remainingAssets-$debt-$equity) -gt [decimal]0.0000001) {
            $gap=$remainingAssets-$debt-$equity
            throw "Balance sheet failed for $Id period $k in $Sensitivity with gap $gap, WC $nwc, movement $delta, net borrowing $movement and investment $otherInvestment"
        }
        $all += [pscustomobject]@{Year=$k; Sales=$salesLAR; EBIT=$earn; Margin=$earn/$salesLAR; NI=$ownerIncome; Dep=$depreciation; Capex=$capex; DeltaWC=$delta; Other=$otherInvestment; Borrow=$movement; FCFE=$fcfe; Assets=$remainingAssets; Debt=$debt; Equity=$equity; JTax=$tx1; STax=$tx2; JEMSE=$jemseIn}
        $qJ=$wJ; $qS=$wS; $previousHoldWC=$forecastHoldWC
    }

    $one=1+$g
    $afterTaxJ=$j*(($ebit[0]+$ebit[1])*$one-$fundJ*[decimal]0.07-(Positive ($ebit[0]*$one-$fundJ*[decimal]0.07))*[decimal]0.35-(Positive ($ebit[1]*$one))*[decimal]0.25)
    $afterTaxS=$s*($ebit[2]*$one-$fundS*[decimal]0.08-(Positive ($ebit[2]*$one-$fundS*[decimal]0.08))*[decimal]0.25)
    $newInvestment=$g/$return*$one*$nopat
    if ($Sensitivity -eq 'Frozen') {
        $workingCapitalBasis=$nwc-$holdWC
        if ($Corrections -band 4) { $workingCapitalBasis=$nwc }
        $newInvestment=($capex-$depreciation)*$one+$workingCapitalBasis*$g
    }
    $allocJ=$j*($sales[0]+$sales[1])/$salesLAR
    $capitalFromOwners=$newInvestment
    if ($Corrections -band 2) { $capitalFromOwners*=(1-$funding) }
    $discountedTaxJ=$whtJ*(Positive ($afterTaxJ-(Positive ($allocJ*$capitalFromOwners))))
    $discountedTaxS=$whtS*(Positive ($afterTaxS-(Positive ((1-$allocJ)*$capitalFromOwners))))
    $partnerCharge=[decimal]0
    if ($givePartner) { $partnerCharge=[decimal]0.18*(Positive $afterTaxJ) }
    $ni11=$afterTaxJ+$afterTaxS-$hq*$one-$corpInt-$discountedTaxJ-$discountedTaxS-$partnerCharge
    $cf11=$ni11-(1-$funding)*$newInvestment
    $tv=$cf11/($Rate-$g)
    $legacy=[decimal]0.65*$claim*$netLoanShare
    $raw=($pv+($tv+$legacy)/(Factor $Rate 10)+$excess)/$shareCount
    if ($Sensitivity -ne 'Frozen' -and [Math]::Abs($newInvestment-$nopat*$one*$g/$return) -gt [decimal]0.0000001) { throw 'Terminal investment error' }
    [pscustomobject]@{Id=$Id; Raw=$raw; Price=(Positive $raw); Cash11=$cf11; NI11=$ni11; Nopat11=$nopat*$one; Investment11=$newInvestment; TV=$tv; PVAnnual=$pv; PVLegacy=$legacy/(Factor $Rate 10); TerminalPV=$tv/(Factor $Rate 10); Rate=$return; Years=$all; C2Jujuy=($siteCashExpense[1]/[Math]::Max([decimal]1,$ship[1])); C2Salta=($siteCashExpense[2]/[Math]::Max([decimal]1,$ship[2]))}
}

$calcExar=@()
for ($n=0;$n -lt $exarFY25.Count;$n++) { $calcExar+=$exarFY25[$n]+$exarYTD26[$n]-$exarYTD25[$n] }
'Audit inputs r={0} sumP={1} shareCount={2} L={3} excess={4:F6} baseCapital={5:F6}' -f $r,$sumP,$shareCount,$leverage,$excess,$baseCapital
'P1 forecast FY2026={0:F3}; tonnes={1:F3}; price={2:F5}; project C2={3:F5}; project sales={4:F4}; attributable sales={5:F4}' -f ($q4+$ytd),$vol1,$px1,$cx1,($vol1*$px1),($j*$vol1*$px1)
'Baseline Exar TTM sales={0:F3}; comparable EBIT={1:F3}; NI={2:F3}; DA={3:F3}; cashPP&E={4:F3}; CFO={5:F3}; paid capitalized interest={6:F3}' -f $calcExar[0],($calcExar[1]-$calcExar[2]-$calcExar[3]),$calcExar[4],$calcExar[5],$calcExar[6],$calcExar[7],$calcExar[8]
'Baseline LAR TTM NI={0:F3}; NI to common={1:F3}; SBC={2:F3}; DA={3:F3}; CFO={4:F3}; direct costs={5:F3}; project results={6:F3}; subtotal={7:F3}; disclosed deltaWC={8:F3}' -f (RollTTM $parentNI),(RollTTM $parentParentNI),(RollTTM $parentSbcHistory),(RollTTM $parentDAHistory),(RollTTM $parentCashHistory),(RollTTM $parentDirectExpense),(RollTTM $parentProjectShare),((RollTTM $parentProjectShare)+(RollTTM $parentOtherEquity)-(RollTTM $parentDirectExpense)),(RollTTM $parentInvestmentHistory)
'Jujuy exemption fraction in P3={0:P4}' -f (ExemptFraction 3 $jujuyExportRelief)

$weights=[decimal[]]@(0,0,0,0,0,0)
$ids=@('A','B','C','D','E')
for ($a=0;$a -lt $ids.Count;$a++) {
    $id=$ids[$a]
    $v0=ValueCase $id $r 'Base' 0
    $v1=ValueCase $id $r 'Base' 1
    $v2=ValueCase $id $r 'Base' 3
    $v3=ValueCase $id $r 'Base' 7
    $v4=ValueCase $id $r 'Base' 15
    $v5=ValueCase $id $r 'Base' 31
    $weights[0]+=$v0.Price*$p[$a]; $weights[1]+=$v1.Price*$p[$a]
    $weights[2]+=$v2.Price*$p[$a]; $weights[3]+=$v3.Price*$p[$a]
    $weights[4]+=$v4.Price*$p[$a]; $weights[5]+=$v5.Price*$p[$a]
    $lower=ValueCase $id ($r-[decimal]0.01) 'Base' 31
    $higher=ValueCase $id ($r+[decimal]0.01) 'Base' 31
    $cash=ValueCase $id $r 'Cash' 31
    $freeze0=ValueCase $id $r 'Frozen' 0
    $freeze2=ValueCase $id $r 'Frozen' 3
    $freeze3=ValueCase $id $r 'Frozen' 7
    $freeze=ValueCase $id $r 'Frozen' 31
    '{0} old={1:F7}; R1={2:F7}; R2={3:F7}; R3={4:F7}; R4={5:F7}; final={6:F7}' -f $id,$v0.Price,$v1.Price,$v2.Price,$v3.Price,$v4.Price,$v5.Price
    '  -100={0:F7}; +100={1:F7}; noBorrow={2:F7}; freeze0={3:F7}; freeze2={4:F7}; freeze3={5:F7}; freeze={6:F7}' -f $lower.Price,$higher.Price,$cash.Price,$freeze0.Price,$freeze2.Price,$freeze3.Price,$freeze.Price
    '  P1 FCFE={0:F4}; P10 sales={1:F4}; P10 EBIT={2:F4}; margin={3:P4}; NI11={4:F4}; NOPAT11={5:F4}; netI11={6:F4}; FCFE11={7:F4}; TV={8:F4}; PVE={9:F4}; PVTV={10:F4}; PVLegacy={11:F4}; C2 J/S={12:F5}/{13:F5}' -f $v5.Years[0].FCFE,$v5.Years[9].Sales,$v5.Years[9].EBIT,$v5.Years[9].Margin,$v5.NI11,$v5.Nopat11,$v5.Investment11,$v5.Cash11,$v5.TV,$v5.PVAnnual,$v5.TerminalPV,$v5.PVLegacy,$v5.C2Jujuy,$v5.C2Salta
    '  JEMSE before: {0}; after: {1}' -f (($v4.Years.JEMSE | ForEach-Object { '{0:F3}' -f $_ }) -join ', '),(($v5.Years.JEMSE | ForEach-Object { '{0:F3}' -f $_ }) -join ', ')
    '  Owner cash flow by period: {0}' -f (($v5.Years.FCFE | ForEach-Object { '{0:F3}' -f $_ }) -join ', ')
    if ($id -in 'B','C') {
        '  Forecast tax reduction Jujuy P2={0:F4}; Salta P6={1:F4} P7={2:F4}' -f ($v3.Years[1].JTax-$v4.Years[1].JTax),($v3.Years[5].STax-$v4.Years[5].STax),($v3.Years[6].STax-$v4.Years[6].STax)
    }
    if ($Detail) { $v5.Years | Format-Table -AutoSize }
}
$fGross=[decimal]75+[decimal]0.15*($legacyLAR-$collected)+[decimal]0.12*[decimal]144.428+[decimal]0.10*$oldSaltaBasis
$fClaims=$parentNote+$remainingNote+[decimal]55+[decimal]12
$fRaw=($fGross-$fClaims)/(1+$r)/$shareCount
'F gross={0:F6} claims={1:F6} raw={2:F7} floor={3:F7}' -f $fGross,$fClaims,$fRaw,(Positive $fRaw)
'Weighted baseline={0:F8}' -f $weights[0]
for ($finding=1;$finding -lt $weights.Count;$finding++) {
    'Weighted after R{0}={1:F8}; change={2:+0.00000000;-0.00000000;0}' -f $finding,$weights[$finding],($weights[$finding]-$weights[$finding-1])
}

