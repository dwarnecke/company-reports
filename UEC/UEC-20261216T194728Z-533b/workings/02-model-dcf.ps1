param([switch]$WriteSchedules, [switch]$BeforeEvidence, [switch]$SkipRanges)
$ErrorActionPreference = 'Stop'

# Nominal USD millions and millions of shares/pounds/kgU. Inputs in real December 2026 dollars where marked.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$rate = $treasury + $erp
$growth = [decimal]0.025
$inflation = [decimal]0.02
$shares = [decimal]503.825325
$baseCash = [decimal]434.672
$cashBridge = [decimal]27
$minimumCash = [decimal]30
$restricted = [decimal]1.904
$investments = [decimal]97.04 + [decimal]16.937 + [decimal]36.808
$optionProceeds = [decimal]3774307 * [decimal]3.97 / 1000000
$bridgePPE = [decimal]13
$bridgeWC = [decimal]1
$filedPPE = [decimal]707.555 + [decimal]74.222
$filedWorking = [decimal]82.392 + [decimal]8.527 - [decimal]16.663 - [decimal]0.805
$netOtherAssets = [decimal]2.960 - [decimal]1.705
$openingARO = [decimal]43.721
$deferredTax = [decimal]58.851
$openingDebt = [decimal]0
$latestIC = $filedPPE + $filedWorking + $minimumCash + $restricted + $netOtherAssets - $openingARO - $deferredTax
$openingPPE = $filedPPE + $bridgePPE
$openingWorking = $filedWorking + $bridgeWC
$openingIC = $latestIC + $bridgePPE + $bridgeWC
$leverage = $openingDebt / $latestIC
$fy25IC = [decimal]1107.653 - ([decimal]148.930 - $minimumCash) - [decimal]55.825 - [decimal]28.470 - [decimal]123.753
$fy26IC = [decimal]1511.193 - ([decimal]495.460 - $minimumCash) - [decimal]94.392 - [decimal]50.220 - [decimal]136.108
$fy26ROIC = [decimal]-133.147 / (($fy25IC + $fy26IC)/2)
$openingUranium = [decimal]1.256
$inventoryDollarPerPound = [decimal]63.770 / $openingUranium
$usFederalTax = [decimal]0.21
$usStateTax = [decimal]0.01
$canadaTax = [decimal]0.27
$cadToUSD = [decimal]0.6939
$openingCanadianLoss = [decimal]16.515 * $cadToUSD
$canadaLossRecognition = [decimal]0.60
$usUnexpired = [decimal]260.078
$expiring = @(3.171,2.798,10.332,9.183,18.348,21.283,21.283,21.283,21.283,21.283,21.283)
$openingQuarterNOL = [decimal]35
$purchaseDeliveries = @(0.30,0.25,0.15,0.35,0.206)
$cycleVolume = @(1,0.90,0.77,0.92,1)
$cyclePrice = @(1,0.85,0.64,0.84,1)
$discountCheck = [decimal]1
1..2 | ForEach-Object { $discountCheck *= [decimal]1.10 }
if ([decimal]::Round([decimal]100 / $discountCheck,6) -ne [decimal]82.644628) { throw 'Decimal check failed' }

# Annual real output before the early cycle, US and Canadian growth capital before grants.
# Property, G&A, and project profiles are annual real costs.
$plans = [ordered]@{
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
$baseline = @{Price80=80; Price55=55; Price110=110; USScale=1; USCash=26; USFields=13; USGrowth=1
             CAStart=1; CACash=18; CABuild=1; CVFee=35; CVBuild=1; Grant=.35; Cycle=.64
             Norm=.94; Office=1; WCDays=47; NOL=.80; Excess=1; G=.025; Closure=1; Sale=1}
# Independent evidence ranges and directional tests are recorded before searching in 02-model-evidence.md.
$ranges = [ordered]@{
 Price80=@(68,92); Price55=@(50,62); Price110=@(95,120)
 USScale=@(.72,1.20); USCash=@(22,34); USFields=@(9,19); USGrowth=@(.75,1.30)
 CAStart=@(.66,1.18); CACash=@(13,27); CABuild=@(.80,1.35)
 CVFee=@(24,54); CVBuild=@(.76,1.48); Grant=@(.15,.50)
 Cycle=@(.50,.73); Norm=@(.90,.98); Office=@(.82,1.25); WCDays=@(30,82); NOL=@(.35,1)
 Excess=@(.85,1.07); G=@(.020,.0325); Closure=@(.75,1.50); Sale=@(.60,1.24)
}
$finalChanges = @{Price80=83; USFields=14; USGrowth=0.90}
if ($BeforeEvidence) { $finalChanges.Clear() }

function Get-Max([decimal]$a,[decimal]$b) { [math]::Max($a,$b) }
function Get-Min([decimal]$a,[decimal]$b) { [math]::Min($a,$b) }
function Get-At($values,[int]$i) {
  if ($null -eq $values -or $i -ge $values.Count) { return [decimal]0 }
  return [decimal]$values[$i]
}
function Get-Inputs($changes) {
  $result = $baseline.Clone()
  foreach ($key in $changes.Keys) { $result[$key] = $changes[$key] }
  return $result
}
function Get-Valuation([string]$id,$assumptions,[decimal]$r,[bool]$freeze,[switch]$NoBorrowing) {
  $plan = $plans[$id]
  $g = [decimal]$assumptions.G
  $fundedShare = $leverage
  if ($NoBorrowing) { $fundedShare = [decimal]0 }
  $excess = ($baseCash - $cashBridge - $minimumCash + $investments) * [decimal]$assumptions.Excess + $optionProceeds
  if ($id -eq 'G') {
    $recoveryPeriod = 5
    $proceeds = [decimal]65 + 45 + 35
    $claims = [decimal]95 + 45 + 10
    $df = [decimal]1
    for($j=1;$j -le $recoveryPeriod;$j++) { $df *= 1 + $r }
    $gross = ($proceeds - $claims) / $df
    return [pscustomobject]@{ID=$id;Prob=[decimal]$plan.Prob; Gross=$gross/$shares; Value=(Get-Max 0 ($gross/$shares)); EV=$gross; PV=$gross; TPV=0}
  }
  $normalPrice = [decimal]$assumptions['Price' + $plan.Price]
  $n = [int]$plan.Years
  $rows = [System.Collections.Generic.List[object]]::new()
  $f = [decimal]1
  $df = [decimal]1
  $ppe = $openingPPE
  $wc = $openingWorking
  $aro = $openingARO
  $ic = $openingIC
  $debt = $openingDebt
  $equity = $ic - $debt
  $purchaseInventory = $openingUranium
  $ownedInventory = [decimal]11.407 + [decimal]5.671
  $nol = ($usUnexpired + $openingQuarterNOL) * [decimal]$assumptions.NOL
  $finiteNol = @($expiring | ForEach-Object { [decimal]$_ * [decimal]$assumptions.NOL })
  $canadaNol = $openingCanadianLoss * $canadaLossRecognition
  $royaltyPool = [decimal]0
  $pv = [decimal]0
  $priorRev = [decimal]37.25
  $prefade = $null
  for ($i=0;$i -lt $n;$i++) {
    $year=$i+1
    $f *= 1 + $inflation
    $df *= 1 + $r
    $pY = $normalPrice
    $vFactor=[decimal]1
    if ($year -eq 1) { $pY = [decimal]89 }
    if ($year -ge 2 -and $year -le 4) {
      $pY *= Get-At $cyclePrice $i
      $vFactor=Get-At $cycleVolume $i
      if ($year -eq 3) { $pY = $normalPrice * [decimal]$assumptions.Cycle }
    }
    if ($year -gt ($n-4)) {
      $weight = Get-Min 1 ([decimal]($year-($n-4))/2)
      $pY *= 1 - $weight * (1-[decimal]$assumptions.Norm)
    }
    $price = $pY * $f
    $scale = [decimal]$assumptions.USScale
    if ($year -eq 1) { $scale = [decimal]1 }
    $wy=(Get-At $plan.WY $i)*$vFactor*$scale
    $tx=(Get-At $plan.TX $i)*$vFactor*$scale
    $us=$wy+$tx
    $ca=(Get-At $plan.CA $i)*[decimal]$assumptions.CAStart
    $cv=Get-At $plan.CV $i
    $tradeLots=$purchaseDeliveries
    if ($id -eq 'B') { $tradeLots=@(0.55,0.20,0.20,0.206,0.10) }
    if ($id -eq 'D') { $tradeLots=@(0.456,0.25,0.15,0.35,0.05) }
    $bought = Get-Min $purchaseInventory (Get-At $tradeLots $i)
    $purchaseInventory -= $bought
    $wyRev=$wy*$price
    $txRev=$tx*$price
    $caRev=$ca*$price
    $tradeRev=$bought*$price
    $cvRev=$cv*[decimal]$assumptions.CVFee*$f
    $revenue=$wyRev+$txRev+$caRev+$tradeRev+$cvRev

    $scaleCost = [decimal]$assumptions.USCash
    if ($id -eq 'B' -and $year -ge 2) { $scaleCost -= [decimal]4 }
    $earlyPremium = Get-Max 0 (4 - $year)
    $wyCash=$wy*($scaleCost+$earlyPremium)*$f
    $txCash=$tx*($scaleCost-2+$earlyPremium)*$f
    $royaltiesUS = ($wyRev*[decimal]0.065+$txRev*[decimal]0.045)
    $caVariable = $ca*[decimal]$assumptions.CACash*$f
    $caGrossRoyalty = $caRev*[decimal]0.092266
    $caDirect = $caVariable + $caGrossRoyalty
    $caSite = [decimal]0
    if ($ca -gt 0) { $caSite = (13 + $ca * [decimal]1.15)*$f }
    $conversionDirect = $cv * [decimal]13 * $f
    $conversionSite=[decimal]0
    if ($cv -gt 0) { $conversionSite=(17+$cv*[decimal]1.0)*$f }
    $tradeCost = $bought * $inventoryDollarPerPound
    $site = (Get-At $plan.Site $i)*$f
    $office = (Get-At $plan.GNA $i)*[decimal]$assumptions.Office*$f
    $sbc=(Get-Min 12 (10+[decimal]$year/2))*$f
    if ($id -eq 'B' -or $id -eq 'D') { $sbc = (Get-Max 2 (10-[decimal]$year))*$f }
    $exploration=(Get-Max 4 (18-2*$year))*$f
    if ($id -eq 'D') { $exploration=(Get-Max 1 (9-2*$year))*$f }
    if ($id -eq 'B') { $exploration=(Get-Max 2 (13-3*$year))*$f }
    $conversionStudy=[decimal]0
    if($year -le 3) { $conversionStudy=(11-2*$year)*$f }
    if($id -eq 'F' -and $year -ge 4 -and $year -le 7) { $conversionStudy=6*$f }
    if (($id -eq 'B' -or $id -eq 'D') -and $year -ge 2) { $conversionStudy=[decimal]0 }
    $otherOp = $exploration + $conversionStudy
    $expense = $wyCash+$txCash+$royaltiesUS+$caDirect+$caSite+$conversionDirect+$conversionSite+$tradeCost+$site+$office+$sbc+$otherOp

    $acc = $aro * [decimal]0.043
    $closure = (2.277 + [decimal]0.78*$us + [decimal]0.65*$ca)*$f*[decimal]$assumptions.Closure
    if ($id -eq 'D' -and $year -le 5) { $closure += (Get-At @(0,10,12,8,5) $i)*$f }
    $capUS = ((Get-At $plan.USGrowth $i)*[decimal]$assumptions.USGrowth + $us*([decimal]$assumptions.USFields+2) + 6)*$f
    $capCA = ((Get-At $plan.CAGrowth $i)*[decimal]$assumptions.CABuild+$ca*[decimal]7.50)*$f
    $royaltyPool += $capCA
    $royaltyBasis = Get-Max 0 ($caRev - $caVariable - $caSite)
    $royaltyDeduction = Get-Min $royaltyBasis $royaltyPool
    $royaltyPool -= $royaltyDeduction
    $royaltyBasis -= $royaltyDeduction
    $lowerRoyaltyBand = $ca*[decimal]29.60*$cadToUSD/[decimal]2.20462262*$f
    $caProfitRoyalty = (Get-Min $lowerRoyaltyBand $royaltyBasis)*[decimal]0.10 + (Get-Max 0 ($royaltyBasis-$lowerRoyaltyBand))*[decimal]0.15
    $caDirect += $caProfitRoyalty
    $expense += $caProfitRoyalty
    $cvBuild=(Get-At $plan.CVGrowth $i)*[decimal]$assumptions.CVBuild*$f
    $grant=[decimal]0
    if($year -le 9){$grant=$cvBuild*[decimal]$assumptions.Grant}
    $capCV=$cvBuild+$cv*[decimal]2.1*$f
    $capex=$capUS+$capCA+$capCV-$grant

    $daUS=(7+$us*[decimal]14.5)*$f
    if (($id -eq 'B' -or $id -eq 'D') -and $year -ge 3) { $daUS=(4+$us*[decimal]12)*$f }
    $daCA=$ca*[decimal]13*$f
    $daCV=$cv*[decimal]4.5*$f
    $da=$daUS+$daCA+$daCV
    $cr = Get-Min $wy (Get-At @(0.28,0.58,0.70,0.78,0.80,0.82,0.85,0.85,0.85,0.85,0.86,0.86,0.86,0.86,0.86,0.86,0.86,0.86,0.86,0.86) $i)
    $ludeman = Get-Min ($wy-$cr) (Get-At @(0,0.20,0.43,0.73,0.90,0.92,0.95,0.98,1.00,1.00,1.05,1.10,1.10,1.10,1.10,1.10,1.10,1.10,1.10,1.10) $i)
    $sweet = Get-Min ($wy-$cr-$ludeman) (Get-Max 0 ($wy-[decimal]1.95))
    $otherWY = $wy-$cr-$ludeman-$sweet
    $burke = Get-Min $tx (Get-At @(0.14,0.35,0.55,0.68,0.70,0.71,0.72,0.73,0.74,0.75,0.76,0.77,0.78,0.79,0.80,0.80,0.80,0.80,0.80,0.80) $i)
    $ebit=$revenue-$expense-$da-$acc
    $wcDays=[decimal]$assumptions.WCDays
    $newOwned = ($us*($scaleCost+6)+$ca*([decimal]$assumptions.CACash+5))*$f*$wcDays/365 + 4*$f
    if ($year -eq 1) {
      $newOwned=$ownedInventory+[decimal]0.14*31*$f
    } elseif ($year -eq 2) {
      $newOwned=($newOwned+$ownedInventory)/2
    }
    $ownedInventory=$newOwned
    $newWC=$ownedInventory+$purchaseInventory*$inventoryDollarPerPound+$revenue*[decimal]0.065-($expense-$tradeCost)*[decimal]0.076+5*$f

    $freezing = $freeze -and $null -ne $prefade
    if ($freezing) {
      $da=$prefade.DARatio*$revenue
      $capex=$prefade.CapRatio*$revenue
      $newWC=$prefade.WCRatio*$revenue
      $ebit=$prefade.Margin*$revenue
      $expense=$revenue-$ebit-$da-$acc
    }

    $caDevelopment=Get-Min $exploration ((Get-At $plan.CAGrowth $i)*[decimal]0.05*$f)
    $caEbit=$caRev-$caDirect-$caSite-$daCA-$caDevelopment
    $usEbit=$ebit-$caEbit
    $canadaNol += Get-Max 0 (-$caEbit)
    $canadaUse=Get-Min (Get-Max 0 $caEbit) $canadaNol
    $canadaNol-=$canadaUse
    $taxCA=(Get-Max 0 ($caEbit-$canadaUse))*$canadaTax
    $preTaxUS=$usEbit
    # Year-end December approximation: expire each finite bucket at the start of that anniversary year.
    if($i -lt $finiteNol.Count){$finiteNol[$i]=[decimal]0}
    if($preTaxUS -lt 0){$nol+=-$preTaxUS*[decimal]0.84}
    $incomeUS=Get-Max 0 $preTaxUS
    $rem=$incomeUS
    for($bucket=$i+1;$bucket -lt $finiteNol.Count;$bucket++){
      $use=Get-Min $rem $finiteNol[$bucket]
      $finiteNol[$bucket]-=$use
      $rem-=$use
    }
    $perpetualUse=Get-Min $nol ($rem*[decimal]0.80)
    $nol-=$perpetualUse
    $taxUS=($rem-$perpetualUse)*$usFederalTax+$incomeUS*$usStateTax
    $tax=$taxUS+$taxCA
    $deltaWC=$newWC-$wc
    if(!$freezing -and $year -ge $n-1) {
      $operatingTax=(Get-Max 0 $usEbit)*($usFederalTax+$usStateTax)+(Get-Max 0 $caEbit)*$canadaTax
      $normNOPAT=Get-Max 0 ($ebit-$operatingTax)
      $target=$g/$r*$normNOPAT
      $capex=Get-Max ($da*[decimal]0.90) ($da+$target-$deltaWC-$closure+$acc)
    }

    # Recovery from idle projects outside forecast revenue, after transaction costs/tax.
    $assetSale = [decimal]0
    if ($year -eq 4) {
      $recoveries = @{A=125; B=190; D=150; F=125}
      $assetSale = [decimal]$recoveries[$id] * [decimal]$assumptions.Sale
    }
    $netInvestment=$capex-$da+$deltaWC+$closure-$acc-$assetSale
    $borrowing=$fundedShare*$netInvestment
    $interest=$debt*($treasury+[decimal]0.025)
    $newDebt=$debt+$borrowing
    $net=$ebit-$tax-$interest
    $fcfe=$net+$da-$capex-$deltaWC-$closure+$acc+$assetSale+$borrowing
    $capProvision=$capex*[decimal]0.018+([decimal]0.45*$us+[decimal]0.55*$ca+[decimal]0.15*$cv)*$f
    if ($id -eq 'D' -and $year -eq 2) { $capProvision += [decimal]18 }
    # If higher remediation spending exhausts the recorded ARO, recognize the added obligation when incurred.
    $capProvision=Get-Max $capProvision ($closure-$aro-$acc)
    $ppe+=$capex+$capProvision-$da-$assetSale
    $aro+=$capProvision+$acc-$closure
    if (!$freeze -and $aro -lt 0) { throw "Negative ARO $id P$year" }
    $newIC=$ppe+$newWC+$minimumCash+$restricted+$netOtherAssets-$aro-$deferredTax
    $equity+=$net-$fcfe
    if ([math]::Abs($newIC-$newDebt-$equity) -gt [decimal]0.000001) { throw "Balance error $id P$year" }
    $pv+=$fcfe/$df
    $rows.Add([pscustomobject]@{
      Year=$year; Ending=[datetime]::new(2026+$year,12,16).ToString('yyyy-MM-dd'); Price=$price; WY=$wy; TX=$tx; CA=$ca; Bought=$bought; CV=$cv
      Christensen=$cr; Ludeman=$ludeman; Sweetwater=$sweet; OtherWY=$otherWY; BurkeHollow=$burke; OtherTX=$tx-$burke; WYRev=$wyRev; TXRev=$txRev; CARev=$caRev; TradeRev=$tradeRev; CVRev=$cvRev; Revenue=$revenue; Growth=$revenue/$priorRev-1
      WYCost=$wyCash; TXCost=$txCash; RoyaltyUS=$royaltiesUS; CanadaCost=$caDirect+$caSite; CanadaProfitRoyalty=$caProfitRoyalty; CanadaRoyaltyPool=$royaltyPool; ConversionCost=$conversionDirect+$conversionSite
      TradeCost=$tradeCost; Site=$site; GNA=$office; SBC=$sbc; OtherOperating=$otherOp; Cost=$expense; Accretion=$acc; DA=$da
      EBIT=$ebit; Margin=$ebit/$revenue; CanadaEBIT=$caEbit; USEBIT=$usEbit; Interest=$interest; USCashTax=$taxUS; CanadaCashTax=$taxCA
      Tax=$tax; Net=$net; Capex=$capex; ProjectGrant=$grant; ChangeWC=$deltaWC; Closure=$closure; OtherReinvestment=$closure-$acc-$assetSale; RecoveredAssets=$assetSale
      NetInvestment=$netInvestment; Borrowing=$borrowing; FCFE=$fcfe; PV=$fcfe/$df; PPE=$ppe
      WC=$newWC; ARO=$aro; MinimumCash=$minimumCash; RestrictedCash=$restricted; OtherNet=$netOtherAssets; DeferredTax=$deferredTax
      IC=$newIC; Debt=$newDebt; Equity=$equity; USNOL=$nol; CanadaNOL=$canadaNol; DARatio=$da/$revenue; CapRatio=$capex/$revenue; WCRatio=$newWC/$revenue
    })
    if ($year -eq $plan.Freeze) { $prefade=$rows[$i] }
    $wc=$newWC
    $ic=$newIC
    $debt=$newDebt
    $priorRev=$revenue
  }

  $last=$rows[$n-1]
  $terminalRevenue=$last.Revenue*(1+$g)
  $terminalEBIT=$last.EBIT*(1+$g)
  $terminalTax=((Get-Max 0 $last.USEBIT)*($usFederalTax+$usStateTax)+(Get-Max 0 $last.CanadaEBIT)*$canadaTax)*(1+$g)
  $terminalNOPAT=$terminalEBIT-$terminalTax
  $terminalNet=$terminalNOPAT-$debt*($treasury+[decimal]0.025)
  $terminalReinvest=$g/$r*$terminalNOPAT
  if ($freeze) {
    $terminalReinvest=($last.CapRatio-$last.DARatio)*$terminalRevenue+$last.WC*$g+$last.OtherReinvestment*(1+$g)
  }
  $terminalBorrow=$fundedShare*$terminalReinvest
  $terminalCF=$terminalNet-$terminalReinvest+$terminalBorrow
  $terminalValue=$terminalCF/($r-$g)
  $terminalPV=$terminalValue/$df
  $ops=$pv+$terminalPV
  $gross=($ops+$excess)/$shares
  return [pscustomobject]@{ID=$id; Prob=[decimal]$plan.Prob; Gross=$gross; Value=(Get-Max 0 $gross); EV=$ops
     PV=$pv; TPV=$terminalPV; TV=$terminalValue; Excess=$excess; R=$r; ReinvestShare=$g/$r; TerminalNOPAT=$terminalNOPAT
     TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalReinvestment=$terminalReinvest; TerminalTax=$terminalTax
     TerminalNet=$terminalNet; TerminalFCFE=$terminalCF; Schedule=$rows; Last=$last; FreezeYear=$plan.Freeze
     P5Real=$rows[4].Revenue / (Get-Inflation 5); P10Real=$rows[9].Revenue / (Get-Inflation 10)}
}
function Get-Inflation([int]$year) {
  $factor=[decimal]1
  for($i=0;$i -lt $year;$i++) { $factor *= 1+$inflation }
  return $factor
}
function Get-Weighted($assumptions) {
  $weighted=[decimal]0
  foreach($id in $plans.Keys) {
    $value=Get-Valuation $id $assumptions $rate $false
    $weighted += $value.Prob*$value.Value
  }
  return $weighted
}

$summary = foreach($id in $plans.Keys) {
  $a=Get-Inputs $finalChanges
  $base=Get-Valuation $id $a $rate $false
  $minus=Get-Valuation $id $a ($rate-[decimal]0.01) $false
  $plus=Get-Valuation $id $a ($rate+[decimal]0.01) $false
  $unlevered=Get-Valuation $id $a $rate $false -NoBorrowing
  $frozen=Get-Valuation $id $a $rate $true
  if($WriteSchedules -and $id -ne 'G') {
    $base.Schedule | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
  }
  [pscustomobject]@{ID=$id; Prob=$base.Prob; Gross=$base.Gross; Value=$base.Value; Weighted=$base.Prob*$base.Value
  Minus100=$minus.Value; Plus100=$plus.Value; NoBorrowing=$unlevered.Value; Frozen=$frozen.Value
  P5Real=$base.P5Real; P10Real=$base.P10Real; PVYears=$base.PV; PVTerminal=$base.TPV; TV=$base.TV
  Excess=$base.Excess; R=$base.R; ReinvestShare=$base.ReinvestShare; TerminalNOPAT=$base.TerminalNOPAT
  TerminalRevenue=$base.TerminalRevenue; TerminalEBIT=$base.TerminalEBIT; TerminalTax=$base.TerminalTax
  TerminalInvestment=$base.TerminalReinvestment; TerminalNet=$base.TerminalNet; TerminalFCFE=$base.TerminalFCFE
  LastMargin=$base.Last.Margin; LastGrowth=$base.Last.Growth; LastCapex=$base.Last.Capex; LastDA=$base.Last.DA
  LastNI=$base.Last.Net; LastReinvestment=$base.Last.NetInvestment; LastRevenue=$base.Last.Revenue; FreezeYear=$base.FreezeYear}
}
$weightSum=[decimal]0
$weightedBase=[decimal]0
foreach($row in $summary){$weightSum+=$row.Prob;$weightedBase+=$row.Weighted}
if($weightSum -ne 1) { throw 'Total probability differs from one' }

$bounds=if (!$SkipRanges) { foreach($key in $ranges.Keys) {
  $ends=$ranges[$key]
  $low=$finalChanges.Clone(); $low[$key]=$ends[0]
  $high=$finalChanges.Clone(); $high[$key]=$ends[1]
  $lowValue=Get-Weighted (Get-Inputs $low)
  $highValue=Get-Weighted (Get-Inputs $high)
  [pscustomobject]@{Input=$key; Low=$ends[0]; High=$ends[1]; LowValue=$lowValue; HighValue=$highValue
      Swing=[math]::Abs($highValue-$lowValue)}
} }

"Rate $rate. Growth $growth. Debt share $leverage. Opening operating invested capital $openingIC. Excess assets $($summary[0].Excess). Latest IC $latestIC. FY25 IC $fy25IC. FY26 IC $fy26IC. FY26 ROIC $fy26ROIC."
$summary | Select-Object ID,Prob,@{n='Raw';e={'{0:F4}' -f $_.Gross}},@{n='Value';e={'{0:F4}' -f $_.Value}},@{n='Minus';e={'{0:F4}' -f $_.Minus100}},@{n='Plus';e={'{0:F4}' -f $_.Plus100}},@{n='Frozen';e={'{0:F4}' -f $_.Frozen}},@{n='R5';e={'{0:F1}' -f $_.P5Real}},@{n='R10';e={'{0:F1}' -f $_.P10Real}} | Format-Table -AutoSize
"Weighted per share: {0:F6}" -f $weightedBase
$bounds | Sort-Object Swing -Descending | Format-Table Input,Low,High,@{n='LowValue';e={'{0:F4}' -f $_.LowValue}},@{n='HighValue';e={'{0:F4}' -f $_.HighValue}},@{n='Swing';e={'{0:F4}' -f $_.Swing}} -AutoSize
if($WriteSchedules){
  $summary | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
  $bounds | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv')
}







