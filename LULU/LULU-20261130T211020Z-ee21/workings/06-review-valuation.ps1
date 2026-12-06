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
}
$h125 = @{
    Revenue = 4895.879; Gross = 2860.328; EBIT = 962.439; Net = 685.477; DA = 234.244
    Capex = 330.161; SBC = 21.247; Acquisition = 0; OtherInvesting = 3.250; CFO = 209.722
}
$h126 = @{
    Revenue = 4887.234; Gross = 2800.696; EBIT = 730.599; Net = 524.271; DA = 277.667
    Capex = 277.056; SBC = 50.275; Acquisition = 0; OtherInvesting = 1.939; CFO = 589.278
    Diluted = 114.201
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

# Printed comparison figures are used only in assertions after the recomputation.
$history = [ordered]@{
    A = @{ Name = 'Core demand recovers'; Original = [decimal]169.55; Revised = [decimal]169.87; Sensitivity = [decimal[]]@(200.15,147.59,169.87,172.48) }
    B = @{ Name = 'International demand compounds'; Original = [decimal]125.44; Revised = [decimal]126.01; Sensitivity = [decimal[]]@(149.31,109.09,126.01,123.11) }
    C = @{ Name = 'Premium position erodes'; Original = [decimal]80.37; Revised = [decimal]80.48; Sensitivity = [decimal[]]@(90.10,72.78,80.48,79.01) }
    D = @{ Name = 'Forced financial restructuring'; Original = [decimal]0; Revised = [decimal]0 }
}

function Add-Amounts($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    return $total
}

function Require-Amount([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([Math]::Abs($actual - $expected) -gt [decimal]0.000000001) {
        throw "$label differs. Expected $expected and calculated $actual."
    }
}

function Round-Cents([decimal]$value) {
    return [Math]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

function Write-Amounts([string]$label, [decimal[]]$amounts) {
    $rendered = foreach ($amount in $amounts) { $amount.ToString('0.000000', [CultureInfo]::InvariantCulture) }
    Write-Output ($label + ' | ' + ($rendered -join ' | '))
}

Require-Amount (121 / ([decimal]1.1 * [decimal]1.1)) 100 'Two-year present value of 121 at ten percent'

$discountRate = $treasury + $erp
$shareCount = $common + $exchangeable + $dilution
$totalOdds = Add-Amounts $odds.Values
Require-Amount $totalOdds 1 'Probability sum'
foreach ($probability in $odds.Values) {
    $step = if ($probability -lt [decimal]0.1) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability -le 0 -or $probability % $step -ne 0) { throw 'Probability step failed.' }
}
Require-Amount ($fy26End - $asOf).Days 62 'Post-cutoff days of FY2026'
Require-Amount ($asOf.AddYears(1) - $fy26End).Days 303 'Pre-cutoff days of FY2027'

$trailing = @{}
foreach ($line in @('Revenue','Gross','EBIT','Net','DA','Capex','SBC','Acquisition','OtherInvesting','CFO')) {
    $trailing[$line] = [decimal]$fy25[$line] - [decimal]$h125[$line] + [decimal]$h126[$line]
}
$trailingCore = (Add-Amounts $wcH125[0..5]) - (Add-Amounts $wcFY25[0..5]) - (Add-Amounts $wcH126[0..5])
$trailingOtherWc = (Add-Amounts $wcH125[6..11]) - (Add-Amounts $wcFY25[6..11]) - (Add-Amounts $wcH126[6..11])
$underlyingTrailingEbit = $trailing.EBIT - $refund
$underlyingTrailingNet = $trailing.Net - $refundAfterTaxEps * $q2Diluted
$underlyingQ2Margin = ($q2EBIT - $refund) / $q2Sales
Write-Amounts 'TTM sales / gross / EBIT / net / D&A / capex / SBC / acquisitions / other investing / CFO' @(
    $trailing.Revenue,$trailing.Gross,$trailing.EBIT,$trailing.Net,$trailing.DA,$trailing.Capex,$trailing.SBC,
    $trailing.Acquisition,$trailing.OtherInvesting,$trailing.CFO)
Write-Amounts 'Core operating WC / all operating WC / normalized EBIT / normalized net / normalized Q2 EBIT margin' @(
    $trailingCore,($trailingCore + $trailingOtherWc),$underlyingTrailingEbit,$underlyingTrailingNet,$underlyingQ2Margin)

$annualSales = (Add-Amounts $guideFYRevenue) / 2
$quarterThreeSales = (Add-Amounts $guideQ3Revenue) / 2
$quarterFourSales = $annualSales - [decimal]$h126.Revenue - $quarterThreeSales
$priorQ3Sales = Add-Amounts $q325Seg
$priorQ4Sales = [decimal]$fy25.Revenue - [decimal]$h125.Revenue - $priorQ3Sales
Require-Amount (Add-Amounts $h126Seg) ([decimal]$h126.Revenue) 'Reported H1 segment total'
Require-Amount (Add-Amounts $h125Seg) ([decimal]$h125.Revenue) 'Reported prior H1 segment total'

$priorQ4ByRegion = foreach ($i in 0..2) { $fy25Seg[$i] - $h125Seg[$i] - $q325Seg[$i] }
$oldQ3Weights = foreach ($i in 0..2) { $q325Seg[$i] * (1 + $q3MixShift[$i]) }
$oldQ4Weights = foreach ($i in 0..2) { $priorQ4ByRegion[$i] * (1 + $q4MixShift[$i]) }
$oldQ3ByRegion = foreach ($amount in $oldQ3Weights) { $quarterThreeSales * ($amount / (Add-Amounts $oldQ3Weights)) }
$oldQ4ByRegion = foreach ($amount in $oldQ4Weights) { $quarterFourSales * ($amount / (Add-Amounts $oldQ4Weights)) }
$oldAnnualByRegion = foreach ($i in 0..2) { $h126Seg[$i] + $oldQ3ByRegion[$i] + $oldQ4ByRegion[$i] }

$q3China = $q325Seg[1] * (1 + $q3InternationalGuidance)
$q3Rest = $q325Seg[2] * (1 + $q3InternationalGuidance)
$fyChina = $fy25Seg[1] * (1 + $fyChinaGuidance)
$fyRest = $fy25Seg[2] * (1 + $fyRestGuidance)
$newQ3ByRegion = @(($quarterThreeSales - $q3China - $q3Rest), $q3China, $q3Rest)
$newAnnualByRegion = @(($annualSales - $fyChina - $fyRest), $fyChina, $fyRest)
$newQ4ByRegion = foreach ($i in 0..2) { $newAnnualByRegion[$i] - $newQ3ByRegion[$i] - $h126Seg[$i] }
Require-Amount (Add-Amounts $oldAnnualByRegion) $annualSales 'Original forecast-year sales'
Require-Amount (Add-Amounts $newAnnualByRegion) $annualSales 'Corrected forecast-year sales'
Require-Amount (Add-Amounts $newQ4ByRegion) $quarterFourSales 'Corrected holiday sales'
Write-Amounts 'Corrected starting regional sales, FY2026' $newAnnualByRegion
Write-Amounts 'Corrected holiday regional sales, FY2026 Q4' $newQ4ByRegion
$priorQ3International = $q325Seg[1] + $q325Seg[2]
$strongestQ3Americas = $guideQ3Revenue[1] - $priorQ3International * [decimal]1.03
Write-Amounts 'Q3 Americas growth at chosen midpoints and at high group sales with low international growth, percent' @(
    (100 * ($newQ3ByRegion[0] / $q325Seg[0] - 1)), (100 * ($strongestQ3Americas / $q325Seg[0] - 1)))

$quarterFourEbit = $annualSales * ([decimal]$fy25.EBIT / [decimal]$fy25.Revenue - $guideFYOMReduction) -
    ($quarterThreeSales * $guideQ3OM + [decimal]$h126.EBIT)
$quarterFourGross = $annualSales * ([decimal]$fy25.Gross / [decimal]$fy25.Revenue - $guideFYGMReduction) -
    ($quarterThreeSales * ($q325Gross / $priorQ3Sales - $guideQ3GMReduction) + [decimal]$h126.Gross)
$quarterThreeNet = $q3ShareCount * ((Add-Amounts $guideQ3EPS) / 2)
$guidedDilution = ([decimal]$h126.Diluted + $q3ShareCount / 2 + $shareCount / 2) / 2
$quarterFourNet = $guidedDilution * ((Add-Amounts $guideFYEPS) / 2) - $quarterThreeNet - [decimal]$h126.Net
$remainingHoliday = 1 - $earlyQuarter
$preSales = $quarterThreeSales + $earlyQuarter * $quarterFourSales
$preNetIncome = $quarterThreeNet + $earlyQuarter * $quarterFourNet
$unspentCapex = (Add-Amounts $guideCapex) / 2 - [decimal]$h126.Capex
$holidayCapex = $unspentCapex * (1 - $capexQ3Share)
$cutoffCapex = $unspentCapex * $capexQ3Share + $holidayCapex * $earlyQuarter
$tradeH125 = (Add-Amounts $wcH125[0..5]) + $wcH125[9]
$tradeFY25 = (Add-Amounts $wcFY25[0..5]) + $wcFY25[9] - $fy25GiftBreakage
$tradeQ325 = Add-Amounts $q325TradeYtd
$taxH125 = $wcH125[6] + $wcH125[8]
$taxFY25 = $wcFY25[6] + $wcFY25[8]
$taxQ325 = Add-Amounts $q325TaxYtd
$q3SeasonScale = $quarterThreeSales / $priorQ3Sales
$holidaySeasonScale = $earlyWorkingCapital * $quarterFourSales / $priorQ4Sales
$tradeMovement = ($tradeQ325 - $tradeH125) * $q3SeasonScale + ($tradeFY25 - $tradeQ325) * $holidaySeasonScale
$taxMovement = ($taxQ325 - $taxH125) * $q3SeasonScale + ($taxFY25 - $taxQ325) * $holidaySeasonScale
$tradeLiabs = Add-Amounts @($ap,$accrued,$compensation,$gift,$otherCurrentLiabs)
$leaseLiabs = $leaseCurrent + $leaseLong
$leaseNetAssets = $rou - $leaseLiabs
$fixedNetAssets = $minCash + $goodwill + $deferredTaxAssets - $deferredTaxLiabs - $otherLongLiabs
$startingTradeWC = $ar + $inventory + $prepaids - $tradeLiabs - $tradeMovement
$startingTaxWC = $taxReceivable - $taxPayable - $taxMovement
$startingPpe = $ppe + $intangible + $cutoffCapex - $preSales * $preCutoffDA
$startingOther = $otherAssets + $preSales * $preCutoffOther
$cutoffCash = $cash + $preNetIncome + $preSales * ($preCutoffDA + $stockCost - $preCutoffOther) +
    $tradeMovement + $taxMovement - $cutoffCapex - $repurchases - $awardTax
$excessCash = $cutoffCash - $minCash - $accessReserve
$startingEquity = $bookEquity + $preNetIncome + $preSales * $stockCost - $repurchases - $awardTax - $cutoffCash + $minCash
Require-Amount ($fixedNetAssets + $leaseNetAssets + $startingTradeWC + $startingTaxWC + $startingPpe + $startingOther) `
    ($startingEquity + $bookDebt) 'November operating balance sheet'
$borrowingShare = $bookDebt / ($bookEquity + $bookDebt - $cash + $minCash)
Require-Amount $borrowingShare 0 'No financing debt at the valuation date'
Write-Amounts 'Group Q3 and Q4 sales / Q4 gross and EBIT / cutoff cash / excess cash' @(
    $quarterThreeSales,$quarterFourSales,$quarterFourGross,$quarterFourEbit,$cutoffCash,$excessCash)

function Measure-Outcome($drivers, [decimal[]]$annualByRegion, [decimal[]]$holidayByRegion,
    [decimal]$presentValueRate, [decimal]$newDebtShare, [switch]$Freeze, [switch]$LegacyRateCollision) {
    $g = $drivers.G
    $terminalReturn = if ($null -eq $drivers.FixedR) { $presentValueRate } else { $drivers.FixedR }
    $capexReturn = if ($LegacyRateCollision) { $terminalReturn } elseif ($null -eq $drivers.FixedR) {
        $discountRate
    } else { $drivers.FixedR }

    $costRate = foreach ($entry in $drivers.SalesCost) { (Add-Amounts ($entry -split ' ')) / 100 }
    $endingMargin = 1 - $costRate[4] - $stockCost
    $capexEnd = $drivers.DA[5] - $drivers.Other + $g / $capexReturn * $endingMargin * (1 - $drivers.Tax) -
        $g / (1 + $g) * ($drivers.WC[5] + $taxWC[4])
    $paths = @($drivers.Americas, $drivers.China, $drivers.Rest)
    $regionalRates = foreach ($path in $paths) {
        ,@($path -split ' ' | ForEach-Object { (Add-Amounts ($_ -split '/')) / 100 })
    }
    $fy27Full = [decimal]0
    $fy27Holiday = [decimal]0
    $currentSales = [decimal[]]::new(3)
    foreach ($i in 0..2) {
        $regionalMultiplier = 1 + $regionalRates[$i][0]
        $wholeYear = $annualByRegion[$i] * $regionalMultiplier
        $holiday = $holidayByRegion[$i] * $regionalMultiplier
        $fy27Full += $wholeYear
        $fy27Holiday += $holiday
        $currentSales[$i] = $wholeYear + $remainingHoliday * ($holidayByRegion[$i] - $holiday)
    }

    $tradeWcOld = $startingTradeWC
    $taxWcOld = $startingTaxWC
    $operatingCapital = $startingPpe + $startingOther
    $equity = $startingEquity
    $outstandingDebt = $bookDebt
    $factor = [decimal]1
    $explicitPv = [decimal]0
    $ledger = [System.Collections.Generic.List[object]]::new()
    foreach ($period in 1..10) {
        $costYear = [Math]::Min($period, 5)
        $fade = [decimal]0
        if (!$Freeze -and $period -gt 5) { $fade = [decimal]($period - 5) / 5 }
        if ($period -gt 1) {
            foreach ($i in 0..2) { $currentSales[$i] *= 1 + $regionalRates[$i][$period - 1] }
        }
        $sales = Add-Amounts $currentSales
        if ($period -eq 1) {
            $ebit = $fy27Full * $drivers.FY27[1] + $remainingHoliday * ($quarterFourEbit - $fy27Holiday * $drivers.FY27[3])
            $da = $drivers.DA[0] * ($fy27Full - $remainingHoliday * $fy27Holiday) + $remainingHoliday * $quarterFourSales * $preCutoffDA
            $capex = $drivers.Cap[0] * $fy27Full * (1 - $remainingHoliday * $fy27HolidayCapex) + $remainingHoliday * $holidayCapex
        } else {
            $explicitMargin = 1 - $stockCost - $costRate[$costYear - 2]
            $ebit = $sales * ($explicitMargin * (1 - $fade) + $endingMargin * $fade)
            $da = $sales * ($drivers.DA[$costYear - 1] * (1 - $fade) + $drivers.DA[5] * $fade)
            $capex = $sales * ($drivers.Cap[$costYear - 1] * (1 - $fade) + $capexEnd * $fade)
        }
        $tradeWcNew = $sales * ($drivers.WC[$costYear - 1] * (1 - $fade) + $drivers.WC[5] * $fade)
        $taxWcNew = $sales * $taxWC[$costYear - 1]
        $workingInvestment = ($tradeWcNew - $tradeWcOld) + ($taxWcNew - $taxWcOld)
        $tradeWcOld = $tradeWcNew
        $taxWcOld = $taxWcNew
        $otherInvestment = $drivers.Other * $sales
        $investment = $capex - $da + $otherInvestment + $workingInvestment
        $netIncome = ($ebit - $outstandingDebt * $treasury) * (1 - $drivers.Tax)
        $netBorrowing = $investment * $newDebtShare
        $outstandingDebt += $netBorrowing
        $cashToOwners = $netIncome - $investment + $netBorrowing
        $factor *= 1 + $presentValueRate
        $explicitPv += $cashToOwners / $factor
        $operatingCapital += $capex - $da + $otherInvestment
        $equity += $netIncome - $cashToOwners
        $netOps = $operatingCapital + $tradeWcNew + $taxWcNew + $fixedNetAssets + $leaseNetAssets
        Require-Amount $netOps ($outstandingDebt + $equity) "Operating balance, P$period"
        $ledger.Add([pscustomobject]@{ Sales = $sales; Ebit = $ebit; OwnerCash = $cashToOwners; Capex = $capex; DA = $da })
    }

    $terminalNopat = $ebit * (1 - $drivers.Tax) * (1 + $g)
    $terminalInvestment = $terminalNopat * $g / $terminalReturn
    if ($presentValueRate -eq $discountRate -and !$Freeze) {
        $terminalFromRatios = ($capex - $da + $otherInvestment) * (1 + $g) + ($tradeWcNew + $taxWcNew) * $g
        Require-Amount $terminalFromRatios $terminalInvestment 'P11 reinvestment from P10 ratios'
    }
    $terminalCash = $terminalNopat - $outstandingDebt * $treasury * (1 - $drivers.Tax) - $terminalInvestment * (1 - $newDebtShare)
    $terminalValue = $terminalCash / ($presentValueRate - $g)
    $terminalPv = $terminalValue / $factor
    $raw = ($explicitPv + $terminalPv + $excessCash) / $shareCount
    return [pscustomobject]@{
        Value = [Math]::Max([decimal]0, $raw); Rows = $ledger; ExplicitPv = $explicitPv; TerminalPv = $terminalPv
        TerminalValue = $terminalValue; TerminalCash = $terminalCash; TerminalNopat = $terminalNopat; TerminalInvestment = $terminalInvestment
    }
}

$lowRate = $discountRate - [decimal]0.01
$highRate = $discountRate + [decimal]0.01
$originalWeighted = [decimal]0
$reviewedWeighted = [decimal]0
$roundedWeighted = [decimal]0
$outputRows = [System.Collections.Generic.List[object]]::new()
foreach ($id in @('A','B','C')) {
    $case = $scenario[$id]
    $previous = Measure-Outcome $case $oldAnnualByRegion $oldQ4ByRegion $discountRate $borrowingShare
    $revised = Measure-Outcome $case $newAnnualByRegion $newQ4ByRegion $discountRate $borrowingShare
    $low = Measure-Outcome $case $newAnnualByRegion $newQ4ByRegion $lowRate $borrowingShare
    $high = Measure-Outcome $case $newAnnualByRegion $newQ4ByRegion $highRate $borrowingShare
    $noDebt = Measure-Outcome $case $newAnnualByRegion $newQ4ByRegion $discountRate 0
    $frozen = Measure-Outcome $case $newAnnualByRegion $newQ4ByRegion $discountRate $borrowingShare -Freeze
    $rounded = Round-Cents $revised.Value
    Require-Amount (Round-Cents $previous.Value) $history[$id].Original "$id original outcome table"
    Require-Amount $rounded $history[$id].Revised "$id revised outcome table"
    $sensitivities = @($low.Value, $high.Value, $noDebt.Value, $frozen.Value)
    foreach ($i in 0..3) {
        Require-Amount (Round-Cents $sensitivities[$i]) $history[$id].Sensitivity[$i] "$id published sensitivity $($i + 1)"
    }
    foreach ($i in 0..9) {
        Require-Amount $low.Rows[$i].Capex $revised.Rows[$i].Capex "$id low-rate explicit capex"
        Require-Amount $high.Rows[$i].Capex $revised.Rows[$i].Capex "$id high-rate explicit capex"
    }

    if ($id -eq 'C') {
        $originalLow = Measure-Outcome $case $oldAnnualByRegion $oldQ4ByRegion $lowRate $borrowingShare -LegacyRateCollision
        $originalHigh = Measure-Outcome $case $oldAnnualByRegion $oldQ4ByRegion $highRate $borrowingShare -LegacyRateCollision
        $isolatedLow = Measure-Outcome $case $oldAnnualByRegion $oldQ4ByRegion $lowRate $borrowingShare
        $isolatedHigh = Measure-Outcome $case $oldAnnualByRegion $oldQ4ByRegion $highRate $borrowingShare
        $originalCollisionBase = Measure-Outcome $case $oldAnnualByRegion $oldQ4ByRegion $discountRate $borrowingShare -LegacyRateCollision
        Require-Amount $originalCollisionBase.Value $previous.Value 'R1 isolated effect at base'
        Require-Amount (Round-Cents $originalLow.Value) 89.72 'R1 old low-rate C'
        Require-Amount (Round-Cents $originalHigh.Value) 72.86 'R1 old high-rate C'
        Require-Amount (Round-Cents $isolatedLow.Value) 89.98 'R1 corrected low-rate C'
        Require-Amount (Round-Cents $isolatedHigh.Value) 72.69 'R1 corrected high-rate C'
        Write-Amounts 'R1 old low / fixed low / old high / fixed high / base effect' @(
            $originalLow.Value,$isolatedLow.Value,$originalHigh.Value,$isolatedHigh.Value,($previous.Value - $originalCollisionBase.Value))
    }
    Write-Amounts "$id original / recomputed / weighted R2 change / P1 sales and EBIT / P11 NOPAT, investment and OCF / TV / explicit PV / terminal PV" @(
        $previous.Value,$revised.Value,($odds[$id] * ($revised.Value - $previous.Value)),
        $revised.Rows[0].Sales,$revised.Rows[0].Ebit,$revised.TerminalNopat,$revised.TerminalInvestment,
        $revised.TerminalCash,$revised.TerminalValue,$revised.ExplicitPv,$revised.TerminalPv)
    Write-Amounts "$id sensitivity recheck" $sensitivities
    $originalWeighted += $odds[$id] * $previous.Value
    $reviewedWeighted += $odds[$id] * $revised.Value
    $roundedWeighted += $odds[$id] * $rounded
    $outputRows.Add([pscustomobject]@{ Id = $id; Name = $history[$id].Name; Probability = $odds[$id]; Value = $rounded })
}

$proceeds = $stress.Cash + $ar * $stress.AR + $inventory * $stress.Inventory + $ppe * $stress.PPE + $stress.Brand + $stress.Other
$claims = $ap + $compensation + $otherCurrentLiabs + $taxPayable + $otherLongLiabs + $accrued * $stress.Accrued +
    $gift * $stress.Gift + $leaseLiabs * $stress.Leases + $stress.WindDown
$recoveryFactor = [decimal]1
foreach ($period in 1..$stress.Period) { $recoveryFactor *= 1 + $discountRate }
$rawRecovery = ($proceeds - $claims) / $recoveryFactor / $shareCount
$dValue = [Math]::Max([decimal]0,$rawRecovery)
Require-Amount $dValue $history.D.Original 'D original recovery'
Require-Amount $dValue $history.D.Revised 'D revised recovery'
Write-Amounts 'D proceeds / claims / period-3 discount factor / raw and floored value per share' @(
    $proceeds,$claims,$recoveryFactor,$rawRecovery,$dValue)
$originalWeighted += $odds.D * $dValue
$reviewedWeighted += $odds.D * $dValue
$roundedWeighted += $odds.D * (Round-Cents $dValue)
$outputRows.Add([pscustomobject]@{ Id = 'D'; Name = $history.D.Name; Probability = $odds.D; Value = (Round-Cents $dValue) })

Require-Amount (Round-Cents ($reviewedWeighted - $originalWeighted)) 0.27 'R2 published weighted effect'
Require-Amount (Round-Cents $roundedWeighted) (Round-Cents $reviewedWeighted) 'Printed and unrounded weighted valuations'
Write-Amounts 'Prior weighted / current unrounded weighted / weighted from printed figures / probability sum' @(
    $originalWeighted,$reviewedWeighted,$roundedWeighted,$totalOdds)

$stageFolder = Split-Path -Parent $PSScriptRoot
$refuteText = Get-Content -LiteralPath (Join-Path $stageFolder '04-refute.md') -Raw -Encoding UTF8
$compareText = Get-Content -LiteralPath (Join-Path $stageFolder '05-compare.md') -Raw -Encoding UTF8
$arrow = [string][char]0x2192
foreach ($row in $outputRows) {
    $tablePattern = '(?m)^\| ' + $row.Id + ' \| (?<name>[^|]+?) \| (?<odds>\d+\.\d+) \| \$(?<value>[\d.]+) \|\r?$'
    foreach ($report in @($refuteText,$compareText)) {
        $entry = [regex]::Match($report,$tablePattern)
        if (!$entry.Success -or $entry.Groups['name'].Value -cne $row.Name) { throw "Published name mismatch for $($row.Id)." }
        Require-Amount ([decimal]$entry.Groups['odds'].Value) $row.Probability "Published probability for $($row.Id)"
        Require-Amount ([decimal]$entry.Groups['value'].Value) $row.Value "Published value for $($row.Id)"
    }
    $probabilityText = $row.Probability.ToString('0.00', [CultureInfo]::InvariantCulture)
    $valueText = $row.Value.ToString('0.00', [CultureInfo]::InvariantCulture)
    $changeSuffix = ' | ' + $row.Id + ' | ' + $probabilityText + ' ' + $arrow + ' ' + $probabilityText + ' | '
    $compareChange = '| C1' + $changeSuffix + '$' + $valueText + ' ' + $arrow + ' $' + $valueText + ' |'
    if (!$compareText.Contains($compareChange)) { throw "Missing or inconsistent C1 log for $($row.Id)." }
    if ($row.Id -ne 'D') {
        $beforeText = $history[$row.Id].Original.ToString('0.00', [CultureInfo]::InvariantCulture)
        $refuteChange = '| R2' + $changeSuffix + '$' + $beforeText + ' ' + $arrow + ' $' + $valueText
        if (!$refuteText.Contains($refuteChange)) { throw "Missing or inconsistent R2 log for $($row.Id)." }
    }
}

$literalRows = foreach ($row in $outputRows) {
    if (!$row.Id -or !$row.Name -or $null -eq $row.Value -or $null -eq $row.Probability) { throw 'Incomplete outcome row.' }
    $nameJson = ConvertTo-Json -InputObject $row.Name -Compress
    $probabilityJson = $row.Probability.ToString('0.00', [CultureInfo]::InvariantCulture)
    $valueJson = $row.Value.ToString('0.00', [CultureInfo]::InvariantCulture)
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $nameJson,$probabilityJson,$valueJson
}
$outcomeJson = "[`n" + ($literalRows -join ",`n") + "`n]"
[object[]]$parsedRows = ConvertFrom-Json -InputObject $outcomeJson
if ($parsedRows.Count -ne $outputRows.Count) { throw 'JSON outcome count differs from the table.' }
for ($i = 0; $i -lt $outputRows.Count; $i++) {
    $row = $outputRows[$i]
    $parsed = $parsedRows[$i]
    if (($parsed.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $parsed.name -cne $row.Name) {
        throw "JSON field or name mismatch for $($row.Id)."
    }
    Require-Amount ([decimal]$parsed.probability) $row.Probability "JSON probability for $($row.Id)"
    Require-Amount ([decimal]$parsed.fair_value) $row.Value "JSON fair value for $($row.Id)"
}
Write-Output $outcomeJson
