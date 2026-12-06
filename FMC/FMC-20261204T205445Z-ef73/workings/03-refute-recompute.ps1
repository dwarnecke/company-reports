param([ValidateSet(0,1,2)] [int]$Stage=2, [switch]$Schedules)
$ErrorActionPreference='Stop'

# Import scalar and array driver declarations only. No valuation routines or output tables are used.
$inputFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$source = Get-Content -LiteralPath $inputFile -Raw
$first = $source.IndexOf('$ErrorActionPreference')
$last = $source.IndexOf('function Get-Max')
. ([scriptblock]::Create($source.Substring($first, $last-$first)))

# Primary-source inputs and reconstructed reserve timing, USD millions.
$FiledQ3 = @{ Shares=155.558399d; Cash=735.8d; Assets=7909.8d; Equity=9.5d; Debt=4177.7d; Restructure=152.2d; IssuanceCosts=43.7d; UnamortizedDiscounts=1.4d }
$TreasuryPar = 0.0508d
$MonthlyAdjustedPremium = 0.0462d
$Rate = $TreasuryPar+$MonthlyAdjustedPremium
$AccruedAtCutoff = $FiledQ3.Restructure-35d
$CurrentReserve = 90d
$NoncurrentReserve = $AccruedAtCutoff-$CurrentReserve
$NCIShare = 0.0006d
$CapitalFraction = $FiledQ3.Debt/($FiledQ3.Debt+$FiledQ3.Equity)
$TerminalGrowth = $Base.Growth
$Size5 = @{A=4005d; B=3649d; C=3115d; D=2804d}
$Size10 = @{A=5300d; B=4750d; C=3850d; D=3200d}
$ResearchTTM = @(
    @{Name='Sales'; Y25=3467.4d; Current9=1731.6d; Prior9=2384.1d},
    @{Name='EBIT'; Y25=-1628.3d; Current9=-1312.9d; Prior9=-211.7d},
    @{Name='NetIncomeCommon'; Y25=-2238.9d; Current9=-2534.8d; Prior9=-518.1d},
    @{Name='DA'; Y25=173.6d; Current9=124d; Prior9=130.5d}
)

function Smaller([decimal]$x,[decimal]$y) { if($x -lt $y){$x}else{$y} }
function Larger([decimal]$x,[decimal]$y) { if($x -gt $y){$x}else{$y} }
function Abs-Decimal([decimal]$x) { if($x -lt 0d){-$x}else{$x} }
function Fmt([decimal]$x) { $x.ToString('0.00000',[cultureinfo]::InvariantCulture) }
if (121d / ((1d+0.10d)*(1d+0.10d)) -ne 100d) { throw 'Decimal discount example failed' }
[decimal]$prob=0
foreach($case in $Cases){$prob+=$case.P; if($case.P -ge 0.10d -and ($case.P % 0.05d) -ne 0d){throw 'Probability increment'}}
if ((Abs-Decimal ($prob-1d)) -gt 0.000000001d) { throw 'Probabilities' }

function Make-Years($case) {
    $coreVectors=@{}
    foreach($cohort in $Cohorts){$coreVectors[$cohort.Name]=@(1d,1d)}
    $launches = if($case.Scale){$LaunchHigh}else{$LaunchLocal}
    $fiscal = [System.Collections.Generic.List[object]]::new()
    for($year=0;$year -lt 10;$year++) {
        $parts=@{ Insect=0d; Herb=0d; Fung=0d; Plant=0d; Launch=0d; COGS=0d }
        foreach($cohort in $Cohorts) {
            $j=$cohort.Name
            $priceChange=$cohort.Price[$year]
            $volumeChange=$cohort.Volume[$year]
            if(!$case.Hold -and $year -lt 7) {
                if($j -in @('Mix','Cyaz')) {
                    if($year -lt 3){$priceChange-=0.066d; $volumeChange-=0.057d}
                    else{$priceChange-=0.014d; $volumeChange-=0.024d}
                } elseif($j -ne 'Partner') {$priceChange-=0.007d; $volumeChange-=0.008d}
            }
            if($year -in 1..6 -and $j -ne 'Partner') {$priceChange+=$Base.CorePrice}
            $coreVectors[$j][0]*=(1d+$priceChange)
            $coreVectors[$j][1]*=(1d+$volumeChange)
            $quantity=$coreVectors[$j][1]*$Cycle[$year]/$CyclePrice[$year]
            $amount=$cohort.Anchor*$quantity*$coreVectors[$j][0]*$CyclePrice[$year]
            $parts[$cohort.Family]+=$amount
            $sumCost=if($j -eq 'Partner'){$amount*$cohort.CashUnitCost}else{$cohort.Anchor*$cohort.CashUnitCost*$quantity*$UnitCost[$year]}
            $parts.COGS+=$sumCost
        }
        foreach($product in $launches){
            $amount=$product.Hectares[$year]*$product.Price*$Cycle[$year]*$Base.Launch
            $parts[$product.Family]+=$amount
            $parts.Launch+=$amount
            $parts.COGS+=$amount*$product.Cost/$CyclePrice[$year]
        }
        $sales=$parts.Insect+$parts.Herb+$parts.Fung+$parts.Plant
        $parts['Sales']=$sales
        $parts.COGS+=($Overhead[$year]+$FadeScaleOverhead[$year])*$case.Fixed+$Base.Cost*$sales*$CostPhase[$year]
        $parts['Selling']=$FixedSelling[$year]*$case.Fixed+0.049d*$sales+0.025d*$parts.Launch
        $parts['Research']=$ResearchFixed[$year]*$case.Fixed+0.030d*$parts.Launch
        $parts['SBC']=25d+0.90d*$year
        $parts['PlantDA']=0.017d*$sales
        $parts['Amort']=$IntangAmort[$year]
        $parts['Capex']=$Base.Capex*(0.024d*$sales+0.030d*$parts.Launch)
        $parts['Rights']=0.003d*$sales+0.005d*$parts.Launch
        $fiscal.Add($parts)
    }
    $stub=@{ Sales=1090d; Insect=506.85d; Herb=392.4d; Fung=119.9d; Plant=70.85d; Launch=72d; COGS=647d; Selling=155d; Research=62d; SBC=6d; PlantDA=15.96d; Amort=26.04d; Capex=24d*$Base.Capex; Rights=4d }
    # 1090 EBITDA bridge: cash COGS plus SG&A, research and SBC equals 870.
    for($y=0;$y -lt 10;$y++) {
        $current=@{}
        foreach($name in $stub.Keys){
            $value=$fiscal[$y][$name]*(1d-0.32d*27d/92d)
            if($y -eq 0){$value+=$stub[$name]*27d/92d}
            else{$value+=$fiscal[$y-1][$name]*0.32d*27d/92d}
            $current[$name]=$value
        }
        $current
    }
}

function Start-Ledger([int]$revision) {
    $elapsed=65d/92d
    $earnings=178d*$elapsed-$FiledQ3.Debt*0.0715d*65d/365d-11d-35d-0.5d
    $receivables=1723.1d+$earnings+(42d-24d)*$elapsed-12d-210d+170d
    $ordinaryAccrual=735.4d
    $otherLong=404.4d
    $projectReserve=0d
    if($revision -ge 1){$ordinaryAccrual-=$CurrentReserve; $otherLong-=$NoncurrentReserve; $projectReserve=$AccruedAtCutoff}
    $coreWC=$receivables+1326.5d+472.6d-723.9d-237.8d-$ordinaryAccrual-601.9d-51.6d-105d
    @{
        Cash=$FiledQ3.Cash; WC=$coreWC; Preorder=200d; PPE=491.9d+(24d-15.96d)*$elapsed; IP=1995.9d-26.04d*$elapsed
        OtherAssets=844.6d; Environment=554d; OtherLong=$otherLong; Pension=19.8d; HeldNet=282.6d; Reserve=$projectReserve
        Debt=$FiledQ3.Debt; Equity=$FiledQ3.Equity+$earnings
    }
}

function Recompute($case,[int]$revision,[decimal]$discount,[bool]$newFunding=$true,[bool]$freeze=$false) {
    if($case.ID -eq 'E') {
        $estate=735.8d+0.80d*1723.1d+0.55d*1326.5d+0.45d*472.6d+0.65d*(491.9d+1995.9d)+$Base.Disposals+0.20d*844.6d
        $bondClaim=$FiledQ3.Debt
        if($revision -ge 2){$bondClaim+=$FiledQ3.IssuanceCosts+$FiledQ3.UnamortizedDiscounts}
        $claims=$bondClaim+723.9d+67.8d+200d+0.55d*(735.4d+811.9d)+51.6d+105d+19.8d+0.75d*566d+0.40d*404.4d+165d+28.9d
        $raw=($estate-$claims)/((1d+$discount)*(1d+$discount))/$FiledQ3.Shares
        return [pscustomobject]@{ID='E'; Raw=$raw; Value=(Larger 0d $raw); Estate=$estate; Claims=$claims}
    }
    $begin=Start-Ledger $revision
    $calendar=@(Make-Years $case)
    $advance=if($case.Scale){$KnownPositive}else{$KnownLocal}
    $previous=$begin
    $rows=[System.Collections.Generic.List[object]]::new()
    [decimal]$discountDenominator=1d
    [decimal]$explicitPV=0d
    for($y=0;$y -lt 10;$y++) {
        $c=$calendar[$y]
        $cap=$c.Capex
        $da=$c.PlantDA+$c.Amort
        $project=$RestructuringCash[$y]
        if($y -lt 3){$project*=$Base.Project}
        $revenue=$c.Sales
        $opCosts=$c.COGS+$c.Selling+$c.Research+$c.SBC+$project
        $profit=$revenue-$opCosts-$da
        $ar=$revenue*($Dso[$y]/365d+$Base.WC*$CostPhase[$y])
        $inv=$c.COGS*$Dio[$y]/365d
        $ap=$c.COGS*$Dpo[$y]/365d
        $prepaids=$revenue*0.110d
        $rebates=0.078d*$revenue
        if($y -eq 0){$rebates+=100d}
        $customer=$revenue*$AdvanceRatio[$y]
        $currentLiabs=$ap+$customer+$rebates+$revenue*(0.144d+0.014d)+105d
        $working=$ar+$inv+$prepaids-$currentLiabs
        $cash=Larger 440d ($revenue*0.122d)
        if($y -eq 0){$cash+=90d}
        if($y -eq 1){$cash+=40d}
        $plantDep=$c.PlantDA
        if($freeze -and $y -gt 6){
            $basis=$rows[6]
            $scale=$revenue/$basis.Sales
            $profit=$basis.EBIT*$scale; $da=$basis.DA*$scale; $plantDep=0.54d*$da
            $cap=$basis.Capex*$scale; $ar+=$basis.WC*$scale-$working; $working=$basis.WC*$scale
            $cash=$basis.Cash*$scale
        }
        $coupon=$BankRate[$y]+$case.Refi*$PremiumPhase[$y]+$Base.Refi*$CostPhase[$y]
        $interest=$coupon*$previous.Debt
        $pretax=$profit-$interest
        $positive=Larger 0d $pretax
        $credit=Smaller ($positive*0.10d) ($CreditAmount[$y])
        $tax=Larger 7d ($positive*$Base.Tax-$credit)
        $income=$pretax-$tax-$NCIShare*$revenue
        $changeWC=($working+$cash-$advance[$y])-($previous.WC+$previous.Cash-$previous.Preorder)
        $env=$EnvironmentalCash[$y]*$Base.Legacy
        $oldClaims=$OtherLegacyCash[$y]*$Base.Legacy
        $pensionSettlement=$PensionCash[$y]
        $dispose=0d
        if($y -eq 0){$dispose=$Base.Disposals}
        $other=$c.Rights+$env+$oldClaims+$pensionSettlement-$dispose
        $invest=$changeWC+$other+$cap-$da
        $ebitda=$profit+$da+$project
        $limit=$LeverageCeilings[$y]; $coverage=$MinCover[$y]
        if($case.ID -eq 'C' -and $y -in 2..5){$limit=4.50d;$coverage=3d}
        if($case.ID -eq 'D' -and $y -in 1..6){$limit=5.50d;$coverage=2.30d}
        $qualified=Larger 0d ($cash-250d)
        $new=0d
        if($newFunding -and $y -ge 5){$new=(Smaller $CapitalFraction 0.15d)*(Larger 0d $invest)}
        $paydown=$case.Pay[$y]+$dispose
        $limitDebt=Smaller ($ebitda*$limit+$qualified) ($ebitda/($coupon*$coverage))
        $changeDebt=Smaller ($new-$paydown) ((Larger 0d $limitDebt)-$previous.Debt)
        $own=$income-$invest+$changeDebt
        $retireAccrued=Smaller $previous.Reserve $project
        $equity=$previous.Equity+$income-$own+$retireAccrued
        if($dispose -gt 0d){$equity+=$dispose-$previous.HeldNet}
        $ppe=$previous.PPE+$cap-$plantDep
        $ip=$previous.IP+$c.Rights-$da+$plantDep
        $debt=$previous.Debt+$changeDebt
        $payables=$currentLiabs+$advance[$y]+($previous.Environment-$env)+($previous.OtherLong-$oldClaims)+($previous.Pension-$pensionSettlement)+($previous.Reserve-$retireAccrued)
        $assets=$cash+$ar+$inv+$prepaids+$ppe+$ip+$previous.OtherAssets
        $gap=$assets-$payables-$debt-$equity
        if((Abs-Decimal $gap) -gt 0.000001d){throw "Rebuild balance difference $gap $($case.ID) $y"}
        if((Abs-Decimal ($revenue-($c.Insect+$c.Herb+$c.Fung+$c.Plant))) -gt 0.000001d){throw 'Revenue category sum'}
        $discountDenominator*=(1d+$discount)
        $explicitPV+=$own/$discountDenominator
        $row=[pscustomobject]@{
            ID=$case.ID; P=$y+1; Sales=$revenue; EBIT=$profit; DA=$da; Capex=$cap; Tax=$tax; Interest=$interest; NI=$income
            WC=$working; WCInvestment=$changeWC; OtherInvestment=$other; Borrow=$changeDebt; Owner=$own; PV=$own/$discountDenominator
            Assets=$assets; Liabilities=$payables; Debt=$debt; Equity=$equity; Cash=$cash; Preorder=$advance[$y]; Gap=$gap
            PPE=$ppe; IP=$ip; OtherAssets=$previous.OtherAssets; Environment=$previous.Environment-$env; OtherLong=$previous.OtherLong-$oldClaims
            Pension=$previous.Pension-$pensionSettlement; HeldNet=0d; Reserve=$previous.Reserve-$retireAccrued
        }
        $rows.Add($row)
        $previous=$row
    }
    $end=$rows[9]
    $futureSales=$end.Sales*(1d+$TerminalGrowth)
    $futureEBIT=$end.EBIT*(1d+$TerminalGrowth)
    $futureInterest=$end.Debt*($BankRate[9]+$case.Refi+$Base.Refi)
    $futureProfit=$futureEBIT-$futureInterest
    $futureTax=Larger 7d ((Larger 0d $futureProfit)*$Base.Tax)
    $netProfit=$futureProfit-$futureTax-$futureSales*$NCIShare-($EnvironmentalCash[9]+$OtherLegacyCash[9])*$Base.Legacy*(1d+$TerminalGrowth)
    $reinvest=$TerminalGrowth/$discount*$futureEBIT*(1d-$Base.Tax)
    $terminalBorrow=0d
    if($newFunding){$terminalBorrow=$CapitalFraction*$reinvest}
    $terminalPV=($netProfit-$reinvest+$terminalBorrow)/($discount-$TerminalGrowth)/$discountDenominator
    $raw=($explicitPV+$terminalPV+$Excess)/$FiledQ3.Shares
    [pscustomobject]@{ ID=$case.ID; Value=(Larger 0d $raw); Raw=$raw; Explicit=$explicitPV; Terminal=$terminalPV; NetInvestment=$reinvest; NOPAT=$futureEBIT*(1d-$Base.Tax); TermBorrow=$terminalBorrow; Rows=$rows; Opening=$begin }
}

function Run([int]$revision,[decimal]$r,[bool]$newFunding=$true,[bool]$freeze=$false){
    foreach($case in $Cases){Recompute $case $revision $r $newFunding $freeze}
}
function Weighted($values,[bool]$rounded=$false){
    [decimal]$v=0d
    for($i=0;$i -lt $Cases.Count;$i++){
        $amount=$values[$i].Value
        if($rounded){$amount=[decimal]::Round($amount,2)}
        $v+=$Cases[$i].P*$amount
    }
    return $v
}

foreach($line in $ResearchTTM){'TTM {0}: {1}' -f $line.Name,($line.Y25+$line.Current9-$line.Prior9)}
$old=@(Run 0 $Rate)
$intermediate=@(Run 1 $Rate)
$final=@(Run $Stage $Rate)
$lower=@(Run $Stage ($Rate-0.01d))
$higher=@(Run $Stage ($Rate+0.01d))
$debtFree=@(Run $Stage $Rate $false)
$held=@(Run $Stage $Rate $true $true)
'ID|Original|ReserveOnly|Final|Raw|RateDown|RateUp|NoNewBorrow|NoFade'
for($i=0;$i -lt $Cases.Count;$i++){
    $v=@($old[$i].Value,$intermediate[$i].Value,$final[$i].Value,$final[$i].Raw,$lower[$i].Value,$higher[$i].Value,$debtFree[$i].Value,$held[$i].Value) | ForEach-Object {Fmt $_}
    $Cases[$i].ID+'|'+($v -join '|')
    if($Cases[$i].ID -eq 'E'){
        'Estate|'+(Fmt $final[$i].Estate)+'|Claims|'+(Fmt $final[$i].Claims)
    }else{
        $result=$final[$i]; $p5=$result.Rows[4].Sales; $p10=$result.Rows[9].Sales
        'Diagnostics|'+$result.ID+'|'+((@($p5,$p10,($p5/$Size5[$result.ID]-1d),($p10/$Size10[$result.ID]-1d),$result.NOPAT,$result.NetInvestment,$result.TermBorrow,$result.Explicit,$result.Terminal) | ForEach-Object {Fmt $_}) -join '|')
        if($Schedules){
            'ID|P|Sales|EBIT|DA|Capex|Interest|Tax|NI|WCInvest|Other|Borrow|Owner|PV|Assets|OpLiabilities|Debt|Equity|Reserve|Gap'
            foreach($row in $result.Rows){
                $names=@('Sales','EBIT','DA','Capex','Interest','Tax','NI','WCInvestment','OtherInvestment','Borrow','Owner','PV','Assets','Liabilities','Debt','Equity','Reserve','Gap')
                $row.ID+'|'+$row.P+'|'+(($names | ForEach-Object {Fmt $row.$_}) -join '|')
            }
        }
    }
}
'Weighted|'+((@((Weighted $old),(Weighted $intermediate),(Weighted $final),(Weighted $final $true),(Weighted $lower),(Weighted $higher),(Weighted $debtFree),(Weighted $held)) | ForEach-Object {Fmt $_}) -join '|')
for($i=0;$i -lt 2;$i++){
    [decimal]$revenue=0d; [decimal]$ni=0d
    for($k=0;$k -lt 4;$k++){$revenue+=$Cases[$k].P*$final[$k].Rows[$i].Sales;$ni+=$Cases[$k].P*$final[$k].Rows[$i].NI}
    'ProbabilityWeightedOperating|'+($i+1)+'|'+((@($revenue,$ni,($ni/$FiledQ3.Shares),($revenue/0.85d),($ni/0.85d),($ni/0.85d/$FiledQ3.Shares))|ForEach-Object {Fmt $_}) -join '|')
}
