param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Rebuild from the source inputs. Do not load the earlier calculation or schedule.
$r = $treasuryYield + $equityRiskPremium
$g = $growthInPerpetuity
$roundingFloor = [decimal]0
$before = [decimal]77 / 92
$after = [decimal]15 / 92
$filedNineMonthPlaced = [decimal]30.650
$reportedRpo = [decimal]132.3
$reportedFirst48 = [decimal]0.74
$reportedFirst24 = [decimal]0.36
$yearOnePartial = [decimal]350 / 365
$projectLoan = [decimal]4.347
$projectCashReleased = [decimal]2
$costStep = [decimal]0.05
$openingCash = [decimal]4.184 + [decimal]2.9604 + [decimal]0.650 + [decimal]1.50 + $projectCashReleased +
    $before * ([decimal]5.50 - [decimal]11.80 - [decimal]1.10 - [decimal]0.025)
$excessAssets = [math]::Max([decimal]0, $openingCash-$minimumCash) + $unquotedStrategicSecurities
$openingDebt = [decimal]47.505 + [decimal]0.649 + $projectLoan + [decimal]1.50
$restrictedStart = [decimal]2.282 + $projectLoan - $projectCashReleased
$initialAdvances = [decimal]10.002 + [decimal]1.9 + $before*[decimal]3.8
$capitalShare = [decimal]48.154 / ([decimal]48.154 + [decimal]4.025 - ([decimal]4.184-$minimumCash) - $unquotedStrategicSecurities)
$q4Sales = [decimal]13.150 - [decimal]8.314
$q4Da = $q4Sales*(1-$q4Site-$q4Engineering-$q4Overhead-$q4SBC)-$q4EBIT
$q4Wip = [decimal]0.5
$initialWip = [decimal]9.339+$before*$q4Wip
$initialOther = [decimal]3.1+$restrictedStart+$minimumCash

function BoundLow([decimal]$A,[decimal]$B) { [math]::Min($A,$B) }
function BoundHigh([decimal]$A,[decimal]$B) { [math]::Max($A,$B) }
function Interpolate([decimal]$Start,[decimal]$End,[decimal]$Weight) { (1-$Weight)*$Start+$Weight*$End }
function Require-Close([decimal]$One,[decimal]$Two,[string]$Label) {
    if ([math]::Abs($One-$Two) -gt [decimal]0.000000001) { throw "$Label failed: $One vs $Two" }
}
function Get-AnnualFraction([int]$Year) {
    [decimal]15 / ([datetime]::new($Year+1,1,1)-[datetime]::new($Year,1,1)).Days
}

Require-Close (([decimal]121/[decimal]1.10)/[decimal]1.10) 100 'Discount check'
Require-Close (($cases.Values.Prob | Measure-Object -Sum).Sum) 1 'Probability total'
$originalRpo = [decimal[]]$pastRpo.Clone()
$correctedRpo = [decimal[]]$pastRpo.Clone()
$correctedRpo[2] = ($reportedRpo*$reportedFirst24-$correctedRpo[0]-$correctedRpo[1])/[decimal]0.75
$correctedRpo[4] = ($reportedRpo*($reportedFirst48-$reportedFirst24)-$correctedRpo[2]/4-$correctedRpo[3])/[decimal]0.75
$correctedRpo[7] = $reportedRpo
for ($k=0;$k -lt 7;$k++) { $correctedRpo[7]-=$correctedRpo[$k] }
Require-Close ($correctedRpo[0]+$correctedRpo[1]+[decimal]0.75*$correctedRpo[2]) ($reportedRpo*$reportedFirst24) 'RPO 24 months'
Require-Close ($correctedRpo[2]/4+$correctedRpo[3]+[decimal]0.75*$correctedRpo[4]) ($reportedRpo*($reportedFirst48-$reportedFirst24)) 'RPO 25 to 48 months'
Require-Close ($correctedRpo[4]/4+$correctedRpo[5]+$correctedRpo[6]+$correctedRpo[7]) ($reportedRpo*(1-$reportedFirst48)) 'RPO remaining'

foreach ($case in $cases.Values) {
    foreach ($column in 'GW','Legacy','BookYield','Take','Software','SiteUnit','SiteFixed','BuildUnit','Refresh','Wip','Advances','Trade') {
        if ($case.ContainsKey($column)) {
            $case[$column]=[decimal[]]($case[$column] -split ' ' | ForEach-Object { [decimal]::Parse($_,[cultureinfo]::InvariantCulture) })
        }
    }
}

function Get-RebuiltPath([string]$Id,[hashtable]$Case,[int]$Stage,[decimal]$Discount,$Test='Base') {
    $prob = [decimal]$Case.Prob
    if ($Id -eq 'E') {
        $gross=[decimal]7+[decimal]2.282+[decimal]3.4+[decimal]23+[decimal]1.4+[decimal]7
        $senior=[decimal]3+[decimal]52.5+[decimal]7.5
        $beforeFloor=($gross-$senior)/(1+$Discount)/(1+$Discount)/$shares
        return [pscustomobject]@{ID=$Id; Name=$Case.Name; Prob=$prob; Value=[decimal]0; Raw=$beforeFloor}
    }
    $rpo = $originalRpo
    if ($Stage -ge 1) { $rpo=$correctedRpo }
    $q4InService = [decimal]7.3
    if ($Stage -ge 3) { $q4InService = [decimal]38-$filedNineMonthPlaced }
    $ppe=[decimal]56.778+$before*($q4InService+$q4Wip-$q4Da)
    $trade=[decimal]0.9+$before*([decimal]11.8-$q4InService-$q4Wip)
    $adv=$initialAdvances
    $other=$initialOther
    $book=$ppe+$trade-$adv+$other-$openingDebt
    $debt=$openingDebt
    $initialPpe=$ppe
    $wip=$initialWip
    $restricted=$restrictedStart
    $cashOperating=$minimumCash
    $priorClose=$q4EndGW
    $sellerLoss=[decimal]4.3
    $deferredInterest=[decimal]0
    $historicalResidual=[decimal]0
    $dAging = [Collections.Generic.List[object]]::new()
    foreach ($lot in $historicalCohorts) {
        $charge=$lot.Net/$lot.Remaining
        $duration=$lot.Remaining-[decimal]77/365
        $historicalResidual+=$charge*$duration
        $dAging.Add(@($charge,[decimal]0,$duration))
    }
    $remainingCharge=($initialPpe-$initialWip-$historicalResidual)/$termEconomicLife
    $dAging.Add(@($remainingCharge,[decimal]0,$termEconomicLife))
    $previous=@{Legacy=$rpo[0]; New=$q4Sales-$rpo[0]; Spot=[decimal]0; Service=[decimal]0}
    $priorFiscalPlaced=[decimal]0
    $discountFactor=[decimal]1
    $annuity=[decimal]0
    $rows=[Collections.Generic.List[object]]::new()
    for ($t=0;$t -lt $Case.Horizon;$t++) {
        $period=$t+1
        $year=2027+$t
        $current=1-(Get-AnnualFraction $year)
        $carry=1-$current
        if ($Stage -ge 2) { $carry=Get-AnnualFraction ($year-1) }
        if ($period -eq 1) { $carry=$after }
        $gw=$Case.GW[$t]
        if ($Id -eq 'A' -and $period -eq 10) { $gw-=[decimal]0.04 }
        $average=($priorClose+$gw)/2
        $signed=[decimal]0
        if ($t -lt $Case.Legacy.Count) { $signed=$rpo[$period]*$Case.Legacy[$t] }
        $freeGw=BoundHigh 0 ($average-$signed/$Case.BookYield[$t])
        $booked=$freeGw*$Case.Take[$t]*$Case.BookYield[$t]
        $spare=$freeGw*(1-$Case.Take[$t])*$Case.BookYield[$t]*[decimal]0.3312
        $service=($signed+$booked+$spare)*$Case.Software[$t]
        $fyRevenue=$signed+$booked+$spare+$service
        $legacy=$current*$signed+$carry*$previous.Legacy
        if ($Stage -ge 1 -and $period -eq 7) { $legacy+=(1-$current)*$signed }
        if ($Stage -ge 1 -and $period -eq 8) { $legacy-=$carry*$previous.Legacy }
        $new=$current*$booked+$carry*$previous.New
        $spot=$current*$spare+$carry*$previous.Spot
        $software=$current*$service+$carry*$previous.Service
        $sales=$legacy+$new+$spot+$software
        $previous=@{Legacy=$signed; New=$booked; Spot=$spare; Service=$service}
        $newGw=BoundHigh 0 ($gw-$priorClose)
        $newRack=$newGw*$Case.BuildUnit[$t]*(1-$costStep*(1-(BoundLow 1 ([decimal]$t/3))))
        $replaceUnit=Interpolate 28 $refreshCostByScenario[$Id] (BoundLow 1 ([decimal]$t/7))
        $replacement=$average*$replaceUnit*$Case.Refresh[$t]/$physicalRefreshInterval
        $fiscalPlaced=$newRack+$replacement
        $placed=$fiscalPlaced
        if ($Stage -ge 2) {
            $placed=$current*$fiscalPlaced+$carry*$priorFiscalPlaced
        }
        if ($period -eq 1) { $placed += $q4InService*$after }
        $priorFiscalPlaced=$fiscalPlaced
        $da=[decimal]0
        $dAging.Add(@(($placed/$termEconomicLife),([decimal]$t+[decimal]0.5),([decimal]$t+[decimal]0.5+$termEconomicLife)))
        foreach ($lot in $dAging) {
            $overlap=BoundHigh 0 ((BoundLow $period $lot[2])-(BoundHigh $t $lot[1]))
            $da+=$overlap*$lot[0]
        }
        $capex=$placed+$Case.Wip[$t]-$wip
        $fade=BoundLow 1 ([decimal]$t/($Case.Fade+1))
        $engineering=$sales*(Interpolate 0.076 $Case.EngEnd $fade)
        $overhead=$sales*(Interpolate 0.063 $Case.OverEnd $fade)
        $sbc=$sales*(Interpolate 0.039 $Case.SBCEnd $fade)
        $site=$average*$Case.SiteUnit[$t]+$Case.SiteFixed[$t]+[decimal]0.21*$software
        if ($period -eq 1) {
            $site=$site*$yearOnePartial+$q4Sales*$after*$q4Site
            if ($Stage -ge 2) { $site+=[decimal]0.21*$software*(1-$yearOnePartial) }
            $engineering=$fyRevenue*$yearOnePartial*[decimal]0.076+$q4Sales*$after*$q4Engineering
            $overhead=$fyRevenue*$yearOnePartial*[decimal]0.063+$q4Sales*$after*$q4Overhead
            $sbc=$fyRevenue*$yearOnePartial*[decimal]0.039+$q4Sales*$after*$q4SBC
        }
        $deferred=$Case.Advances[$t]+[decimal]0.37*($sales-$software-$spot)
        $nextTrade=$sales*$Case.Trade[$t]
        $holdback=BoundHigh $sepRestrictedCash ($debt*[decimal]0.025)
        $nextCash=BoundHigh $minimumCash ($sales*[decimal]0.022)
        $opInvestment=$sales*(Interpolate 0.020 $Case.OtherEnd $fade)
        if ($Test -eq 'Hold' -and $period -gt $Case.Fade) {
            $site=$sales*$anchor.Site
            $engineering=$sales*$anchor.Engineering
            $overhead=$sales*$anchor.Overhead
            $sbc=$sales*$anchor.SBC
            $da=$sales*$anchor.DA
            $capex=$sales*$anchor.Capex
            $nextTrade=$sales*$anchor.Trade
            $deferred=$sales*$anchor.Advances
            $holdback=$sales*$anchor.Restricted
            $nextCash=$sales*$anchor.Cash
        }
        $ebit=$sales-$site-$engineering-$overhead-$sbc-$da
        $wc=$nextTrade-$trade-($deferred-$adv)+($holdback-$restricted)+($nextCash-$cashOperating)
        $net=$capex-$da+$wc+$opInvestment
        $coupon=Interpolate 0.079 0.068 (BoundLow 1 ([decimal]$t/7))
        if ($Id -in 'C','D','F') { $coupon += [decimal]0.004*(1-(BoundLow 1 ([decimal]$t/10))) }
        $interest=$debt*$coupon
        if ($period -eq 1) { $interest=$interest*$yearOnePartial+[decimal]1.10*$after }
        $borrowing=[decimal]0
        if ($Test -ne 'NoBorrow') {
            $borrowing=BoundHigh (-$debt) (BoundLow ($capitalShare*$net) ([decimal]0.80*(BoundHigh 0 ($capex-$da))))
        }
        $allowedInterest=BoundLow ($interest+$deferredInterest) ([decimal]0.30*(BoundHigh 0 ($ebit+$da)))
        $deferredInterest+=$interest-$allowedInterest
        $incomeForTax=$ebit-$allowedInterest
        $lossUsed=BoundLow ([decimal]0.8*(BoundHigh 0 $incomeForTax)) (BoundLow $sellerLoss $realizableNolAnnualCap)
        $sellerLoss+= (BoundHigh 0 (-$incomeForTax))-$lossUsed
        $tax=[decimal]0.21*(BoundHigh 0 ($incomeForTax-$lossUsed))+
            (BoundHigh ([decimal]0.0025*$sales) ([decimal]0.04*(BoundHigh 0 ($ebit-$interest))))
        $ni=$ebit-$interest-$tax
        $owner=$ni+$da-$capex-$wc-$opInvestment+$borrowing
        $discountFactor/=(1+$Discount)
        $presentOwner=$discountFactor*$owner
        $annuity+=$presentOwner
        $debt+=$borrowing
        $book+=$ni-$owner
        $ppe+=$capex-$da
        $other+=$opInvestment+($holdback-$restricted)+($nextCash-$cashOperating)
        $trade=$nextTrade
        $adv=$deferred
        $wip=$Case.Wip[$t]
        $restricted=$holdback
        $cashOperating=$nextCash
        $priorClose=$gw
        $invested=$ppe+$trade-$adv+$other
        Require-Close $invested ($debt+$book) "$Id period $period balance"
        Require-Close ($legacy+$new+$spot+$software) $sales "$Id period $period revenue"
        Require-Close $owner ($ni-$net+$borrowing) "$Id period $period cash flow"
        if ($period -eq $Case.Fade) {
            $anchor=@{Site=$site/$sales; Engineering=$engineering/$sales; Overhead=$overhead/$sales; SBC=$sbc/$sales;
                DA=$da/$sales; Capex=$capex/$sales; Trade=$trade/$sales; Advances=$adv/$sales; Restricted=$restricted/$sales; Cash=$cashOperating/$sales}
        }
        $rows.Add([pscustomobject]@{ID=$Id; P=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); GW=$gw;
            Revenue=$sales; Legacy=$legacy; New=$new; Spot=$spot; Software=$software; Site=$site; Eng=$engineering; Over=$overhead;
            SBC=$sbc; DA=$da; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NI=$ni; Capex=$capex; WC=$wc; Other=$opInvestment;
            NetInvestment=$net; Borrow=$borrowing; Owner=$owner; PV=$presentOwner; PPE=$ppe; WIP=$wip; Trade=$trade; Advances=$adv;
            OtherCapital=$other; Invested=$invested; Debt=$debt; Equity=$book; CashOperating=$cashOperating; Restricted=$restricted})
    }
    $termR=$Discount
    if ($Id -eq 'B' -and $Stage -lt 4) { $termR=$moatReturn }
    $last=$rows[$rows.Count-1]
    $termRevenue=$last.Revenue*(1+$g)
    $termEbit=$termRevenue*$last.Margin
    $termNopat=$termEbit*[decimal]0.75
    $termInterest=$last.Debt*[decimal]0.068
    $termAllowed=BoundLow $termInterest ([decimal]0.30*(BoundHigh 0 ($termEbit+$last.DA*(1+$g))))
    $termNI=$termEbit-$termInterest-[decimal]0.25*(BoundHigh 0 ($termEbit-$termAllowed))
    $termInvestment=($g/$termR)*$termNopat
    $termBorrow=$capitalShare*$termInvestment
    if ($Test -eq 'NoBorrow') { $termBorrow=[decimal]0 }
    $termOwner=$termNI-$termInvestment+$termBorrow
    $termValue=$termOwner/($Discount-$g)
    $termPv=$termValue*$discountFactor
    $raw=($annuity+$termPv+$excessAssets)/$shares
    [pscustomobject]@{ID=$Id; Name=$Case.Name; Prob=$prob; Value=(BoundHigh 0 $raw); Raw=$raw; P5=$rows[4].Revenue;
        P10=$rows[9].Revenue; PvAnnual=$annuity; TermPV=$termPv; TermR=$termR; TermRevenue=$termRevenue; TermEbit=$termEbit;
        TermNOPAT=$termNopat; TermNI=$termNI; TermInterest=$termInterest; TermInvestment=$termInvestment; TermBorrow=$termBorrow;
        TermOwner=$termOwner; TermValue=$termValue; Rows=$rows}
}

function Get-Stage([int]$Stage,[decimal]$Discount=$r,$Test='Base') {
    foreach ($item in $cases.GetEnumerator()) { Get-RebuiltPath $item.Key $item.Value $Stage $Discount $Test }
}
function Get-Weighted($Rows) {
    $worth=[decimal]0
    foreach ($row in $Rows) { $worth+=$row.Prob*$row.Value }
    $worth
}

$base=@(Get-Stage 0)
$steps = [ordered]@{Before=$base}
foreach ($stage in 1..4) { $steps["F$stage"]=@(Get-Stage $stage) }
$final=$steps.F4
$minus=@(Get-Stage 4 ($r-[decimal]0.01))
$plus=@(Get-Stage 4 ($r+[decimal]0.01))
$noBorrow=@(Get-Stage 4 $r 'NoBorrow')
$hold=@(Get-Stage 4 $r 'Hold')
$sensitivity=for($j=0;$j -lt $final.Count;$j++) {
    [pscustomobject]@{ID=$final[$j].ID; Minus=$minus[$j].Value; Plus=$plus[$j].Value;
        NoBorrow=$noBorrow[$j].Value; Hold=$hold[$j].Value; HoldRaw=$hold[$j].Raw}
}
$earlier=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
foreach($b in $base) {
    $lastOutput=$earlier | Where-Object Id -eq $b.ID
    Require-Close ([decimal]$lastOutput.Value) $b.Value "Old $($b.ID) floored value"
    Require-Close ([decimal]$lastOutput.Raw) $b.Raw "Old $($b.ID) raw value"
}
$log=[Collections.Generic.List[object]]::new()
$prior=$base
foreach($key in 'F1','F2','F3','F4') {
    $current=$steps[$key]
    for($n=0;$n -lt $current.Count;$n++) {
        if ($prior[$n].Raw -ne $current[$n].Raw -or $prior[$n].Prob -ne $current[$n].Prob) {
            $log.Add([pscustomobject]@{Finding=$key; ID=$current[$n].ID; ProbBefore=$prior[$n].Prob;
                ProbAfter=$current[$n].Prob; ValueBefore=$prior[$n].Value; ValueAfter=$current[$n].Value;
                RawBefore=$prior[$n].Raw; RawAfter=$current[$n].Raw})
        }
    }
    [pscustomobject]@{Finding=$key; Before=(Get-Weighted $prior); After=(Get-Weighted $current);
        Effect=(Get-Weighted $current)-(Get-Weighted $prior)} | Write-Output
    $prior=$current
}

'RPO original   = '+($originalRpo -join ' / ')
'RPO corrected  = '+($correctedRpo -join ' / ')
'Rate / capital share / excess = '+($r,$capitalShare,$excessAssets -join ' / ')
$final | Select-Object ID,Prob,Value,Raw,P5,P10,TermR,TermInvestment,TermPV,PvAnnual
$log
$sensitivity
if ($WriteFiles) {
    $base | Select-Object ID,Name,Prob,Value,Raw | Export-Csv '03-refute-rebuilt-baseline.csv' -NoTypeInformation
    $final | Select-Object -Property * -ExcludeProperty Rows | Export-Csv '03-refute-values.csv' -NoTypeInformation
    $log | Export-Csv '03-refute-changes.csv' -NoTypeInformation
    $sensitivity | Export-Csv '03-refute-sensitivities.csv' -NoTypeInformation
    foreach ($path in $final) {
        if ($path.Rows) { $path.Rows | Export-Csv "03-refute-path-$($path.ID).csv" -NoTypeInformation }
    }
}
