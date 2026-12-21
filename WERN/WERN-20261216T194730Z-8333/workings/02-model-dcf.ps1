param(
    [ValidateSet('base','rank','detail')][string]$Mode = 'base',
    [string]$Assumption = '',
    [decimal]$InputValue,
    [switch]$BeforeEvidence
)
$ErrorActionPreference = 'Stop'

# Inputs. Annual figures in USD millions unless the name or comment says otherwise.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$discountRate = $treasury + $erp
$shares = [decimal]60.305156
$probability = [ordered]@{A=[decimal]0.55;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.07;E=[decimal]0.03}

# September 10-Q BS, approved treatment of the two booked special claims and October credit 8-K.
$sepCash = [decimal]39.200
$minimumCash = [decimal]30
$operatingFacility = [decimal]375
$facilityReceivableFraction = $operatingFacility/[decimal]517.080
$operatingFacilityRate = [decimal]0.049
$sepDebt = [decimal]847.353 - $operatingFacility
$sepEquity = [decimal]1359.770
$financialInvestmentBook = [decimal]124.600
$investmentTaxLiability = [decimal]14.833 # FY25 tax note; September split unavailable.
$specialClaims = [decimal]56.900 # FirstFleet earnout 30.0 plus ECM carrying amount 26.9.
$sepInvestedCapital = $sepDebt + $sepEquity + $specialClaims - ($sepCash-$minimumCash) - $financialInvestmentBook + $investmentTaxLiability
$leverage = $sepDebt / $sepInvestedCapital
$sepFleet = [decimal]1816.150 + [decimal]44.443 + [decimal]6.843
$sepAr = [decimal]517.080
$sepCurrentOtherAssets = [decimal]17.927 + [decimal]14.622 + [decimal]62.715 + [decimal]37.507
$sepAp = [decimal]129.053
$sepCurrentOtherLiab = [decimal]114.676 + [decimal]77.834 + [decimal]18.908 + [decimal]74.089 - $specialClaims
$sepWC = $minimumCash + $sepAr - $operatingFacility + $sepCurrentOtherAssets - $sepAp - $sepCurrentOtherLiab
$sepOtherNetOperating = $sepInvestedCapital - $sepFleet - $sepWC
$refinancingIncrement = [decimal]37
$refinancingCash = [decimal]33.3
$preValDividends = [decimal]8.397
$q4FinancePrincipal = [decimal]16.6
$beforeValuation = [decimal]77 / 92
$fy26Stub = [decimal]15 / 92
$fy27Fraction = [decimal]350 / 365
$fy26YtdNetCapex = [decimal]28.654

# Q4: D/ O/ logistics/ other gross revenue; expenses, capex and WC based on November/October disclosures.
$q4 = @{D=[decimal]541; O=[decimal]190; Log=[decimal]220; Other=[decimal]19; DEbit=[decimal]26; OEbit=[decimal]9; LogEbit=[decimal]1; OtherEbit=[decimal]-7; DA=[decimal]80; Ebit=[decimal]29; Interest=[decimal]12.1; WC=[decimal]-35}
$q4FundingCost=$operatingFacility*$operatingFacilityRate/4
$q4.OtherEbit-=$q4FundingCost
$q4.Ebit-=$q4FundingCost
$q4.Interest-=$q4FundingCost
$q4NetCapex = [decimal]197.5-$fy26YtdNetCapex
$openingNetIncome = ($q4.Ebit-$q4.Interest)*[decimal]0.75*$beforeValuation
$unfundedOpeningCash = $sepCash + $refinancingCash - $preValDividends + $openingNetIncome + ($q4.DA-$q4NetCapex-$q4.WC-$q4FinancePrincipal)*$beforeValuation
$openingDraw = [math]::Max([decimal]0,$minimumCash-$unfundedOpeningCash)
$openingCash = $unfundedOpeningCash+$openingDraw
$openingDebt = $sepDebt+$refinancingIncrement+$openingDraw-$q4FinancePrincipal*$beforeValuation
$openingFleet = $sepFleet+($q4NetCapex-$q4.DA)*$beforeValuation
$openingWC = $sepWC+$q4.WC*$beforeValuation

# Values and independently bounded one-at-a-time ranges.
$assumptions = [ordered]@{
 Maintain=@{Base=[decimal]0.305; Low=[decimal]0.295; High=[decimal]0.320}
 RetainedSeats=@{Base=[decimal]0; Low=[decimal]-225; High=[decimal]300}
 FuelRecovery=@{Base=[decimal]0.975; Low=[decimal]0.960; High=[decimal]0.986}
 DedicatedMiles=@{Base=[decimal]1760; Low=[decimal]1680; High=[decimal]1830}
 Corp=@{Base=[decimal]84; Low=[decimal]76; High=[decimal]96}
 DAUnit=@{Base=[decimal]1; Low=[decimal]0.965; High=[decimal]1.03}
 G=@{Base=[decimal]0.0275; Low=[decimal]0.020; High=[decimal]0.034}
 DedicatedRate=@{Base=[decimal]1; Low=[decimal]0.98; High=[decimal]1.018}
 Wage=@{Base=[decimal]1.012; Low=[decimal]0.985; High=[decimal]1.025}
 TruckPricing=@{Base=[decimal]0.990; Low=[decimal]0.96; High=[decimal]1.035}
 Replace=@{Base=[decimal]31.5; Low=[decimal]28; High=[decimal]36}
 Claims=@{Base=[decimal]0.170; Low=[decimal]0.14; High=[decimal]0.185}
 LogGross=@{Base=[decimal]0; Low=[decimal]-0.012; High=[decimal]0.012}
 Conversions=@{Base=[decimal]1; Low=[decimal]0.68; High=[decimal]1.20}
 AnchorLoss=@{Base=[decimal]1; Low=[decimal]0.70; High=[decimal]1.25}
 Platform=@{Base=[decimal]1; Low=[decimal]0.65; High=[decimal]1.30}
 DebtRate=@{Base=[decimal]0.056; Low=[decimal]0.051; High=[decimal]0.064}
 Tax=@{Base=[decimal]0.25; Low=[decimal]0.235; High=[decimal]0.265}
 DSO=@{Base=[decimal]47; Low=[decimal]44; High=[decimal]52}
 Excess=@{Base=[decimal]98.5; Low=[decimal]72; High=[decimal]121}
 Earnout=@{Base=[decimal]30; Low=[decimal]20; High=[decimal]35}
 ECM=@{Base=[decimal]26.9; Low=[decimal]15; High=[decimal]40}
 TractorGrowth=@{Base=[decimal]160; Low=[decimal]130; High=[decimal]205}
 FuelPrice=@{Base=[decimal]4.40; Low=[decimal]3.90; High=[decimal]5.00}
 OpeningDebt=@{Base=$openingDebt; Low=[decimal]475; High=[decimal]590}
 TerminalBReturn=@{Base=[decimal]0.11; Low=[decimal]0.10; High=[decimal]0.12}
}
# Annual period drivers in numerical order, before the period 1 stub.
# RateD is dollars per seated tractor-week. RateO is dollars per loaded mile.
# Log is thousands of equivalent loads across the three logistics channels.
# Productivity applies to wage/service cost (1.00 is period 1 unit cost before inflation).
$path = @{
 A=@{
  D=@(7290,7500,7680,7890,8070,8300,8110,7850,8220,8375)
  RateD=@(5100,5250,5370,5490,5600,5725,5660,5520,5910,6035)
  O=@(1810,1850,1850,1860,1880,1900,1800,1700,1840,1880)
  RateO=@(3.05,3.15,3.21,3.30,3.39,3.47,3.25,3.10,3.56,3.64)
  Log=@(750,770,795,815,844,870,838,805,879,900)
  Prod=@(1,.986,.979,.978,.978,.977,.986,.996,.979,.978)
  Spread=@(.151,.154,.158,.159,.159,.160,.148,.142,.158,.157)
 }
 B=@{
  D=@(7290,7850,8500,9200,9800,10450,10550,10350,11150,11450)
  RateD=@(5100,5270,5430,5590,5750,5900,5820,5690,6080,6160)
  O=@(1810,1900,1960,1990,2030,2100,1980,1880,2060,2100)
  RateO=@(3.05,3.17,3.24,3.35,3.43,3.53,3.30,3.15,3.62,3.70)
  Log=@(750,800,865,925,990,1065,1050,1010,1130,1160)
  Prod=@(1,.993,.986,.979,.972,.963,.971,.980,.956,.954)
  Spread=@(.151,.155,.159,.160,.161,.162,.149,.144,.161,.160)
 }
 C=@{
  D=@(7290,6800,6250,6100,6030,6060,5780,5520,5890,6020)
  RateD=@(5100,5150,5200,5260,5340,5440,5360,5290,5660,5770)
  O=@(1810,1730,1610,1590,1560,1560,1480,1390,1490,1530)
  RateO=@(3.05,3.12,3.16,3.24,3.32,3.41,3.19,3.04,3.49,3.60)
  Log=@(750,757,765,770,775,780,750,721,771,788)
  Prod=@(1,1.010,1.022,1.012,.990,.976,.961,.952,.954,.955)
  Spread=@(.151,.151,.149,.150,.152,.154,.141,.135,.153,.153)
 }
 D=@{
  D=@(7290,7460,7530,7530,7470,7410,7160,6850,7080,7180)
  RateD=@(5100,5230,5330,5380,5400,5480,5350,5210,5580,5710)
  O=@(1810,1800,1720,1600,1450,1320,1150,1000,1110,1130)
  RateO=@(3.05,3.13,3.10,3.05,3.00,3.03,2.81,2.67,3.04,3.12)
  Log=@(750,765,780,790,787,787,751,707,765,784)
  Prod=@(1,.987,.979,.974,.965,.955,.930,.919,.915,.912)
  Spread=@(.151,.154,.154,.152,.151,.150,.137,.130,.146,.147)
 }
}
$unitInflation = [decimal]0.022
$oneWayMilesWeek = [decimal]2330
$baseWageD = [decimal]2600
$baseWageO = [decimal]3080
$fuelMpg = [decimal]7.55
$companyFueledFraction = [decimal]0.95
$roadTax = [decimal]0.103
$rentPerTruckWeek = [decimal]470
$SbcPerYear = [decimal]12.0
$initialCredit = [decimal]3.0
$stateNolCash = [decimal]0.25
$baseDpo = [decimal]33
$downCycle = [decimal[]](1,1,1,1,1,1,.975,.956,.991,1)

function Read-Inputs {
 $inputSet=@{}
 foreach($name in $assumptions.Keys){ $inputSet[$name]=$assumptions[$name].Base }
 if($BeforeEvidence){
  $inputSet.Wage=[decimal]1
  $inputSet.Claims=[decimal]0.164
  $inputSet.TruckPricing=[decimal]1
 }
 return $inputSet
}

function Get-OperatingYear($id,$period,$values,[decimal]$inflation) {
 $i=$period-1
 $item=$path[$id]
 $ded=[decimal]$item.D[$i]
 $one=[decimal]$item.O[$i]
 $logLoads=[decimal]$item.Log[$i]
 $rateDedicated=[decimal]$item.RateD[$i]
 $rateOneWay=[decimal]$item.RateO[$i]
 if($id -eq 'B'){
  $ded=[decimal]$path.A.D[$i]+($ded-[decimal]$path.A.D[$i])*$values.Conversions
  $logLoads=[decimal]$path.A.Log[$i]+($logLoads-[decimal]$path.A.Log[$i])*$values.Conversions
 }
 if($id -eq 'C'){
  $ded=[decimal]$path.A.D[$i]+($ded-[decimal]$path.A.D[$i])*$values.AnchorLoss
 }
 if($id -eq 'D'){
  $one=[decimal]$path.A.O[$i]+($one-[decimal]$path.A.O[$i])*$values.Platform
  $rateOneWay=[decimal]$path.A.RateO[$i]+($rateOneWay-[decimal]$path.A.RateO[$i])*$values.Platform
 }
 $dedInflection=[math]::Min([decimal]1,[decimal]($period-1)/4)
 $ded+=$values.RetainedSeats*$dedInflection
 $rateDedicated*=1+($values.DedicatedRate-1)*$dedInflection
 $rateOneWay*=1+($values.TruckPricing-1)*$dedInflection
 $dedWeeks=$ded*52
 $oneWeeks=$one*52
 $dedMiles=$dedWeeks*$values.DedicatedMiles
 $oneMiles=$oneWeeks*$oneWayMilesWeek*$downCycle[$i]
 $loadedFraction=[decimal]0.847
 if($period -eq 8){ $loadedFraction=[decimal]0.820 }
 if($period -eq 7){ $loadedFraction=[decimal]0.832 }
 $fuelPerMile=$values.FuelPrice/$fuelMpg*$companyFueledFraction
 $fuelRecovery=$values.FuelRecovery
 if($period -eq 1){ $fuelRecovery=[decimal]0.96 }
 $dedFuel=$dedMiles*$fuelPerMile/1000000
 $oneFuel=$oneMiles*$fuelPerMile/1000000
 $dedRevenue=$dedWeeks*$rateDedicated/1000000+$dedFuel*$fuelRecovery
 $oneRevenue=$oneMiles*$loadedFraction*$rateOneWay/1000000+$oneFuel*$fuelRecovery+[decimal]34*$inflation
 $logPriceFactor=$inflation*$downCycle[$i]
 # Thousands of loads x mix of brokerage, rail and final-mile invoice receipts in dollars.
 $brokerLoads=$logLoads*[decimal]0.56
 $railLoads=$logLoads*[decimal]0.13
 $deliveryLoads=$logLoads*[decimal]0.31
 $brokerBill=[decimal]1480*$logPriceFactor
 $railBill=[decimal]1730*$logPriceFactor
 $deliveryBill=[decimal]510*$logPriceFactor
 $logRev=($brokerLoads*$brokerBill+$railLoads*$railBill+$deliveryLoads*$deliveryBill)/1000
 $otherRevenue=[decimal]75*$inflation
 $revenue=$dedRevenue+$oneRevenue+$logRev+$otherRevenue
 $unitProd=[decimal]$item.Prod[$i]
 $wageFactor=1+($values.Wage-1)*$dedInflection
 $overallProduction=$unitProd*$inflation
 $dedWages=$dedWeeks*$baseWageD*$overallProduction*$wageFactor/1000000
 $oneWages=$oneWeeks*$baseWageO*$overallProduction*$wageFactor/1000000
 $dedMaint=$dedMiles*$values.Maintain*$overallProduction/1000000
 $oneMaint=$oneMiles*$values.Maintain*$overallProduction/1000000
 $dedInsurance=$dedMiles*$values.Claims*$inflation/1000000
 $oneInsurance=$oneMiles*$values.Claims*[decimal]1.04*$inflation/1000000
 $roadTaxD=$dedMiles*$roadTax*$inflation/1000000
 $roadTaxO=$oneMiles*$roadTax*$inflation/1000000
 $rentD=$dedWeeks*$rentPerTruckWeek*$inflation/1000000
 $rentO=$oneWeeks*($rentPerTruckWeek+[decimal]22)*$inflation/1000000
 # Depreciation and D&A grow with the depreciable asset base and equipment cost, with intangible amortization rolling off.
 $dedDA=$dedWeeks*[decimal]595*(1+($inflation-1)*[decimal]0.65)/1000000
 $oneDA=$oneWeeks*[decimal]665*(1+($inflation-1)*[decimal]0.65)/1000000
 $dedDA*=$values.DAUnit
 $oneDA*=$values.DAUnit
 $intangibleDA=[math]::Max([decimal]0,[decimal]8-[decimal]0.7*$i)
 $logDA=[decimal]12*$inflation*([decimal]0.5+[decimal]0.5*$logLoads/750)
 $otherDA=[decimal]7*$inflation
 $da = $dedDA+$oneDA+$logDA+$otherDA+$intangibleDA
 $fleetOverhead=([decimal]35+[decimal]0.0015*($ded+$one-9100))*$inflation
 $dedEBIT=$dedRevenue-$dedWages-$dedMaint-$dedFuel-$dedInsurance-$roadTaxD-$rentD-$dedDA-$intangibleDA-$fleetOverhead*[decimal]0.75
 # C runs the leased footprint and low-yield capacity down ahead of the common downturn.
 $exitCost=[decimal]0
 if($id -eq 'C' -and $period -ge 6){
  $dedEBIT+=$rentD*[decimal]0.04
  $rentD*=[decimal]0.96
  if($period -eq 6){$exitCost=[decimal]12}
  if($period -eq 7){$exitCost=[decimal]7}
  $dedEBIT-=$exitCost
  $rentO*=[decimal]0.96
 }
 $oneEBIT=$oneRevenue-$oneWages-$oneMaint-$oneFuel-$oneInsurance-$roadTaxO-$rentO-$oneDA-$fleetOverhead*[decimal]0.25
 $spread=[decimal]$item.Spread[$i]+$values.LogGross
 $logBought=$logRev*(1-$spread)
 $logLabor=[decimal]70*$inflation*([decimal]0.42+[decimal]0.58*$logLoads/750)
 $logService=[decimal]41*$inflation*([decimal]0.55+[decimal]0.45*$logLoads/750)
 $logEBIT=$logRev-$logBought-$logLabor-$logService-$logDA
 $corpCashCost=$values.Corp*$inflation+[decimal]0.002*($ded+$one-9100)*$inflation
 if($id -eq 'C' -and $period -ge 6){$corpCashCost-=[decimal]7*$inflation}
 $sbc=$SbcPerYear*$inflation
 $ar=$revenue*($values.DSO+$(if($period -in 7,8){2}else{0}))/365
 $otherAssets=$revenue*[decimal]0.025
 $ap=($logBought+$rentD+$rentO+$dedMaint+$oneMaint)*$baseDpo/365
 $otherLiab=$revenue*[decimal]0.054
 $collateralFunding=$ar*$facilityReceivableFraction
 if($period -eq 1){ $collateralFunding=[math]::Min($operatingFacility,$collateralFunding) }
 $collateralCost=$collateralFunding*$operatingFacilityRate
 $corpCashCost+=$collateralCost
 $otherEBIT=$otherRevenue-$corpCashCost-$otherDA-$sbc
 $wc=$minimumCash+$ar-$collateralFunding+$otherAssets-$ap-$otherLiab
 return @{
  D=$ded;O=$one;DRevenue=$dedRevenue;ORevenue=$oneRevenue;LRevenue=$logRev;OtherRevenue=$otherRevenue
  Revenue=$revenue;DEbit=$dedEBIT;OEbit=$oneEBIT;LEbit=$logEBIT;OtherEbit=$otherEBIT;EBIT=$dedEBIT+$oneEBIT+$logEBIT+$otherEBIT
  CostLabor=$dedWages+$oneWages+$logLabor; CostFuel=$dedFuel+$oneFuel; CostMaint=$dedMaint+$oneMaint
  CostClaims=$dedInsurance+$oneInsurance;CostTags=$roadTaxD+$roadTaxO;CostBought=$logBought+$rentD+$rentO
  CostOther=$fleetOverhead+$logService+$corpCashCost+$exitCost;SBC=$sbc;DA=$da;WC=$wc;AR=$ar;AP=$ap;Funding=$collateralFunding;FundingFee=$collateralCost
  DRate=$rateDedicated; ORate=$rateOneWay; OMiles=$oneMiles/1000000; Loaded=$loadedFraction
  BrokerLoads=$brokerLoads;RailLoads=$railLoads;DeliveryLoads=$deliveryLoads;BrokerBill=$brokerBill;RailBill=$railBill;DeliveryBill=$deliveryBill
  Bought=$logBought;Production=$unitProd
 }
}

function Value-Path($Id,$values,[decimal]$Rate,[string]$Variation='') {
 if($Id -eq 'E'){
  # Cede receivables to the LSA, then model an aggregate priority waterfall; avoids deducting LSA twice.
  $assets=[decimal]30 + [decimal]535.007*[decimal]0.82 + $sepFleet*[decimal]0.47 + [decimal]65 + [decimal]36
  $priorClaims=$values.OpeningDebt + $operatingFacility + [decimal]129 + [decimal]253 + [decimal]100 + [decimal]70 + [decimal]65 + $values.ECM + $values.Earnout
  $residual=($assets-$priorClaims)/(1+$Rate)/$shares
  return @{Unfloored=$residual;PerShare=[math]::Max([decimal]0,$residual);Assets=$assets;Claims=$priorClaims}
 }
 $schedule=@()
 $debt=$values.OpeningDebt
 $fleet=$openingFleet
 $wc=$openingWC
 $other=$sepOtherNetOperating
 $balanceEquity=$fleet+$wc+$other-$debt
 $df=[decimal]1
 $pv=[decimal]0
 $inflation=[decimal]1
 $creditRemaining=$initialCredit
 $stateCreditRemaining=$stateNolCash
 $nol= [decimal]0
 $priorTrucks=[decimal]8830
 $oldRevenue=[decimal]3632.354
 $fade=$null
 for($period=1; $period -le 10; $period++){
  $ops=Get-OperatingYear $Id $period $values $inflation
  $newTrucks=$ops.D+$ops.O-$priorTrucks
  $replacementCost=$values.Replace*(1+($inflation-1)*[decimal]0.65)
  $netCapex=($ops.D+$ops.O)*$replacementCost/1000+[decimal]25*$inflation
  # The trough defers discretionary replacements. Underlying assets still wear and claims accrue.
  if($period -in 7,8){ $netCapex*=[decimal]0.93 }
  if($newTrucks -ge 0){ $netCapex+=$newTrucks*$values.TractorGrowth*$inflation/1000 }
  else { $netCapex+=$newTrucks*[decimal]85*$inflation/1000 }
  $otherReinvestment=[decimal]2*$inflation
  if($Id -eq 'B'){ $otherReinvestment+= [math]::Max([decimal]0,$newTrucks)*[decimal]0.010 }
  if($Id -eq 'D' -and $period -ge 4){ $otherReinvestment+=[decimal]3*$inflation }
  if($period -ge 9){
   # Additional software/contract deposits mature by the terminal date as the deployment pace normalizes.
   $otherReinvestment*=[decimal]0.5
  }
  if($period -eq 10 -and $Id -in 'C','D'){
   $netCapex-=[decimal]0.4*[math]::Max([decimal]0,$newTrucks)*$values.TractorGrowth*$inflation/1000
  }
  if($period -eq 1){
   $q4Totals=@{DRevenue=$q4.D; ORevenue=$q4.O; LRevenue=$q4.Log; OtherRevenue=$q4.Other; Revenue=$q4.D+$q4.O+$q4.Log+$q4.Other;
    DEbit=$q4.DEbit; OEbit=$q4.OEbit; LEbit=$q4.LogEbit; OtherEbit=$q4.OtherEbit; EBIT=$q4.Ebit; DA=$q4.DA}
   $costKeys=@('CostLabor','CostFuel','CostMaint','CostClaims','CostTags','CostBought','CostOther','SBC')
   $q4CostFactor=($q4Totals.Revenue-$q4Totals.EBIT-$q4Totals.DA)/($ops.Revenue-$ops.EBIT-$ops.DA)
   foreach($key in $costKeys){$ops[$key]=$ops[$key]*($fy27Fraction+$q4CostFactor*$fy26Stub)}
   foreach($key in $q4Totals.Keys){$ops[$key]=$ops[$key]*$fy27Fraction+$q4Totals[$key]*$fy26Stub}
   $netCapex=$netCapex*$fy27Fraction+$q4NetCapex*$fy26Stub
   # Net operating WC at forecast end. Shift by Q4 release in the 15-day remaining stub and scale the remainder of FY27.
   $ops.WC=($openingWC+$q4.WC*$fy26Stub)*(1-$fy27Fraction)+$ops.WC*$fy27Fraction
  }
  $costTotal=$ops.CostLabor+$ops.CostFuel+$ops.CostMaint+$ops.CostClaims+$ops.CostTags+$ops.CostBought+$ops.CostOther+$ops.SBC+$ops.DA
  if([math]::Abs($ops.Revenue-$ops.EBIT-$costTotal) -gt [decimal]0.000001){throw "Operating cost build does not tie for $Id period $period."}
  if($period -eq 6){
   $fade=@{Margin=$ops.EBIT/$ops.Revenue;Cap=$netCapex/$ops.Revenue;DA=$ops.DA/$ops.Revenue;WC=$ops.WC/$ops.Revenue}
  }
  if($Variation -eq 'fade' -and $period -gt 6){
   $ops.EBIT=$ops.Revenue*$fade.Margin
   $netCapex=$ops.Revenue*$fade.Cap
   $ops.DA=$ops.Revenue*$fade.DA
   $ops.WC=$ops.Revenue*$fade.WC
  }
  $interest=$debt*$values.DebtRate
  $preTax=$ops.EBIT-$interest
  $taxable=[math]::Max([decimal]0,$preTax)
  $usedNol=[math]::Min($nol,$taxable*[decimal]0.8)
  $nol=$nol-$usedNol+[math]::Max([decimal]0,-$preTax)
  $grossTax=$taxable*$values.Tax-$usedNol*[decimal]0.21
  # Use estimated tax credits only against current positive modeled tax.
  $credit=[math]::Min($creditRemaining,[math]::Min([decimal]0.6,[math]::Max([decimal]0,$grossTax)))
  $creditRemaining-=$credit
  $stateUse=[math]::Min($stateCreditRemaining,[math]::Min([decimal]0.05,[math]::Max([decimal]0,$grossTax-$credit)))
  $stateCreditRemaining-=$stateUse
  $tax=$grossTax-$credit-$stateUse
  $ni=$preTax-$tax
  $deltaWC=$ops.WC-$wc
  $netInvestment=$netCapex-$ops.DA+$deltaWC+$otherReinvestment
  $netBorrow=$leverage*$netInvestment
  if($Variation -eq 'noBorrow'){ $netBorrow=0 }
  # Underwrite post-refinancing survival in the stressed paths before their known modeled trough.
  # Use 3.5x EBITDA plus SBC as a proxy for the existing revolver test and assume no addbacks for future synergies.
  if($Id -in 'C','D' -and $period -in 7,8){
   $troughInflation=$inflation
   if($period -eq 7){$troughInflation*=1+$unitInflation}
   $trough=Get-OperatingYear $Id 8 $values $troughInflation
   if($Variation -eq 'fade'){ $trough.EBIT=$trough.Revenue*$fade.Margin; $trough.DA=$trough.Revenue*$fade.DA }
   $debtLimit=($trough.EBIT+$trough.DA+$trough.SBC+$trough.FundingFee)*[decimal]3.5+$minimumCash-$trough.Funding
   $netBorrow=[math]::Min($netBorrow,[math]::Max([decimal]0,$debtLimit)-$debt)
  }
  $ownerBeforeClaims=$ni-$netInvestment+$netBorrow
  $payout=if($period -eq 1){$values.Earnout+$values.ECM}else{[decimal]0}
  $owner=$ownerBeforeClaims-$payout
  $df/=1+$Rate
  $pv+=$owner*$df
  $fleet+=$netCapex-$ops.DA
  $other+=$otherReinvestment
  $wc=$ops.WC
  $debt+=$netBorrow
  $balanceEquity+=$ni-$ownerBeforeClaims
  $ic=$fleet+$wc+$other
  $check=$ic-$debt-$balanceEquity
  if([math]::Abs($check) -gt [decimal]0.000001){throw "Operating balance sheet does not balance for $Id period $period."}
  $schedule+=[pscustomobject]@{
   ID=$Id;P=$period;DTrucks=$ops.D;OTrucks=$ops.O;DRate=$ops.DRate;ORate=$ops.ORate;OMiles=$ops.OMiles;Loaded=$ops.Loaded
   BrokerLoads=$ops.BrokerLoads;RailLoads=$ops.RailLoads;DeliveryLoads=$ops.DeliveryLoads;BrokerBill=$ops.BrokerBill;RailBill=$ops.RailBill;DeliveryBill=$ops.DeliveryBill
   DRev=$ops.DRevenue;ORev=$ops.ORevenue;LRev=$ops.LRevenue;OtherRev=$ops.OtherRevenue;Sales=$ops.Revenue;Growth=($ops.Revenue/$oldRevenue-1)
   Labor=$ops.CostLabor;Fuel=$ops.CostFuel;Maintenance=$ops.CostMaint;Claims=$ops.CostClaims;TaxTags=$ops.CostTags;RentPurchased=$ops.CostBought;OtherCost=$ops.CostOther;SBC=$ops.SBC
   DEbit=$ops.DEbit;OEbit=$ops.OEbit;LEbit=$ops.LEbit;OtherEbit=$ops.OtherEbit;EBIT=$ops.EBIT;Margin=($ops.EBIT/$ops.Revenue);Int=$interest;Tax=$tax;NI=$ni;DA=$ops.DA;Capex=$netCapex
   DeltaWC=$deltaWC;OtherInv=$otherReinvestment;NetInv=$netInvestment;Borrow=$netBorrow;Payout=$payout;FCFE=$owner;PV=$owner*$df
   Fleet=$fleet;WC=$wc;ReceivableFunding=$ops.Funding;FundingFee=$ops.FundingFee;OtherNetOperating=$other;IC=$ic;Debt=$debt;BookEquity=$balanceEquity;Check=$check
  }
  $priorTrucks=$ops.D+$ops.O
  $oldRevenue=$ops.Revenue
  $inflation*=1+$unitInflation
 }
 $g=$values.G
 $return=$Rate
 if($Id -eq 'B'){ $return=$values.TerminalBReturn }
 $terminalSales=$oldRevenue*(1+$g)
 $terminalEbit=$terminalSales*$schedule[-1].Margin
 $terminalInterest=$debt*$values.DebtRate
 $terminalTax=($terminalEbit-$terminalInterest)*$values.Tax
 $terminalNI=$terminalEbit-$terminalInterest-$terminalTax
 $nopat=$terminalEbit*(1-$values.Tax)
 $reinvestment=$g/$return*$nopat
 $terminalBorrow=$reinvestment*$leverage
 if($Variation -eq 'noBorrow'){ $terminalBorrow=0 }
 $terminalFCFE=$terminalNI-$reinvestment+$terminalBorrow
 $terminalValue=$terminalFCFE/($Rate-$g)
 $terminalPV=$terminalValue*$df
 # Finite NOL benefit after P10, kept outside the perpetually growing terminal cash flow.
 $tailDiscount=$df
 $tailTaxable=[math]::Max([decimal]0,$terminalEbit-$terminalInterest)
 $shield=[decimal]0
 for($tailYear=11;$tailYear -le 30 -and $nol -gt 0 -and $tailTaxable -gt 0;$tailYear++){
  $tailDiscount/=1+$Rate
  $tailUse=[math]::Min($nol,$tailTaxable*[decimal]0.8)
  $shield+=$tailUse*[decimal]0.21*$tailDiscount
  $nol-=$tailUse
  $tailTaxable*=1+$g
 }
 $excessValue=$values.Excess+$openingCash-$minimumCash
 $postPeakPV=$terminalPV+$shield
 foreach($year in $schedule){if($year.P -gt 6){$postPeakPV+=$year.PV}}
 $peakDF=[decimal]1
 for($t=0;$t -lt 6;$t++){ $peakDF/=1+$Rate }
 $continuingEquityAtP6=$postPeakPV/$peakDF
 $unfloored=($pv+$terminalPV+$shield+$excessValue)/$shares
 return @{
  Schedule=$schedule;ContinuingAtP6=$continuingEquityAtP6;Unfloored=$unfloored;PerShare=[math]::Max([decimal]0,$unfloored);PV=$pv;TerminalPV=$terminalPV;Shield=$shield;R=$return;Recycle=$g/$return
  TerminalSales=$terminalSales;TerminalEBIT=$terminalEbit;TerminalInterest=$terminalInterest;TerminalTax=$terminalTax;TerminalNI=$terminalNI;NOPAT=$nopat
  TerminalInv=$reinvestment;TerminalBorrow=$terminalBorrow;TerminalFCFE=$terminalFCFE;TerminalValue=$terminalValue;Excess=$excessValue
 }
}

function Get-Weighted($values) {
 $total=[decimal]0
 $probabilityTotal=[decimal]0
 foreach($id in $probability.Keys){
  $total+=(Value-Path $id $values $discountRate).PerShare*$probability[$id]
  $probabilityTotal+=$probability[$id]
 }
 if($probabilityTotal -ne [decimal]1){throw 'Probabilities do not sum to one.'}
 return $total
}

$knownDf=[decimal]1
for($year=0;$year -lt 2;$year++){ $knownDf/=([decimal]1+[decimal]0.10) }
if([decimal]::Round($knownDf*[decimal]121,12) -ne [decimal]100){throw 'Known PV check failed.'}
$valueInputs=Read-Inputs
if($Assumption){
 if(-not $valueInputs.ContainsKey($Assumption)){throw 'Unknown assumption.'}
 $valueInputs[$Assumption]=$InputValue
}
if($Mode -eq 'rank'){
 $rank=@()
 foreach($name in $assumptions.Keys){
  $low=(Read-Inputs); $low[$name]=$assumptions[$name].Low
  $high=(Read-Inputs); $high[$name]=$assumptions[$name].High
  $lowValue=Get-Weighted $low
  $highValue=Get-Weighted $high
  $rank+=[pscustomobject]@{Assumption=$name;InputLow=$low[$name];InputHigh=$high[$name];ValueLow=$lowValue;ValueHigh=$highValue;Swing=[math]::Abs($highValue-$lowValue)}
 }
 $rank | Sort-Object Swing -Descending | ForEach-Object { '{0}|{1}|{2}|{3:F4}|{4:F4}|{5:F4}' -f $_.Assumption,$_.InputLow,$_.InputHigh,$_.ValueLow,$_.ValueHigh,$_.Swing }
 return
}
'CHECK | 121 at 10% in two years = 100'
'CONSTANTS | r={0} | g={1} | shares={2:F6} | latest IC={3:F3} | L={4:P5} | sep WC={5:F3} | opening debt={6:F3} | cash={7:F3} | estimated incremental draw={8:F3} | opening fleet={9:F3} | opening WC={10:F3} | other operating net={11:F3}' -f $discountRate,$valueInputs.G,$shares,$sepInvestedCapital,$leverage,$sepWC,$openingDebt,$openingCash,$openingDraw,$openingFleet,$openingWC,$sepOtherNetOperating
foreach($id in $probability.Keys){
 $base=Value-Path $id $valueInputs $discountRate
 $lo=Value-Path $id $valueInputs ($discountRate-[decimal]0.01)
 $hi=Value-Path $id $valueInputs ($discountRate+[decimal]0.01)
 $nb=Value-Path $id $valueInputs $discountRate 'noBorrow'
 $fade=Value-Path $id $valueInputs $discountRate 'fade'
 'SUMMARY|{0}|{1:F2}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}' -f $id,$probability[$id],$base.PerShare,$base.Unfloored,$lo.PerShare,$hi.PerShare,$nb.PerShare,$fade.PerShare
 if($id -eq 'E'){
  'DEFAULT|assets={0:F3}|priority={1:F3}' -f $base.Assets,$base.Claims
  continue
 }
 'TERMINAL|{0}|{1:F3}|{2:F3}|{3:F3}|{4:F3}|{5:F3}|{6:F3}|{7:F3}|{8:F3}|{9:F3}|{10:F3}|{11:F3}|{12:F3}|{13:P2}|{14:P2}|{15:F3}' -f $id,$base.TerminalSales,$base.TerminalEBIT,$base.TerminalInterest,$base.TerminalTax,$base.TerminalNI,$base.NOPAT,$base.TerminalInv,$base.TerminalBorrow,$base.TerminalFCFE,$base.TerminalValue,$base.TerminalPV,$base.PV,$base.R,$base.Recycle,$base.Excess
 'SHIELD|{0}|{1:F3}|P6-continuing-FCFE-PV={2:F3}' -f $id,$base.Shield,$base.ContinuingAtP6
 if($Mode -eq 'detail'){
  $base.Schedule | ConvertTo-Csv -NoTypeInformation
 } else {
  foreach($row in $base.Schedule){
   'YEAR|{0}|{1}|{2:F1}|{3:P2}|{4:F1}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F1}|{14:F1}|{15:F1}|{16:F1}|{17:F1}|{18:F1}|{19:F1}|{20:F1}|{21:F1}|{22:F1}|{23:F1}' -f $id,$row.P,$row.Sales,$row.Margin,$row.EBIT,$row.Int,$row.Tax,$row.NI,$row.DA,$row.Capex,$row.DeltaWC,$row.OtherInv,$row.Borrow,$row.Payout,$row.FCFE,$row.PV,$row.Fleet,$row.WC,$row.OtherNetOperating,$row.IC,$row.Debt,$row.BookEquity,$row.DTrucks,$row.OTrucks
   'SEG|{0}|{1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F1}' -f $id,$row.P,$row.DRev,$row.ORev,$row.LRev,$row.OtherRev,$row.DEbit,$row.OEbit,$row.LEbit,$row.OtherEbit
  }
 }
}
'WEIGHTED|{0:F6}' -f (Get-Weighted $valueInputs)

