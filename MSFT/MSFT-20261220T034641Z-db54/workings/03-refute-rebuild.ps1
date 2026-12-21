param([switch]$WriteTables)
$ErrorActionPreference='Stop'

# Use only the earlier driver's declared inputs. Stop before any balance, forecast or valuation calculation.
$driverText=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw -Encoding UTF8
$tokens=$null; $parseErrors=$null
$driverAst=[System.Management.Automation.Language.Parser]::ParseInput($driverText,[ref]$tokens,[ref]$parseErrors)
if($parseErrors.Count){throw ($parseErrors | Out-String)}
$driverAssignments=[System.Collections.Generic.List[string]]::new()
foreach($statement in $driverAst.EndBlock.Statements){
    if($statement -isnot [System.Management.Automation.Language.AssignmentStatementAst]){throw 'Unexpected driver declaration'}
    if($statement.Left.Extent.Text -eq '$r'){break}
    $driverAssignments.Add($statement.Extent.Text)
}
. ([scriptblock]::Create($driverAssignments -join "`n"))

# Audit evidence and new outcome inputs. Amounts are USD billions unless marked otherwise.
$dividendDeclared=7.279
$newBondCashBeforeIssuerExpense=24.911915
$bondIssuerExpense=0.0347
$oldCaseValues=[ordered]@{ A=419.99d;B=640.30d;C=229.75d;D=224.24d;E=359.18d;F=178.73d;G=359.36d;H=0d }
$newCase=@{ ID='I'; Name='Accelerator Replacement Burden'; Weight=.10d; NewComputeLife=4.3; Replacement=.89; Incremental=.94; Return=.121; BorrowCost=.046; DirectAI=.014; DirectAgent=.009 }
$discount=[decimal]($treasury+$premium)
$scheduleColumns=@('Period','ARev','DRev','ACogs','DCogs','AOpEx','DOpEx','Margin','Interest','Tax','SBC','NI','CapA','CapD','DA','WCInvest','Other','Reinvest','Borrow','Owner','Assets','OpLiabs','Debt','Equity')

function Add-Up($numbers) { ($numbers | Measure-Object -Sum).Sum }
function Cap01([double]$x) { [math]::Min(1.0,[math]::Max(0.0,$x)) }
function Blend([double]$x,[double]$y,[double]$t) { (1-$t)*$x+$t*$y }
function Cents([decimal]$d) { [math]::Round($d,2,[MidpointRounding]::AwayFromZero) }
function New-Vintage([int]$category,[double]$amount,[double]$life) {
    [pscustomobject]@{ Category=$category; Net=$amount; Charge=$amount/$life }
}

function Build-Opening([bool]$reclassify, [bool]$costCorrection) {
    $equity=$sept.Equity
    $funded=$sept.Bond+$sept.FinanceLease
    $minLiquidity=$cashBridge.OpeningCashMinimum
    $sepFree=$sept.Liquid-$sept.RestrictedShort
    $nonop=$sept.EquityInvestments-$sept.RestrictedLong
    $distPayable=if($reclassify){$dividendDeclared}else{0.0}
    $invested=$equity+$funded+$distPayable-($sepFree-$minLiquidity)-$nonop
    $elapsed=$cashBridge.DaysElapsed/$cashBridge.DecemberDays
    $distribution=if($reclassify){$dividendDeclared}else{$cashBridge.DividendPaid}
    $actualProceeds=if($costCorrection){$newBondCashBeforeIssuerExpense-$bondIssuerExpense}else{$cashBridge.BondProceeds}
    $decFree=$sepFree+$actualProceeds-$distribution+$elapsed*($cashBridge.QuarterlyCFO-($cashBridge.QuarterlyCashCapex+$cashBridge.QuarterlyBuybacksCash+$cashBridge.QuarterlyFinancePrincipal+$cashBridge.QuarterlySupplierDeployment))
    $decDebt=$funded+$cashBridge.BondCarryingAdd+$elapsed*($cashBridge.QuarterlyFinanceAdd-$cashBridge.QuarterlyFinancePrincipal)
    $ppe=$sept.PPandE+$elapsed*($cashBridge.QuarterlyCashCapex+$cashBridge.QuarterlyFinanceAdd-$cashBridge.QuarterlyPPandEDepreciation)+($cashBridge.DecemberCapitalAP-$sept.CapitalPayables)
    $ia=$sept.Intangible-$elapsed*$cashBridge.QuarterlyIntangibleAmort
    $supplier=$sept.SupplierReceivables+$sept.RestrictedShort+$sept.RestrictedLong+$elapsed*$cashBridge.QuarterlySupplierDeployment
    $baseCurrent=$cashBridge.DecemberAR+$cashBridge.DecemberInventory+$cashBridge.DecemberOtherCurrent
    $baseCL=$cashBridge.DecemberTradeAP+$cashBridge.DecemberCapitalAP+$cashBridge.DecemberDeferredRevenue+24.0
    $otherAssets=$sept.Goodwill+$sept.OtherLongAsset
    $allLiabsAfterReclass=$sept.Liabilities-$funded-$distPayable
    $fixedLiab=$allLiabsAfterReclass-($sept.OperatingLeaseDebt+$sept.Payables+$sept.Unearned+$sept.TaxAccrual+24.0)
    $operAssets=$minLiquidity+$ppe+$ia+$supplier+$baseCurrent+$otherAssets+$sept.OperatingLeaseAsset
    $operLiabs=$baseCL+$fixedLiab+$sept.TaxAccrual+$sept.OperatingLeaseDebt
    [pscustomobject]@{ Invested=$invested; Weight=$funded/$invested; Debt=$decDebt; Equity=$operAssets-$operLiabs-$decDebt; Assets=$operAssets; OpLiabs=$operLiabs; OtherAssets=$otherAssets; FixedLiab=$fixedLiab; Min=$minLiquidity; Supplier=$supplier; WC=$baseCurrent-$baseCL; PPE=$ppe; Intangible=$ia; Cash=$decFree; Excess=$decFree-$minLiquidity+($nonop-$sept.OtherEquityMethod)*$assets.OtherRealization; LabExcess=($assets.OpenAIPostMoney-$assets.OpenAIRoundCommitment)*$assets.OldOwnership*$assets.SaleAndTaxFactor-$assets.UnfundedCommitment }
}

# The sales book is rebuilt from quarterly day weights and product volume/price factors.
function Build-Revenue($case) {
    $revenue=[System.Collections.Generic.List[object]]::new()
    $last=[double[]]::new($assumedQuarterKeys.Count)
    for($k=0;$k -lt $last.Length;$k++){
        $last[$k]=$quarterly[0].Products[$k]*$quarterly[0].Days/$quarterly[0].Denominator
        for($q=1;$q -lt $quarterly.Count;$q++){
            $x=$quarterly[$q]
            $last[$k]+=$x.Products[$k]*$x.Days/$x.Denominator*$case.First[$k]
        }
    }
    $revenue.Add($last)
    for($t=2;$t -le $case.Years;$t++){
        $now=[double[]]::new($last.Length)
        for($k=0;$k -lt $last.Length;$k++){
            $y0=$yield12[$k]/100; $y1=$yieldMature[$k]/100
            $unitYield=Blend $y0 $y1 (Cap01 (($t-2)/[math]::Max(6,$case.Years-2)))
            $salesRate=if($t -lt 6){$case.Rate1[$k]*.01}else{$case.Rate2[$k]*.01}
            $tail=if($k -eq 5){-.01}elseif($k -eq 2){.023}else{$case.LongMarginGrowth}
            if($case.Years -eq 10 -and $t -gt 8){$salesRate=Blend $salesRate $tail (($t-8)/2)}
            if($case.Years -eq 20 -and $t -gt 10){$salesRate=Blend $salesRate $tail (($t-10)/10)}
            $units=(1+$salesRate)/(1+$unitYield)
            switch($k) {
                1 { if($t -eq 2 -and $case.Id -eq 'C'){$units-=.10}; if($t -eq 3 -and $case.Id -eq 'G'){$units-=.075}; $unitYield+=.01*$case.YieldAI*[math]::Max(.18,1-($t-2)/12) }
                2 { if($t -eq 2 -and $case.Id -eq 'E'){$units=.32} }
                3 { if($t -eq 3 -and $case.Id -eq 'D'){$units-=.035}; $unitYield+=.01*$case.YieldSuite*[math]::Max(.25,1-($t-2)/12) }
                10 { if($t -eq 4){$units-=.095}; if($t -eq 5){$units+=.100} }
            }
            $now[$k]=$last[$k]*$units*(1+$unitYield)
        }
        if($t -eq $commercialTerms.FeeSunsetPeriod){$now[2]*=1-$commercialTerms.FeeFraction}
        if($t -eq $commercialTerms.LicenseTransitionPeriod -and $case.Id -ne 'E'){$now[1]*=1-$commercialTerms.CompetingModelTransition}
        $revenue.Add($now); $last=$now
    }
    return ,$revenue
}

function Build-Case($case,$start,[bool]$noBorrow=$false,$freeze=$null) {
    $salesBook=Build-Revenue $case
    # Vintages 0/1/2 are compute, sites and consumer equipment. 3/4 are enterprise/consumer intangibles.
    $computeOpening=$start.PPE*$cashBridge.ComputeFraction
    $fleet=[System.Collections.Generic.List[object]]::new()
    $balances=@($computeOpening,($start.PPE-$computeOpening-$cashBridge.OpeningTangibleOther),$cashBridge.OpeningTangibleOther,($start.Intangible*.21),($start.Intangible*.79))
    $oldLives=@($recurring.ExistingComputeLife,$recurring.ExistingSiteLife,$recurring.ExistingDeviceLife,$recurring.ExistingIntangibleLife,$recurring.ExistingIntangibleLife)
    $lives=@($case.ComputeLife,$recurring.NewSiteLife,$recurring.NewDeviceLife,$recurring.NewIntangibleLife,$recurring.NewIntangibleLife)
    for($i=0;$i -lt 5;$i++){$fleet.Add((New-Vintage $i $balances[$i] $oldLives[$i]))}
    $previous=@{Debt=$start.Debt; Equity=$start.Equity; WC=$start.WC; Supplier=$start.Supplier; Cash=$start.Min; TaxReserve=$sept.TaxAccrual; Timing=0.; LeaseAsset=$sept.OperatingLeaseAsset; LeaseLiab=$sept.OperatingLeaseDebt}
    $result=[System.Collections.Generic.List[object]]::new()
    for($t=1;$t -le $case.Years;$t++){
        $x=$salesBook[$t-1]
        $a=Add-Up $x[0..7]; $d=Add-Up $x[8..12]; $sales=$a+$d
        $fraction=($t-1)/($case.Years-1)
        $mix=Cap01 (($t-1)/[math]::Min(10,$case.Years-1))
        $freezeOn=($null -ne $freeze -and $t -ge $freeze.Period)
        $delivery=[double[]]::new(2)
        for($k=0;$k -lt $x.Length;$k++){
            $cost=$deliveryBase[$k]
            if($k -lt 5){$cost+=$case.OpShift[$k]*$mix}
            if($k -eq 9){$cost+=.020*(1-$mix)}
            if($k -lt 8){$delivery[0]+=$x[$k]*$cost}else{$delivery[1]+=$x[$k]*$cost}
        }
        if($t -le $case.ExitCost.Count){$delivery[0]+=$case.ExitCost[$t-1]}
        $rdA=$a*((Blend $recurring.AResearchStart $recurring.AResearchLong $fraction)+$case.ExtraRD*(1-.25*$fraction))
        $rdD=$d*(Blend $recurring.CResearchStart $recurring.CResearchLong $fraction)
        $cashOpexA=$rdA+$a*((Blend $recurring.ASalesStart $recurring.ASalesLong $fraction)+$case.SalesShift+(Blend $recurring.AAdminStart $recurring.AAdminLong $fraction))
        $cashOpexD=$rdD+$d*((Blend $recurring.CSalesStart $recurring.CSalesLong $fraction)+(Blend $recurring.CAdminStart $recurring.CAdminLong $fraction))
        if($t -eq 1){
            $stub=$quarterly[0]; $dayFraction=$stub.Days/$stub.Denominator
            $stubDelivery=0.; for($k=0;$k -lt $x.Length;$k++){$stubDelivery+=$deliveryBase[$k]*$stub.Products[$k]}
            $stubDelivery+=.020*$stub.Products[9]
            $actualCogsCash=$decemberCostGuide.Cogs-$decemberCostGuide.DA*$decemberCostGuide.DepreciationInCogs
            $actualOpExCash=$decemberCostGuide.Opex-$decemberCostGuide.DA*(1-$decemberCostGuide.DepreciationInCogs)
            $stubOpex=$cashOpexA*(Add-Up $stub.Products[0..7])/$a+$cashOpexD*(Add-Up $stub.Products[8..12])/$d
            $update=($actualCogsCash-$stubDelivery)*$dayFraction
            $delivery[0]+=$update*$decemberCostGuide.EnterpriseShare
            $delivery[1]+=$update*(1-$decemberCostGuide.EnterpriseShare)
            $update=($actualOpExCash-$stubOpex)*$dayFraction
            $cashOpexA+=$update*$decemberCostGuide.EnterpriseShare
            $cashOpexD+=$update*(1-$decemberCostGuide.EnterpriseShare)
        }
        $pretangibleA=$a-$delivery[0]-$cashOpexA
        $pretangibleD=$d-$delivery[1]-$cashOpexD
        $currentAssets=($sales-$x[2])*(Blend $tradeRatios.ARCoreStart $tradeRatios.ARCoreLong $mix)+$x[2]*(Blend $tradeRatios.ARLabStart $tradeRatios.ARLabLong $mix)+$d*$tradeRatios.InventoryConsumer+$sales*(Blend $tradeRatios.PrepayStart $tradeRatios.PrepayLong $mix)
        $currentLiabs=$sales*((Blend $tradeRatios.TradeAPStart $tradeRatios.TradeAPLong $mix)+(Blend $tradeRatios.CapAPStart $tradeRatios.CapAPLong $mix)+(Blend $tradeRatios.UnearnedStart $tradeRatios.UnearnedLong $mix)+(Blend $tradeRatios.OtherLiabStart $tradeRatios.OtherLiabLong $mix))
        if($freezeOn){$currentAssets=$currentLiabs+$freeze.WCShare*$sales}
        $wcap=$currentAssets-$currentLiabs
        $deltaWC=$wcap-$previous.WC
        $supplier=($x[0]+$x[1]+$x[2])*(Blend $tradeRatios.SupplierStart $case.SupplierLong (Cap01 (($t-1)/8)))
        $min=$sales*$tradeRatios.CashRatio
        $assetDelta=$supplier-$previous.Supplier+$min-$previous.Cash
        $priorDep=[double[]]::new(5)
        foreach($v in $fleet){$priorDep[$v.Category]+=[math]::Min($v.Net,$v.Charge)}
        $adds=[double[]]::new(5)
        $adds[2]=$d*$recurring.DeviceCapex; $adds[3]=$a*$recurring.EnterpriseIntangible; $adds[4]=$d*$recurring.DeviceIntangible

        if($t -eq 1){
            $gross=0.; foreach($q in $quarterly){$gross+=$q.Capex*$q.Days/$q.Denominator}
            switch($case.Id){'B'{$gross+=7};'C'{$gross-=5};'G'{$gross-=15}}
            $adds[0]=.72*($gross-$adds[2]); $adds[1]=.28*($gross-$adds[2])
        } else {
            $prevX=$salesBook[$t-2]
            $grow=0.0; $map=@(0,1,2,4)
            for($k=0;$k -lt 4;$k++){$grow+=$case.Turns[$k]*[math]::Max(0.0,$x[$map[$k]]-$prevX[$map[$k]])}
            $factor=Cap01 (($t-2)/8)
            $replaceRate=if($case.Id -eq 'I'){$newCase.Replacement}else{$matureReplacement[$case.Id]}
            $growthRate=if($case.Id -eq 'I'){$newCase.Incremental}else{$matureNewCapacity[$case.Id]}
            $replacement=Blend .90 $replaceRate $factor
            $demand=Blend 1.0 $growthRate $factor
            if($case.Id -in @('C','E') -and $t -in @(3,4)){$demand*=.80}
            $adds[0]=$replacement*$priorDep[0]+.76*$demand*$grow
            $adds[1]=.91*$priorDep[1]+.24*$demand*$grow
            $floor=if($t-2 -lt $case.CapFloor.Count){$case.CapFloor[$t-2]}else{0.0}
            $shortfall=[math]::Max(0.,$floor-(Add-Up $adds[0..2]))
            $adds[0]+=.69*$shortfall; $adds[1]+=.31*$shortfall
        }
        $totalCap=Add-Up $adds[0..2]
        if($freezeOn){
            $totalCap=$freeze.CapShare*$sales
            $adds[0]=$totalCap*$freeze.ComputeShare; $adds[1]=$totalCap*$freeze.SiteShare
            $adds[2]=$totalCap-$adds[0]-$adds[1]
        } elseif($t -gt $case.Years-4){
            $taxKeep=1-$basicIncomeTax.BookLong
            $incR=if($case.R -eq 0){[double]$discount}else{$case.R}
            $steady=$taxKeep*$g/$incR
            $annualCoefficient=0.; for($k=0;$k -lt 3;$k++){$annualCoefficient+=$adds[$k]/$totalCap*.5/$lives[$k]}
            $carryCharge=(Add-Up $priorDep)+.5*$adds[3]/$lives[3]+.5*$adds[4]/$lives[4]
            $target=($steady*($pretangibleA+$pretangibleD-$carryCharge)+$carryCharge-$deltaWC-$adds[3]-$adds[4]-$assetDelta)/(1+($steady-1)*$annualCoefficient)
            $scale=(Blend $totalCap ([math]::Max(0.,$target)) (($t-$case.Years+4)/4))/$totalCap
            for($k=0;$k -lt 3;$k++){$adds[$k]*=$scale}
            $totalCap=Add-Up $adds[0..2]
        }
        foreach($v in $fleet){$v.Net-=[math]::Min($v.Net,$v.Charge)}
        $da=[double[]]($priorDep.Clone())
        for($k=0;$k -lt 5;$k++){
            if($adds[$k] -le 0){continue}
            $v=New-Vintage $k $adds[$k] $lives[$k]
            $da[$k]+=.5*$v.Charge; $v.Net-=.5*$v.Charge; $fleet.Add($v)
        }
        $impairment=if($t -le $case.Impair.Count){$case.Impair[$t-1]}else{0.0}
        $loss=$impairment
        foreach($v in $fleet){
            if($v.Category -ne 0 -or $v.Net -le 0 -or $loss -le 0){continue}
            $used=[math]::Min($loss,$v.Net); $v.Charge*=($v.Net-$used)/$v.Net; $v.Net-=$used; $loss-=$used
        }
        if($loss -gt 1e-9){throw 'Impairment exceeds net carrying amount'}
        $daA=$da[0]+$da[1]+$da[3]; $daD=$da[2]+$da[4]
        $ebitA=$pretangibleA-$daA; $ebitD=$pretangibleD-$daD
        if($freezeOn){
            $targetDA=$freeze.DAShare*$sales
            $deltaDA=$targetDA-$daA-$daD
            $pBalance=0.; foreach($v in $fleet){if($v.Category -lt 3){$pBalance+=$v.Net}}
            if($pBalance -le $deltaDA){throw 'Peak depreciation exceeds carrying amounts'}
            foreach($v in $fleet){if($v.Category -lt 3){$v.Net*=(1-$deltaDA/$pBalance)}}
            $daA=$targetDA*$freeze.DAAllocatedA; $daD=$targetDA-$daA
            $ebitA=$a*$freeze.EbitaShare; $ebitD=$sales*$freeze.Margin-$ebitA
        }
        $totalDA=$daA+$daD; $ebit=$ebitA+$ebitD
        $cogsA=$delivery[0]+$recurring.ADACogs*$daA
        $cogsD=$delivery[1]+$recurring.CDACogs*$daD
        if($freezeOn){$cogsA=$a*$freeze.CogsAShare; $cogsD=$d*$freeze.CogsDShare}
        $interest=$previous.Debt*$case.DebtCoupon
        $pretax=$ebit-$interest
        $bookRate=Blend $basicIncomeTax.BookFirst $basicIncomeTax.BookLong (Cap01 (($t-1)/3))
        $tax=$pretax*$bookRate
        $cashTaxRate=if($t -le $basicIncomeTax.CashRates.Count){$basicIncomeTax.CashRates[$t-1]}else{$basicIncomeTax.BookLong}
        $credit=if($t -le $basicIncomeTax.NOLBenefit.Count){$basicIncomeTax.NOLBenefit[$t-1]}else{0.0}
        $deltaDeferred=$tax-$pretax*$cashTaxRate+$credit
        $irs=if($t -eq $basicIncomeTax.IRSYear){$basicIncomeTax.IRSPayment}else{0.0}
        $other=$assetDelta+$adds[3]+$adds[4]-$deltaDeferred+$irs
        $reinvest=$totalCap-$totalDA+$deltaWC+$other
        $borrowing=if($noBorrow){0.0}else{$start.Weight*$reinvest}
        $ni=$pretax-$tax
        $owner=$ni-$reinvest+$borrowing
        $debt=$previous.Debt+$borrowing; $equity=$previous.Equity+$ni-$owner-$impairment
        $rents=.18*$adds[1]-.039*$previous.LeaseAsset
        $leaseAsset=$previous.LeaseAsset+$rents; $leaseLiab=$previous.LeaseLiab+$rents
        $deferred=$previous.Timing+$deltaDeferred; $taxReserve=$previous.TaxReserve-$irs
        $netPPE=0.; $netIntang=0.; foreach($v in $fleet){if($v.Category -lt 3){$netPPE+=$v.Net}else{$netIntang+=$v.Net}}
        $opAssets=$currentAssets+$netPPE+$netIntang+$start.OtherAssets+$supplier+$min+$leaseAsset
        $opLiabs=$currentLiabs+$start.FixedLiab+$leaseLiab+$deferred+$taxReserve
        $residual=$opAssets-$opLiabs-$debt-$equity
        if([math]::Abs($residual) -gt 1e-8){throw "Operating balance sheet fails $($case.Id) P${t}: $residual"}
        $row=[pscustomobject]@{ID=$case.Id; Period=$t; Date=$valuationDate.AddYears($t).ToString('yyyy-MM-dd'); Sales=$sales; ARev=$a; DRev=$d; ACogs=$cogsA; DCogs=$cogsD; AOpEx=$a-$cogsA-$ebitA; DOpEx=$d-$cogsD-$ebitD; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; SBC=$sales*(Blend $recurring.SbcStart $recurring.SbcLong $fraction); NI=$ni; CapA=$adds[0]+$adds[1]; CapD=$adds[2]; DA=$totalDA; WCInvest=$deltaWC; Other=$other; Reinvest=$reinvest; Borrow=$borrowing; Owner=$owner; Assets=$opAssets; OpLiabs=$opLiabs; Debt=$debt; Equity=$equity; BookRate=$bookRate; CapShare=$totalCap/$sales; DAShare=$totalDA/$sales; WCShare=$wcap/$sales; ComputeShare=$adds[0]/$totalCap; SiteShare=$adds[1]/$totalCap; DAAllocatedA=$daA/$totalDA; EbitaShare=$ebitA/$a; CogsAShare=$cogsA/$a; CogsDShare=$cogsD/$d; PPE=$netPPE; Intangibles=$netIntang; Supplier=$supplier; CurrentAssets=$currentAssets; CurrentLiabs=$currentLiabs; TaxLiab=$taxReserve+$deferred; LeaseAsset=$leaseAsset; LeaseLiab=$leaseLiab; Impairment=$impairment; RAndD=$rdA+$rdD; BalanceResidual=$residual}
        for($k=0;$k -lt $x.Length;$k++){$row | Add-Member -NotePropertyName $assumedQuarterKeys[$k] -NotePropertyValue $x[$k]}
        $result.Add($row)
        $previous=@{Debt=$debt; Equity=$equity; WC=$wcap; Supplier=$supplier; Cash=$min; TaxReserve=$taxReserve; Timing=$deferred; LeaseAsset=$leaseAsset; LeaseLiab=$leaseLiab}
    }
    return ,$result.ToArray()
}

function Discount-Case($case,$start,$book,[double]$dr,[bool]$noBorrow=$false) {
    $end=$book[-1]
    $incReturn=if($case.R -eq 0){$dr}else{$case.R}
    $forecastPV=0.; $factor=1.
    foreach($row in $book){$factor*=1+$dr; $forecastPV+=$row.Owner/$factor}
    $termEBIT=$end.EBIT*(1+$g)
    $nopat=$termEBIT*(1-$end.BookRate)
    $net=$nopat-$end.Debt*$case.DebtCoupon*(1-$end.BookRate)
    $reinvest=$g*$nopat/$incReturn
    $borrowing=if($noBorrow){0.0}else{$reinvest*$start.Weight}
    $terminalCF=$net-$reinvest+$borrowing
    $terminalValue=$terminalCF/($dr-$g)
    $terminalPV=$terminalValue/$factor
    $extras=$start.Excess+$start.LabExcess*$case.OpenAIFactor
    [pscustomobject]@{Value=($forecastPV+$terminalPV+$extras)/$shares; ForecastPV=$forecastPV; TerminalPV=$terminalPV; Excess=$extras; TerminalEBIT=$termEBIT; NOPAT=$nopat; TerminalNI=$net; TerminalInvestment=$reinvest; TerminalBorrow=$borrowing; TerminalCF=$terminalCF; TerminalValue=$terminalValue; Return=$incReturn}
}

function Run-Set([string]$stage,[bool]$reclass,[bool]$cost,[bool]$newOutcome,[bool]$sensitivity) {
    $opening=Build-Opening $reclass $cost
    $catalog=[System.Collections.Generic.List[hashtable]]::new()
    foreach($case in $scenarios){$catalog.Add($case.Clone())}
    if($newOutcome){
        $catalog[0].Probability-=$newCase.Weight
        $fresh=$scenarios[0].Clone()
        $fresh.Id=$newCase.ID; $fresh.Name=$newCase.Name; $fresh.Probability=$newCase.Weight
        $fresh.ComputeLife=$newCase.NewComputeLife; $fresh.R=$newCase.Return
        $fresh.DebtCoupon=$newCase.BorrowCost
        $fresh.OpShift=[double[]]($fresh.OpShift.Clone()); $fresh.OpShift[1]+=$newCase.DirectAI; $fresh.OpShift[4]+=$newCase.DirectAgent
        $catalog.Add($fresh)
    }
    $values=[System.Collections.Generic.List[object]]::new(); $all=[System.Collections.Generic.List[object]]::new()
    foreach($case in $catalog){
        $book=Build-Case $case $opening
        $v=Discount-Case $case $opening $book $discount
        $peak=$book | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
        $record=[pscustomobject]@{ ID=$case.Id; Name=$case.Name; Weight=$case.Probability; Value=$v.Value; Display=(Cents $v.Value); P1=$book[0].Sales; P1NI=$book[0].NI; P2=$book[1].Sales; P2NI=$book[1].NI; P5=$book[4].Sales; P10=$book[9].Sales; TermYear=$case.Years; Margin=$book[-1].Margin; Peak=$peak.Period; Minus=$null; Plus=$null; Without=$null; Held=$null; ForecastPV=$v.ForecastPV; TerminalPV=$v.TerminalPV; Excess=$v.Excess; TerminalEBIT=$v.TerminalEBIT; TerminalNOPAT=$v.NOPAT; TerminalNI=$v.TerminalNI; TerminalInvestment=$v.TerminalInvestment; TerminalBorrow=$v.TerminalBorrow; TerminalCF=$v.TerminalCF; TerminalValue=$v.TerminalValue; Return=$v.Return }
        if($sensitivity){
            $record.Minus=(Discount-Case $case $opening $book ($discount-.01d)).Value
            $record.Plus=(Discount-Case $case $opening $book ($discount+.01d)).Value
            $record.Without=(Discount-Case $case $opening (Build-Case $case $opening $true) $discount $true).Value
            $record.Held=(Discount-Case $case $opening (Build-Case $case $opening $false $peak) $discount).Value
        }
        $values.Add($record)
        foreach($row in $book){$all.Add($row)}
    }
    $rawDistress=(Add-Up $distress.Gross)-(Add-Up $distress.Claims)
    $distressValue=[math]::Max(0.0,$rawDistress)/[math]::Pow(1+$discount,$distress.Year)/$shares
    $values.Add([pscustomobject]@{ID='H';Name=$distress.Name;Weight=$distress.Probability;Value=$distressValue;Display=(Cents $distressValue)})
    [decimal]$prob=0; [decimal]$weighted=0; [decimal]$p1=0; [decimal]$p2=0; [decimal]$ni1=0; [decimal]$ni2=0
    foreach($entry in $values){
        $prob+=$entry.Weight; $weighted+=$entry.Weight*$entry.Display
        $p1+=$entry.Weight*[decimal]$entry.P1; $p2+=$entry.Weight*[decimal]$entry.P2
        $ni1+=$entry.Weight*[decimal]$entry.P1NI; $ni2+=$entry.Weight*[decimal]$entry.P2NI
    }
    if($prob -ne 1d){throw "Probabilities fail in ${stage}: $prob"}
    [pscustomobject]@{Stage=$stage; Values=$values; Book=$all; Opening=$opening; Weighted=(Cents $weighted); P1=$p1; P2=$p2; NI1=$ni1; NI2=$ni2; UnflooredH=$rawDistress/[math]::Pow(1+$discount,$distress.Year)/$shares}
}

$replica=Run-Set 'Rebuilt old drivers' $false $false $false $false
foreach($entry in $replica.Values){if($oldCaseValues[$entry.ID] -ne $entry.Display){throw "Rebuild differs for $($entry.ID): $($entry.Display) vs $($oldCaseValues[$entry.ID])"}}
$reclass=Run-Set 'Dividend correction' $true $false $false $false
$issue=Run-Set 'Funding precision' $true $true $false $false
$final=Run-Set 'Replacement burden' $true $true $true $true

foreach($set in @($replica,$reclass,$issue,$final)){
    "{0}: weighted {1:F2}; invested capital {2:F6}, L {3:P6}, December open cash {4:F6}, open debt {5:F6}, op assets/liab/eq {6:F6}/{7:F6}/{8:F6}" -f $set.Stage,$set.Weighted,$set.Opening.Invested,$set.Opening.Weight,$set.Opening.Cash,$set.Opening.Debt,$set.Opening.Assets,$set.Opening.OpLiabs,$set.Opening.Equity
    foreach($entry in $set.Values){"{0} {1:F2} {2:F2}" -f $entry.ID,$entry.Weight,$entry.Display}
}
"H unfloored per share {0:F6}; weighted P1 Revenue/NI/EPS {1:F4}/{2:F4}/{3:F6}; weighted P2 {4:F4}/{5:F4}/{6:F6}" -f $final.UnflooredH,$final.P1,$final.NI1,($final.NI1/$shares),$final.P2,$final.NI2,($final.NI2/$shares)
if($WriteTables){
    $final.Book | Export-Csv (Join-Path $PSScriptRoot '03-refute-forecast.csv') -NoTypeInformation -Encoding UTF8
    $final.Values | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $stages=foreach($set in @($replica,$reclass,$issue,$final)){foreach($entry in $set.Values){[pscustomobject]@{Stage=$set.Stage;ID=$entry.ID;Weight=$entry.Weight;Value=$entry.Display;Weighted=$set.Weighted}}}
    $stages | Export-Csv (Join-Path $PSScriptRoot '03-refute-stages.csv') -NoTypeInformation -Encoding UTF8
    $lines=[System.Collections.Generic.List[string]]::new()
    $lines.Add('# Revised annual schedules in USD billions')
    foreach($entry in $final.Values){
        if($entry.ID -eq 'H'){continue}
        $lines.Add('');$lines.Add("## $($entry.ID) $($entry.Name)");$lines.Add('')
        $lines.Add('| P | Sales A/D | COGS A/D | OpEx A/D | EBIT % | Interest/tax/SBC/NI | Capex A/D/D&A | WC/other/net investment | Borrowing/owner cash | Operating assets/liabs/debt/equity |')
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach($row in $final.Book){
            if($row.ID -ne $entry.ID){continue}
            $lines.Add(('| {0} | {1:F1}/{2:F1} | {3:F1}/{4:F1} | {5:F1}/{6:F1} | {7:P1} | {8:F1}/{9:F1}/{10:F1}/{11:F1} | {12:F1}/{13:F1}/{14:F1} | {15:F1}/{16:F1}/{17:F1} | {18:F1}/{19:F1} | {20:F1}/{21:F1}/{22:F1}/{23:F1} |' -f $row.Period,$row.ARev,$row.DRev,$row.ACogs,$row.DCogs,$row.AOpEx,$row.DOpEx,$row.Margin,$row.Interest,$row.Tax,$row.SBC,$row.NI,$row.CapA,$row.CapD,$row.DA,$row.WCInvest,$row.Other,$row.Reinvest,$row.Borrow,$row.Owner,$row.Assets,$row.OpLiabs,$row.Debt,$row.Equity))
        }
    }
    $lines | Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
    $json=[System.Collections.Generic.List[string]]::new(); $json.Add('[')
    for($k=0;$k -lt $final.Values.Count;$k++){
        $entry=$final.Values[$k]; $comma=if($k -lt $final.Values.Count-1){','}else{''}
        $escapedName=ConvertTo-Json -InputObject $entry.Name -Compress
        $json.Add('  {'+('"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}' -f $escapedName,$entry.Weight,$entry.Display)+'}'+$comma)
    }
    $json.Add(']'); $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
}
