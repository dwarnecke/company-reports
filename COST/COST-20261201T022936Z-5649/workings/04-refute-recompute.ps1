param([switch]$Json,[switch]$ComparePublished,[switch]$CapitalPayableCashBasis)
$ErrorActionPreference='Stop'
# Filed USD billions, rates as decimals and shares in millions.
$valuation=[datetime]'2026-11-30'
$treasury=0.0493d
$erp=0.0441d
$aa=0.0070d
$shares=444.364d
$tax=0.26d
$sbcRate=0.0031d
$leaseRate=0.0004d
$historyInputs=[ordered]@{
 FY26=@{Rev=303.154d;Sales=297.247d;Fees=5.907d;Cost=264.279d;Sga=27.190d;Interest=0.145d;Other=0.711d;Tax=3.025d;Dna=2.674d;Capex=6.435d;Cfo=15.817d;Sbc=0.924d;Wc=@(-1.153d,2.755d,0.718d);CashTax=2.839d}
 FY25=@{Rev=275.235d;Sales=269.912d;Fees=5.323d;Cost=239.886d;Sga=24.966d;Interest=0.154d;Other=0.589d;Tax=2.719d;Dna=2.426d;Capex=5.498d;Cfo=13.335d;Sbc=0.860d;Wc=@(0.559d,0.404d,0.801d);CashTax=2.917d}
 FY24=@{Rev=254.453d;Sales=249.625d;Fees=4.828d;Cost=222.358d;Sga=22.810d;Interest=0.169d;Other=0.624d;Tax=2.373d;Dna=2.237d;Capex=4.710d;Cfo=11.339d;Sbc=0.818d;Wc=@(-2.068d,1.938d,0.741d);CashTax=2.319d}
}
$f=@{
 Segment=@(219.823d,40.561d,42.770d); CurrentAssets=46.582d; CurrentLiabs=43.952d
 Cash=20.207d; Investments=1.094d; Card=2.842d; Equity=35.803d; Notes=6.162d; ShortNotes=2.248d
 Ppe=35.633d; OpRou=2.697d; OpLeaseShort=0.192d; OpLeaseLong=2.414d
 OtherLongAssets=4.133d; OtherLongLiabs=2.962d; FinanceShort=0.094d; FinanceLong=1.319d
 FinanceRou=1.413d; FinanceAmort=0.106d; Goodwill=(0.953d+0.026d+0.015d)
 DeferredAsset=0.635d; DeferredLiab=1.066d; Inventory=19.324d; Receivable=3.959d; Payables=22.591d
 CapitalPayable=0.220d
}
$a=@{
 PriorNine=48.330d; LatestNine=54.520d; Prior13=71.970d; PriorQ1Rev=(65.978d+1.329d); PriorQ1Fees=1.329d
 PriorQ1Ebit=2.463d; PriorQ1Cfo=4.688d; PriorQ1Wc=(-3.157d+3.818d+0.873d)
 PriorQ1Dna=0.597d; PriorQ1Capex=1.526d; PriorAwardTaxes=0.357d
 ActualComp=@(0.125d,0.057d,0.102d); November=@(0.098d,0.065d,0.105d)
 Comp=@(0.061d,0.048d,0.064d); New=@(0.024d,0.027d,0.026d); FeeVolume=@(0.038d,0.039d,0.057d); FeeYield=@(0.022d,0.020d,0.014d)
 Capex27=7.500d; Capex28=8.100d; AssetBuild=3.550d; CashFraction=0.50d
 Tariffs=0.155d; Special=13.300d; OrdinaryPerShare=1.47d; Basic=443.129349d; Buyback=0.215d
 Reserve=3.000d; Restricted=0.500d; PriorQ4Rev=95.723d; PriorQ4Ebit=3.801d
}
$maturities=@(
 @{Date=[datetime]'2027-05-18';Face=1.000d;Old=0.030d}
 @{Date=[datetime]'2027-06-20';Face=1.250d;Old=0.01375d}
 @{Date=[datetime]'2029-02-28';Face=0.136d;Old=0.030d}
 @{Date=[datetime]'2030-04-20';Face=1.750d;Old=0.016d}
 @{Date=[datetime]'2031-02-28';Face=0.161d;Old=0.030d}
 @{Date=[datetime]'2032-04-20';Face=1.000d;Old=0.0175d}
)
$published=@{
 W1=@(314.51352311371823933003582855d,378.43d,268.78d,291.75d,311.82d)
 W2=@(320.42227278729963515600198396d,392.13d,270.02d,293.44d,297.86d)
 W3=@(324.55484237516848172461875579d,390.79d,277.16d,301.03d,324.32d)
 W4=@(235.80206526931601117197583938d,278.46d,204.47d,218.35d,235.41d)
 W5=@(191.43815251533497700872494471d,220.43d,168.91d,174.35d,190.28d)
}
$priceSmart=@{
 Ebit=0.261017d; Pretax=0.227698d; Tax=0.061112d
 Capital26=(1.455350d+0.001861d+0.064591d+0.102954d+0.022698d); Capital25=(1.247372d+0.012286d+0.038675d+0.147922d)
}
$priorBookCapital=@{Equity=29.164d; Debt=5.788d; Lease=1.479d; CashAndInvestments=15.284d}
$fy26TaxAdjustments=0.155d
$fy26GrossTariffCredit=0.174d
$distress=@{Inventory=0.7d;Receivable=0.9d;Ppe=0.57d;Other=0.22d;Current=0.7d;Lease=0.4d;Long=0.75d;Priority=2.5d;Period=5;Probability=0.01d}
# These are the model's input driver curves. Its calculated schedules do not feed the rebuild.
$cases = [ordered]@{
 W1 = @{
    Name='Warehouse Compounding'; Probability=0.60d; G=0.0325d; R=0.130d; Spread=0d
    USComp=@(5.5d,5.0d,4.1d,2.75d); CAComp=@(5.1d,4.7d,3.9d,2.75d); IntlComp=@(6.0d,5.5d,4.5d,3.1d)
    USNew=@(2.4d,2.3d,1.9d,0.85d); CANew=@(2.4d,2.2d,1.8d,0.85d); IntlNew=@(2.9d,2.8d,2.5d,1.25d)
    USMembers=@(3.8d,3.6d,3.2d,2.3d); CAMembers=@(3.9d,3.6d,3.2d,2.3d); IntlMembers=@(5.3d,5.0d,4.4d,3.1d)
    Yield=@(1.45d,1.40d,1.35d,1.05d); Gross=@(11.13d,11.17d,11.23d,11.20d,11.20d)
    Sga=@(8.85d,8.85d,8.84d,8.82d,8.82d); WC=@(-4.50d,-4.50d,-4.48d,-4.45d,-4.40d)
    Dna=@(0.90d,0.93d,0.95d,0.98d,1.02d); Capex=@(2.30d,2.26d,2.15d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
 W2 = @{
    Name='International Replication'; Probability=0.20d; G=0.0350d; R=0.135d; Spread=0d
    USComp=@(5.5d,5.0d,4.1d,2.8d); CAComp=@(5.1d,4.7d,4.0d,2.8d); IntlComp=@(6.4d,6.8d,6.4d,3.45d)
    USNew=@(2.4d,2.3d,1.9d,0.9d); CANew=@(2.4d,2.2d,1.8d,0.9d); IntlNew=@(4.1d,5.0d,5.3d,1.6d)
    USMembers=@(3.8d,3.6d,3.2d,2.4d); CAMembers=@(3.9d,3.6d,3.2d,2.4d); IntlMembers=@(6.2d,7.2d,7.5d,4.2d)
    Yield=@(1.45d,1.40d,1.35d,1.05d); Gross=@(11.12d,11.15d,11.18d,11.22d,11.30d)
    Sga=@(8.91d,8.94d,8.96d,8.90d,8.80d); WC=@(-4.38d,-4.23d,-4.10d,-4.20d,-4.36d)
    Dna=@(0.90d,0.94d,0.98d,1.07d,1.12d); Capex=@(2.55d,2.68d,2.72d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
 W3 = @{
    Name='Retail Media'; Probability=0.05d; G=0.0325d; R=0.130d; Spread=0d
    USComp=@(5.5d,5.0d,4.1d,2.75d); CAComp=@(5.1d,4.7d,3.9d,2.75d); IntlComp=@(6.0d,5.5d,4.5d,3.1d)
    USNew=@(2.4d,2.3d,1.9d,0.85d); CANew=@(2.4d,2.2d,1.8d,0.85d); IntlNew=@(2.9d,2.8d,2.5d,1.25d)
    USMembers=@(3.8d,3.6d,3.2d,2.3d); CAMembers=@(3.9d,3.6d,3.2d,2.3d); IntlMembers=@(5.3d,5.0d,4.4d,3.1d)
    Yield=@(1.45d,1.40d,1.35d,1.05d); Gross=@(11.13d,11.17d,11.23d,11.20d,11.20d)
    Sga=@(8.85d,8.85d,8.84d,8.82d,8.82d); WC=@(-4.50d,-4.49d,-4.47d,-4.44d,-4.39d)
    Dna=@(0.90d,0.94d,0.97d,1.02d,1.04d); Capex=@(2.36d,2.33d,2.21d)
    Med=@(0.015d,0.09d,0.21d,0.55d,0.62d); MediaMargin=@(0d,22d,34d,43d,30d)
 }
 W4 = @{
    Name='Membership Erosion'; Probability=0.10d; G=0.0275d; R=0.110d; Spread=0.004d
    USComp=@(3.9d,2.8d,2.4d,2.2d); CAComp=@(4.3d,3.6d,3.0d,2.4d); IntlComp=@(5.8d,5.3d,4.3d,3.0d)
    USNew=@(2.1d,1.65d,1.20d,0.65d); CANew=@(2.2d,1.8d,1.40d,0.65d); IntlNew=@(2.7d,2.6d,2.0d,0.9d)
    USMembers=@(2.0d,0.65d,0.65d,1.65d); CAMembers=@(2.8d,1.95d,1.7d,1.9d); IntlMembers=@(4.7d,4.3d,3.6d,2.8d)
    Yield=@(1.15d,0.75d,0.70d,0.90d); Gross=@(11.12d,11.10d,11.07d,11.04d,11.04d)
    Sga=@(8.88d,8.93d,8.98d,9.05d,9.02d); WC=@(-4.46d,-4.23d,-4.02d,-3.78d,-3.70d)
    Dna=@(0.90d,0.94d,0.98d,1.01d,1.03d); Capex=@(2.24d,2.10d,1.91d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
 W5 = @{
    Name='Cost Parity'; Probability=0.04d; G=0.0250d; R=$null; Spread=0.009d
    USComp=@(4.0d,3.3d,2.45d,1.95d); CAComp=@(4.2d,3.6d,2.65d,2.14d); IntlComp=@(5.3d,4.7d,3.6d,2.8d)
    USNew=@(2.05d,1.7d,1.1d,0.55d); CANew=@(2.1d,1.8d,1.25d,0.55d); IntlNew=@(2.6d,2.4d,1.85d,0.85d)
    USMembers=@(2.7d,2.15d,1.85d,1.6d); CAMembers=@(3.2d,2.55d,2.05d,1.8d); IntlMembers=@(4.8d,4.25d,3.45d,2.75d)
    Yield=@(1.2d,1.05d,0.90d,0.90d); Gross=@(11.11d,11.05d,10.99d,10.68d,10.55d)
    Sga=@(8.89d,8.93d,8.98d,9.08d,9.02d); WC=@(-4.40d,-4.12d,-3.82d,-3.25d,-2.90d)
    Dna=@(0.90d,0.94d,0.99d,1.05d,1.07d); Capex=@(2.36d,2.31d,2.21d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
}

function Sum-Amounts($items) {
    $sum=0d
    foreach($item in $items){ $sum += [decimal]$item }
    $sum
}
function Check([decimal]$a,[decimal]$b,[string]$label,[decimal]$tolerance=0.00000000001d) {
    if([Math]::Abs($a-$b) -gt $tolerance){ throw "$label differs ($a versus $b)." }
}
function Factor([decimal]$rate,[int]$period) {
    $product=1d
    for($i=0;$i -lt $period;$i++){ $product*=1d+$rate }
    $product
}
Check (121d/(Factor 0.1d 2)) 100d 'Known two-year PV'
$r=$treasury+$erp
$history=@(foreach($key in $historyInputs.Keys){
    $h=$historyInputs[$key]
    $ebit=$h.Rev-$h.Cost-$h.Sga
    $pre=$ebit-$h.Interest+$h.Other
    Check ($h.Sales+$h.Fees) $h.Rev "$key revenue"
    [pscustomobject]@{Period=$key;Revenue=$h.Rev;EBIT=$ebit;NI=$pre-$h.Tax;Dna=$h.Dna;Capex=$h.Capex
        WC=-(Sum-Amounts $h.Wc);Cfo=$h.Cfo;Sbc=$h.Sbc;CashTaxRate=$h.CashTax/$pre;Gross=1d-$h.Cost/$h.Sales}
})
$fy=$historyInputs.FY26
$cashAugust=$f.Cash+$f.Investments-$f.Card
$debt0=$f.Notes+$f.FinanceShort+$f.FinanceLong
$augCA=$f.CurrentAssets-$cashAugust
$augCL=$f.CurrentLiabs-$f.ShortNotes-$f.OpLeaseShort-$f.FinanceShort
$opLease=$f.OpLeaseShort+$f.OpLeaseLong
$otherLiab=$f.OtherLongLiabs-$f.FinanceLong
$augCapital=$f.Equity+$debt0-$cashAugust+$a.Reserve+$a.Restricted
$L=$debt0/$augCapital
Check ($augCA+$a.Reserve+$a.Restricted+$f.Ppe+$f.OpRou+$f.OtherLongAssets-$augCL-$opLease-$otherLiab) $augCapital 'Filed operating capital'
Check (Sum-Amounts $f.Segment) $fy.Rev 'Filed segments'
$firstDays=($valuation-[datetime]'2026-08-30').Days
$nextDays=($valuation.AddYears(1)-[datetime]'2027-08-29').Days
$mix=@($f.Segment | ForEach-Object {$_/$fy.Rev})
$geoWeights=@(for($i=0;$i -lt 3;$i++){ $mix[$i]*(1d+$a.ActualComp[$i]) })
$geoTotal=Sum-Amounts $geoWeights
$stub=@(for($i=0;$i -lt 3;$i++){
    $p=$mix[$i]
    $nine=$a.LatestNine*$geoWeights[$i]/$geoTotal
    $oldNov=($a.Prior13-$a.PriorNine)*$p*29d/28d
    $feeBase=$a.PriorQ1Fees*$p*$firstDays/84d
    $feeFactor=(1d+$a.FeeVolume[$i])*(1d+$a.FeeYield[$i])
    [pscustomobject]@{
        AnnualSales=$nine+($fy.Sales-$a.PriorNine)*$p*(1d+$a.Comp[$i]+$a.New[$i])
        AnnualFees=$fy.Fees*$p*$feeFactor
        PartialSales=$nine+$oldNov*(1d+$a.November[$i]);PartialFees=$feeBase*$feeFactor
        OldPartial=$a.PriorNine*$p+$oldNov+$feeBase; ActualNine=$nine
    }
})
Check (Sum-Amounts $stub.ActualNine) $a.LatestNine 'Published September-October sales'
$octNov=(Sum-Amounts $stub.PartialSales)+(Sum-Amounts $stub.PartialFees)
$runRate=$fy.Rev-(Sum-Amounts $stub.OldPartial)+$octNov
$cashRelease=$a.PriorQ1Wc*$a.CashFraction
$preCfo=($a.PriorQ1Cfo-$a.PriorQ1Wc)*$octNov/$a.PriorQ1Rev+$cashRelease
$seasonalWeight=$a.PriorQ1Capex/$fy.Capex*$firstDays/84d
$preCapex=$a.Capex27*$seasonalWeight
$preDna=$a.PriorQ1Dna*$octNov/$a.PriorQ1Rev
$cashNovember=$cashAugust+$preCfo+$a.Tariffs-$preCapex-$a.Special-$a.OrdinaryPerShare*$a.Basic/1000d-$a.Buyback-$a.PriorAwardTaxes
$excess=$cashNovember-$a.Reserve-$a.Restricted
$p1Capex=$a.Capex27-$preCapex+$a.Capex28*$seasonalWeight*$nextDays/$firstDays
$novCA=$augCA+$a.AssetBuild
$novCL=$augCL+$a.AssetBuild+$cashRelease
$novWC=$novCA+$a.Reserve-$novCL
$novPpe=$f.Ppe+$preCapex-$preDna
$novIC=$novWC+$novPpe+$f.OpRou+$f.OtherLongAssets+$a.Restricted-$opLease-$otherLiab

function Curve([decimal[]]$values,[int[]]$years,[int]$t) {
    for($j=1;$j -lt $years.Count;$j++){
        if($t -le $years[$j]){
            return ($values[$j-1]+($values[$j]-$values[$j-1])*($t-$years[$j-1])/($years[$j]-$years[$j-1]))/100d
        }
    }
    throw 'Year outside curve.'
}
function Commercial($c) {
    $names=@('US','CA','Intl')
    $sales=@(0d,0d,0d)
    $fees=@(0d,0d,0d)
    for($y=1;$y -le 10;$y++){
        $t=[Math]::Max($y,2)
        for($i=0;$i -lt 3;$i++){
            $geo=$names[$i]
            $volume=1d+(Curve $c["$($geo)Comp"] @(2,3,5,10) $t)+(Curve $c["$($geo)New"] @(2,3,5,10) $t)
            $member=(1d+(Curve $c["$($geo)Members"] @(2,3,5,10) $t))*(1d+(Curve $c.Yield @(2,3,5,10) $t))
            if($y -eq 1){
                $s=$stub[$i]
                $sales[$i]=$s.AnnualSales+$s.PartialSales*($volume*$nextDays/$firstDays-1d)
                $fees[$i]=$s.AnnualFees+$s.PartialFees*($member*$nextDays/$firstDays-1d)
            }else{
                $sales[$i]*=$volume
                $fees[$i]*=$member
            }
        }
        $m=Sum-Amounts $sales
        $membership=Sum-Amounts $fees
        $ad=$sales[0]*(Curve $c.Med @(1,2,3,5,10) $y)
        $adMargin=Curve $c.MediaMargin @(1,2,3,5,10) $y
        $gross=Curve $c.Gross @(1,2,3,5,10) $y
        $sga=$m*(Curve $c.Sga @(1,2,3,5,10) $y)
        $ebit=$m*($gross-$sbcRate)-$sga+$membership+$ad*$adMargin
        [pscustomobject]@{
            Year=$y;Rev=$m+$membership+$ad; Ebit=$ebit; Cogs=$m*(1d-$gross)+$ad*(1d-$adMargin); Sga=$sga; Sbc=$m*$sbcRate
            Geo=@(($sales[0]+$fees[0]+$ad),($sales[1]+$fees[1]),($sales[2]+$fees[2]))
            WC=Curve $c.WC @(1,2,3,5,10) $y; Dna=Curve $c.Dna @(1,2,3,5,10) $y
        }
    }
}

function Evaluate($c,$ops,[int]$correction,[decimal]$discount,[decimal]$debtShare,[bool]$hold) {
    $coupon=$treasury+$aa+$c.Spread
    $g=$c.G
    $terminalReturn=$c.R
    $baseReturn=$c.R
    if($null -eq $terminalReturn){$terminalReturn=$discount;$baseReturn=$r}
    $leaseStock=0d
    $fixedAssets=$a.Restricted
    $fixedLiabs=0d
    if($correction -ge 1){ $leaseStock=$f.FinanceRou }
    if($correction -ge 2){ $fixedAssets+=$f.Goodwill }
    if($correction -ge 3){ $fixedAssets+=$f.DeferredAsset; $fixedLiabs=$f.DeferredLiab }
    $varAssets=$f.OtherLongAssets-$leaseStock-($fixedAssets-$a.Restricted)+$f.OpRou
    $varLiabs=$otherLiab+$opLease-$fixedLiabs
    $fixedCapitalPayable=0d
    if($correction -ge 4){ $fixedCapitalPayable=$f.CapitalPayable }
    # Apply to aggregate liabilities because Costco does not identify the balance-sheet line.
    $varNet=$varAssets-$varLiabs+$fixedCapitalPayable
    $cashRatio=$a.Reserve/$runRate
    $p10=$ops[-1]
    $rev11=$p10.Rev*(1d+$g)
    $p11NetWorkingAndOther=$g*$p10.Rev*($p10.WC+$cashRatio+$varNet/$runRate)
    $targetNet=$p10.Ebit*(1d+$g)*(1d-$tax)*$g/$baseReturn
    $capexEnd=$p10.Dna+($targetNet-$p11NetWorkingAndOther)/$rev11-$leaseRate

    $date=$valuation
    $debt=$debt0
    $equity=$novIC-$debt0
    $facilities=$novPpe
    if($correction -ge 1){
        $openingAmort=$preDna*$f.FinanceAmort/$fy.Dna
        $facilities+=$openingAmort
        $leaseStock-=$openingAmort
    }
    $working=$novWC
    $otherNet=$varNet
    $lastRevenue=$runRate
    $pv=0d
    $p5=$null
    $rows=@(foreach($op in $ops){
        $t=$op.Year
        $rev=$op.Rev
        $ebit=$op.Ebit
        $sga=$op.Sga
        $dnaRate=$op.Dna
        $wcRate=$op.WC
        $endDate=$date.AddYears(1)
        if($t -eq 1){ $capRate=$p1Capex/$rev }
        else { $capRate=Curve ($c.Capex+@($capexEnd*100d)) @(2,3,5,10) $t }
        if($hold -and $t -gt 5){
            $capRate=$p5.CapexRatio; $dnaRate=$p5.DnaRatio; $wcRate=$p5.WcRatio
            $ebit=$rev*$p5.Margin
            $sga=$rev-$op.Cogs-$op.Sbc-$ebit
        }

        $level=$rev/$runRate
        $closeWorking=$rev*($wcRate+$cashRatio)
        $changeWC=$closeWorking-$working
        $closeOther=$varNet*$level
        $leaseAdd=$rev*$leaseRate
        $otherInvest=$closeOther-$otherNet+$leaseAdd
        $capex=$rev*$capRate
        $dna=$rev*$dnaRate
        $netInvest=$capex-$dna+$changeWC+$otherInvest
        $newDebt=$netInvest*$debtShare
        $interest=$fy.Interest+($debt-$debt0)*$coupon
        foreach($note in $maturities){
            if($note.Date -gt $endDate){continue}
            $yearDays=[decimal]($endDate-$date).Days
            $daysReplaced=[Math]::Min($yearDays,[decimal]($endDate-$note.Date).Days)
            $interest+=$note.Face*($coupon-$note.Old)*$daysReplaced/$yearDays
        }
        $preTax=$ebit-$interest
        $incomeTax=[Math]::Max(0d,$preTax)*$tax
        $netIncome=$preTax-$incomeTax
        $ocf=$netIncome+$dna-$capex-$changeWC-$otherInvest+$newDebt
        $debt+=$newDebt
        $equity+=$netIncome-$ocf
        if($correction -ge 1){
            $leaseAmort=$dna*$f.FinanceAmort/$fy.Dna
            $leaseStock+=$leaseAdd-$leaseAmort
            $facilities+=$capex-$dna+$leaseAmort
        }else{ $facilities+=$capex+$leaseAdd-$dna }
        $assets=$novCA*$level+$rev*$cashRatio+$facilities+$leaseStock+$varAssets*$level+$fixedAssets
        $liabs=$novCA*$level-$rev*$wcRate+$varLiabs*$level+$fixedLiabs-$fixedCapitalPayable*($level-1d)
        Check $assets ($liabs+$debt+$equity) "Balance in P$t"
        Check $ebit ($rev-$op.Cogs-$sga-$op.Sbc) "EBIT in P$t"
        Check $rev (Sum-Amounts $op.Geo) "Revenue in P$t"
        $present=$ocf/(Factor $discount $t)
        $pv+=$present
        $row=[pscustomobject]@{
            P=$t; End=$endDate.ToString('yyyy-MM-dd'); Rev=$rev; Growth=$rev/$lastRevenue-1d; Ebit=$ebit; Margin=$ebit/$rev
            Region=$op.Geo; Cogs=$op.Cogs; Sga=$sga; Sbc=$op.Sbc; Interest=$interest; Tax=$incomeTax; NI=$netIncome
            Capex=$capex; Dna=$dna; WC=$changeWC; Other=$otherInvest; Investment=$netInvest; Borrow=$newDebt; OCF=$ocf; PV=$present
            CapexRatio=$capRate; DnaRatio=$dnaRate; WcRatio=$wcRate; Assets=$assets; Liabs=$liabs; Debt=$debt; Equity=$equity
            Property=$facilities; FinanceRou=$leaseStock; DebtToEbitda=$debt/($ebit+$dna)
        }
        if($t -eq 5){$p5=$row}
        $row
        $date=$endDate; $working=$closeWorking; $otherNet=$closeOther; $lastRevenue=$rev
    })
    $last=$rows[-1]
    $interest11=$fy.Interest+($debt-$debt0)*$coupon
    foreach($note in $maturities){$interest11+=$note.Face*($coupon-$note.Old)}
    $nopat=$last.Ebit*(1d+$g)*(1d-$tax)
    $net11=$nopat-$interest11*(1d-$tax)
    $inv11=$g*$nopat/$terminalReturn
    $borrow11=$inv11*$debtShare
    $owner11=$net11-$inv11+$borrow11
    $term=$owner11/($discount-$g)
    $termPv=$term/(Factor $discount 10)
    $dna11=$last.Dna*(1d+$g)
    $nonCash11=($working+$otherNet)*$g
    $capex11=$inv11+$dna11-$nonCash11-$rev11*$leaseRate
    Check $inv11 ($capex11-$dna11+$nonCash11+$rev11*$leaseRate) 'P11 investment'
    if(!$hold -and $discount -eq $r){
        Check ($capex11/$rev11) $last.CapexRatio 'P10 and P11 sustainable capex ratio'
        if([Math]::Abs($last.Growth-$g) -gt 0.02d){throw 'Growth fade check failed.'}
    }
    $equityPsh=($pv+$termPv+$excess)*1000d/$shares
    [pscustomobject]@{
        Value=[Math]::Max(0d,$equityPsh); RawValue=$equityPsh; Rows=$rows; PV=$pv; TerminalPV=$termPv; Term=$term; R=$terminalReturn; G=$g
        InvestShare=$g/$terminalReturn; Nopat11=$nopat; Invest11=$inv11; Borrow11=$borrow11; NI11=$net11; Owner11=$owner11
        Capex11=$capex11; Rev11=$rev11; PeakDebt=($rows.DebtToEbitda | Measure-Object -Maximum).Maximum
        PeakBorrow=($rows.Borrow | Measure-Object -Maximum).Maximum
        AllHoldImpliedR=$g*$nopat/($last.CapexRatio*$rev11-$dna11+$nonCash11+$rev11*$leaseRate)
    }
}
function Recovery([int]$change,[decimal]$discount){
    $otherAsset=$augCA-$f.Inventory-$f.Receivable-$f.Card+$f.OtherLongAssets
    if($change -ge 2){$otherAsset-=$f.Goodwill}
    $proceeds=$a.Reserve+$f.Inventory*$distress.Inventory+($f.Receivable+$f.Card)*$distress.Receivable+$f.Ppe*$distress.Ppe+$otherAsset*$distress.Other
    $claims=$debt0+$f.Payables+($augCL-$f.Payables)*$distress.Current+$opLease*$distress.Lease+$otherLiab*$distress.Long+$distress.Priority
    $psh=($proceeds-$claims)*1000d/$shares/(Factor $discount $distress.Period)
    [pscustomobject]@{Value=[Math]::Max(0d,$psh);RawValue=$psh;Proceeds=$proceeds;Claims=$claims
        BreakEvenPpe=($claims-$proceeds+$f.Ppe*$distress.Ppe)/$f.Ppe}
}

$finalStep=3
if($CapitalPayableCashBasis){ $finalStep=4 }
$results=@(foreach($id in $cases.Keys){
    $c=$cases[$id]
    $ops=@(Commercial $c)
    $scenarios=@(0..$finalStep | ForEach-Object { Evaluate $c $ops $_ $r $L $false })
    Check $scenarios[0].Value $published[$id][0] "Modeled DCF $id"
    $old=@(
        (Evaluate $c $ops 0 ($r-0.01d) $L $false).Value
        (Evaluate $c $ops 0 ($r+0.01d) $L $false).Value
        (Evaluate $c $ops 0 $r 0d $false).Value
        (Evaluate $c $ops 0 $r $L $true).Value
    )
    for($i=0;$i -lt 4;$i++){Check $old[$i] $published[$id][$i+1] "Modeled sensitivity $id $i" 0.0051d}
    $done=$scenarios[-1]
    $held=Evaluate $c $ops $finalStep $r $L $true
    $last=$done.Rows[-1]
    $prev=$done.Rows[-2]
    [pscustomobject]@{
        ID=$id; Name=$c.Name; P=$c.Probability; Wave=@($scenarios.Value); Before=$scenarios[0]; After=$done
        Minus=(Evaluate $c $ops $finalStep ($r-0.01d) $L $false).Value; Plus=(Evaluate $c $ops $finalStep ($r+0.01d) $L $false).Value
        NoBorrow=(Evaluate $c $ops $finalStep $r 0d $false).Value; Hold=$held.Value; HoldImpliedR=$held.AllHoldImpliedR
        AddedRevenueMargin=($last.Ebit-$done.Rows[0].Ebit)/($last.Rev-$done.Rows[0].Rev)
        SamePeriodNopatOverInvestment=($last.Ebit-$prev.Ebit)*(1d-$tax)/$last.Investment
    }
})
$w6=@(0..$finalStep | ForEach-Object {Recovery $_ $r})
Check $w6[0].RawValue (-5.4896384201786743d) 'Modeled W6 raw value'
Check ((Sum-Amounts $results.P)+$distress.Probability) 1d 'Probabilities'
$weighted=@(for($i=0;$i -le $finalStep;$i++){Sum-Amounts @($results | ForEach-Object {$_.Wave[$i]*$_.P})})
$effects=@(for($i=1;$i -le $finalStep;$i++){$weighted[$i]-$weighted[$i-1]})
$peer=$priceSmart.Ebit*(1d-$priceSmart.Tax/$priceSmart.Pretax)/(($priceSmart.Capital25+$priceSmart.Capital26)/2d)
$oldCapital=$priorBookCapital.Equity+$priorBookCapital.Debt+$priorBookCapital.Lease
$latestCapital=$f.Equity+$debt0
$fy26Pretax=$history[0].EBIT-$fy.Interest+$fy.Other
$fy26Nopat=($history[0].EBIT-$fy26GrossTariffCredit)*(1d-($fy.Tax+$fy26TaxAdjustments)/$fy26Pretax)
$costcoReturn=$fy26Nopat/(($oldCapital+$latestCapital)/2d)
$costcoReturnExCash=$fy26Nopat/(($oldCapital+$latestCapital-$priorBookCapital.CashAndInvestments-$f.Cash-$f.Investments)/2d)
$comparisons=0
if($ComparePublished){
    # The original schedule is first read here, solely to compare with already-computed results.
    $stage03=& (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Json | ConvertFrom-Json
    $fields=[ordered]@{
        Rev='Revenue'; Ebit='EBIT'; Sbc='SBC'; Cogs='Cogs'; Sga='Sga'; Tax='Tax'; NI='NI'; Interest='Interest'
        Capex='Capex'; Dna='Dna'; WC='WC'; Other='Other'; Investment='NetInvestment'; Borrow='Borrow'
        OCF='OCF'; PV='PV'; Assets='OpAssets'; Liabs='OpLiabs'; Debt='Debt'; Equity='Equity'
    }
    foreach($outcome in $results){
        $reference=$stage03.Outcomes | Where-Object ID -eq $outcome.ID
        foreach($period in $outcome.Before.Rows){
            $refRow=$reference.Schedule[$period.P-1]
            foreach($field in $fields.Keys){
                Check $period.$field $refRow.($fields[$field]) "$($outcome.ID) P$($period.P) $field" 0.00000001d
                $comparisons++
            }
        }
    }
}
$report=[pscustomobject]@{
    Rate=$r; L=$L; Shares=$shares; History=$history; Results=$results; W6=$w6; Weighted=$weighted; Effects=$effects
    Comparisons=$comparisons; StartRevenue=$runRate
    FY27Revenue=(Sum-Amounts $stub.AnnualSales)+(Sum-Amounts $stub.AnnualFees); PartialRevenue=$octNov
    StubCfo=$preCfo; StubCapex=$preCapex; P1Capex=$p1Capex; Liquid=$cashNovember; Excess=$excess; IC=$augCapital; OpeningIC=$novIC
    PriorQ1Margin=$a.PriorQ1Ebit/$a.PriorQ1Rev; PriorQ4Margin=$a.PriorQ4Ebit/$a.PriorQ4Rev; PriceSmartROIC=$peer
    CostcoFY26ROIC=$costcoReturn; CostcoFY26ROICExCash=$costcoReturnExCash
    W6Minus=(Recovery $finalStep ($r-0.01d)).Value; W6Plus=(Recovery $finalStep ($r+0.01d)).Value
}
if($Json){$report | ConvertTo-Json -Depth 9 -Compress}
else{
    $report | Select-Object -Property * -ExcludeProperty History,Results,W6 | Format-List
    $history | Format-Table
    $results | Select-Object ID,P,Wave,Minus,Plus,NoBorrow,Hold | Format-Table -AutoSize
    $w6 | Format-Table -AutoSize
}
