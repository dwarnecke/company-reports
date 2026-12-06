$ErrorActionPreference = 'Stop'

# Amounts are USD millions. Rate and scenario judgments are kept with their source inputs.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493   # Treasury daily nominal 10-year par yield, November 30, 2026
$erp = [decimal]0.0441        # Damodaran November 1, 2026 trailing 12-month adjusted payout
$shares = [decimal]110.731025
$probability = [ordered]@{ A = [decimal]0.35; B = [decimal]0.20; C = [decimal]0.40; D = [decimal]0.05 }
$r = $treasury + $erp
$sensitivity = [decimal]0.01
$minimumCash = [decimal]350
$unavailableCash = [decimal]150
$bookDebt = [decimal]0
$debtInterestRate = $treasury
$stockCompRate = [decimal]0.0085
$taxPayableRatio = [decimal]0.006
$taxWorkingCapital = [decimal[]]@(0.035, 0.032, 0.029, 0.027, 0.026)
$fadeStartsAfter = 5

# Q2 FY2026 Form 10-Q, consolidated balance sheet.
$aug = @{
    Cash = [decimal]1389.737; AR = [decimal]171.164; Inventory = [decimal]1711.450
    Prepaids = [decimal]193.288; TaxesReceivable = [decimal]479.948
    PPE = [decimal]2046.363; Intangible = [decimal]2.530; Goodwill = [decimal]185.840
    OtherAssets = [decimal]332.644; ROU = [decimal]1947.077; DeferredTaxAsset = [decimal]24.537
    AP = [decimal]346.717; Accrued = [decimal]584.912; Compensation = [decimal]122.747
    Gift = [decimal]277.318; OtherCurrentLiab = [decimal]35.933; TaxesPayable = [decimal]67.375
    CurrentLeases = [decimal]366.649; LongLeases = [decimal]1774.478
    DeferredTaxLiab = [decimal]56.987; OtherLongLiab = [decimal]60.288; Equity = [decimal]4791.174
}

# September FY2026 issuer outlook and FY2025 quarterly seasonality.
$h126Segment = [decimal[]]@(3237.982, 885.490, 763.762)
$h125Segment = [decimal[]]@(3432.775, 760.999, 702.105)
$q325Segment = [decimal[]]@(1733.382, 465.362, 367.176)
$fy25Segment = [decimal[]]@(7847.044, 1754.799, 1500.757)
$fy26RevenueBounds = [decimal[]]@(10350, 10500)
$q326RevenueBounds = [decimal[]]@(2290, 2320)
$fy26EpsBounds = [decimal[]]@(9.48, 9.73)
$q326EpsBounds = [decimal[]]@(0.93, 0.98)
$h126NetIncome = [decimal]524.271
$h126Diluted = [decimal]114.201
$q326Diluted = [decimal]110.95
$q426Diluted = $shares
$guideTax = [decimal]0.30
$fy25EBIT = [decimal]2210.615
$fy26GuideMarginDecline = [decimal]0.053
$q326GuideOperatingMargin = [decimal]0.065
$h126EBIT = [decimal]730.599
$fy25GrossProfit = [decimal]6284.132
$q325GrossProfit = [decimal]1425.916
$h126GrossProfit = [decimal]2800.696
$fy26GuideGrossMarginDecline = [decimal]0.008
$q326GuideGrossMarginDecline = [decimal]0.025
$q326Trend = [decimal[]]@(-0.125, -0.09, 0.01)
$q426Trend = [decimal[]]@(-0.15, -0.02, 0.03)
$q4ToNovember = [decimal]0.35
$q4CashCycleToNovember = [decimal]0.25
$fy26Capex = [decimal]690
$h126Capex = [decimal]277.056
$q3ShareOfH2Capex = [decimal]0.48
$fy27Q4CapexShare = [decimal]0.27
$fy26SecondHalfDA = [decimal]0.05
$preDateOtherReinvestment = [decimal]0.003
$preDateBuyback = [decimal]330
$preDateAwardSettlement = [decimal]10

# Historical signed cash-flow changes for the seasonal bridge (FY2025).
# Trade includes research's core accounts and gift cards. Annual breakage was presented separately.
$h125CoreCashEffect = [decimal]-286.530
$h125GiftCashEffect = [decimal]-59.616
$ytdQ325TradeCashEffects = [decimal[]]@(-127.419, -517.484, 46.697, 72.810, 70.108, -22.644, -57.270)
$fy25CoreCashEffect = [decimal]-87.146
$fy25GiftCashEffect = [decimal]41.253
$fy25GiftBreakageAdjustment = [decimal]-37.766
$h125TaxCashEffects = [decimal[]]@(-140.974, -165.214)
$ytdQ325TaxCashEffects = [decimal[]]@(-248.050, -126.764)
$fy25TaxCashEffects = [decimal[]]@(-170.216, -150.496)

# Comp and incremental footprint/mix effects are additive percentage points.
# Their first entry applies to the full FY2027 estimate that feeds the P1 stub.
# Product, other cost of sales, field and central OpEx excluding SBC cover P2-5.
# D&A, capex and trade WC cover P1-5.
$cases = [ordered]@{
    A = @{
        Comp = @([decimal[]]@(-1,2.5,3.5,3.25,3,2.75,2.55,2.45,2.3,2.2),
                 [decimal[]]@(3,4,4,4,3.5,3.25,3,2.75,2.5,2.3),
                 [decimal[]]@(2,3,3,3,2.8,2.6,2.5,2.3,2.15,2))
        Footprint = @([decimal[]]@(1,1,1.5,1.25,1,0.85,0.75,0.65,0.60,0.55),
                      [decimal[]]@(7,6,5,4,3.5,2.75,2,1.75,1.5,1.2),
                      [decimal[]]@(5,5,4,3,2.7,2.4,2,1.7,1.45,1.2))
        FY27GM = [decimal]0.548; FY27OM = [decimal]0.142; FY27Q4GM = [decimal]0.535; FY27Q4OM = [decimal]0.195
        Product = [decimal[]]@(0.305, 0.301, 0.299, 0.298); OccupancyAndProductDev = [decimal[]]@(0.142, 0.139, 0.136, 0.134)
        Field = [decimal[]]@(0.274, 0.2715, 0.2695, 0.2675); Central = [decimal[]]@(0.1175, 0.115, 0.113, 0.112)
        P1OccupancyAndProductDev = [decimal]0.148; P1Central = [decimal]0.124
        Capex = [decimal[]]@(0.062, 0.061, 0.062, 0.063, 0.064); DA = [decimal[]]@(0.050, 0.050, 0.0495, 0.049, 0.049)
        TradeWC = [decimal[]]@(0.074, 0.075, 0.077, 0.079, 0.080)
        EndProduct = [decimal]0.301; EndOccupancyAndProductDev = [decimal]0.133
        EndField = [decimal]0.2685; EndCentral = [decimal]0.112; EndDA = [decimal]0.049; EndTradeWC = [decimal]0.078
        Other = [decimal]0.0025; Tax = [decimal]0.295; Growth = [decimal]0.0275; MarginalReturn = [decimal]0.14
    }
    B = @{
        Comp = @([decimal[]]@(-4,-2,-1,0,0.5,1,1.25,1.5,1.65,1.75),
                 [decimal[]]@(5,5,5,4.75,4.5,4.25,4,3.5,3,2.75),
                 [decimal[]]@(3,3.5,3.75,3.5,3.25,3,2.9,2.7,2.5,2.4))
        Footprint = @([decimal[]]@(0.5,0,0.5,0.5,0.75,0.65,0.5,0.5,0.45,0.4),
                      [decimal[]]@(9,7,6,5.25,4.5,3.75,3,2.75,2.3,2.05),
                      [decimal[]]@(6,5.5,4.75,4,3.25,3,2.6,2.3,2,1.6))
        FY27GM = [decimal]0.540; FY27OM = [decimal]0.125; FY27Q4GM = [decimal]0.527; FY27Q4OM = [decimal]0.176
        Product = [decimal[]]@(0.309, 0.307, 0.305, 0.304); OccupancyAndProductDev = [decimal[]]@(0.150, 0.147, 0.145, 0.143)
        Field = [decimal[]]@(0.2825, 0.2815, 0.2805, 0.2795); Central = [decimal[]]@(0.125, 0.123, 0.121, 0.119)
        P1OccupancyAndProductDev = [decimal]0.151; P1Central = [decimal]0.126
        Capex = [decimal[]]@(0.066, 0.067, 0.067, 0.068, 0.069); DA = [decimal[]]@(0.050, 0.051, 0.051, 0.051, 0.051)
        TradeWC = [decimal[]]@(0.080, 0.082, 0.084, 0.085, 0.086)
        EndProduct = [decimal]0.304; EndOccupancyAndProductDev = [decimal]0.142
        EndField = [decimal]0.2775; EndCentral = [decimal]0.116; EndDA = [decimal]0.050; EndTradeWC = [decimal]0.085
        Other = [decimal]0.003; Tax = [decimal]0.300; Growth = [decimal]0.030; MarginalReturn = [decimal]0.115
    }
    C = @{
        Comp = @([decimal[]]@(-6,-2,-1,0.5,1.2,1.4,1.5,1.65,1.7,1.75),
                 [decimal[]]@(-2,-1,0,0.5,1,1.25,1.4,1.5,1.65,1.75),
                 [decimal[]]@(-2,-1,0,0.5,1,1.2,1.4,1.5,1.6,1.7))
        Footprint = @([decimal[]]@(0,-1,-0.5,-0.5,0,0,0,0,0,0),
                      [decimal[]]@(5,4,3,2,1.5,1,0.75,0.5,0.25,0),
                      [decimal[]]@(4,3,2,1.5,1,0.8,0.6,0.5,0.3,0.2))
        FY27GM = [decimal]0.524; FY27OM = [decimal]0.108; FY27Q4GM = [decimal]0.511; FY27Q4OM = [decimal]0.156
        Product = [decimal[]]@(0.330, 0.337, 0.338, 0.337); OccupancyAndProductDev = [decimal[]]@(0.151, 0.148, 0.146, 0.144)
        Field = [decimal[]]@(0.2905, 0.2895, 0.2875, 0.2855); Central = [decimal[]]@(0.126, 0.126, 0.125, 0.123)
        P1OccupancyAndProductDev = [decimal]0.154; P1Central = [decimal]0.128
        Capex = [decimal[]]@(0.055, 0.051, 0.050, 0.051, 0.052); DA = [decimal[]]@(0.050, 0.050, 0.049, 0.048, 0.048)
        TradeWC = [decimal[]]@(0.074, 0.071, 0.069, 0.068, 0.067)
        EndProduct = [decimal]0.335; EndOccupancyAndProductDev = [decimal]0.144
        EndField = [decimal]0.2835; EndCentral = [decimal]0.121; EndDA = [decimal]0.046; EndTradeWC = [decimal]0.068
        Other = [decimal]0.0015; Tax = [decimal]0.295; Growth = [decimal]0.0175; MarginalReturn = $null
    }
}

# Historical ROIC: stockholders' equity and cash by fiscal year; obtain normalized FY2023 EBIT
# by removing Studio charges. Minimum cash uses the same definition across all dates.
$roicEndEquity = [decimal[]]@(3148.799, 4232.081, 4324.047, 4961.840)
$roicEndCash = [decimal[]]@(1154.867, 2243.971, 1984.336, 1807.202)
$roicEBIT = [decimal[]]@(2230.886, 2505.697, 2210.615)
$historicalTaxExpense = [decimal[]]@(625.545, 761.461, 659.784)
$historicalPretax = [decimal[]]@(2175.735, 2576.077, 2238.967)
$historicalCashTax = [decimal[]]@(824.213, 579.178, 1015.444)
# Amer Sports FY2025 Form 20-F, balance sheets, statements of income and Note 10.
$peerEquity = [decimal[]]@(5008.4, 5820.9)
$peerDebtLong = [decimal[]]@(790.8, 792.3)
$peerDebtShort = [decimal[]]@(136.5, 142.8)
$peerCash = [decimal[]]@(345.4, 652.3)
$peerEBIT = [decimal]701.8
$peerLeaseInterest = [decimal]33.1
$peerTaxes = [decimal]184.1
$peerNetIncome = [decimal]440.4

# Stress-event liquidation judgments. Remaining cash is after losses through the event.
$stress = @{
    EventPeriod = 3; Cash = [decimal]150; ARRecovery = [decimal]0.75
    InventoryRecovery = [decimal]0.35; PPERecovery = [decimal]0.18
    BrandProceeds = [decimal]200; OtherRecovery = [decimal]75
    GiftReserve = [decimal]0.50; AccruedReserve = [decimal]0.75
    LeaseReserve = [decimal]0.25; WindDown = [decimal]125; FundedDebt = [decimal]0
}

function Sum-Amounts($amounts) {
    $sum = [decimal]0
    foreach ($amount in $amounts) { $sum += [decimal]$amount }
    return $sum
}

function Assert-Close([decimal]$left, [decimal]$right, [string]$label) {
    $tolerance = [decimal]0.000000001
    if ($left - $right -gt $tolerance -or $right - $left -gt $tolerance) {
        throw "$label failed ($left versus $right)."
    }
}

function Format-Row($values, [string]$pattern = '0.00') {
    $formatted = foreach ($value in $values) {
        if ($value -is [decimal]) { $value.ToString($pattern, [cultureinfo]::InvariantCulture) }
        else { [string]$value }
    }
    return ($formatted -join ' | ')
}

$checkFactor = [decimal]1
foreach ($step in 1..2) { $checkFactor *= [decimal]1.10 }
Assert-Close ([decimal]121 / $checkFactor) ([decimal]100) 'Repeated-multiplication check'
Assert-Close (Sum-Amounts $probability.Values) ([decimal]1) 'Probabilities'

$augTradeAssets = $aug.AR + $aug.Inventory + $aug.Prepaids
$augTradeLiabs = $aug.AP + $aug.Accrued + $aug.Compensation + $aug.Gift + $aug.OtherCurrentLiab
$augTradeWC = $augTradeAssets - $augTradeLiabs
$augTaxWC = $aug.TaxesReceivable - $aug.TaxesPayable
$augPPEIntangible = $aug.PPE + $aug.Intangible
$augLeaseLiabs = $aug.CurrentLeases + $aug.LongLeases
$netLeaseAsset = $aug.ROU - $augLeaseLiabs
$augAssets = $aug.Cash + $augTradeAssets + $aug.TaxesReceivable + $augPPEIntangible + $aug.Goodwill + $aug.OtherAssets + $aug.ROU + $aug.DeferredTaxAsset
$augLiabs = $augTradeLiabs + $aug.TaxesPayable + $augLeaseLiabs + $aug.DeferredTaxLiab + $aug.OtherLongLiab + $bookDebt
Assert-Close $augAssets ($augLiabs + $aug.Equity) 'Filed balance sheet'
$latestCapital = $aug.Equity + $bookDebt - $aug.Cash + $minimumCash
$L = $bookDebt / $latestCapital

$fy26Revenue = (Sum-Amounts $fy26RevenueBounds) / 2
$q326Revenue = (Sum-Amounts $q326RevenueBounds) / 2
$q426Revenue = $fy26Revenue - (Sum-Amounts $h126Segment) - $q326Revenue
$q325Revenue = Sum-Amounts $q325Segment
$q425Segment = for ($i = 0; $i -lt 3; $i++) { $fy25Segment[$i] - $h125Segment[$i] - $q325Segment[$i] }
$q425Revenue = Sum-Amounts $q425Segment
$q3Weights = for ($i = 0; $i -lt 3; $i++) { $q325Segment[$i] * (1 + $q326Trend[$i]) }
$q4Weights = for ($i = 0; $i -lt 3; $i++) { $q425Segment[$i] * (1 + $q426Trend[$i]) }
$q3WeightTotal = Sum-Amounts $q3Weights
$q4WeightTotal = Sum-Amounts $q4Weights
$q326Segment = foreach ($weight in $q3Weights) { $weight * $q326Revenue / $q3WeightTotal }
$q426Segment = foreach ($weight in $q4Weights) { $weight * $q426Revenue / $q4WeightTotal }
$fy26Segment = for ($i = 0; $i -lt 3; $i++) { $h126Segment[$i] + $q326Segment[$i] + $q426Segment[$i] }
$fy26AverageDiluted = ($h126Diluted * 2 + $q326Diluted + $q426Diluted) / 4
$fy26NetIncome = (Sum-Amounts $fy26EpsBounds) / 2 * $fy26AverageDiluted
$q326NetIncome = (Sum-Amounts $q326EpsBounds) / 2 * $q326Diluted
$q426NetIncome = $fy26NetIncome - $h126NetIncome - $q326NetIncome
$fy26EBIT = $fy26Revenue * ($fy25EBIT / (Sum-Amounts $fy25Segment) - $fy26GuideMarginDecline)
$q326EBIT = $q326Revenue * $q326GuideOperatingMargin
$q426EBIT = $fy26EBIT - $h126EBIT - $q326EBIT
$fy26Gross = $fy26Revenue * ($fy25GrossProfit / (Sum-Amounts $fy25Segment) - $fy26GuideGrossMarginDecline)
$q326Gross = $q326Revenue * ($q325GrossProfit / $q325Revenue - $q326GuideGrossMarginDecline)
$q426Gross = $fy26Gross - $h126GrossProfit - $q326Gross
Assert-Close (Sum-Amounts $fy26Segment) $fy26Revenue 'FY26 guidance allocation'

$q325YtdTradeCash = Sum-Amounts $ytdQ325TradeCashEffects
$fy25TradeCashEffect = $fy25CoreCashEffect + $fy25GiftCashEffect + $fy25GiftBreakageAdjustment
$q326TradeCash = ($q325YtdTradeCash - $h125CoreCashEffect - $h125GiftCashEffect) * $q326Revenue / $q325Revenue
$q426TradeCash = ($fy25TradeCashEffect - $q325YtdTradeCash) * $q426Revenue / $q425Revenue * $q4CashCycleToNovember
$q326TaxCash = ((Sum-Amounts $ytdQ325TaxCashEffects) - (Sum-Amounts $h125TaxCashEffects)) * $q326Revenue / $q325Revenue
$q426TaxCash = ((Sum-Amounts $fy25TaxCashEffects) - (Sum-Amounts $ytdQ325TaxCashEffects)) * $q426Revenue / $q425Revenue * $q4CashCycleToNovember
$preDateRevenue = $q326Revenue + $q4ToNovember * $q426Revenue
$preDateNI = $q326NetIncome + $q4ToNovember * $q426NetIncome
$preDateDA = $preDateRevenue * $fy26SecondHalfDA
$preDateSBC = $preDateRevenue * $stockCompRate
$preDateOther = $preDateRevenue * $preDateOtherReinvestment
$q326Capex = ($fy26Capex - $h126Capex) * $q3ShareOfH2Capex
$q426Capex = $fy26Capex - $h126Capex - $q326Capex
$preDateCapex = $q326Capex + $q4ToNovember * $q426Capex
$openingCash = $aug.Cash + $preDateNI + $preDateDA + $preDateSBC + $q326TradeCash + $q426TradeCash + $q326TaxCash + $q426TaxCash - $preDateCapex - $preDateOther - $preDateBuyback - $preDateAwardSettlement
$excessAssets = $openingCash - $minimumCash - $unavailableCash
$openTradeWC = $augTradeWC - $q326TradeCash - $q426TradeCash
$openTaxWC = $augTaxWC - $q326TaxCash - $q426TaxCash
$openPPEIntangible = $augPPEIntangible + $preDateCapex - $preDateDA
$openOtherAssets = $aug.OtherAssets + $preDateOther
$preDateEquity = $aug.Equity + $preDateNI + $preDateSBC - $preDateBuyback - $preDateAwardSettlement
$openingOperatingEquity = $preDateEquity - $excessAssets - $unavailableCash
$openingGrossOperatingAssets = $minimumCash + $augTradeLiabs + $openTradeWC + $aug.TaxesPayable + $openTaxWC + $openPPEIntangible + $aug.Goodwill + $openOtherAssets + $aug.ROU + $aug.DeferredTaxAsset
Assert-Close $openingGrossOperatingAssets ($augLiabs + $openingOperatingEquity) 'Valuation-date operating balance sheet'

function Get-Valuation($id, $scenario, [decimal]$discountRate, [decimal]$borrowingShare, [bool]$freezeRatios) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $startingDebt = $bookDebt
    $priorTradeWC = $openTradeWC
    $priorTaxWC = $openTaxWC
    $netFixed = $openPPEIntangible
    $otherLongAssets = $openOtherAssets
    $priorEquity = $openingOperatingEquity
    $segments = [decimal[]]::new(3)
    $fy27 = [decimal[]]::new(3)
    $q427 = [decimal[]]::new(3)
    $growth = $scenario.Growth
    $R = $scenario.MarginalReturn
    if ($null -eq $R) { $R = $discountRate }
    $baseR = $scenario.MarginalReturn
    if ($null -eq $baseR) { $baseR = $r }
    if ($discountRate -le $growth) { throw 'Terminal growth must be below the discount rate.' }

    $terminalOperatingMargin = 1 - $scenario.EndProduct - $scenario.EndOccupancyAndProductDev - $scenario.EndField - $scenario.EndCentral - $stockCompRate
    # Match base terminal total net investment while keeping the P10 D&A and working-capital definitions.
    $terminalCapexRate = $scenario.EndDA + $growth / $baseR * $terminalOperatingMargin * (1 - $scenario.Tax) -
        ($scenario.EndTradeWC + $taxWorkingCapital[4]) * $growth / (1 + $growth) - $scenario.Other
    $factor = [decimal]1
    $pvCash = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        for ($s = 0; $s -lt 3; $s++) {
            $driver = ($scenario.Comp[$s][$i] + $scenario.Footprint[$s][$i]) / [decimal]100
            if ($period -eq 1) {
                $fy27[$s] = $fy26Segment[$s] * (1 + $driver)
                $q427[$s] = $fy27[$s] * $q426Segment[$s] / $fy26Segment[$s]
                $segments[$s] = $q426Segment[$s] * (1 - $q4ToNovember) + $fy27[$s] - $q427[$s] * (1 - $q4ToNovember)
            } else {
                $segments[$s] *= (1 + $driver)
            }
        }
        $sales = Sum-Amounts $segments
        $stockComp = $sales * $stockCompRate
        if ($period -eq 1) {
            $fy27Total = Sum-Amounts $fy27
            $q427Total = Sum-Amounts $q427
            $gross = (1 - $q4ToNovember) * ($q426Gross - $q427Total * $scenario.FY27Q4GM) +
                $fy27Total * $scenario.FY27GM
            $ebit = (1 - $q4ToNovember) * ($q426EBIT - $q427Total * $scenario.FY27Q4OM) +
                $fy27Total * $scenario.FY27OM
            $opEx = $gross - $stockComp - $ebit
            $physicalCost = $sales * $scenario.P1OccupancyAndProductDev
            $productCost = $sales - $gross - $physicalCost
            $centralCost = $sales * $scenario.P1Central
            $fieldCost = $opEx - $centralCost
            $capex = (1 - $q4ToNovember) * $q426Capex + $fy27Total * $scenario.Capex[0] * (1 - (1 - $q4ToNovember) * $fy27Q4CapexShare)
            $da = (1 - $q4ToNovember) * ($q426Revenue * $fy26SecondHalfDA) +
                ($fy27Total - (1 - $q4ToNovember) * $q427Total) * $scenario.DA[0]
            $tradeRatio = $scenario.TradeWC[0]
            $taxWCRatio = $taxWorkingCapital[0]
        } else {
            $baseIndex = [Math]::Min($i, $fadeStartsAfter - 1)
            $fade = [decimal]0
            if ($period -gt $fadeStartsAfter -and !$freezeRatios) {
                $fade = [decimal]($period - $fadeStartsAfter) / [decimal](10 - $fadeStartsAfter)
            }
            $productCost = $sales * ($scenario.Product[$baseIndex - 1] * (1 - $fade) + $scenario.EndProduct * $fade)
            $physicalCost = $sales * ($scenario.OccupancyAndProductDev[$baseIndex - 1] * (1 - $fade) + $scenario.EndOccupancyAndProductDev * $fade)
            $fieldCost = $sales * ($scenario.Field[$baseIndex - 1] * (1 - $fade) + $scenario.EndField * $fade)
            $centralCost = $sales * ($scenario.Central[$baseIndex - 1] * (1 - $fade) + $scenario.EndCentral * $fade)
            $currentCapexRate = $scenario.Capex[$baseIndex] * (1 - $fade) + $terminalCapexRate * $fade
            $currentDARate = $scenario.DA[$baseIndex] * (1 - $fade) + $scenario.EndDA * $fade
            $tradeRatio = $scenario.TradeWC[$baseIndex] * (1 - $fade) + $scenario.EndTradeWC * $fade
            $taxWCRatio = $taxWorkingCapital[$baseIndex]
            $gross = $sales - $productCost - $physicalCost
            $opEx = $fieldCost + $centralCost
            $ebit = $gross - $opEx - $stockComp
            $capex = $sales * $currentCapexRate
            $da = $sales * $currentDARate
        }

        $tradeWC = $sales * $tradeRatio
        $taxWC = $sales * $taxWCRatio
        $wcInvestment = $tradeWC + $taxWC - $priorTradeWC - $priorTaxWC
        $otherInvestment = $sales * $scenario.Other
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrowing = $borrowingShare * $netInvestment
        $endingDebt = $startingDebt + $borrowing
        $interest = $startingDebt * $debtInterestRate
        $incomeTax = ($ebit - $interest) * $scenario.Tax
        $netIncome = $ebit - $interest - $incomeTax
        $cashFlow = $netIncome - $netInvestment + $borrowing

        $netFixed += $capex - $da
        $otherLongAssets += $otherInvestment
        $tradeLiab = $augTradeLiabs * $sales / $fy26Revenue
        $taxLiab = $taxPayableRatio * $sales
        $leaseLiab = $augLeaseLiabs * $sales / $fy26Revenue
        $rou = $leaseLiab + $netLeaseAsset
        $tradeAsset = $tradeLiab + $tradeWC
        $taxAsset = $taxLiab + $taxWC
        $assets = $minimumCash + $tradeAsset + $taxAsset + $netFixed + $otherLongAssets + $rou + $aug.Goodwill + $aug.DeferredTaxAsset
        $liabs = $tradeLiab + $taxLiab + $leaseLiab + $aug.DeferredTaxLiab + $aug.OtherLongLiab + $endingDebt
        $opEquity = $priorEquity + $netIncome - $cashFlow
        Assert-Close $assets ($liabs + $opEquity) "Scenario $id period $period balance"
        $factor *= (1 + $discountRate)
        $pvCash += $cashFlow / $factor
        $rows.Add([pscustomobject]@{
            Period = $period; Date = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Americas = $segments[0]; China = $segments[1]; Rest = $segments[2]; Sales = $sales
            Gross = $gross; OpEx = $opEx; SBC = $stockComp; EBIT = $ebit; Interest = $interest; Tax = $incomeTax; Net = $netIncome
            ProductCost = $productCost; PhysicalCost = $physicalCost; FieldCost = $fieldCost; CentralCost = $centralCost
            DA = $da; Capex = $capex; WC = $wcInvestment; Other = $otherInvestment; NetInv = $netInvestment
            Borrowing = $borrowing; CashFlow = $cashFlow; PV = $cashFlow / $factor
            TradeAsset = $tradeAsset; TaxAsset = $taxAsset; Fixed = $netFixed; OtherAssets = $otherLongAssets; ROU = $rou
            TradeLiab = $tradeLiab; TaxLiab = $taxLiab; LeaseLiab = $leaseLiab; FundingDebt = $endingDebt
            TradeWC = $tradeWC; TaxWC = $taxWC; Assets = $assets; Liabs = $liabs; Equity = $opEquity
        })
        $priorTradeWC = $tradeWC
        $priorTaxWC = $taxWC
        $priorEquity = $opEquity
        $startingDebt = $endingDebt
    }
    $last = $rows[9]
    $p11Revenue = $last.Sales * (1 + $growth)
    $p11EBIT = $last.EBIT * (1 + $growth)
    $p11NOPAT = $p11EBIT * (1 - $scenario.Tax)
    $p11Net = ($p11EBIT - $startingDebt * $debtInterestRate) * (1 - $scenario.Tax)
    $p11Investment = $growth / $R * $p11NOPAT
    if (!$freezeRatios -and $discountRate -eq $r) {
        $fromRatios = ($last.Capex - $last.DA + $last.Other) * (1 + $growth) +
            ($last.TradeWC + $last.TaxWC) * $growth
        Assert-Close $fromRatios $p11Investment "Scenario $id terminal reinvestment"
    }
    $p11Cash = $p11Net - $p11Investment + $borrowingShare * $p11Investment
    $terminal = $p11Cash / ($discountRate - $growth)
    $pvTerminal = $terminal / $factor
    $unflooredEquity = $pvCash + $pvTerminal + $excessAssets
    return [pscustomobject]@{
        ID = $id; Rows = $rows; FY27 = $fy27; Q427 = $q427; R = $R; G = $growth
        P10Growth = $last.Sales / $rows[8].Sales - 1; P10Margin = $last.EBIT / $last.Sales
        Reinvest = $growth / $R; P11Sales = $p11Revenue; P11NOPAT = $p11NOPAT; P11Net = $p11Net
        P11Investment = $p11Investment; P11Cash = $p11Cash; Terminal = $terminal
        PV10 = $pvCash; PVTerminal = $pvTerminal; UnflooredEquity = $unflooredEquity
        UnflooredShare = $unflooredEquity / $shares; PerShare = [Math]::Max([decimal]0, $unflooredEquity) / $shares
    }
}

function Get-StressValue([decimal]$rate) {
    $ar = $aug.AR * $stress.ARRecovery
    $inventory = $aug.Inventory * $stress.InventoryRecovery
    $ppe = $aug.PPE * $stress.PPERecovery
    $proceeds = $stress.Cash + $ar + $inventory + $ppe + $stress.BrandProceeds + $stress.OtherRecovery
    $nonlease = $aug.AP + $aug.Accrued * $stress.AccruedReserve + $aug.Compensation +
        $aug.Gift * $stress.GiftReserve + $aug.OtherCurrentLiab + $aug.TaxesPayable + $aug.OtherLongLiab
    $lease = $augLeaseLiabs * $stress.LeaseReserve
    $residual = $proceeds - $nonlease - $lease - $stress.WindDown - $stress.FundedDebt
    $factor = [decimal]1
    for ($i = 0; $i -lt $stress.EventPeriod; $i++) { $factor *= (1 + $rate) }
    $unfloored = $residual / $factor
    return [pscustomobject]@{
        AR = $ar; Inventory = $inventory; PPE = $ppe; Proceeds = $proceeds; Nonlease = $nonlease
        Lease = $lease; Residual = $residual; UnflooredEquity = $unfloored
        UnflooredShare = $unfloored / $shares; PerShare = [Math]::Max([decimal]0, $unfloored) / $shares
    }
}

Write-Output ('Constants (r, Treasury, ERP, shares, excess assets, L, latest capital): ' + (Format-Row @($r, $treasury, $erp, $shares, $excessAssets, $L, $latestCapital) '0.000000'))
Write-Output ('FY26 H1 / Q3 / Q4 / FY segment bridge: ' + (Format-Row (@($h126Segment) + @($q326Segment) + @($q426Segment) + @($fy26Segment))))
Write-Output ('FY26 Q3/4/FY revenue, FY share avg, Q3/4/FY net, Q4 EBIT and margin: ' + (Format-Row @($q326Revenue,$q426Revenue,$fy26Revenue,$fy26AverageDiluted,$q326NetIncome,$q426NetIncome,$fy26NetIncome,$q426EBIT,($q426EBIT/$q426Revenue*100))))
Write-Output ('Cash bridge (Aug cash, predate NI, DA, SBC, Q3 trade, Q4 trade, Q3 tax, Q4 tax, capex, other, buyback, tax settlement, Nov cash): ' +
    (Format-Row @($aug.Cash,$preDateNI,$preDateDA,$preDateSBC,$q326TradeCash,$q426TradeCash,$q326TaxCash,$q426TaxCash,$preDateCapex,$preDateOther,$preDateBuyback,$preDateAwardSettlement,$openingCash)))
Write-Output ('Opening op BS (trade assets/tax receivable/fixed/other/ROU/assets/trade liab/tax/lease/liabs/equity): ' +
    (Format-Row @(($augTradeLiabs+$openTradeWC),($aug.TaxesPayable+$openTaxWC),$openPPEIntangible,$openOtherAssets,$aug.ROU,$openingGrossOperatingAssets,$augTradeLiabs,$aug.TaxesPayable,$augLeaseLiabs,$augLiabs,$openingOperatingEquity)))

for ($i = 0; $i -lt 3; $i++) {
    $effective = $historicalTaxExpense[$i] / $historicalPretax[$i]
    $cashTax = $historicalCashTax[$i] / $historicalPretax[$i]
    $avgCapital = ($roicEndEquity[$i] - $roicEndCash[$i] + $roicEndEquity[$i+1] - $roicEndCash[$i+1]) / 2 + $minimumCash
    if ($roicEndEquity[$i] -gt 0 -and $roicEndEquity[$i+1] -gt 0) {
        Write-Output ('FY ROIC and taxes (year, capital, NOPAT, ROIC%, ETR%, cash tax%): ' + (Format-Row @((2023+$i),$avgCapital,($roicEBIT[$i]*(1-$effective)),($roicEBIT[$i]*(1-$effective)/$avgCapital*100),($effective*100),($cashTax*100))))
    } else {
        Write-Output ('FY taxes (year, ETR%, cash tax%): ' + (Format-Row @((2023+$i),($effective*100),($cashTax*100))))
    }
}

$peerCapital = ((Sum-Amounts $peerEquity) + (Sum-Amounts $peerDebtLong) + (Sum-Amounts $peerDebtShort) - (Sum-Amounts $peerCash)) / 2
$peerNOPAT = ($peerEBIT - $peerLeaseInterest) * (1 - $peerTaxes / ($peerTaxes + $peerNetIncome))
Write-Output ('Amer Sports comparison (average capital, rent-adjusted NOPAT, ROIC%): ' + (Format-Row @($peerCapital,$peerNOPAT,($peerNOPAT/$peerCapital*100))))
Write-Output ('FY26 gross guidance bridge (Q3 GP, Q4 GP, FY GP, Q4 GM%, Q4 implied nonoperating income): ' +
    (Format-Row @($q326Gross,$q426Gross,$fy26Gross,($q426Gross/$q426Revenue*100),($q426NetIncome/(1-$guideTax)-$q426EBIT))))

$weighted = [decimal]0
foreach ($id in $cases.Keys) {
    $scenario = $cases[$id]
    $base = Get-Valuation $id $scenario $r $L $false
    $low = Get-Valuation $id $scenario ($r - $sensitivity) $L $false
    $high = Get-Valuation $id $scenario ($r + $sensitivity) $L $false
    $noDebt = Get-Valuation $id $scenario $r ([decimal]0) $false
    $frozen = Get-Valuation $id $scenario $r $L $true
    $weighted += $probability[$id] * $base.PerShare
    Write-Output ""
    Write-Output ('Scenario ' + $id + ' FY27 and Q4 FY27 segment sales: ' + (Format-Row (@($base.FY27) + @($base.Q427))))
    Write-Output 'P | Americas | China | Rest | Sales | GP | OpEx other | SBC | EBIT | Tax | Net'
    foreach ($row in $base.Rows) {
        Write-Output (Format-Row @($row.Period,$row.Americas,$row.China,$row.Rest,$row.Sales,$row.Gross,$row.OpEx,$row.SBC,$row.EBIT,$row.Tax,$row.Net))
    }
    Write-Output 'P | D&A | Capex | WC investment | Other investment | Owner CF | PV | Fixed net | Other asset | Trade WC | Tax WC | Assets | Liabs | Owner equity'
    foreach ($row in $base.Rows) {
        Write-Output (Format-Row @($row.Period,$row.DA,$row.Capex,$row.WC,$row.Other,$row.CashFlow,$row.PV,$row.Fixed,$row.OtherAssets,$row.TradeWC,$row.TaxWC,$row.Assets,$row.Liabs,$row.Equity))
    }
    $first = $base.Rows[0]
    Write-Output ('P1 cost rates (product, other cost of sales, field, central, EBIT): ' +
        (Format-Row @(($first.ProductCost/$first.Sales*100),($first.PhysicalCost/$first.Sales*100),($first.FieldCost/$first.Sales*100),($first.CentralCost/$first.Sales*100),($first.EBIT/$first.Sales*100))))
    $last = $base.Rows[9]
    Write-Output ('P10 margins+growth (GP, other OpEx, EBIT, capex, DA, trade WC, tax WC, growth, international share): ' +
        (Format-Row @(($last.Gross/$last.Sales*100),($last.OpEx/$last.Sales*100),($base.P10Margin*100),
        ($last.Capex/$last.Sales*100),($last.DA/$last.Sales*100),($last.TradeWC/$last.Sales*100),($last.TaxWC/$last.Sales*100),($base.P10Growth*100),
        (($last.China+$last.Rest)/$last.Sales*100))))
    Write-Output ('Value (g%, R%, reinvest%, P11 sales, NOPAT, net income, investment, owner CF, TV, PV10, PVTV, unfloored equity, raw/share, floor/share): ' +
        (Format-Row @(($base.G*100),($base.R*100),($base.Reinvest*100),$base.P11Sales,$base.P11NOPAT,$base.P11Net,$base.P11Investment,$base.P11Cash,$base.Terminal,$base.PV10,$base.PVTerminal,$base.UnflooredEquity,$base.UnflooredShare,$base.PerShare)))
    Write-Output ('Sensitivities (low, high, no borrowing, frozen): ' + (Format-Row @($low.PerShare,$high.PerShare,$noDebt.PerShare,$frozen.PerShare)))
}

$distress = Get-StressValue $r
$distressLow = Get-StressValue ($r - $sensitivity)
$distressHigh = Get-StressValue ($r + $sensitivity)
$weighted += $probability.D * $distress.PerShare
Write-Output ('D (AR, inventory, PPE, proceeds, nonlease claims, lease claims, event residual, unfloored PV, raw/share, floor/share): ' +
    (Format-Row @($distress.AR,$distress.Inventory,$distress.PPE,$distress.Proceeds,$distress.Nonlease,$distress.Lease,$distress.Residual,$distress.UnflooredEquity,$distress.UnflooredShare,$distress.PerShare)))
Write-Output ('D sensitivity (low, high, no borrowing, base): ' + (Format-Row @($distressLow.PerShare,$distressHigh.PerShare,$distress.PerShare,$distress.PerShare)))
Write-Output ('Probability-weighted fair value per share: ' + (Format-Row @($weighted)))
