param([ValidateSet('Audit','Schedules','ConsensusInputs')][string]$Mode='Audit')
$ErrorActionPreference='Stop'
# Reuse the stated inputs as data. No executable functions or output schedules from
# 02-model-dcf.ps1 participate in this implementation.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$expectedRevenue = @{
    A=@(780d,1150d); B=@(515d,665d); C=@(650d,890d); D=@(890d,1450d); E=@(635d,845d); F=@(790d,1215d)
}
$prior = @{A=145.34d;B=51.03d;C=93.04d;D=196.41d;E=111.41d;F=149.57d;G=0d}
$priorFrozen = @{A=70.57d;B=8.55d;C=43.21d;D=87.24d;E=70.01d;F=71.80d;G=0d}
$ratesAtP2 = @{A=1.26d;B=1.16d;C=1.20d;D=1.32d;E=.92d;F=1.26d;H=1.15d}
$buildAtP2 = @{A=.99d;B=.83d;C=.93d;D=1.07d;E=.76d;F=.99d;H=.91d}
$originalRiskFree=4.84d/100d
$riskFree=4.90d/100d
$premium=4.62d/100d
$originalRate=$originalRiskFree+$premium
$discountRate=$riskFree+$premium
$escrow=1d
$anthropicPurchase=10d
$anthropicHaircut=[decimal]$SpaceXHaircut
$anthropicCharge=$anthropicPurchase*$anthropicHaircut
$frontierProbability=.05d
$growth=$Assumptions.Growth
$baseCaseIds=@($Cases.Keys)
$frontierCase=@{
    Name='Frontier Release Limits'; P=$frontierProbability
    End5=[decimal[]]@(332,75,24,64,14,6,147,23,18,4,1)
    End10=[decimal[]]@(419,128,15,105,20,8,246,30,18,4.2,.8)
    SearchPrice=.014d; CloudPrice=-.035d; SearchExtraTrough=.035d
    Search5=.229d; Search10=.199d; Tac5=.139d; Tac10=.126d
    Cloud5=.432d; Cloud10=.390d; Rent10=.0195d; Sbc10=.062d
    MidCap=.255d; LateCap=.175d; Return=.140d
    Waymo5=$Cases.A.Waymo5; Waymo10=$Cases.A.Waymo10
}
$stubDays=15d
$quarterDays=92d
$q4Build=$FY26GuidedCapex-$ActualCapex9M26
$forecastP1Capex=$FY27CashCapex+$P1NewFinanceLeaseAssets-$P1CapitalizedInterestExcluded+($q4Build-$Q427CashCapex)*$stubDays/$quarterDays
$p0Revenue=357.269d
foreach ($q4Line in $Q426) { $p0Revenue += $q4Line }
$totalCoupon=$PreferredFace*$PreferredCoupon
$originalCoupons=@($totalCoupon,$totalCoupon,(150d*$totalCoupon/365d),0d,0d,0d,0d,0d,0d,0d)
# Series A and B pay on February 15, May 15, August 15 and November 15.
# May 15, 2029 is both the final dividend date and required conversion date.
$cashCoupons=@($totalCoupon,$totalCoupon,(2d*$totalCoupon/4d),0d,0d,0d,0d,0d,0d,0d)
$stressCoupon=$totalCoupon*31d/360d

function Sum-Values($List) {
    $v=0d
    foreach ($item in $List) { $v += [decimal]$item }
    $v
}

function Weigh([decimal]$Low,[decimal]$High,[decimal]$FromHigh) {
    (1d-$FromHigh)*$Low+$FromHigh*$High
}

function Curve([decimal]$First,[decimal]$Fifth,[decimal]$Last,[int]$Year) {
    if ($Year -gt 5) { return Weigh $Fifth $Last (($Year-5d)/5d) }
    Weigh $First $Fifth (($Year-1d)/4d)
}

function Opening-Bridge {
    $debtSep=$Published.Debt+$Published.FinanceLeases
    $cashAndInvestments=$Published.CashSecurities+$Published.PrivateSecurities
    $otherClaims=$FinancialAssetDTL+$Published.Fines+$Published.TaxReserve
    $icSep=$Published.Equity+$debtSep+$MinCash+$otherClaims-$cashAndInvestments-$Published.FiberHeldForSale
    $freshNotes=$WaymoDebt+$UsdPerEur*($NovemberEurFace+$NovemberCadFace/$CadPerEur)
    $calendarElapsed=1d-$stubDays/$quarterDays
    $cashMovement=$freshNotes-($Q4CommonDistributionsThroughDate+$Q4PreferredDistributionsThroughDate+$NewDebtIssuanceCost+$Q4FinanceLeasePrincipalThroughDate)+$calendarElapsed*($EstimatedQ426OperatingCash-$q4Build)
    $investmentMovement=$EstimatedQ4FinanceLeaseAssetsThroughDate+$calendarElapsed*($q4Build-$EstimatedQ426DA)
    $productAssets=$Published.PPENet-$Published.CapitalPayables+$investmentMovement
    $icDec=$icSep+$investmentMovement+$OpeningAccrualBuildup
    $debtDec=$debtSep+$freshNotes+$EstimatedQ4FinanceLeaseAssetsThroughDate-$Q4FinanceLeasePrincipalThroughDate
    $opPayables=$Published.AccountsPayable+$Published.AccruedComp+$Published.AccruedShare+$Published.DeferredRevenue+$Published.OtherCurrentLiabilities-
        ($Published.Fines+$Published.CurrentOpLease+$Published.CurrentDebt+$Published.CurrentFinLease+$Published.CapitalPayables+$Published.UnsettledTrades+$Published.CurrentTax)
    $netWc=$Published.Receivables+$Published.Inventory+$Published.CurrentOther-$Published.FiberHeldForSale-$opPayables+$OpeningAccrualBuildup
    $leaseNet=$Published.OpLeaseAsset-$Published.OpLeaseDebt
    $otherAssets=$icDec-$productAssets-$MinCash-$netWc-$leaseNet
    $excess=$cashAndInvestments+$cashMovement-$MinCash-$otherClaims-$Published.NCI+
        $GFiberCash+$GFiberNoteFace*$GFiberNoteValueFraction-$Published.RestrictedSpaceX*$SpaceXHaircut-$Published.PrivateSecurities*$Assumptions.PrivateHaircut
    [pscustomobject]@{DebtSeptember=$debtSep;CapitalSeptember=$icSep;Debt=$debtDec;Capital=$icDec;Leverage=$debtSep/$icSep;Excess=$excess;
        PPE=$productAssets;WC=$netWc;LeaseNet=$leaseNet;Other=$otherAssets;CashMovement=$cashMovement}
}

$open=Opening-Bridge

function Product-Revenue([string]$ID,$Case) {
    $unitIntervals=@{3=@(2,5,.31d);4=@(2,5,.65d);6=@(5,9,.30d);7=@(5,9,.57d);8=@(5,9,.80d)}
    $periods=for($j=0;$j -lt 10;$j++){[ordered]@{}}
    $prices=[decimal[]]@($Case.SearchPrice,.025d,.019d,.026d,0d,.010d,$Case.CloudPrice,.024d,-.042d,-.015d,.020d)
    for ($k=0;$k -lt $Products.Count;$k++) {
        $product=$Products[$k]
        $p1=($FY27[$k]*$quarterDays+($Q426[$k]-$Q427[$k])*$stubDays)/$quarterDays
        $p2=switch ($product) {
            {$_ -in $AdProducts} { $p1*(1d-$Assumptions.CycleDecline);break }
            {$_ -in $CloudProducts} { $p1*$ratesAtP2[$ID];break }
            'Other' { $p1+.18d;break }
            default { $p1*1.115d }
        }
        if ($product -eq 'Search') { $p2*=1d-$Case.SearchExtraTrough }
        if ($product -eq 'Waymo' -and $ID -eq 'F') { $p2=$p1*1.8d }
        $pricePath=@(1d)
        for($p=1;$p -lt 10;$p++) { $pricePath+=($pricePath[$p-1]*(1d+$prices[$k])) }
        $p10Growth=$LastGrowth[$k]
        if($ID -eq 'B' -and $product -eq 'Search') {$p10Growth=.015d}
        if($ID -eq 'F' -and $product -eq 'Waymo') {$p10Growth=.115d}
        $units=@{1=$p1;2=$p2/$pricePath[1];5=$Case.End5[$k]/$pricePath[4];
            9=$Case.End10[$k]/((1d+$p10Growth)*$pricePath[8]);10=$Case.End10[$k]/$pricePath[9]}
        for($p=1;$p -le 10;$p++){
            if($unitIntervals.ContainsKey($p)){
                $start,$finish,$w=$unitIntervals[$p]
                $units[$p]=Weigh $units[$start] $units[$finish] $w
            }
            $periods[$p-1][$product]=$units[$p]*$pricePath[$p-1]
        }
    }
    ,$periods
}

function Cash-Cost([string]$ID,$Case,$Sales,[int]$Year,[decimal]$Total) {
    $z=($Year-1d)/9d
    $search=Curve $P1Cost.Search $Case.Search5 $Case.Search10 $Year
    if($Year -eq 2){$search+=.02d}
    $cloud=Curve $P1Cost.CloudUse $Case.Cloud5 $Case.Cloud10 $Year
    $rentMid=.025d
    if($ID -in 'B','E'){$rentMid=.038d}
    $rent=$Total*(Curve $P1Cost.Rent $rentMid $Case.Rent10 $Year)
    $waymoRate=Curve $P1Cost.Waymo .74d .67d $Year
    if($ID -eq 'F'){$waymoRate=Curve $P1Cost.Waymo .68d .53d $Year}
    $costByProduct=@{
        Search=$search+(Curve $P1Cost.SearchTac $Case.Tac5 $Case.Tac10 $Year)
        Network=$P1Cost.Network+(Curve $P1Cost.NetworkTac .657d .650d $Year)
        CloudUse=$cloud+$Assumptions.CloudCostShift*$z
        Waymo=$waymoRate
    }
    $costOfSales=0d
    foreach($product in $Products){
        $costCoefficient=$P1Cost[$product]
        if($costByProduct.ContainsKey($product)){$costCoefficient=$costByProduct[$product]}
        $costOfSales+=$costCoefficient*$Sales[$product]
    }
    $compensation=$Total*(Curve $P1Cost.SBC .067d $Case.Sbc10 $Year)
    $shared=$Total*(Curve $P1Cost.Shared .064d .058d $Year)
    if($ID -eq 'H'){$shared+=$Total*(Curve 0d .008d .005d $Year)}
    $fleetFixed=Curve $P1Cost.WaymoFixed $Case.Waymo5 $Case.Waymo10 $Year
    [pscustomobject]@{Total=$costOfSales+$compensation+$shared+$fleetFixed+$rent;Rent=$rent}
}

function Compute-Operating-Case([string]$ID,$Case,$Coupons,[decimal]$Rate,[bool]$Freeze,[bool]$NoBorrow) {
    $periodSales=Product-Revenue $ID $Case
    $capitalVintages=[Collections.Generic.List[decimal]]::new()
    $rows=[Collections.Generic.List[object]]::new()
    $requiredReturn=$Rate
    if($Case.Return -gt $Rate){$requiredReturn=[decimal]$Case.Return}
    $leverage=$open.Leverage
    if($NoBorrow){$leverage=0d}
    $previousTotalWC=$MinCash+$open.WC
    $productive=$open.PPE
    $parkingAssets=$open.Other
    $debt=$open.Debt
    $equity=$open.Capital-$debt
    $leaseLiability=$Published.OpLeaseDebt
    $pastRevenue=$p0Revenue
    $explicit=0d
    $discountMultiplier=1d
    for($y=1;$y -le 10;$y++){
        $sales=$periodSales[$y-1]
        $salesTotal=Sum-Values $sales.Values
        $ads=$sales.Search+$sales.YouTubeAds+$sales.Network
        $cloud=$sales.CloudUse+$sales.CloudApps+$sales.TPU
        $directCosts=Cash-Cost $ID $Case $sales $y $salesTotal
        $depreciation=$OpeningLegacyDA[$y-1]
        for($j=0;$j -lt $capitalVintages.Count;$j++){
            $depreciation+=$capitalVintages[$j]*(1d-$NewFastAssetShare)/$NewSlowLife
            if($y-1-$j -le $Assumptions.HardwareLife){
                $depreciation+=$capitalVintages[$j]*$NewFastAssetShare/$Assumptions.HardwareLife
            }
        }
        $operatingCash=$MinCash+$IncrementalCashRate*($salesTotal-$p0Revenue)
        $inventory=$sales.Devices*.18d+$sales.TPU*(Curve .46d .38d .32d $y)
        $receivablesAndPrepaids=$salesTotal*((Curve .157d .143d .136d $y)+(Curve .038d .033d .028d $y))
        $nonCashWC=$inventory+$receivablesAndPrepaids-$salesTotal*.129d-$ads*.033d-$cloud*.047d-$sales.Subscriptions*.085d
        $workingInvestment=$operatingCash+$nonCashWC-$previousTotalWC
        $operatingIncome=$salesTotal-$directCosts.Total-$depreciation
        $taxRate=$Tax[$y-1]
        $couponRate=$FundingRates[$y-1]
        $interest=$debt*$couponRate
        $otherInvestment=$salesTotal*$AcquisitionRatio
        $capPhase1=$forecastP1Capex*$Assumptions.BuildScale
        $capPhase2=$capPhase1*$buildAtP2[$ID]
        $capPhase5=$Case.MidCap*(Sum-Values $Case.End5)*$Assumptions.BuildScale
        $capitalSpend=switch($y){
            1 {$capPhase1}
            2 {$capPhase2}
            3 {Weigh $capPhase2 $capPhase5 .35d}
            4 {Weigh $capPhase2 $capPhase5 .70d}
            5 {$capPhase5}
            10 {$depreciation+$operatingIncome*(1d-$taxRate)*$growth/$requiredReturn-$workingInvestment-$otherInvestment}
            default {
                $capShare=Weigh $Case.MidCap $Case.LateCap (($y-5d)/4d)
                $salesTotal*$capShare*(Weigh $Assumptions.BuildScale 1d (($y-5d)/5d))
            }
        }
        if($Freeze -and $y -gt 5){
            $reference=$rows[4]
            $ratio=$salesTotal/$reference.Revenue
            $capitalSpend=$reference.Capex*$ratio
            $depreciation=$reference.DA*$ratio
            $operatingCash=$reference.OperatingCash*$ratio
            $nonCashWC=$reference.NWC*$ratio
            $workingInvestment=$operatingCash+$nonCashWC-$previousTotalWC
            $operatingIncome=$reference.EBIT*$ratio
        }
        $taxAmount=($operatingIncome-$interest)*$taxRate
        $commonIncome=($operatingIncome-$interest)*(1d-$taxRate)-$Coupons[$y-1]
        $assetInvestment=$capitalSpend+$workingInvestment+$otherInvestment-$depreciation
        $newDebt=$leverage*$assetInvestment
        $owner=$commonIncome+$depreciation-$capitalSpend-$workingInvestment-$otherInvestment+$newDebt
        $equity+=$commonIncome-$owner
        $debt+=$newDebt
        $productive+=$capitalSpend-$depreciation
        $parkingAssets+=$otherInvestment
        $previousTotalWC=$operatingCash+$nonCashWC
        $leaseLiability=$leaseLiability*.975d+.5d*$directCosts.Rent
        $leaseAsset=$leaseLiability+$open.LeaseNet
        $netAssets=$productive+$parkingAssets+$previousTotalWC+$leaseAsset-$leaseLiability
        $balance=$netAssets-$equity-$debt
        if([math]::Abs($balance) -gt .000000001d){throw "Balance error $ID $y $balance"}
        $discountMultiplier*=1d+$Rate
        $explicit+=$owner/$discountMultiplier
        $capitalVintages.Add($capitalSpend)
        $rows.Add([pscustomobject]@{Year=$y;Revenue=$salesTotal;Growth=$salesTotal/$pastRevenue-1d;EBIT=$operatingIncome;Tax=$taxAmount;Interest=$interest;
            Pref=$Coupons[$y-1];NI=$commonIncome;DA=$depreciation;Capex=$capitalSpend;WC=$workingInvestment;Other=$otherInvestment;
            DebtRaised=$newDebt;Owner=$owner;OperatingCash=$operatingCash;NWC=$nonCashWC;PPE=$productive;OtherCapital=$parkingAssets;
            LeaseAsset=$leaseAsset;LeaseDebt=$leaseLiability;Capital=$netAssets;Debt=$debt;Equity=$equity;Balance=$balance;Sales=$sales})
        $pastRevenue=$salesTotal
    }
    $last=$rows[9]
    $terminalOperatingAfterTax=$last.EBIT*(1d+$growth)*(1d-$Tax[9])
    $terminalIncome=($last.EBIT*(1d+$growth)-$debt*$FundingRates[9])*(1d-$Tax[9])
    $terminalInvestment=$growth*$terminalOperatingAfterTax/$requiredReturn
    if($Freeze){$terminalInvestment=($last.Capex-$last.DA+$last.Other)*(1d+$growth)+$previousTotalWC*$growth}
    $terminalCash=$terminalIncome-$terminalInvestment*(1d-$leverage)
    $terminalPV=$terminalCash/(($Rate-$growth)*$discountMultiplier)
    $operations=$explicit+$terminalPV
    [pscustomobject]@{Rows=$rows;Explicit=$explicit;TerminalPV=$terminalPV;Operations=$operations;Minority=0d;
        Raw=($operations+$open.Excess)/$Shares;Value=[math]::Max(0d,($operations+$open.Excess)/$Shares);
        TerminalNOPAT=$terminalOperatingAfterTax;TerminalNI=$terminalIncome;TerminalInvestment=$terminalInvestment;
        TerminalCash=$terminalCash;Return=$requiredReturn;Residual=$terminalInvestment-$growth*$terminalOperatingAfterTax/$requiredReturn}
}

function Audit-Cases($Coupons,[decimal]$Rate=$discountRate,[bool]$Freeze=$false,[bool]$NoBorrow=$false,
    [decimal]$NetAssetCharge=0d,[decimal]$AdditionalPreference=0d,[bool]$UseFrontier=$false) {
    $results=[ordered]@{}
    foreach($id in $baseCaseIds){ $results[$id]=Compute-Operating-Case $id $Cases[$id] $Coupons $Rate $Freeze $NoBorrow }
    $minority=$PrivateIncrementalNciF*[math]::Max(0d,($results.F.Operations-$results.A.Operations))
    $results.F.Minority=$minority
    $results.F.Raw-=$minority/$Shares
    if($UseFrontier){$results.H=Compute-Operating-Case H $frontierCase $Coupons $Rate $Freeze $NoBorrow}
    foreach($id in @($results.Keys)){
        $results[$id].Raw-=$NetAssetCharge/$Shares
        $results[$id].Value=[math]::Max(0d,$results[$id].Raw)
    }
    $distress=$Recovery.Cash+$Recovery.InvestmentSales+$Recovery.OperatingSales-
        ($Recovery.SeniorDebt+$Recovery.RescueFunding+$Recovery.NetContractClaims+$Recovery.TaxesAndCosts+$Recovery.Preferred+$AdditionalPreference+$NetAssetCharge)
    $delay=1d
    for($p=0;$p -lt $Recovery.Period;$p++){$delay*=1d+$Rate}
    $results.G=[pscustomobject]@{Value=[math]::Max(0d,$distress/($delay*$Shares));Raw=$distress/($delay*$Shares)}
    if($UseFrontier){$frontierResult=$results.H;$results.Remove('H');$results.H=$frontierResult}
    $results
}

function Case-Probability([string]$Id,[bool]$NewCase){
    if($Id -eq 'G'){return $Recovery.Probability}
    if($Id -eq 'H'){return $frontierProbability}
    if($Id -eq 'A' -and $NewCase){return ($Cases.A.P-$frontierProbability)}
    $Cases[$Id].P
}

function Weighted($Results,[bool]$UsePrinted=$false) {
    $result=0d
    $newCase=$Results.Contains('H')
    foreach($id in $Results.Keys){
        $v=$Results[$id].Value
        if($UsePrinted){$v=[decimal]::Round($v,2)}
        $result+=$v*(Case-Probability $id $newCase)
    }
    $result
}

if([decimal]::Round(100d/(1.1d*1.1d),6) -ne 82.644628d){throw 'Known discount calculation failed.'}
$probabilities=@(foreach($key in ($baseCaseIds+@('G','H'))){Case-Probability $key $true})
$probabilityError=(Sum-Values $probabilities)-1d
if([math]::Abs($probabilityError) -gt .000000001d){throw 'Probability total invalid.'}
foreach($p in $probabilities){if($p -ge .1d -and ($p/.05d)%1 -ne 0d){throw 'Probability grid invalid.'}}

$recomputed=Audit-Cases $originalCoupons $originalRate
$recomputedFreeze=Audit-Cases $originalCoupons $originalRate $true
$couponOnly=Audit-Cases $cashCoupons $originalRate $false $false 0d $stressCoupon
$rateAndCoupon=Audit-Cases $cashCoupons $discountRate $false $false 0d $stressCoupon
$escrowRateAndCoupon=Audit-Cases $cashCoupons $discountRate $false $false $escrow $stressCoupon
$frontierBeforeOutside=Audit-Cases $cashCoupons $discountRate $false $false $escrow $stressCoupon $true
$assetCharge=$escrow+$anthropicCharge
$revised=Audit-Cases $cashCoupons $discountRate $false $false $assetCharge $stressCoupon $true
$down=Audit-Cases $cashCoupons ($discountRate-.01d) $false $false $assetCharge $stressCoupon $true
$up=Audit-Cases $cashCoupons ($discountRate+.01d) $false $false $assetCharge $stressCoupon $true
$freeze=Audit-Cases $cashCoupons $discountRate $true $false $assetCharge $stressCoupon $true
$noBorrow=Audit-Cases $cashCoupons $discountRate $false $true $assetCharge $stressCoupon $true

foreach($id in $recomputed.Keys){
    if([decimal]::Round($recomputed[$id].Value,2) -ne $prior[$id]){throw ('Model in {0} independently gives {1:N6}, published {2:N2}, explicit PV {3:N6}, terminal PV {4:N6}, excess {5:N6}.' -f $id,$recomputed[$id].Value,$prior[$id],$recomputed[$id].Explicit,$recomputed[$id].TerminalPV,$open.Excess)}
    if([decimal]::Round($recomputedFreeze[$id].Value,2) -ne $priorFrozen[$id]){throw ('Published fade in {0} independently gives {1:N6}, published {2:N2}.' -f $id,$recomputedFreeze[$id].Value,$priorFrozen[$id])}
    if($id -eq 'G'){continue}
    if([math]::Abs($revised[$id].Residual) -gt .000000001d){throw "Terminal reinvestment identity fails in $id."}
    $p5=$revised[$id].Rows[4].Revenue
    $p10=$revised[$id].Rows[9].Revenue
    if([math]::Abs($p5/$expectedRevenue[$id][0]-1d) -gt .25d -or [math]::Abs($p10/$expectedRevenue[$id][1]-1d) -gt .25d){throw "Size outside tolerance in $id."}
}
if([math]::Abs($revised.H.Residual) -gt .000000001d -or [math]::Abs($revised.H.Rows[4].Revenue-708d) -gt .000000001d -or [math]::Abs($revised.H.Rows[9].Revenue-994d) -gt .000000001d){throw 'Frontier terminal or size does not match.'}

$printedRows=foreach($id in $revised.Keys){
    $p=Case-Probability $id $true
    if($id -eq 'G'){$n='Capital Restructuring'}
    elseif($id -eq 'H'){$n=$frontierCase.Name}
    else{$n=$Cases[$id].Name}
    [pscustomobject][ordered]@{name=$n;probability=$p;fair_value=[decimal]::Round($revised[$id].Value,2)}
}
$json=ConvertTo-Json -InputObject @($printedRows) -Compress
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne $printedRows.Count){throw 'Invalid JSON length.'}
$parsedWeighted=0d
for($i=0;$i -lt $printedRows.Count;$i++){
    $keys=@($parsed[$i].PSObject.Properties | ForEach-Object {$_.Name})
    if(($keys -join ',') -ne 'name,probability,fair_value'){throw 'Invalid JSON keys.'}
    if($parsed[$i].name -cne $printedRows[$i].name -or [decimal]$parsed[$i].probability -ne $printedRows[$i].probability -or [decimal]$parsed[$i].fair_value -ne $printedRows[$i].fair_value){throw 'JSON does not match outcome table.'}
    $parsedWeighted+=[decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
}
if($parsedWeighted -ne (Weighted $revised $true)){throw 'Printed weighted result differs from JSON.'}

if($Mode -eq 'ConsensusInputs'){
    for($i=0;$i -lt 2;$i++){
        $ni=0d;$sales=0d
        foreach($id in ($baseCaseIds+@('H'))){
            $prob=Case-Probability $id $true
            $ni+=$revised[$id].Rows[$i].NI*$prob
            $sales+=$revised[$id].Rows[$i].Revenue*$prob
        }
        $a=$revised.A.Rows[$i]
        'P{0} A: revenue {1:N9}, NI {2:N9}, EPS {3:N9}; weighted: revenue {4:N9}, NI {5:N9}, EPS {6:N9}' -f ($i+1),$a.Revenue,$a.NI,($a.NI/$Shares),$sales,$ni,($ni/$Shares)
    }
    return
}

if($Mode -eq 'Schedules'){
    '| ID | Period | Preferred cash dividends | Common NI | Owner cash flow | Equity | Debt | Invested capital |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach($id in $Cases.Keys){
        $v=$revised[$id].Rows[2]
        '| {0} | 3 | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} |' -f $id,$v.Pref,$v.NI,$v.Owner,$v.Equity,$v.Debt,$v.Capital
    }
    $oldB=$recomputed.B.Rows[9]
    $newB=$revised.B.Rows[9]
    'B period 10 before/after. Capex {0:N6}/{1:N6}, net borrowing {2:N6}/{3:N6}, FCFE {4:N6}/{5:N6}, PPE {6:N6}/{7:N6}, IC {8:N6}/{9:N6}, debt {10:N6}/{11:N6}, equity {12:N6}/{13:N6}.' -f $oldB.Capex,$newB.Capex,$oldB.DebtRaised,$newB.DebtRaised,$oldB.Owner,$newB.Owner,$oldB.PPE,$newB.PPE,$oldB.Capital,$newB.Capital,$oldB.Debt,$newB.Debt,$oldB.Equity,$newB.Equity
    '| H year | Revenue | EBIT | Interest | Tax | Pref | NI | D&A | Capex | WCI | Other reinv | Borrow | Owner CF |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($v in $revised.H.Rows){
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} |' -f $v.Year,$v.Revenue,$v.EBIT,$v.Interest,$v.Tax,$v.Pref,$v.NI,$v.DA,$v.Capex,$v.WC,$v.Other,$v.DebtRaised,$v.Owner
    }
    '| H year | Op cash | NWC | PPE net | Other op assets | Op ROU | Op lease liabilities | IC | Debt | Equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($v in $revised.H.Rows){
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} |' -f $v.Year,$v.OperatingCash,$v.NWC,$v.PPE,$v.OtherCapital,$v.LeaseAsset,$v.LeaseDebt,$v.Capital,$v.Debt,$v.Equity
    }
    '| H year | Search | YouTube ads | Network | Subs | Platforms | Devices | Cloud use | Cloud apps | TPU | Waymo | Other |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($v in $revised.H.Rows){
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} |' -f $v.Year,$v.Sales.Search,$v.Sales.YouTubeAds,$v.Sales.Network,$v.Sales.Subscriptions,$v.Sales.Platforms,$v.Sales.Devices,$v.Sales.CloudUse,$v.Sales.CloudApps,$v.Sales.TPU,$v.Sales.Waymo,$v.Sales.Other
    }
    return
}

'Treasury {0:P2}, ERP {1:P2}, discount {2:P2}, leverage {3:P9}, opening debt {4:N6}, opening IC {5:N6}, revised excess {6:N6}, final probability {7:N12}' -f $riskFree,$premium,$discountRate,$open.Leverage,$open.Debt,$open.Capital,($open.Excess-$assetCharge),(Sum-Values $probabilities)
'Original P3 coupon {0:N9}; actual P3 coupon {1:N9}; delta {2:N9}' -f $originalCoupons[2],$cashCoupons[2],($cashCoupons[2]-$originalCoupons[2])
'| ID | Modeled | Independent | Corrected | Corrected unfloored | -100bp | +100bp | No new borrowing | P5 ratios held |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($id in $revised.Keys){
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} |' -f $id,$prior[$id],$recomputed[$id].Value,$revised[$id].Value,$revised[$id].Raw,$down[$id].Value,$up[$id].Value,$noBorrow[$id].Value,$freeze[$id].Value
}
'| ID | Revenue P1 | Revenue P5 | Revenue P10 | Terminal NOPAT | Terminal NI | Terminal investment | Terminal flow | PV terminal | PV explicit |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($id in ($baseCaseIds+@('H'))){
    $v=$revised[$id]
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} |' -f $id,$v.Rows[0].Revenue,$v.Rows[4].Revenue,$v.Rows[9].Revenue,$v.TerminalNOPAT,$v.TerminalNI,$v.TerminalInvestment,$v.TerminalCash,$v.TerminalPV,$v.Explicit
}
'| ID | Original | Coupon | Treasury | Escrow | Split | Position bridge |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach($id in $revised.Keys){
    '| {0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} |' -f $id,$recomputed[$id].Raw,$couponOnly[$id].Raw,$rateAndCoupon[$id].Raw,$escrowRateAndCoupon[$id].Raw,$frontierBeforeOutside[$id].Raw,$revised[$id].Raw
}
'Sequential weighted effects (coupon, Treasury, escrow, split, position bridge) {0:N8}, {1:N8}, {2:N8}, {3:N8}, {4:N8}' -f ((Weighted $couponOnly)-(Weighted $recomputed)),((Weighted $rateAndCoupon)-(Weighted $couponOnly)),((Weighted $escrowRateAndCoupon)-(Weighted $rateAndCoupon)),((Weighted $frontierBeforeOutside)-(Weighted $escrowRateAndCoupon)),((Weighted $revised)-(Weighted $frontierBeforeOutside))
'Anthropic purchase: cash used {0:N3}, modeled value of restricted shares {1:N3}, net shift {2:N3}; post-September liquid cash movement after escrow and purchase {3:N6}' -f $anthropicPurchase,($anthropicPurchase-$anthropicCharge),(-$anthropicCharge),($open.CashMovement-$escrow-$anthropicPurchase)
'Weighted original from printed {0:N6}; final from printed {1:N6}; signed unrounded effect {2:N6}' -f (Weighted $recomputed $true),(Weighted $revised $true),((Weighted $revised)-(Weighted $recomputed))
$json
