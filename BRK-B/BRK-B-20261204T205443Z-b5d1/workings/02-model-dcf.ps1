param([ValidateSet('Base','Ranges','Sensitivities','All')][string]$Mode='All',[switch]$Export)
$ErrorActionPreference='Stop'
. "$PSScriptRoot\02-model-inputs.ps1"

$drivers=@{}
foreach($line in $DriverLines){
    $p=$line.Split('|')
    $drivers[$p[0]]=@{Units=[decimal]$p[1];Yield=[decimal]$p[2];Unit=[decimal[]]$p[3].Split(',');Price=[decimal[]]$p[4].Split(',')}
}
$costs=@{}
foreach($line in $CostLines){
    $p=$line.Split('|')
    $costs[$p[0]]=[decimal[]]$p[1..12]
}
$base=@{}
$ranges=[ordered]@{}
foreach($line in $RangeLines){
    $p=$line.Split('|')
    $base[$p[0]]=[decimal]$p[1]
    $ranges[$p[0]]=@{Low=[decimal]$p[2];High=[decimal]$p[3];Evidence=$p[4]}
}
$smoke=[decimal]1
1..2 | ForEach-Object {$smoke*=[decimal]'1.10'}
if(([decimal]121/$smoke) -ne 100){throw 'Decimal discount check failed.'}

function Mix([decimal]$first,[decimal]$last,[decimal]$weight){
    $first+($last-$first)*$weight
}
function Opening($a){
    $gross=$Cash+$Bills-$BillPayable+$Fixed+$Stocks+$EquityMethod-$RequiredFixed0-$OperatingCash-$a.RequiredEquity
    $tax=($Stocks-$a.RequiredEquity)*$StockGain/$Stocks*$a.PortfolioTax+[decimal]'1.5'
    $septEx=$gross-$tax
    $finDebt=$Debt-$MatchedLoanFunding
    $ic=$Book+$finDebt+[decimal]'1.865'-$septEx
    $ex=$septEx-$OldBuybackPayable+$NewNotes-$NewBuybacks+$a.StubCash
    [pscustomobject]@{Gross=$gross;Tax=$tax;SeptEx=$septEx;Excess=$ex;IC=$ic;L=$finDebt/$ic;FinDebt=$finDebt;Debt=$finDebt+$NewNotes}
}
function Subtotal($items,$keys){
    [decimal]$total=0
    foreach($key in $keys){$total+=$items[$key]}
    $total
}
function Forecast($id,$a,[decimal]$discountDelta=0,[switch]$NoBorrow,[switch]$NoFade,[switch]$CollectDetail){
    $o=Opening $a
    $r=$Treasury+$ERP+$discountDelta
    $g=$a.StableGrowth
    $ret=$a.StableReturn
    $l=$o.L
    if($NoBorrow){$l=0}
    if($id -eq 'F'){
        # P4 parent resolution proceeds after subsidiary claims and trapped capital.
        $assets=[decimal]326
        $claims=[decimal]278+[decimal]44+[decimal]9
        [decimal]$d=1
        1..4|ForEach-Object{$d*=1+$r}
        $raw=($assets-$claims)/$d/$Shares
        return [pscustomobject]@{ID=$id;Value=[decimal]0;Raw=$raw;PVFlows=[decimal]0;PVTerminal=[decimal]0;Excess=[decimal]0;Recovery=$assets-$claims;Year=@();Segments=@()}
    }
    $units=@{}
    $prices=@{}
    $earn=@{}
    $sales=@{}
    $plant=$PPE0
    $intang=$Intangibles0
    $loans=$Loans0
    $matched=$MatchedLoanFunding
    [decimal]$nwc=20.50
    [decimal]$acqCapital=0
    [decimal]$targetSales=0
    $requiredFixed=$RequiredFixed0
    $requiredEquity=$a.RequiredEquity
    $float=$Float0
    $premiumPrev=$Premium0
    $debtOpen=$o.Debt
    $otherNet=$o.IC-($plant+$intang+$Goodwill0+$OperatingCash+$nwc+$loans-$matched+$requiredFixed+$requiredEquity-$float)
    $bookEquity=$o.IC-$debtOpen
    [decimal]$factor=1
    [decimal]$pv=0
    $results=[System.Collections.Generic.List[object]]::new()
    $detail=[System.Collections.Generic.List[object]]::new()
    for($t=0;$t -lt 10;$t++){
        $year=$t+1
        $fade=[decimal]0
        if($t -gt 4 -and !$NoFade){$fade=[decimal]($t-4)/5}
        $cycle=([decimal[]](0,.22,1,.30,.05,0,0,0,0,0))[$t]
        foreach($key in $drivers.Keys){
            $p=$drivers[$key]
            if($t -eq 0){$units[$key]=$p.Units;$prices[$key]=$p.Yield}
            else{
                $u=$p.Unit[$t-1]
                if($id -eq 'C' -and $key -eq 'GEICO'){$u=$FailUnit[$t-1]}
                $actualPrice=$p.Price[$t-1]
                if($key -notin @('RailSurcharge','PilotRetail','PilotWholesale')){$actualPrice+=$a.CorePrice}
                $units[$key]*=1+$u
                $prices[$key]*=1+$actualPrice
            }
        }
        $v=@{}
        foreach($key in $drivers.Keys){$v[$key]=$units[$key]*$prices[$key]}
        $sales=@{}
        foreach($key in @('GEICO','Primary','Reinsurance','Aerospace','Chemicals','Industrial','Housing','Building','Consumer','Corporate')){
            $sales[$key]=$v[$key]
        }
        $sales.Rail=Subtotal $v @('RailConsumer','RailIndustrial','RailAg','RailCoal','RailSurcharge','RailOther')
        $sales.Power=Subtotal $v @('PowerElectric','PowerGas','PowerPipes','PowerBroker','PowerOther')
        $sales.Service=Subtotal $v @('NetJets','FlightSafety','Dealers','Retail')
        $sales.McLane=$v.McGrocery+$v.McFood
        $sales.Pilot=$v.PilotRetail+$v.PilotWholesale+$v.PilotStore
        $sales.Lending=$loans*[decimal]'.096'+[decimal]'.65'*(1+[decimal]'.025'*$t)
        $waLoss=[decimal]'.55'+[decimal]'.06'*$t
        [decimal]$utilityLoss=$waLoss
        if($id -eq 'D'){$utilityLoss+=$DTop[$t]}
        if($id -eq 'E'){$utilityLoss+=$ETop[$t]}
        $unreducedPower=$sales.Power
        $sales.Power-=$utilityLoss
        $capacityFactor=$sales.Power/$unreducedPower

        $earn=@{}
        $cap=@{}
        $da=@{}
        $targetWC=@{}
        foreach($key in $sales.Keys){$cap[$key]=[decimal]0;$da[$key]=[decimal]0;$targetWC[$key]=[decimal]0}
        foreach($key in $costs.Keys){
            $c=$costs[$key]
            $ramp=[decimal]($t)/4
            if($ramp -gt 1){$ramp=1}
            $product=Mix (Mix $c[0] $c[6] $ramp) $c[8] $fade
            $overhead=Mix (Mix $c[1] $c[7] $ramp) $c[9] $fade
            if($key -in @('Aerospace','Chemicals','Industrial','Housing','Building','Consumer')){$product+=$a.IndustrialCost}
            if($key -eq 'Service'){$overhead+=$a.ServiceCost}
            $da[$key]=$sales[$key]*(Mix $c[2] $c[10] $fade)
            $cap[$key]=$sales[$key]*(Mix $c[3] $c[11] $fade)*(1-[decimal]'.085'*$cycle)
            $earn[$key]=$sales[$key]*(1-$product-$overhead-$cycle*$c[5])-$da[$key]
            $targetWC[$key]=$sales[$key]*$c[4]*(1+[decimal]'.06'*$cycle-[decimal]'.06'*$fade)
        }

        $loss=$HoldLoss[$t]
        $expense=$HoldExpense[$t]
        if($id -eq 'C'){$loss=$FailLoss[$t];$expense=$FailExpense[$t]}
        if($NoFade -and $t -gt 4){
            if($id -eq 'C'){$loss=$FailLoss[4];$expense=$FailExpense[4]}
            else{$loss=$HoldLoss[4];$expense=$HoldExpense[4]}
        }
        $earn.GEICO=$sales.GEICO*(1-$loss-$a.AutoLoss-$expense)
        $earn.Primary=$sales.Primary*(1-$PrimaryLoss[$t]-$PrimaryExpense[$t])
        $earn.Reinsurance=$sales.Reinsurance*(1-$ReLoss[$t]-$ReLife[$t]-$ReExpense[$t])
        $cap.GEICO=[decimal]'.10';$cap.Primary=[decimal]'.04';$cap.Reinsurance=[decimal]'.04'
        $da.GEICO=[decimal]'.28';$da.Primary=[decimal]'.07';$da.Reinsurance=[decimal]'.12'
        $railUnits=$units.RailConsumer+$units.RailIndustrial+$units.RailAg+$units.RailCoal
        $railWage=[decimal]1
        for($k=0;$k -lt $t;$k++){$railWage*=[decimal]'1.026'}
        $railBaseCrew=([decimal]'3.30'+[decimal]'.211'*$railUnits)*$railWage
        $railFuel=[decimal]'.74'+$v.RailSurcharge*[decimal]'1.05'
        $railMaterials=([decimal]'2.69'+[decimal]'.310'*$railUnits)*$railWage
        $cap.Rail=$RailCapex[$t]
        $da.Rail=$RailDA[$t]
        $earn.Rail=$sales.Rail-$railBaseCrew-$railFuel-$railMaterials-$da.Rail-$sales.Rail*($a.RailCost+$fade*[decimal]'0.017'+$cycle*[decimal]'.024')
        $targetWC.Rail=$sales.Rail*[decimal]'.032'
        $cap.Power=$PowerCapex[$t]*$capacityFactor*$a.PowerSpend
        $da.Power=$PowerDA[$t]*$capacityFactor
        $earn.Power=$sales.Power*(1-$PowerSupply[$t]-$PowerCashOH[$t])-$da.Power
        if($id -eq 'D'){$earn.Power-=[decimal]'.19'*$utilityLoss}
        $targetWC.Power=$sales.Power*[decimal]'.053'
        $preTaxLoanLoss=$loans*$Delinquency[$t]
        $earn.Lending=$sales.Lending-$preTaxLoanLoss-$loans*[decimal]'.027'-$matched*($a.FinanceRate+[decimal]'.003')
        $cap.Lending=[decimal]'.12';$da.Lending=[decimal]'.09'
        $cap.Pilot=Mix 1.20 ($sales.Pilot*[decimal]'.026') $fade
        $da.Pilot=Mix 1.11 ($sales.Pilot*[decimal]'.022') $fade
        $pilotCost=([decimal]'1.22'+[decimal]'.052'*$railWage*($units.PilotRetail+$units.PilotWholesale)+$v.PilotStore*[decimal]'.15')*$railWage
        $earn.Pilot=$units.PilotRetail*[decimal]'.36'*$railWage+$units.PilotWholesale*[decimal]'.055'*$railWage+$v.PilotStore*[decimal]'.31'-$pilotCost-$da.Pilot
        $targetWC.Pilot=($v.PilotRetail+$v.PilotWholesale)*[decimal]'.027'
        $earn.Corporate=-$sales.Corporate*[decimal]'.70'
        $da.Corporate=[decimal]'.62';$cap.Corporate=[decimal]'.25'

        [decimal]$deal=0
        if($id -eq 'B'){
            $added=([decimal[]](3,6,8,10,12,12,11,8,4,0))[$t]
            $organic=([decimal[]](.025,.028,-.060,.071,.043,.040,.037,.033,.030,.028))[$t]
            $targetSales=$targetSales*(1+$organic)+$added
            $sales.Acquired=$targetSales
            $earn.Acquired=$targetSales*($a.DealMargin-$cycle*[decimal]'.033')
            $cap.Acquired=$targetSales*[decimal]'.036'
            $da.Acquired=$targetSales*[decimal]'.026'
            # Purchase cost includes the purchased working capital; this only grows organically.
            $targetWC.Acquired=$targetSales*[decimal]'.095'
            $deal=$a.DealPrice*$added
        }
        if($t -eq 0){
            $stubWeight=[decimal]27/92
            $nextWeight=[decimal]338/365
            foreach($key in $Q4.Keys){
                $sales[$key]=$sales[$key]*$nextWeight+[decimal]$Q4[$key]*$stubWeight
                $earn[$key]=$earn[$key]*$nextWeight+[decimal]$Q4[$key]*[decimal]$Q4Margins[$key]*$stubWeight
            }
            if($id -eq 'B'){
                $sales.Acquired*=$nextWeight
                $earn.Acquired*=$nextWeight
                $deal*=$nextWeight
            }
        }
        $premium=$sales.GEICO+$sales.Primary+$sales.Reinsurance
        $premiumChange=$premium-$premiumPrev
        $nextFloat=$float+$premiumChange*$a.FloatMultiple
        $nextFixed=$requiredFixed+$premiumChange*($a.FloatMultiple+$a.RetainedCapital)
        $yield=Mix ([decimal]'.042') $a.FixedYield ([decimal]$t/9)
        $sales.RequiredInvestments=$requiredFixed*$yield+$requiredEquity*$a.EquityYield
        $earn.RequiredInvestments=$sales.RequiredInvestments-[decimal]'.05'
        $marketOperatingRevenue=Subtotal $sales $sales.Keys
        $sbc=($marketOperatingRevenue-$sales.RequiredInvestments)*[decimal]'.00068'
        $operating=Subtotal $earn $earn.Keys
        $operating-=$sbc
        $creditsNow=$Credits[$t]
        $creditFactor=$capacityFactor
        $interest=$debtOpen*$a.FinanceRate
        $taxApplied=$a.Tax
        $minority=[decimal]'.32'+[decimal]'.016'*$t
        $claims=$ClaimsA[$t]
        if($id -eq 'D'){$claims=$ClaimsD[$t]*$a.Wildfire}
        if($id -eq 'E'){$claims=$ClaimsE[$t]}
        $accruedClaim=[decimal]0
        if($t -eq 0){$accruedClaim=[decimal]'.37'}
        if($t -eq 1){$accruedClaim=[decimal]'.196'}
        $newClaims=$claims-$accruedClaim
        if($newClaims -lt 0){$newClaims=0}
        $taxCredits=$creditsNow*$creditFactor+[decimal]'.15'
        $taxes=($operating-$interest-$newClaims)*$taxApplied-$taxCredits
        $nopat=$operating*(1-$taxApplied)+$taxCredits
        $ni=$operating-$interest-$newClaims-$taxes-$minority
        [decimal]$saleCash=0
        if($t -eq 0){$saleCash=[decimal]'1.90'}
        [decimal]$equityRecovery=0
        [decimal]$exitCapital=0
        [decimal]$exitDebt=0
        if($id -eq 'E' -and $t -eq 2){
            $equityRecovery=[decimal]24-[decimal]16-[decimal]7
            $exitCapital=[decimal]20
            $exitDebt=[decimal]12
        }
        $ni+=$equityRecovery
        $capex=Subtotal $cap $cap.Keys
        $totalDA=Subtotal $da $da.Keys
        if($t -eq 0){
            $capex=$capex*$nextWeight+$Q4Capex*$stubWeight
            $totalDA=$totalDA*$nextWeight+$Q4DA*$stubWeight
        }
        $newNwc=Subtotal $targetWC $targetWC.Keys
        if($id -eq 'B'){$newNwc-=$targetWC.Acquired*[decimal]'.60'}
        if($NoFade -and $t -gt 4){
            $pre=$results[4]
            $capex=$marketOperatingRevenue*$pre.Capex/$pre.Revenue
            $totalDA=$marketOperatingRevenue*$pre.DA/$pre.Revenue
            $newNwc=$marketOperatingRevenue*$pre.NWC/$pre.Revenue
            $operating=$marketOperatingRevenue*$pre.Margin
            $taxes=($operating-$interest-$newClaims)*$taxApplied-$taxCredits
            $nopat=$operating*(1-$taxApplied)+$taxCredits
            $ni=$operating-$interest-$newClaims-$taxes-$minority+$equityRecovery
        }
        # Loan originations track normal year home demand. The matched funding follows the asset.
        $loanGrowth=([decimal[]](.040,.037,.005,.040,.045,.043,.040,.036,.032,.028))[$t]
        $endLoans=$loans*(1+$loanGrowth)
        $endMatched=$matched*(1+$loanGrowth)
        $wc=$newNwc-$nwc+$endLoans-$loans-($endMatched-$matched)
        $capitalForFloat=($nextFixed-$requiredFixed)-($nextFloat-$float)
        $other=$SmallReinvest[$t]+$deal+$capitalForFloat+$accruedClaim-$saleCash
        $investment=$capex-$totalDA+$wc+$other
        $borrowing=$l*($investment-$deal)
        if($NoBorrow){$borrowing=0}
        $owner=$ni-$investment+$borrowing
        $factor*=1+$r
        $present=$owner/$factor
        $pv+=$present

        $amort=[decimal]'1.64'-[decimal]'.08'*$t
        $intang-=$amort
        $plant+=$capex-($totalDA-$amort)-$exitCapital
        $acqCapital+=$deal
        $otherNet+=$SmallReinvest[$t]+$accruedClaim-$saleCash
        $endDebt=$debtOpen+$borrowing-$exitDebt
        $bookEquity+=$ni-$owner-$exitCapital+$exitDebt
        $endIC=$plant+$intang+$Goodwill0+$OperatingCash+$otherNet+$acqCapital+$newNwc+$endLoans-$endMatched+$nextFixed+$requiredEquity-$nextFloat
        $balanceGap=$endIC-$endDebt-$bookEquity
        if([math]::Abs($balanceGap) -gt [decimal]'.00000001'){throw "Balance sheet $id period $year failed: $balanceGap"}
        $results.Add([pscustomobject]@{ID=$id;P=$year;Revenue=$marketOperatingRevenue;Margin=$operating/$marketOperatingRevenue;EBIT=$operating;SBC=$sbc;Tax=$taxes;Interest=$interest;NCI=$minority;NI=$ni;NOPAT=$nopat;DA=$totalDA;Capex=$capex;WC=$wc;Other=$other;Deal=$deal;Claims=$claims;TransferRecovery=$equityRecovery;Investment=$investment;Borrow=$borrowing;Owner=$owner;PV=$present;PPandE=$plant;Intangibles=$intang;Goodwill=$Goodwill0;NWC=$newNwc;Loans=$endLoans;Matched=$endMatched;RequiredAssets=$nextFixed+$requiredEquity;Float=$nextFloat;OperatingCash=$OperatingCash;AcquiredCapital=$acqCapital;OtherOperating=$otherNet;IC=$endIC;Debt=$endDebt;Equity=$bookEquity;BalanceError=$balanceGap})
        if($CollectDetail){
            foreach($key in ($sales.Keys|Sort-Object)){
                $detail.Add([pscustomobject]@{ID=$id;P=$year;Segment=$key;Revenue=$sales[$key];EBIT=$earn[$key];Margin=$earn[$key]/$sales[$key];Capex=$cap[$key];DA=$da[$key];IndicativeNWC=$targetWC[$key]})
            }
            foreach($key in ($units.Keys|Sort-Object)){
                $detail.Add([pscustomobject]@{ID=$id;P=$year;Segment="Unit: $key";Revenue=$v[$key];EBIT=$units[$key];Margin=$prices[$key];Capex='';DA='';IndicativeNWC=''})
            }
        }
        $nwc=$newNwc;$loans=$endLoans;$matched=$endMatched;$requiredFixed=$nextFixed;$float=$nextFloat
        $premiumPrev=$premium;$debtOpen=$endDebt
    }
    $last=$results[9]
    $terminalEBIT=$last.EBIT*(1+$g)
    $terminalCredit=$taxCredits*(1+$g)
    $terminalNOPAT=$terminalEBIT*(1-$a.Tax)+$terminalCredit
    $terminalInt=$last.Debt*$a.FinanceRate
    $terminalNI=$terminalNOPAT-$terminalInt*(1-$a.Tax)-$last.NCI*(1+$g)
    # A credit-linked return allowance remains in aggregate R given the enduring rail and insurance barriers.
    $terminalInvestment=$g/$ret*$terminalNOPAT
    $terminalBorrow=$l*$terminalInvestment
    $terminalOwner=$terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue=$terminalOwner/($r-$g)
    $pvTerm=$terminalValue/$factor
    $unfloored=($pv+$pvTerm+$o.Excess)/$Shares
    $value=$unfloored
    if($value -lt 0){$value=0}
    [pscustomobject]@{ID=$id;Value=$value;Raw=$unfloored;PVFlows=$pv;PVTerminal=$pvTerm;Excess=$o.Excess;R=$ret;ReinvestShare=$g/$ret;TerminalEBIT=$terminalEBIT;TerminalNI=$terminalNI;TerminalNOPAT=$terminalNOPAT;TerminalInvestment=$terminalInvestment;TerminalBorrow=$terminalBorrow;TerminalOwner=$terminalOwner;TerminalValue=$terminalValue;Recovery=0;Year=$results;Segments=$detail}
}
function Value-All($a,[decimal]$discountDelta=0,[switch]$NoBorrow,[switch]$NoFade,[switch]$CollectDetail){
    [decimal]$weighted=0
    $outcomes=@(foreach($id in $Prob.Keys){
        $outcome=Forecast $id $a $discountDelta -NoBorrow:$NoBorrow -NoFade:$NoFade -CollectDetail:$CollectDetail
        $weighted+=$Prob[$id]*$outcome.Value
        $outcome
    })
    [pscustomobject]@{Outcomes=$outcomes;Weighted=$weighted}
}
function Format-ValueRows($set){
    foreach($i in $set.Outcomes){
        [pscustomobject]@{ID=$i.ID;Prob=$Prob[$i.ID];Unfloored=[decimal]::Round($i.Raw,3);Value=[decimal]::Round($i.Value,3);Excess=[decimal]::Round($i.Excess,2);PVFlow=[decimal]::Round($i.PVFlows,2);PVTV=[decimal]::Round($i.PVTerminal,2)}
    }
}
$baseline=Value-All $base -CollectDetail:$Export
$opening=Opening $base
$opening | Format-List | Out-String
$baselineRows=Format-ValueRows $baseline
$baselineRows | Format-Table -AutoSize | Out-String
"Weighted USD per Class B equivalent: $([decimal]::Round($baseline.Weighted,4))"
$sizeRows=@(foreach($i in $baseline.Outcomes|Where-Object ID -ne 'F'){
    $p5=$i.Year[4].Revenue
    $p10=$i.Year[9].Revenue
    [pscustomobject]@{ID=$i.ID;P5=$p5;Research5=$Size5[$i.ID];Gap5=$p5/$Size5[$i.ID]-1;P10=$p10;Research10=$Size10[$i.ID];Gap10=$p10/$Size10[$i.ID]-1;LastGrowth=$p10/$i.Year[8].Revenue-1;LastMargin=$i.Year[9].Margin}
})
$sizeRows | Format-Table -AutoSize | Out-String
if($Export){
    $baseline.Outcomes | ForEach-Object {$_.Year} | Export-Csv -LiteralPath "$PSScriptRoot\02-model-annual.csv" -NoTypeInformation -Encoding UTF8
    $baseline.Outcomes | ForEach-Object {$_.Segments} | Export-Csv -LiteralPath "$PSScriptRoot\02-model-segments.csv" -NoTypeInformation -Encoding UTF8
    $baseline.Outcomes | Select-Object ID,Value,Raw,Excess,PVFlows,PVTerminal,R,ReinvestShare,TerminalEBIT,TerminalNI,TerminalNOPAT,TerminalInvestment,TerminalBorrow,TerminalOwner,TerminalValue,Recovery | Export-Csv -LiteralPath "$PSScriptRoot\02-model-valuation.csv" -NoTypeInformation -Encoding UTF8
    $sizeRows | Export-Csv -LiteralPath "$PSScriptRoot\02-model-size.csv" -NoTypeInformation -Encoding UTF8
}
if($Mode -in @('Ranges','All')){
    $rangeResults=@(foreach($key in $ranges.Keys){
        $low=$base.Clone();$low[$key]=$ranges[$key].Low
        $high=$base.Clone();$high[$key]=$ranges[$key].High
        $lowValue=(Value-All $low).Weighted
        $highValue=(Value-All $high).Weighted
        [pscustomobject]@{Assumption=$key;Base=$base[$key];Low=$low[$key];High=$high[$key];ValueLow=$lowValue;ValueHigh=$highValue;Span=[math]::Abs($highValue-$lowValue);Evidence=$ranges[$key].Evidence}
    }) | Sort-Object Span -Descending
    $rangeResults | Select-Object Assumption,Base,Low,High,@{n='ValueLow';e={[decimal]::Round($_.ValueLow,2)}},@{n='ValueHigh';e={[decimal]::Round($_.ValueHigh,2)}},@{n='Span';e={[decimal]::Round($_.Span,2)}} | Format-Table -AutoSize | Out-String
    if($Export){$rangeResults|Export-Csv -LiteralPath "$PSScriptRoot\02-model-ranges.csv" -NoTypeInformation -Encoding UTF8}
}
if($Mode -in @('Sensitivities','All')){
    $minus=Value-All $base ([decimal]'-.01')
    $plus=Value-All $base ([decimal]'.01')
    $without=Value-All $base -NoBorrow
    $frozen=Value-All $base -NoFade
    $s=@(for($i=0;$i -lt $baseline.Outcomes.Count;$i++){
        [pscustomobject]@{ID=$baseline.Outcomes[$i].ID;Minus=$minus.Outcomes[$i].Value;Plus=$plus.Outcomes[$i].Value;NoBorrow=$without.Outcomes[$i].Value;PreFade=$frozen.Outcomes[$i].Value}
    })
    $s+= [pscustomobject]@{ID='Weighted';Minus=$minus.Weighted;Plus=$plus.Weighted;NoBorrow=$without.Weighted;PreFade=$frozen.Weighted}
    $s | Format-Table -AutoSize | Out-String
    if($Export){$s|Export-Csv -LiteralPath "$PSScriptRoot\02-model-sensitivities.csv" -NoTypeInformation -Encoding UTF8}
}




