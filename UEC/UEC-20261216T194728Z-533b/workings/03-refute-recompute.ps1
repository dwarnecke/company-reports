param([switch]$Export)
$ErrorActionPreference='Stop'

# December 16 valuation. Dollar, share and volume quantities are in millions.
[decimal]$rate = [decimal]0.0484 + [decimal]0.0462
[decimal]$g = 0.025
[decimal]$inflation = 1.02
[decimal]$usdCAD = 0.6939
[decimal]$shares = (495652696 + 3774307 + 1535168 + 2863154) / [decimal]1000000
[decimal]$nonop = [decimal]434.672 - 27 - 30 + [decimal]97.040 + [decimal]36.808 + [decimal]16.937 + [decimal]3774307 * [decimal]3.97 / 1000000
[decimal]$openingPPE = [decimal]707.555 + [decimal]74.222 + 13
[decimal]$openingWC = [decimal]82.392 + [decimal]8.527 - [decimal]16.663 - [decimal]0.805 + 1
[decimal]$openingARO = [decimal]2.277 + [decimal]41.444
[decimal]$constantNet = [decimal]30 + [decimal]1.904 + [decimal]2.960 - [decimal]1.705 - [decimal]58.851
[decimal]$openingInvestedCapital = $openingPPE - 13 + $openingWC - 1 - $openingARO + $constantNet
[decimal]$debtShare = 0 / $openingInvestedCapital
[decimal]$bookUnit = [decimal]63.770 / [decimal]1.256
[decimal]$availability = 0.80
[decimal]$federal = 0.21
[decimal]$localUS = 0.01
[decimal]$taxCanada = 0.27
$oldTaxLoss = @(3.171,2.798,10.332,9.183,18.348,21.283,21.283,21.283,21.283,21.283,21.283)
$priceState = @{55=55; 80=83; 110=110}
$trade = @{
  Base=@(.30,.25,.15,.35,.206); B=@(.55,.20,.20,.206,.10); D=@(.456,.25,.15,.35,.05)
}
$cyclePrice = @(0,.85,.64,.84)
$cycleVolume = @(1,.90,.77,.92)
$oldAssetsSold = @{A=125; B=190; D=150; F=125}
$advanceClosure = @(0,10,12,8,5)

# Input profiles transcribed from the starting forecast. No prior schedules are read by the builder.
$drivers = [ordered]@{
 A=@{Name='New Mine Incentive';Prob=0.35; Price=80; Years=10; Freeze=6
     WY=@(.28,.61,1.25,1.87,2.25,2.47,2.73,3.01,3.26,3.28)
     TX=@(.14,.33,.55,.68,.75,.88,1.02,1.09,1.20,1.22)
     USGrowth=@(70,63,30,46,30,26,22,18,14,10)
     Site=@(23,23,23,24,24,24,25,25,25,25)
     GNA=@(34,30,29,29,28,28,28,28,28,28)}
 B=@{Name='Low-Cost Supply';Prob=0.20; Price=55; Years=10; Freeze=6
     WY=@(.28,.52,.84,1.00,1.15,1.20,1.30,1.36,1.40,1.41)
     TX=@(.14,.25,.34,.39,.45,.50,.54,.57,.59,.59)
     USGrowth=@(39,14,0,5,9,8,8,6,5,3)
     Site=@(22,16,13,12,12,12,12,12,12,12)
     GNA=@(32,19,12,9,9,9,9,9,9,9)}
 C=@{Name='Restricted Supply';Prob=0.15; Price=110; Years=20; Freeze=16
     WY=@(.28,.68,1.45,2.22,2.90,3.33,3.75,4.08,4.34,4.50,4.70,4.88,5.05,5.20,5.28,5.38,5.47,5.58,5.66,5.69)
     TX=@(.14,.37,.65,.83,1.10,1.22,1.35,1.42,1.46,1.50,1.60,1.70,1.80,1.89,1.98,2.04,2.12,2.20,2.26,2.28)
     CA=@(0,0,0,0,0,0,0,0,1.20,4.00,4.65,5.20,5.50,5.65,5.65,5.50,5.40,5.25,5.20,5.20)
     USGrowth=@(79,91,55,78,66,61,50,48,44,38,38,36,34,31,29,25,22,18,14,12)
     CAGrowth=@(0,0,0,17,55,125,222,198,85,28,22,17,15,15,17,21,26,26,22,18)
     Site=@(23,25,25,26,28,30,32,33,33,34,35,36,37,38,38,39,40,40,41,41)
     GNA=@(35,37,39,41,43,45,47,49,50,52,53,54,55,56,56,57,57,57,57,57)}
 D=@{Name='Hub Access Lost';Prob=0.10; Price=80; Years=10; Freeze=6
     WY=@(.22,.08,0,0,0,0,0,0,0,0)
     TX=@(.14,.29,.38,.50,.60,.67,.75,.82,.89,.90)
     USGrowth=@(46,22,6,9,9,8,6,5,3,2)
     Site=@(24,18,12,9,8,8,8,8,8,8)
     GNA=@(32,22,15,10,8,7,7,7,7,7)}
 E=@{Name='Roughrider Sanctioned';Prob=0.10; Price=80; Years=20; Freeze=16
     WY=@(.28,.61,1.25,1.87,2.25,2.47,2.73,3.01,3.26,3.28,3.36,3.46,3.57,3.69,3.80,3.90,4.0,4.10,4.20,4.22)
     TX=@(.14,.33,.55,.68,.75,.88,1.02,1.09,1.20,1.22,1.27,1.33,1.40,1.48,1.56,1.65,1.74,1.83,1.93,1.94)
     CA=@(0,0,0,0,0,0,0,1.40,3.40,5.00,5.65,5.9,6.0,5.98,5.85,5.63,5.45,5.27,5.20,5.20)
     USGrowth=@(70,63,30,46,30,26,22,18,18,16,20,22,23,22,20,19,16,14,12,10)
     CAGrowth=@(0,0,0,12,44,160,250,170,65,22,16,14,13,14,18,22,25,28,24,18)
     Site=@(23,23,23,24,24,24,25,25,25,25,26,27,28,28,28,29,29,30,31,31)
     GNA=@(35,35,35,35,36,38,41,43,45,46,46,46,46,46,46,46,46,46,46,46)}
 F=@{Name='Conversion Funded';Prob=0.07; Price=80; Years=20; Freeze=16
     WY=@(.28,.61,1.25,1.87,2.25,2.47,2.73,3.01,3.26,3.28,3.34,3.40,3.45,3.51,3.57,3.63,3.68,3.73,3.78,3.80)
     TX=@(.14,.33,.55,.68,.75,.88,1.02,1.09,1.20,1.22,1.25,1.29,1.34,1.40,1.45,1.49,1.53,1.57,1.61,1.62)
     CV=@(0,0,0,0,0,0,0,1.5,3.25,5.0,5.8,6.5,7.1,7.5,7.8,8.0,8.1,8.18,8.22,8.26)
     USGrowth=@(70,63,30,46,30,26,22,18,18,16,18,19,20,20,18,17,15,12,11,9)
     CVGrowth=@(0,12,32,95,195,230,195,104,37,12,12,11,11,10,9,9,8,8,8,8)
     Site=@(23,23,23,24,24,24,25,25,25,25,26,26,26,27,27,27,27,28,28,28)
     GNA=@(35,36,37,38,38,39,40,41,42,43,43,43,43,43,43,43,43,43,43,43)}
 G=@{Name='Forced Restructuring';Prob=0.03}
}

function Pos([decimal]$x) { [math]::Max([decimal]0,$x) }
function Less([decimal]$left,[decimal]$right) { [math]::Min($left,$right) }
function Dated([object[]]$array,[int]$offset) {
  if ($null -eq $array -or $offset -ge $array.Length) { return [decimal]0 }
  return [decimal]$array[$offset]
}
function Compound([decimal]$factor,[int]$years) {
  [decimal]$result=1
  for ($step=1; $step -le $years; $step++) { $result *= $factor }
  return $result
}
if ([decimal]::Round(100/(Compound ([decimal]1.10) 2),6) -ne [decimal]82.644628) { throw 'Known discount case failed' }

function Build([string]$id,[decimal]$discount,[bool]$freeze,[bool]$canadianFix,[bool]$taxShield,[bool]$fadeFix,[switch]$Advance,[switch]$NoBorrow) {
  $plan=$drivers[$id]
  if ($id -eq 'G') {
    [decimal]$recoveries=65+45+35
    [decimal]$priority=95+45+10
    [decimal]$d=(Compound (1+$discount) 5)
    return @{Value=(Pos (($recoveries-$priority)/$d/$shares)); Gross=(($recoveries-$priority)/$d/$shares); Rows=@(); PV=($recoveries-$priority)/$d; PVT=0; Shield=0}
  }
  [decimal]$priorWC=$openingWC
  [decimal]$ppe=$openingPPE
  [decimal]$aro=$openingARO
  [decimal]$debt=0
  [decimal]$operatingEquity=$openingPPE+$openingWC-$openingARO+$constantNet
  [decimal]$owned=[decimal]11.407+[decimal]5.671
  [decimal]$tradeReserve=1.256
  [decimal]$availableUS=([decimal]260.078+35)*$availability
  $endingBuckets=@($oldTaxLoss | ForEach-Object { [decimal]$_*$availability })
  [decimal]$availableCA=[decimal]16.515*$usdCAD*[decimal]0.60
  [decimal]$capBank=0
  [decimal]$explorationBank=0
  [decimal]$presentFlows=0
  [decimal]$contractLiability=0
  [decimal]$funding=$debtShare
  if ($NoBorrow) { $funding=0 }
  $rows=[Collections.Generic.List[object]]::new()
  $freezeRatios=$null
  $purchases=$trade.Base
  if ($trade.ContainsKey($id)) { $purchases=$trade[$id] }

  for ($period=1; $period -le $plan.Years; $period++) {
    $j=$period-1
    $f=Compound $inflation $period
    $pvFactor=1/(Compound (1+$discount) $period)
    [decimal]$adjustedPrice=$priceState[[int]$plan.Price]
    [decimal]$deliveryFactor=1
    if ($period -eq 1) { $adjustedPrice=89 }
    if ($period -ge 2 -and $period -le 4) {
      $adjustedPrice *= [decimal]$cyclePrice[$j]
      $deliveryFactor=[decimal]$cycleVolume[$j]
    }
    if ($period -gt ($plan.Years-4)) {
      $phase=Less 1 ([decimal]($period-$plan.Years+4)/2)
      $adjustedPrice *= 1 - [decimal]0.06*$phase
    }
    $price=$adjustedPrice*$f
    $wy=(Dated $plan.WY $j)*$deliveryFactor
    $tx=(Dated $plan.TX $j)*$deliveryFactor
    $canada=Dated $plan.CA $j
    $conv=Dated $plan.CV $j
    $spot=Less $tradeReserve (Dated $purchases $j)
    $tradeReserve-=$spot
    $us=$wy+$tx
    $salesUS=$us*$price
    $salesCA=$canada*$price
    $salesTrade=$spot*$price
    $salesConv=$conv*35*$f
    $revenue=$salesUS+$salesCA+$salesTrade+$salesConv

    [decimal]$baseUnit=26
    if ($id -eq 'B' -and $period -ge 2) { $baseUnit=22 }
    $unit=$baseUnit+(Pos (4-$period))
    $usOp=($wy*$unit+$tx*($unit-2))*$f
    $usRoyalty=($wy*[decimal]0.065+$tx*[decimal]0.045)*$price
    $tradeBook=$spot*$bookUnit
    $site=(Dated $plan.Site $j)*$f
    $office=(Dated $plan.GNA $j)*$f
    $sbc=(Less 12 (10+[decimal]$period/2))*$f
    $explore=[math]::Max([decimal]4,[decimal](18-2*$period))*$f
    if ($id -eq 'B') { $explore=[math]::Max([decimal]2,[decimal](13-3*$period))*$f }
    if ($id -eq 'D') { $explore=[math]::Max([decimal]1,[decimal](9-2*$period))*$f }
    if ($id -in @('B','D')) { $sbc=[math]::Max([decimal]2,[decimal](10-$period))*$f }
    [decimal]$study=0
    if ($period -le 3) { $study=(11-2*$period)*$f }
    if ($id -eq 'F' -and $period -ge 4 -and $period -le 7) { $study=6*$f }
    if ($id -in @('B','D') -and $period -ge 2) { $study=0 }

    $caBuild=(Dated $plan.CAGrowth $j)
    $caCapex=($caBuild+[decimal]7.50*$canada)*$f
    $caDevelopment=Less $explore ($caBuild*[decimal]0.05*$f)
    $caRestoration=$canada*[decimal]0.65*$f
    [decimal]$canadaFixed=0
    [decimal]$convFixed=0
    if ($canada -gt 0) { $canadaFixed=(13+$canada*[decimal]1.15)*$f }
    if ($conv -gt 0) { $convFixed=(17+$conv)*$f }
    $canadaVariable=$canada*18*$f
    $capBank+=$caCapex
    $royaltyBase=Pos ($salesCA-$canadaVariable-$canadaFixed)
    if ($canadianFix) {
      $explorationBank+=$caDevelopment
      $royaltyBase=Pos ($royaltyBase-$caRestoration)
      $explorationUse=Less $royaltyBase $explorationBank
      $explorationBank-=$explorationUse
      $royaltyBase-=$explorationUse
    }
    $capitalUse=Less $royaltyBase $capBank
    $capBank-=$capitalUse
    $royaltyBase-=$capitalUse
    $lowTier=$canada*[decimal]29.60*$usdCAD/[decimal]2.20462262*$f
    $profitRoyalty=(Less $lowTier $royaltyBase)*[decimal]0.10+(Pos ($royaltyBase-$lowTier))*[decimal]0.15
    $canadaCost=$canadaVariable+$canadaFixed+$salesCA*[decimal]0.092266+$profitRoyalty
    $cost=$usOp+$usRoyalty+$tradeBook+$site+$office+$sbc+$explore+$study+$canadaCost+$convFixed+$conv*13*$f
    $daUS=(7+$us*[decimal]14.5)*$f
    if ($id -in @('B','D') -and $period -ge 3) { $daUS=(4+$us*12)*$f }
    $daCA=$canada*13*$f
    $da=$daUS+$daCA+$conv*[decimal]4.5*$f
    $acc=$aro*[decimal]0.043
    $ebit=$revenue-$cost-$da-$acc

    $grossConverter=(Dated $plan.CVGrowth $j)*$f
    $grant=0
    if ($period -le 9) { $grant=$grossConverter*[decimal]0.35 }
    [decimal]$cashAdvanced=0
    [decimal]$serviceCredits=0
    if ($Advance -and $id -eq 'F') {
      $cashAdvanced=$grant
      $grant=0
      $contractLiability+=$cashAdvanced
      $serviceCredits=Less $contractLiability ($salesConv*[decimal]0.25)
      $contractLiability-=$serviceCredits
    }
    $capex=((Dated $plan.USGrowth $j)*[decimal]0.90+$us*16+6)*$f+$caCapex+$grossConverter+$conv*[decimal]2.1*$f-$grant
    $newOwned=($us*($baseUnit+6)+$canada*23)*$f*47/365+4*$f
    if ($period -eq 1) { $newOwned=$owned+[decimal]0.14*31*$f }
    if ($period -eq 2) { $newOwned=($newOwned+$owned)/2 }
    $owned=$newOwned
    $workingAssets=$owned+$tradeReserve*$bookUnit+($revenue-$serviceCredits)*[decimal]0.065-($cost-$tradeBook)*[decimal]0.076+5*$f
    $wc=$workingAssets-$contractLiability

    $frozen=$freeze -and $null -ne $freezeRatios
    if ($frozen) {
      $ebit=$revenue*$freezeRatios.Margin
      $da=$revenue*$freezeRatios.DARatio
      $capex=$revenue*$freezeRatios.CapRatio
      $workingAssets=$revenue*$freezeRatios.WCRatio
      $wc=$workingAssets-$contractLiability
      $cost=$revenue-$ebit-$da-$acc
    }
    $caIncome=$salesCA-$canadaCost-$daCA-$caDevelopment
    $usIncome=$ebit-$caIncome
    $availableCA+=Pos (-$caIncome)
    $deductCA=Less $availableCA (Pos $caIncome)
    $availableCA-=$deductCA
    $caTax=$taxCanada*((Pos $caIncome)-$deductCA)
    $federalBasis=Pos $usIncome
    if ($usIncome -lt 0) { $availableUS-=$usIncome*[decimal]0.84 }
    for ($k=$j+1; $k -lt $endingBuckets.Count; $k++) {
      $used=Less $federalBasis $endingBuckets[$k]
      $endingBuckets[$k]-=$used
      $federalBasis-=$used
    }
    $deductUS=Less $availableUS ($federalBasis*[decimal]0.80)
    $availableUS-=$deductUS
    $cashTax=$caTax+$localUS*(Pos $usIncome)+$federal*($federalBasis-$deductUS)
    $newWC=$wc-$priorWC
    $closure=([decimal]2.277+$us*[decimal]0.78)*$f+$caRestoration
    if ($id -eq 'D') { $closure+=(Dated $advanceClosure $j)*$f }
    $normalTax=($federal+$localUS)*(Pos $usIncome)+$taxCanada*(Pos $caIncome)
    if (!$frozen -and $period -ge $plan.Years-1) {
      $target=(Pos ($ebit-$normalTax))*$g/$discount
      $capex=[math]::Max($da*[decimal]0.90,$da+$target-$newWC-$closure+$acc)
    }

    [decimal]$sale=0
    if ($period -eq 4 -and $oldAssetsSold.ContainsKey($id)) { $sale=$oldAssetsSold[$id] }
    $other=$closure-$acc-$sale
    $netInvestment=$capex-$da+$newWC+$other
    $netDebt=$netInvestment*$funding
    $net=$ebit-$cashTax-$debt*[decimal]0.0734
    $owner=$net-$netInvestment+$netDebt
    $debt+=$netDebt
    $provision=$capex*[decimal]0.018+($us*[decimal]0.45+$canada*[decimal]0.55+$conv*[decimal]0.15)*$f
    if ($id -eq 'D' -and $period -eq 2) { $provision+=18 }
    $provision=[math]::Max($provision,$closure-$aro-$acc)
    $ppe+=$capex-$da-$sale+$provision
    $aro+=$provision+$acc-$closure
    $operatingEquity+=$net-$owner
    $reconstructedEquity=$ppe+$wc-$aro+$constantNet-$debt
    if ([math]::Abs($operatingEquity-$reconstructedEquity) -gt [decimal]0.000000001) { throw "Balance sheet failed $id/$period" }
    $presentFlows+=$owner*$pvFactor
    $row=[pscustomobject]@{
      ID=$id; P=$period; Year=2026+$period; Price=$price; WY=$wy; TX=$tx; CA=$canada; Trade=$spot; CV=$conv
      USSales=$salesUS; CASales=$salesCA; TradeSales=$salesTrade; CVSales=$salesConv; Revenue=$revenue; Cost=$cost; SBC=$sbc
      DA=$da; Accretion=$acc; Royalty=$profitRoyalty; EBIT=$ebit; USEBIT=$usIncome; CAEBIT=$caIncome; Margin=$ebit/$revenue
      DARatio=$da/$revenue; CapRatio=$capex/$revenue; WCRatio=$workingAssets/$revenue; Tax=$cashTax; NI=$net; Capex=$capex
      Advance=$cashAdvanced; Credits=$serviceCredits; ContractLiability=$contractLiability
      ChangeWC=$newWC; Other=$other; FCFE=$owner; PV=$owner*$pvFactor; PPE=$ppe; WC=$wc; ARO=$aro; Equity=$reconstructedEquity
      USNOL=$availableUS; Debt=$debt; NetDebt=$netDebt
    }
    $rows.Add($row)
    if ($period -eq $plan.Freeze) { $freezeRatios=$row }
    $priorWC=$wc
  }

  $last=$rows[$rows.Count-1]
  if ($contractLiability -ne 0) { throw "Terminal conversion advance remains unpaid in $id" }
  $step=1+$g
  $terminalRevenue=$last.Revenue*$step
  $terminalEBIT=$last.EBIT*$step
  $terminalTax=($taxCanada*(Pos $last.CAEBIT)+($federal+$localUS)*(Pos $last.USEBIT))*$step
  $nopat=$terminalEBIT-$terminalTax
  $reinvestment=($g/$discount)*$nopat
  if ($freeze -and !$fadeFix) {
    $reinvestment=($last.CapRatio-$last.DARatio)*$terminalRevenue+$last.WC*$g+$last.Other*$step
  }
  $terminalOwner=$nopat-$debt*[decimal]0.0734-$reinvestment*(1-$funding)
  $terminalPV=$terminalOwner/($discount-$g)/(Compound (1+$discount) $plan.Years)
  [decimal]$shieldPV=0
  $shieldSchedule=[Collections.Generic.List[object]]::new()
  if ($taxShield -and $availableUS -gt 0 -and $last.USEBIT -gt 0) {
    $income=$last.USEBIT
    $fraction=1/(Compound (1+$discount) $plan.Years)
    for ($extra=1; $extra -le 700 -and $availableUS -gt 0; $extra++) {
      $income*=$step
      $fraction/=1+$discount
      $deduction=Less $availableUS ($income*[decimal]0.80)
      $availableUS-=$deduction
      $cashSavings=$deduction*$federal
      $shieldPV+=$cashSavings*$fraction
      $shieldSchedule.Add([pscustomobject]@{ID=$id; Year=2026+$plan.Years+$extra; TaxableIncome=$income; Deduction=$deduction; EndingLoss=$availableUS; TaxSavings=$cashSavings; PV=$cashSavings*$fraction})
    }
    if ($availableUS -gt [decimal]0.000001) { throw "NOL did not finish for $id" }
  }

  $gross=($nonop+$presentFlows+$terminalPV+$shieldPV)/$shares
  return @{ Value=(Pos $gross); Gross=$gross; Rows=$rows; PV=$presentFlows; PVT=$terminalPV; Shield=$shieldPV; 
    P5=$rows[4].Revenue/(Compound $inflation 5); P10=$rows[9].Revenue/(Compound $inflation 10); NOPAT=$nopat; Reinvest=$reinvestment; 
    TerminalFCFE=$terminalOwner; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalTax=$terminalTax; ShieldRows=$shieldSchedule }
}

$prior = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$cases = foreach ($id in $drivers.Keys) {
  $old=Build $id $rate $false $false $false $false
  $royalty=Build $id $rate $false $true $false $false
  $withShield=Build $id $rate $false $true $true $true
  $final=Build $id $rate $false $true $true $true -Advance
  $minus=Build $id ($rate-[decimal]0.01) $false $true $true $true -Advance
  $plus=Build $id ($rate+[decimal]0.01) $false $true $true $true -Advance
  $debtFree=Build $id $rate $false $true $true $true -Advance -NoBorrow
  $oldFade=Build $id $rate $true $false $false $false
  $fade=Build $id $rate $true $true $true $true -Advance
  $priorLine=$prior | Where-Object { $_.ID -eq $id }
  foreach($check in @(@($old.Value,$priorLine.Value),@($old.PV,$priorLine.PVYears),@($old.PVT,$priorLine.PVTerminal),@($oldFade.Value,$priorLine.Frozen))){
    if ([math]::Abs([decimal]$check[0]-[decimal]$check[1]) -gt [decimal]0.000000001) { throw "Cannot reproduce starting file $id, $($check -join ' versus ')" }
  }
  if ($id -ne 'G') {
    if ([math]::Abs($final.Reinvest-$g/$rate*$final.NOPAT) -gt [decimal]0.000000001) { throw "Terminal reinvestment failed $id" }
    $storedRows=Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    foreach($before in $old.Rows){
      $point=$storedRows[$before.P-1]
      foreach($column in @('Revenue','EBIT','Tax','Capex','ChangeWC','FCFE','PV','PPE','WC','ARO','Equity')){
        if ([math]::Abs([decimal]$before.$column-[decimal]$point.$column) -gt [decimal]0.000000001) { throw "Annual reconstruction $id $($before.P) $column" }
      }
    }
  }
  if ($Export -and $id -in @('C','E','F')) { $final.Rows | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") }
  if ($Export -and $id -in @('A','B','D')) { $final.ShieldRows | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-tax-shield-$id.csv") }
  $front=@($final.Rows | Select-Object -First 2)
  $p1=$front | Select-Object -First 1
  $p2=$front | Select-Object -Last 1
  [pscustomobject]@{ID=$id; Name=$drivers[$id].Name; Probability=[decimal]$drivers[$id].Prob; Prior=$old.Value; Gross=$final.Gross; Royalty=$royalty.Value; WithShield=$withShield.Value; Final=$final.Value; 
    Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$debtFree.Value; FrozenBefore=$oldFade.Value; Frozen=$fade.Value; 
    FrozenNetInvestmentBefore=$oldFade.Reinvest; FrozenNOPAT=$fade.NOPAT; FrozenNetInvestment=$fade.Reinvest; Shield=$final.Shield;
    PV=$final.PV; PVTerminal=$final.PVT; NOPAT=$final.NOPAT; Reinvest=$final.Reinvest; TerminalFCFE=$final.TerminalFCFE;
    TerminalRevenue=$final.TerminalRevenue; TerminalEBIT=$final.TerminalEBIT; TerminalTax=$final.TerminalTax;
    P5=$final.P5; P10=$final.P10; P1Revenue=$p1.Revenue; P1NI=$p1.NI; P2Revenue=$p2.Revenue; P2NI=$p2.NI }
}
[decimal]$sum=0; [decimal]$starting=0; [decimal]$afterRoyalty=0; [decimal]$afterShield=0; [decimal]$after=0; [decimal]$rounded=0
foreach ($line in $cases) {
  $sum+=$line.Probability
  $starting+=$line.Prior*$line.Probability
  $afterRoyalty+=$line.Royalty*$line.Probability
  $afterShield+=$line.WithShield*$line.Probability
  $after+=$line.Final*$line.Probability
  $rounded+=[decimal]::Round($line.Final,2)*$line.Probability
}
if ([math]::Abs($sum-1) -gt [decimal]0.000000001) { throw 'Bad probability sum' }
if ([decimal]::Round($after,2) -ne [decimal]::Round($rounded,2)) { throw 'Rounded weighted value fails' }
$cases | Format-Table ID,Prior,Royalty,Final,Minus,Plus,Frozen,Shield -AutoSize
"rate=$rate, invested capital=$openingInvestedCapital, shares=$shares, excess=$nonop, sum=$sum"
"before=$starting, after royalty=$afterRoyalty, after tax shield=$afterShield, final=$after, printed table weighted=$rounded"
if ($Export) { $cases | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') }


