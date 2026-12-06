# Independent NBIS refutation. Amounts in USD billions except the historical input ledger (USD millions).
# Read only literal forecast-driver vectors from stage 03. Never run its valuation or consume its schedules.
$ErrorActionPreference = 'Stop'
$sourcePath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
[decimal]$riskless = 0.0493
[decimal]$premium = 0.0441
[decimal]$discount = $riskless + $premium
[decimal]$taxRate = 0.24
[decimal]$leakage = 0.003
[decimal]$small = 0.000000001
$weights = [ordered]@{ A=0.30d; B=0.10d; C=0.40d; D=0.15d; E=0.05d }
$inheritedDisplayed = [ordered]@{ A=252.78d; B=151.47d; C=0d; D=0d; E=0d }
# FY25, 9M25, 9M26. Annual Form 20-F and Q3 interim operations and cash-flow statements.
$history = [ordered]@{
  Sales=@(529.8d,302.1d,1962.1d); EBIT=@(-611.7d,-361.7d,-253.5d)
  TotalNI=@(82.5d,351.3d,393.3d); ContinuingNI=@(9.8d,278.6d,393.3d)
  DA=@(417.9d,223.3d,826.4d); Capex=@(4066.0d,2010.0d,15430.7d)
  SBC=@(83.2d,58.3d,196.5d); OperatingCash=@(401.9d,-432.4d,4231.1d)
  ProductDevelopment=@(177.3d,124.2d,377.0d)
  Acquisitions=@(0d,0d,251.6d); DeveloperAdvances=@(0d,0d,348.6d)
  StrategicHoldings=@(92.7d,92.7d,0d); DeferredRevenueFlow=@(1565.8d,-0.7d,7829.0d)
}
$wcAnnual = @(-714.6d,-17.8d,-29d,1565.8d,-339.2d,-101.8d)
$wcNinePrior = @(-81.8d,-5.9d,-54.4d,-0.7d,-172.3d,-109.0d)
$wcNineCurrent = @(-3333.9d,-119d,-116.4d,7829d,-842.3d,-32.8d)
# Separate transcription from Note 12 and the original issuance disclosures.
# Last year outstanding at opening, redemption carrying principal, original principal, coupon.
$tranches = @(
  @(1,0.028d,0.028d,0.075d),
  @(3,0.105d,0.0875d,0.020d),
  @(4,3.795d,3.45d,0.005d),
  @(4,1.8184d,1.59375d,0.010d),
  @(4,0.7303d,0.7303d,0.064d),
  @(5,3.105d,2.5875d,0.0125d),
  @(5,0.1094d,0.0875d,0.030d),
  @(6,1.8184d,1.59375d,0.0275d),
  @(7,2.1d,1.75d,0.02625d),
  @(8,2.875d,2.3d,0.045d)
)
$expectedRatios = 6
$impairedPlant = 2.50d
# Case bridge assumptions, separately transcribed from the stage 03 document.
$fyGuideSales = 3.0d
$fyGuideCapex = 27.0d
$q4December = 0.45d
$janNovSales = 0.86d
$janNovCapex = 0.90d
$decSalesStreams = @(0.005d,0.040d,0.003d,0.004d)
$fyMinorSegments = @(0.030d,0.050d)
$bridgeNI = -0.22d
$bridgeDA = 0.31d
$quarterSbc = 0.0587d
$elapsedQuarterMonths = 2d
$bridgeTrade = 0.45d
$bridgeAdvance = 1.40d
$bridgeDeveloper = 0.2306d
$principalPaid = 0.0215d
$dealFeeCost = 0.35d
$partnerDA = 0.01d
$initialNol = 0.45d
$annualNolLimit = 0.50d
$lossNolShare = 0.40d
$maxNol = 1.50d
$minCash = 1.50d

if ([decimal]::Round(100d / (1.10d * 1.10d),4) -ne 82.6446d) { throw 'Decimal check failed.' }

function Add-Decimal($amounts) {
  [decimal]$sum = 0
  foreach ($amount in $amounts) { $sum += [decimal]$amount }
  $sum
}
function Format-Amounts($items) {
  @($items | ForEach-Object { ([decimal]$_).ToString('0.000000',[cultureinfo]::InvariantCulture) }) -join ' '
}
if ((Add-Decimal $weights.Values) -ne 1d) { throw 'Inherited weights do not sum to one.' }
$ttm = @{}
foreach ($name in $history.Keys) {
  $three = $history[$name]
  $ttm[$name] = $three[2] + $three[0] - $three[1]
  "TTM $name " + (Format-Amounts @($ttm[$name]))
}
$ttm.WC = -(Add-Decimal $wcAnnual) + (Add-Decimal $wcNinePrior) - (Add-Decimal $wcNineCurrent)
"TTM WC " + (Format-Amounts @($ttm.WC, ($ttm.WC+$ttm.DeferredRevenueFlow), ($ttm.OperatingCash-$ttm.Capex)))

# Operating-net-asset construction uses an independent equity-side cross-check.
$assets = 38.7441d
$liabilities = 26.4449d
$bookDebt = 0.1875d+14.0033d
$sepCash = 7.4256d
$private = 1.5177d+0.0837d+0.0025d
$safe = 0.1771d
$minority = 0.001d
$exCashSep = $sepCash - $minCash
$capSep = $assets - $liabilities + $bookDebt + $safe - $exCashSep - $private
$loanShare = $bookDebt / $capSep
$advSep = 1.4455d+7.9637d
$plantSep = 19.3419d+0.0819d+0.6057d
$restricted = 1.2155d
$leaseNet = 2.1343d-0.1127d-1.7688d
$fixed = $minCash+$restricted+$leaseNet
$otherSep = 0.3486d
$tradeSep = $capSep - $fixed - $plantSep - $otherSep + $advSep
$q4Sales = $fyGuideSales - $history.Sales[2]/1000d
$q4Capex = $fyGuideCapex - $history.Capex[2]/1000d
$pastCapex = $q4Capex * (1d-$q4December)
$opening = @{
  Plant=$plantSep+$pastCapex-$bridgeDA; Other=$otherSep+$bridgeDeveloper
  Current=$tradeSep+$bridgeTrade; Advances=$advSep+$bridgeAdvance
  Debt=(Add-Decimal ($tranches | ForEach-Object { $_[1] }))
}
$novCash = $sepCash + $bridgeNI + $bridgeDA - $pastCapex - $bridgeTrade + $bridgeAdvance - $bridgeDeveloper - $principalPaid
$excess = $novCash - $minCash + $private - $safe - $minority
$opening.Capital = $opening.Plant + $opening.Other + $opening.Current - $opening.Advances + $fixed
$opening.Equity = $opening.Capital - $opening.Debt
$shares = (259597352d+33305053d+21065936d+5493478d+6735333d)/1000000d
$estimatedBridgeSbc = $quarterSbc*$elapsedQuarterMonths/3d
$bridgeValuePerShare = $estimatedBridgeSbc*1000d/$shares
"CONSTANTS r, L, shares, IC Sep, capital Nov, equity Nov, excess, cash Nov " +
  (Format-Amounts @($discount,$loanShare,$shares,$capSep,$opening.Capital,$opening.Equity,$excess,$novCash))
"CASH-RECONCILIATION noncash SBC, revised Nov cash, revised excess assets, going-concern per-share increment " +
  (Format-Amounts @($estimatedBridgeSbc, ($novCash+$estimatedBridgeSbc), ($excess+$estimatedBridgeSbc), $bridgeValuePerShare))
$historicalIC = 4.5940d + 4.1277d + 0.1027d - (3.6781d - 0.75d) - 0.8477d
"ROIC reported FY25, recurring ex one-offs FY25, reported TTM " +
  (Format-Amounts @((-0.6117d/$historicalIC), ((-0.6117d+0.0457d)/$historicalIC), (($ttm.EBIT/1000d)/$capSep)))

$tokens = $null
$errors = $null
$syntax = [System.Management.Automation.Language.Parser]::ParseFile($sourcePath,[ref]$tokens,[ref]$errors)
if ($errors.Count) { throw 'Could not read literal driver definitions.' }
$literalNames = @('cases','avrideSales','tripleSales','avrideMargin','tripleMargin')
$drivers = @{}
foreach ($statement in $syntax.EndBlock.Statements) {
  if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and
      $statement.Left -is [System.Management.Automation.Language.VariableExpressionAst]) {
    $name = $statement.Left.VariablePath.UserPath
    if ($literalNames -contains $name) {
      $expression = $statement.Right.Extent.Text
      if ($expression -match '[$;]|\b(function|throw|foreach)\b') {
        # Semicolons between pairs of literal hashtable entries are expected.
        if ($expression -match '\$|\b(function|throw|foreach)\b') { throw 'A driver includes executable dependencies.' }
      }
      $drivers[$name] = [scriptblock]::Create($expression).InvokeReturnAsIs()
    }
  }
}
if ($drivers.Count -ne $literalNames.Count) { throw 'Missing assumption vectors.' }

function Construct-Operations([string]$id) {
  $s = $drivers.cases[$id]
  for ($p=1; $p -le 10; $p++) {
    $i=$p-1
    if ($p -eq 1) {
      $fees = $decSalesStreams[0] + $s.FyPartner*$janNovSales
      $setup = $decSalesStreams[1] + $s.FyEnable*$janNovSales
      $av = $decSalesStreams[2] + $fyMinorSegments[0]*$janNovSales
      $tt = $decSalesStreams[3] + $fyMinorSegments[1]*$janNovSales
      $sum = $q4Sales*$q4December + $s.FySales*$janNovSales
      $fleet = $sum-$fees-$setup-$av-$tt
      $advances = $opening.Advances + $s.P1Advances-$s.P1AdvEarned
      $capex = $q4Capex*$q4December+$s.FyCapex*$janNovCapex
    } else {
      $j=$p-2
      $fees = $s.PartnerMW[$j]*$s.Fee[$j]/1000d
      $setup = $s.Enable[$j]
      $av = $drivers.avrideSales[$j]*$s.MinorScale
      $tt = $drivers.tripleSales[$j]*$s.MinorScale
      $fleet = $s.MW[$j]*$s.Yield[$j]/1000d
      $sum = $fleet+$fees+$setup+$av+$tt
      if ($p -eq 10) { $advances = $priorAdvances*$sum/$priorSales; $capex=0d }
      else { $advances=$s.Def[$j]; $capex=$s.Capex[$j] }
    }
    $cloud=$fleet+$fees+$setup
    $service=$fleet*$s.OwnedCost[$i]+$fees*$s.PartnerCost+$setup*$dealFeeCost
    $expense = @($service, ($cloud*$s.Rd[$i]), ($cloud*$s.Sga[$i]), ($cloud*$s.Sbc[$i]))
    $da=$fleet*$s.Da[$i]+$fees*$partnerDA
    $smallEbit=$av*$drivers.avrideMargin[$i]+$tt*$drivers.tripleMargin[$i]
    $ebit=$cloud-(Add-Decimal $expense)-$da+$smallEbit
    $other=$s.OtherSteady*$sum
    if ($p -lt 10) { $other=$s.Other[$i] }
    $priorAdvances=$advances
    $priorSales=$sum
    @{
      Sales=$sum; Fleet=$fleet; Fees=$fees; Setup=$setup; Avride=$av; Triple=$tt
      Service=$expense[0]; RD=$expense[1]; SGA=$expense[2]; SBC=$expense[3]
      MinorEbit=$smallEbit; EBIT=$ebit; DA=$da; Capex=$capex
      Other=$other; Trade=$sum*$s.Trade[$i]; Advances=$advances
    }
  }
}

function Get-ExactTerminal([decimal]$valuationRate, [decimal]$g, [decimal]$sales11,
  [decimal]$ebit11, [decimal]$investment, [decimal]$advance, [decimal]$debt, [decimal]$coupon) {
  $growthDebt = $advance/$g
  $growingInterest = $growthDebt*$coupon
  $levelInterest = ($debt-$growthDebt)*$coupon
  $taxFloor = $sales11*$leakage
  $extraTaxAtGrowthRate = ($ebit11-$growingInterest)*$taxRate-$taxFloor
  $taxOnLevelInterest = $levelInterest*$taxRate
  $taxPv = $taxFloor/($valuationRate-$g)
  $scale = 1d
  $denominator = 1d
  if ($extraTaxAtGrowthRate -gt 0d) {
    while ($extraTaxAtGrowthRate*$scale -lt $taxOnLevelInterest) {
      $scale *= 1d+$g
      $denominator *= 1d+$valuationRate
    }
    $taxPv += ($extraTaxAtGrowthRate*$scale/($valuationRate-$g)-$taxOnLevelInterest/$valuationRate)/$denominator
  } elseif ($extraTaxAtGrowthRate -lt 0d) {
    while ($extraTaxAtGrowthRate*$scale -gt $taxOnLevelInterest) {
      $denominator *= 1d+$valuationRate
      $taxPv += ($extraTaxAtGrowthRate*$scale-$taxOnLevelInterest)/$denominator
      $scale *= 1d+$g
    }
  } else {
    $taxPv += [math]::Max(0d,-$taxOnLevelInterest)/$valuationRate
  }
  $exact = ($ebit11-$growingInterest-$investment+$advance)/($valuationRate-$g)-$levelInterest/$valuationRate-$taxPv
  [decimal]$sum = 0
  $denominator = 1d
  $scale = 1d
  for ($checkYear=1; $checkYear -le 600; $checkYear++) {
    $profit = $ebit11*$scale-$debt*$coupon
    $tax = [math]::Max($taxFloor*$scale, $profit*$taxRate)
    $denominator *= 1d+$valuationRate
    $sum += ($profit-$tax-($investment-$advance)*$scale)/$denominator
    $debt += $advance*$scale
    $scale *= 1d+$g
  }
  if ([math]::Abs($sum-$exact) -gt 0.0000001d) { throw 'Explicit terminal cash flows differ from the series formula.' }
  $exact
}

function Get-Reconstruction([string]$id, [decimal]$valuationRate, [bool]$noBorrow,
  [bool]$fixedRatios, [bool]$alignCapex, [bool]$gatePartner, [bool]$separateTerminalDebt=$false) {
  $s = $drivers.cases[$id]
  $operations = @(Construct-Operations $id)
  $g = $s.G
  $growthFactor = 1d+$g
  $normalR = $s.R
  $caseR = $s.R
  if ($s.R -eq 0d -or ($gatePartner -and $id -eq 'B')) {
    $normalR = $discount
    $caseR = $valuationRate
  }
  $steadyNopat = $operations[9].EBIT*(1d-$taxRate)
  $maxMatureDebt = $loanShare*$steadyNopat*$growthFactor/$normalR
  $initial = $opening.Clone()
  $last = $initial
  $frozen = $operations[$expectedRatios-1]
  $grossCalls=0d
  $pv=0d
  $df=1d
  $pool=$initialNol
  $peakDebt=0d
  $periods = for ($i=0; $i -lt 10; $i++) {
    $row = $operations[$i].Clone()
    $year=$i+1
    if ($fixedRatios -and $year -gt $expectedRatios) {
      $scaling=$row.Sales/$frozen.Sales
      foreach ($line in @('EBIT','DA','Capex','Trade','Advances')) { $row[$line]=$frozen[$line]*$scaling }
    }
    $changeWC = ($row.Trade-$row.Advances)-($last.Current-$last.Advances)
    if ($year -eq 10 -and -not $fixedRatios) {
      $replacementWC = $changeWC
      if ($alignCapex) {
        $replacementWC = ($row.Trade-$row.Advances)*$g/$growthFactor
      }
      $row.Capex = $row.DA + $g/$normalR*($row.EBIT*(1d-$taxRate))-$row.Other-$replacementWC
    }
    $retirements=0d
    $legacy=0d
    $openingInterest=0d
    foreach ($t in $tranches) {
      if ($t[0] -ge $year) {
        $legacy += $t[1]
        $openingInterest += $t[2]*$t[3]
        if ($t[0] -eq $year) { $retirements += $t[1] }
      }
    }
    $interest = $openingInterest + ($last.Debt-$legacy)*$s.NewRate
    $income = $row.EBIT-$interest
    $taxShield = [math]::Min($pool,[math]::Max(0d,$income)*$annualNolLimit)
    $pool = [math]::Min($maxNol,$pool-$taxShield+[math]::Max(0d,-$income)*$lossNolShare)
    $tax=[math]::Max($leakage*$row.Sales,($income-$taxShield)*$taxRate)
    $ni=$income-$tax

    $netInvestment=$row.Capex-$row.DA+$changeWC+$row.Other
    $newDebt=$loanShare*$netInvestment
    if ($i -lt $s.LoanCaps.Count) { $newDebt = [math]::Min($newDebt,$s.LoanCaps[$i]) }
    if ($year -gt 5) {
      $maturityFraction = (10d-$year)/5d
      $ceiling = $maturityFraction*$peakDebt+(1d-$maturityFraction)*$maxMatureDebt
      $newDebt=[math]::Min($newDebt,$ceiling-$last.Debt)
    }
    $newDebt = [math]::Max($newDebt,$legacy-$retirements-$last.Debt)
    if ($noBorrow) { $newDebt=[math]::Min(0d,$newDebt) }
    $cf=$ni+$row.DA-$row.Capex-$changeWC-$row.Other+$newDebt
    $grossCalls += [math]::Max(0d,-$cf)
    $df *= 1d+$valuationRate
    $pv += $cf/$df

    $writeOff=0d
    if ($id -eq 'D' -and $year -eq 2) { $writeOff=$impairedPlant }
    $close = @{
      Plant=$last.Plant+$row.Capex-$row.DA-$writeOff; Other=$last.Other+$row.Other
      Current=$row.Trade; Advances=$row.Advances; Debt=$last.Debt+$newDebt
      Equity=$last.Equity+$ni-$writeOff-$cf
    }
    $close.Capital=$close.Plant+$close.Other+$close.Current-$close.Advances+$fixed
    if ([math]::Abs($close.Capital - $close.Debt - $close.Equity) -gt $small) {
      throw "$id balance failed in year $year"
    }
    if ([math]::Abs(($close.Capital-$last.Capital)-$netInvestment+$writeOff) -gt $small) {
      throw "$id net assets roll failed in year $year"
    }
    if ($year -eq 5) { $peakDebt=$close.Debt }
    $row += @{ Period=$year; Interest=$interest; Tax=$tax; NI=$ni; DF=$df; WC=$changeWC
      Borrow=$newDebt; Cash=$cf; Closing=$close; NOL=$pool }
    $last=$close
    $row
  }
  $lastPeriod=$periods[-1]
  $sales11=$lastPeriod.Sales*$growthFactor
  $ebit11=$lastPeriod.EBIT*$growthFactor
  $nopat11=$ebit11*(1d-$taxRate)
  $wc11=($lastPeriod.Trade-$lastPeriod.Advances)*$g
  $allocation11=$s.OtherSteady*$sales11
  $investment11=$nopat11*$g/$caseR
  if ($fixedRatios) { $investment11=($lastPeriod.Capex-$lastPeriod.DA)*$growthFactor+$wc11+$allocation11 }
  $capex11=$investment11+$lastPeriod.DA*$growthFactor-$wc11-$allocation11
  $netLoan11=$loanShare*$investment11
  if ($noBorrow) { $netLoan11=[math]::Min(0d,$netLoan11) }
  $interest11=$last.Debt*$s.NewRate
  $pretax11=$ebit11-$interest11
  $tax11=[math]::Max($sales11*$leakage,$pretax11*$taxRate)
  $owner11=$pretax11-$tax11-$investment11+$netLoan11
  $terminal=$owner11/($valuationRate-$g)
  $deviation=$last.Debt-$netLoan11/$g
  if ($separateTerminalDebt) {
    $terminal = Get-ExactTerminal $valuationRate $g $sales11 $ebit11 $investment11 $netLoan11 $last.Debt $s.NewRate
  }
  $pvTerminal=$terminal/$df
  $raw=($pv+$pvTerminal+$excess)*1000d/$shares
  if ($alignCapex -and -not $fixedRatios -and $valuationRate -eq $discount) {
    if ([math]::Abs($capex11-$lastPeriod.Capex*$growthFactor) -gt $small) { throw 'Constant capex ratio check failed.' }
    if ([math]::Abs($investment11 - $nopat11*$g/$caseR) -gt $small) { throw 'Terminal investment check failed.' }
  }
  @{
    Periods=$periods; Raw=$raw; Value=[math]::Max(0d,$raw); TV=$terminal; PVTV=$pvTerminal
    PVCash=$pv; Calls=$grossCalls; R=$caseR; g=$g; NOPAT11=$nopat11
    Sales11=$sales11; Interest11=$interest11; NetInvestment11=$investment11; Owner11=$owner11
    Capex11=$capex11; DebtDeviation=$deviation; Advance11=$netLoan11; ModeledDebt=$last.Debt
  }
}

$recoveries=0.80d*$novCash+0.55d*(19.3419d-12.5004d)+0.30d*(12.5004d+$pastCapex)+0.40d*4.0399d+0.60d*$private
$claims=$bookDebt-$principalPaid+0.70d+$opening.Advances*0.45d+1.50d+$safe
$residual=$recoveries-$claims
$rawE=$residual/(1d+$discount)*1000d/$shares
$revisedRecoveries=$recoveries+0.80d*$estimatedBridgeSbc
$revisedRawE=($revisedRecoveries-$claims)/(1d+$discount)*1000d/$shares
"DISTRESS assets, claims, residual, raw per share, revised assets, revised raw per share " +
  (Format-Amounts @($recoveries,$claims,$residual,$rawE,$revisedRecoveries,$revisedRawE))
$baseWeighted = 0d
$alignmentWeighted = 0d
$correctionWeighted = 0d
$finalWeighted = 0d
foreach ($id in $drivers.cases.Keys) {
  $base=Get-Reconstruction $id $discount $false $false $false $false
  if ([decimal]::Round($base.Value,2) -ne $inheritedDisplayed[$id]) {
    throw "$id does not reproduce stage 03 rounded value."
  }
  $aligned=Get-Reconstruction $id $discount $false $false $true $false $true
  $changed=Get-Reconstruction $id $discount $false $false $true $true $true
  $baseWeighted += $weights[$id]*$base.Value
  $alignmentWeighted += $weights[$id]*$aligned.Value
  $correctionWeighted += $weights[$id]*$changed.Value
  $finalRaw = $changed.Raw+$bridgeValuePerShare
  $finalValue = [math]::Max(0d,$finalRaw)
  $finalWeighted += $weights[$id]*$finalValue
  "VALUE $id reported-rebuilt, raw, aligned, gated, final, final-raw, PVcash, PVterminal, calls " +
    (Format-Amounts @($base.Value,$base.Raw,$aligned.Value,$changed.Value,$finalValue,$finalRaw,$changed.PVCash,$changed.PVTV,$changed.Calls))
  "TERMINAL $id baseline capex10, baseline capex11, corrected capex10, corrected capex11, R, g, NOPAT, invest, debt, net loan, CF, TV " +
    (Format-Amounts @($base.Periods[-1].Capex,$base.Capex11,$changed.Periods[-1].Capex,$changed.Capex11,$changed.R,$changed.g,$changed.NOPAT11,$changed.NetInvestment11,$changed.ModeledDebt,$changed.Advance11,$changed.Owner11,$changed.TV))
  "PERIOD-ONE $id sales, EBIT, interest, NI, capex, WC, other, debt, owner " +
    (Format-Amounts @($changed.Periods[0].Sales,$changed.Periods[0].EBIT,$changed.Periods[0].Interest,$changed.Periods[0].NI,$changed.Periods[0].Capex,$changed.Periods[0].WC,$changed.Periods[0].Other,$changed.Periods[0].Borrow,$changed.Periods[0].Cash))
  $sixth=$changed.Periods[5]
  $tenth=$changed.Periods[9]
  "INCREMENTAL $id EBIT per added revenue P6 to P10, P1 to P10, P10 to P11 " +
    (Format-Amounts @(
      (($tenth.EBIT-$sixth.EBIT)/($tenth.Sales-$sixth.Sales)),
      (($tenth.EBIT-$changed.Periods[0].EBIT)/($tenth.Sales-$changed.Periods[0].Sales)),
      ($tenth.EBIT/$tenth.Sales)
    ))
  $priorSens = @(
    (Get-Reconstruction $id ($discount-0.01d) $false $false $false $false),
    (Get-Reconstruction $id ($discount+0.01d) $false $false $false $false),
    (Get-Reconstruction $id $discount $true $false $false $false),
    (Get-Reconstruction $id $discount $false $true $false $false)
  )
  "BASE-SENS $id raw " + (Format-Amounts ($priorSens | ForEach-Object { $_.Raw }))
  $sensitivity = @(
    (Get-Reconstruction $id ($discount-0.01d) $false $false $true $true $true),
    (Get-Reconstruction $id ($discount+0.01d) $false $false $true $true $true),
    (Get-Reconstruction $id $discount $true $false $true $true $true),
    (Get-Reconstruction $id $discount $false $true $true $true $true)
  )
  "CORRECTED-SENS $id raw " + (Format-Amounts ($sensitivity | ForEach-Object { $_.Raw+$bridgeValuePerShare }))
  "DEBT-DRIFT $id sensitivities opening debt less implied balanced debt " +
    (Format-Amounts ($sensitivity | ForEach-Object { $_.DebtDeviation }))
  "FADE $id year6 margin, capex/sales, DA/sales, ex-advance WC/sales, advances/sales, terminal invest " +
    (Format-Amounts @(
      ($changed.Periods[5].EBIT/$changed.Periods[5].Sales),
      ($changed.Periods[5].Capex/$changed.Periods[5].Sales),
      ($changed.Periods[5].DA/$changed.Periods[5].Sales),
      ($changed.Periods[5].Trade/$changed.Periods[5].Sales),
      ($changed.Periods[5].Advances/$changed.Periods[5].Sales),
      $sensitivity[3].NetInvestment11
    ))
  'YEAR Sales EBIT Interest Tax NI DA Capex WC Other Borrow Owner DF ClosingCapital Debt Equity'
  foreach ($year in $changed.Periods) {
    "$id $($year.Period) " + (Format-Amounts @(
      $year.Sales,$year.EBIT,$year.Interest,$year.Tax,$year.NI,$year.DA,$year.Capex,$year.WC,
      $year.Other,$year.Borrow,$year.Cash,$year.DF,$year.Closing.Capital,$year.Closing.Debt,$year.Closing.Equity
    ))
  }
}
"WEIGHTED inherited, capex aligned, gated, final, signed capex, gate, cash changes " +
  (Format-Amounts @($baseWeighted,$alignmentWeighted,$correctionWeighted,$finalWeighted,
    ($alignmentWeighted-$baseWeighted),($correctionWeighted-$alignmentWeighted),($finalWeighted-$correctionWeighted)))

