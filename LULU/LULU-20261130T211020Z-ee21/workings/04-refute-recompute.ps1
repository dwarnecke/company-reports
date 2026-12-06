param([switch]$CompareToHandoff)
$ErrorActionPreference = 'Stop'

# USD millions except rates and per-share values. Source inputs precede the computations.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$common = [decimal]105.594064
$exchangeable = [decimal]5.115961
$dilution = [decimal]0.021
$odds = [ordered]@{ A = [decimal]0.35; B = [decimal]0.20; C = [decimal]0.40; D = [decimal]0.05 }
$asOf = [datetime]'2026-11-30'
$fy26End = [datetime]'2027-01-31'
$fy25 = @{
    Revenue = 11102.600; Gross = 6284.132; EBIT = 2210.615; Net = 1579.183; DA = 496.228
    Capex = 680.802; SBC = 62.203; Acquisition = 0; OtherInvesting = 8.521; CFO = 1602.477
    Pretax = 2238.967; Tax = 659.784; Diluted = 119.068
}
$h125 = @{
    Revenue = 4895.879; Gross = 2860.328; EBIT = 962.439; Net = 685.477; DA = 234.244
    Capex = 330.161; SBC = 21.247; Acquisition = 0; OtherInvesting = 3.250; CFO = 209.722
    Pretax = 983.962; Tax = 298.485; Diluted = 120.262
}
$h126 = @{
    Revenue = 4887.234; Gross = 2800.696; EBIT = 730.599; Net = 524.271; DA = 277.667
    Capex = 277.056; SBC = 50.275; Acquisition = 0; OtherInvesting = 1.939; CFO = 589.278
    Pretax = 753.428; Tax = 229.157; Diluted = 114.201
}
# Filed signed cash movements in the order receivables, inventory, current prepaids,
# payables, accrued liabilities, accrued compensation; the remaining accounts follow.
$wcFY25 = [decimal[]]@(-65.755,-188.710,47.779,45.856,98.421,-24.737,-170.216,-70.351,-150.496,41.253,6.884,20.632)
$wcH125 = [decimal[]]@(-15.929,-237.903,69.037,91.154,-131.640,-61.249,-140.974,-33.330,-165.214,-59.616,-2.776,-30.885)
$wcH126 = [decimal[]]@(20.370,-14.350,16.308,21.715,-72.446,-63.487,-132.203,-40.626,22.805,-37.628,25.201,-0.299)
$q325TradeYtd = [decimal[]]@(-127.419,-517.484,46.697,72.810,70.108,-22.644,-57.270)
$q325TaxYtd = [decimal[]]@(-248.050,-126.764)
$fy25GiftBreakage = [decimal]37.766
$fy25Seg = [decimal[]]@(7847.044,1754.799,1500.757)
$h125Seg = [decimal[]]@(3432.775,760.999,702.105)
$q325Seg = [decimal[]]@(1733.382,465.362,367.176)
$h126Seg = [decimal[]]@(3237.982,885.490,763.762)
$q325Gross = [decimal]1425.916
$q2Sales = [decimal]2415.631
$q2EBIT = [decimal]453.653
$refund = [decimal]134.5
$refundInterest = [decimal]4.1
$refundAfterTaxEps = [decimal]0.86
$q2Diluted = [decimal]112.919

# Latest filed balance sheet.
$cash = [decimal]1389.737
$ar = [decimal]171.164
$inventory = [decimal]1711.450
$prepaids = [decimal]193.288
$taxReceivable = [decimal]479.948
$taxPayable = [decimal]67.375
$ppe = [decimal]2046.363
$intangible = [decimal]2.530
$goodwill = [decimal]185.840
$otherAssets = [decimal]332.644
$rou = [decimal]1947.077
$deferredTaxAssets = [decimal]24.537
$ap = [decimal]346.717
$accrued = [decimal]584.912
$compensation = [decimal]122.747
$gift = [decimal]277.318
$otherCurrentLiabs = [decimal]35.933
$leaseCurrent = [decimal]366.649
$leaseLong = [decimal]1774.478
$deferredTaxLiabs = [decimal]56.987
$otherLongLiabs = [decimal]60.288
$bookEquity = [decimal]4791.174
$bookDebt = [decimal]0

# Issuer guidance ranges and the model's date, timing and allocation judgments.
$guideQ3Revenue = [decimal[]]@(2290,2320)
$guideFYRevenue = [decimal[]]@(10350,10500)
$guideQ3EPS = [decimal[]]@(0.93,0.98)
$guideFYEPS = [decimal[]]@(9.48,9.73)
$guideQ3OM = [decimal]0.065
$guideFYOMReduction = [decimal]0.053
$guideQ3GMReduction = [decimal]0.025
$guideFYGMReduction = [decimal]0.008
$guideCapex = [decimal[]]@(680,700)
$q3ShareCount = [decimal]110.95
$q3MixShift = [decimal[]]@(-0.125,-0.09,0.01)
$q4MixShift = [decimal[]]@(-0.15,-0.02,0.03)
# September 3 management regional outlook: Q3 both international segments +3% to +5%,
# FY China high single digits and Rest mid-single digits. Midpoints, with Americas residual.
$q3InternationalGuidance = [decimal]0.04
$fyChinaGuidance = [decimal]0.08
$fyRestGuidance = [decimal]0.05
$earlyQuarter = [decimal]0.35
$earlyWorkingCapital = [decimal]0.25
$capexQ3Share = [decimal]0.48
$fy27HolidayCapex = [decimal]0.27
$preCutoffDA = [decimal]0.05
$stockCost = [decimal]0.0085
$preCutoffOther = [decimal]0.003
$repurchases = [decimal]330
$awardTax = [decimal]10
$minCash = [decimal]350
$accessReserve = [decimal]150
$taxFundingRate = [decimal]0.006
$taxWC = [decimal[]]@(0.035,0.032,0.029,0.027,0.026)

# Drivers transcribed from the report. Each segment string is comp / footprint.
# Cost tuples are product, other cost of sales, field and central expense.
$scenario = [ordered]@{
    A = @{
        Americas = '-1/1 2.5/1 3.5/1.5 3.25/1.25 3/1 2.75/0.85 2.55/0.75 2.45/0.65 2.3/0.6 2.2/0.55'
        China = '3/7 4/6 4/5 4/4 3.5/3.5 3.25/2.75 3/2 2.75/1.75 2.5/1.5 2.3/1.2'
        Rest = '2/5 3/5 3/4 3/3 2.8/2.7 2.6/2.4 2.5/2 2.3/1.7 2.15/1.45 2/1.2'
        SalesCost = @('30.5 14.2 27.4 11.75','30.1 13.9 27.15 11.5','29.9 13.6 26.95 11.3','29.8 13.4 26.75 11.2','30.1 13.3 26.85 11.2')
        FY27 = [decimal[]]@(0.548,0.142,0.535,0.195)
        Cap = [decimal[]]@(0.062,0.061,0.062,0.063,0.064)
        DA = [decimal[]]@(0.050,0.050,0.0495,0.049,0.049,0.049)
        WC = [decimal[]]@(0.074,0.075,0.077,0.079,0.080,0.078)
        Other = [decimal]0.0025; Tax = [decimal]0.295; G = [decimal]0.0275; FixedR = [decimal]0.14
    }
    B = @{
        Americas = '-4/0.5 -2/0 -1/0.5 0/0.5 0.5/0.75 1/0.65 1.25/0.5 1.5/0.5 1.65/0.45 1.75/0.4'
        China = '5/9 5/7 5/6 4.75/5.25 4.5/4.5 4.25/3.75 4/3 3.5/2.75 3/2.3 2.75/2.05'
        Rest = '3/6 3.5/5.5 3.75/4.75 3.5/4 3.25/3.25 3/3 2.9/2.6 2.7/2.3 2.5/2 2.4/1.6'
        SalesCost = @('30.9 15 28.25 12.5','30.7 14.7 28.15 12.3','30.5 14.5 28.05 12.1','30.4 14.3 27.95 11.9','30.4 14.2 27.75 11.6')
        FY27 = [decimal[]]@(0.540,0.125,0.527,0.176)
        Cap = [decimal[]]@(0.066,0.067,0.067,0.068,0.069)
        DA = [decimal[]]@(0.050,0.051,0.051,0.051,0.051,0.050)
        WC = [decimal[]]@(0.080,0.082,0.084,0.085,0.086,0.085)
        Other = [decimal]0.003; Tax = [decimal]0.30; G = [decimal]0.03; FixedR = [decimal]0.115
    }
    C = @{
        Americas = '-6/0 -2/-1 -1/-0.5 0.5/-0.5 1.2/0 1.4/0 1.5/0 1.65/0 1.7/0 1.75/0'
        China = '-2/5 -1/4 0/3 0.5/2 1/1.5 1.25/1 1.4/0.75 1.5/0.5 1.65/0.25 1.75/0'
        Rest = '-2/4 -1/3 0/2 0.5/1.5 1/1 1.2/0.8 1.4/0.6 1.5/0.5 1.6/0.3 1.7/0.2'
        SalesCost = @('33 15.1 29.05 12.6','33.7 14.8 28.95 12.6','33.8 14.6 28.75 12.5','33.7 14.4 28.55 12.3','33.5 14.4 28.35 12.1')
        FY27 = [decimal[]]@(0.524,0.108,0.511,0.156)
        Cap = [decimal[]]@(0.055,0.051,0.050,0.051,0.052)
        DA = [decimal[]]@(0.050,0.050,0.049,0.048,0.048,0.046)
        WC = [decimal[]]@(0.074,0.071,0.069,0.068,0.067,0.068)
        Other = [decimal]0.0015; Tax = [decimal]0.295; G = [decimal]0.0175; FixedR = $null
    }
}
$stress = @{
    Period = 3; Cash = [decimal]150; AR = [decimal]0.75; Inventory = [decimal]0.35; PPE = [decimal]0.18
    Brand = [decimal]200; Other = [decimal]75; Accrued = [decimal]0.75
    Gift = [decimal]0.50; Leases = [decimal]0.25; WindDown = [decimal]125
}
$apparelReturn = [decimal]0.1577
$histEquity = [decimal[]]@(3148.799,4232.081,4324.047,4961.840)
$histCash = [decimal[]]@(1154.867,2243.971,1984.336,1807.202)
$histEBIT = [decimal[]]@(2230.886,2505.697,2210.615)
$histTaxes = [decimal[]]@(625.545,761.461,659.784)
$histPretax = [decimal[]]@(2175.735,2576.077,2238.967)
$histCashTaxes = [decimal[]]@(824.213,579.178,1015.444)
$peer = @{
    Capital2024 = [decimal[]]@(5008.4,790.8,136.5,-345.4)
    Capital2025 = [decimal[]]@(5820.9,792.3,142.8,-652.3)
    EBIT = [decimal]701.8; LeaseInterest = [decimal]33.1; Net = [decimal]440.4; Tax = [decimal]184.1
}
$projectedCostSplit = @{
    TTMProduct = [decimal[]]@(3428.031,1461.924,1369.040)
    TTMOtherCost = [decimal[]]@(1390.437,759.114,666.511)
}

function Total($items) {
    $sum = [decimal]0
    foreach ($item in $items) { $sum += [decimal]$item }
    return $sum
}

function Match-Value([decimal]$computed, [decimal]$expected, [string]$name, [decimal]$tolerance = [decimal]0.000000001) {
    $errorSize = [Math]::Abs($computed - $expected)
    if ($errorSize -gt $tolerance) { throw "$name mismatch ($computed and $expected)." }
}

function Display($amounts, [string]$format = '0.00') {
    $parts = foreach ($amount in $amounts) {
        if ($amount -is [decimal]) { $amount.ToString($format, [cultureinfo]::InvariantCulture) }
        else { [string]$amount }
    }
    return ($parts -join ' | ')
}

$check = [decimal]1
for ($i = 1; $i -le 2; $i++) { $check *= [decimal]1.10 }
Match-Value ([decimal]121 / $check) 100 'Known discount test'
Match-Value (Total $odds.Values) 1 'Probability sum'
$r = $treasury + $erp
$shares = $common + $exchangeable + $dilution

$ttm = @{}
foreach ($label in $fy25.Keys) {
    $ttm[$label] = [decimal]$fy25[$label] + [decimal]$h126[$label] - [decimal]$h125[$label]
}
$ttm.Diluted = [decimal]$fy25.Diluted + ([decimal]$h126.Diluted - [decimal]$h125.Diluted) / 2
$ttmCoreWC = (Total $wcH125[0..5]) - (Total $wcFY25[0..5]) - (Total $wcH126[0..5])
$ttmAllWC = (Total $wcH125) - (Total $wcFY25) - (Total $wcH126)
$ttmExRefund = $ttm.EBIT - $refund
$ttmExRefundNet = $ttm.Net - $refundAfterTaxEps * $q2Diluted
$q2NormalizedMargin = ($q2EBIT - $refund) / $q2Sales
$ttmProduct = $projectedCostSplit.TTMProduct[0] + $projectedCostSplit.TTMProduct[1] - $projectedCostSplit.TTMProduct[2]
$ttmOtherCost = $projectedCostSplit.TTMOtherCost[0] + $projectedCostSplit.TTMOtherCost[1] - $projectedCostSplit.TTMOtherCost[2]
Match-Value ($ttm.Revenue - $ttmProduct - $ttmOtherCost) ($ttm.Gross - $refund) 'Underlying product and other cost of sales'

$fy26Rev = (Total $guideFYRevenue) / 2
$q3Rev = (Total $guideQ3Revenue) / 2
$q4Rev = $fy26Rev - $q3Rev - [decimal]$h126.Revenue
$q325Rev = Total $q325Seg
$q425Rev = [decimal]$fy25.Revenue - (Total $h125Seg) - $q325Rev
$q3Raw = for ($i = 0; $i -lt 3; $i++) { $q325Seg[$i] * (1 + $q3MixShift[$i]) }
$q4Raw = for ($i = 0; $i -lt 3; $i++) { ($fy25Seg[$i] - $h125Seg[$i] - $q325Seg[$i]) * (1 + $q4MixShift[$i]) }
$q3RawSum = Total $q3Raw
$q4RawSum = Total $q4Raw
$q4Alloc = foreach ($amount in $q4Raw) { $q4Rev * $amount / $q4RawSum }
$f26Alloc = for ($i = 0; $i -lt 3; $i++) { $h126Seg[$i] + $q3Rev * $q3Raw[$i] / $q3RawSum + $q4Alloc[$i] }
Match-Value (Total $f26Alloc) $fy26Rev 'Original FY26 segment revenue bridge'
$publishedQ3 = foreach ($amount in $q3Raw) { $q3Rev * $amount / $q3RawSum }
$guidedQ3China = $q325Seg[1] * (1 + $q3InternationalGuidance)
$guidedQ3Rest = $q325Seg[2] * (1 + $q3InternationalGuidance)
$guidedQ3 = [decimal[]]@(($q3Rev-$guidedQ3China-$guidedQ3Rest),$guidedQ3China,$guidedQ3Rest)
$guidedFYChina = $fy25Seg[1] * (1 + $fyChinaGuidance)
$guidedFYRest = $fy25Seg[2] * (1 + $fyRestGuidance)
$guidedFY = [decimal[]]@(($fy26Rev-$guidedFYChina-$guidedFYRest),$guidedFYChina,$guidedFYRest)
$guidedQ4 = for ($i=0; $i -lt 3; $i++) { $guidedFY[$i] - $h126Seg[$i] - $guidedQ3[$i] }
Match-Value (Total $guidedQ4) $q4Rev 'Corrected FY26 Q4 segment revenue bridge'
$q4Gross = $fy26Rev * ([decimal]$fy25.Gross / [decimal]$fy25.Revenue - $guideFYGMReduction) -
    [decimal]$h126.Gross - $q3Rev * ($q325Gross / $q325Rev - $guideQ3GMReduction)
$q4EBIT = $fy26Rev * ([decimal]$fy25.EBIT / [decimal]$fy25.Revenue - $guideFYOMReduction) -
    [decimal]$h126.EBIT - $q3Rev * $guideQ3OM
$q3Net = $q3ShareCount * (Total $guideQ3EPS) / 2
$f26Shares = ([decimal]$h126.Diluted * 2 + $q3ShareCount + $shares) / 4
$q4Net = ($f26Shares * (Total $guideFYEPS) / 2) - $q3Net - [decimal]$h126.Net
$preRevenue = $q3Rev + $earlyQuarter * $q4Rev
$preNet = $q3Net + $earlyQuarter * $q4Net
$h2Capex = (Total $guideCapex) / 2 - [decimal]$h126.Capex
$q4Capex = $h2Capex * (1 - $capexQ3Share)
$preCapex = $h2Capex - (1 - $earlyQuarter) * $q4Capex
$tradeSeasonQ3 = ((Total $q325TradeYtd) - (Total $wcH125[0..5]) - $wcH125[9]) * $q3Rev / $q325Rev
$tradeSeasonQ4 = ((Total $wcFY25[0..5]) + $wcFY25[9] - $fy25GiftBreakage - (Total $q325TradeYtd)) *
    $q4Rev / $q425Rev * $earlyWorkingCapital
$taxSeasonQ3 = ((Total $q325TaxYtd) - $wcH125[6] - $wcH125[8]) * $q3Rev / $q325Rev
$taxSeasonQ4 = ($wcFY25[6] + $wcFY25[8] - (Total $q325TaxYtd)) * $q4Rev / $q425Rev * $earlyWorkingCapital
$augTradeLiab = $ap + $accrued + $compensation + $gift + $otherCurrentLiabs
$augLeaseLiab = $leaseCurrent + $leaseLong
$augTradeWC = $ar + $inventory + $prepaids - $augTradeLiab
$augTaxWC = $taxReceivable - $taxPayable
$leaseNet = $rou - $augLeaseLiab
$constantAssets = $minCash + $goodwill + $deferredTaxAssets
$constantLiabs = $deferredTaxLiabs + $otherLongLiabs
$augLiabs = $augTradeLiab + $taxPayable + $augLeaseLiab + $constantLiabs + $bookDebt
Match-Value ($cash + $ar + $inventory + $prepaids + $taxReceivable + $ppe + $intangible + $otherAssets + $rou + $goodwill + $deferredTaxAssets) ($bookEquity + $augLiabs) 'Filed opening balance'
$investedCapital = $bookEquity + $bookDebt - $cash + $minCash
$L = $bookDebt / $investedCapital
$openTrade = $augTradeWC - $tradeSeasonQ3 - $tradeSeasonQ4
$openTax = $augTaxWC - $taxSeasonQ3 - $taxSeasonQ4
$openFixed = $ppe + $intangible + $preCapex - $preRevenue * $preCutoffDA
$openOther = $otherAssets + $preRevenue * $preCutoffOther
$preEquity = $bookEquity + $preNet + $preRevenue * $stockCost - $repurchases - $awardTax
$predateCash = $cash + $preNet + $preRevenue * ($preCutoffDA + $stockCost - $preCutoffOther) - $preCapex -
    $repurchases - $awardTax + $tradeSeasonQ3 + $tradeSeasonQ4 + $taxSeasonQ3 + $taxSeasonQ4
$surplus = $predateCash - $accessReserve - $minCash
$openingEquity = $preEquity - $surplus - $accessReserve
$grossOpeningAssets = $constantAssets + $openTrade + $augTradeLiab + $openTax + $taxPayable + $openFixed + $openOther + $rou
Match-Value ($grossOpeningAssets - $augLiabs) $openingEquity 'Cutoff opening balance'

function Audit-Case($inputs, [decimal]$rate, [decimal]$loanShare, [bool]$hold,
        [decimal[]]$annualAnchor = $f26Alloc, [decimal[]]$holidayAnchor = $q4Alloc,
        [bool]$reproduceRateShadow = $false) {
    $G = $inputs.G
    $baseR = if ($null -ne $inputs.FixedR) { $inputs.FixedR } elseif ($reproduceRateShadow) { $rate } else { $r }
    $termR = if ($null -eq $inputs.FixedR) { $rate } else { $inputs.FixedR }
    $drivers = @($inputs.Americas,$inputs.China,$inputs.Rest)
    $costs = foreach ($tuple in $inputs.SalesCost) { ,([decimal[]]($tuple -split ' ')) }
    $targetMargin = 1 - (Total $costs[4]) / 100 - $stockCost
    $terminalCapex = $inputs.DA[5] + ($G / $baseR) * $targetMargin * (1 - $inputs.Tax) -
        ($inputs.WC[5] + $taxWC[4]) * $G / (1 + $G) - $inputs.Other
    $grossFixed = $openFixed
    $longOther = $openOther
    $netWC = $openTrade + $openTax
    $equity = $openingEquity
    $debt = $bookDebt
    $discount = [decimal]1
    $discounted = [decimal]0
    $ledger = [System.Collections.Generic.List[object]]::new()

    $annualSeg = for ($j = 0; $j -lt 3; $j++) {
        $first = ($drivers[$j] -split ' ')[0] -split '/'
        $annualAnchor[$j] * (1 + (Total $first) / 100)
    }
    $q427Seg = for ($j = 0; $j -lt 3; $j++) { $annualSeg[$j] * $holidayAnchor[$j] / $annualAnchor[$j] }
    $f27Sales = Total $annualSeg
    $q427Sales = Total $q427Seg
    $afterCutoff = 1 - $earlyQuarter
    $prevSeg = @()
    foreach ($year in 1..10) {
        if ($year -eq 1) {
            $seg = for ($j = 0; $j -lt 3; $j++) {
                $annualSeg[$j] + $afterCutoff * ($holidayAnchor[$j] - $q427Seg[$j])
            }
        } else {
            $seg = for ($j = 0; $j -lt 3; $j++) {
                $driver = ($drivers[$j] -split ' ')[$year - 1] -split '/'
                $prevSeg[$j] * (1 + (Total $driver) / 100)
            }
        }
        $sales = Total $seg
        $beforeFade = [Math]::Min($year,5) - 1
        $fade = if ($hold) { [decimal]0 } else { [decimal][Math]::Max(0,$year-5) / 5 }
        $sbc = $stockCost * $sales
        if ($year -eq 1) {
            $grossProfit = $inputs.FY27[0] * $f27Sales + $afterCutoff * ($q4Gross - $inputs.FY27[2] * $q427Sales)
            $ebit = $inputs.FY27[1] * $f27Sales + $afterCutoff * ($q4EBIT - $inputs.FY27[3] * $q427Sales)
            $opex = $grossProfit - $sbc - $ebit
            $da = $inputs.DA[0] * ($f27Sales - $afterCutoff * $q427Sales) + $afterCutoff * $q4Rev * $preCutoffDA
            $capitalSpent = $inputs.Cap[0] * $f27Sales * (1 - $afterCutoff * $fy27HolidayCapex) + $afterCutoff * $q4Capex
        } else {
            $mixedCosts = for ($j = 0; $j -lt 4; $j++) {
                $costs[$beforeFade - 1][$j] + $fade * ($costs[4][$j] - $costs[$beforeFade - 1][$j])
            }
            $grossProfit = $sales * (1 - (Total $mixedCosts[0..1]) / 100)
            $opex = $sales * (Total $mixedCosts[2..3]) / 100
            $ebit = $grossProfit - $opex - $sbc
            $da = $sales * ($inputs.DA[$beforeFade] + $fade * ($inputs.DA[5] - $inputs.DA[$beforeFade]))
            $capitalSpent = $sales * ($inputs.Cap[$beforeFade] + $fade * ($terminalCapex - $inputs.Cap[$beforeFade]))
        }
        Match-Value ($grossProfit - $opex - $sbc) $ebit "P$year EBIT"
        $tradeWC = $sales * ($inputs.WC[$beforeFade] + $fade * ($inputs.WC[5] - $inputs.WC[$beforeFade]))
        $currentTaxWC = $sales * $taxWC[$beforeFade]
        $deltaWC = $tradeWC + $currentTaxWC - $netWC
        $netWC = $tradeWC + $currentTaxWC
        $cashOther = $sales * $inputs.Other
        $netInvestment = $capitalSpent - $da + $deltaWC + $cashOther
        $debtInterest = $debt * $treasury
        $newDebt = $loanShare * $netInvestment
        $debt += $newDebt
        $incomeTax = ($ebit - $debtInterest) * $inputs.Tax
        $net = $ebit - $debtInterest - $incomeTax
        $owner = $net + $da - $capitalSpent - $deltaWC - $cashOther + $newDebt
        $discount *= 1 + $rate
        $present = $owner / $discount
        $discounted += $present
        $grossFixed += $capitalSpent - $da
        $longOther += $cashOther
        $equity += $net - $owner
        $lease = $sales / $fy26Rev * $augLeaseLiab
        $liab = $constantLiabs + $sales / $fy26Rev * $augTradeLiab + $sales * $taxFundingRate + $lease + $debt
        $assets = ($liab - $debt - $constantLiabs) + $netWC + $grossFixed + $longOther + $constantAssets + $leaseNet
        Match-Value ($assets - $liab) $equity "P$year assets less liabilities"
        $ledger.Add([pscustomobject]@{
            P=$year; Seg=$seg; Sales=$sales; Gross=$grossProfit; Opex=$opex; SBC=$sbc; EBIT=$ebit; Tax=$incomeTax; Net=$net
            DA=$da; Capex=$capitalSpent; DeltaWC=$deltaWC; Other=$cashOther; Owner=$owner; PV=$present
            Fixed=$grossFixed; OtherAssets=$longOther; TradeWC=$tradeWC; TaxWC=$currentTaxWC
            Assets=$assets; Liabs=$liab; Equity=$equity; NOPAT=($ebit*(1-$inputs.Tax)); Investment=$netInvestment
        })
        $prevSeg = $seg
    }
    $last = $ledger[9]
    $nextNOPAT = $last.NOPAT * (1 + $G)
    $required = $nextNOPAT * $G / $termR
    if (!$hold -and $rate -eq $r) {
        $netRatioInvestment = ($last.Capex - $last.DA + $last.Other) * (1 + $G) + ($last.TradeWC + $last.TaxWC) * $G
        Match-Value $required $netRatioInvestment 'P11 aggregate net investment'
    }
    $nextOwner = $nextNOPAT - $debt * $treasury * (1 - $inputs.Tax) - $required * (1 - $loanShare)
    $terminal = $nextOwner / ($rate - $G)
    $pvTerminal = $terminal / $discount
    $unfloored = ($discounted + $pvTerminal + $surplus) / $shares
    return [pscustomobject]@{
        Rows=$ledger; PerShare=[Math]::Max([decimal]0,$unfloored); Raw=$unfloored; Explicit=$discounted
        TV=$terminal; PVTerminal=$pvTerminal; R=$termR; Reinvest=$required; NextNOPAT=$nextNOPAT; NextOwner=$nextOwner
    }
}

function Read-PublishedRows($text, $id) {
    $heading = [regex]::Match($text, ('(?m)^### '+$id+' [^\r\n]+'))
    $block = $text.Substring($heading.Index + $heading.Length)
    $next = [regex]::Match($block,'(?m)^### ')
    if ($next.Success) { $block = $block.Substring(0,$next.Index) }
    foreach ($line in ($block -split '\r?\n')) {
        if ($line -match '^\|\s*(?:10|[1-9])\s*\|') {
            $clean = $line.Trim('|').Replace(',','').Replace([char]0x2212,'-')
            ,([decimal[]]($clean -split '\|' | ForEach-Object { $_.Trim() }))
        }
    }
}

Write-Output ('Rate and probabilities (r, shares, probability sum, L): ' + (Display @($r,$shares,(Total $odds.Values),$L) '0.000000'))
foreach ($label in ('Revenue','Gross','EBIT','Net','DA','Capex','SBC','Acquisition','OtherInvesting','CFO','Pretax','Tax','Diluted')) {
    Write-Output ("TTM $label " + (Display @($ttm[$label]) '0.0000'))
}
Write-Output ('TTM core WC, all operating WC, refund-excluded EBIT and net, Q2 refund-excluded EBIT margin %: ' +
    (Display @($ttmCoreWC,$ttmAllWC,$ttmExRefund,$ttmExRefundNet,($q2NormalizedMargin*100)) '0.0000'))
Write-Output ('P1 day split, FY26 Q3/Q4 sales, inferred Q4 gross and EBIT, cutoff cash, excess cash, invested capital: ' +
    (Display @(($fy26End-$asOf).Days,($asOf.AddYears(1)-$fy26End).Days,$q3Rev,$q4Rev,$q4Gross,$q4EBIT,$predateCash,$surplus,$investedCapital) '0.0000'))

$published = if ($CompareToHandoff) { Get-Content -Raw -Encoding UTF8 -LiteralPath '..\03-model.md' }
$weighted = [decimal]0
$correctedWeighted = [decimal]0
$baseValues = @{}
$correctedValues = @{}
$downRate = $r - [decimal]0.01
$upRate = $r + [decimal]0.01
foreach ($i in 0..2) {
    $effectiveTax = $histTaxes[$i]/$histPretax[$i]
    $avgCapital = ($histEquity[$i]+$histEquity[$i+1]-$histCash[$i]-$histCash[$i+1])/2 + $minCash
    Write-Output ('Historical year, ROIC%, effective tax%, cash tax%: ' +
        (Display @((2023+$i),($histEBIT[$i]*(1-$effectiveTax)/$avgCapital*100),($effectiveTax*100),($histCashTaxes[$i]/$histPretax[$i]*100))))
}
Write-Output ('Original quarterly and annual segment anchors, Q3 / Q4 / FY: ' + (Display (@($publishedQ3)+@($q4Alloc)+@($f26Alloc))))
Write-Output ('Corrected quarterly and annual segment anchors, Q3 / Q4 / FY: ' + (Display (@($guidedQ3)+@($guidedQ4)+@($guidedFY))))
Write-Output ('Corrected Americas Q3 and FY growth %, residual: ' +
    (Display @((($guidedQ3[0]/$q325Seg[0]-1)*100),(($guidedFY[0]/$fy25Seg[0]-1)*100))))
foreach ($id in $scenario.Keys) {
    $case = $scenario[$id]
    $val = Audit-Case $case $r $L $false
    $baseValues[$id] = $val
    $weighted += $odds[$id] * $val.PerShare
    $low = Audit-Case $case ($r - [decimal]0.01) $L $false
    $high = Audit-Case $case ($r + [decimal]0.01) $L $false
    $unlevered = Audit-Case $case $r 0 $false
    $fixed = Audit-Case $case $r $L $true
    $minOwner = $val.Rows[0].Owner
    $last = $val.Rows[9]
    $fifth = $val.Rows[4]
    $nextCapital = [decimal]0
    $pnl = [System.Collections.Generic.List[object]]::new()
    $cashflow = [System.Collections.Generic.List[object]]::new()
    foreach ($row in $val.Rows) {
        $minOwner = [Math]::Min($minOwner,$row.Owner)
        if ($row.P -gt 5) { $nextCapital += $row.Investment }
        $pnl.Add(@($row.P,$row.Seg[0],$row.Seg[1],$row.Seg[2],$row.Sales,$row.Gross,$row.Opex,$row.SBC,$row.EBIT,$row.Tax,$row.Net))
        $cashflow.Add(@($row.P,$row.DA,$row.Capex,$row.DeltaWC,$row.Other,$row.Owner,$row.PV,$row.Fixed,$row.OtherAssets,$row.TradeWC,$row.TaxWC,$row.Assets,$row.Liabs,$row.Equity))
    }
    if ($CompareToHandoff) {
        $reference = @(Read-PublishedRows $published $id)
        $compareRows = @($pnl.ToArray()) + @($cashflow.ToArray())
        Match-Value $reference.Count $compareRows.Count "$id published schedule row count"
        for ($i=0; $i -lt $compareRows.Count; $i++) {
            Match-Value $reference[$i].Count $compareRows[$i].Count "$id row $i column count"
            for ($j=0; $j -lt $compareRows[$i].Count; $j++) {
                Match-Value $compareRows[$i][$j] $reference[$i][$j] "$id row $i column $j" ([decimal]0.005000001)
            }
        }
    }
    Write-Output ("$id P1 sales, margins, owner CF; P10 margin and growth: " +
        (Display @($val.Rows[0].Sales,($val.Rows[0].Gross/$val.Rows[0].Sales*100),
        ($val.Rows[0].EBIT/$val.Rows[0].Sales*100),$val.Rows[0].Owner,($last.EBIT/$last.Sales*100),
        (($last.Sales/$val.Rows[8].Sales-1)*100))))
    Write-Output ("$id P11 NOPAT, reinvestment, cash flow, TV, explicit PV, terminal PV, raw/share: " +
        (Display @($val.NextNOPAT,$val.Reinvest,$val.NextOwner,$val.TV,$val.Explicit,$val.PVTerminal,$val.Raw)))
    Write-Output ("$id value and four sensitivities: " +
        (Display @($val.PerShare,$low.PerShare,$high.PerShare,$unlevered.PerShare,$fixed.PerShare)))
    Write-Output ("$id EBIT per incremental sales P1-5 and P5-10, P5-10 net investments and NOPAT change/investment, minimum annual owner CF: " +
        (Display @((($fifth.EBIT-$val.Rows[0].EBIT)/($fifth.Sales-$val.Rows[0].Sales)*100),
        (($last.EBIT-$fifth.EBIT)/($last.Sales-$fifth.Sales)*100),$nextCapital,(($last.NOPAT-$fifth.NOPAT)/$nextCapital*100),$minOwner)))
    if ($id -eq 'C') {
        $oldDown = Audit-Case $case $downRate $L $false $f26Alloc $q4Alloc $true
        $oldUp = Audit-Case $case $upRate $L $false $f26Alloc $q4Alloc $true
        Write-Output ('R1 reproduction: C down/up with shadowing, followed by fixed explicit capex: ' +
            (Display @($oldDown.PerShare,$oldUp.PerShare,$low.PerShare,$high.PerShare)))
    }
    $corrected = Audit-Case $case $r $L $false $guidedFY $guidedQ4
    $correctedLow = Audit-Case $case $downRate $L $false $guidedFY $guidedQ4
    $correctedHigh = Audit-Case $case $upRate $L $false $guidedFY $guidedQ4
    $correctedNoDebt = Audit-Case $case $r 0 $false $guidedFY $guidedQ4
    $correctedFixed = Audit-Case $case $r $L $true $guidedFY $guidedQ4
    $correctedValues[$id] = $corrected
    $correctedWeighted += $odds[$id] * $corrected.PerShare
    Write-Output ("$id corrected base, down, up, no debt, fixed ratios, /share delta, weighted delta: " +
        (Display @($corrected.PerShare,$correctedLow.PerShare,$correctedHigh.PerShare,$correctedNoDebt.PerShare,$correctedFixed.PerShare,
        ($corrected.PerShare-$val.PerShare),($odds[$id]*($corrected.PerShare-$val.PerShare))) '0.000000'))
    $correctedP1 = $corrected.Rows[0]
    $correctedP10 = $corrected.Rows[9]
    Write-Output ("$id corrected P1 sales, EBIT, owner CF, P10 sales and growth, P11 NOPAT, investment, owner CF, TV, PV explicit, PV terminal: " +
        (Display @($correctedP1.Sales,$correctedP1.EBIT,$correctedP1.Owner,$correctedP10.Sales,
        (($correctedP10.Sales/$corrected.Rows[8].Sales-1)*100),$corrected.NextNOPAT,$corrected.Reinvest,$corrected.NextOwner,$corrected.TV,$corrected.Explicit,$corrected.PVTerminal)))
}

if ($CompareToHandoff) { Write-Output 'Matched all 60 published annual schedule rows, within display rounding.' }
Write-Output 'Corrected annual owner cash flow, A/B/C. Each annual balance was checked before rounding.'
foreach ($period in 1..10) {
    $i = $period - 1
    Write-Output (Display @($period,$correctedValues.A.Rows[$i].Owner,$correctedValues.B.Rows[$i].Owner,$correctedValues.C.Rows[$i].Owner))
}

$eventAssets = $stress.Cash + $ar*$stress.AR + $inventory*$stress.Inventory + $ppe*$stress.PPE + $stress.Brand + $stress.Other
$eventClaims = $ap + $compensation + $otherCurrentLiabs + $taxPayable + $otherLongLiabs +
    $stress.Accrued*$accrued + $stress.Gift*$gift + $stress.Leases*$augLeaseLiab + $stress.WindDown
$eventResidual = $eventAssets - $eventClaims
$discountToEvent = [decimal]1
for ($i=0; $i -lt $stress.Period; $i++) { $discountToEvent *= 1 + $r }
$rawD = $eventResidual / $discountToEvent / $shares
$floorD = [Math]::Max([decimal]0,$rawD)
$weighted += $odds.D * $floorD
$correctedWeighted += $odds.D * $floorD
$peerAverageCapital = ((Total $peer.Capital2024) + (Total $peer.Capital2025)) / 2
$peerNopat = ($peer.EBIT - $peer.LeaseInterest) * $peer.Net / ($peer.Net + $peer.Tax)
$bEnd = $correctedValues.B.Rows[9]
$chinaShare = $bEnd.Seg[1]/$bEnd.Sales
$exportShare = ($bEnd.Seg[1]+$bEnd.Seg[2])/$bEnd.Sales
$localRIfChina = $chinaShare / (1/$baseValues.B.R - (1-$chinaShare)/$r)
$localRIfInternational = $exportShare / (1/$baseValues.B.R - (1-$exportShare)/$r)
$necessaryProtectedShare = (1/$r-1/$baseValues.B.R)/(1/$r-1/$apparelReturn)
Write-Output ('D assets, claims, unfloored residual, unrounded/share and floor/share: ' + (Display @($eventAssets,$eventClaims,$eventResidual,$rawD,$floorD)))
Write-Output ('Amer Sports capital, NOPAT, ROIC%; B China, international sales share%, implied protected local return at each, necessary protected share at benchmark: ' +
    (Display @($peerAverageCapital,$peerNopat,($peerNopat/$peerAverageCapital*100),($chinaShare*100),($exportShare*100),
    ($localRIfChina*100),($localRIfInternational*100),($necessaryProtectedShare*100))))
Write-Output ('Weighted equity per share, original, corrected and delta: ' +
    (Display @($weighted,$correctedWeighted,($correctedWeighted-$weighted)) '0.000000'))
