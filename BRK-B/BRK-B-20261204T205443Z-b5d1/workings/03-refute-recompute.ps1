param([switch]$NovemberBridge,[switch]$CorporateBHFC,[switch]$RetailPower,[switch]$NeutralAuto,[decimal]$ResolutionAssets=326,[switch]$Export,[switch]$Sensitivities,[switch]$ReturnObjects,[decimal]$DiagnosticRate=0)
$ErrorActionPreference='Stop'
. "$PSScriptRoot\02-model-inputs.ps1"

# Independent reconstruction. Use the recorded unit, cost and policy inputs only.
# Model CSV schedules are read after computation, exclusively to report reconciliation.
$cfg=@{}
foreach($line in $RangeLines){$v=$line.Split('|');$cfg[$v[0]]=[decimal]$v[1]}
$curve=@{}
foreach($line in $DriverLines){
    $v=$line.Split('|')
    $curve[$v[0]]=@([decimal]$v[1],[decimal]$v[2],([decimal[]]$v[3].Split(',')),([decimal[]]$v[4].Split(',')))
}
$cashCost=@{}
foreach($line in $CostLines){$v=$line.Split('|');$cashCost[$v[0]]=[decimal[]]$v[1..12]}
$loanGrowth=[decimal[]](.040,.037,.005,.040,.045,.043,.040,.036,.032,.028)
$weakDemand=[decimal[]](0,.22,1,.30,.05,0,0,0,0,0)
$dealNew=[decimal[]](3,6,8,10,12,12,11,8,4,0)
$dealOrganic=[decimal[]](.025,.028,-.060,.071,.043,.040,.037,.033,.030,.028)
$segments=@('GEICO','Primary','Reinsurance','Rail','Power','Aerospace','Chemicals','Industrial','Housing','Building','Consumer','Lending','Service','McLane','Pilot','Corporate')
$upLots=@('RailConsumer','RailIndustrial','RailAg','RailCoal')
$powerLots=@('PowerElectric','PowerGas','PowerPipes','PowerBroker','PowerOther')
$mfg=@('Aerospace','Chemicals','Industrial','Housing','Building','Consumer')
$modeled=@('A','B','C','D','E','F')
$separate=[decimal]14
if($CorporateBHFC){$separate=0}
$sharesActual=([decimal]480476*1500+[decimal]1403805594)/1000000000
if($sharesActual -ne $Shares){throw 'Share count mismatch'}
[decimal]$checksum=0
foreach($p in $Prob.Values){$checksum+=$p; if($p -ge [decimal]'.10' -and $p%[decimal]'.05' -ne 0){throw 'Probability step'}}
if([math]::Abs($checksum-1) -gt [decimal]'.000000001'){throw 'Probability total'}
$decimalTest=[decimal]1
1..2|ForEach-Object{$decimalTest*=1+[decimal]'.1'}
if(([decimal]121/$decimalTest) -ne 100){throw 'Decimal test'}

# Balance sheet opening figures, USD bn. September book adjusts same-basis market mark.
$restricted=$RequiredFixed0+$OperatingCash+$cfg.RequiredEquity
$taxOnEquityAssets=(1-$cfg.RequiredEquity/$Stocks)*$StockGain*$cfg.PortfolioTax+[decimal]'1.5'
$grossFinancialAssets=$Cash+$Bills-$BillPayable+$Fixed+$Stocks+$EquityMethod
$sepEx=$grossFinancialAssets-$restricted-$taxOnEquityAssets
$postQuarterCash=$NewNotes
$postQuarterDebt=$NewNotes
if($NovemberBridge){
    # November 19 H.10: 159.76 JPY/USD. November 27 H.10: 159.52 JPY/USD.
    $maturity=[decimal]'73.400'/[decimal]'159.520'
    $postQuarterCash=[decimal]'182.005'/[decimal]'159.760'-$maturity
    $postQuarterDebt=[decimal]'182.300'/[decimal]'159.760'-$maturity
}
$startEx=$sepEx+$postQuarterCash-$OldBuybackPayable-$NewBuybacks+$cfg.StubCash
$balanceDebt=$Debt-$separate
$startIC=$Book+[decimal]'1.865'+$balanceDebt-$sepEx
$ratio=$balanceDebt/$startIC
$startDebt=$balanceDebt+$postQuarterDebt

function Sum-Decimal($set){
    [decimal]$sum=0
    foreach($entry in $set){$sum+=[decimal]$entry}
    $sum
}
function Discount([decimal]$rate,[int]$n){
    [decimal]$factor=1
    for($j=0;$j -lt $n;$j++){$factor*=1+$rate}
    $factor
}

function Build-Case([string]$case,[decimal]$rate,[string]$test){
    $rUsed=$cfg.StableReturn
    if($NeutralAuto -and $case -eq 'C'){$rUsed=$rate}
    $useL=$ratio
    if($test -eq 'Debt'){$useL=0}
    if($case -eq 'F'){
        $raw=($ResolutionAssets-278-44-9)/(Discount $rate 4)/$sharesActual
        return [pscustomobject]@{ID=$case;Raw=$raw;Value=[math]::Max([decimal]0,$raw);Rows=@();PV=0;PVTerminal=0;Excess=0}
    }

    [decimal]$fixed=$RequiredFixed0
    [decimal]$floatBalance=$Float0
    [decimal]$earnedLast=$Premium0
    [decimal]$openDebt=$startDebt
    [decimal]$netLending=$Loans0-$separate
    [decimal]$loanBook=$Loans0
    [decimal]$working=[decimal]'20.50'
    [decimal]$cashEarningsPV=0
    [decimal]$dealsInPlace=0
    [decimal]$newAssetCapital=0
    [decimal]$capital=$startIC
    [decimal]$operatingEquity=$capital-$openDebt
    [decimal]$physical=$PPE0+$Intangibles0
    [decimal]$otherBalance=$capital-($physical+$Goodwill0+$OperatingCash+$working+$netLending+$fixed+$cfg.RequiredEquity-$floatBalance)
    $rows=[Collections.Generic.List[object]]::new()

    for($i=0;$i -lt 10;$i++){
        $period=$i+1
        $fade=[decimal]0
        if($i -gt 4 -and $test -ne 'Freeze'){$fade=[decimal]($i-4)/5}
        $recovery=[math]::Min([decimal]1,[decimal]$i/4)
        $shock=$weakDemand[$i]
        $unit=@{}
        $lineRevenue=@{}
        foreach($key in $curve.Keys){
            $definition=$curve[$key]
            [decimal]$u=$definition[0]
            if($RetailPower -and $key -eq 'PowerElectric'){$u=[decimal]'128.6'}
            [decimal]$p=$definition[1]
            for($j=0;$j -lt $i;$j++){
                $unitRate=$definition[2][$j]
                if($case -eq 'C' -and $key -eq 'GEICO'){$unitRate=$FailUnit[$j]}
                $priceRate=$definition[3][$j]
                if($key -notin @('RailSurcharge','PilotRetail','PilotWholesale')){$priceRate+=$cfg.CorePrice}
                $u*=1+$unitRate
                $p*=1+$priceRate
            }
            $unit[$key]=$u
            $lineRevenue[$key]=$u*$p
        }
        $revenue=@{}
        $profit=@{}
        $plantSpend=@{}
        $nonCash=@{}
        $workingEnd=@{}
        foreach($key in $segments){
            $revenue[$key]=[decimal]0
            $plantSpend[$key]=[decimal]0
            $nonCash[$key]=[decimal]0
            $workingEnd[$key]=[decimal]0
        }
        foreach($key in @('GEICO','Primary','Reinsurance','Aerospace','Chemicals','Industrial','Housing','Building','Consumer','Corporate')){$revenue[$key]=$lineRevenue[$key]}
        $revenue.Rail=Sum-Decimal (@($upLots)+@('RailSurcharge','RailOther')|ForEach-Object{$lineRevenue[$_]})
        $fullPower=Sum-Decimal ($powerLots|ForEach-Object{$lineRevenue[$_]})
        $powerMissing=[decimal]'.55'+$i*[decimal]'.06'
        if($case -eq 'D'){$powerMissing+=$DTop[$i]}
        if($case -eq 'E'){$powerMissing+=$ETop[$i]}
        $revenue.Power=$fullPower-$powerMissing
        $powerShare=$revenue.Power/$fullPower
        $revenue.Service=$lineRevenue.NetJets+$lineRevenue.FlightSafety+$lineRevenue.Dealers+$lineRevenue.Retail
        $revenue.McLane=$lineRevenue.McGrocery+$lineRevenue.McFood
        $revenue.Pilot=$lineRevenue.PilotRetail+$lineRevenue.PilotWholesale+$lineRevenue.PilotStore
        $revenue.Lending=$loanBook*[decimal]'.096'+[decimal]'.65'*(1+$i*[decimal]'.025')

        foreach($key in @($mfg)+@('Service','McLane')){
            $expenseVector=$cashCost[$key]
            $material=(1-$fade)*($expenseVector[0]+($expenseVector[6]-$expenseVector[0])*$recovery)+$fade*$expenseVector[8]
            $fixedCost=(1-$fade)*($expenseVector[1]+($expenseVector[7]-$expenseVector[1])*$recovery)+$fade*$expenseVector[9]
            if($key -in $mfg){$material+=$cfg.IndustrialCost}
            if($key -eq 'Service'){$fixedCost+=$cfg.ServiceCost}
            $nonCash[$key]=$revenue[$key]*($expenseVector[2]+($expenseVector[10]-$expenseVector[2])*$fade)
            $plantSpend[$key]=$revenue[$key]*($expenseVector[3]+($expenseVector[11]-$expenseVector[3])*$fade)*(1-[decimal]'.085'*$shock)
            $profit[$key]=$revenue[$key]*(1-$material-$fixedCost-$expenseVector[5]*$shock)-$nonCash[$key]
            $workingEnd[$key]=$revenue[$key]*$expenseVector[4]*(1+[decimal]'.06'*($shock-$fade))
        }

        $holdIndex=$i
        if($test -eq 'Freeze' -and $i -gt 4){$holdIndex=4}
        $underLoss=$HoldLoss[$holdIndex]
        $underExpense=$HoldExpense[$holdIndex]
        if($case -eq 'C'){$underLoss=$FailLoss[$holdIndex];$underExpense=$FailExpense[$holdIndex]}
        $profit.GEICO=$revenue.GEICO*(1-$underLoss-$underExpense-$cfg.AutoLoss)
        $profit.Primary=$revenue.Primary*(1-$PrimaryLoss[$i]-$PrimaryExpense[$i])
        $profit.Reinsurance=$revenue.Reinsurance*(1-$ReLoss[$i]-$ReLife[$i]-$ReExpense[$i])
        $plantSpend.GEICO=[decimal]'.10';$plantSpend.Primary=[decimal]'.04';$plantSpend.Reinsurance=[decimal]'.04'
        $nonCash.GEICO=[decimal]'.28';$nonCash.Primary=[decimal]'.07';$nonCash.Reinsurance=[decimal]'.12'
        $crewUnits=Sum-Decimal ($upLots|ForEach-Object{$unit[$_]})
        $wageIndex=Discount ([decimal]'.026') $i
        $profit.Rail=$revenue.Rail-(($crewUnits*[decimal]'.521'+[decimal]'5.99')*$wageIndex+[decimal]'.74'+$lineRevenue.RailSurcharge*[decimal]'1.05'+$RailDA[$i])-$revenue.Rail*($cfg.RailCost+$fade*[decimal]'.017'+$shock*[decimal]'.024')
        $plantSpend.Rail=$RailCapex[$i];$nonCash.Rail=$RailDA[$i];$workingEnd.Rail=$revenue.Rail*[decimal]'.032'
        $profit.Power=$revenue.Power*(1-$PowerSupply[$i]-$PowerCashOH[$i])-$PowerDA[$i]*$powerShare
        if($case -eq 'D'){$profit.Power-=$powerMissing*[decimal]'.19'}
        $plantSpend.Power=$PowerCapex[$i]*$powerShare*$cfg.PowerSpend
        $nonCash.Power=$PowerDA[$i]*$powerShare
        $workingEnd.Power=$revenue.Power*[decimal]'.053'
        $assetFinancing=$loanBook-$netLending
        $profit.Lending=$revenue.Lending-$loanBook*($Delinquency[$i]+[decimal]'.027')-$assetFinancing*($cfg.FinanceRate+[decimal]'.003')
        $plantSpend.Lending=[decimal]'.12';$nonCash.Lending=[decimal]'.09'
        $plantSpend.Pilot=[decimal]'1.20'*(1-$fade)+$revenue.Pilot*[decimal]'.026'*$fade
        $nonCash.Pilot=[decimal]'1.11'*(1-$fade)+$revenue.Pilot*[decimal]'.022'*$fade
        $fuelGross=$wageIndex*($unit.PilotRetail*[decimal]'.36'+$unit.PilotWholesale*[decimal]'.055')
        $cashSites=([decimal]'1.22'+[decimal]'.052'*$wageIndex*($unit.PilotRetail+$unit.PilotWholesale)+$lineRevenue.PilotStore*[decimal]'.15')*$wageIndex
        $profit.Pilot=$fuelGross+$lineRevenue.PilotStore*[decimal]'.31'-$cashSites-$nonCash.Pilot
        $workingEnd.Pilot=($lineRevenue.PilotRetail+$lineRevenue.PilotWholesale)*[decimal]'.027'
        $profit.Corporate=-$revenue.Corporate*[decimal]'.70'
        $plantSpend.Corporate=[decimal]'.25';$nonCash.Corporate=[decimal]'.62'

        [decimal]$purchase=0
        if($case -eq 'B'){
            $dealsInPlace=$dealsInPlace*(1+$dealOrganic[$i])+$dealNew[$i]
            $purchase=$dealNew[$i]*$cfg.DealPrice
            $revenue.Acquired=$dealsInPlace
            $profit.Acquired=$dealsInPlace*($cfg.DealMargin-[decimal]'.033'*$shock)
            $plantSpend.Acquired=$dealsInPlace*[decimal]'.036'
            $nonCash.Acquired=$dealsInPlace*[decimal]'.026'
            $workingEnd.Acquired=$dealsInPlace*[decimal]'.038'
        }
        $cap=Sum-Decimal $plantSpend.Values
        $da=Sum-Decimal $nonCash.Values
        if($i -eq 0){
            [decimal]$stubWeight=[decimal]27/92
            [decimal]$newWeight=[decimal]338/365
            foreach($key in $segments){
                $revenue[$key]=$newWeight*$revenue[$key]+$stubWeight*[decimal]$Q4[$key]
                $profit[$key]=$newWeight*$profit[$key]+$stubWeight*[decimal]$Q4[$key]*[decimal]$Q4Margins[$key]
            }
            if($case -eq 'B'){$revenue.Acquired*=$newWeight;$profit.Acquired*=$newWeight;$purchase*=$newWeight}
            $cap=$cap*$newWeight+$Q4Capex*$stubWeight
            $da=$da*$newWeight+$Q4DA*$stubWeight
        }
        $earned=$revenue.GEICO+$revenue.Primary+$revenue.Reinsurance
        $premiumDelta=$earned-$earnedLast
        $nextFloat=$floatBalance+$premiumDelta*$cfg.FloatMultiple
        $nextFixed=$fixed+$premiumDelta*($cfg.FloatMultiple+$cfg.RetainedCapital)
        $currentYield=[decimal]'.042'+($cfg.FixedYield-[decimal]'.042')*$i/9
        $retainedInterest=$fixed*$currentYield+$cfg.RequiredEquity*$cfg.EquityYield
        $businessSales=Sum-Decimal $revenue.Values
        $sales=$businessSales+$retainedInterest
        $sbc=$businessSales*[decimal]'.00068'
        $ebit=(Sum-Decimal $profit.Values)+$retainedInterest-[decimal]'.05'-$sbc
        $newWorking=Sum-Decimal $workingEnd.Values
        if($test -eq 'Freeze' -and $i -gt 4){
            $pre=$rows[4]
            $ebit=$sales*$pre.EBIT/$pre.Revenue
            $cap=$sales*$pre.Capex/$pre.Revenue
            $da=$sales*$pre.DA/$pre.Revenue
            $newWorking=$sales*$pre.NetWorking/$pre.Revenue
        }
        $debtCharge=$openDebt*$cfg.FinanceRate
        $fire=$ClaimsA[$i]
        if($case -eq 'D'){$fire=$ClaimsD[$i]*$cfg.Wildfire}
        if($case -eq 'E'){$fire=$ClaimsE[$i]}
        [decimal]$paidExisting=0
        [decimal]$disposal=0
        if($period -eq 1){$paidExisting=[decimal]'.370';$disposal=[decimal]'1.90'}
        if($period -eq 2){$paidExisting=[decimal]'.196'}
        $fireExpense=[math]::Max([decimal]0,($fire-$paidExisting))
        $yearCredit=$Credits[$i]*$powerShare+[decimal]'.15'
        $minority=[decimal]'.32'+$i*[decimal]'.016'
        $tax=$cfg.Tax*($ebit-$debtCharge-$fireExpense)-$yearCredit
        [decimal]$cashRecovery=0
        [decimal]$transferPlant=0
        [decimal]$transferDebt=0
        if($case -eq 'E' -and $period -eq 3){$cashRecovery=24-16-7;$transferPlant=20;$transferDebt=12}
        $income=$ebit-$debtCharge-$fireExpense-$tax-$minority+$cashRecovery
        $loanBook*=1+$loanGrowth[$i]
        $endingNetLoans=$netLending*(1+$loanGrowth[$i])
        $workingUse=$newWorking-$working+$endingNetLoans-$netLending
        $otherCash=$SmallReinvest[$i]+$purchase+($nextFixed-$nextFloat)-($fixed-$floatBalance)+$paidExisting-$disposal
        $investment=$cap-$da+$workingUse+$otherCash
        $financing=$useL*($investment-$purchase)
        $owner=$income-$investment+$financing
        $pv=$owner/(Discount $rate $period)
        $cashEarningsPV+=$pv

        $physical+=$cap-$da-$transferPlant
        $otherBalance+=$SmallReinvest[$i]+$paidExisting-$disposal
        $newAssetCapital+=$purchase
        $assetCapital=$physical+$Goodwill0+$OperatingCash+$otherBalance+$newAssetCapital+$newWorking+$endingNetLoans+$nextFixed+$cfg.RequiredEquity-$nextFloat
        $newDebt=$openDebt+$financing-$transferDebt
        $operatingEquity+=$income-$owner-$transferPlant+$transferDebt
        $check=$assetCapital-$newDebt-$operatingEquity
        if([math]::Abs($check) -gt [decimal]'0.000000001'){throw "Operating balance failed $case $period $check"}
        if([math]::Abs($capital+$investment-$transferPlant-$assetCapital) -gt [decimal]'0.000000001'){throw "Invested capital roll failed $case $period"}
        $rows.Add([pscustomobject]@{ID=$case;P=$period;Revenue=$sales;EBIT=$ebit;SBC=$sbc;Interest=$debtCharge;Tax=$tax;NI=$income;DA=$da;Capex=$cap;WC=$workingUse;Other=$otherCash;Borrow=$financing;Owner=$owner;IC=$assetCapital;Debt=$newDebt;Equity=$operatingEquity;PV=$pv;NetWorking=$newWorking;Credits=$yearCredit;NCI=$minority;Required=$nextFixed+$cfg.RequiredEquity;Float=$nextFloat;Check=$check})
        $capital=$assetCapital;$openDebt=$newDebt;$netLending=$endingNetLoans;$working=$newWorking
        $fixed=$nextFixed;$floatBalance=$nextFloat;$earnedLast=$earned
    }
    $growth=$cfg.StableGrowth
    $p10=$rows[9]
    $termNopat=($p10.EBIT*(1-$cfg.Tax)+$p10.Credits)*(1+$growth)
    $termNet=$termNopat-$p10.Debt*$cfg.FinanceRate*(1-$cfg.Tax)-$p10.NCI*(1+$growth)
    $termInvestment=$termNopat*$growth/$rUsed
    $termDebt=$termInvestment*$useL
    $termCash=$termNet-$termInvestment+$termDebt
    $termPV=$termCash/($rate-$growth)/(Discount $rate 10)
    $raw=($cashEarningsPV+$termPV+$startEx)/$sharesActual
    [pscustomobject]@{ID=$case;Raw=$raw;Value=[math]::Max([decimal]0,$raw);PV=$cashEarningsPV;PVTerminal=$termPV;Excess=$startEx;TermNI=$termNet;TermNOPAT=$termNopat;TermInvestment=$termInvestment;TermBorrow=$termDebt;TermCash=$termCash;R=$rUsed;Rows=$rows}
}
$r=$Treasury+$ERP
if($DiagnosticRate -gt 0){$r=$DiagnosticRate}
$result=@(foreach($case in $modeled){Build-Case $case $r 'Base'})
if($ReturnObjects){return $result}
$sum=Sum-Decimal ($result|ForEach-Object{$_.Value*$Prob[$_.ID]})
$printed=Sum-Decimal ($result|ForEach-Object{[decimal]::Round($_.Value,2)*$Prob[$_.ID]})
[pscustomobject]@{r=$r;SharesBn=$sharesActual;EquityAssets=$startEx;OpeningDebt=$startDebt;OpeningIC=$startIC;L=$ratio;Weighted=$sum;WeightedAtPrinted=$printed}|Format-List|Out-String
$result|Select-Object ID,@{n='Value';e={[decimal]::Round($_.Value,4)}},@{n='Raw';e={[decimal]::Round($_.Raw,4)}},PV,PVTerminal,TermInvestment | Format-Table | Out-String -Width 170
if(!$CorporateBHFC -and !$NeutralAuto -and !$RetailPower -and !$NovemberBridge -and $ResolutionAssets -eq 326){
    $original=Import-Csv -LiteralPath "$PSScriptRoot\02-model-annual.csv"
    $errors=[Collections.Generic.List[object]]::new()
    foreach($c in $result){
        foreach($row in $c.Rows){
            $old=$original|Where-Object {$_.ID -eq $row.ID -and $_.P -eq $row.P}
            foreach($k in @('Revenue','EBIT','Interest','Tax','NI','DA','Capex','WC','Other','Borrow','Owner','IC','Debt','Equity')){
                $gap=[math]::Abs($row.$k-[decimal]$old.$k)
                if($gap -gt [decimal]'.000000001'){$errors.Add([pscustomobject]@{ID=$row.ID;P=$row.P;Line=$k;Difference=$gap})}
            }
        }
    }
    "Independent reconciliation differences above 1e-9 USD bn: $($errors.Count)"
    $errors | Select-Object -First 16 | Format-Table | Out-String
}
if($Sensitivities){
    $s=@(foreach($c in $modeled){
        $low=Build-Case $c ($r-[decimal]'.01') 'Base'
        $high=Build-Case $c ($r+[decimal]'.01') 'Base'
        $debtTest=Build-Case $c $r 'Debt'
        $fadeTest=Build-Case $c $r 'Freeze'
        [pscustomobject]@{ID=$c;Minus=$low.Value;Plus=$high.Value;NoBorrow=$debtTest.Value;PreFade=$fadeTest.Value}
    })
    $s|Format-Table | Out-String -Width 170
    if($Export){$s|Export-Csv -LiteralPath "$PSScriptRoot\03-refute-sensitivities.csv" -Encoding UTF8 -NoTypeInformation}
}
if($Export){
    $result|ForEach-Object{$_.Rows}|Export-Csv -LiteralPath "$PSScriptRoot\03-refute-annual.csv" -Encoding UTF8 -NoTypeInformation
    $result|Select-Object ID,Value,Raw,PV,PVTerminal,Excess,TermNI,TermNOPAT,TermInvestment,TermBorrow,TermCash,R|Export-Csv -LiteralPath "$PSScriptRoot\03-refute-values.csv" -Encoding UTF8 -NoTypeInformation
}



