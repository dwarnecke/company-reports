$ErrorActionPreference = 'Stop'

# Filing data in USD millions. Periods: FY26, August 2026, August 2025.
# Nike FY2026 10-K pp. 55 and 58 and August 2026 10-Q pp. 1 and 4.
$reported = [ordered]@{
 Revenue = @(46398,11213,11720); Gross = @(19911,4798,4943)
 Demand = @(4754,1252,1188); Overhead = @(11360,2658,2828)
 NetIncome = @(3108,712,727); DA = @(747,193,190); Capex = @(684,199,207)
 SBC = @(715,158,185); ReceivablesCF = @(-1207,695,-215)
 InventoryCF = @(-31,-312,-610); OtherAssetsCF = @(519,-10,-165)
 OtherLiabilitiesCF = @(-959,-1219,93); CFO = @(2868,135,222)
 OtherInvestingCF = @(-65,0,0)
}
# Nike FY26 10-K Note 15, Nov. 2025 10-Q Note 10, Aug. 2026 10-Q Note 10.
$year26 = @(20511,12572,5847,6243,49,1174,2)
$half26 = @(10653,6723,2935,3157,18,666,-5)
$holiday26 = @(5633,3392,1423,1667,9,300,3)
$quarter27 = @(5127,3176,1180,1463,6,263,-2)
$quarter2Volume = @(-0.065,-0.075,-0.26,-0.055,0,-0.24)
$quarter2Asp = [decimal]-0.015
$priorNovemberCfoHalf = [decimal]801
$priorNovemberCapexHalf = [decimal]400
$q2AfterTaxCfo = [decimal]500
$q2CashCapex = [decimal]210
$q2DA = [decimal]185
$q2Severance = [decimal]70
$q2TradeIncrease = [decimal]265
$bondRepayment = [decimal]1000

# Independent August 31 balances, Form 10-Q pp. 3-4 and Note 2.
$cashPlusInvestments = [decimal]6903 + 1465
$faceInAccounts = [decimal]2000 + 5893
$filedEquity = [decimal]15220
$tradeAssets = [decimal]5242 + 7846 + 2217
$tradeLiabilities = [decimal]3420 + 5338 + 178
$netLeaseAndOther = [decimal]2947 + 259 + 240 + 5788 - 473 - 2706 - 2566
$fixedAssets = [decimal]4887
$dividendLiability = [decimal]618
$quarterDistribution = [decimal]613
$reserve = [decimal]2000
$treasury10Year = [decimal]0.0493
$adjustedPayoutERP = [decimal]0.0441
$shareCount = ([decimal]281387752 + [decimal]1203921077) / [decimal]1000000 + [decimal]0.6
$weight = [ordered]@{ A=[decimal]0.35; B=[decimal]0.45; C=[decimal]0.15; D=[decimal]0.05 }
$existingValue = @{ A=[decimal]38.238813897328182934606224877; B=[decimal]22.151132342559188426802022022; C=[decimal]10.092148713235360744593596532; D=[decimal]0 }
$nikePerformanceRevenue = [decimal]16000
$deckOperatingIncome = [decimal]1262903
$deckTaxes = [decimal]302285
$deckPretax = [decimal]1326356
$deckEquity = @([decimal]2499638,[decimal]2513013)
$distressAssetValues = @(1200,([decimal]0.75*5242),([decimal]0.45*7846),([decimal]0.45*4887),500,5000)
$distressClaims = @(7893,3420,4720,178,900,1300,650)

# Load the model's literal scenario driver data only. No model functions or
# valuation outputs are evaluated. The audit cross-checks these against the
# assumption tables in 03-model.md and reconstructs the calculations below.
$prior = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$parsed = [System.Management.Automation.Language.Parser]::ParseFile($prior, [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Model driver file could not be parsed.' }
$driver = $parsed.EndBlock.Statements | Where-Object {
 $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -eq '$cases'
}
if ($null -eq $driver -or $driver.Count -ne 1) { throw 'Expected a single literal driver assignment.' }
$scenarios = & ([scriptblock]::Create($driver.Right.Extent.Text))

if ([decimal]0.09 * [decimal]0.20 -ne [decimal]0.018) { throw 'Decimal control failed.' }
function Add-Decimal($numbers) {
 $total = [decimal]0
 foreach ($number in $numbers) { $total = $total + [decimal]$number }
 $total
}
function Compound([decimal]$amount, [decimal]$unit, [decimal]$price) {
 $amount + $amount * $unit + $amount * $price + $amount * $unit * $price
}
function Discount([decimal]$rate, [int]$number) {
 $multiple = [decimal]1
 for ($n=0; $n -lt $number; $n++) { $multiple = $multiple * (1 + $rate) }
 $multiple
}

$annualized = [ordered]@{}
foreach ($field in $reported.Keys) {
 $annualized[$field] = [decimal]$reported[$field][0]+$reported[$field][1]-$reported[$field][2]
}
$annualized.EBIT = $annualized.Gross - $annualized.Demand - $annualized.Overhead
$annualized.WcInvestment = -(Add-Decimal @($annualized.ReceivablesCF,$annualized.InventoryCF,$annualized.OtherAssetsCF,$annualized.OtherLiabilitiesCF))
$annualized.AfterCapex = $annualized.CFO - $annualized.Capex
$annualized.ReportedMargin = $annualized.EBIT / $annualized.Revenue
$annualized.Nov25QuarterCfo = $priorNovemberCfoHalf - 222
$annualized.Nov25QuarterCapex = $priorNovemberCapexHalf - 207
$annualized.Aug26QuarterEbit = [decimal]$reported.Gross[1]-$reported.Demand[1]-$reported.Overhead[1]
$annualized.Aug26QuarterMargin = $annualized.Aug26QuarterEbit / $reported.Revenue[1]

$r = $treasury10Year + $adjustedPayoutERP
$augustTrade = $tradeAssets - $tradeLiabilities + $dividendLiability
$augustOperatingCapital = $reserve + $augustTrade + $fixedAssets + $netLeaseAndOther
$augustExcess = $cashPlusInvestments - $reserve
if ($augustOperatingCapital + $augustExcess -ne $faceInAccounts + $filedEquity + $dividendLiability) {
 throw 'The filed capital bridge did not balance.'
}
$debtShare = $faceInAccounts / $augustOperatingCapital
$cashToSales = $reserve / $annualized.Revenue
$cutoffCashGross = $cashPlusInvestments + $q2AfterTaxCfo - $q2CashCapex - $bondRepayment - $quarterDistribution
$remainingDistributionLiability = $dividendLiability - $quarterDistribution
$cutoffExcessNet = $cutoffCashGross - $reserve - $remainingDistributionLiability
$initialCurrentCapital = $reserve + $augustTrade + $q2TradeIncrease
$initialPPe = $fixedAssets + $q2CashCapex - $q2DA
$initialCapital = $initialCurrentCapital + $initialPPe + $netLeaseAndOther
$initialDebt = $faceInAccounts - $bondRepayment
$h127 = [decimal[]]::new(7)
$nov27 = [decimal[]]::new(7)
for ($sector=0; $sector -lt 6; $sector++) {
 $nov27[$sector] = Compound $holiday26[$sector] $quarter2Volume[$sector] $quarter2Asp
}
$nov27[6] = -2
for ($sector=0; $sector -lt 7; $sector++) { $h127[$sector] = $nov27[$sector] + $quarter27[$sector] }
$h127Total = Add-Decimal $h127
$nov27Total = Add-Decimal $nov27
$nov27Adjusted = $nov27Total * ([decimal]0.403 - [decimal]0.108 - [decimal]0.235)

function Rebuild($code, [decimal]$rate, [bool]$constantDebt, [bool]$undoFade) {
 $d = $scenarios[$code]
 $g = [decimal]$d.G
 $investmentReturn = $rate
 $baseInvestmentReturn = $r
 if ($null -ne $d.MoatR) {
  $investmentReturn = [decimal]$d.MoatR
  $baseInvestmentReturn = $investmentReturn
 }
 $l = $debtShare
 if ($constantDebt) { $l = [decimal]0 }
 $turnover = [decimal[]]::new(6)
 $stubIncome = [decimal[]]::new(2)
 $stubSales = [decimal[]]::new(2)
 for ($sector=0; $sector -lt 6; $sector++) {
  $decMay = Compound ($year26[$sector] - $half26[$sector]) $d.Stub27Vol[$sector] $d.Stub27Price
  $junNov = Compound $h127[$sector] $d.Stub28Vol[$sector] $d.Stub28Price
  $turnover[$sector] = $decMay + $junNov
  $stubSales[0] += $decMay
  $stubSales[1] += $junNov
  $stubIncome[0] += $decMay * ([decimal]$d.Stub27Costs[0] - [decimal]$d.Stub27Costs[1] - [decimal]$d.Stub27Costs[2])
  $stubIncome[1] += $junNov * ([decimal]$d.Stub28Costs[0] - [decimal]$d.Stub28Costs[1] - [decimal]$d.Stub28Costs[2])
 }
 $fiscalSales = $h127Total + $stubSales[0]
 $fiscalOpAdj = $annualized.Aug26QuarterEbit + $nov27Adjusted + $stubIncome[0]
 $prePaceMarginP1 = ($stubIncome[0]+$stubIncome[1])/($stubSales[0]+$stubSales[1])
 $steadyOperatingRate = [decimal]$d.Gross[8] - [decimal]$d.Demand[8] - [decimal]$d.Overhead[8]
 $steadyTax = [decimal]$d.Tax[9]
 $terminalWcRatio = [decimal]$d.Wc[9] + $cashToSales
 # Solve proportionate stable capex using $1 of period-10 revenue.
 $targetInvestment = (1+$g) * $steadyOperatingRate * (1-$steadyTax) * $g / $baseInvestmentReturn
 $stableCapexRate = ($targetInvestment - $g*$terminalWcRatio) / (1+$g) + [decimal]$d.DA[9] - [decimal]$d.Other[9]
 $beginCapital = $initialCapital
 $currentCapital = $initialCurrentCapital
 $fixedCapital = $initialPPe
 $otherCapital = $netLeaseAndOther
 $startDebt = $initialDebt
 $equity = $beginCapital - $startDebt
 $ratioAtFive = [decimal]0
 $sumPV = [decimal]0
 $largestBalanceGap = [decimal]0
 $priorSales = $null
 $periods = foreach ($p in 1..10) {
  $i = $p-1
  if ($p -gt 1) {
   for ($sector=0; $sector -lt 6; $sector++) {
    $turnover[$sector] = Compound $turnover[$sector] $d.Volume[$sector][$p-2] $d.Price[$p-2]
   }
  }
  $sales = Add-Decimal $turnover
  $ratioYear = $i
  $growth = $null
  if ($null -ne $priorSales) { $growth = ($sales - $priorSales) / $priorSales }
  $priorSales = $sales
  if ($undoFade -and $p -gt 5) { $ratioYear = 4 }
  if ($p -eq 1) {
   $operating = $stubIncome[0] + $stubIncome[1] - [decimal]$d.Stub27Costs[3] - [decimal]$d.Stub28Costs[3]
  } elseif ($undoFade -and $p -gt 5) {
   $operating = $ratioAtFive * $sales
  } else {
   $operating = $sales * ([decimal]$d.Gross[$p-2] - [decimal]$d.Demand[$p-2] - [decimal]$d.Overhead[$p-2]) - [decimal]$d.Pace[$p-2]
  }
  if ($p -eq 5) { $ratioAtFive = $operating / $sales }
  $capexRate = [decimal]$d.CapExEarly[[math]::Min(4,$i)]
  if ($p -gt 5 -and -not $undoFade) {
   $capexRate = ((10-$p)*[decimal]$d.CapExEarly[4] + ($p-5)*$stableCapexRate) / 5
  }
  $endingPPe = $fixedCapital + $sales * ($capexRate - [decimal]$d.DA[$ratioYear])
  $endingWC = $sales * ([decimal]$d.Wc[$ratioYear] + $cashToSales)
  $endingOther = $otherCapital + $sales * [decimal]$d.Other[$i]
  $endingCapital = $endingPPe + $endingWC + $endingOther
  $invest = $endingCapital - $beginCapital
  $endingDebt = $startDebt + $l * $invest
  $interest = $startDebt * [decimal]$d.Interest[$i]
  $taxCredit = [decimal]0
  if ($p -ge 2 -and $p -le 5) { $taxCredit = [decimal]$d.Credits / 4 }
  $pbt = $operating - $interest
  $income = $pbt - [math]::Max([decimal]0, $pbt*[decimal]$d.Tax[$i] - $taxCredit)
  $ownerFlow = $income - ($endingPPe-$fixedCapital) - ($endingWC-$currentCapital) -
   ($endingOther-$otherCapital) + ($endingDebt-$startDebt)
  $equity += $income - $ownerFlow
  $largestBalanceGap = [math]::Max($largestBalanceGap, [math]::Abs($endingCapital - $equity - $endingDebt))
  $sumPV += $ownerFlow / (Discount $rate $p)
  [pscustomobject]@{ Period=$p; Sales=$sales; Growth=$growth; Ebit=$operating; Owner=$ownerFlow
   Capital=$endingCapital; WC=$endingWC; Debt=$endingDebt; Equity=$equity; Investment=$invest }
  $beginCapital = $endingCapital
  $currentCapital = $endingWC
  $fixedCapital = $endingPPe
  $otherCapital = $endingOther
  $startDebt = $endingDebt
 }
 if ($largestBalanceGap -gt [decimal]0.000001) { throw "Audit balance gap for $code." }
 $last = $periods[-1]
 $opMargin10 = $last.Ebit / $last.Sales
 $rev11 = $last.Sales + $g*$last.Sales
 $nopat11 = $opMargin10*$rev11*(1-$steadyTax)
 $interestRate11 = [decimal]$d.Interest[9]
 $terminalIncome = $nopat11 - $last.Debt*$interestRate11*(1-$steadyTax)
 $terminalInvestment = $nopat11 / $investmentReturn * $g
 $newDebt = $terminalInvestment*$l
 $terminalFlow = $terminalIncome - $terminalInvestment + $newDebt
 $disc10 = Discount $rate 10
 $terminalPV = $terminalFlow / (($rate-$g)*$disc10)
 $value = ($sumPV+$terminalPV+$cutoffExcessNet)/$shareCount
 $endCapex = $stableCapexRate
 $endDa = [decimal]$d.DA[9]
 if ($undoFade) {
  $endCapex = [decimal]$d.CapExEarly[4]
  $endDa = [decimal]$d.DA[4]
 }
 $retainedOther = $terminalInvestment - (($endCapex-$endDa)*$rev11 + $last.WC*$g)
 $p11InvestmentWithOriginalOther = ($endCapex-$endDa)*$rev11 + $last.WC*$g + [decimal]$d.Other[9]*$rev11
 if (-not $undoFade -and $rate -eq $r -and [math]::Abs($p11InvestmentWithOriginalOther - $terminalInvestment) -gt [decimal]0.000001) { throw "Audit terminal investment gap for $code." }
 # Diagnostic for perpetually rolling opening debt, independent of required Gordon convention.
 $transitionImpact = -$interestRate11*(1-$steadyTax)*($newDebt-$g*$last.Debt) / ($rate*($rate-$g)*$disc10*$shareCount)
 $grossP1 = ($stubSales[0]*[decimal]$d.Stub27Costs[0]+$stubSales[1]*[decimal]$d.Stub28Costs[0])/$periods[0].Sales
 $demandP1 = ($stubSales[0]*[decimal]$d.Stub27Costs[1]+$stubSales[1]*[decimal]$d.Stub28Costs[1])/$periods[0].Sales
 $overheadP1 = $grossP1-$demandP1-$prePaceMarginP1
 [pscustomobject]@{
  ID=$code; R=$investmentReturn; G=$g; RevenueFY27=$fiscalSales; FY27YoY=$fiscalSales/46398-1
  FY27AdjMargin=$fiscalOpAdj/$fiscalSales; P1Revenue=$periods[0].Sales; P1Ebit=$periods[0].Ebit
  P1OwnerCash=$periods[0].Owner; P1Margin=$periods[0].Ebit/$periods[0].Sales
  GrowthP10=$last.Growth; MarginP10=$opMargin10; NetInvestmentP10=$last.Investment
  CapitalP10=$last.Capital; DebtP10=$last.Debt; Nopat11=$nopat11; NetInvest11=$terminalInvestment
  DebtIssued11=$newDebt; Interest11=$last.Debt*$interestRate11; Owner11=$terminalFlow
  PvOwner=$sumPV; TerminalPV=$terminalPV; Value=[math]::Max([decimal]0,$value); Unfloored=$value
  TerminalFinancingTransitionPerShare=$transitionImpact; BaseStableCapex=$stableCapexRate
  TerminalOther=$retainedOther; BalanceGap=$largestBalanceGap
  P1ToP10VolumeEbit=($last.Sales-$periods[0].Sales)*$prePaceMarginP1
  P1ToP10GrossRateEbit=([decimal]$d.Gross[8]-$grossP1)*$last.Sales
  P1ToP10DemandRateEbit=($demandP1-[decimal]$d.Demand[8])*$last.Sales
  P1ToP10OverheadRateEbit=($overheadP1-[decimal]$d.Overhead[8])*$last.Sales
  P1ToP10PaceEbit=[decimal]$d.Stub27Costs[3]+[decimal]$d.Stub28Costs[3]
  IncrementalEbitMargin=($last.Ebit-$periods[0].Ebit)/($last.Sales-$periods[0].Sales)
  Periods=$periods
 }
}

$tables = [ordered]@{}
$stresses = foreach ($code in @('A','B','C')) {
 $tables[$code] = Rebuild $code $r $false $false
 $low = Rebuild $code ($r-[decimal]0.01) $false $false
 $high = Rebuild $code ($r+[decimal]0.01) $false $false
 $noDebt = Rebuild $code $r $true $false
 $freeze = Rebuild $code $r $false $true
 [pscustomobject]@{ ID=$code; Low=$low.Value; High=$high.Value; NoNewDebt=$noDebt.Value; Freeze=$freeze.Value
  FreezeTerminalOther=$freeze.TerminalOther }
}
$distressedUnfloored = ((Add-Decimal $distressAssetValues) - (Add-Decimal $distressClaims)) / (Discount $r 4) / $shareCount
$distressedValue = [math]::Max([decimal]0,$distressedUnfloored)
$probabilityTotal = Add-Decimal $weight.Values
if ($probabilityTotal -ne [decimal]1) { throw 'Probability total failed.' }
$weighted = $weight.D * $distressedValue
$expected = $weight.D * $existingValue.D
foreach ($code in $tables.Keys) {
 $weighted += $weight[$code] * $tables[$code].Value
 $expected += $weight[$code] * $existingValue[$code]
}
$deckBenchmark = $deckOperatingIncome*(1-$deckTaxes/$deckPretax) / ((Add-Decimal $deckEquity)/2)
$performanceShare = $nikePerformanceRevenue / $reported.Revenue[0]
$requiredReturnInPerformance = $r + ($tables.B.R-$r)/$performanceShare
$annualized | Format-Table -AutoSize
[pscustomobject]@{
 Rate=$r; Shares=$shareCount; L=$debtShare; OperatingCapitalAugust=$augustOperatingCapital
 CutoffGrossCash=$cutoffCashGross; CutoffRetainedDividendLiability=$remainingDistributionLiability
 CutoffExcessNet=$cutoffExcessNet; CutoffDebt=$initialDebt
 EstimatedQ2Revenue=$nov27Total; EstimatedQ2OperatingIncome=$nov27Adjusted-$q2Severance
 DistressUnfloored=$distressedUnfloored; DistressFloored=$distressedValue
 ProbabilityTotal=$probabilityTotal; OriginalWeighted=$expected; RecomputedWeighted=$weighted
 DeckersNopatOnAverageEquity=$deckBenchmark; NikePerformanceShareOfFY26Sales=$performanceShare
 BRequiredReturnIfPerformanceInvestmentShareEqualsSalesShare=$requiredReturnInPerformance
} | Format-List
foreach ($result in $tables.Values) {
 $result | Select-Object * -ExcludeProperty Periods | Format-List
 ($result.Periods | ConvertTo-Csv -NoTypeInformation) -replace '"',''
}
$stresses | Format-List
