param([int]$Stage=0,[ValidateSet('summary','objects','schedules')][string]$Mode='summary',[decimal]$RateOverride=0,[switch]$SkipSensitivities)
$ErrorActionPreference = 'Stop'

# Import the model's stated driver declarations only. Derive all cash flow and PV independently.
$source = Get-Content (Join-Path $PSScriptRoot '02-model-valuation.ps1') -Raw
$start = $source.IndexOf('$treasury =')
$end = $source.IndexOf('$leaseDiscount =')
$lineEnd = $source.IndexOf("`n",$end)
$Override = @{}
$Initial = $false
. ([scriptblock]::Create($source.Substring($start,$lineEnd-$start)))

$liquidity=([decimal]156.098+318.012+140.697)-(([decimal]285.889-200.459)+([decimal]2.776-1.888)+10)*77/92
$portfolio=[decimal]7.982+[decimal]3.515/2
$excessAssets=$liquidity-$reserve+$portfolio
$firstWC=[decimal]7.499+24.741-12.553-46.774
$firstPpe=[decimal]13.919+([decimal]1.5-1.9)*77/92
$debtShare=[decimal]73.731/([decimal]613.089+73.731-614.807-11.497-1.700+50)
$stub=[decimal]15/92
$forward=[decimal]350/365
$startingRentSpread=[decimal]212.489-156.413-[decimal]32*77/365+[decimal]2.245*77/92
$openingLease=[decimal]156.413*(1+[decimal]0.09*77/365)-[decimal]2.245*77/92
$lossToDate=[decimal]319.389+[decimal]127.5*77/92
$statRate=[decimal]0.21+[decimal]0.05*(1-[decimal]0.21)
if ($RateOverride -ne 0) { $rate=$RateOverride }
if ($Stage -ge 5) { $shares+=[decimal]0.012054 }

# FY25 Note 7 discloses $517.2m of legacy domestic basis still to deduct.
# Allocate it using the filed relative research amounts and remaining five-year lives.
$legacy22=[decimal]419.979
$legacy23=[decimal]365.8
$legacy24=[decimal]405.3
$legacyScale=[decimal]517.2/($legacy22*1.5+$legacy23*2.5+$legacy24*3.5)
$legacyCalendar=@{
    2026=$legacyScale*($legacy22+$legacy23+$legacy24)
    2027=$legacyScale*($legacy22/2+$legacy23+$legacy24)
    2028=$legacyScale*($legacy23/2+$legacy24)
    2029=$legacyScale*$legacy24/2
}
if($Stage -ge 3){$lossToDate+=$legacyCalendar[2026]*350/365}

function Get-LegacyDeduction([int]$endYear){
    $priorYear=$endYear-1
    $a=[decimal]365; $b=[decimal]365
    if([DateTime]::IsLeapYear($priorYear)){$a=366}
    if([DateTime]::IsLeapYear($endYear)){$b=366}
    [decimal]$legacyCalendar[$priorYear]*15/$a+[decimal]$legacyCalendar[$endYear]*($b-15)/$b
}

# Year-end balances infer vintages. The pre-2020 balance has no audited year-by-year split.
$fedCreditTotals=@([decimal]12.6,15.0,37.9,63.4,100.7,139.3,175.5)
$stateCreditTotals=@([decimal]8.7,10.3,30.2,48.0,64.1,77.9,86.4)
function Get-CreditCohorts($totals,[int]$carryYears,[decimal]$availability){
    for($v=2014;$v -le 2019;$v++){
        [pscustomobject]@{LastYear=$v+$carryYears;Remaining=([decimal]$totals[0]*$availability/6)}
    }
    for($v=2020;$v -le 2025;$v++){
        $index=$v-2019
        [pscustomobject]@{LastYear=$v+$carryYears;Remaining=(([decimal]$totals[$index]-[decimal]$totals[$index-1])*$availability)}
    }
}

function Use-CreditCohorts($cohorts,[decimal]$before,[int]$year){
    $limit=$before-[Math]::Max([decimal]0,$before-[decimal]0.025)/4
    $used=[decimal]0
    foreach($cohort in $cohorts){
        if($cohort.LastYear -lt $year){$cohort.Remaining=[decimal]0; continue}
        $amount=[Math]::Min([decimal]$cohort.Remaining,$limit-$used)
        $cohort.Remaining-=$amount
        $used+=$amount
    }
    $used
}

function Get-Factor([decimal]$discount,[int]$n) {
    $factor=[decimal]1
    while($n -gt 0){$factor *= 1+$discount; $n--}
    $factor
}
if (([decimal]121/(Get-Factor 0.10 2)) -ne [decimal]100) { throw 'Known discount test failed' }

function Get-CreditUse([decimal]$balance,[decimal]$before){
    $limit=$before-[Math]::Max([decimal]0,$before-[decimal]0.025)/4
    [Math]::Min($balance,$limit)
}
function Tax-For($taxes,[decimal]$pretax,[decimal]$ebit,[int]$year,[decimal]$legacy=0){
    $pretax-=$legacy
    $ebit-=$legacy
    if($year -ge 2035){$taxes.old=0}
    if($year -ge 2045){$taxes.state=0; $taxes.sc=0; $taxes.fc=0}
    if($pretax -le 0){
        $loss=[Math]::Max([decimal]0,-$ebit)
        $taxes.fed+=$loss
        if($year -lt 2045){$taxes.state+=$loss*[decimal]0.65}
        return [decimal]0
    }
    $stateNol=[Math]::Min($taxes.state,$pretax)
    $taxes.state-=$stateNol
    $stateBefore=($pretax-$stateNol)*[decimal]0.05
    $stateCredit=Get-CreditUse $taxes.sc $stateBefore
    if($Stage -ge 4){$stateCredit=Use-CreditCohorts $taxes.StateCreditCohorts $stateBefore $year}
    $taxes.sc-=$stateCredit
    $stateTax=$stateBefore-$stateCredit
    $fedBefore=$pretax-$stateTax
    $oldNol=[Math]::Min($taxes.old,$fedBefore)
    $taxes.old-=$oldNol
    $newNol=[Math]::Min($taxes.fed,($fedBefore-$oldNol)*[decimal]0.8)
    $taxes.fed-=$newNol
    $fedTax=($fedBefore-$oldNol-$newNol)*[decimal]0.21
    $fedCredit=Get-CreditUse $taxes.fc $fedTax
    if($Stage -ge 4){$fedCredit=Use-CreditCohorts $taxes.FedCreditCohorts $fedTax $year}
    $taxes.fc-=$fedCredit
    $stateTax+$fedTax-$fedCredit
}

function Rebuild([string]$id,[decimal]$discount,[bool]$noDebt,[bool]$fixedRatios){
    if($id -eq 'G'){
        $payoff=[decimal]75*(1+[decimal]0.0475+[decimal]0.03)
        $recovery=$liquidity+$portfolio+25+12-260-75-85-$payoff
        $net=$recovery/(Get-Factor $discount 2)
        return [pscustomobject]@{ID=$id;Recovery=$recovery;Payoff=$payoff;Gross=$net/$shares;Value=[Math]::Max([decimal]0,$net)/$shares;Revenue1=0;Revenue2=0;NI1=$null;NI2=$null}
    }
    $d=$paths[$id]
    $periods=[System.Collections.Generic.List[object]]::new()
    $taxes=[pscustomobject]@{old=[decimal]36.9;fed=[decimal]1671.3-36.9+$lossToDate;state=([decimal]1678+$lossToDate)*[decimal]0.65;fc=[decimal]175.5;sc=[decimal]86.4*[decimal]0.65}
    if($Stage -ge 4){
        $taxes | Add-Member NoteProperty FedCreditCohorts @(Get-CreditCohorts $fedCreditTotals 20 1)
        $taxes | Add-Member NoteProperty StateCreditCohorts @(Get-CreditCohorts $stateCreditTotals 15 0.65)
    }
    $plant=$firstPpe; $working=$firstWC; $ip=[decimal]0; $loan=[decimal]75; $controlled=[decimal]50
    $priorProxyPlant=$firstPpe
    $openingPostStub=$firstPpe+([decimal]1.5-[decimal]1.9)*$stub
    $equipmentCohorts=[System.Collections.Generic.List[decimal]]::new()
    $licenceCohorts=[System.Collections.Generic.List[decimal]]::new()
    $lease=$openingLease; $rentSpread=$startingRentSpread
    $equity=$controlled+$plant+$working+$ip+$rentSpread+[decimal]15.404+[decimal]0.504-$loan
    $priorSales=[decimal]0
    $pv=[decimal]0
    for($j=0;$j -lt 10;$j++){
        $n=$j+1
        $haeQty=[decimal]$d.HU[$j]*[decimal]0.9
        $cmQty=[decimal]$d.CU[$j]*[decimal]0.84
        $pnQty=[decimal]$d.PU[$j]
        $baseHp=[decimal]$d.HP[$j]; $baseCp=[decimal]$cmPrice[$j]; $basePp=[decimal]$pnPrice[$j]
        $haeRev=$haeQty*$baseHp
        $cmRev=$cmQty*$baseCp*[decimal]0.9333333333333333333333333333
        $pnRev=$pnQty*$basePp
        $attrRev=$cmRev+$pnRev
        $product=$haeRev+$attrRev
        $rightsRevenue=[decimal]$d.Licensed[$j]*[decimal]0.9*[decimal]0.20
        $collaboration=[decimal]$d.Collab[$j]
        $haeTrial=[decimal]$d.Hrd[$j]; $attrTrial=[decimal]$d.Crd[$j]+[decimal]$d.Prd[$j]; $platform=[decimal]$d.Research[$j]
        $corp=[decimal]$d.Corp[$j]; $haeFieldCost=[decimal]$d.HF[$j]; $attrFieldCost=[decimal]$d.AF[$j]
        $fixedSpend=[decimal]$d.EarlyCapex[$j]
        if($n -eq 1){
            $trialMultiplier=$forward+86*$stub/($haeTrial+$attrTrial+$platform)
            $sellingMultiplier=$forward+51*$stub/($corp+$haeFieldCost+$attrFieldCost)
            $haeTrial*=$trialMultiplier; $attrTrial*=$trialMultiplier; $platform*=$trialMultiplier
            $corp*=$sellingMultiplier; $haeFieldCost*=$sellingMultiplier; $attrFieldCost*=$sellingMultiplier
            $fixedSpend=$fixedSpend*$forward+[decimal]1.5*$stub
            $collaboration=$collaboration*$forward+6*$stub
        }
        if($attrRev -gt 0){$collaboration=0}
        if($id -eq 'E' -and $n -eq 3){$collaboration+=30}
        $sales=$product+$collaboration+$rightsRevenue
        $directHae=$haeQty*$baseHp*([decimal]$haeCogs[$j]-[decimal]0.04)+$haeRev*[decimal]0.04
        $directAttr=($cmQty*$baseCp+$pnQty*$basePp)*([decimal]$attrCogs[$j]-[decimal]0.04)+$attrRev*[decimal]0.04
        $licenseCost=[decimal]0
        $exitCost=[decimal]0
        if($id -eq 'F'){
            $licenseCost=$haeRev*[decimal]0.08+$rightsRevenue*[decimal]0.15
            if($n -eq 2){$exitCost=45}
        }
        if($id -eq 'E' -and $n -eq 2){$exitCost=28}
        $licSpend=[decimal]$acquiredRights[$id][$j]
        $licDa=$ip/10+$licSpend/20
        if($Stage -ge 2){
            $licenceCohorts.Add($licSpend)
            $licDa=$licSpend/20
            for($v=0;$v -lt $j;$v++){
                if($j-$v -lt 10){$licDa+=$licenceCohorts[$v]/10}
                if($j-$v -eq 10){$licDa+=$licenceCohorts[$v]/20}
            }
        }
        $rdFactor=[decimal]0.038*$j/9
        $rd=$haeTrial+$attrTrial+$platform+$rdFactor*$product
        $attrSell=$attrFieldCost+$attrRev*[decimal]0.10
        $ga=$corp+$haeFieldCost+$haeRev*[decimal]0.065+$attrSell
        $partner=[decimal]0
        if($attrRev -gt 0){$partner=($attrRev-$directAttr-$attrSell-$attrTrial-$rdFactor*$attrRev)/4}
        $cogs=$directHae+$directAttr+$licenseCost+$licDa
        $ebit=$sales-$cogs-$rd-$ga-$partner-$exitCost
        $ar=$product*55/365+($collaboration+$rightsRevenue)/5
        $inventory=($directHae+$directAttr)*100/365
        $prepaid=18+$product*[decimal]0.005
        $ap=($directHae+$directAttr+$haeTrial+$attrTrial)*50/365
        $accrued=($rd+$ga)*45/365+$product*[decimal]0.026
        $capex=$fixedSpend+$product*[decimal]0.024
        $proxyDa=$priorProxyPlant/4+$capex/8
        if($n -eq 1){$proxyDa=$proxyDa*$forward+[decimal]1.9*$stub}
        $priorProxyPlant+=$capex-$proxyDa
        $plantDa=$proxyDa
        if($Stage -ge 1){
            $cohortSpend=$capex
            if($n -eq 1){$cohortSpend-=[decimal]1.5*$stub}
            $equipmentCohorts.Add($cohortSpend)
            $plantDa=$cohortSpend/8
            if($n -eq 1){$plantDa+=[decimal]1.9*$stub+$openingPostStub*$forward/4}
            if($n -in 2,3,4){$plantDa+=$openingPostStub/4}
            if($n -eq 5){$plantDa+=$openingPostStub*(1-$forward)/4}
            for($v=[Math]::Max(0,$j-4);$v -lt $j;$v++){
                if($j-$v -eq 4){$plantDa+=$equipmentCohorts[$v]/8}
                else{$plantDa+=$equipmentCohorts[$v]/4}
            }
            $changeDa=$plantDa-$proxyDa
            $ebit-=$changeDa
        }
        if($fixedRatios -and $n -gt $d.Freeze){
            $hold=$periods[$d.Freeze-1]
            $multiple=$sales/$hold.Revenue
            $ebit=$hold.EBIT*$multiple
            $capex=$hold.Capex*$multiple
            $plantDa=$hold.PlantDa*$multiple
            $licDa=$hold.LicDa*$multiple
            $ar=$hold.Ar*$multiple; $inventory=$hold.Inventory*$multiple; $prepaid=$hold.Prepaid*$multiple
            $ap=$hold.Ap*$multiple; $accrued=$hold.Accrued*$multiple
        }
        $plantDa=[Math]::Min($plantDa,$plant+$capex)
        $newPlant=$plant+$capex-$plantDa
        $newIp=$ip+$licSpend-$licDa
        $newWorking=$ar+$inventory+$prepaid-$ap-$accrued
        $rent=[decimal]$leaseCash[$j]
        if($n -eq 1){$rent=$rent*$forward+[decimal]2.245*$stub}
        $newLease=$lease*(1+[decimal]0.09)+[decimal]$leaseAdds[$j]-$rent
        $rentDelta=$rent-32
        $newRentSpread=$rentSpread+$rentDelta
        $newControlled=[decimal]50
        if(!$d.Approved -and $n -in 2,3,4){$newControlled=75}
        $other=$licSpend+$rentDelta+$newControlled-$controlled
        $da=$plantDa+$licDa
        $wcSpend=$newWorking-$working
        $netInvestment=$capex-$da+$wcSpend+$other
        $borrowing=[decimal]0
        if($n -eq 1 -and $d.Approved -and !$noDebt){$borrowing=75}
        $financeCosts=[decimal]0
        if($n -le 3){
            $financeCosts=(300-$loan)*[decimal]0.005
            if($n -eq 3){$financeCosts=$financeCosts*105/365}
        }
        if($n -eq 5){$financeCosts+=$loan*([decimal]0.0475+[decimal]0.015)}
        $interest=$loan*[decimal]0.1015+$financeCosts
        $pretax=$ebit-$interest
        $deferredDeduction=[decimal]0
        if($Stage -ge 3){$deferredDeduction=Get-LegacyDeduction (2026+$n)}
        $incomeTax=Tax-For $taxes $pretax $ebit (2026+$n) $deferredDeduction
        $netIncome=$pretax-$incomeTax
        $owner=$netIncome+$da-$capex-$wcSpend-$other+$borrowing
        $contribution=$netIncome-$owner
        $equity+=$contribution
        $loan+=$borrowing
        $assets=$newControlled+$newPlant+$newIp+$ar+$inventory+$prepaid+$newLease+$newRentSpread+[decimal]15.404+[decimal]0.504
        $liabilities=$loan+$newLease+$ap+$accrued
        $residual=$assets-$liabilities-$equity
        if([Math]::Abs($residual) -gt [decimal]0.000000001){throw "Balance mismatch $id $n $residual"}
        $discounted=$owner/(Get-Factor $discount $n)
        $pv+=$discounted
        $growth=$null
        if($priorSales -gt 0){$growth=$sales/$priorSales-1}
        $periods.Add([pscustomobject]@{P=$n;Revenue=$sales;Growth=$growth;Hae=$haeRev;CM=$cmRev;PN=$pnRev;OtherRevenue=$collaboration+$rightsRevenue
            Cogs=$cogs;RD=$rd;GA=$ga;Partner=$partner;Exit=$exitCost;EBIT=$ebit;Interest=$interest;Tax=$incomeTax;NI=$netIncome;Da=$da;PlantDa=$plantDa;LicDa=$licDa
            Capex=$capex;WC=$newWorking;WcSpend=$wcSpend;Other=$other;NetInvestment=$netInvestment;Borrow=$borrowing;Owner=$owner;PV=$discounted
            Debt=$loan;Reserve=$newControlled;Ar=$ar;Inventory=$inventory;Prepaid=$prepaid;Ap=$ap;Accrued=$accrued;Asset=$assets;Liability=$liabilities;Equity=$equity;Residual=$residual
            FedNol=$taxes.old+$taxes.fed;StateNol=$taxes.state;FCredit=$taxes.fc;SCredit=$taxes.sc})
        $plant=$newPlant; $ip=$newIp; $working=$newWorking; $controlled=$newControlled; $lease=$newLease; $rentSpread=$newRentSpread; $priorSales=$sales
    }
    $g=[decimal]0.025
    $steadyOp=$periods[9].EBIT*(1+$g)
    $nopat=$steadyOp*(1-$statRate)
    $steadyInterest=$loan*[decimal]0.1015
    $ni=($steadyOp-$steadyInterest)*(1-$statRate)
    $investment=$nopat*$g/$discount
    $newDebt=$investment*$debtShare
    if($noDebt){$newDebt=0}
    $flow=$ni-$investment+$newDebt
    $terminal=$flow/($discount-$g)
    $pvTerminal=$terminal/(Get-Factor $discount 10)
    $taxPV=[decimal]0
    for($m=11;$m -le 90;$m++){
        if($Stage -lt 4 -and $taxes.old+$taxes.fed+$taxes.state+$taxes.fc+$taxes.sc -le [decimal]0.000001){break}
        $pretax=$steadyOp-$steadyInterest
        $cash=Tax-For $taxes $pretax $steadyOp (2026+$m)
        $saving=[Math]::Max([decimal]0,[Math]::Max([decimal]0,$pretax)*$statRate-$cash)
        $taxPV+=$saving/(Get-Factor $discount $m)
        $steadyOp*=1+$g
        $steadyInterest*=1+$g
    }
    $net=$pv+$pvTerminal+$taxPV+$excessAssets
    [pscustomobject]@{ID=$id;Rows=$periods;Revenue1=$periods[0].Revenue;Revenue2=$periods[1].Revenue;NI1=$periods[0].NI;NI2=$periods[1].NI
        Revenue5=$periods[4].Revenue;Revenue10=$periods[9].Revenue;PV=$pv;NOPAT=$nopat;TerminalNI=$ni;Investment=$investment
        TerminalBorrow=$newDebt;TerminalFlow=$flow;Terminal=$terminal;TerminalPV=$pvTerminal;TaxPV=$taxPV;Gross=$net/$shares;Value=[Math]::Max([decimal]0,$net)/$shares}
}

$cases=[ordered]@{}
$sens=@{}
$weighted=[decimal]0
$sum=[decimal]0
foreach($id in $probabilities.Keys){
    $cases[$id]=Rebuild $id $rate $false $false
    if (!$SkipSensitivities) {
    $sens[$id]=@((Rebuild $id ($rate-[decimal]0.01) $false $false).Value, (Rebuild $id ($rate+[decimal]0.01) $false $false).Value, (Rebuild $id $rate $true $false).Value, (Rebuild $id $rate $false $true).Value)
    }
    $weighted+=$probabilities[$id]*$cases[$id].Value
    $sum+=$probabilities[$id]
}
if($sum -ne [decimal]1){throw "Probability sum $sum"}
$rounded=[decimal]0
foreach($id in $probabilities.Keys){$rounded+=$probabilities[$id]*[math]::Round($cases[$id].Value,2)}
if($Mode -eq 'objects'){
    return [pscustomobject]@{Cases=$cases;Sens=$sens;Weighted=$weighted;WeightedFromRounded=$rounded;Rate=$rate;Shares=$shares;Excess=$excessAssets;Prob=$probabilities;Names=$names}
}
"Stage $Stage | rate $rate | $shares million shares | cash $liquidity | excess $excessAssets | L $debtShare"
'| ID | P1 rev | P1 NI | P2 rev | P2 NI | P5 rev | P10 rev | P10 margin | PV flows | P11 NOPAT | P11 investment | P11 flow | PV terminal | Finite tax PV | Raw/share | Floored/share | -100bp | +100bp | No borrow | Hold ratios |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($id in $probabilities.Keys){
    $c=$cases[$id]
    $margin=$null
    if($id -ne 'G'){$margin=$c.Rows[9].EBIT/$c.Revenue10}
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:P2} | {8:F4} | {9:F4} | {10:F4} | {11:F4} | {12:F4} | {13:F4} | {14:F6} | {15:F6} | {16:F6} | {17:F6} | {18:F6} | {19:F6} |' -f $id,$c.Revenue1,$c.NI1,$c.Revenue2,$c.NI2,$c.Revenue5,$c.Revenue10,$margin,$c.PV,$c.NOPAT,$c.Investment,$c.TerminalFlow,$c.TerminalPV,$c.TaxPV,$c.Gross,$c.Value,$sens[$id][0],$sens[$id][1],$sens[$id][2],$sens[$id][3]
}
"Weighted $weighted; from cents $rounded"
if($Mode -eq 'schedules'){
    foreach($id in $probabilities.Keys){
        if($id -eq 'G'){continue}
        ''
        "### $id"
        ''
        '| P | Revenue | EBIT | Interest | Cash tax | NI | Net investment | Borrow | Owner CF | PV | Assets | Liabilities | Equity |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach($p in $cases[$id].Rows){
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} |' -f $p.P,$p.Revenue,$p.EBIT,$p.Interest,$p.Tax,$p.NI,$p.NetInvestment,$p.Borrow,$p.Owner,$p.PV,$p.Asset,$p.Liability,$p.Equity
        }
    }
}

