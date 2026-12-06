$ErrorActionPreference = 'Stop'

# USD millions. Raw sources: NIKE FY2026 10-K and August 2026 / November 2025 10-Qs.
# Nominal Treasury 10-year par 2026-11-30, Damodaran adjusted payout ERP 2026-11-01.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]1485.908829
$segmentNames = @('North America','EMEA','Greater China','APLA','Global Brand Divisions','Converse','Corporate')
$fy26 = @(20511,12572,5847,6243,49,1174,2)
$fy26H1 = @(10653,6723,2935,3157,18,666,-5)
$fy26Q2 = @(5633,3392,1423,1667,9,300,3)
$fy27Q1 = @(5127,3176,1180,1463,6,263,-2)
$fy27Q1OperatingIncome = [decimal]888
$cashSecuritiesFiled = [decimal]8368
$financialDebtFiled = [decimal]7893
$dividendPayableFiled = [decimal]618
$bookEquityFiled = [decimal]15220
$arFiled = [decimal]5242
$inventoryFiled = [decimal]7846
$tradeCurrentAssetsFiled = $arFiled + $inventoryFiled + [decimal]2217
$apFiled = [decimal]3420
$incomeTaxesPayableFiled = [decimal]178
$otherAccrualsFiled = [decimal]5338 - $dividendPayableFiled
$tradeCurrentLiabsFiled = $apFiled + $incomeTaxesPayableFiled + $otherAccrualsFiled
$ppAndEFiled = [decimal]4887
$otherOperatingAssetsFiled = [decimal]2947 + 240 + 259 + 5788
$otherOperatingLiabsFiled = [decimal]473 + 2706 + 2566
$ltmRevenue = [decimal]45891
$minimumOperatingCash = [decimal]2000
$trappedCash = [decimal]0

# November 2026 cutoff bridge: common across outcomes because period already elapsed.
# Prior comparable quarter cash flow = H1 $801m less Q1 $222m. Use $500m, net of
# expected Q2 restructuring cash; prior Q2 cash capex = $400m less $207m.
$q2Volume = @(-0.065,-0.075,-0.26,-0.055,0,-0.24)
$q2Price = [decimal]-0.015
$q2Corporate = [decimal]-2
$q2Gross = [decimal]0.403
$q2Demand = [decimal]0.108
$q2Overhead = [decimal]0.235
$q2Pace = [decimal]70
$q2Cfo = [decimal]500
$q2Capex = [decimal]210
$q2Da = [decimal]185
$q2TradeWcIncrease = [decimal]265
$q2OtherNetChange = [decimal]0
$q2DebtRepayment = [decimal]1000
$q2PaidDividend = [decimal]613
$remainingPriorDividendPayable = $dividendPayableFiled - $q2PaidDividend
$sixMonthCorporate = [decimal]0
$sbcShare = [decimal]0.015
$preFadeYear = 5
$taxCreditSchedule = @(0,1,1,1,1,0,0,0,0,0)

# Tax and persistence benchmarks. Deckers amounts as filed in USD thousands.
$nikeTaxBenchmark = @{ CashTax=1270; TransitionTax=268; AuditPayments=260; Pretax=3900 }
$deckersBenchmark = @{ EBIT=1262903; IncomeTax=302285; Pretax=1326356; EquityFY26=2499638; EquityFY25=2513013 }

# FY27 H2 and FY28 H1: gross margin, demand creation, overhead before Pace, cash Pace.
# Price/mix applies to the first six segment rows. Corporate is a fixed FX residual.
# Growth vectors that follow apply to years 2-10 in that order.
$cases = [ordered]@{
 A = @{
  Name='Broad Brand Recovery'; P=[decimal]0.35; G=[decimal]0.03; MoatR=[decimal]0.16; Credits=40
  Stub27Vol=@(-0.045,-0.055,-0.24,-0.035,0,-0.21); Stub27Price=-0.013; Stub27Costs=@(0.416,0.105,0.261,190)
  Stub28Vol=@(0.02,-0.018,-0.10,-0.005,0,-0.12); Stub28Price=0.002; Stub28Costs=@(0.426,0.106,0.261,80)
  Volume=@(
   ,@(0.022,0.037,0.043,0.045,0.041,0.033,0.028,0.024,0.022)
   ,@(0.010,0.038,0.042,0.044,0.040,0.034,0.029,0.024,0.022)
   ,@(-0.020,0.031,0.055,0.065,0.058,0.047,0.036,0.030,0.023)
   ,@(0.025,0.038,0.046,0.046,0.041,0.035,0.031,0.028,0.024)
   ,@(0.000,0.015,0.020,0.020,0.020,0.018,0.017,0.016,0.015)
   ,@(-0.08,0.010,0.028,0.035,0.030,0.027,0.022,0.018,0.015)
  )
  Price=@(0.003,0.008,0.010,0.010,0.010,0.009,0.008,0.008,0.008)
  Gross=@(0.432,0.445,0.453,0.458,0.461,0.460,0.458,0.457,0.455)
  Demand=@(0.107,0.106,0.105,0.104,0.103,0.102,0.102,0.101,0.101)
  Overhead=@(0.257,0.248,0.237,0.229,0.228,0.229,0.231,0.233,0.234)
  Pace=@(230,150,100,50,0,0,0,0,0)
  CapExEarly=@(0.0175,0.019,0.021,0.023,0.024)
  DA=@(0.0160,0.0162,0.0163,0.0161,0.0158,0.0157,0.0156,0.0155,0.0154,0.0153)
  Wc=@(0.169,0.160,0.153,0.149,0.146,0.144,0.143,0.142,0.141,0.140)
  Other=@(0.0011,0.0013,0.0015,0.0015,0.0014,0.0013,0.0013,0.0013,0.0013,0.0013)
  Tax=@(0.222,0.222,0.222,0.222,0.232,0.242,0.242,0.242,0.242,0.242)
  Interest=@(0.035,0.036,0.037,0.047,0.049,0.050,0.051,0.052,0.053,0.054)
 }
 B = @{
  Name='Performance-Led Portfolio'; P=[decimal]0.45; G=[decimal]0.025; MoatR=[decimal]0.125; Credits=25
  Stub27Vol=@(-0.054,-0.064,-0.26,-0.042,0,-0.23); Stub27Price=-0.016; Stub27Costs=@(0.411,0.105,0.262,205)
  Stub28Vol=@(-0.017,-0.038,-0.15,-0.016,0,-0.14); Stub28Price=-0.002; Stub28Costs=@(0.417,0.107,0.265,95)
  Volume=@(
   ,@(0.000,0.014,0.025,0.028,0.027,0.024,0.022,0.020,0.019)
   ,@(-0.018,-0.003,0.014,0.021,0.023,0.022,0.020,0.018,0.018)
   ,@(-0.058,-0.019,-0.004,0.011,0.017,0.020,0.020,0.019,0.018)
   ,@(0.012,0.024,0.032,0.030,0.028,0.026,0.024,0.022,0.020)
   ,@(0.000,0.010,0.012,0.015,0.015,0.015,0.013,0.012,0.012)
   ,@(-0.08,-0.030,-0.010,0.000,0.010,0.014,0.014,0.013,0.013)
  )
  Price=@(-0.002,0.002,0.005,0.006,0.007,0.007,0.007,0.006,0.006)
  Gross=@(0.422,0.428,0.434,0.437,0.439,0.439,0.438,0.437,0.436)
  Demand=@(0.108,0.107,0.106,0.105,0.104,0.104,0.103,0.103,0.103)
  Overhead=@(0.263,0.258,0.251,0.248,0.246,0.246,0.247,0.248,0.249)
  Pace=@(235,180,110,70,0,0,0,0,0)
  CapExEarly=@(0.0165,0.017,0.018,0.019,0.020)
  DA=@(0.0161,0.0161,0.0160,0.0157,0.0154,0.0152,0.0150,0.0149,0.0148,0.0147)
  Wc=@(0.172,0.171,0.165,0.160,0.157,0.155,0.154,0.153,0.152,0.152)
  Other=@(0.0009,0.0010,0.0011,0.0012,0.0012,0.0012,0.0012,0.0012,0.0012,0.0012)
  Tax=@(0.224,0.224,0.224,0.224,0.234,0.244,0.244,0.244,0.244,0.244)
  Interest=@(0.036,0.037,0.038,0.049,0.051,0.052,0.053,0.054,0.055,0.057)
 }
 C = @{
  Name='Shelf Space Erosion'; P=[decimal]0.15; G=[decimal]0.02; MoatR=$null; Credits=10
  Stub27Vol=@(-0.068,-0.084,-0.29,-0.058,0,-0.26); Stub27Price=-0.020; Stub27Costs=@(0.403,0.105,0.266,245)
  Stub28Vol=@(-0.043,-0.06,-0.19,-0.043,-0.02,-0.18); Stub28Price=-0.008; Stub28Costs=@(0.395,0.105,0.260,115)
  Volume=@(
   ,@(-0.035,-0.025,-0.018,-0.009,-0.003,0.004,0.009,0.012,0.013)
   ,@(-0.051,-0.037,-0.024,-0.011,-0.005,0.002,0.008,0.011,0.012)
   ,@(-0.11,-0.070,-0.040,-0.022,-0.010,0.000,0.004,0.006,0.010)
   ,@(-0.025,-0.018,-0.010,-0.005,0.003,0.009,0.012,0.014,0.015)
   ,@(-0.02,-0.01,0.000,0.000,0.003,0.003,0.004,0.005,0.006)
   ,@(-0.12,-0.09,-0.05,-0.025,-0.010,0.000,0.003,0.006,0.010)
  )
  Price=@(-0.012,-0.010,-0.006,0.000,0.003,0.004,0.005,0.006,0.006)
  Gross=@(0.388,0.387,0.390,0.395,0.397,0.399,0.401,0.402,0.402)
  Demand=@(0.104,0.103,0.102,0.100,0.099,0.098,0.098,0.097,0.097)
  Overhead=@(0.256,0.255,0.253,0.253,0.252,0.253,0.255,0.257,0.258)
  Pace=@(250,190,120,65,0,0,0,0,0)
  CapExEarly=@(0.015,0.0135,0.0125,0.013,0.014)
  DA=@(0.0165,0.0163,0.0159,0.0155,0.0150,0.0146,0.0143,0.0141,0.0140,0.0139)
  Wc=@(0.185,0.193,0.193,0.187,0.180,0.175,0.170,0.166,0.164,0.162)
  Other=@(0.0009,0.0008,0.0007,0.0006,0.0006,0.0006,0.0006,0.0006,0.0006,0.0006)
  Tax=@(0.235,0.235,0.235,0.235,0.245,0.255,0.255,0.255,0.255,0.255)
  Interest=@(0.038,0.040,0.043,0.055,0.058,0.060,0.062,0.063,0.064,0.065)
 }
}

# D, middle-case resolution, using filed asset and claim pools with distressed judgments.
$distress = @{
 P=[decimal]0.05; Year=4; Cash=[decimal]1200; ARRecovery=[decimal]0.75
 InventoryRecovery=[decimal]0.45; FixturesRecovery=[decimal]0.45; OtherAssets=[decimal]500
 IP=[decimal]5000; LeaseClaims=[decimal]900; OtherClaims=[decimal]1300; Admin=[decimal]650
}

if (([decimal]0.1 * [decimal]0.1) -ne [decimal]0.01) { throw 'Decimal check failed.' }
$r = $treasury + $erp
$cashRatio = $minimumOperatingCash / $ltmRevenue
$filedWC = $tradeCurrentAssetsFiled - $tradeCurrentLiabsFiled
$filedOther = $otherOperatingAssetsFiled - $otherOperatingLiabsFiled
$filedIC = $minimumOperatingCash + $filedWC + $ppAndEFiled + $filedOther
$filedExcess = $cashSecuritiesFiled - $minimumOperatingCash - $trappedCash
if ($filedIC -ne ($financialDebtFiled + $bookEquityFiled + $dividendPayableFiled - $filedExcess - $trappedCash)) {
 throw 'Filed operating capital does not reconcile.'
}
$L = $financialDebtFiled / $filedIC
$openCashSecurities = $cashSecuritiesFiled + $q2Cfo - $q2Capex - $q2PaidDividend - $q2DebtRepayment
$excess = $openCashSecurities - $minimumOperatingCash - $trappedCash - $remainingPriorDividendPayable
$openingWC = $filedWC + $minimumOperatingCash + $q2TradeWcIncrease
$openingPPE = $ppAndEFiled + $q2Capex - $q2Da
$openingOther = $filedOther + $q2OtherNetChange
$openingDebt = $financialDebtFiled - $q2DebtRepayment
$openingEquity = $openingWC + $openingPPE + $openingOther - $openingDebt

function Sum-Amounts($amounts) {
 $sum = [decimal]0
 foreach ($amount in $amounts) { $sum += [decimal]$amount }
 $sum
}

function Grow-Segments($base, $volume, [decimal]$price, [decimal]$corporate) {
 for ($index = 0; $index -lt 6; $index++) {
  [decimal]$base[$index] * (1 + [decimal]$volume[$index]) * (1 + $price)
 }
 $corporate
}

$fy26H2 = for ($j = 0; $j -lt 7; $j++) { [decimal]$fy26[$j] - [decimal]$fy26H1[$j] }
$cutoffQ2 = @(Grow-Segments $fy26Q2 $q2Volume $q2Price $q2Corporate)
$fy27H1 = for ($j = 0; $j -lt 7; $j++) { [decimal]$fy27Q1[$j] + $cutoffQ2[$j] }
$cutoffQ2Revenue = Sum-Amounts $cutoffQ2
$cutoffQ2Op = $cutoffQ2Revenue * ($q2Gross - $q2Demand - $q2Overhead)
$lastYearRevenue = Sum-Amounts $fy26
$fy27H1Revenue = Sum-Amounts $fy27H1
$fy27H1Op = $fy27Q1OperatingIncome + $cutoffQ2Op

function Run-Scenario($id, $c, [decimal]$rate, [bool]$noBorrow, [bool]$freeze) {
 $g = [decimal]$c.G
 if ($rate -le $g) { throw 'Discount rate must exceed growth.' }
 $terminalR = $rate
 if ($null -ne $c.MoatR) { $terminalR = [decimal]$c.MoatR }
 $debtShare = $L
 if ($noBorrow) { $debtShare = [decimal]0 }
 $h227 = @(Grow-Segments $fy26H2 $c.Stub27Vol ([decimal]$c.Stub27Price) $sixMonthCorporate)
 $h128 = @(Grow-Segments $fy27H1 $c.Stub28Vol ([decimal]$c.Stub28Price) $sixMonthCorporate)
 $h227Sales = Sum-Amounts $h227
 $h128Sales = Sum-Amounts $h128
 $h227Adjusted = $h227Sales * ([decimal]$c.Stub27Costs[0] - [decimal]$c.Stub27Costs[1] - [decimal]$c.Stub27Costs[2])
 $fy27Sales = $fy27H1Revenue + $h227Sales
 $fy27AdjMargin = ($fy27H1Op + $h227Adjusted) / $fy27Sales
 $h128Adjusted = $h128Sales * ([decimal]$c.Stub28Costs[0] - [decimal]$c.Stub28Costs[1] - [decimal]$c.Stub28Costs[2])
 $seg = for ($j = 0; $j -lt 7; $j++) { $h227[$j] + $h128[$j] }
 $stubCosts = for ($j = 0; $j -lt 3; $j++) {
  ([decimal]$c.Stub27Costs[$j] * $h227Sales + [decimal]$c.Stub28Costs[$j] * $h128Sales) / ($h227Sales + $h128Sales)
 }
 $stubPace = [decimal]$c.Stub27Costs[3] + [decimal]$c.Stub28Costs[3]
 $stableMargin = [decimal]$c.Gross[8] - [decimal]$c.Demand[8] - [decimal]$c.Overhead[8]
 $stableCashWc = [decimal]$c.Wc[9] + $cashRatio
 # Base capex reaches a sustainable ratio that funds the stipulated terminal
 # reinvestment. Sensitivity rate changes leave explicit forecasts untouched.
 $baseTerminalR = $r
 if ($null -ne $c.MoatR) { $baseTerminalR = [decimal]$c.MoatR }
 $stableCapex = [decimal]$c.DA[9] + $g / $baseTerminalR * $stableMargin * (1 - [decimal]$c.Tax[9]) -
  $g / (1 + $g) * $stableCashWc - [decimal]$c.Other[9]
 $prevRevenue = $null
 $preFadePaceRate = [decimal]0
 $wc = $openingWC
 $ppe = $openingPPE
 $otherAssetsNet = $openingOther
 $debt = $openingDebt
 $equity = $openingEquity
 $factor = [decimal]1
 $pvCash = [decimal]0
 $rows = for ($year = 1; $year -le 10; $year++) {
  $i = $year - 1
  $ratiosIndex = $i
  if ($freeze -and $year -gt $preFadeYear) { $ratiosIndex = $preFadeYear - 1 }
  if ($year -eq 1) {
   $gross = $stubCosts[0]
   $demand = $stubCosts[1]
   $overhead = $stubCosts[2]
   $pace = $stubPace
  } else {
   $volume = @(foreach ($segment in $c.Volume) { $segment[$i - 1] })
   if ($null -eq $seg -or $volume.Count -ne 6) { throw "Missing segment inputs for ${id} year $year. Prior segment count: $($seg.Count). Driver count: $($volume.Count)." }
   $seg = @(Grow-Segments $seg $volume ([decimal]$c.Price[$i - 1]) $sixMonthCorporate)
   $gross = [decimal]$c.Gross[$ratiosIndex - 1]
   $demand = [decimal]$c.Demand[$ratiosIndex - 1]
   $overhead = [decimal]$c.Overhead[$ratiosIndex - 1]
   $pace = [decimal]$c.Pace[$i - 1]
  }
  $revenue = Sum-Amounts $seg
  if ($year -eq $preFadeYear) { $preFadePaceRate = $pace / $revenue }
  if ($freeze -and $year -gt $preFadeYear) { $overhead += $preFadePaceRate }
  $growth = $null
  if ($null -ne $prevRevenue) { $growth = $revenue / $prevRevenue - 1 }
  $grossProfit = $revenue * $gross
  $demandSpend = $revenue * $demand
  $overheadSpend = $revenue * $overhead
  $ebit = $grossProfit - $demandSpend - $overheadSpend - $pace
  $interest = $debt * [decimal]$c.Interest[$i]
  $pretax = $ebit - $interest
  $credit = [decimal]$c.Credits / 4 * [decimal]$taxCreditSchedule[$i]
  $tax = [math]::Max([decimal]0, $pretax * [decimal]$c.Tax[$i] - $credit)
  $ni = $pretax - $tax
  $da = $revenue * [decimal]$c.DA[$ratiosIndex]
  if ($ratiosIndex -lt $preFadeYear) {
   $capexRate = [decimal]$c.CapExEarly[$ratiosIndex]
  } else {
   $openingCapexRate = [decimal]$c.CapExEarly[$preFadeYear - 1]
   $capexRate = $openingCapexRate + ($stableCapex - $openingCapexRate) * ($year - $preFadeYear) / (10 - $preFadeYear)
  }
  $capex = $revenue * $capexRate
  $operatingCash = $revenue * $cashRatio
  $wcRate = [decimal]$c.Wc[$ratiosIndex]
  $tradeWC = $revenue * $wcRate
  $closingWC = $tradeWC + $operatingCash
  $workingInvestment = $closingWC - $wc
  $otherInvestment = $revenue * [decimal]$c.Other[$i]
  $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
  $borrow = $netInvestment * $debtShare
  $ownerCash = $ni - $netInvestment + $borrow
  $ppe += $capex - $da
  $otherAssetsNet += $otherInvestment
  $debt += $borrow
  $equity += $ni - $ownerCash
  $wc = $closingWC
  $capital = $wc + $ppe + $otherAssetsNet
  $balanceCheck = $capital - ($debt + $equity)
  if ([math]::Abs($balanceCheck) -gt [decimal]0.000001) { throw "Operating balance sheet fails for ${id} year $year." }
  $factor *= 1 + $rate
  $periodPv = $ownerCash / $factor
  $pvCash += $periodPv
  $prevRevenue = $revenue
  [pscustomobject]@{
   ID=$id; Year=$year; Ending=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
   NorthAmerica=$seg[0]; EMEA=$seg[1]; China=$seg[2]; APLA=$seg[3]; GBD=$seg[4]; Converse=$seg[5]; Corporate=$seg[6]
   Revenue=$revenue; Growth=$growth; Gross=$gross; Demand=$demand; Overhead=$overhead
   GrossProfit=$grossProfit; DemandSpend=$demandSpend; OverheadSpend=$overheadSpend; Pace=$pace
   EBIT=$ebit; Margin=$ebit/$revenue; SBC=$sbcShare*$revenue; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni
   DA=$da; Capex=$capex; CapexRate=$capexRate; WcInvestment=$workingInvestment
   OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrow=$borrow; OwnerCF=$ownerCash; PV=$periodPv
   TradeWC=$tradeWC; OperatingCash=$operatingCash; PPE=$ppe; OtherNet=$otherAssetsNet; Capital=$capital
   Debt=$debt; Equity=$equity; BalanceCheck=$balanceCheck
  }
 }
 $last = $rows[-1]
 $rev11 = $last.Revenue * (1 + $g)
 $ebit11 = ($last.Gross - $last.Demand - $last.Overhead) * $rev11
 $tax11 = [decimal]$c.Tax[9]
 $nopat11 = $ebit11 * (1 - $tax11)
 $interest11 = $debt * [decimal]$c.Interest[9]
 $ni11 = ($ebit11 - $interest11) * (1 - $tax11)
 $net11 = ($g / $terminalR) * $nopat11
 $borrow11 = $net11 * $debtShare
 $owner11 = $ni11 - $net11 + $borrow11
 $tv = $owner11 / ($rate - $g)
 $tvPv = $tv / $factor
 $unfloored = ($pvCash + $tvPv + $excess) / $shares
 $terminalDA = $rev11 * ($last.DA / $last.Revenue)
 $terminalCapex = $rev11 * $last.CapexRate
 $terminalWC = ($last.TradeWC + $last.OperatingCash) * $g
 $terminalOther = $net11 - ($terminalCapex - $terminalDA + $terminalWC)
 if (-not $freeze -and $rate -eq $r -and [math]::Abs($terminalOther - $rev11 * [decimal]$c.Other[9]) -gt [decimal]0.000001) {
  throw "Stable ratios fail for $id."
 }
 [pscustomobject]@{
  ID=$id; Name=$c.Name; P=$c.P; Rows=$rows; P1H2FY27=$h227Sales; P1H1FY28=$h128Sales
  H2FY27Adjusted=$h227Adjusted; H1FY28Adjusted=$h128Adjusted; FY27Sales=$fy27Sales
  FY27Change=$fy27Sales/$lastYearRevenue-1; FY27AdjMargin=$fy27AdjMargin
  FY27OperatingIncome=$fy27H1Op+$h227Adjusted-$q2Pace-[decimal]$c.Stub27Costs[3]
  P1H2Segments=$h227; P1H1Segments=$h128
  G=$g; R=$terminalR; Retention=$g/$terminalR; Rev11=$rev11; EBIT11=$ebit11; NOPAT11=$nopat11
  Interest11=$interest11; NI11=$ni11; Net11=$net11; Borrow11=$borrow11; Owner11=$owner11
  TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther
  TV=$tv; TVPV=$tvPv; PVCash=$pvCash; EquityValue=$pvCash+$tvPv+$excess
  MinimumInterestCoverage=($rows | ForEach-Object { $_.EBIT / $_.Interest } | Measure-Object -Minimum).Minimum
  MaximumClosingDebt=($rows | Measure-Object -Property Debt -Maximum).Maximum
  Unfloored=$unfloored; PerShare=[math]::Max([decimal]0,$unfloored)
 }
}

$base = [ordered]@{}
$sensitivity = foreach ($id in $cases.Keys) {
 $scenario = $cases[$id]
 $base[$id] = Run-Scenario $id $scenario $r $false $false
 [pscustomobject]@{
  ID=$id; LowRate=(Run-Scenario $id $scenario ($r-[decimal]0.01) $false $false).PerShare
  HighRate=(Run-Scenario $id $scenario ($r+[decimal]0.01) $false $false).PerShare
  NoNewDebt=(Run-Scenario $id $scenario $r $true $false).PerShare
  FrozenPreFade=(Run-Scenario $id $scenario $r $false $true).PerShare
 }
}
$dAssets = $distress.Cash + $distress.ARRecovery * $arFiled + $distress.InventoryRecovery * $inventoryFiled +
 $distress.FixturesRecovery * $ppAndEFiled + $distress.OtherAssets + $distress.IP
$dClaims = $financialDebtFiled + $apFiled + $otherAccrualsFiled + $incomeTaxesPayableFiled +
 $distress.LeaseClaims + $distress.OtherClaims + $distress.Admin
$dResidual = $dAssets - $dClaims
$dBreakEvenIP = $distress.IP - $dResidual
$dFactor = [decimal]1
for ($j=0; $j -lt $distress.Year; $j++) { $dFactor *= 1 + $r }
$dUnfloored = $dResidual / $dFactor / $shares
$dPerShare = [math]::Max([decimal]0,$dUnfloored)
$probSum = [decimal]$distress.P
$weighted = [decimal]$distress.P * $dPerShare
foreach ($outcome in $base.Values) {
 $probSum += [decimal]$outcome.P
 $weighted += [decimal]$outcome.P * $outcome.PerShare
}
if ($probSum -ne 1) { throw 'Probability total is not one.' }
$normalizedCashTaxRate = ([decimal]$nikeTaxBenchmark.CashTax - $nikeTaxBenchmark.TransitionTax - $nikeTaxBenchmark.AuditPayments) / $nikeTaxBenchmark.Pretax
$peerNopat = [decimal]$deckersBenchmark.EBIT * (1 - [decimal]$deckersBenchmark.IncomeTax / $deckersBenchmark.Pretax)
$peerAvgEquity = ([decimal]$deckersBenchmark.EquityFY26 + $deckersBenchmark.EquityFY25) / 2
$peerReturn = $peerNopat / $peerAvgEquity

[pscustomobject]@{
 Rate=$r; Shares=$shares; FiledIC=$filedIC; DebtShare=$L; FiledExcess=$filedExcess
 Excess=$excess; OpenCashSecurities=$openCashSecurities; RemainingPriorDividendPayable=$remainingPriorDividendPayable
 OpenWc=$openingWC; OpenPpe=$openingPPE
 OpenOther=$openingOther; OpenDebt=$openingDebt; OpenEquity=$openingEquity; CutoffQ2Sales=$cutoffQ2Revenue
 CutoffQ2AdjustedOp=$cutoffQ2Op; CutoffQ2OperatingIncome=$cutoffQ2Op-$q2Pace; F27H1Sales=$fy27H1Revenue
 MinimumOpCashRate=$cashRatio; DAssets=$dAssets; DClaims=$dClaims; DResidual=$dResidual
 DUnfloored=$dUnfloored; DPerShare=$dPerShare; D_IP_BreakEven=$dBreakEvenIP
 FY26AdjustedCashTaxRate=$normalizedCashTaxRate; DeckersNOPATToAverageBookEquity=$peerReturn
 ProbabilitySum=$probSum; WeightedPerShare=$weighted
} | Format-List
$cutoffQ2 -join ', '
foreach ($outcome in $base.Values) {
 $outcome | Select-Object * -ExcludeProperty Rows | Format-List
 foreach ($view in @(
  @('Year','NorthAmerica','EMEA','China','APLA','GBD','Converse','Corporate','Revenue','Growth'),
  @('Year','Gross','Demand','Overhead','Pace','EBIT','Margin','SBC','Interest','Pretax','Tax','NI'),
  @('Year','DA','Capex','WcInvestment','OtherInvestment','NetInvestment','Borrow','OwnerCF','PV'),
  @('Year','TradeWC','OperatingCash','PPE','OtherNet','Capital','Debt','Equity','BalanceCheck')
 )) {
  ($outcome.Rows | Select-Object $view | ConvertTo-Csv -NoTypeInformation) -replace '"',''
 }
}
$sensitivity | Format-Table -AutoSize
