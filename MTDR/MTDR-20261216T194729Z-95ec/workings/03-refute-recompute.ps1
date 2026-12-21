param([switch]$BaselineOnly,[ValidateRange(0,5)][int]$Revision=5)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
Set-Location -LiteralPath $PSScriptRoot

# Rebuild from physical drivers and opening obligations. Values and schedules are
# imported only after the rebuild, to compare outputs.
$date = [datetime]'2026-12-16'
$r = [decimal]0.0484 + [decimal]0.0462
$g = [decimal]0.02
$tax = [decimal]0.24
$shares = ([decimal]123747774 + 80000)/1000000000
$financingLease = [decimal]0.023316 + [decimal]0.002288
$sepDebt = [decimal]0.951 + [decimal]2.400 + [decimal]1.002 + [decimal]0.650 + $financingLease
$L = $sepDebt / ($sepDebt + [decimal]6.415262)
$parentNotes = [decimal]2.40
$parentLine = [decimal]2.25 - [decimal]0.170
$initialJVLine = [decimal]1.002 - [decimal]0.160
$jvNotes = [decimal]0.850
$ownedJV = [decimal]0.51
$outsideFraction = (1 - $ownedJV) * [decimal]0.93
$openDebt = $parentNotes + $parentLine + $ownedJV*($initialJVLine+$jvNotes) + $financingLease
$openEquity = [decimal]6.150
$openPP = [decimal]13.10
$openWC = [decimal]-0.230
$openDTL = [decimal]1.205997
$cash = [decimal]0.015 + [decimal]0.058357
$nonTradeAccruals = [decimal]0.080386+[decimal]0.069242+[decimal]0.180994+[decimal]0.027804
$palomaDeposit = [decimal]0.063750
$cleanOpenWC = $openWC + $nonTradeAccruals - $palomaDeposit
$sepUnhedgedSales = [decimal]4.315113
$fyUnhedgedSales = [decimal]3.656514
$fyTradeWC = [decimal]0.816568-[decimal]0.015314-[decimal]0.064163-[decimal]0.034052-
    ([decimal]1.031509-[decimal]0.032157-[decimal]0.151680-[decimal]0.007648)
$sepTradeWCBeforeDeposit = [decimal]1.254352-[decimal]0.011756-[decimal]0.058357-[decimal]0.006815-
    ([decimal]2.279676-[decimal]0.647266-[decimal]0.198376-$nonTradeAccruals)
$cleanWCShare = [decimal]-0.01
$t0Remainder = [decimal]15/365
$deep = @(0,8,5,12,16,20,22,24,23,20)
$twoMileFeet = [decimal]10560
$oilLegacy = @(0.79,0.82,0.85,0.87,0.88,0.89,0.90,0.90,0.90,0.90)
$gasLegacy = @(0.83,0.86,0.875,0.895,0.905,0.91,0.92,0.92,0.92,0.92)
$oilAge = @(1,0.88,0.62,0.75,0.82,0.86,0.89,0.90,0.90,0.90)
$gasAge = @(1,0.93,0.68,0.78,0.83,0.87,0.90,0.91,0.91,0.91)
$priceCycle = @(1,1.04,0.46,0.91,1.02,0.98,1.04,0.98,1,1)
$gasCycle = @(1,1,0.58,0.82,1.02,0.96,1.04,0.97,1,1)
$landRamp = @(0,0,0,0.22,0.42,0.60,0.76,0.89,1,1)
$taxRamp = @(1,0.76,0.25,0.46,0.39,0.28,0.17,0.10,0.04,0)
$cases = [ordered]@{
  A=@{Name='Shale Replacement'; P=.45; Oil=68; Gas=3.05; Land=1; Foot=805; DD=0; P5=5.262; P10=5.221; Wells=@(114,120,74,117,113,108,103,100,97,97)}
  B=@{Name='Cheap Replacement'; P=.20; Oil=55; Gas=2.85; Land=.85; Foot=780; DD=1.75; P5=3.534; P10=2.992; Wells=@(114,87,47,67,61,56,48,43,41,45)}
  C=@{Name='Scarce Replacement'; P=.15; Oil=85; Gas=3.30; Land=1.35; Foot=840; DD=0; P5=7.304; P10=7.987; Wells=@(114,137,88,141,145,143,139,135,130,129)}
  D=@{Name='Woodford Commercialization'; P=.10; Oil=68; Gas=3.05; Land=.92; Foot=805; DD=0; P5=5.915; P10=7.232; Wells=@(114,120,74,117,113,108,103,100,97,97)}
  E=@{Name='Disposal Constraint'; P=.07; Oil=68; Gas=3.05; Land=.80; Foot=805; DD=.65; P5=3.785; P10=3.202; Wells=@(114,72,45,62,56,50,43,40,38,42)}
  F=@{Name='Creditor Restructuring'; P=.03}
}

function Low([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function High([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Product($array,[int]$start,[int]$end) {
  [decimal]$product = 1
  for ($i=$start;$i -le $end;$i++) { $product *= [decimal]$array[$i] }
  $product
}
function Hedge([int]$y,[int]$revision) {
  if ($y -gt 3) { return [decimal]0 }
  # The original allocated the total evenly over three 365-day years.
  [decimal]$swap = [decimal]-0.12 * [decimal]41.648/1000
  if ($revision -ge 1) {
    $days = @(365,366,288)[$y-1]
    $swap = [decimal]-0.12*[decimal]0.114*$days/1000
  }
  if ($y -eq 2) {
    if ($revision -ge 1) { $swap -= [decimal]2.85*[decimal]0.010*15/1000 }
    return $swap
  }
  if ($y -eq 3) {
    if ($revision -ge 1) { return $swap }
    return $swap*288/365
  }
  [decimal]$q4Cash = ([decimal]-11.64*6.164 + [decimal]0.45*13.8 + [decimal]0.23*13.8)/1000
  $premium = if ($revision -ge 1) { [decimal]5.16*[decimal]6.118/1000 } else { [decimal]0.020884 }
  $q4Cash -= $premium
  $q4Cash*15/92 - [decimal]2.85*3.65/1000*(1-$t0Remainder) + $swap
}
function Run-Case([string]$id,[decimal]$rate,[int]$revision,[switch]$NoBorrow,[switch]$Freeze) {
  $case = $cases[$id]
  [decimal]$factor = 1
  [decimal]$prob = $case.P
  if ($id -eq 'F') {
    $recovery = [decimal]3.90 + [decimal]0.07 - [decimal]4.48 - [decimal]0.27 +
      $ownedJV*(High ([decimal]1.51-$initialJVLine-$jvNotes-[decimal]0.075) 0)
    for ($y=1;$y -le 3;$y++) { $factor /= 1+$rate }
    $raw = $recovery*$factor/$shares
    return [pscustomobject]@{ ID=$id; P=$prob; Raw=$raw; Value=(High $raw 0); Rows=@() }
  }

  [decimal]$debt = $openDebt
  [decimal]$bank = $parentLine
  [decimal]$jvLine = $initialJVLine
  [decimal]$jvHold = 0
  [decimal]$wc = if ($revision -ge 3) { $cleanOpenWC } else { $openWC }
  $wcShare = if ($revision -ge 3) { $cleanWCShare } else { [decimal]-0.045 }
  $startingOther = $openDebt+$openEquity+$openDTL-$openPP-$wc-$cash
  [decimal]$pp = $openPP
  [decimal]$dtl = $openDTL
  [decimal]$equity = $openEquity
  [decimal]$nol = 0.05
  [decimal]$credit = 0.006
  [decimal]$present = 0
  [decimal]$priceIndex = 1
  [decimal]$woodfordFootage = 0
  $rows = for ($n=0;$n -lt 10;$n++) {
    $y = $n+1
    $priceIndex *= 1+$g
    $stub = if ($y -eq 1) { $t0Remainder } else { [decimal]0 }
    $deepWells = if ($id -eq 'D') { [decimal]$deep[$n] } else { [decimal]0 }
    $feet = 12000+600*[decimal]$landRamp[$n]
    if ($revision -ge 5) { $deepWells *= $twoMileFeet/$feet }
    $woodfordFootage += $deepWells*$feet
    [decimal]$oil = 137*(Product $oilLegacy 0 $n)
    [decimal]$gas = [decimal]0.618*(Product $gasLegacy 0 $n)
    for ($start=0;$start -le $n;$start++) {
      $woodford = if ($id -eq 'D') { [decimal]$deep[$start] } else { [decimal]0 }
      if ($revision -ge 5) { $woodford *= $twoMileFeet/(12000+600*[decimal]$landRamp[$start]) }
      $oil += [decimal]0.315*($case.Wells[$start]+[decimal]1.02*$woodford)*(Product $oilAge 0 ($n-$start))
      $gas += [decimal]0.00116*($case.Wells[$start]*(1+[decimal]0.011*$start)+[decimal]2.15*$woodford)*(Product $gasAge 0 ($n-$start))
    }
    $fieldFlow = if ($y -eq 3) { [decimal]0.93 } else { [decimal]1 }
    $midFlow = if ($y -eq 3) { [decimal]0.88 } else { [decimal]1 }
    $disposal = $id -eq 'E' -and $y -ge 2
    if ($disposal) { $fieldFlow *= [decimal]0.95 }
    $oil *= $fieldFlow*(1-$stub)
    $gas *= $fieldFlow*(1-$stub)
    $refOil = [decimal]$case.Oil*[decimal]$priceCycle[$n]*$priceIndex
    $refGas = [decimal]$case.Gas*[decimal]$gasCycle[$n]*$priceIndex
    if ($y -eq 1) { $refOil = [decimal]78.85; $refGas = [decimal]2.80 }
    $q4OilRealized = if ($revision -ge 2) { [decimal]79 } else { [decimal]77 }
    $oilSales = ($oil*($refOil-$priceIndex)+137*$stub*$q4OilRealized)*365/1000000
    $gasSales = ($gas*$refGas+[decimal]0.618*$stub*[decimal]2.75)*365/1000
    $fieldSales = $oilSales+$gasSales
    $oil += 137*$stub
    $gas += [decimal]0.618*$stub
    $boeBillion = ($oil+$gas*1000/6)*365/1000000
    $gasReal = $refGas*(1-$stub)+[decimal]2.75*$stub
    $newFlow = if ($y -ge 4) { [decimal]0.15 } elseif ($y -ge 2) { [decimal]0.09 } else { [decimal]0 }
    $maxFlow = if ($y -ge 3) { [decimal]1.34 } else { [decimal]1.04 }
    $ownGas = Low ($gas*[decimal]0.79) ($maxFlow*[decimal]0.83)
    $extGas = Low ($maxFlow-$ownGas) (([decimal]0.32+$newFlow+[decimal]0.105*($gas-[decimal]0.64))*$midFlow)
    $extWater = [decimal]0.15+[decimal]0.40*($gas-[decimal]0.64)
    $ownWater = [decimal]0.00240*$oil
    if ($disposal) { $extWater*=[decimal]0.59; $ownWater*=[decimal]0.65 }
    $feeExt = ($extGas*[decimal]0.90+$extWater*[decimal]1.02*$midFlow+[decimal]0.018*$midFlow*[decimal]2.30)*[decimal]0.365*$priceIndex
    $feeOwn = ($ownGas*[decimal]1.45+$ownWater*[decimal]1.18+$oil*[decimal]0.00031)*[decimal]0.365*$priceIndex
    $saleVol = ([decimal]0.32+[decimal]0.40*($gas-[decimal]0.64)+[decimal]0.25*$newFlow)*$midFlow*[decimal]0.365
    $resale = $saleVol*(High ($gasReal+[decimal]0.12*$priceIndex) ([decimal]1.15*$priceIndex))
    $rev = $fieldSales+$feeExt+$resale
    $midOp = ([decimal]0.104+($extGas+$ownGas)*[decimal]0.365*[decimal]0.29+($extWater+$ownWater)*[decimal]0.365*[decimal]0.19)*$priceIndex
    $midDA = ([decimal]0.076+[decimal]0.020*$newFlow+[decimal]0.015*($extGas+$ownGas))*$priceIndex
    $wellDA = ($boeBillion*([decimal]15.5-[decimal]$case.DD*[decimal]$landRamp[$n]))*$priceIndex
    $corporateDA = [decimal]0.002*$priceIndex
    [decimal]$loe = [decimal]5.55
    if ($disposal) { $loe += [decimal]1.85 }
    if ($y -eq 3) { $loe *= [decimal]1.055 }
    $wellCosts = ($boeBillion*($loe+[decimal]0.90+[decimal]0.08)+[decimal]0.029)*$priceIndex+[decimal]0.083*$fieldSales
    $fieldEbit = $fieldSales-$wellCosts-$wellDA-$feeOwn
    $midEbit = $feeExt+$feeOwn+$saleVol*[decimal]0.66*$priceIndex-$midOp-$midDA
    $corpEbit = -([decimal]0.123+[decimal]0.275*$boeBillion)*$priceIndex-$corporateDA
    $ebit = $fieldEbit+$midEbit+$corpEbit
    $commonEbit = $ebit-$outsideFraction*$midEbit
    $DA = $wellDA+$corporateDA+(1-$outsideFraction)*$midDA
    $foot = if ($y -eq 1) { [decimal]805 } else { [decimal]$case.Foot }
    if ($y -eq 3) { $foot *= [decimal]0.93 }
    $wells = [decimal]$case.Wells[$n]
    $drill = (($wells+[decimal]1.19*$deepWells)*$feet*$foot/1000000000+
      [decimal]0.130+[decimal]0.0022*($wells+$deepWells))*$priceIndex*(1-$stub)+[decimal]1.52*$stub
    if ($disposal) { $drill += [decimal]0.060*$priceIndex }
    $project = if ($y -eq 1) { [decimal]0.1596 } elseif ($y -eq 2) { [decimal]0.1204 } else { [decimal]0 }
    if ($id -in @('C','D') -and $y -ge 4 -and $y -le 7) { $project += [decimal]0.045 }
    $midCapital = ([decimal]0.064+[decimal]0.081*($ownGas+$extGas)+$project)*$priceIndex
    $capex = $drill+(1-$outsideFraction)*$midCapital+[decimal]0.005*$priceIndex
    $land = ([decimal]0.110+[decimal]4.30*$boeBillion*[decimal]$landRamp[$n])*[decimal]$case.Land*$priceIndex
    if ($y -eq 3) { $land *= [decimal]0.38 }
    $newWC = $wcShare*$rev
    if ($Freeze -and $y -gt 5) {
      $ebit = $anchor.Ebit*$rev/$anchor.Rev
      $commonEbit = $anchor.CommonEbit*$rev/$anchor.Rev
      $DA = $anchor.DA*$rev/$anchor.Rev
      $capex = $anchor.Capex*$rev/$anchor.Rev
      $newWC = $anchor.WC*$rev/$anchor.Rev
    }
    $jvEbitda = ($midEbit+$midDA)*[decimal]0.93
    $jvDebt = $jvNotes+$jvLine
    $jvInterest = [decimal]0.07125*$jvNotes+[decimal]0.0691*$jvLine
    $distribution = $ownedJV*(High ($jvEbitda-$jvInterest-[decimal]0.93*$midCapital) 0)
    [decimal]$jvPay = 0
    [decimal]$jvCure = 0
    if ($jvDebt -gt [decimal]4.5*$jvEbitda -or $jvEbitda -lt [decimal]2.5*$jvInterest) {
      $jvPay = Low ($distribution+$jvHold) ($ownedJV*(Low (High ($jvDebt-[decimal]4.5*$jvEbitda) 0) $jvLine))
      $jvHold += $distribution-$jvPay
      $distribution = 0
      if ($revision -ge 4) {
        # The distribution threshold is separate from the maximum funded-debt test.
        # Any additional cash-funded cure in a surviving case is an owner outflow.
        $cureRequirement = High ($jvDebt-$jvPay/$ownedJV-[decimal]5*$jvEbitda) 0
        $remainingJVLine = High ($jvLine-$jvPay/$ownedJV) 0
        $jvCure = $ownedJV*(Low $cureRequirement $remainingJVLine)
        $jvPay += $jvCure
      }
    } else { $distribution += $jvHold; $jvHold = 0 }
    $newWC += $jvHold
    $deltaWC = $newWC-$wc
    $investment = $capex-$DA+$deltaWC+$land
    $coupon = if ($y -eq 1) { [decimal]0.0635 } elseif ($y -eq 2) { [decimal]0.06475 } else { [decimal]0.066 }
    if ($y -ge 3 -and $id -in @('B','E')) { $coupon += [decimal]0.008 }
    if ($y -eq 3) { $coupon += [decimal]0.007 }
    $interest = $debt*$coupon
    $settlement = Hedge $y $revision
    $preTax = $commonEbit+$settlement-$interest
    $bookTax = $tax*$preTax
    $taxable = $preTax-[decimal]0.49*$priceIndex*[decimal]$taxRamp[$n]
    if ($taxable -lt 0) { $nol -= $taxable; $taxable=0 }
    $deduct = Low $nol ([decimal]0.80*$taxable)
    $nol -= $deduct
    $current = ($taxable-$deduct)*$tax
    $claim = Low $current $credit
    $credit -= $claim
    $current -= $claim
    $bookNI = $preTax-$bookTax
    $cashNI = $preTax-$current
    $financing = $L*$investment
    if ($y -eq 1) { $financing = $financing*(1-$stub)-[decimal]0.055 }
    if ($y -eq 3 -or ($id -in @('B','E') -and $y -le 4)) { $financing = Low $financing 0 }
    [decimal]$refi = 0
    if ($y -eq 3) {
      $bankEbitda = $ebit-$midEbit*[decimal]0.93+$wellDA+$corporateDA+[decimal]0.07*$midDA+$settlement+$distribution
      $refi = Low $bank (High ($debt-$ownedJV*$jvDebt-[decimal]3.5*(High $bankEbitda 0)) 0)
      $financing = Low $financing (-$refi)
    }
    $financing = Low $financing (High ($openDebt+[decimal]0.60-$debt) 0)
    if ($NoBorrow) { $financing = Low $financing 0 }
    $financing = High $financing ($ownedJV*$jvDebt-$debt)
    $bank = High ($bank+$financing) 0
    $jvLine -= $jvPay/$ownedJV
    $financing -= $jvPay
    $owner = $cashNI-$investment+$financing
    $pp += $capex+$land-$DA
    $dtl += $bookTax-$current
    $equity += $bookNI-$owner
    $wc = $newWC
    $debt += $financing
    $assets = $pp+$wc+$startingOther+$cash-$dtl
    $error = $assets-$debt-$equity
    if ([Math]::Abs($error) -gt [decimal]0.000000001) { throw "Balance failed: $id $y" }
    $factor /= 1+$rate
    $present += $owner*$factor
    $row = [pscustomobject]@{ID=$id; Period=$y; End=$date.AddYears($y).ToString('yyyy-MM-dd'); Oil=$oil; Gas=$gas; Up=$fieldSales; Mid=($feeExt+$resale); Rev=$rev; RealRev=($rev/$priceIndex); Ebit=$ebit; CommonEbit=$commonEbit; Hedge=$settlement; Interest=$interest; BookTax=$bookTax; CashTax=$current; NI=$bookNI; CashNI=$cashNI; DA=$DA; Capex=$capex; WC=$wc; ChangeWC=$deltaWC; Land=$land; NetInvestment=$investment; NewDebt=$financing; FCFE=$owner; CumulativePV=$present; Assets=$assets; Debt=$debt; Equity=$equity; Error=$error; Refinance=$refi; JVCure=$jvCure; JVLeverage=(($jvNotes+$jvLine)/$jvEbitda); WoodfordWells=$deepWells; WoodfordFootage=$woodfordFootage}
    if ($y -eq 5) { $anchor = $row }
    $row
  }
  if ($revision -ge 5 -and $id -eq 'D' -and [Math]::Abs($woodfordFootage-150*$twoMileFeet) -gt [decimal]0.000001) {
    throw 'Woodford acreage normalization failed.'
  }
  $coupon = if ($id -in @('B','E')) { [decimal]0.074 } else { [decimal]0.066 }
  $terminalNopat = $commonEbit*(1+$g)*(1-$tax)
  $terminalNet = $terminalNopat-$debt*$coupon*(1-$tax)
  $terminalReinvestment = $g/$rate*$terminalNopat
  $terminalDebt = if ($NoBorrow) { [decimal]0 } else { $L*$terminalReinvestment }
  $terminalCash = $terminalNet-$terminalReinvestment+$terminalDebt
  $terminalPV = $terminalCash/($rate-$g)*$factor
  $raw = ($present+$terminalPV)/$shares
  [pscustomobject]@{ID=$id; P=$prob; Raw=$raw; Value=(High $raw 0); ExplicitPV=$present; TerminalPV=$terminalPV; TNopat=$terminalNopat; TInvest=$terminalReinvestment; TCash=$terminalCash; P5Gap=($rows[4].RealRev/[decimal]$case.P5-1); P10Gap=($rows[9].RealRev/[decimal]$case.P10-1); Rows=@($rows)}
}

if ((Product @(1.10,1.10) 0 1) -ne [decimal]1.21 -or (Hedge 4 0) -ne 0) { throw 'Arithmetic test failed.' }
$baseline = foreach ($id in $cases.Keys) { Run-Case $id $r 0 }
$reported = Import-Csv -LiteralPath .\02-model-values.csv
$check = foreach ($value in $baseline) {
  $before = $reported | Where-Object ID -eq $value.ID
  [pscustomobject]@{ ID=$value.ID; Reported=[decimal]$before.Value; Recomputed=$value.Value; Delta=($value.Value-[decimal]$before.Value); Raw=$value.Raw }
}
$check | Format-Table -AutoSize
$check | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-recomputed.csv
if ($BaselineOnly) { return }
$results = foreach ($id in $cases.Keys) { Run-Case $id $r $Revision }
$results | Select-Object ID,P,Raw,Value,ExplicitPV,TerminalPV,TNopat,TInvest,TCash,P5Gap,P10Gap | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-values.csv
$results.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-schedules.csv
$stages = for ($stage=0;$stage -le $Revision;$stage++) {
  [decimal]$weighted = 0
  foreach ($id in $cases.Keys) {
    $stageResult = Run-Case $id $r $stage
    $weighted += $stageResult.P*$stageResult.Value
    [pscustomobject]@{Stage=$stage; ID=$id; Value=$stageResult.Value; P=$stageResult.P}
  }
  [pscustomobject]@{Stage=$stage; ID='Weighted'; Value=$weighted; P=1}
}
$stages | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-change-stages.csv
'Normalized WC at FY25 and Sep26 before/after Paloma deposit, bn: {0:F6}; {1:F6}/{2:F6}' -f $fyTradeWC,$sepTradeWCBeforeDeposit,($sepTradeWCBeforeDeposit-$palomaDeposit)
'Their respective ratios to unhedged revenue: {0:P3}; {1:P3}/{2:P3}' -f ($fyTradeWC/$fyUnhedgedSales),($sepTradeWCBeforeDeposit/$sepUnhedgedSales),(($sepTradeWCBeforeDeposit-$palomaDeposit)/$sepUnhedgedSales)
$stages | Where-Object ID -eq Weighted | Format-Table -AutoSize
$tests = foreach ($id in $cases.Keys) {
  $base = $results | Where-Object ID -eq $id
  [pscustomobject]@{
    ID=$id; Down=(Run-Case $id ($r-[decimal]0.01) $Revision).Value; Up=(Run-Case $id ($r+[decimal]0.01) $Revision).Value
    NoBorrow=(Run-Case $id $r $Revision -NoBorrow).Value; Freeze=(Run-Case $id $r $Revision -Freeze).Value
    Value=$base.Value
  }
}
$tests | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-sensitivities.csv
$tests | Format-Table -AutoSize
