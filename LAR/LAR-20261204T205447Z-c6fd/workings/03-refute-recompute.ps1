param([switch]$NoFiles)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent re-derivation from stated drivers, USDm unless specified.
# The previous model executable is never called. Its results are read only after recomputation.
[decimal]$r = [decimal]'0.0508' + [decimal]'0.0462'
[decimal]$g = '0.02'
[decimal]$shares = '173.1'
[decimal]$exar = '0.448'
[decimal]$salta = '0.33'
[decimal]$support = '0.49'
[decimal]$baseMineCapital = '1606.632'
[decimal]$property = '480.068'
[decimal]$openPpe = '578.59'
[decimal]$openExarNetWC = '175'
[decimal]$openHqNetWC = '-8.7'
[decimal]$openOperatingCash = [decimal]'75.461'*$exar + [decimal]30
[decimal]$openOtherOperating = $property + [decimal]'1.4' + ($baseMineCapital-[decimal]1290-[decimal]175-[decimal]'75.461')*$exar
[decimal]$capital = $openPpe + $openExarNetWC*$exar + $openHqNetWC + $openOperatingCash + $openOtherOperating
[decimal]$septDebt = ([decimal]'250.581'+[decimal]'177.728'-[decimal]180) + $exar*([decimal]'357.570'+[decimal]'845.291'-[decimal]'111.6')-[decimal]'295.995'
[decimal]$debtShare = $septDebt/$capital
[decimal]$postCash = [decimal]'312.332'-[decimal]'198.400'-[decimal]'0.943'+[decimal]'13.692'
[decimal]$extraCash = $postCash-[decimal]'58.750'-[decimal]30
[decimal]$initialMineDebt = ([decimal]'357.570'-[decimal]'111.6'+[decimal]32-[decimal]'3.1')*$exar
[decimal]$grossExarPartnerDebt = [decimal]'845.291'-[decimal]'52.189'+[decimal]'1.2'
[decimal]$parentPartnerAsset = [decimal]'295.995'-[decimal]'13.692'
[decimal]$partnerDebt = $grossExarPartnerDebt*$exar-$parentPartnerAsset
[decimal]$grossPartnerInterest = $grossExarPartnerDebt*[decimal]'0.086'
[decimal]$parentPartnerInterest = $parentPartnerAsset*[decimal]'0.086'
[decimal]$hqFacility = 180
[decimal]$q4Units = ([decimal]38-[decimal]'28.49')*27/92
[decimal]$fy27Units = [decimal]'39.2'*338/365
[decimal]$firstUnits = $q4Units+$fy27Units
[decimal]$firstPrice = ($q4Units*13000+$fy27Units*15200)/$firstUnits
[decimal]$q4ShipmentStub = [decimal]'10.488'*27/92
[decimal]$firstSalesUnits = $q4ShipmentStub+$fy27Units
[decimal]$firstSalesPrice = ($q4ShipmentStub*13000+$fy27Units*15200)/$firstSalesUnits
$commonPrice = @($firstPrice,14600,11000,8000,10000,12500,14750,15250,14000,14000)
$main = @($firstUnits,40,40,39,39,39,39,39,39,39)
$full = @($firstUnits,40,45,48,48,[decimal]'52.6',[decimal]'59.2',[decimal]'66.8',[decimal]'75.4',76)
$module = @($firstUnits,40,45,48,48,48,48,48,48,48)
$damage = @($firstUnits,34,28,24,24,24,24,24,24,24)
$ppg = @(0,0,0,0,0,0,8,25,[decimal]'45.5',47)
$planA = @(40,75,105,30,45,170,250,250,205,0)
$planC = @(40,75,105,15,0,0,0,0,0,0)
$planD = @(0,12,14,8,5,0,0,0,0,0)
$planB = @(0,0,35,15,230,450,350,150,70,0)
$noExpansion = @(0,0,0,0,0,0,0,0,0,0)
$equivalentCommercialPlaced = @(0,0,0,0,0,10,20,30,35,35)
$legacyCostIndex = @([decimal]1,[decimal]'1.01',[decimal]'1.02',[decimal]'1.03',[decimal]'1.02',[decimal]'1.01',1,1,1,1)
$names = [ordered]@{A='Jujuy Expansion';B='Two Basin Build';C='Modular Ceiling';D='Impaired Brine';E='Creditor Restructuring';F='Salta-Led Build';G='Stage One Only'}
$pBefore = @{A=[decimal]'.40'; B=[decimal]'.25'; C=[decimal]'.25'; D=[decimal]'.07'; E=[decimal]'.03'}
$pAfter = @{A=[decimal]'.45'; B=[decimal]'.20'; C=[decimal]'.20'; D=[decimal]'.07'; E=[decimal]'.03'; F=[decimal]'.05'}
$pFinal = @{A=[decimal]'.45'; B=[decimal]'.20'; C=[decimal]'.15'; D=[decimal]'.07'; E=[decimal]'.03'; F=[decimal]'.05'; G=[decimal]'.05'}
# Section 21.10.3.5 case and Law 27,742 art. 183. A conservative 25% equipment allocation.
[decimal]$equipmentShare = '0.25'
[int]$equipmentYears = 2
[int]$worksYears = 6
[decimal]$bookYears = 25
# 378m / 40 years / 45kt design from §21.9.1.9, on the commercial tranche only.
[decimal]$commercialSustainingPerTon = 210

if ([decimal]110/([decimal]1+[decimal]'.10') -ne 100) { throw 'Decimal sanity check failed' }
function Pos([decimal]$x) { if ($x -gt 0) { return $x }; return [decimal]0 }
function Tax([decimal]$taxBase, [decimal]$rate, [decimal]$carry) {
    [pscustomobject]@{ Pay=(Pos ($taxBase-$carry))*$rate; Carry=(Pos ($carry-$taxBase)) }
}
function DepreciationAtAge([decimal[]]$cohorts,[int]$year) {
    [decimal]$book = 0
    [decimal]$tax = 0
    for ($v=1;$v -le 10;$v++) {
        $age=$year-$v
        if ($age -lt 0 -or $cohorts[$v-1] -eq 0) { continue }
        $cost=$cohorts[$v-1]
        if ($age -eq 0 -or $age -eq 25) { $book += $cost/($bookYears*2) }
        if ($age -gt 0 -and $age -lt 25) { $book += $cost/$bookYears }
        if ($age -lt $equipmentYears) { $tax += $cost*$equipmentShare/$equipmentYears }
        if ($age -lt $worksYears) { $tax += $cost*(1-$equipmentShare)/$worksYears }
    }
    [pscustomobject]@{Book=$book;Tax=$tax}
}

function Forecast([string]$id,[decimal]$rate,[int]$stage,[string]$mode) {
    $bookFixed = $stage -ge 1
    $sustainingFixed = $stage -ge 2
    $taxFixed = $stage -ge 3
    [decimal]$fundRatio = $debtShare
    if ($mode -eq 'NoDebt') { $fundRatio=0 }
    [decimal]$df = 1
    if ($id -eq 'E') {
        $securedShortfall = [decimal]'412.947' - ([decimal]300+40+85-20)
        $estate = $postCash+[decimal]75-[decimal]'238.75'-[decimal]'8.7'-$securedShortfall*$support
        for ($y=1;$y -le 2;$y++) { $df *= 1+$rate }
        $recovery = $estate/$df
        return [pscustomobject]@{Id=$id;Full=$recovery/$shares;Common=(Pos $recovery)/$shares;AnnualPV=$recovery;TerminalPV=0;Cash=0;TerminalCash=0;NOPAT=0;Investment=0;EndTaxTail=0;Rows=@();Claim=$estate}
    }

    $expanded = $id -in @('A','B')
    $saltaActive = $id -in @('B','F')
    $wounded = $id -eq 'D'
    $existingOnly = $id -eq 'G'
    $mineTonnage = if ($expanded) { $full } elseif ($wounded) { $damage } elseif ($existingOnly) { $main } else { $module }
    $jujuyPlan = if ($expanded) { $planA } elseif ($wounded) { $planD } elseif ($existingOnly) { $noExpansion } else { $planC }
    [decimal[]]$placedByYear = [decimal[]]::new(10)
    [decimal]$stage2Spend = 0; [decimal]$starterSpend = 0; [decimal]$saltaSpend = 0
    [decimal]$saltaPlaced = 0; [decimal]$jujuyPlaced = 0
    [decimal]$thirdMine = $initialMineDebt; [decimal]$thirdSalta = 0; [decimal]$thirdHq = $hqFacility
    [decimal]$minCash = $openOperatingCash
    [decimal]$wcLegacy = $openExarNetWC; [decimal]$wcSalta = 0; [decimal]$wcHq = $openHqNetWC
    [decimal]$plant = $openPpe; [decimal]$otherAsset = $openOtherOperating
    [decimal]$commonBook = $capital-$thirdMine-$thirdHq-$partnerDebt
    [decimal]$nOLegacy=0; [decimal]$nONew=0; [decimal]$nOSalta=0
    [decimal]$inflation=1; [decimal]$pv=0
    $forecastRows = [Collections.Generic.List[object]]::new()
    $ratio = $null

    for ($i=0;$i -lt 10;$i++) {
        $y=$i+1
        $inflation *= 1+$g
        $df *= 1+$rate
        [decimal]$exarKt=[decimal]$mineTonnage[$i]
        [decimal]$legacyKt = if ($wounded) { $exarKt } else { $main[$i] }
        [decimal]$newKt = $exarKt-$legacyKt
        [decimal]$ppgKt = if ($saltaActive) { $ppg[$i] } else { 0 }
        [decimal]$real = $commonPrice[$i]
        if ($stage -ge 5 -and $y -eq 1) {
            $legacyKt=$firstSalesUnits
            $real=$firstSalesPrice
        }
        [decimal]$price = $real*$inflation
        $salesLegacy=$legacyKt*$price/1000
        $salesNew=$newKt*$price/1000
        $salesSalta=$ppgKt*$price/1000
        $salesMine=$salesLegacy+$salesNew
        $revenue=$exar*$salesMine+$salta*$salesSalta

        [decimal]$legacyVar=3790*[decimal]$legacyCostIndex[$i]
        [decimal]$legacyFix=80
        [decimal]$legacyKeep=29
        if ($wounded -and $y -ge 2) { $legacyVar*=[decimal]'1.22'; $legacyFix+=5; $legacyKeep=32 }
        $priceBand=[math]::Min([decimal]1,(Pos (($real-8000)/9580)))
        $legacyCharge=[decimal]'.029'+[decimal]'.024' * $priceBand
        $costLegacy=($legacyKt*$legacyVar/1000+$legacyFix)*$inflation+$salesLegacy*$legacyCharge
        [decimal]$costNew=0
        if ($newKt -gt 0) {
            [decimal]$modeledPlant=10
            if ($expanded -and $y -ge 6) { $modeledPlant=[math]::Min([decimal]45,$newKt+3) }
            $costNew=($newKt*[decimal]'3.35'+$modeledPlant*[decimal]'1.8')*$inflation+[decimal]'.025'*$salesNew
        }
        [decimal]$costSalta=0
        if ($ppgKt -gt 0) { $costSalta=($ppgKt*[decimal]'3.5'+75)*$inflation+[decimal]'.025'*$salesSalta }

        [decimal]$exarGrowth=[decimal]$jujuyPlan[$i]*$inflation
        [decimal]$ppgGrowth=if ($saltaActive) { [decimal]$planB[$i]*$inflation } else { 0 }
        $oldSpend=$stage2Spend; $oldPpgSpend=$saltaSpend
        $stage2Spend+=$exarGrowth
        $saltaSpend+=$ppgGrowth
        if (-not $wounded -and -not $existingOnly) { $starterSpend+=[decimal]$planC[$i]*$inflation }
        [decimal]$legacyDA=$legacyKt*[decimal]'1.6'*$inflation
        [decimal]$newDA=0; [decimal]$ppgDA=0; [decimal]$taxDA=0
        if ($newKt -gt 0) {
            if ($bookFixed) {
                # The starter is commissioned separately. The larger phase releases incurred
                # commercial CIP in line with the commissioned design fraction.
                $ready=$starterSpend+($stage2Spend-$starterSpend)*[decimal]$equivalentCommercialPlaced[$i]/35
                $addition=$ready-$jujuyPlaced
                $placedByYear[$i]=$addition
                $newDA=($jujuyPlaced+$addition/2)/$bookYears
                $jujuyPlaced=$ready
                if ($taxFixed) { $taxDA=(DepreciationAtAge $placedByYear $y).Tax }
            } else { $newDA=($oldSpend+$exarGrowth/2)/$bookYears }
        }
        if ($ppgKt -gt 0) {
            if ($bookFixed) {
                $ppgDA=($saltaPlaced+($saltaSpend-$saltaPlaced)/2)/$bookYears
                $saltaPlaced=$saltaSpend
            } else { $ppgDA=($oldPpgSpend+$ppgGrowth/2)/$bookYears }
        }
        $hqDA=[decimal]'.5'*$inflation
        $hqCap=$hqDA
        $legacyProfit=$salesLegacy-$costLegacy-$legacyDA
        $newProfit=$salesNew-$costNew-$newDA
        $saltaProfit=$salesSalta-$costSalta-$ppgDA
        $hqProfit=-[decimal]37*$inflation
        [decimal]$newKeep=$newKt*[decimal]'.6'
        if ($expanded -and $sustainingFixed) {
            $commercial=Pos ($newKt-10)
            $newKeep=($newKt-$commercial)*[decimal]'.6'+$commercial*$commercialSustainingPerTon/1000
        }
        $exarCapex=($legacyKeep+$newKeep)*$inflation+$exarGrowth
        $saltaCapex=$ppgKt*[decimal]'.5'*$inflation+$ppgGrowth
        $nextWcMine=[decimal]'.28'*$salesMine
        $nextWcSalta=[decimal]'.24'*$salesSalta
        if ($saltaActive -and $y -eq 6) { $nextWcSalta=12*$inflation }
        $nextWcHq=$openHqNetWC*$inflation
        if ($mode -eq 'Hold' -and $y -ge 9) {
            $legacyProfit=$ratio.LegacyEbit*$salesLegacy
            $newProfit=$ratio.NewEbit*$salesNew
            $saltaProfit=$ratio.PpgEbit*$salesSalta
            $hqProfit=$ratio.HqEbit*$revenue
            $legacyDA=$ratio.LegacyDa*$salesLegacy
            $newDA=$ratio.NewDa*$salesNew
            $ppgDA=$ratio.PpgDa*$salesSalta
            $hqDA=$ratio.HqDa*$revenue
            $exarCapex=$ratio.MineCapex*$salesMine
            $saltaCapex=$ratio.PpgCapex*$salesSalta
            $hqCap=$ratio.HqCapex*$revenue
            $nextWcMine=$ratio.MineWc*$salesMine
            $nextWcSalta=$ratio.PpgWc*$salesSalta
            $nextWcHq=$ratio.HqWc*$revenue
        }
        if ($y -eq 8) {
            $nDenom=[math]::Max([decimal]1,$salesNew)
            $sDenom=[math]::Max([decimal]1,$salesSalta)
            $ratio=@{
              LegacyEbit=$legacyProfit/$salesLegacy; NewEbit=$newProfit/$nDenom; PpgEbit=$saltaProfit/$sDenom; HqEbit=$hqProfit/$revenue
              LegacyDa=$legacyDA/$salesLegacy; NewDa=$newDA/$nDenom; PpgDa=$ppgDA/$sDenom; HqDa=$hqDA/$revenue
              MineCapex=$exarCapex/$salesMine; PpgCapex=$saltaCapex/$sDenom; HqCapex=$hqCap/$revenue
              MineWc=$nextWcMine/$salesMine; PpgWc=$nextWcSalta/$sDenom; HqWc=$nextWcHq/$revenue
            }
        }
        $grossMineInt=$thirdMine/$exar*[decimal]'.065'+$grossPartnerInterest
        $ppgInt=$thirdSalta*[decimal]'.085'
        $hqCoupon=if ($y -le 6) { [decimal]'.04' } else { [decimal]'.06' }
        $hqInt=$thirdHq*$hqCoupon
        if ($y -eq 1) { $hqInt+=[decimal]'58.75'*[decimal]'.0175'*42/365 }
        $legacyFraction=$salesLegacy/$salesMine
        $taxMarginNew=$newProfit-$grossMineInt*(1-$legacyFraction)
        if ($taxFixed) { $taxMarginNew+=$newDA-$taxDA }
        $tl=Tax ($legacyProfit-$legacyFraction*$grossMineInt) ([decimal]'.35') $nOLegacy
        $tn=Tax $taxMarginNew ([decimal]'.25') $nONew
        $ts=Tax ($saltaProfit-$ppgInt/$salta) ([decimal]'.25') $nOSalta
        $nOLegacy=$tl.Carry; $nONew=$tn.Carry; $nOSalta=$ts.Carry
        $hqTax=(Pos ($hqProfit-$hqInt+$parentPartnerInterest))*[decimal]'.12'
        $mineAndSaltaPost=$exar*($legacyProfit+$newProfit-$grossMineInt-$tl.Pay-$tn.Pay)+$salta*($saltaProfit-$ts.Pay)-$ppgInt
        $remittance=(Pos $mineAndSaltaPost)*[decimal]'.035'
        $taxTotal=$exar*($tl.Pay+$tn.Pay)+$salta*$ts.Pay+$hqTax+$remittance
        $financingCost=$exar*$grossMineInt+$ppgInt+$hqInt-$parentPartnerInterest
        $ebit=$exar*($legacyProfit+$newProfit)+$salta*$saltaProfit+$hqProfit
        $ni=$ebit-$financingCost-$taxTotal
        $operatingTax=$exar*((Pos $legacyProfit)*[decimal]'.35'+(Pos $newProfit)*[decimal]'.25')+$salta*(Pos $saltaProfit)*[decimal]'.25'
        $nopat=$ebit-$operatingTax

        $dMineWC=$exar*($nextWcMine-$wcLegacy)
        $dPpgWC=$salta*($nextWcSalta-$wcSalta)
        $dHqWC=$nextWcHq-$wcHq
        $wcUse=$dMineWC+$dPpgWC+$dHqWC
        $nextOpCash=$openOperatingCash*$inflation
        $fundExtra=[decimal]0
        if (-not $wounded) { $fundExtra=($support-$exar)*$exarGrowth*(1-$fundRatio) }
        $investOther=$nextOpCash-$minCash+$fundExtra
        $da=$exar*($legacyDA+$newDA)+$salta*$ppgDA+$hqDA
        $capex=$exar*$exarCapex+$salta*$saltaCapex+$hqCap
        $debtMineDelta=[math]::Max(-$thirdMine,$fundRatio*($exar*($exarCapex-$legacyDA-$newDA)+$dMineWC))
        $debtPpgDelta=[math]::Max(-$thirdSalta,$fundRatio*($salta*($saltaCapex-$ppgDA)+$dPpgWC))
        $debtHqDelta=[math]::Max(-$thirdHq,$fundRatio*($hqCap-$hqDA+$dHqWC+$investOther))
        $borrow=$debtMineDelta+$debtPpgDelta+$debtHqDelta
        $owner=$ni+$da-$capex-$wcUse-$investOther+$borrow
        $pv+=$owner/$df
        $plant+=$capex-$da
        $otherAsset+=$fundExtra
        $minCash=$nextOpCash
        $wcLegacy=$nextWcMine; $wcSalta=$nextWcSalta; $wcHq=$nextWcHq
        $netWC=$exar*$wcLegacy+$salta*$wcSalta+$wcHq
        $thirdMine+=$debtMineDelta; $thirdSalta+=$debtPpgDelta; $thirdHq+=$debtHqDelta
        $debt=$thirdMine+$thirdSalta+$thirdHq+$partnerDebt
        $commonBook+=$ni-$owner
        $balance=$plant+$netWC+$otherAsset+$minCash-$debt-$commonBook
        if ([math]::Abs($balance) -gt [decimal]'.0000001') { throw "Opening-financing and operating roll mismatch: $id/$y/$mode ($balance)" }
        $forecastRows.Add([pscustomobject]@{
          Id=$id; P=$y; ExarKt=$legacyKt+$newKt; PpgKt=$ppgKt; Revenue=$revenue; RealRevenue=$revenue/$inflation
          EBIT=$ebit; Margin=$ebit/$revenue; NetIncome=$ni; Tax=$taxTotal; Interest=$financingCost
          DA=$da; Capex=$capex; DeltaWC=$wcUse; OtherInvestment=$investOther; Borrowing=$borrow; Owner=$owner; Pv=$owner/$df
          PPandE=$plant; WC=$netWC; OtherAssets=$otherAsset; Cash=$minCash; Debt=$debt; BookEquity=$commonBook; Balance=$balance
          ExarPlaced=$jujuyPlaced; ExarBookDA=$newDA; ExarTaxDA=$taxDA; ExarNewTax=$tn.Pay; LegacyEbit=$legacyProfit; NewEbit=$newProfit; PpgEbit=$saltaProfit
        })
    }

    [decimal]$R=if ($wounded) { $rate } else { [decimal]'.12' }
    $grow=1+$g
    $postMineInterest=$thirdMine/$exar*[decimal]'.065'+$grossPartnerInterest
    $postSaltaInterest=$thirdSalta*[decimal]'.085'
    $postHqInterest=$thirdHq*[decimal]'.06'
    $legacyTerminalBase=$grow*$legacyProfit-$postMineInterest*$legacyFraction
    $newTerminalBase=$grow*$newProfit-$postMineInterest*(1-$legacyFraction)
    $saltaTerminalBase=$grow*$saltaProfit-$postSaltaInterest/$salta
    $hqTerminalBase=$grow*$hqProfit-$postHqInterest+$parentPartnerInterest
    $normalNewTax=(Pos $newTerminalBase)*[decimal]'.25'
    $projectTerminalNet=$exar*($legacyTerminalBase+$newTerminalBase-(Pos $legacyTerminalBase)*[decimal]'.35'-$normalNewTax)+$salta*($saltaTerminalBase-(Pos $saltaTerminalBase)*[decimal]'.25')
    $terminalNet=$projectTerminalNet+$hqTerminalBase-(Pos $hqTerminalBase)*[decimal]'.12'-(Pos $projectTerminalNet)*[decimal]'.035'
    $terminalNOPAT=$nopat*$grow
    $terminalNetInvestment=$terminalNOPAT*$g/$R
    $terminalOwner=$terminalNet-(1-$fundRatio)*$terminalNetInvestment
    $pvContinuation=$terminalOwner/($rate-$g)/$df
    [decimal]$taxTimingPV=0

    if ($taxFixed -and -not $wounded) {
        # Replace normalized book tax deductions for already-built assets only.
        # Keep normal terminal NOPAT and replacement reinvestment unchanged.
        [decimal]$tailDiscount=$df
        [decimal]$tailGrowth=1
        for ($y=11;$y -le 35;$y++) {
            $tailDiscount*=1+$rate
            $dt=DepreciationAtAge $placedByYear $y
            $actualTax=Tax ($newTerminalBase*$tailGrowth+$dt.Book-$dt.Tax) ([decimal]'.25') $nONew
            $nONew=$actualTax.Carry
            $difference=($normalNewTax*$tailGrowth-$actualTax.Pay)*$exar
            $originalProjectNet=$projectTerminalNet*$tailGrowth
            $remittanceDifference=((Pos ($originalProjectNet+$difference))-(Pos $originalProjectNet))*[decimal]'.035'
            $taxTimingPV+=($difference-$remittanceDifference)/$tailDiscount
            $tailGrowth*=$grow
        }
    }
    $allPv=$pv+$pvContinuation+$taxTimingPV+$extraCash
    [pscustomobject]@{
      Id=$id; Full=$allPv/$shares; Common=(Pos $allPv)/$shares; AnnualPV=$pv; TerminalPV=$pvContinuation+$taxTimingPV
      Cash=$extraCash; TerminalCash=$terminalOwner; NOPAT=$terminalNOPAT; Investment=$terminalNetInvestment; EndTaxTail=$taxTimingPV
      Rows=$forecastRows.ToArray(); Claim=0
    }
}

function Weighted($cases,$weights) {
    [decimal]$result=0
    foreach ($key in $weights.Keys) { $result+=$cases[$key].Common*$weights[$key] }
    return $result
}
$stages = @{}
foreach ($stage in 0..6) {
    $computed = [ordered]@{}
    foreach ($id in $names.Keys) {
        if ($id -eq 'F' -and $stage -lt 4) { continue }
        if ($id -eq 'G' -and $stage -lt 6) { continue }
        $computed[$id]=Forecast $id $r $stage 'Base'
    }
    $weights=if ($stage -lt 4) { $pBefore } elseif ($stage -lt 6) { $pAfter } else { $pFinal }
    $stages[$stage]=[pscustomobject]@{Cases=$computed;Weights=$weights;Weighted=(Weighted $computed $weights)}
}
# File-based prior schedules are now only comparators.
$prior=Import-Csv (Join-Path $PSScriptRoot '02-model-final-summary.csv')
$checks=foreach($old in $prior) {
    $new=$stages[0].Cases[$old.ID]
    $difference=$new.Full-[decimal]$old.Raw
    if ([math]::Abs($difference) -gt [decimal]'.0000001') { throw "Independent baseline $($old.ID) differs: $difference" }
    if ($old.ID -ne 'E') {
        $oldRows=Import-Csv (Join-Path $PSScriptRoot "02-model-final-$($old.ID).csv")
        for ($i=0;$i -lt 10;$i++) {
            $line=$new.Rows[$i]
            foreach ($check in @(@('Revenue','Revenue'),@('NetIncome','NetIncome'),@('Owner','OwnerCash'),@('PPandE','Fixed'),@('Debt','Debt'),@('BookEquity','Equity'))) {
                if ([math]::Abs([decimal]$line.($check[0])-[decimal]$oldRows[$i].($check[1])) -gt [decimal]'.0000001') {
                    throw "Yearly independent baseline mismatch $($old.ID): P$($i+1) $($check[0])"
                }
            }
        }
        if ([math]::Abs($new.Investment-[decimal]$old.TerminalInvestment) -gt [decimal]'.0000001') { throw 'Terminal reinvestment mismatch' }
    }
    [pscustomobject]@{ID=$old.ID;Reported=[decimal]$old.Raw;Recomputed=$new.Full;Difference=$difference}
}
$final=$stages[6]
foreach($id in $names.Keys) {
    $case=$final.Cases[$id]
    if ($id -eq 'E') { continue }
    [decimal]$k=1
    [decimal]$pvs=0
    foreach($row in $case.Rows) {
        $k*=1+$r
        $cashCheck=$row.EBIT-$row.Interest-$row.Tax+$row.DA-$row.Capex-$row.DeltaWC-$row.OtherInvestment+$row.Borrowing
        $assetCheck=$row.PPandE+$row.WC+$row.OtherAssets+$row.Cash
        if ([math]::Abs($cashCheck-$row.Owner) -gt [decimal]'.0000001' -or [math]::Abs($assetCheck-$row.Debt-$row.BookEquity) -gt [decimal]'.0000001') {
            throw "Cash-flow or balance-sheet recheck failed for $id period $($row.P)"
        }
        $pvs+=$cashCheck/$k
    }
    [decimal]$rr=if ($id -eq 'D') {$r} else {[decimal]'.12'}
    $continuation=$case.TerminalCash/($r-$g)/$k+$case.EndTaxTail
    $shareCheck=($pvs+$continuation+$case.Cash)/$shares
    if ([math]::Abs($case.Investment-$g/$rr*$case.NOPAT) -gt [decimal]'.0000001' -or [math]::Abs($shareCheck-$case.Full) -gt [decimal]'.0000001') {
        throw "Terminal reinvestment or per-share recheck failed for $id"
    }
}
$visible=foreach($id in $names.Keys) {
    $modeled=$final.Cases[$id]
    [pscustomobject][ordered]@{
      ID=$id; Name=$names[$id]; Probability=$pFinal[$id]; Value=[math]::Round($modeled.Common,2); Raw=$modeled.Full
      AnnualPV=$modeled.AnnualPV; TerminalPV=$modeled.TerminalPV; EndTaxTail=$modeled.EndTaxTail
      TerminalCash=$modeled.TerminalCash; NOPAT=$modeled.NOPAT; Investment=$modeled.Investment
      Minus=(Forecast $id ($r-[decimal]'.01') 6 'Base').Common; Plus=(Forecast $id ($r+[decimal]'.01') 6 'Base').Common
      NoDebt=(Forecast $id $r 6 'NoDebt').Common; Hold=(Forecast $id $r 6 'Hold').Common
    }
}
$log=foreach($step in 1..6) {
    foreach($id in $names.Keys) {
        $earlier=$stages[$step-1]
        $newer=$stages[$step]
        if (-not $newer.Cases.Contains($id)) { continue }
        $after=$newer.Cases[$id].Common
        $before=if ($earlier.Cases.Contains($id)) { $earlier.Cases[$id].Common } else { [decimal]0 }
        [decimal]$oldP=$earlier.Weights[$id]
        [decimal]$newP=$newer.Weights[$id]
        $rawBefore=if ($earlier.Cases.Contains($id)) { $earlier.Cases[$id].Full } else { [decimal]0 }
        if ([math]::Abs($newer.Cases[$id].Full-$rawBefore) -lt [decimal]'.00000001' -and $oldP -eq $newP) { continue }
        [pscustomobject]@{Finding="F$step";ID=$id;BeforeP=$oldP;AfterP=$newP;BeforeValue=[math]::Round($before,2);AfterValue=[math]::Round($after,2);Delta=$after-$before}
    }
}
[decimal]$pSum=0; [decimal]$fromPrinted=0
foreach($row in $visible) { $pSum+=$row.Probability; $fromPrinted+=$row.Probability*$row.Value }
$visibleRounded=[math]::Round($fromPrinted,2)
if ([math]::Abs($pSum-1) -gt [decimal]'.000000001' -or $visibleRounded -ne [math]::Round($final.Weighted,2)) { throw 'Printed probability or cent reconciliation failed' }
$invariant=[Globalization.CultureInfo]::InvariantCulture
$jsonObjects=foreach($row in $visible) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $row.Name -Compress),$row.Probability.ToString('F2',$invariant),$row.Value.ToString('F2',$invariant)
}
$json="[`n"+($jsonObjects -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $visible.Count) { throw 'JSON count mismatch' }
for($i=0;$i -lt $parsed.Count;$i++) {
    $item=$parsed[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -cne $visible[$i].Name -or [decimal]$item.probability -ne $visible[$i].Probability -or [decimal]$item.fair_value -ne $visible[$i].Value) { throw 'JSON does not match the final table' }
    [decimal]$p=$visible[$i].Probability
    if ($p -lt 0 -or $p -gt 1 -or ($p -ge [decimal]'.10' -and $p % [decimal]'.05' -ne 0) -or $p % [decimal]'.01' -ne 0) { throw 'Probability step does not meet the rules' }
}
'First period {0:F8} kt of production and {1:F8} kt of sales at {2:F8}/t. Opening capital {3:F8}; L {4:P8}; excess {5:F6}' -f $firstUnits,$firstSalesUnits,$firstSalesPrice,$capital,$debtShare,$extraCash
$checks | Format-Table ID,@{Name='Reported';Expression={'{0:F8}' -f $_.Reported}},@{Name='Recomputed';Expression={'{0:F8}' -f $_.Recomputed}} -AutoSize
foreach ($stage in 0..6) {
    $effect=if ($stage -eq 0) { 0 } else { $stages[$stage].Weighted-$stages[$stage-1].Weighted }
    'Stage {0} weighted {1:F8}; signed move {2:F8}' -f $stage,$stages[$stage].Weighted,$effect
}
$visible | Format-Table ID,Probability,Value,@{Name='Raw';Expression={'{0:F5}' -f $_.Raw}},@{Name='Tax tail';Expression={'{0:F3}' -f $_.EndTaxTail}},@{Name='r-';Expression={'{0:F2}' -f $_.Minus}},@{Name='r+';Expression={'{0:F2}' -f $_.Plus}},@{Name='No debt';Expression={'{0:F2}' -f $_.NoDebt}},@{Name='Hold';Expression={'{0:F2}' -f $_.Hold}} -AutoSize
$log | Format-Table Finding,ID,BeforeP,AfterP,BeforeValue,AfterValue -AutoSize
"Printed weighted fair value: $visibleRounded; p sum $pSum"
$json
if (-not $NoFiles) {
    $prefix=Join-Path $PSScriptRoot '03-refute'
    $checks | Export-Csv "$prefix-baseline.csv" -NoTypeInformation
    $visible | Export-Csv "$prefix-final.csv" -NoTypeInformation
    $log | Export-Csv "$prefix-changes.csv" -NoTypeInformation
    $json | Set-Content "$prefix-outcomes.json" -Encoding UTF8
    foreach($item in $visible) {
        if ($item.ID -eq 'E') { continue }
        $final.Cases[$item.ID].Rows | Export-Csv "$prefix-$($item.ID).csv" -NoTypeInformation
    }
    $stageAudit = foreach($stage in 0..6) {
        foreach($key in $stages[$stage].Cases.Keys) {
            $case=$stages[$stage].Cases[$key]
            [pscustomobject]@{Stage=$stage;Id=$key;P=$stages[$stage].Weights[$key];Value=$case.Common;Raw=$case.Full;Weighted=$stages[$stage].Weighted}
        }
    }
    $stageAudit | Export-Csv "$prefix-stage-audit.csv" -NoTypeInformation
}
