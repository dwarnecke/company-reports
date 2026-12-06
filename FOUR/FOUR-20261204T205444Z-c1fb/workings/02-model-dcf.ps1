param(
    [switch]$Initial,
    [string]$Override,
    [decimal]$Value,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'

# Valuation inputs. Rates are decimals. USD millions unless stated.
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$baseRate = $treasury + $premium
$shares = [decimal]88.178732
$reportedCash = [decimal]1242
$principal = [decimal]5539
$bookDebt = [decimal]5483
$reportedAssets = [decimal]9470
$reportedLiabilities = [decimal]7890
$cashFloor = [decimal]180
$paramountUpfront = [decimal]143
$stubCash = [decimal]80
$novemberPreferred = [decimal]15.38
$stubOtherCapital = [decimal]6
$taxClaim = [decimal]227
$tradeWorkingCapital = [decimal](-41)
$openingEquipment = [decimal]307
$openingSoftware = [decimal]178
$openingCustomerAssets = [decimal]109
$openingGoodwill = [decimal]2739
$openingPurchased = [decimal]2586
$creditUsage = [decimal]22,22,20,16,12,8,4,0,0,0
$traPayments = [decimal]16,20,22,24,27,28,29,26,20,15
$earnoutPayments = [decimal]0,20,30,30,0,0,0,0,0,0
# Q3 2026 Form 10-Q Note 12 acquired-intangible schedule. P1-P4
# align the filed calendar schedule to December 4 endpoints.
$acquiredAmortization = [decimal]0,209,198,192,181,174,165,155,145,135
$filedQ4AcquiredAmortization = [decimal]57
$filedFy27AcquiredAmortization = [decimal]223
$preferredDistributions = [decimal]61.52,25.56,0,0,0,0,0,0,0,0
$physicalCashRatio = [decimal]0.07
$ttmNetRevenue = [decimal]2431
$fy26NetRevenue = [decimal]2455
$fy26Volume = [decimal]245000
$nineMonthVolume = [decimal]178000
$nineMonthNetRevenue = [decimal]1821
$q4Refunds = [decimal]123
$q4Subscriptions = [decimal]109
$q4NetworkBps = [decimal]102
$q4Days = [decimal]92
$preValuationDays = [decimal]65
$fy27DaysInPeriod1 = [decimal]338
$p5CycleCore = [decimal]0.94
$p5CycleIntl = [decimal]0.97
$p5CycleTfs = [decimal]0.94
$p5CycleSubs = [decimal]0.99
$p5CycleExtraOverhead = [decimal]0.012
$preFade = 7

# FY27 starting cohorts are modeled, rather than company-reported:
# millions of active locations, thousands of transactions per location, USD ticket.
$coreLocations = [decimal]0.390
$crossLocations = [decimal]0.099
$coreTxn = [decimal]8.20
$crossTxn = [decimal]8.25
$coreTicket = [decimal]67
$crossTicket = [decimal]62
$fy27Forms = [decimal]44
$fy27Refund = [decimal]11.75
$fy27PaidModules = [decimal]0.192
$fy27NetArpu = [decimal]1900
$fy27Other = [decimal]115
$coreNetwork = [decimal]104
$crossNetwork = [decimal]96
$startCoreSpread = [decimal]63.5
$startCrossSpread = [decimal]58
$ticketTrend = [decimal]0.023
$txTrend = [decimal]0.004
$baseTradeRatio = [decimal]0.035
$startPaymentCost = [decimal]0.255
$startRefundCost = [decimal]0.34
$startSoftwareCost = [decimal]0.49
$startOverhead = [decimal]0.302
$startSbc = [decimal]0.036
$startHardwareCap = [decimal]0.059
$startSoftwareCap = [decimal]0.051
$startCustomerCap = [decimal]0.031
$baseHardwareDep = [decimal]0.040
$baseSoftwareDep = [decimal]0.037
$baseCustomerAmort = [decimal]0.020
$baseTuckIn = [decimal]0.008
$targetGrowth = [decimal]0.035
$refiRiskTime = 6

$cases = [ordered]@{
 A = @{ Name='Vertical Expansion'; Probability=[decimal]0.45; Core=[decimal[]](.072,.070,.064,.055,.043,.031,.024,.020,.015); Cross=[decimal[]](.17,.16,.14,.13,.11,.09,.065,.039,.026); Tfs=[decimal[]](.06,.055,.05,.045,.04,.035,.03,.025,.023); RefundLoss=[decimal[]](1,1,1,1,1,1,1,1,1,1); StartEffect=[decimal]1; CoreEnd=62; CrossEnd=55; PaymentEnd=.245; RefundEnd=.34; SoftwareEnd=.42; OverheadEnd=.278; SbcEnd=.034; HardwareEnd=.052; SoftwareCapEnd=.047; CustomerEnd=.029; DebtRefi=.063; R=.110; Size5=7.4; Size10=10.4 }
 B = @{ Name='Global Cross-Sell'; Probability=[decimal]0.25; Core=[decimal[]](.09,.09,.08,.07,.06,.048,.030,.020,.012); Cross=[decimal[]](.35,.33,.30,.26,.22,.17,.112,.065,.038); Tfs=[decimal[]](.09,.085,.08,.075,.063,.05,.041,.03,.025); RefundLoss=[decimal[]](1,1,1,1,1,1,1,1,1,1); StartEffect=[decimal]1.025; CoreEnd=62; CrossEnd=54; PaymentEnd=.230; RefundEnd=.315; SoftwareEnd=.40; OverheadEnd=.258; SbcEnd=.034; HardwareEnd=.052; SoftwareCapEnd=.050; CustomerEnd=.033; DebtRefi=.061; R=.130; Size5=9.45; Size10=15.7 }
 C = @{ Name='Routing Unbundles'; Probability=[decimal]0.15; Core=[decimal[]](-.012,-.018,-.008,-.008,-.004,.005,.010,.012,.013); Cross=[decimal[]](.045,.036,.025,.025,.028,.031,.030,.023,.016); Tfs=[decimal[]](.055,.050,.046,.04,.036,.029,.026,.023,.020); RefundLoss=[decimal[]](1,1,1,1,1,1,1,1,1,1); StartEffect=[decimal]0.975; CoreEnd=51; CrossEnd=48; PaymentEnd=.281; RefundEnd=.35; SoftwareEnd=.46; OverheadEnd=.32; SbcEnd=.035; HardwareEnd=.047; SoftwareCapEnd=.044; CustomerEnd=.024; DebtRefi=.075; R=0; Size5=5.1; Size10=5.9 }
 D = @{ Name='Refund Bypass'; Probability=[decimal]0.07; Core=[decimal[]](.070,.065,.060,.052,.041,.031,.024,.020,.015); Cross=[decimal[]](.14,.12,.095,.085,.077,.069,.054,.035,.022); Tfs=[decimal[]](.060,.047,.036,.032,.030,.027,.023,.020,.018); RefundLoss=[decimal[]](1,.95,.82,.62,.50,.49,.49,.49,.49,.49); StartEffect=[decimal]0.997; CoreEnd=61; CrossEnd=54; PaymentEnd=.25; RefundEnd=.48; SoftwareEnd=.43; OverheadEnd=.288; SbcEnd=.034; HardwareEnd=.052; SoftwareCapEnd=.047; CustomerEnd=.028; DebtRefi=.069; R=.108; Size5=6.7; Size10=9.4 }
}
$defaultProbability = [decimal]0.08
$defaultTiming = 6
$defaultOpsValue = [decimal]3850
$defaultCash = [decimal]350
$defaultDebt = [decimal]5350
$defaultClaims = [decimal]250

# Evidence ranges are one at a time and move the stated driver only.
# Initial preserves the version used for screening before opening the new evidence.
$assumptions = [ordered]@{
    Spread = [decimal]0
    Overhead = [decimal]0
    Growth = $targetGrowth
    Expansion = [decimal]1
    Capex = [decimal]1
    Tax = [decimal]0.25
    Working = $baseTradeRatio
    Costs = [decimal]1
    LegacyAmort = [decimal]1
    Refi = [decimal]0
    Return = [decimal]0
    Travel = [decimal]1
    Stub = $stubCash
    Reinvest = [decimal]1
    CoreGrowth = [decimal]0
    Shares = $shares
    Cycle = [decimal]1
    TaxShield = [decimal]1
}
if (-not $Initial) {
    # Fiserv and Global Payments results show recurring support and
    # integration costs even at scale. Preserve half a point of overhead.
    $assumptions.Overhead = [decimal]0.005
}
if ($Override) {
    if (-not $assumptions.Contains($Override)) { throw "Unknown assumption: $Override" }
    $assumptions[$Override] = $Value
}
$ranges = [ordered]@{
    Spread = -5,3
    Overhead = -.020,.030
    Growth = .025,.043
    Expansion = .72,1.20
    Capex = .87,1.17
    Tax = .215,.30
    Working = .012,.058
    Costs = .96,1.05
    LegacyAmort = .91,1.04
    Refi = -.007,.013
    Return = -.008,.015
    Travel = .85,1.13
    Stub = 35,115
    Reinvest = .65,1.45
    CoreGrowth = -.014,.013
    Shares = 85.672826,88.178732
    Cycle = .72,1.50
    TaxShield = .52,1.26
}

$one = [decimal]1
$knownDiscount = ($one + [decimal]0.1) * ($one + [decimal]0.1)
if (([decimal]121 / $knownDiscount) -ne [decimal]100) {
    throw 'Decimal discount-factor test failed.'
}
$latestIC = $reportedAssets - $reportedCash + $cashFloor -
    ($reportedLiabilities - $bookDebt - $taxClaim)
$debtShare = $principal / $latestIC
$grossExcess = $reportedCash + $assumptions.Stub - $paramountUpfront - $novemberPreferred - $cashFloor
$otherNet = $latestIC - ($cashFloor + $tradeWorkingCapital + $openingEquipment +
    $openingSoftware + $openingCustomerAssets + $openingGoodwill + $openingPurchased)
$otherNet += $stubOtherCapital
$q4Volume = $fy26Volume - $nineMonthVolume
$q4Net = $fy26NetRevenue - $nineMonthNetRevenue
$q4PayNet = $q4Net - $q4Refunds - $q4Subscriptions
$q4Stub = ($q4Days - $preValuationDays) / $q4Days
$fy27Stub = $fy27DaysInPeriod1 / 365
$acquiredAmortization[0] = $filedQ4AcquiredAmortization*$q4Stub + $filedFy27AcquiredAmortization*$fy27Stub
$preValuationPurchasedAmort = $filedQ4AcquiredAmortization*(1-$q4Stub)
$operatingStubCapital = $stubOtherCapital-$preValuationPurchasedAmort

function Get-Model {
    param(
        [string]$Id, [System.Collections.IDictionary]$A, [decimal]$Rate,
        [switch]$NoBorrow, [switch]$HoldRatios
    )
    $discount = [decimal]1
    $traPV = [decimal]0
    foreach ($flow in $traPayments) {
        $discount *= $one + $Rate
        $traPV += $flow / $discount
    }
    $excess = $reportedCash + $A.Stub - $paramountUpfront - $novemberPreferred - $cashFloor - $traPV
    if ($Id -eq 'E') {
        $discount = [decimal]1
        for ($j=1; $j -le $defaultTiming; $j++) { $discount *= $one + $Rate }
        $raw = ($defaultOpsValue + $defaultCash - $defaultDebt - $defaultClaims) / $discount / $A.Shares
        return [pscustomobject]@{ Id=$Id; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Probability=$defaultProbability }
    }
    $case = $cases[$Id]
    if ($HoldRatios) {
        $unheldSchedule = (Get-Model $Id $A $Rate -NoBorrow:$NoBorrow).Schedule
    }
    $g = [decimal]$A.Growth
    $returnOnNewCapital = $Rate
    if ($case.R) { $returnOnNewCapital = [decimal]$case.R + $A.Return }
    if ($g -ge $Rate -or $returnOnNewCapital -le $g) { throw 'Invalid terminal parameters.' }
    $leverage = $debtShare
    if ($NoBorrow) { $leverage = 0 }
    $locations = $coreLocations * $case.StartEffect
    $foreign = $crossLocations * $case.StartEffect
    $forms = $fy27Forms
    $fees = $fy27Refund
    $paid = $fy27PaidModules
    $arpu = $fy27NetArpu
    $otherRevenue = $fy27Other
    $ticket = $coreTicket
    $intlTicket = $crossTicket
    $transactions = $coreTxn
    $intlTransactions = $crossTxn
    $discount = [decimal]1
    $pv = [decimal]0
    $debt = $principal
    $cash = $cashFloor
    $wc = $tradeWorkingCapital
    $equipment = $openingEquipment
    $software = $openingSoftware
    $customer = $openingCustomerAssets
    $purchased = $openingPurchased-$preValuationPurchasedAmort
    $goodwill = $openingGoodwill + $paramountUpfront
    $equity = $latestIC + $paramountUpfront + $operatingStubCapital - $debt
    $priorNet = $fy26NetRevenue
    $priorGross = [decimal]3735 + $q4Net + $q4Volume * $q4NetworkBps / 10000
    $lines = [System.Collections.Generic.List[object]]::new()
    $addedDistributionBasis = [decimal]0

    for ($i=1; $i -le 10; $i++) {
        $index = $i - 1
        $weight = [decimal]$index / 9
        if ($i -gt 1) {
            $coreGrowthThisYear = $case.Core[$i-2] + $A.CoreGrowth * (10-$i) / 8
            $locations *= $one + $coreGrowthThisYear
            $intlGrowth = $case.Cross[$i-2]
            if ($Id -eq 'B') { $intlGrowth *= $A.Expansion }
            $foreign *= $one + $intlGrowth
            $forms *= $one + $case.Tfs[$i-2]
            $fees *= [decimal]1.019
            $paid *= $one + $coreGrowthThisYear * [decimal]0.69 + $intlGrowth * [decimal]0.16 + [decimal]0.005
            $arpu *= [decimal]1.02
            $otherRevenue *= [decimal]1.025
            $ticket *= $one + $ticketTrend
            $intlTicket *= $one + $ticketTrend
            $transactions *= $one + $txTrend
            $intlTransactions *= $one + $txTrend
        }
        $volumeCore = $locations * $transactions * $ticket * 1000
        $volumeIntl = $foreign * $intlTransactions * $intlTicket * 1000
        $tfs = $forms * $fees * [decimal]$case.RefundLoss[$index] * ($one + ($A.Travel-$one)*$weight)
        $sub = $paid * $arpu + $otherRevenue
        if ($i -eq 5) {
            $volumeCore *= $one - ($one-$p5CycleCore)*$A.Cycle
            $volumeIntl *= $one - ($one-$p5CycleIntl)*$A.Cycle
            $tfs *= $one - ($one-$p5CycleTfs)*$A.Cycle
            $sub *= $one - ($one-$p5CycleSubs)*$A.Cycle
        }
        $coreSpread = $startCoreSpread + ([decimal]$case.CoreEnd - $startCoreSpread + $A.Spread) * $weight
        $intlSpread = $startCrossSpread + ([decimal]$case.CrossEnd - $startCrossSpread + $A.Spread) * $weight
        $pay = ($volumeCore * $coreSpread + $volumeIntl * $intlSpread) / 10000
        $network = ($volumeCore * $coreNetwork + $volumeIntl * $crossNetwork) / 10000
        if ($i -eq 1) {
            $pay = $pay * $fy27Stub + $q4PayNet * $q4Stub
            $network = $network * $fy27Stub + $q4Volume * $q4NetworkBps / 10000 * $q4Stub
            $tfs = $tfs * $fy27Stub + $q4Refunds * $q4Stub
            $sub = $sub * $fy27Stub + $q4Subscriptions * $q4Stub
            $volumeCore = $volumeCore * $fy27Stub + $q4Volume * [decimal]0.81 * $q4Stub
            $volumeIntl = $volumeIntl * $fy27Stub + $q4Volume * [decimal]0.19 * $q4Stub
        }
        $net = $pay + $tfs + $sub
        $gross = $net + $network
        $directPay = $pay * ($startPaymentCost + ([decimal]$case.PaymentEnd-$startPaymentCost)*$weight) * $A.Costs
        $directRefund = $tfs * ($startRefundCost + ([decimal]$case.RefundEnd-$startRefundCost)*$weight) * $A.Costs
        $directSub = $sub * ($startSoftwareCost + ([decimal]$case.SoftwareEnd-$startSoftwareCost)*$weight) * $A.Costs
        $overheadRatio = $startOverhead + ([decimal]$case.OverheadEnd - $startOverhead + $A.Overhead) * $weight
        if ($i -eq 5) { $overheadRatio += $p5CycleExtraOverhead*$A.Cycle }
        if ($Id -eq 'B' -and $i -in 2,3,4) { $overheadRatio += [decimal]0.010 }
        if ($Id -in 'C','D' -and $i -in 3,4,5,6) { $overheadRatio += [decimal]0.022 }
        $overhead = $net * $overheadRatio
        $sbc = $net * ($startSbc + ([decimal]$case.SbcEnd - $startSbc)*$weight)
        $hardwareCap = $net * ($startHardwareCap + ([decimal]$case.HardwareEnd-$startHardwareCap)*$weight) * $A.Capex
        $softwareCap = $net * ($startSoftwareCap + ([decimal]$case.SoftwareCapEnd-$startSoftwareCap)*$weight) * $A.Capex
        $customerSpend = $net * ($startCustomerCap + ([decimal]$case.CustomerEnd-$startCustomerCap)*$weight) * $A.Reinvest
        $equipmentDep = [math]::Min($equipment+$hardwareCap,$net*$baseHardwareDep)
        $softwareDep = [math]::Min($software+$softwareCap,$net*$baseSoftwareDep)
        $customerAmort = [math]::Min($customer+$customerSpend,$net*$baseCustomerAmort)
        $replacementAmort = $addedDistributionBasis / 18
        $newPurchasedAmort = $net * [decimal]0.007 * $weight + $replacementAmort
        $purchasedAmort = [math]::Min($purchased, $acquiredAmortization[$index] * $A.LegacyAmort + $newPurchasedAmort)
        $acquisition = $net * $baseTuckIn * $A.Reinvest + $earnoutPayments[$index]
        if ($Id -eq 'B' -and $i -le 6) { $acquisition += $net * [decimal]0.012 * $A.Reinvest }
        if ($Id -in 'C','D' -and $i -gt 3) { $acquisition *= [decimal]0.60 }
        $newOther = if ($i -eq 1) { [decimal]8 } else { [decimal]0 }
        $da = $equipmentDep + $softwareDep + $customerAmort + $purchasedAmort
        $tradeChange = ($net - $priorNet) * $A.Working
        $cashTarget = [math]::Max($cashFloor, $net * $physicalCashRatio)
        $wcInvestment = $tradeChange + $cashTarget - $cash
        $ebit = $net - $directPay - $directRefund - $directSub - $overhead - $sbc - $da
        if ($i -eq $preFade) {
            $hold = @{ EBIT=$ebit/$gross; Hard=$hardwareCap/$net; Software=$softwareCap/$net; EquipDep=$equipmentDep/$net; SoftDep=$softwareDep/$net; CustDep=$customerAmort/$net; PurchasedDep=$purchasedAmort/$net; WC=$wcInvestment/$net }
        }
        if ($HoldRatios -and $i -gt $preFade) {
            $hardwareCap = $net*$hold.Hard
            $softwareCap = $net*$hold.Software
            $equipmentDep = $net*$hold.EquipDep
            $softwareDep = $net*$hold.SoftDep
            $customerAmort = $net*$hold.CustDep
            $purchasedAmort = [math]::Min($purchased,$net*$hold.PurchasedDep)
            $unallocatedAmort = $net*$hold.PurchasedDep-$purchasedAmort
            $softwareDep += [math]::Min($unallocatedAmort,[math]::Max([decimal]0,$software+$softwareCap-$softwareDep))
            $equipmentDep = $net*($hold.EquipDep+$hold.SoftDep+$hold.PurchasedDep)-$softwareDep-$purchasedAmort
            $da = $equipmentDep+$softwareDep+$customerAmort+$purchasedAmort
            $tradeChange = $net*$hold.WC-($cashTarget-$cash)
            $wcInvestment = $net*$hold.WC
            $ebit = $gross*$hold.EBIT
            $overhead = $net-$directPay-$directRefund-$directSub-$sbc-$da-$ebit
        }
        $debtRate = [decimal]0.05525
        if ($i -ge 2) { $debtRate = [decimal]0.0615 + $A.Refi }
        if ($i -ge $refiRiskTime) { $debtRate = [decimal]$case.DebtRefi + $A.Refi }
        $interest = $debt * $debtRate
        $ebt = $ebit - $interest
        $tax = [math]::Max([decimal]0, $ebt * $A.Tax - $creditUsage[$index]*$A.TaxShield)
        $minority = [decimal]8 * $tfs / $q4Refunds / 4
        $income = $ebt - $tax - $minority - $preferredDistributions[$index]
        $cap = $hardwareCap + $softwareCap
        $reinvestmentWithoutFade = $cap - $da + $wcInvestment + $customerSpend + $acquisition + $newOther
        $distributionInvestment = [decimal]0
        if ($i -gt $preFade -and $HoldRatios) {
            $distributionInvestment = $unheldSchedule[$index].MatureDistribution
        } elseif ($i -gt $preFade) {
            # Transition to the recurring capital needed to buy/activate new
            # merchant distribution after the inherited portfolio runs off.
            $steadyInvestment = $g/$returnOnNewCapital * $ebit * ($one-$A.Tax)
            $distributionInvestment = [math]::Max([decimal]0,$steadyInvestment-$reinvestmentWithoutFade) * ($i-$preFade) / (10-$preFade)
        }
        $acquisition += $distributionInvestment
        $addedDistributionBasis += $distributionInvestment * [decimal]0.30 - $replacementAmort
        $other = $customerSpend + $acquisition + $newOther
        $investment = $cap - $da + $wcInvestment + $other
        $borrow = $investment * $leverage
        $owner = $income - $investment + $borrow
        $debt += $borrow
        $equity += $income - $owner
        $cash = $cashTarget
        $wc += $tradeChange
        $equipment += $hardwareCap - $equipmentDep
        $software += $softwareCap - $softwareDep
        $customer += $customerSpend - $customerAmort
        $purchased += $acquisition * [decimal]0.30 - $purchasedAmort
        $goodwill += $acquisition * [decimal]0.70
        $otherNetForYear = $otherNet + [decimal]8
        $capital = $cash + $wc + $equipment + $software + $customer + $purchased + $goodwill + $otherNetForYear
        $balanceCheck = $capital - $debt - $equity
        if ([math]::Abs($balanceCheck) -gt [decimal]0.00000001) {
            throw "Balance does not roll: $Id/$i $balanceCheck. Capital=$capital, debt=$debt, equity=$equity, investment=$investment, cash=$cash, trade working capital=$wc, equipment=$equipment, software=$software, customer assets=$customer, acquired assets=$purchased, goodwill=$goodwill, other assets=$otherNetForYear, acquisitions=$acquisition."
        }
        if ([math]::Min($purchased,[math]::Min($software,$equipment)) -lt 0) { throw "Negative operating asset: $Id/$i" }
        $discount *= $one + $Rate
        $pv += $owner / $discount
        $lines.Add([pscustomobject]@{
            Period=$i; VolumeCore=$volumeCore/1000; VolumeIntl=$volumeIntl/1000; CoreLocations=$locations; ExpansionLocations=$foreign;
            CoreSpread=$coreSpread; ExpansionSpread=$intlSpread; PayNet=$pay; TFS=$tfs; Subs=$sub; Network=$network; Gross=$gross; Net=$net; GrossGrowth=$gross/$priorGross-1;
            DirectPay=$directPay; DirectTFS=$directRefund; DirectSub=$directSub; Overhead=$overhead; SBC=$sbc;
            DA=$da; EBIT=$ebit; MarginGross=$ebit/$gross; MarginNet=$ebit/$net;
            OpeningDebt=$debt-$borrow; Interest=$interest; Tax=$tax; Minority=$minority; Preferred=$preferredDistributions[$index]; Common=$income;
            Capex=$cap; Tangible=$hardwareCap; SoftwareCapex=$softwareCap; WCInvestment=$wcInvestment; CustomerSpend=$customerSpend; Acquisitions=$acquisition; MatureDistribution=$distributionInvestment; Other=$other;
            NetInvestment=$investment; NetBorrow=$borrow; FCFE=$owner; PV=$owner/$discount;
            OperatingCash=$cash; TradeWC=$wc; Equipment=$equipment; Software=$software; CustomerAssets=$customer; Purchased=$purchased; Goodwill=$goodwill; OtherNetAssets=$otherNetForYear;
            Capital=$capital; Debt=$debt; OperatingEquity=$equity; BalanceCheck=$balanceCheck
        })
        $priorNet = $net
        $priorGross = $gross
    }
    $terminalNet = $net * ($one+$g)
    $terminalEbit = $ebit * ($one+$g)
    $terminalInterest = $debt * $debtRate
    $terminalTax = [math]::Max([decimal]0,($terminalEbit-$terminalInterest)*$A.Tax)
    $terminalMinority = $minority*($one+$g)
    $terminalCommon = $terminalEbit-$terminalInterest-$terminalTax-$terminalMinority
    $nopat = $terminalEbit*($one-$A.Tax)
    $terminalInvestment = $g / $returnOnNewCapital * $nopat
    $terminalBorrowing = $leverage * $terminalInvestment
    $terminalCf = $terminalCommon - $terminalInvestment + $terminalBorrowing
    $terminal = $terminalCf / ($Rate-$g)
    $terminalPv = $terminal / $discount
    $raw = ($pv+$terminalPv+$excess)/$A.Shares
    return [pscustomobject]@{
        Id=$Id; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Probability=$case.Probability; Schedule=$lines;
        PresentExplicit=$pv; PresentTerminal=$terminalPv; Excess=$excess; Terminal=$terminal; TerminalNet=$terminalNet;
        TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax;
        TerminalCommon=$terminalCommon; TerminalNopat=$nopat; Return=$returnOnNewCapital;
        ReinvestmentShare=$g/$returnOnNewCapital; TerminalInvestment=$terminalInvestment;
        TerminalBorrow=$terminalBorrowing; TerminalFCFE=$terminalCf; TraPV=$traPV
    }
}

function Get-Portfolio {
    param([System.Collections.IDictionary]$A, [decimal]$Rate, [switch]$NoBorrow, [switch]$HoldRatios)
    $baseCases = foreach ($id in 'A','B','C','D','E') {
        Get-Model $id $A $Rate -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios
    }
    $weighted = [decimal]0
    $probabilityTotal = [decimal]0
    foreach ($item in $baseCases) {
        $weighted += $item.Value * $item.Probability
        $probabilityTotal += $item.Probability
    }
    if ($probabilityTotal -ne 1) { throw 'Probabilities must equal one.' }
    [pscustomobject]@{ Value=$weighted; Cases=$baseCases }
}

$base = Get-Portfolio $assumptions $baseRate
$lowRate = Get-Portfolio $assumptions ($baseRate-[decimal]0.01)
$highRate = Get-Portfolio $assumptions ($baseRate+[decimal]0.01)
$withoutBorrowing = Get-Portfolio $assumptions $baseRate -NoBorrow
$held = Get-Portfolio $assumptions $baseRate -HoldRatios
'Constants r={0}, g={1}, invested capital={2}, L={3:P4}, shares={4}, gross excess={5}, TRA PV={6:N2}' -f $baseRate,$assumptions.Growth,$latestIC,$debtShare,$assumptions.Shares,$grossExcess,$base.Cases[0].TraPV
'Weighted {0:N4}; low r {1:N4}; high r {2:N4}; no borrow {3:N4}; held {4:N4}' -f $base.Value,$lowRate.Value,$highRate.Value,$withoutBorrowing.Value,$held.Value
$results = for ($j=0; $j -lt 5; $j++) {
    $case = $base.Cases[$j]
    [pscustomobject]@{ Id=$case.Id; Probability=$case.Probability; Value=$case.Value; Unfloored=$case.Raw;
        PVYears=$case.PresentExplicit; PVTerminal=$case.PresentTerminal; Excess=$case.Excess;
        R=$case.Return; Reinvest=$case.ReinvestmentShare; Less100=$lowRate.Cases[$j].Value;
        Plus100=$highRate.Cases[$j].Value; NoDebt=$withoutBorrowing.Cases[$j].Value; Held=$held.Cases[$j].Value }
}
$results | Format-Table -AutoSize
$screen = foreach ($key in $ranges.Keys) {
    $bounds = $ranges[$key]
    $row = [ordered]@{}
    foreach ($assumption in $assumptions.Keys) { $row[$assumption] = $assumptions[$assumption] }
    $row[$key] = [decimal]$bounds[0]
    $lower = (Get-Portfolio $row $baseRate).Value
    $row[$key] = [decimal]$bounds[1]
    $upper = (Get-Portfolio $row $baseRate).Value
    [pscustomobject]@{ Driver=$key; Low=$bounds[0]; High=$bounds[1]; AtLow=$lower; AtHigh=$upper; Move=[math]::Abs($upper-$lower) }
}
$screen | Sort-Object Move -Descending | Format-Table -AutoSize
if ($WriteSchedules) {
    $label = if ($Initial) { 'initial' } else { 'final' }
    foreach ($case in $base.Cases) {
        if ($case.Schedule) {
            $case.Schedule | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$label-$($case.Id).csv")
        }
    }
    $base.Cases | Select-Object * -ExcludeProperty Schedule | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$label-terminal.csv")
    $screen | Sort-Object Move -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$label-evidence.csv")
    $results | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$label-values.csv")
}


