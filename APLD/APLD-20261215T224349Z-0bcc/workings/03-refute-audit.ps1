param([switch]$Schedules,[switch]$FunctionsOnly)
$ErrorActionPreference = 'Stop'

# Load only the existing numerical-driver declarations. All valuation and accounting
# operations below are independent of the prior script's Get-Value and schedule output.
$model = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$driverStart = $model.IndexOf('# USD millions')
$driverEnd = $model.IndexOf('# Pre-registered ranges.')
. ([scriptblock]::Create($model.Substring($driverStart,$driverEnd-$driverStart)))

# Source-verified amounts in USD millions, period-end timing and fixed probabilities.
[decimal]$publishedR = [decimal]0.0484 + [decimal]0.0462
[decimal]$grossShares = ([decimal]321551578+7767668+7475000+28091029)/1000000
[decimal]$financingDebt = [decimal]6721.605+[decimal]45.947
[decimal]$fundingBase = $financingDebt+[decimal]1608.156+[decimal]2192.175-[decimal]7.8
$debtFraction = $financingDebt/$fundingBase
[decimal]$terminalGrowth=.03
[decimal]$taxRate=.245
[decimal]$unitBuild=12.15
[decimal]$facilityDepRate=.0465
[decimal]$incrementalRent=1.60
[decimal]$contractDebt=1490
[decimal]$parentPreferredStated=75998/1000
[decimal]$parentSeriesG=14750/1000
[decimal]$escrowCashPrice=[decimal]989*[decimal]0.95607+[decimal]500*[decimal]0.96607
[decimal]$escrowTermFraction=[decimal]225/360
if (([decimal]121 / ([decimal]1.1*[decimal]1.1)) -ne 100) { throw 'Known-value test failed.' }

function OverlapDays([datetime]$yearStart,[datetime]$yearEnd,[datetime]$start) {
    if ($start -le $yearStart) { return ($yearEnd-$yearStart).Days }
    if ($start -ge $yearEnd) { return 0 }
    ($yearEnd-$start).Days
}
function PreferredRateOn([datetime]$date) {
    if ($date -lt [datetime]'2030-10-07') { return [decimal]0.1275 }
    if ($date -lt [datetime]'2031-10-07') { return [decimal]0.13625 }
    return [decimal]0.145
}
function AccruedPreferred([datetime]$start,[datetime]$end,[decimal]$balance,[bool]$isCash) {
    # Daily simple accrual between semiannual compounding points. An annual fiscal
    # interval is partitioned at its half-year point and the two contractual step dates.
    $half=$start.AddMonths(6)
    $splitDates=@($start,$half,$end)
    foreach($date in @([datetime]'2030-10-07',[datetime]'2031-10-07')) {
        if($date -gt $start -and $date -lt $end) { $splitDates+= $date }
    }
    $splitDates=@($splitDates | Sort-Object)
    [decimal]$first=0; [decimal]$second=0
    $totalDays=[decimal]($end-$start).Days
    for($k=0;$k -lt $splitDates.Count-1;$k++) {
        $on=$splitDates[$k]
        $amount=(PreferredRateOn $on)*[decimal]($splitDates[$k+1]-$on).Days/$totalDays
        if($on -lt $half) { $first+=$amount } else { $second+=$amount }
    }
    if($isCash) { return $balance*($first+$second) }
    $balance*((1+$first)*(1+$second)-1)
}

function Invoke-Audit([string]$id,[int]$stage,[decimal]$r,[string]$variant='base') {
    # Stages 1-7 apply specific corrections in finding order.
    $p=$plans[$id]
    $denom=[decimal]364.894246
    if($stage -ge 5) { $denom=$grossShares }
    if($id -eq 'E') {
        [decimal]$gross=8350
        $securityResidual=$gross-650-510-7685
        $parentGuaranty=[decimal][math]::Min([decimal]350,[decimal][math]::Max([decimal]0,-$securityResidual))
        $liquidation=[decimal][math]::Max([decimal]0,$securityResidual-2350)+165+[decimal]7.8-625-76-$parentGuaranty
        $raw=$liquidation/((1+$r)*(1+$r)*$denom)
        return [pscustomobject]@{Id=$id; Raw=$raw; Fair=0; PV=0; PVTV=0; Years=@()}
    }

    [decimal]$debtBalance=$financingDebt+$contractDebt
    [decimal]$assetBalance=[decimal]6330.411+[decimal]109.887+[decimal]560.523+2050-125
    [decimal]$workingBalance=20-[decimal]328.2
    [decimal]$siteReserve=2100
    [decimal]$ventureBalance=220
    [decimal]$otherBalance=260+55+$siteReserve+245+$ventureBalance
    [decimal]$fundPreferred=2070
    [decimal]$parentPreferred=86.3
    if($stage -ge 7) { $parentPreferred=$parentPreferredStated }
    [decimal]$minorityBook=158.684
    [decimal]$commonBook=$assetBalance+$workingBalance+$otherBalance-$debtBalance-$fundPreferred-$parentPreferred-$minorityBook
    [decimal]$availableNOL=250
    [decimal]$blockedInterest=0
    [decimal]$previousExtra=0
    [decimal]$disc=1
    [decimal]$pv=0
    [decimal]$cloudDebt=48.320
    [decimal]$cloudPrepayOld=328.2
    [decimal]$cloudCashOld=245
    [decimal]$oldDirectRevenue=74
    $result=@(for($year=1;$year -le $p.Horizon;$year++) {
        $index=$year-1
        $date1=$valuationDate.AddYears($index)
        $date2=$valuationDate.AddYears($year)
        $totalDays=[decimal]($date2-$date1).Days
        $newMW=[decimal]$p.Add[$index]
        $midpoint=$date1.AddDays([int]($totalDays/2))
        $newBillable=$previousExtra+$newMW*(OverlapDays $date1 $date2 $midpoint)/$totalDays
        $merchantRevenue=$newBillable*($incrementalRent+[decimal]0.022*$index)
        $previousExtra+=$newMW
        [decimal]$contractRevenue=0
        [decimal]$contractBillable=0
        [decimal]$stubRent=0
        foreach($row in $cohorts) {
            $campus,$capacity,$ordinary,$adverse,$initialRent=$row
            $begin=[datetime]$ordinary
            if($id -eq 'D') { $begin=[datetime]$adverse }
            [decimal]$occupied=1
            [decimal]$priceFraction=1
            if($id -eq 'C' -and $campus.StartsWith('PF1')) {
                $occupied=[decimal](@(1,.83,.62,.74,.85,.94,.97,1,1,1)[$index])
                $priceFraction=[decimal](@(1,.89,.81,.82,.85,.88,.90,.91,.92,.93)[$index])
            }
            if($year -gt 13) {
                $life=15
                if($campus.StartsWith('New')) { $life=18 }
                $expires=$begin.AddYears($life)
                if($expires -ge $date1 -and $expires -lt $date2) { $occupied*=[decimal]0.90 }
                elseif($expires -lt $date1) { $occupied*=[decimal]0.97 }
            }
            $billing=[decimal]$capacity*$occupied*(OverlapDays $date1 $date2 $begin)/$totalDays
            $rate=[decimal]$initialRent*$priceFraction*(1+[decimal]0.009*$index)
            if($year -gt 10) { $rate += [decimal]$initialRent*$priceFraction*[decimal]0.010*($year-10) }
            $contractRevenue+=$billing*$rate
            $contractBillable+=$billing
            if($year -eq 1) {
                $stubRent+=[decimal]$capacity*$occupied*(OverlapDays $date1 ([datetime]'2027-06-01') $begin)/$totalDays*[decimal]$initialRent*$priceFraction
            }
        }
        $billable=$contractBillable+$newBillable
        $rental=$contractRevenue+$merchantRevenue
        $variable=$rental*[decimal]0.053
        $fitOut=[decimal]$p.Fit[$index]
        [decimal]$utilization=@(1,.96,.92,.87,.85,.82,.79,.76,.73,.70)[[math]::Min(9,$index)]
        $legacy=[decimal]286*8760*[decimal]0.90*$utilization*[decimal]0.068/1000
        if($id -in 'C','D' -and $year -le 5) { $legacy*=[decimal]0.95 }
        $cloud=[decimal]78+[decimal]$cloudMW[$index]*[decimal]19.4
        $ventureGross=1250*[decimal]$jvVolumeFraction[$index]
        $ventureContribution=0
        if($year -eq 1) { $ventureContribution=170 }
        $ventureIncome=$ventureGross*[decimal]0.055
        $ventureDistribution=$ventureGross*[decimal]0.08
        if($ventureBalance+$ventureContribution+$ventureIncome -lt $ventureDistribution) {
            $ventureIncome=$ventureDistribution-$ventureBalance-$ventureContribution
        }
        $ventureChange=$ventureContribution+$ventureIncome-$ventureDistribution
        $ventureBalance+=$ventureChange
        $sales=$rental+$variable+$fitOut+$legacy+$cloud
        [decimal]$fade=0
        if($year -gt $p.Fade) { $fade=[decimal]($year-$p.Fade)/[decimal]($p.Horizon-$p.Fade) }
        [decimal]$shock=0
        if($year -le $p.SiteShock.Count) { $shock=[decimal]$p.SiteShock[$index] }
        $propertyExpense=$rental*([decimal]0.155+[decimal]0.025*$fade)+$shock
        $serviceExpense=$fitOut*[decimal]0.95+$variable*[decimal]0.98
        $legacyExpense=$legacy*([decimal]0.62+[decimal]0.07*(1-$utilization))
        $computeExpense=$cloud*[decimal]0.48
        $salaryAndAdmin=95+$sales*[decimal]0.019
        $compensation=30+[decimal]55/(1+$year)+$sales*[decimal]0.013
        $facilityDep=$billable*$unitBuild*$facilityDepRate+20
        $gpuDep=[decimal]$cloudDepreciation[$index]
        $dep=$facilityDep+$gpuDep
        $ebit=$sales-$propertyExpense-$serviceExpense-$legacyExpense-$computeExpense-$salaryAndAdmin-$compensation-$dep
        $maturation=[decimal][math]::Min([decimal]1,[decimal]$index/14)
        if($stage -eq 0) { $maturation=[decimal][math]::Min(1,$index/[decimal]14) }
        $maintenance=$facilityDep*([decimal]0.32+[decimal]0.25*$maturation)
        $prebuild=$newMW
        if($year -lt $p.Add.Count) { $prebuild=$newMW*[decimal]0.42+[decimal]$p.Add[$year]*[decimal]0.58 }
        $physicalBuild=$prebuild*$unitBuild
        if($year -le 5) { $physicalBuild=([decimal]$p.Build[$index]-$prebuild*[decimal]11.8)*$unitBuild/[decimal]11.8+$prebuild*$unitBuild }
        elseif($id -eq 'D' -and $year -le 8) { $physicalBuild+=@([decimal]1250,860,750)[$year-6]*$unitBuild/[decimal]11.8 }
        $gpuCapex=[decimal]$cloudEquipmentCapex[$index]
        if($stage -ge 6 -and $year -eq 1) { $gpuCapex=[decimal]2300*([datetime]'2027-08-31'-[datetime]'2026-12-15').Days/365 }
        $capex=$physicalBuild+$maintenance+$gpuCapex
        $newWorking=$sales*[decimal]0.038
        [decimal]$cloudPrepay=0
        if($year -le 4) {
            $cloudPrepay=[decimal]$cloudPrepayOutstanding[$index]
            $newWorking-=$cloudPrepay
        }
        $changeWorking=$newWorking-$workingBalance
        $nextReserve=$rental*[decimal]0.055
        if($year -le 5) { $nextReserve=1000*[decimal]$p.Reserve[$index] }
        [decimal]$cloudCash=0
        if($year -eq 1) { $cloudCash=55 }
        $newOther=210+$sales*[decimal]0.044+$nextReserve+$ventureBalance+$cloudCash
        $changeOther=$newOther-$otherBalance
        if($fade -gt 0 -and $variant -ne 'freeze') {
            $netCapital=$capex-$dep+$changeWorking+$changeOther
            $steady=$terminalGrowth/$publishedR*$ebit*(1-$taxRate)
            $capex+=($steady-$netCapital)*$fade*$fade
        }
        if($year -eq $p.Fade) {
            $holdOp=$ebit/$sales; $holdDA=$dep/$sales; $holdCapex=$capex/$sales; $holdWC=$newWorking/$sales
        }
        if($year -gt $p.Fade -and $variant -eq 'freeze') {
            $ebit=$sales*$holdOp; $dep=$sales*$holdDA; $capex=$sales*$holdCapex; $newWorking=$sales*$holdWC
            $changeWorking=$newWorking-$workingBalance
        }
        $groupReinvest=$capex-$dep+$changeWorking+$changeOther
        [decimal]$redeemed=0
        if($id -eq 'D' -and $year -eq 1) { $redeemed=$contractDebt }
        $financed=$groupReinvest-$ventureChange
        if($redeemed -gt 0) { $financed+=$siteReserve-$nextReserve }
        [decimal]$debtDraw=0
        if($variant -ne 'no-debt') { $debtDraw=$debtFraction*$financed }
        $debtDraw-=$redeemed
        [decimal]$coupon=.0775
        if($year -ge 5) { $coupon=.076 }
        if($id -in 'C','D' -and $year -ge 2 -and $year -le 7) { $coupon+=[decimal]0.0075 }
        $interest=$debtBalance*$coupon
        [decimal]$redemptionCashSaving=0
        if($stage -ge 3 -and $redeemed -gt 0) {
            $interest -= $contractDebt*$coupon
            $interest += $contractDebt*[decimal]0.085*$escrowTermFraction
            $redemptionCashSaving=$contractDebt-$escrowCashPrice
        }
        $interestAllowed=[math]::Min(($interest+$blockedInterest),[decimal]0.30*[math]::Max([decimal]0,($ebit+$dep)))
        $blockedInterest+=$interest-$interestAllowed
        $profitForTax=[math]::Max([decimal]0,($ebit-$interestAllowed))
        $nolUsed=[math]::Min($availableNOL,$profitForTax*[decimal]0.8)
        $availableNOL-=$nolUsed
        $cashTaxes=$taxRate*($profitForTax-$nolUsed)
        $afterTax=$ebit-$interest-$cashTaxes+$ventureIncome
        [decimal]$projectCharge=0
        [decimal]$projectPIK=0
        [decimal]$projectRepurchase=0
        [decimal]$partnerShareBuyback=0
        if($fundPreferred -gt 0) {
            $projectCharge=$fundPreferred*[decimal]0.1275
            if($stage -ge 2) { $projectCharge=AccruedPreferred $date1 $date2 $fundPreferred ($year -eq 6) }
            if($year -le 5) { $projectPIK=$projectCharge }
            if($year -eq 6) { $projectRepurchase=$fundPreferred; $partnerShareBuyback=300 }
        }
        $cloudNciIncome=[decimal]0.15*([math]::Max([decimal]0,($cloud-$computeExpense-$gpuDep-$cloud*[decimal]0.055))*(1-$taxRate)+$ventureIncome)
        [decimal]$projectNciIncome=0
        if($year -le 6) { $projectNciIncome=[decimal]0.15*[math]::Max([decimal]0,([decimal]0.43*($rental-$propertyExpense-$dep-$interest)-$projectCharge)) }
        $parentCharge=$parentPreferred*[decimal]0.09
        if($stage -ge 7 -and $year -eq 1) { $parentCharge=($parentPreferred-$parentSeriesG)*[decimal]0.09 }
        [decimal]$parentRepurchase=0
        if($year -eq 1) { $parentRepurchase=14.75 }
        if($year -eq 3) { $parentRepurchase=$parentPreferred }
        $netCommon=$afterTax-$projectCharge-$parentCharge-$cloudNciIncome-$projectNciIncome
        $nonDebtFunding=$projectPIK-$projectRepurchase-$partnerShareBuyback-$parentRepurchase
        [decimal]$cloudCashAllocation=0
        if($stage -ge 4) {
            # Minority debit embedded in NI is replaced with its share of the
            # cash flow of direct cloud and the equity-accounted investment.
            $cloudInterest=$cloudDebt*$coupon
            $cloudCashTax=[math]::Min($cashTaxes,[math]::Max([decimal]0,($cloud-$computeExpense-$gpuDep-$cloudInterest))*$taxRate)
            $cloudShareCorporate=$cloud*[decimal]0.019+$cloud*[decimal]0.013
            $cloudCashEarn=$cloud-$computeExpense-$cloudShareCorporate-$cloudInterest-$cloudCashTax
            $cloudWorkingChange=($cloud-$oldDirectRevenue)*[decimal]0.038-$cloudPrepay+$cloudPrepayOld
            $cloudCapitalChange=$gpuCapex-$gpuDep+$cloudWorkingChange+($cloudCash-$cloudCashOld)+($cloud-$oldDirectRevenue)*[decimal]0.044
            [decimal]$cloudDraw=0
            if($variant -ne 'no-debt') { $cloudDraw=$debtFraction*$cloudCapitalChange }
            $cloudDebt+=$cloudDraw
            $cloudFlow=$cloudCashEarn-$gpuCapex-$cloudWorkingChange-($cloudCash-$cloudCashOld)-($cloud-$oldDirectRevenue)*[decimal]0.044+$cloudDraw+$ventureDistribution-$ventureContribution
            # Only positive distributions are passed to minority unless a cash call
            # on them is supported. Sponsor bears remaining negative funding.
            $minorityCash=[decimal]0.15*[math]::Max([decimal]0,$cloudFlow)
            $cloudCashAllocation=$cloudNciIncome-$minorityCash
            $cloudCashOld=$cloudCash; $cloudPrepayOld=$cloudPrepay; $oldDirectRevenue=$cloud
        }
        $owner=$netCommon-$groupReinvest+$debtDraw+$nonDebtFunding+$redemptionCashSaving+$cloudCashAllocation
        $disc*=1+$r
        $periodPV=$owner/$disc
        $pv+=$periodPV
        $debtBalance+=$debtDraw
        $assetBalance+=$capex-$dep
        $workingBalance=$newWorking
        $otherBalance=$newOther
        $siteReserve=$nextReserve
        $fundPreferred+=$projectPIK-$projectRepurchase
        $parentPreferred-=$parentRepurchase
        $minorityBook+=$cloudCashAllocation
        $commonBook+=$netCommon-$owner-$partnerShareBuyback+$redemptionCashSaving
        $assets=$assetBalance+$workingBalance+$otherBalance
        $resources=$debtBalance+$fundPreferred+$parentPreferred+$minorityBook+$commonBook
        if([math]::Abs([decimal]($assets-$resources)) -gt [decimal]0.000001) { throw "Unbalanced $id / $year / $stage : $($assets-$resources); assets $assets; debt $debtBalance; pref $fundPreferred/$parentPreferred; common $commonBook; minority $minorityBook; OCF $owner; net capital $groupReinvest; common income $netCommon; net debt $debtDraw; pref flow $nonDebtFunding" }
        [pscustomobject]@{Year=$year; Revenue=$sales; Rent=$rental; EBITDA=$ebit+$dep; EBIT=$ebit; DA=$dep; SBC=$compensation; Taxes=$cashTaxes; Interest=$interest; Common=$netCommon; Invest=$groupReinvest; Capex=$capex; WCChange=$changeWorking; OtherChange=$changeOther; DebtFlow=$debtDraw; PrefFlow=$nonDebtFunding; RedCash=$redemptionCashSaving; CloudAllocation=$cloudCashAllocation; Owner=$owner; PV=$periodPV; Debt=$debtBalance; Pref=$fundPreferred+$parentPreferred; Minority=$minorityBook; CommonBook=$commonBook; Assets=$assets; CashJV=$ventureDistribution; NCI=$cloudNciIncome+$projectNciIncome; PPE=$assetBalance; WC=$workingBalance; Other=$otherBalance; Stub=$stubRent; Cloud=$cloud; CloudDebt=$cloudDebt }
    })
    $last=$result[-1]
    $terminalEBIT=$last.EBIT*(1+$terminalGrowth)
    $nopat=$terminalEBIT*(1-$taxRate)
    $terminalGrossInt=$last.Debt*[decimal]0.076
    $terminalTaxable=$terminalEBIT-[math]::Min($terminalGrossInt,[decimal]0.30*($terminalEBIT+$last.DA*(1+$terminalGrowth)))
    $terminalIncome=$terminalEBIT-$terminalGrossInt-[math]::Max([decimal]0,$terminalTaxable)*$taxRate+($last.CashJV-$last.NCI)*(1+$terminalGrowth)
    $terminalInvest=$terminalGrowth/$r*$nopat
    if($variant -eq 'freeze') { $terminalInvest=($last.Capex-$last.DA)*(1+$terminalGrowth)+$terminalGrowth*($last.WC+$last.Other) }
    [decimal]$termNetDebt=0
    if($variant -ne 'no-debt') { $termNetDebt=$debtFraction*$terminalInvest }
    if($stage -ge 4) {
        # Terminal attributable cloud owner cash: normalized mature direct run-rate
        # after tax and the same g/R reinvestment policy, plus the venture cash.
        $runRate=$last.Cloud*(1+$terminalGrowth)
        $netDirectMargin=[decimal]1-[decimal]0.48-[decimal]0.019-[decimal]0.013
        $matureCloudDep=[decimal]$cloudDepreciation[$p.Horizon-1]*(1+$terminalGrowth)
        $cloudEBIT=$runRate*$netDirectMargin-$matureCloudDep
        $cloudInterest=$last.CloudDebt*[decimal]0.076
        $directNI=($cloudEBIT-$cloudInterest)*(1-$taxRate)
        $directInv=$terminalGrowth/$r*$cloudEBIT*(1-$taxRate)
        [decimal]$directBorrow=0
        if($variant -ne 'no-debt') { $directBorrow=$debtFraction*$directInv }
        $cloudTerminal=$directNI-$directInv+$directBorrow+$last.CashJV*(1+$terminalGrowth)
        $terminalIncome+=$last.NCI*(1+$terminalGrowth)-[decimal]0.15*[math]::Max([decimal]0,$cloudTerminal)
    }
    $terminalFlow=$terminalIncome-$terminalInvest+$termNetDebt
    $discountedTerminal=$terminalFlow/($r-$terminalGrowth)/$disc
    $raw=($pv+$discountedTerminal+[decimal]7.8)/$denom
    [pscustomobject]@{Id=$id; Raw=$raw; Fair=([math]::Max([decimal]0,$raw)); PV=$pv; PVTV=$discountedTerminal; Years=$result; NOPAT=$nopat; TerminalInvest=$terminalInvest; TerminalIncome=$terminalIncome; TerminalFlow=$terminalFlow; TerminalDisc=$disc}
}

if($FunctionsOnly) { return }
$all=@{}
for($stage=0;$stage -le 7;$stage++){
    [decimal]$weighted=0
    foreach($letter in 'A','B','C','D','E'){
        $v=Invoke-Audit $letter $stage $publishedR
        $all["$stage$letter"]=$v
        $weighted += $v.Fair*[decimal]$plans[$letter].Prob
        '{0} {1} {2:F8} {3:F8} {4:F3} {5:F3}' -f $stage,$letter,$v.Fair,$v.Raw,$v.PV,$v.PVTV
    }
    'weighted {0} {1:F8}' -f $stage,$weighted
}
[decimal]$pSum=0
foreach($letter in 'A','B','C','D','E'){
    $pSum+=[decimal]$plans[$letter].Prob
    $v=$all["7$letter"]
    $low=Invoke-Audit $letter 7 ($publishedR-[decimal]0.01)
    $high=Invoke-Audit $letter 7 ($publishedR+[decimal]0.01)
    $no=Invoke-Audit $letter 7 $publishedR 'no-debt'
    $fixed=Invoke-Audit $letter 7 $publishedR 'freeze'
    'sens {0} {1:F5} {2:F5} {3:F5} {4:F5} | raw {5:F5} {6:F5} {7:F5} {8:F5}' -f $letter,$low.Fair,$high.Fair,$no.Fair,$fixed.Fair,$low.Raw,$high.Raw,$no.Raw,$fixed.Raw
    if($letter -eq 'E') { continue }
    'drivers {0} RevP1 {1:F4}, RevP2 {2:F4}, CommonP1 {3:F4}, CommonP2 {4:F4}, P5 {5:F4}, P10 {6:F4}, r*N {7:F4}, terminal NOPAT {8:F4}, terminal OCF {9:F4}, terminal NI {10:F4}, stub {11:F4}' -f $letter,$v.Years[0].Revenue,$v.Years[1].Revenue,$v.Years[0].Common,$v.Years[1].Common,$v.Years[4].Revenue,$v.Years[9].Revenue,$v.TerminalInvest,$v.NOPAT,$v.TerminalFlow,$v.TerminalIncome,$v.Years[0].Stub
    if($Schedules) {
        foreach($row in $v.Years) {
            '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F1} | {13:F1} | {14:F1} | {15:F1} |' -f $row.Year,$row.Common,$row.PrefFlow,$row.CloudAllocation,$row.Owner,$row.PV,$row.Pref,$row.Minority,$row.CommonBook,$row.Interest,$row.Taxes,$row.RedCash,$row.Capex,$row.DebtFlow,$row.Assets,$row.Debt
        }
    }
}
if([math]::Abs($pSum-1) -gt [decimal]0.000000001) { throw 'Probability check failed.' }
for($i=0;$i -lt 2;$i++) {
    [decimal]$mass=0; [decimal]$profit=0; [decimal]$revenue=0
    foreach($letter in 'A','B','C','D'){
        $prob=[decimal]$plans[$letter].Prob
        $mass+=$prob
        $revenue+=$prob*$all["7$letter"].Years[$i].Revenue
        $profit+=$prob*$all["7$letter"].Years[$i].Common
    }
    'cons model P{0} survival-normalized Rev {1:F5} NI {2:F5} EPS {3:F5}; 95-percent contribution Rev {4:F5} NI {5:F5} EPS {6:F5}' -f ($i+1),($revenue/$mass),($profit/$mass),($profit/$mass/$grossShares),$revenue,$profit,($profit/$grossShares)
}






