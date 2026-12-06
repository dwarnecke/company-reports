$ErrorActionPreference = 'Stop'

# Quantinuum reported USD thousands transcribed as USD millions. Compare with
# 424B4 F-7, F-9 and Q3 10-Q pp. 4, 6. Rows are FY25, FY24, 9M26 and 9M25.
$history = @(
    @(30.931,-199.295,-192.561,29.775,65.077,0,10,-160.273,165.421,12.682,2.900),
    @(22.979,-152.754,-144.071,32.225,13.982,.363,0,-120.910,122.242,10.025,.700),
    @(22.285,-764.992,-850.964,27.868,64.705,484.699,0,-229.912,519.433,23.807,111.815),
    @(23.908,-133.841,-139.442,22.442,61.021,0,0,-96.859,117.822,5.415,9.900)
)
$currentChanges = @(
    @(-.258,-.098,-6.762,-5.431,1.155,0,11.746),
    @(-3.773,-.469,-9.306,-5.140,-.002,-.086,.631),
    @(1.804,.224,-20.836,4.864,-1.126,0,12.481),
    @(1.769,.424,-1.064,5.718,.076,0,7.052)
)
$otherChanges = @(@(5.773,-1.161,.585),@(0,-.399,0),@(4.330,-16.100,-.253),@(4.330,.926,.084))
$cashSep = [decimal]1936.114
$cashJuneCFO = [decimal]129.085
$cashJuneCapex = [decimal]39.177
$daJune = [decimal]18.460
$reportedAssets = [decimal]3084.876
$reportedCurrentLiabs = [decimal]79.953
$longLeaseLiab = [decimal]29.137
$otherLongLiab = [decimal]0.605
$licenseCurrent = [decimal]4.607
$licenseLong = [decimal]55.345
$interestAccrued = [decimal]3.974
$reserve = [decimal]100
$goodwill = [decimal]771.506
$rou = [decimal]30.171
$grossLeaseLiab = [decimal]2.858 + $longLeaseLiab
$sepFixed = [decimal]162.598 + [decimal]101.027
$legacyPayments = @([decimal]5.774,[decimal]5.772)
$legacyOpening = [decimal]11.546
$novA = [decimal]45555575
$novB = [decimal]220260482
$commerce = [decimal]2369528
$legacyRsu = [decimal]189452
$ipoRsu = [decimal]5584728
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$loanRate = [decimal]0.09
$corePaySales = [decimal]0.12
$corePayCosts = [decimal]0.14
$revenueCashNeed = [decimal]0.06
$q4GuidanceMid = [decimal]32.5
$subleaseQ4 = [decimal]0.216
$subleaseFY27 = [decimal]0.4
$accessWeightDecember = [decimal]0.75
$lossTaxFloor = [decimal]0.25
$taxUS = [decimal]0.24
$taxUK = [decimal]0.25
$initialUKLoss = [decimal]54.546 * [decimal]0.90 / $taxUK
$parentShare = [decimal]0.16
$usOffsetPct = [decimal]0.80
$ukOffsetPct = [decimal]0.50
$ukGroupAllowanceGBP = [decimal]5
$ecbUSD = [decimal]1.0894
$ecbGBP = [decimal]0.83490
$publishedValues = @(12.8354,0,3.1443,4.6447,.0160)
$testDiscountStep = [decimal]0.10

# Input assumptions transcribed from the model narrative driver grids and
# cost/reinvestment inputs, not from its computed income, balance or DCF fields.
# Amount inputs are typed as decimals upon use in the independent engine.
$path = [ordered]@{
    W1 = @{
        p=.15; g=.03; uk=.20; reportedR=.15; expectedBase=12.8354
        deliveries=@(1,2,4,8,15,25,38,49,53,54); price=@(16,20,23,25,25,24,23,22,21,21)
        seats=@(125,200,330,550,880,1260,1680,2050,2260,2360); yield=@(.43,.55,.65,.8,.95,1.05,1.08,1.08,1.08,1.085)
        research=@(18,25,40,65,90,125,155,175,190,195)
        hwGP=@(-2,5,12,18,23,27,29,31,32,33); accessGP=@(37,46,54,60,64,67,69,70,70,70); resGP=@(25,30,33,36,37,38,39,40,40,40)
        rd=@(328,366,426,490,555,615,670,700,720,735); sale=@(55,68,81,107,150,204,267,329,365,385); ga=@(68,69,82,99,119,146,161,172,178,183)
        cap=@(122,165,230,310,415,500,520,500,480,474); dep=@(42,60,82,112,155,210,268,320,350,380); other=@(10,20,30,45,50,45,40,38,36,35)
        core=@(15,16,15,14,13,13,12,12,12,12); min=@(100,100,100,100,100,100,100,100,100,100)
    }
    W2 = @{
        p=.25; g=.025; uk=.20; reportedR=0; expectedBase=0
        deliveries=@(1,2,3,5,8,12,17,22,24,25); price=@(15,17,18,19,19,18,17,16,16,16)
        seats=@(120,177,273,400,570,740,885,990,1050,1080); yield=@(.40,.46,.51,.60,.66,.70,.72,.73,.73,.73)
        research=@(16,24,33,46,57,66,76,84,88,92)
        hwGP=@(0,5,10,13,16,19,21,23,24,25); accessGP=@(35,42,48,53,57,60,62,63,64,65); resGP=@(25,27,29,30,32,33,34,35,35,35)
        rd=@(315,335,360,382,384,369,345,309,283,265); sale=@(52,57,66,77,92,107,116,119,122,125); ga=@(66,64,70,77,83,90,93,96,100,104)
        cap=@(107,131,158,185,207,215,205,185,170,166); dep=@(40,53,69,84,102,119,135,144,147,151); other=@(8,15,20,25,20,18,15,13,12,11)
        core=@(17,17,16,16,15,15,15,15,15,15); min=@(100,100,100,100,100,100,100,100,100,100)
    }
    W3 = @{
        p=.40; g=.02; uk=.15; reportedR=0; expectedBase=3.1443
        deliveries=@(1,2,2,3,3,4,4,4,4,4); price=@(15,14,15,14,15,14,14.5,15,15.5,16)
        seats=@(90,110,125,144,165,180,190,200,206,209); yield=@(.35,.37,.38,.39,.40,.41,.42,.43,.44,.45)
        research=@(26,30,36,42,48,55,60,62,64,66)
        hwGP=@(0,8,14,18,23,28,31,32,33,34); accessGP=@(36,41,46,50,54,56,58,59,60,60); resGP=@(27,31,35,39,43,45,46,47,47,47)
        rd=@(277,234,167,112,80,64,58,56,54,53); sale=@(43,39,30,24,20,18,16,15,14,14); ga=@(52,49,41,34,29,27,25,24,23,23)
        cap=@(93,75,56,40,32,31,31,32,32,32); dep=@(38,45,49,49,44,39,34,32,31,32); other=@(4,5,5,4,4,3,3,3,3,3)
        core=@(18,17,16,15,15,14,14,14,14,14); min=@(100,90,85,75,60,55,50,50,50,50)
    }
    W4 = @{
        p=.10; g=.025; uk=.35; reportedR=0; expectedBase=4.6447
        deliveries=@(.6,.4,.2,0,0,0,0,0,0,0); price=@(15,12,10,0,0,0,0,0,0,0)
        seats=@(110,100,80,55,43,35,30,30,30,30); yield=@(.28,.27,.26,.25,.25,.25,.25,.25,.25,.25)
        research=@(18,16,13,11,10,10,10,10,10,10); software=@(60,95,140,225,315,410,495,555,580,595); softwareYield=@(.15,.17,.19,.21,.23,.25,.26,.27,.28,.285)
        hwGP=@(-6,-3,0,0,0,0,0,0,0,0); accessGP=@(32,40,45,51,55,57,59,60,60,60); resGP=@(26,29,31,33,35,35,35,35,35,35); softGP=@(70,74,76,79,81,82,82,82,82,82)
        rd=@(266,168,91,62,53,48,46,46,47,48); sale=@(43,33,25,23,24,26,28,29,30,31); ga=@(53,47,34,29,25,24,23,24,25,26)
        cap=@(70,40,22,13,10,11,12,14,15,16); dep=@(37,41,40,36,31,26,22,19,17,16); other=@(3,6,9,10,9,8,8,8,8,8)
        core=@(12,12,10,10,9,9,9,9,9,9); min=@(100,90,75,65,55,45,40,40,40,40)
    }
}
$pFailure = [decimal]0.10
$failedUse = @(340,360,355,330,280,120)
$failedEquipmentBook = [decimal]190
$equipmentRecoveryPct = [decimal]0.35
$failedReceipts = @([decimal]23,[decimal]25)
$failedExitCosts = @([decimal]28,[decimal]52,[decimal]25,[decimal]5)

function Decimal-Sum([object[]]$Numbers) {
    $total = [decimal]0
    foreach ($number in $Numbers) { $total += [decimal]$number }
    return $total
}

$testFactor = [decimal]1
1..2 | ForEach-Object { $testFactor *= 1 + $testDiscountStep }
if ([decimal]121 / $testFactor -ne [decimal]100) { throw 'Decimal verification failed.' }

$rate = $treasury + $erp
$allowanceUSD = $ukGroupAllowanceGBP * $ecbUSD / $ecbGBP
$shares = ($novA + $novB - $commerce + $legacyRsu + $ipoRsu) / 1000000
$financingDebt = $licenseCurrent + $licenseLong + $interestAccrued
$sepOpLiab = $reportedCurrentLiabs + $longLeaseLiab + $otherLongLiab - $licenseCurrent - $interestAccrued
$sepCapital = $reportedAssets - $cashSep + $reserve - $sepOpLiab
$debtShare = $financingDebt / $sepCapital
$cashBridge = ((-[decimal]$history[2][7] - $cashJuneCFO) + ([decimal]$history[2][4] - $cashJuneCapex)) * 2 / 3
$cash = $cashSep - $cashBridge
$excess = $cash - $reserve
$openingFixed = $sepFixed + (([decimal]$history[2][4] - $cashJuneCapex) - ([decimal]$history[2][3] - $daJune)) * 2 / 3
$openingCore = $sepCapital - $reserve - $legacyOpening - $sepFixed - $goodwill - ($rou - $grossLeaseLiab)
$openingCapital = $sepCapital + $openingFixed - $sepFixed
$decRevenue = ($q4GuidanceMid - [decimal]$history[2][0]) / 3

# Fix the explicit W1 capex endpoint once using base r. The spread in P8-P10
# ramps to the endpoint while holding all revenue and income-statement inputs.
$matureW1 = $path.W1
$matureRevenue = [decimal]$matureW1.deliveries[9] * [decimal]$matureW1.price[9] + [decimal]$matureW1.seats[9] * [decimal]$matureW1.yield[9] + [decimal]$matureW1.research[9]
$matureGross = ([decimal]$matureW1.deliveries[9] * [decimal]$matureW1.price[9] * [decimal]$matureW1.hwGP[9] + [decimal]$matureW1.seats[9] * [decimal]$matureW1.yield[9] * [decimal]$matureW1.accessGP[9] + [decimal]$matureW1.research[9] * [decimal]$matureW1.resGP[9]) / 100
$matureEBIT = $matureGross - [decimal]$matureW1.rd[9] - [decimal]$matureW1.sale[9] - [decimal]$matureW1.ga[9]
$matureTax = $taxUS + [decimal]$matureW1.uk * ($taxUK - $taxUS)
$matureG = [decimal]$matureW1.g
$matureWorking = [math]::Max([decimal]$matureW1.min[9], $revenueCashNeed * $matureRevenue) + $matureRevenue * [decimal]$matureW1.core[9] / 100
$targetW1Capex = (($matureG / $rate) * $matureEBIT * (1 + $matureG) * (1 - $matureTax) - $matureG * $matureWorking) / (1 + $matureG) + [decimal]$matureW1.dep[9] - [decimal]$matureW1.other[9]
$w1CapexAdjustment = $targetW1Capex - [decimal]$matureW1.cap[9]

function Measure-Tax([decimal]$Pretax,[decimal]$UKPct,[decimal]$UKPool,[decimal]$USPool,[decimal]$Allowance) {
    $ukProfit = $Pretax * $UKPct
    $usProfit = $Pretax - $ukProfit
    $tax = $lossTaxFloor
    if ($Pretax -lt 0) {
        $UKPool -= $ukProfit
        $USPool -= $usProfit * $parentShare
    } else {
        $allowableUK = [math]::Min($ukProfit, $Allowance) + $ukOffsetPct * [math]::Max([decimal]0, $ukProfit - $Allowance)
        $usedUK = [math]::Min($UKPool, $allowableUK)
        $usedUS = [math]::Min($USPool, $usProfit * $parentShare * $usOffsetPct)
        $UKPool -= $usedUK
        $USPool -= $usedUS
        $tax = [math]::Max($lossTaxFloor, ($ukProfit - $usedUK) * $taxUK + ($usProfit - $usedUS) * $taxUS)
    }
    [pscustomobject]@{ Tax=$tax; UK=$UKPool; US=$USPool }
}

function Measure-Outcome {
    param([string]$Id,[hashtable]$Assumption,[decimal]$Discount,[switch]$NoBorrow,[switch]$Freeze,[switch]$NoReturnPremium,[switch]$UKAllowance,[switch]$FiniteLossTail)
    $periodRows = [System.Collections.Generic.List[object]]::new()
    $debt = $financingDebt
    $equity = $openingCapital - $debt
    $fixed = $openingFixed
    $legacy = $legacyOpening
    $capital = $openingCapital
    $lastRevenue = [decimal]0
    $disc = [decimal]1
    $pvs = [decimal]0
    $nominalCashFlows = [decimal]0
    $fundingYear = 0
    $cashAtPriorEnd = [decimal]0
    $firstFundingGap = [decimal]0
    $ukPool = $initialUKLoss
    $usPool = [decimal]0
    $ukShare = [decimal]$Assumption.uk
    $allowance = [decimal]0
    if ($UKAllowance) { $allowance = $allowanceUSD }
    $calendar2027 = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $segment = @(([decimal]$Assumption.deliveries[$i] * [decimal]$Assumption.price[$i]),
            ([decimal]$Assumption.seats[$i] * [decimal]$Assumption.yield[$i]), [decimal]$Assumption.research[$i], [decimal]0)
        $unitGP = @([decimal]$Assumption.hwGP[$i], [decimal]$Assumption.accessGP[$i], [decimal]$Assumption.resGP[$i], [decimal]0)
        if ($Assumption.ContainsKey('software')) {
            $segment[3] = [decimal]$Assumption.software[$i] * [decimal]$Assumption.softwareYield[$i]
            $unitGP[3] = [decimal]$Assumption.softGP[$i]
        }
        $misc = [decimal]0
        if ($i -eq 0) {
            $calendar2027 = (Decimal-Sum $segment) + $subleaseFY27
            for ($j=0; $j -lt 4; $j++) { $segment[$j] *= [decimal]11 / 12 }
            $segment[1] += ($decRevenue - $subleaseQ4 / 3) * $accessWeightDecember
            $segment[2] += ($decRevenue - $subleaseQ4 / 3) * (1 - $accessWeightDecember)
            $misc = $subleaseFY27 * 11 / 12 + $subleaseQ4 / 3
        }
        if ($i -eq 1) { $misc = [decimal]0.10 }
        $revenue = (Decimal-Sum $segment) + $misc
        $gross = [decimal]0
        for ($j=0; $j -lt 4; $j++) { $gross += $segment[$j] * $unitGP[$j] / 100 }
        $expenses = [decimal]$Assumption.rd[$i] + [decimal]$Assumption.sale[$i] + [decimal]$Assumption.ga[$i]
        $capex = [decimal]$Assumption.cap[$i]
        if ($NoReturnPremium -and -not $Freeze -and $Id -eq 'W1' -and $i -ge 7) {
            $capex += $w1CapexAdjustment * ($i - 6) / 3
        }
        $depr = [decimal]$Assumption.dep[$i]
        $extraI = [decimal]$Assumption.other[$i]
        $core = $revenue * [decimal]$Assumption.core[$i] / 100
        $minCash = [math]::Max([decimal]$Assumption.min[$i], $revenue * $revenueCashNeed)
        if ($Freeze -and $i -ge 7) {
            $anchor = $periodRows[6]
            $revenueScale = $revenue / $anchor.Revenue
            $gross = $anchor.GP * $revenueScale
            $expenses = $anchor.Expenses * $revenueScale
            $capex = $anchor.Capex * $revenueScale
            $depr = $anchor.DA * $revenueScale
            $core = $anchor.Core * $revenueScale
            $minCash = $anchor.Reserve * $revenueScale
        }
        $ebit = $gross - $expenses
        $interest = $debt * $loanRate
        $earningsBeforeTax = $ebit - $interest
        $taxResult = Measure-Tax $earningsBeforeTax $ukShare $ukPool $usPool $allowance
        $ukPool = $taxResult.UK
        $usPool = $taxResult.US
        $net = $earningsBeforeTax - $taxResult.Tax
        $fixed += $capex + $extraI - $depr
        if ($i -lt $legacyPayments.Count) { $legacy -= $legacyPayments[$i] }
        $opLiab = $grossLeaseLiab + $corePaySales * $revenue + $corePayCosts * $expenses
        $opAssets = $goodwill + $rou + $fixed + $legacy + $minCash + $core + ($opLiab - $grossLeaseLiab)
        $newCapital = $opAssets - $opLiab
        $netInvest = $newCapital - $capital
        $deltaWorking = $netInvest - $capex - $extraI + $depr
        $netLoan = [decimal]0
        if (-not $NoBorrow) { $netLoan = [math]::Max(-$debt, $netInvest * $debtShare) }
        $fcfe = $net + $depr - $capex - $deltaWorking - $extraI + $netLoan
        $debt += $netLoan
        $equity += $net - $fcfe
        $capital = $newCapital
        $errorBalance = $opAssets - ($opLiab + $debt + $equity)
        if ([math]::Abs($errorBalance) -gt [decimal]0.00000001) { throw "Balance failure $Id P$($i+1)" }
        $disc *= 1 + $Discount
        $discountedCF = $fcfe / $disc
        $pvs += $discountedCF
        $beforeFlow = $nominalCashFlows + $excess
        $nominalCashFlows += $fcfe
        if ($fundingYear -eq 0 -and $nominalCashFlows + $excess -lt 0) {
            $fundingYear = $i + 1
            $cashAtPriorEnd = $beforeFlow
            $firstFundingGap = -($nominalCashFlows + $excess)
        }
        $periodRows.Add([pscustomobject]@{
            P=$i+1; Revenue=$revenue; GP=$gross; Expenses=$expenses; EBIT=$ebit; Interest=$interest; Tax=$taxResult.Tax; NI=$net
            Capex=$capex; DA=$depr; Extra=$extraI; Core=$core; Reserve=$minCash; Legacy=$legacy; Fixed=$fixed
            Invest=$netInvest; WC=$deltaWorking; Loan=$netLoan; Debt=$debt; Assets=$opAssets; Liabilities=$opLiab; Equity=$equity
            FCFE=$fcfe; PV=$discountedCF; Factor=$disc; UKLoss=$ukPool; USLoss=$usPool; DeltaRev=$revenue-$lastRevenue
        })
        $lastRevenue = $revenue
    }

    $last = $periodRows[9]
    $g = [decimal]$Assumption.g
    $R = $Discount
    if (-not $NoReturnPremium -and [decimal]$Assumption.reportedR -gt 0) { $R = [decimal]$Assumption.reportedR }
    $taxRate = $taxUS + $ukShare * ($taxUK - $taxUS)
    $ebit11 = $last.EBIT * (1 + $g)
    $taxBase11 = $ebit11 - $last.Debt * $loanRate
    $normalTax11 = [math]::Max($lossTaxFloor,[math]::Max([decimal]0,$taxBase11) * $taxRate)
    $normalizedNi11 = $taxBase11 - $normalTax11
    $nopat11 = $ebit11 * (1 - $taxRate)
    $netInvestment11 = ($g / $R) * $nopat11
    $capex11 = $netInvestment11 + ($last.DA - $last.Extra) * (1 + $g) - ($last.Reserve + $last.Core) * $g
    $borrow11 = [decimal]0
    if (-not $NoBorrow) { $borrow11 = [math]::Max(-$last.Debt,$netInvestment11 * $debtShare) }
    $fcfe11 = $normalizedNi11 - $netInvestment11 + $borrow11
    $terminalPV = ($fcfe11 / ($Discount - $g)) / $disc
    $fromP10 = [decimal]0
    $fromP9 = [decimal]0
    if ($fundingYear -gt 0) {
        foreach ($period in $periodRows) {
            if ($period.P -ge $fundingYear) { $fromP9 += $period.PV }
            if ($period.P -gt $fundingYear) { $fromP10 += $period.PV }
        }
        $fromP9 = ($fromP9 + $terminalPV) * $periodRows[$fundingYear-2].Factor
        $fromP10 = ($fromP10 + $terminalPV) * $periodRows[$fundingYear-1].Factor
    }

    $tailPV = [decimal]0
    $tailYears = 0
    if ($FiniteLossTail -and $taxBase11 -gt 0) {
        $income = $taxBase11
        $discountDenom = $disc
        while (($usPool -gt 0 -or $ukPool -gt 0) -and $tailYears -lt 250) {
            $discountDenom *= 1 + $Discount
            $use = Measure-Tax $income $ukShare $ukPool $usPool $allowance
            $fullTax = [math]::Max($lossTaxFloor, $income * $taxRate)
            $tailPV += ($fullTax - $use.Tax) / $discountDenom
            $ukPool = $use.UK
            $usPool = $use.US
            $income *= 1 + $g
            $tailYears++
        }
        if ($usPool -gt 0 -or $ukPool -gt 0) { throw "Unexhausted profitable loss tail $Id" }
    }

    if ($fundingYear -gt 0) {
        $fromP10 += $tailPV * $periodRows[$fundingYear-1].Factor
        $fromP9 += $tailPV * $periodRows[$fundingYear-2].Factor
    }

    $raw = ($excess + $pvs + $terminalPV + $tailPV) / $shares
    return [pscustomobject]@{
        ID=$Id; Prob=[decimal]$Assumption.p; Rows=$periodRows; Raw=$raw; Value=[math]::Max([decimal]0,$raw); R=$R; g=$g
        Calendar27=$calendar2027; PVExplicit=$pvs; PVTerminal=$terminalPV; TailPV=$tailPV; TailPeriods=$tailYears
        P11NOPAT=$nopat11; P11Invest=$netInvestment11; P11Capex=$capex11; P11FCFE=$fcfe11; P11NI=$normalizedNi11
        FundingYear=$fundingYear; CashAtPriorEnd=$cashAtPriorEnd; FundingGap=$firstFundingGap
        ContinuationAtPriorEnd=$fromP9; ContinuationAtFundingEnd=$fromP10
        P10Rev=$last.Revenue; P10Margin=$last.EBIT/$last.Revenue; P10Growth=$last.Revenue/$periodRows[8].Revenue-1
        P10MarginalEBIT=($last.EBIT-$periodRows[8].EBIT)/($last.Revenue-$periodRows[8].Revenue)
        P10MarginalNOPAT=($last.EBIT-$periodRows[8].EBIT)*(1-$taxRate)/$last.Invest
        P10UKLoss=$last.UKLoss; P10USLoss=$last.USLoss
    }
}

function Measure-Failure([decimal]$Discount) {
    $cashWhenFailed = $cash - (Decimal-Sum $failedUse)
    $gross = $cashWhenFailed + $failedEquipmentBook * $equipmentRecoveryPct + (Decimal-Sum $failedReceipts)
    $claims = $financingDebt + (Decimal-Sum $failedExitCosts)
    $factor = [decimal]1
    foreach ($year in $failedUse) { $factor *= 1 + $Discount }
    $raw = ($gross - $claims) / $factor / $shares
    [pscustomobject]@{
        ID='W5'; Prob=$pFailure; Raw=$raw; Value=[math]::Max([decimal]0,$raw); EndCash=$cashWhenFailed; Gross=$gross; Claims=$claims
    }
}

function Test-PrintedMainModel($Results) {
    $previous = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-model.md') -Encoding UTF8
    $checks = 0
    foreach ($result in $Results) {
        $header = ($previous | Select-String -SimpleMatch "### $($result.ID) " | Select-Object -First 1).LineNumber
        $lines = $previous[$header..($header+28)] | Where-Object { $_ -match '^\|\s*\d+\s*\|' }
        if ($lines.Count -ne 20) { throw "Could not find 20 published rows for $($result.ID)." }
        for ($i=0;$i -lt 10;$i++) {
            $row = $result.Rows[$i]
            $pl = $lines[$i].Replace([char]0x2212,[char]'-').Replace(',','').Split('|')
            $cf = $lines[$i+10].Replace([char]0x2212,[char]'-').Replace(',','').Split('|')
            $taxInterest = $pl[9].Split('/')
            $balance = $cf[7].Split('/')
            $pairs = @(@($row.Revenue,$pl[3]),@($row.GP,$pl[4]),@($row.EBIT,$pl[7]),@($row.NI,$pl[10]),@($row.Interest,$taxInterest[0]),@($row.Tax,$taxInterest[1]),@($row.Loan,$cf[3]),@($row.FCFE,$cf[4]),@($row.PV,$cf[5]),@($row.Assets,$balance[0]),@($row.Liabilities,$balance[1]),@($row.Debt,$balance[2]),@($row.Equity,$balance[3]))
            foreach ($pair in $pairs) {
                if ([math]::Abs($pair[0] - [decimal]$pair[1]) -gt [decimal]0.005001) { throw "Published schedule mismatch $($result.ID) P$($i+1) $($pair[0]) vs $($pair[1])." }
                $checks++
            }
        }
    }
    "Compared $checks computed annual values with the published schedules at displayed precision."
}

'Historical TTM amounts, independent bridge'
$labels = @('Revenue','EBIT','Net Income','Depreciation','Capex','SBC','Licensed IP cash','Operating CF','Net R&D','Net interest income','Warrant remeasurement')
for ($i=0;$i -lt $labels.Count;$i++) {
    '{0,-22} {1:F3}' -f $labels[$i], ([decimal]$history[0][$i] + [decimal]$history[2][$i] - [decimal]$history[3][$i])
}
$ttmCurrent = -(Decimal-Sum $currentChanges[0]) - (Decimal-Sum $currentChanges[2]) + (Decimal-Sum $currentChanges[3])
$ttmBroad = $ttmCurrent - (Decimal-Sum $otherChanges[0]) - (Decimal-Sum $otherChanges[2]) + (Decimal-Sum $otherChanges[3])
"Current WC investment=$ttmCurrent; broad=$ttmBroad; balance capital=$sepCapital; L=$debtShare; cash=$cash; excess=$excess; UK allowance=$allowanceUSD; shares (millions)=$shares; r=$rate"
$nvidiaDeltaAfterTax = ([decimal]130387 - [decimal]81453) * (1 - $taxUS)
$nvidiaIncrement = $nvidiaDeltaAfterTax / ([decimal]206803 - [decimal]111601)
"NVIDIA incremental proxy on change in total assets: $nvidiaIncrement"

$baseCases = @()
$stageOneCases = @()
$stageTwoCases = @()
$correctedCases = @()
$sensitivityRows = @()
foreach ($entry in $path.GetEnumerator()) {
    $id=$entry.Key
    $a=$entry.Value
    $baseCases += Measure-Outcome $id $a $rate
    $stageOneCases += Measure-Outcome $id $a $rate -NoReturnPremium
    $stageTwoCases += Measure-Outcome $id $a $rate -NoReturnPremium -UKAllowance
    $corrected = Measure-Outcome $id $a $rate -NoReturnPremium -UKAllowance -FiniteLossTail
    $correctedCases += $corrected
    $minus = Measure-Outcome $id $a ($rate-[decimal]0.01) -NoReturnPremium -UKAllowance -FiniteLossTail
    $plus = Measure-Outcome $id $a ($rate+[decimal]0.01) -NoReturnPremium -UKAllowance -FiniteLossTail
    $zeroDebt = Measure-Outcome $id $a $rate -NoBorrow -NoReturnPremium -UKAllowance -FiniteLossTail
    $held = Measure-Outcome $id $a $rate -Freeze -NoReturnPremium -UKAllowance -FiniteLossTail
    $heldBase = Measure-Outcome $id $a $rate -Freeze
    $sensitivityRows += [pscustomobject]@{ID=$id; Less100=$minus.Value; More100=$plus.Value; NoLoan=$zeroDebt.Value; Hold=$held.Value; BaseHold=$heldBase.Value; BaseHoldRaw=$heldBase.Raw; HoldRaw=$held.Raw}
}
Test-PrintedMainModel $baseCases
$failure = Measure-Failure $rate

$probTotal = $failure.Prob
$aggregate = @([decimal]0,[decimal]0,[decimal]0,[decimal]0)
for ($i=0;$i -lt 4;$i++) {
    $raw = $baseCases[$i]
    $stageOne = $stageOneCases[$i]
    $stageTwo = $stageTwoCases[$i]
    $final = $correctedCases[$i]
    $probTotal += $final.Prob
    if ([math]::Abs($raw.Value - [decimal]$publishedValues[$i]) -gt [decimal]0.0000501) { throw "Raw value did not reproduce for $($raw.ID)." }
    $aggregate[0] += $raw.Prob*$raw.Value
    $aggregate[1] += $stageOne.Prob*$stageOne.Value
    $aggregate[2] += $stageTwo.Prob*$stageTwo.Value
    $aggregate[3] += $final.Prob*$final.Value
    '{0} | Original {1:F8} / raw {2:F8} | Remove R uplift {3:F8} | UK allowance {4:F8} | Final {5:F8} / raw {6:F8}' -f $raw.ID,$raw.Value,$raw.Raw,$stageOne.Value,$stageTwo.Value,$final.Value,$final.Raw
    '  Original PV explicit {0:F4}; PV terminal {1:F4}; P11 NOPAT {2:F4}; net reinvestment {3:F4}; P11 CF {4:F4}; FY27 {5:F4}; P1 revenue {6:F4}' -f $raw.PVExplicit,$raw.PVTerminal,$raw.P11NOPAT,$raw.P11Invest,$raw.P11FCFE,$raw.Calendar27,$raw.Rows[0].Revenue
    '  Corrected PV explicit {0:F4}; normalized PV terminal {1:F4}; finite tax PV {2:F4}; tail years {3}; P11 invest {4:F4}; P11 normalized FCFE {5:F4}' -f $final.PVExplicit,$final.PVTerminal,$final.TailPV,$final.TailPeriods,$final.P11Invest,$final.P11FCFE
    '  Corrected P8-P10 capex {0:F4}, {1:F4}, {2:F4}; P11 capex {3:F4}' -f $final.Rows[7].Capex,$final.Rows[8].Capex,$final.Rows[9].Capex,$final.P11Capex
    '  P10 growth {0:P4}; P10 marginal EBIT {1:P4}; P10 marginal NOPAT / net capital {2:P4}; UK / US P10 loss pools {3:F4} / {4:F4}' -f $raw.P10Growth,$raw.P10MarginalEBIT,$raw.P10MarginalNOPAT,$final.P10UKLoss,$final.P10USLoss
    '  Original funding P{0}; continuation PV at prior period end {1:F4} and at funding-period end after funding-period cash flow {2:F4}' -f $raw.FundingYear,$raw.ContinuationAtPriorEnd,$raw.ContinuationAtFundingEnd
    '  Corrected funding P{0}; continuation PV at prior end {1:F4} and after first funding-period flow {2:F4}; excess cash at prior end {3:F4}; first gap {4:F4}' -f $final.FundingYear,$final.ContinuationAtPriorEnd,$final.ContinuationAtFundingEnd,$final.CashAtPriorEnd,$final.FundingGap
}
for ($i=0;$i -lt 4;$i++) { $aggregate[$i] += $failure.Prob*$failure.Value }
if ($probTotal -ne 1 -or [math]::Abs($failure.Value - [decimal]$publishedValues[4]) -gt [decimal]0.0000501) { throw 'Probability sum or liquidation benchmark failed.' }
"W5 cash=$($failure.EndCash) gross=$($failure.Gross) claims=$($failure.Claims) value=$($failure.Value)"
'Weighted base {0:F9}; R revision {1:F9}; allowance {2:F9}; corrected {3:F9}' -f $aggregate[0],$aggregate[1],$aggregate[2],$aggregate[3]
'Signed effects: R1 {0:+0.000000000;-0.000000000;0}; R2 {1:+0.000000000;-0.000000000;0}; R3 {2:+0.000000000;-0.000000000;0}' -f ($aggregate[1]-$aggregate[0]),($aggregate[2]-$aggregate[1]),($aggregate[3]-$aggregate[2])
foreach ($s in $sensitivityRows) { '{0} sensitivities: {1:F6} | {2:F6} | {3:F6} | {4:F6}; original freeze {5:F6} (raw {6:F6}); corrected freeze raw {7:F6}' -f $s.ID,$s.Less100,$s.More100,$s.NoLoan,$s.Hold,$s.BaseHold,$s.BaseHoldRaw,$s.HoldRaw }
