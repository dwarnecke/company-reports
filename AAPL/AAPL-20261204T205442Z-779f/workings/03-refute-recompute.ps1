param([switch]$Write, [decimal]$RateOverride=0, [decimal]$ExtraDebt=0, [decimal]$ExtraExcess=0)
$ErrorActionPreference = 'Stop'
# Load only the prior part's stated assumptions. Do not run its engine or read its schedules here.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$points = @(1,3,5,8,10)
$memoryShock = [decimal[]]@(.027,.029,.012,.005,.002,0,0,0,0,0)
$inventoryCost = [decimal[]]@(.064,.060,.052,.049,.046,.044,.043,.042,.042,.042)
$vendorCost = [decimal[]]@(.181,.178,.171,.165,.162,.160,.159,.158,.157,.156)
$debtReset = [decimal[]]@(0,.11,.24,.32,.38,.44,.50,.56,.62,.68)
$investmentTransition = [decimal[]]@(0,0,0,0,0,0,0,.25,.60,1)
$netTaxTiming = [decimal[]]@(.9,.3,0,-.25,-.15,0,0,0,0,0)
$reportedShares = [decimal]14.532182 + [decimal]14.630318 - [decimal]14.570195
$reportedLiquid = [decimal]36.305 + [decimal]20.417 + [decimal]80.213
$reportedDebt = [decimal]1.997 + [decimal]9.906 + [decimal]68.208 + [decimal]0.700 + [decimal]0.756
$bookCapital = $reportedDebt + [decimal]112.093 - $reportedLiquid + $MinimumCash
$rdHistory = [decimal[]]@(45.765,34.550,31.370,29.915,26.251)
$rdAsset = [decimal]0
for ($i=0;$i -lt 5;$i++) { $rdAsset += $rdHistory[$i] * ([decimal](5-$i)/5) }
$leverage = $reportedDebt / ($bookCapital+$rdAsset)
$maturity = [decimal]1.4*[decimal]1.0801
$initialDebt = $reportedDebt + [decimal]7.470 - $maturity + $ExtraDebt
$cashAdd = $reportedLiquid + [decimal]7.470 - $maturity - [decimal]0.27*[decimal]14.532182 - $MinimumCash + $ExtraExcess
$netWC = [decimal]43.817 + [decimal]39.896 + [decimal]14.541 - [decimal]82.252 - [decimal]14.800
$otherOpening = $bookCapital - $netWC - [decimal]52.084 - [decimal]25.700 - $MinimumCash
$r0 = [decimal]0.0508 + [decimal]0.0462
if ($RateOverride -gt 0) { $r0 = $RateOverride }
$g0 = [decimal]$Options.G

function Add-Values($x) {
    $out = [decimal]0
    foreach($v in $x) { $out += [decimal]$v }
    $out
}
function Curve($x,[int]$y) {
    $j=0
    while ($j -lt 3 -and $points[$j+1] -lt $y) { $j++ }
    $start = [decimal]$x[$j]
    $end = [decimal]$x[$j+1]
    ($start*($points[$j+1]-$y)+$end*($y-$points[$j]))/($points[$j+1]-$points[$j])
}
function Check-Delta($a,$b,[string]$message) {
    if ([math]::Abs([decimal]$a-[decimal]$b) -gt [decimal]0.00000001) { throw "$message $a / $b" }
}
Check-Delta ([decimal]121/([decimal]1.1*[decimal]1.1)) 100 'known discount check'
Check-Delta (Curve @(5,15,25,40,50) 6) 30 'known interpolation check'

# Rebuild the stub directly from quarter revenue, observable guidance and elapsed days.
$holidayTarget = [decimal]143.756 * (1+$Fiscal27Midpoint)
$holidayServices = [decimal]30.013 * (1+$Fiscal27HolidayServices)
$tilted = for($i=0;$i -lt 4;$i++){ $Fiscal26[0][$i] * $Fiscal27HolidayHardwareTilt[$i] }
$holidayHardware = foreach($x in $tilted) { $x*(($holidayTarget-$holidayServices)/(Add-Values $tilted)) }
$holiday = @($holidayHardware)+@($holidayServices)
$yearStart=[datetime]'2026-12-04'
$cut1=[datetime]'2026-12-26'
$cut2=[datetime]'2027-09-25'
$yearEnd=$yearStart.AddYears(1)
$shortDays=($cut1-$yearStart).Days
$endDays=($yearEnd-$cut2).Days
$fullDays=($cut2-$cut1).Days
Check-Delta ($shortDays+$fullDays+$endDays) 365 'stub cutover'
$stubCat = [decimal[]]@(0,0,0,0,0)
$stubGP=[decimal]0; $stubSGP=[decimal]0; $stubRD=[decimal]0; $stubOpex=[decimal]0
for ($q=0;$q -le 4;$q++) {
    $f=[decimal]1
    if($q -eq 0){$f=[decimal]$shortDays/91}
    if($q -eq 4){$f=[decimal]$endDays/91}
    $leg = for($i=0;$i -lt 5;$i++){
        if($q -eq 0){$holiday[$i]*$f}
        elseif($q -eq 4){$holiday[$i]*$Fiscal28Holiday[$i]*$f}
        else{$Fiscal26[$q][$i]*$Fiscal27Rest[$q-1][$i]}
    }
    $gp = (Add-Values $leg)*$LegGrossMargin[$q]
    $stubGP += $gp
    $stubSGP += $leg[4]*$LegServicesMargin[$q]
    $expense = $LegOperatingExpenses[$q]
    if($q -eq 0){$expense *= [decimal]$shortDays/91}
    if($q -eq 4){$expense *= [decimal]$endDays/98}
    $stubOpex += $expense
    $stubRD += $expense*$LegRDShare[$q]
    for($i=0;$i -lt 5;$i++){ $stubCat[$i] += $leg[$i] }
}
$stubSales = Add-Values $stubCat

# Independent operating build. Calculate revenue and gross profit by product first;
# derive operating net assets independently from debt and equity.
function Get-IndependentYear([string]$id,[int]$year) {
    $c=$Case[$id]
    $k=@{}
    foreach($key in $c.Keys){ if($c[$key] -is [array]){ $k[$key]=Curve $c[$key] $year } }
    if($year -eq 1){
        $sales=$stubSales
        $svc=$stubCat[4]
        $svcGross=$stubSGP
        $hwGross=$stubGP-$stubSGP
        $hardware=$sales-$svc
        $ebit=$stubGP-$stubOpex
        $tradeGroup = $hardware-$hwGross
    } else {
        $iphone=($k.Phones*$k.NewMix/$k.Years+$k.NewBuyer)*$k.PhonePrice/1000
        $mac=((Curve @(145,152,164,176,186) $year)*[decimal]0.87/(Curve @(6.30,6.35,6.28,6.25,6.25) $year)+(Curve @(5,5,6,6.5,7) $year))*$k.Devices*(Curve @(1510,1535,1600,1710,1775) $year)/1000
        $pad=((Curve @(240,246,263,274,286) $year)*[decimal]0.88/(Curve @(6.10,6.15,6.20,6.20,6.20) $year)+9)*$k.Devices*(Curve @(615,635,660,700,725) $year)/1000
        $wear=$k.Devices*($k.Phones*(Curve @(.081,.083,.087,.089,.091) $year)*(Curve @(270,278,285,295,306) $year)/1000+(Curve @(6.6,7,7.5,8.3,9) $year))
        $hardware=$iphone+$mac+$pad+$wear
        $svcAmounts=[decimal[]]@(
            ($k.Accounts*$k.CloudAttach*$k.CloudPrice)
            ($k.Accounts*$k.PaidAttach*$k.PaidPrice)
            ($k.Accounts*$k.OtherARPU)
            ($k.Accounts*$k.AppSpend*$k.AppTake)
            ($k.Accounts*$k.SearchARPU)
        )
        $svc=Add-Values $svcAmounts
        $svcMarginByStream=[decimal[]]@(.68,.59,.72,.94,.985)
        $svcGross=-$svc*$k.Compute
        for($i=0;$i -lt 5;$i++){ $svcGross += $svcMarginByStream[$i]*$svcAmounts[$i] }
        $sales=$hardware+$svc
        $hwGross=$hardware*($k.HardwareBase-$memoryShock[$year-1])+$iphone*[decimal]0.018-$mac*[decimal]0.028-$pad*[decimal]0.052-$wear*[decimal]0.053
        $tradeGroup=$hardware-$hwGross

        $weights = [decimal[]]@(1,(1+[decimal]0.045*([decimal]($year-1)/9)),$k.ChinaMix,1,(1+[decimal]0.035*([decimal]($year-1)/9)))
        $category=[decimal[]]@($iphone,$mac,$pad,$wear,$svc)
        $regionalSales = [decimal[]]@(0,0,0,0,0)
        for($i=0;$i -lt 5;$i++){
            $denom=[decimal]0
            for($j=0;$j -lt 5;$j++){ $denom+=$RegionShares[$i][$j]*$weights[$j] }
            for($j=0;$j -lt 5;$j++){ $regionalSales[$j]+=$category[$i]*$RegionShares[$i][$j]*$weights[$j]/$denom }
        }
        Check-Delta (Add-Values $regionalSales) $sales "$id P$year regional sales"
        $selling=[decimal]0
        for($i=0;$i -lt 5;$i++){ $selling+=$regionalSales[$i]*$RegionSalesCost[$i]*$k.SalesScale }
        $ebit=$hwGross+$svcGross-$sales*($k.RD+$k.GA)-$selling
    }
    $yearWC=$sales*[decimal]0.0915 + $tradeGroup*($vendorCost[$year-1]+$inventoryCost[$year-1]*$k.Stock) - [decimal]0.335*($tradeGroup+$svc-$svcGross) - $svc*[decimal]0.12
    [pscustomobject]@{Sales=$sales;EBIT=$ebit;WC=$yearWC;Cash=$sales*$MinimumCash/[decimal]478.834;Capex=$sales*$k.Cap;DA=$sales*$k.DA;License=$sales*$k.License;Prepay=$sales*$k.Prepay}
}

function Replay([string]$id,[decimal]$rate,[bool]$freeze,[bool]$noIncrementalBorrowing) {
    $terminalR=$rate
    if($Case[$id].Moat){$terminalR=[decimal]$Options.R}
    $loanFraction=$leverage
    if($noIncrementalBorrowing){$loanFraction=[decimal]0}
    $invRate=$g0/$terminalR
    $factor=[decimal]1
    $pv=[decimal]0
    $loan=$initialDebt
    $capital=$bookCapital
    $equity=$capital-$loan
    $ppe=[decimal]52.084
    $ia=[decimal]25.700
    $vendor=[decimal]0
    $previousWC=$netWC+$MinimumCash
    $lastSales=[decimal]478.834
    $last=$null
    $p7=$null
    $detail=for($year=1;$year -le 10;$year++){
        $o=Get-IndependentYear $id $year
        if($year -eq 7){$p7=$o}
        if($freeze -and $year -gt 7){
            $s=$o.Sales/$p7.Sales
            $o.EBIT=$p7.EBIT*$s
            $o.DA=$p7.DA*$s
            $o.Capex=$p7.Capex*$s
            $o.WC=$p7.WC*$s
        }
        $newWC=$o.WC+$o.Cash
        $workingInvestment=$newWC-$previousWC
        $rawNet=$o.Capex-$o.DA+$workingInvestment+$o.License+$o.Prepay
        $endNet=$invRate*$o.EBIT*(1-$Options.Tax)
        $w=$investmentTransition[$year-1]
        $netInvestment=(1-$w)*$rawNet+$w*$endNet
        $capacity=$o.Prepay+$netInvestment-$rawNet
        $freshDebt=$loanFraction*$netInvestment
        $coupon=[decimal]0.032+($Options.DebtCost-[decimal]0.032)*$debtReset[$year-1]
        $interest=$coupon*$loan
        $taxRate=$Options.Tax-[decimal]0.001*(10-$year)
        $tax=($o.EBIT-$interest)*$taxRate+$netTaxTiming[$year-1]
        $profit=$o.EBIT-$interest-$tax
        $ownerCF=$profit+$o.DA-$o.Capex-$workingInvestment-$o.License-$capacity+$freshDebt
        $loan+=$freshDebt
        $equity+=$profit-$ownerCF
        $ppe+=$o.Capex-$o.DA*[decimal]0.66
        $ia+=$o.License-$o.DA*[decimal]0.34
        $vendor+=$capacity
        $capital=$ppe+$ia+$vendor+$o.WC+$o.Cash+$otherOpening
        Check-Delta $capital ($loan+$equity) "$id P$year net asset balance"
        $factor*=(1+$rate)
        $pv+=$ownerCF/$factor
        $last=[pscustomobject]@{
            ID=$id; Period=$year; Sales=$o.Sales; EBIT=$o.EBIT; Growth=($o.Sales/$lastSales-1)
            Tax=$tax; Interest=$interest; NI=$profit; DA=$o.DA; Capex=$o.Capex; WCInvestment=$workingInvestment; OtherInvestment=$o.License+$capacity
            Borrowing=$freshDebt; OwnerCF=$ownerCF; OperatingAssets=$capital; Debt=$loan; Equity=$equity
        }
        $lastSales=$o.Sales
        $previousWC=$newWC
        $last
    }
    $terminalNOPAT=$last.EBIT*(1+$g0)*(1-$Options.Tax)
    $terminalInvestment=$terminalNOPAT*$g0/$terminalR
    $terminalNI=$terminalNOPAT-$loan*$Options.DebtCost*(1-$Options.Tax)
    $terminalFlow=$terminalNI-(1-$loanFraction)*$terminalInvestment
    $term=$terminalFlow/($rate-$g0)
    $unfloored=($pv+$term/$factor+$cashAdd)/$reportedShares
    $perShare=[math]::Max([decimal]0,[decimal]$unfloored)
    [pscustomobject]@{
        ID=$id;Name=$Case[$id].Name;Probability=[decimal]$Case[$id].P;Value=$perShare;Unfloored=$unfloored;Rows=$detail
        R=$terminalR;PVExplicit=$pv;PVTerminal=$term/$factor;TermDebt=$loan;TermNOPAT=$terminalNOPAT;TermInvestment=$terminalInvestment;TermCF=$terminalFlow;TermValue=$term
        P5=$detail[4].Sales;P10=$detail[9].Sales;P10Growth=$detail[9].Growth
    }
}
$results=foreach($id in $Case.Keys){Replay $id $r0 $false $false}
$snapshot=foreach($b in $results){
   Check-Delta $b.TermInvestment (($g0/$b.R)*$b.TermNOPAT) "$($b.ID) terminal reinvestment"
   $checkMinus=Replay $b.ID ($r0-[decimal]0.01) $false $false
   $checkPlus=Replay $b.ID ($r0+[decimal]0.01) $false $false
   $checkDebt=Replay $b.ID $r0 $false $true
   $checkFreeze=Replay $b.ID $r0 $true $false
   [pscustomobject]@{
      ID=$b.ID;Name=$b.Name;Probability=$b.Probability;Value=$b.Value;Printed=[decimal]::Round($b.Value,2,[MidpointRounding]::AwayFromZero)
      P5=$b.P5;P10=$b.P10;P10Growth=$b.P10Growth;PVExplicit=$b.PVExplicit;PVTerminal=$b.PVTerminal;TermInvestment=$b.TermInvestment;TermNOPAT=$b.TermNOPAT;TermValue=$b.TermValue
      Minus100=$checkMinus.Value;Plus100=$checkPlus.Value;NoDebt=$checkDebt.Value;Freeze=$checkFreeze.Value
   }
}
$weight=[decimal]0; $weightPrinted=[decimal]0
foreach($b in $snapshot){$weight+=$b.Probability*$b.Value; $weightPrinted+=$b.Probability*$b.Printed}
Check-Delta (Add-Values $snapshot.Probability) 1 'total probability'
"r=$r0 shares=$reportedShares L=$leverage Nov debt=$initialDebt excess=$cashAdd"
"P1 sales=$stubSales EBIT=$($stubGP-$stubOpex) NI=$($results[0].Rows[0].NI)"
"Weighted full precision=$weight; from printed cents=$weightPrinted"
$snapshot | Format-Table ID,Printed,P5,P10,Minus100,Plus100,NoDebt,Freeze
if($Write){
    $outputKind='independent'
    if($ExtraExcess -ne 0){$outputKind='corrected'}
    $snapshot|Export-Csv (Join-Path $PSScriptRoot ('03-refute-'+$outputKind+'-values.csv')) -NoTypeInformation
    $results|ForEach-Object{$_.Rows}|Export-Csv (Join-Path $PSScriptRoot ('03-refute-'+$outputKind+'-schedules.csv')) -NoTypeInformation
}


