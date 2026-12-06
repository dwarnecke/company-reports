param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Import only scalar and array model inputs. No prior functions, schedules, or calculated values are run.
$old = Get-Content -Raw (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$first = $old.IndexOf('$treasury =')
$end = $old.IndexOf('function Sum-Decimal')
. ([scriptblock]::Create($old.Substring($first,$end-$first)))

# Primary-source inputs confirmed in the Q3 2026 10-Q and earnings release.
$actualQ4Amort = [decimal]45.8
$amortByYear = @{2027=[decimal]165.3}
$contingentCurrent = [decimal]18.8
$contingentLong = [decimal]19.9
$actualShares = [decimal]71.5
$r = $treasury+$erp
$L = $filedBookDebt/($filedAssets-($filedLiabilities-$filedBookDebt))
$g = $inputs.G
$carryTax = $inputs.Tax
$coef = @(0.55,0.23,0.12,0.10)
$fixed = @(0.28,0.15,0.49,0.20)
$moatProb=@{A=[decimal]0.65;B=[decimal]0.15;C=[decimal]0.10;D=[decimal]0.08;E=[decimal]0.02}
$revenueTargets=@{A=@(5100,7500);B=@(6000,10100);C=@(3900,5000);D=@(4500,6000)}

# Test the observed PS 5.1 overload issue and a known reciprocal factor without using double arithmetic.
$firstDf=1+([decimal]0.10)
if ($firstDf*$firstDf -ne [decimal]1.21) {throw 'Decimal check failed'}
if ([math]::Min(1,([decimal]1/4)) -ne 0) {throw 'Legacy overload did not reproduce'}
if ([math]::Min([decimal]1,([decimal]1/4)) -ne [decimal]0.25) {throw 'Decimal cap did not work'}

function Sum($amounts) {
    [decimal]$total=0
    foreach($amount in $amounts){$total+=[decimal]$amount}
    $total
}
function Round2([decimal]$v) { [math]::Round($v,2,[MidpointRounding]::AwayFromZero) }

function Rebuild($c,[int]$stage,[decimal]$discount,[string]$mode='Base') {
    $align=$stage -ge 2
    $fileAmort=$stage -ge 3
    $earnouts=$stage -ge 4
    $floatDiscount=$stage -ge 5
    $quarterDays=[decimal]92
    $oldShare=[decimal]65/$quarterDays
    $q4Share=1-$oldShare
    $cash=$operatingCash+$restrictedCash
    $quarter= [decimal[]] @(($q4Subs[0]+$q4NonRecurring[0]+$q4EtfAum*$q4EtfBps/40+$q4NonEtf+$q4Derivatives),($q4Subs[1]+$q4NonRecurring[1]),($q4Subs[2]+$q4NonRecurring[2]),($q4Subs[3]+$q4NonRecurring[3]))
    $year26=[decimal[]]::new(4)
    for($s=0;$s -lt 4;$s++){$year26[$s]=$quarter[$s]+$fy26NineMoRevenue[$s]}
    $rev26=Sum $year26
    $grossCash=$cashBalance+($fy26Q4Cfo-$fy26Q4Capex)*$oldShare-$earlyRepurchases-$actualShares*$novemberDividend
    $debt=$filedPrincipal-($grossCash-$cash)
    $reserve=$assetResidual
    $otherLiability=$liabilityResidual
    $pending=[decimal]0
    $ratioAccrued=$baseAccrualRate
    $currentAccrued=$sepAccrued
    if($earnouts) {
        $otherLiability-=$contingentLong
        $currentAccrued-=$contingentCurrent
        $pending=$contingentCurrent+$contingentLong
        $ratioAccrued-=$contingentCurrent/$rev26
    }
    $claimInitial=$pending
    $accrued=$currentAccrued*(1-$oldShare)+$ratioAccrued*$rev26*$oldShare
    $deferred0=$sepDeferred*(1-$oldShare)+$baseDeferredRate*$rev26*$oldShare
    $receive0=$sepAr*(1-$oldShare)+$baseArRate*$rev26*$oldShare
    $prepaid0=$sepOtherWcAssets*(1-$oldShare)+$prepaidRate*$rev26*$oldShare
    $lastWc=$receive0+$prepaid0-$accrued-$deferred0
    $pp=$property+([decimal]12.1-[decimal]6.5)*$oldShare
    $stubSoft=[decimal]24
    $stubBought=[decimal]20
    if($fileAmort) {
        $stubSoft=$actualQ4Amort*[decimal]24/44
        $stubBought=$actualQ4Amort-$stubSoft
    }
    $sw=$software+([decimal]29-$stubSoft)*$oldShare
    $ia=$purchased-$stubBought*$oldShare
    $gw=$goodwill
    $equity=$cash+$lastWc+$pp+$sw+$ia+$gw+$reserve-$otherLiability-$pending-$debt
    $netSub=[decimal[]]$fy26DecemberRunRate.Clone()
    $paths=@($c.Index,$c.Ana,$c.Sustain,$c.Private)
    $etfTrend=$fy26EtfClosing
    $priorClose=$etfTrend
    $otherTrend=[decimal]260
    $derivative=[decimal]76
    $costTrend=[decimal]1
    $pv=[decimal]0
    $factor=[decimal]1
    $lastRevenue=$rev26
    $previousSales=$quarter
    $previousFees=[decimal[]](($q4EtfAum*$q4EtfBps/40),$q4NonEtf,$q4Derivatives)
    $priorCapex=[decimal[]]($fy26Q4PpeCapex,($fy26Q4Capex-$fy26Q4PpeCapex))
    $rows = [System.Collections.Generic.List[object]]::new()
    for($i=0;$i -lt 10;$i++) {
        $t=$i+1
        $year=2026+$t
        $step=[decimal]$t/10
        $transitory=$cycle[$i]
        $subLoss=$c.Switch[$i]
        $fee=$c.Fee[$i]
        if($c.Id -eq 'C') { $subLoss=$postContractEtf[$i]; $fee=$postContractFee[$i] }
        $fee-=$earlyFeeStep[$i]
        $etfTrend*=(1+$pricePath[$i]+$c.Flow[$i])
        $currentClose=$etfTrend*$subLoss
        $assetBase=($priorClose+$currentClose)*$transitory/2
        $priorClose=$currentClose
        $otherTrend*=(1+$pricePath[$i]+$c.Flow[$i]*[decimal]0.45-[decimal]0.016)
        $derivative*=(1+[decimal]0.047+$c.Flow[$i]*[decimal]0.43-[decimal]0.019*$step)*[decimal]1.005
        $fees=[decimal[]](
            ($assetBase*$fee/10),
            ($otherTrend*$c.NonEtfSwitch[$i]*(1-(1-$transitory)*[decimal]0.65)),
            ($derivative*$c.NonEtfSwitch[$i]*(1+(1-$transitory)*[decimal]0.50))
        )
        $fiscalSales=[decimal[]]::new(4)
        $fySubs=[decimal[]]::new(4)
        for($s=0;$s -lt 4;$s++){
            $grow=$paths[$s][$i]+$updates.SubscriptionDelta*(1-[decimal]0.55*$step)
            $endRun=$netSub[$s]*(1+$grow)
            $fySubs[$s]=($netSub[$s]+$endRun)/2
            $fiscalSales[$s]=$fySubs[$s]+4*$q4NonRecurring[$s]*(1+[decimal]0.03*$t)
            $netSub[$s]=$endRun
        }
        $fiscalSales[0]+=Sum $fees
        $fiscalTotal=Sum $fiscalSales
        $costTrend*=[decimal]1.033
        $fyCosts=[decimal[]]::new(4)
        for($s=0;$s -lt 4;$s++){
            $volume=$fiscalSales[$s]/$year26[$s]
            if($s -eq 0){$volume*=1+(1-$transitory)*$normalIncentives[0]}
            for($k=0;$k -lt 4;$k++){
                $adjust=1+$c.Pressure[$s]*$step+$c.Mix[$i]
                if($k -eq 1){$adjust+=[decimal]0.018*$step}
                $fixedShare=[decimal]$fixed[$k]
                $fyCosts[$k]+=$fy26CashOpCostBySegment[$s]*[decimal]$coef[$k]*($costTrend*$fixedShare+$volume*(1-$fixedShare))*$adjust
            }
        }
        $fyCapex=[decimal[]](($fiscalTotal*([decimal]0.0116-[decimal]0.0016*$step)),($fiscalTotal*($c.Soft+[decimal]0.003*$c.Mix[$i])))
        $wOld=[decimal]0; $wNew=[decimal]1
        if($i -eq 0){$wOld=$q4Share;$wNew=[decimal]338/365}
        elseif($align){
            $priorDays=[datetime]::new($year,1,1).Subtract([datetime]::new($year-1,1,1)).Days
            $yearDays=[datetime]::new($year+1,1,1).Subtract([datetime]::new($year,1,1)).Days
            $wOld=[decimal]27/$priorDays
            $wNew=[decimal]($yearDays-27)/$yearDays
        }
        $revenue=[decimal[]]::new(4);$cost=[decimal[]]::new(4)
        if($i -eq 0){
            $previousCosts=[decimal[]]::new(4)
            $rawCost=Sum $fyCosts
            for($k=0;$k -lt 4;$k++){$previousCosts[$k]=$fyCosts[$k]*$fy26Q4EbitdaExpenses/$rawCost}
        }
        for($s=0;$s -lt 4;$s++){
            $revenue[$s]=$previousSales[$s]*$wOld+$fiscalSales[$s]*$wNew
            $cost[$s]=$previousCosts[$s]*$wOld+$fyCosts[$s]*$wNew
        }
        $total=Sum $revenue
        $etf=$previousFees[0]*$wOld+$fees[0]*$wNew
        $nonEtf=$previousFees[1]*$wOld+$fees[1]*$wNew
        $drv=$previousFees[2]*$wOld+$fees[2]*$wNew
        $capPlant=$priorCapex[0]*$wOld+$fyCapex[0]*$wNew
        $capSoftware=$priorCapex[1]*$wOld+$fyCapex[1]*$wNew
        $dealBudget=$total*$c.TuckIn
        $payment=[decimal]0
        if($earnouts -and $t -eq 1){$payment=$contingentCurrent}
        if($earnouts -and $t -eq 2){$payment=$contingentLong}
        $freshInvest=[math]::Max([decimal]0,$dealBudget-$payment)
        $deal=$freshInvest+$payment
        $pending-=$payment
        $credit=[decimal]0
        if($t -le 3){$credit=$inputs.CreditUse}
        $depPlant=$pp*[decimal]0.23+$capPlant*[decimal]0.10
        $depSoftware=$sw*[decimal]0.37+$capSoftware*[decimal]0.12
        $depBought=$ia*[decimal]0.105+$freshInvest*[decimal]0.025
        if($i -eq 0){
            # Original FY27 depreciation is based on the unblended capex input; keep that convention.
            $depPlant=($pp*[decimal]0.23+$fyCapex[0]*[decimal]0.10)*$wNew+[decimal]6.5*$wOld
            $depSoftware=$sw*[decimal]0.37+$fyCapex[1]*[decimal]0.12
            if($fileAmort -and $depSoftware+$depBought -lt $amortByYear[2027]){
                $adjustment=$amortByYear[2027]/($depSoftware+$depBought)
                $depSoftware*=$adjustment; $depBought*=$adjustment
            }
            $depSoftware=$depSoftware*$wNew+$stubSoft*$wOld
            $depBought=$depBought*$wNew+$stubBought*$wOld
        }
        $receivable=$total*($baseArRate+[decimal]0.010*($c.Pressure[0]-[decimal]0.055)*$step)
        $prepaid=$total*$prepaidRate
        $accrued=$total*$ratioAccrued
        $deferred=$total*($baseDeferredRate-[decimal]0.047*$c.Pressure[1]*$step)
        if($mode -eq 'Fade' -and $t -gt $c.Fade){
            $a=$rows[$c.Fade-1]; $scale=$total/$a.Revenue
            for($k=0;$k -lt 4;$k++){$cost[$k]=$a.Cost[$k]*$scale}
            $capPlant=$a.CapPlant*$scale; $capSoftware=$a.CapSoftware*$scale
            $depPlant=$a.DepPlant*$scale; $depSoftware=$a.DepSoftware*$scale; $depBought=$a.DepBought*$scale
            $receivable=$a.AR*$scale; $prepaid=$a.Prepaid*$scale
            $accrued=$a.Accrued*$scale; $deferred=$a.Deferred*$scale
        }
        $da=$depPlant+$depSoftware+$depBought
        $capex=$capPlant+$capSoftware
        $workingCapital=$receivable+$prepaid-$accrued-$deferred
        $change=$workingCapital-$lastWc
        $netInvest=$capex-$da+$change+$deal-$credit
        $ebitda=$total-(Sum $cost)
        $ebit=$ebitda-$da
        $coupon=[decimal]0; $face=[decimal]0; $debtFloor=[decimal]0
        foreach($note in $notes){
            if($note.Year -ge $year){$coupon+=$note.Face*$note.Coupon;$face+=$note.Face}
            if($note.Year -gt $year){$debtFloor+=$note.Face}
        }
        $fundingRate=$treasury+$c.Spread
        if($year -le 2029){$fundingRate=[decimal]0.053}
        $interest=$coupon+($debt-$face)*$fundingRate+$debt*[decimal]0.0008
        if($i -eq 0){$interest=$interest*$wNew+$fy26Q4Interest*$wOld}
        $fraction=[decimal]$i/4
        if($stage -eq 0){$fraction=[math]::Min(1,$fraction)}
        elseif($fraction -gt 1){$fraction=1}
        $taxRate=[decimal]0.1875+($carryTax-[decimal]0.1875)*$fraction
        $tax=($ebit-$interest)*$taxRate
        $income=$ebit-$interest-$tax
        $lenderEbitda=$ebitda+($etf+$nonEtf)*(1-$transitory)*[decimal]0.70
        $newDebt=$debt+$L*$netInvest
        $limit=$c.Lev*$lenderEbitda
        if($newDebt -gt $limit){$newDebt=$limit}
        if($newDebt -lt $debtFloor){$newDebt=$debtFloor}
        if($mode -eq 'NoDebt'){$newDebt=$debt}
        $netBorrow=$newDebt-$debt
        $owner=$income+$da-$capex-$change-$deal+$credit+$netBorrow
        $factor*=1+$discount
        $pv+=$owner/$factor
        $pp+=$capPlant-$depPlant; $sw+=$capSoftware-$depSoftware
        $ia+=$freshInvest*[decimal]0.43-$depBought; $gw+=$freshInvest*[decimal]0.57
        $reserve-=$credit
        $assets=$cash+$receivable+$prepaid+$pp+$sw+$ia+$gw+$reserve
        $opLiability=$accrued+$deferred+$otherLiability+$pending
        $equity+=$income-$owner
        if([math]::Abs($assets-$opLiability-$newDebt-$equity) -gt [decimal]0.0000001){throw "Imbalance $($c.Id) $t"}
        $rows.Add([pscustomobject]@{
            P=$t; Year=$year; Revenue=$total; Index=$revenue[0]; Analytics=$revenue[1]; Sustainability=$revenue[2]; Private=$revenue[3]
            Growth=$total/$lastRevenue-1; Etf=$etf; NonEtf=$nonEtf; Derivatives=$drv; Cost=$cost; SBC=$cost[3]
            Ebit=$ebit; Margin=$ebit/$total; Interest=$interest; TaxRate=$taxRate; Tax=$tax; NI=$income
            DA=$da; Capex=$capex; WCInv=$change; Deal=$deal; PriorEarnoutPaid=$payment; Credit=$credit; NetBorrow=$netBorrow; Owner=$owner; PV=$owner/$factor
            CapPlant=$capPlant; CapSoftware=$capSoftware; DepPlant=$depPlant; DepSoftware=$depSoftware; DepBought=$depBought
            AR=$receivable; Prepaid=$prepaid; Accrued=$accrued; Deferred=$deferred; Purchased=$ia; Goodwill=$gw
            Assets=$assets; OpLiabilities=$opLiability; Debt=$newDebt; Equity=$equity; Earnout=$pending
        })
        $lastWc=$workingCapital; $lastRevenue=$total; $debt=$newDebt
        $previousSales=$fiscalSales; $previousCosts=$fyCosts; $priorCapex=$fyCapex; $previousFees=$fees
    }
    $last=$rows[9]
    $capitalReturn=$c.Return
    if($capitalReturn -eq 0){$capitalReturn=$discount}
    $terminalEbit=$last.Ebit*(1+$g)
    $terminalNopat=$terminalEbit*(1-$carryTax)
    $terminalInvestment=$terminalNopat*$g/$capitalReturn
    $terminalInterest=$debt*($treasury+$c.Spread+[decimal]0.0008)*(1-$carryTax)
    $terminalLoan=[math]::Min($debt*$g,$L*$terminalInvestment)
    if($mode -eq 'NoDebt'){$terminalLoan=0}
    $terminalOwner=$terminalNopat-$terminalInterest-$terminalInvestment+$terminalLoan
    $tv=$terminalOwner/($discount-$g)
    if($floatDiscount -and $mode -eq 'NoDebt'){
        $tv=($terminalNopat-$terminalInvestment)/($discount-$g)-$terminalInterest/$discount
    }
    $beforeFloor=($pv+$tv/$factor)/$shareCount
    return [pscustomobject]@{
        ID=$c.Id; Rows=$rows; Value=[math]::Max([decimal]0,$beforeFloor); Unfloored=$beforeFloor; Explicit=$pv; TerminalPV=$tv/$factor
        R=$capitalReturn; NOPAT=$terminalNopat; NetInvest=$terminalInvestment; TermOwner=$terminalOwner
        StartRevenue=$rev26; StartQ4=(Sum $quarter); GrossCash=$grossCash; StartEarnout=$claimInitial; TermDebt=$terminalLoan
    }
}

$names=@{A='Benchmark Compounding';B='Portfolio Standard';C='Benchmark Substitution';D='Workflow Unbundling';E='Debt Restructuring'}
$history=[ordered]@{A=[decimal]432.97; B=[decimal]596.97; C=[decimal]256.55; D=[decimal]353.92; E=[decimal]0}
$stageWeights=@{}
$steps=[System.Collections.Generic.List[object]]::new()
if((Sum $moatProb.Values) -ne 1){throw 'Probability mismatch'}
for($stage=0;$stage -le 5;$stage++){
    $stageValue=[decimal]0
    foreach($c in $cases.Values){
        $base=Rebuild $c $stage $r
        if($stage -eq 0 -and (Round2 $base.Value) -ne $history[$base.ID]){throw "Reproduction failed $($base.ID) $($base.Value)"}
        $stageValue+=(Round2 $base.Value)*$moatProb[$base.ID]
        $steps.Add([pscustomobject]@{Stage=$stage;ID=$base.ID;Value=(Round2 $base.Value);Raw=$base.Value})
    }
    $stageWeights[$stage]=Round2 $stageValue
}
$recoverable=$distressedProceeds+$operatingCash-$distressedCosts-($filedPrincipal-((Rebuild $cases.A 5 $r).GrossCash-$operatingCash-$restrictedCash))
$discountForE=[decimal]1
for($i=0;$i -lt $defaultYear;$i++){$discountForE*=1+$r}
'E claimed residual {0:F2} per share before flooring' -f ($recoverable/$discountForE/$shareCount)
foreach($i in $stageWeights.Keys){'Stage {0}, weighted from printable cent values {1:F2}' -f $i,$stageWeights[$i]}
$steps | Select-Object Stage,ID,Value | Format-Table -AutoSize
'ID | P1 Rev | P1 NI | P2 Rev | P2 NI | P5 Rev | P10 Rev | P10 Margin | NOPAT | R | Terminal invest | PV10 | PV TV | Value | r-100 | r+100 | No Debt | No Fade'
$finalRows=@()
foreach($c in $cases.Values){
    $b=Rebuild $c 5 $r; $lo=Rebuild $c 5 ($r-[decimal]0.01); $hi=Rebuild $c 5 ($r+[decimal]0.01)
    $nd=Rebuild $c 5 $r 'NoDebt'; $nf=Rebuild $c 5 $r 'Fade'
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F1} | {6:F1} | {7:P2} | {8:F2} | {9:P2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} | {17:F2}' -f $c.Id,$b.Rows[0].Revenue,$b.Rows[0].NI,$b.Rows[1].Revenue,$b.Rows[1].NI,$b.Rows[4].Revenue,$b.Rows[9].Revenue,$b.Rows[9].Margin,$b.NOPAT,$b.R,$b.NetInvest,$b.Explicit,$b.TerminalPV,$b.Value,$lo.Value,$hi.Value,$nd.Value,$nf.Value
    if([math]::Abs($b.Rows[4].Revenue/$revenueTargets[$c.Id][0]-1) -gt [decimal]0.25 -or [math]::Abs($b.Rows[9].Revenue/$revenueTargets[$c.Id][1]-1) -gt [decimal]0.25){throw 'Research size mismatch'}
    'Terminal {0} | reinvested {1:P2} | owner {2:F2} | new debt {3:F2} | TV {4:F2} | pre-fade P{5} | P1 interest {6:F2} | P10 interest {7:F2}' -f $c.Id,($b.NetInvest/$b.NOPAT),$b.TermOwner,$b.TermDebt,($b.TermOwner/($r-$g)),$c.Fade,$b.Rows[0].Interest,$b.Rows[9].Interest
    if($Export){$b.Rows | Select-Object * -ExcludeProperty Cost | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot "03-refute-$($c.Id)-schedule.csv")}
    $finalRows+= [ordered]@{name=$names[$c.Id];probability=$moatProb[$c.Id];fair_value=(Round2 $b.Value)}
}
$finalRows += [ordered]@{name=$names.E;probability=$moatProb.E;fair_value=[decimal]0.00}
if ((Sum $finalRows.probability) -ne 1) {throw 'Final probabilities did not sum to one'}
$computed=Round2 (Sum @($finalRows | ForEach-Object {$_.probability*$_.fair_value}))
if($computed -ne $stageWeights[5]){throw 'Outcome values do not recompute to the cent'}
if($Export){
    $file=Join-Path $PSScriptRoot '03-refute-validated-outcomes.json'
    $finalRows | ConvertTo-Json | Set-Content -Encoding utf8 $file
    $parsed=Get-Content -Raw $file | ConvertFrom-Json
    if(@($parsed).Count -ne 5 -or (Round2 (Sum @($parsed|ForEach-Object{[decimal]$_.probability*[decimal]$_.fair_value}))) -ne $computed){throw 'JSON mismatch'}
}
'Validated final weighted value {0:F2}' -f $computed


