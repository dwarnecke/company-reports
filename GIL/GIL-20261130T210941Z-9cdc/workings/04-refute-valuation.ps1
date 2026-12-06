$ErrorActionPreference = 'Stop'

# Independent reconstruction. Financial inputs are USD millions.
# Gildan FY2025 and FY2024 40-F earnings/cash statements and Q3 2026 6-K.
# Columns: revenue, EBIT, continuing NI, total NI, D&A, PP&E purchases,
# intangible purchases, working-capital cash movement, SBC, CFO, net cash M&A.
$financials = [ordered]@{
    FY2023 = [decimal[]]@(3195.911d,643.853d,533.580d,533.580d,121.644d,203.289d,4.720d,-84.468d,26.957d,546.606d,0d)
    FY2024 = [decimal[]]@(3270.590d,618.239d,400.865d,400.865d,138.202d,145.332d,5.020d,-65.921d,64.529d,501.388d,0d)
    FY2025 = [decimal[]]@(3619.236d,619.938d,393.935d,398.879d,147.566d,106.436d,7.371d,-11.177d,47.951d,606.315d,122.717d)
    YTD25 = [decimal[]]@(2540.743d,521.245d,342.766d,342.766d,105.072d,77.114d,4.771d,-229.504d,35.978d,269.903d,0d)
    YTD26 = [decimal[]]@(4215.067d,528.283d,288.474d,143.626d,179.007d,73.463d,5.032d,100.459d,29.055d,700.630d,0d)
}
$taxCashMovement = [decimal[]]@(10.578d,22.264d,-44.382d) # FY25, YTD25, YTD26
$japanDispositionCash = 21.945d
$date = [datetime]'2026-11-30'
$treasury10Y = 0.0493d
$impliedERP = 0.0441d
$latestBasic = 185.203126d
$q3Dilution = 0.033d
$cashForSaleHAA = 490d
$postClosingRepayment = 500d
$principalSwap = -3.9d
$dividend = 0.249d
$minCashOpening = 125d
$trapped = 25d
$propertyFraction = 0.70d

# Q3 2026 balance sheet. Notes 5/7/9/10/13 and November 2 share disclosure.
$balance = @{
    Cash=249.908d; AR=1004.899d; Sold=875.9d; Inventory=2068.292d; Prepaid=215.628d
    OtherSale=46.712d; TaxAsset=3.094d; PPE=1308.420d; ROU=222.187d
    Intangibles=2983.727d; Goodwill=857.264d; DTA=35.462d; OtherAssets=88.676d
    AP=1156.257d; Lease=309.027d; Principal=3980.813d; DeferredTax=367.213d
    CashTaxClaim=27.415d; Pension=103.621d; OtherLiabs=37.069d
    SoldEntityAssets=769.499d; SoldEntityLiabs=278.943d; Equity=3593.410d
}

# Gildan Q3 2026 Form 6-K, income statement, commentary and FY2026 outlook.
$salesGuidance = [decimal[]]@(5400,5500)
$ytdChannel = [decimal[]]@(2056.215d,2158.852d)
$q3Sales = 1466.649d
$q3Gross = 624.952d
$q3Operating = 353.661d
$q3Adjusted = 396.2d
$q3InventoryStepUp = 9.6d
$q3Refund = 176.9d
$q3EDGF = 6.2d
$ytdAdjusted = 915.4d
$ytdRefund = 201.5d
$ytdEDGF = 43.7d
$q4UnrecognizedRefund = 18d
$fy26GrossCapexRate = 0.03d
$fy26AdjustedMargin = 0.20d
$q4Retail = 634.933d    # Previously stated Model allocation judgment.
$q4WholesaleGrossRate = 0.305d
$q4RetailGrossRate = 0.334d
$q4Transition = 35d
$q4DA = 0.033d
$q4OtherRates = [decimal[]]@(0.0045d,0.0075d,0.0065d,0.004d) # R&D, SBC, fees, rent
$q4SeasonalShare = 0.24d
$lenderAddback = 0.50d
$netMultipleCeiling = 3.5d
$interestCoverage = 3d
$receivablesLimit = 975d + 150d
$preFade = 5

# Scenario driver inputs, transcribed from Model. No Model formula or output is used.
$scenarios = [ordered]@{
    A = @{
        Name = 'Integrated Scale'; Odds = 0.60d; G = 0.0225d; R = 0.14d
        WVol = [decimal[]]@(0.025d,0.039d,0.034d,0.026d,0.020d,0.017d,0.015d,0.014d,0.013d,0.012d)
        WPx = [decimal[]]@(0.005d,0.010d,0.012d,0.012d,0.011d,0.011d,0.010d,0.010d,0.010d,0.010d)
        RVol = [decimal[]]@(0.030d,0.043d,0.037d,0.028d,0.023d,0.020d,0.018d,0.016d,0.014d,0.013d)
        RPx = [decimal[]]@(0.005d,0.011d,0.012d,0.012d,0.011d,0.011d,0.010d,0.010d,0.010d,0.010d)
        GW = [decimal[]]@(0.318d,0.344d,0.359d,0.367d,0.370d,0.369d,0.368d,0.366d,0.364d,0.363d)
        GR = [decimal[]]@(0.350d,0.361d,0.369d,0.374d,0.377d,0.376d,0.375d,0.374d,0.373d,0.372d)
        Fixed = [decimal[]]@(335,350,357,365,373,384,394,405,416,427)
        Variable = [decimal[]]@(0.087d,0.087d,0.087d,0.088d,0.089d,0.089d,0.090d,0.091d,0.092d,0.093d)
        RnD = 0.0045d; SBC = 0.0075d; Fees = 0.0065d; Rent = 0.0040d
        Transition = [decimal[]]@(45,28,12,5,0,0,0,0,0,0)
        Capex = [decimal[]]@(0.033d,0.040d,0.048d,0.051d,0.052d)
        DA = [decimal[]]@(0.033d,0.033d,0.0325d,0.032d,0.0315d,0.0312d,0.0309d,0.0306d,0.0303d,0.030d)
        GrossAR = [decimal[]]@(0.310d,0.304d,0.300d,0.297d,0.294d,0.291d,0.289d,0.288d,0.287d,0.285d)
        SoldAR = [decimal[]]@(0.145d,0.142d,0.140d,0.138d,0.136d,0.135d,0.133d,0.132d,0.131d,0.130d)
        Inventory = [decimal[]]@(0.375d,0.362d,0.350d,0.343d,0.338d,0.337d,0.336d,0.335d,0.335d,0.335d)
        AP = [decimal[]]@(0.208d,0.205d,0.202d,0.200d,0.197d,0.195d,0.193d,0.192d,0.191d,0.190d)
        Prepaid = 0.033d; Software = 0.0018d
        Tax = [decimal[]]@(0.170d,0.1775d,0.1825d,0.185d,0.185d,0.185d,0.185d,0.185d,0.185d,0.185d)
        DebtRate = [decimal[]]@(0.0525d,0.0535d,0.055d,0.055d,0.055d,0.055d,0.055d,0.055d,0.055d,0.055d)
    }
    B = @{
        Name = 'Retail Retrenchment'; Odds = 0.20d; G = 0.0200d; R = 0.125d
        WVol = [decimal[]]@(0.015d,0.022d,0.024d,0.021d,0.018d,0.016d,0.014d,0.013d,0.012d,0.011d)
        WPx = [decimal[]]@(0.005d,0.009d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d)
        RVol = [decimal[]]@(-0.070d,-0.040d,-0.016d,0.002d,0.013d,0.014d,0.013d,0.012d,0.010d,0.009d)
        RPx = [decimal[]]@(-0.010d,-0.008d,0.001d,0.005d,0.007d,0.008d,0.009d,0.009d,0.010d,0.010d)
        GW = [decimal[]]@(0.317d,0.338d,0.350d,0.356d,0.361d,0.360d,0.359d,0.358d,0.356d,0.355d)
        GR = [decimal[]]@(0.325d,0.319d,0.325d,0.333d,0.340d,0.340d,0.339d,0.339d,0.338d,0.337d)
        Fixed = [decimal[]]@(345,360,360,363,365,375,385,395,405,415)
        Variable = [decimal[]]@(0.092d,0.093d,0.093d,0.092d,0.091d,0.092d,0.093d,0.094d,0.094d,0.095d)
        RnD = 0.0045d; SBC = 0.0075d; Fees = 0.0068d; Rent = 0.0040d
        Transition = [decimal[]]@(75,70,45,25,15,8,0,0,0,0)
        Capex = [decimal[]]@(0.032d,0.038d,0.045d,0.047d,0.048d)
        DA = [decimal[]]@(0.034d,0.034d,0.0338d,0.0335d,0.0333d,0.0331d,0.0329d,0.0327d,0.0326d,0.0325d)
        GrossAR = [decimal[]]@(0.315d,0.310d,0.305d,0.303d,0.301d,0.299d,0.298d,0.297d,0.296d,0.295d)
        SoldAR = [decimal[]]@(0.145d,0.143d,0.140d,0.138d,0.136d,0.135d,0.133d,0.132d,0.131d,0.130d)
        Inventory = [decimal[]]@(0.385d,0.365d,0.348d,0.340d,0.336d,0.335d,0.334d,0.333d,0.332d,0.332d)
        AP = [decimal[]]@(0.205d,0.200d,0.197d,0.194d,0.192d,0.190d,0.189d,0.188d,0.187d,0.187d)
        Prepaid = 0.033d; Software = 0.0016d
        Tax = [decimal[]]@(0.180d,0.1875d,0.1925d,0.195d,0.195d,0.195d,0.195d,0.195d,0.195d,0.195d)
        DebtRate = [decimal[]]@(0.055d,0.0565d,0.058d,0.058d,0.059d,0.059d,0.059d,0.059d,0.059d,0.059d)
    }
    C = @{
        Name = 'Distributor Displacement'; Odds = 0.15d; G = 0.0175d; R = $null
        WVol = [decimal[]]@(-0.080d,-0.060d,-0.027d,-0.005d,0.008d,0.010d,0.010d,0.008d,0.007d,0.006d)
        WPx = [decimal[]]@(-0.020d,-0.015d,-0.004d,0.005d,0.007d,0.008d,0.008d,0.009d,0.009d,0.009d)
        RVol = [decimal[]]@(0.020d,0.022d,0.021d,0.019d,0.016d,0.014d,0.013d,0.012d,0.011d,0.010d)
        RPx = [decimal[]]@(0.0025d,0.007d,0.008d,0.009d,0.009d,0.009d,0.009d,0.009d,0.009d,0.009d)
        GW = [decimal[]]@(0.290d,0.275d,0.285d,0.306d,0.321d,0.320d,0.319d,0.318d,0.317d,0.316d)
        GR = [decimal[]]@(0.347d,0.347d,0.350d,0.354d,0.358d,0.357d,0.356d,0.355d,0.353d,0.352d)
        Fixed = [decimal[]]@(360,360,348,343,350,360,372,383,394,405)
        Variable = [decimal[]]@(0.093d,0.095d,0.095d,0.094d,0.093d,0.094d,0.095d,0.096d,0.096d,0.097d)
        RnD = 0.004d; SBC = 0.0075d; Fees = 0.0085d; Rent = 0.0045d
        Transition = [decimal[]]@(80,90,60,35,15,8,0,0,0,0)
        Capex = [decimal[]]@(0.028d,0.029d,0.034d,0.043d,0.046d)
        DA = [decimal[]]@(0.034d,0.0335d,0.032d,0.031d,0.030d,0.0302d,0.0304d,0.0306d,0.0308d,0.031d)
        GrossAR = [decimal[]]@(0.325d,0.326d,0.323d,0.320d,0.320d,0.319d,0.319d,0.318d,0.318d,0.318d)
        SoldAR = [decimal[]]@(0.120d,0.110d,0.105d,0.105d,0.106d,0.107d,0.108d,0.109d,0.109d,0.110d)
        Inventory = [decimal[]]@(0.393d,0.366d,0.343d,0.330d,0.322d,0.321d,0.320d,0.319d,0.318d,0.318d)
        AP = [decimal[]]@(0.193d,0.184d,0.181d,0.181d,0.182d,0.183d,0.184d,0.185d,0.185d,0.185d)
        Prepaid = 0.035d; Software = 0.0015d
        Tax = [decimal[]]@(0.190d,0.1975d,0.2025d,0.205d,0.205d,0.205d,0.205d,0.205d,0.205d,0.205d)
        DebtRate = [decimal[]]@(0.064d,0.066d,0.0665d,0.066d,0.065d,0.065d,0.064d,0.064d,0.064d,0.064d)
    }
}

# Distress economics from Model applied to independent balance-sheet inputs.
$recovery = @{ AR=0.85d; Inventory=0.55d; Prepaid=0.10d; PPE=0.45d; OtherSale=0.65d; Intangibles=0.25d; OtherAssets=0.15d }
$recoveryLeaseClaim = 0.40d
$dispositionCosts = 150d
$recoveryPeriod = 2
$defaultProbability = 0.05d

# Columbia Sportswear FY2025 10-K, income statement and year-end balance sheets.
$columbiaBookEquity = [decimal[]]@(1780.039d,1710.143d)
$columbiaCash = [decimal[]]@(531.869d,442.028d)
$columbiaShortTermInvestments = [decimal[]]@(283.608d,348.766d)
$columbiaEBIT = 207.039d
$columbiaPretax = 229.624d
$columbiaTaxes = 52.400d

# Prior historical ROIC facts, Gildan FY2022, FY2024 and FY2025 consolidated reports.
$historicalCapitalInputs = @(
    [decimal[]]@(930d,1882.162d,150.417d),
    [decimal[]]@(985d,1957.457d,89.642d),
    [decimal[]]@(1535.870d,1456.651d,98.799d),
    [decimal[]]@(4313.680d,3562.221d,284.458d)
)
$historicalPretax = [decimal[]]@(564.183d,514.085d,471.192d)
$historicalTax = [decimal[]]@(30.603d,113.220d,77.257d)
$historicalAdjEBIT = [decimal[]]@(552.9d,695.6d,778.7d)
$normalizedHistoricalTax = 0.185d

function Assert-Equal([decimal]$expected, [decimal]$observed, [string]$label, [decimal]$tolerance = 0.0000001d) {
    if ([math]::Abs($expected-$observed) -gt $tolerance) {
        throw "$label expected $expected; calculated $observed"
    }
}

$checkFactor = (1d+0.25d)*(1d+0.25d)
Assert-Equal 64d (100d/$checkFactor) 'Known discounted payment'

$r = $treasury10Y + $impliedERP
$shares = $latestBasic + $q3Dilution
$ttm = for ($k = 0; $k -lt $financials.FY2025.Length; $k++) {
    $financials.FY2025[$k] - $financials.YTD25[$k] + $financials.YTD26[$k]
}
$ttmGrossCapex = $ttm[5] + $ttm[6]
$ttmTaxCash = $taxCashMovement[0] - $taxCashMovement[1] + $taxCashMovement[2]
$ttmTradeInvestment = $ttmTaxCash - $ttm[7]
$p1Start = $date
$stub2026 = [datetime]'2027-01-03'
$period1End = $date.AddYears(1)
$fiscal2027End = [datetime]'2028-01-02'
$fy26Stub = [decimal]($stub2026-$p1Start).Days / [decimal]($stub2026-[datetime]'2026-09-27').Days
$fy27Stub = 1d-$q4SeasonalShare*[decimal]($fiscal2027End-$period1End).Days/[decimal]91
$fy26Sales = ($salesGuidance[0]+$salesGuidance[1])/2d
$q4Sales = $fy26Sales - $financials.YTD26[0]
$q4Wholesale = $q4Sales - $q4Retail
$priorW = $q4Wholesale + $ytdChannel[0]
$priorR = $q4Retail + $ytdChannel[1]
$q4Gross = $q4Wholesale*$q4WholesaleGrossRate + $q4Retail*$q4RetailGrossRate
$q4CleanEBIT = $fy26Sales*$fy26AdjustedMargin-$ytdAdjusted-$q4UnrecognizedRefund
$q4Overhead = $q4Gross-$q4CleanEBIT-$q4Sales*($q4OtherRates[0]+$q4OtherRates[1])
$q4Capex = $fy26Sales*$fy26GrossCapexRate-$financials.YTD26[5]-$financials.YTD26[6]
$q4CashCostEBIT = $q4CleanEBIT-$q4Sales*($q4OtherRates[2]+$q4OtherRates[3])-$q4Transition

$otherAssetTotal = $balance.Goodwill+$balance.DTA+$balance.TaxAsset+$balance.OtherAssets
$nonTradeLiabs = $balance.DeferredTax+$balance.CashTaxClaim+$balance.Pension+$balance.OtherLiabs
$openingWC = $balance.AR + $balance.Inventory + $balance.Prepaid - $balance.AP
$investedCapital = $openingWC+$balance.PPE+$balance.Intangibles+$otherAssetTotal-$nonTradeLiabs+$minCashOpening
$fundingBridge = $balance.Equity+$balance.Principal+$minCashOpening-$balance.Cash-$balance.SoldEntityAssets+$balance.SoldEntityLiabs-$balance.OtherSale-$balance.ROU+$balance.Lease
Assert-Equal $fundingBridge $investedCapital 'Opening asset and financing bridge'
$L = $balance.Principal/$investedCapital
$debtAfterSale = $balance.Principal+$principalSwap-$postClosingRepayment
$cashAfterSale = $balance.Cash+$cashForSaleHAA-$postClosingRepayment-$dividend*$latestBasic-$trapped
$excess = $cashAfterSale-$minCashOpening+$balance.OtherSale*$propertyFraction
$requiredCashShare = $minCashOpening/$fy26Sales

function Get-ScenarioInputs($model, [bool]$holdRatios) {
    $result = @()
    $volumes = [decimal[]]@($priorW,$priorR)
    for ($n=0; $n -lt 10; $n++) {
        $newW = $volumes[0] * (1d+$model.WVol[$n]+$model.WPx[$n]+$model.WVol[$n]*$model.WPx[$n])
        $newR = $volumes[1] * (1d+$model.RVol[$n]+$model.RPx[$n]+$model.RVol[$n]*$model.RPx[$n])
        $fySales = $newW + $newR
        $yearWeight = 1d
        $q4Weight = 0d
        if ($n -eq 0) { $yearWeight = $fy27Stub; $q4Weight = $fy26Stub }
        $channelW = $yearWeight*$newW+$q4Weight*$q4Wholesale
        $channelR = $yearWeight*$newR+$q4Weight*$q4Retail
        $revenue = $channelW+$channelR
        $gross = $yearWeight*($newW*$model.GW[$n]+$newR*$model.GR[$n])+$q4Weight*$q4Gross
        $transition = $yearWeight*$model.Transition[$n]+$q4Weight*$q4Transition
        $annualOtherRates = $model.RnD+$model.SBC+$model.Fees+$model.Rent
        $stubRates = $q4OtherRates[0]+$q4OtherRates[1]+$q4OtherRates[2]+$q4OtherRates[3]
        $coreOverhead = $yearWeight*($model.Fixed[$n]+$fySales*$model.Variable[$n])+$q4Weight*$q4Overhead
        $overhead = $coreOverhead+$yearWeight*$fySales*$annualOtherRates+$q4Weight*$q4Sales*$stubRates
        $profit = $gross-$overhead-$transition
        $da = $yearWeight*$fySales*$model.DA[$n]+$q4Weight*$q4Sales*$q4DA
        $capex = 0d
        if ($n -lt $preFade) { $capex = $yearWeight*$fySales*$model.Capex[$n]+$q4Weight*$q4Capex }
        $arGross = $revenue*$model.GrossAR[$n]
        $arSold = [math]::Min($receivablesLimit,$revenue*$model.SoldAR[$n])
        $arNet = $arGross-$arSold
        $inv = $revenue*$model.Inventory[$n]
        $prepaid = $revenue*$model.Prepaid
        $payable = $revenue*$model.AP[$n]
        if ($holdRatios -and $n -ge $preFade) {
            $reference = $result[$preFade-1]
            $unitScale = $revenue/$reference.Revenue
            $profit = $reference.EBIT*$unitScale
            $transition = $reference.Transition*$unitScale
            $da = $reference.DA*$unitScale
            $capex = $reference.Capex*$unitScale
            $arSold = $reference.ARsold*$unitScale
            if ($arSold -gt $receivablesLimit) { throw 'Prefade hold conflicts with receivables constraint.' }
            $arNet = $reference.AR*$unitScale
            $inv = $reference.Inv*$unitScale
            $prepaid = $reference.Prepaid*$unitScale
            $payable = $reference.AP*$unitScale
        }
        $result += [pscustomobject]@{
            Period=$n+1; W=$channelW; Retail=$channelR; Revenue=$revenue; Gross=$gross; EBIT=$profit
            Tax=$model.Tax[$n]; Coupon=$model.DebtRate[$n]; Transition=$transition; DA=$da; Capex=$capex
            AR=$arNet; ARsold=$arSold; GrossAR=$arGross; Inv=$inv; Prepaid=$prepaid; AP=$payable
            Cash=$requiredCashShare*$revenue; WC=$arNet+$inv+$prepaid-$payable
            Software=$model.Software*$revenue
            Core=$coreOverhead; RnD=$yearWeight*$fySales*$model.RnD+$q4Weight*$q4Sales*$q4OtherRates[0]
            SBC=$yearWeight*$fySales*$model.SBC+$q4Weight*$q4Sales*$q4OtherRates[1]
            Fees=$yearWeight*$fySales*$model.Fees+$q4Weight*$q4Sales*$q4OtherRates[2]
            Rent=$yearWeight*$fySales*$model.Rent+$q4Weight*$q4Sales*$q4OtherRates[3]
        }
        $volumes = [decimal[]]@($channelW,$channelR)
    }
    if (!$holdRatios) {
        $nominalGrowth = $model.G
        $return = $model.R
        if ($null -eq $return) { $return = $r }
        $finish = $result[9]
        $basis = $result[$preFade-1]
        # Solve the steady-state gross capex ratio from the reinvestment identity at the handoff.
        $terminalSales = $finish.Revenue*(1d+$nominalGrowth)
        $investment = $finish.EBIT*(1d-$finish.Tax)*(1d+$nominalGrowth)*$nominalGrowth/$return
        $capex10Ratio = ($investment+$finish.DA*(1d+$nominalGrowth)-$nominalGrowth*($finish.WC+$finish.Cash))/$terminalSales
        $capex5Ratio = $basis.Capex/$basis.Revenue
        $step = ($capex10Ratio-$capex5Ratio)/[decimal](10-$preFade)
        for ($i=$preFade; $i -lt 10; $i++) {
            $result[$i].Capex = $result[$i].Revenue*($capex5Ratio+$step*[decimal]($i+1-$preFade))
        }
    }
    $result
}

function Trace-Valuation($model, [decimal]$requiredReturn, [bool]$noNewDebt, [bool]$holdRatios) {
    $plan = @(Get-ScenarioInputs $model $holdRatios)
    $fundedDebt = $debtAfterSale
    $fundedEquity = $investedCapital-$debtAfterSale
    $netAssetsPrior = $investedCapital
    $wmPrior = $openingWC
    $cashPrior = $minCashOpening
    $ppe = $balance.PPE
    $ia = $balance.Intangibles
    $discountDenominator = 1d
    $pvExplicit = 0d
    $trace = @()
    foreach ($p in $plan) {
        $discountDenominator *= 1d+$requiredReturn
        $interest = $p.Coupon*$fundedDebt
        $pretax = $p.EBIT-$interest
        $incomeTax = [math]::Max(0d,$pretax)*$p.Tax
        $earnings = $pretax-$incomeTax
        $amortization = 45d+0.002d*$p.Revenue
        $ia = $ia-$amortization+$p.Software
        $ppe = $ppe-($p.DA-$amortization)+($p.Capex-$p.Software)
        $assets = $p.Cash+$p.AR+$p.Inv+$p.Prepaid+$ppe+$ia+$otherAssetTotal
        $liabs = $p.AP+$nonTradeLiabs
        $netAssets = $assets-$liabs
        $tradeInvestment = $p.WC-$wmPrior
        $cashInvestment = $p.Cash-$cashPrior
        $investment = $netAssets-$netAssetsPrior
        Assert-Equal $investment ($p.Capex-$p.DA+$tradeInvestment+$cashInvestment) "Investment tie at P$($p.Period)"
        $capacityEBITDA = $p.EBIT+$p.DA+$p.Transition*$lenderAddback
        $maxLeverageDebt = $capacityEBITDA*$netMultipleCeiling+$p.Cash
        $maxCoverageDebt = $capacityEBITDA/($p.Coupon*$interestCoverage)
        $requested = $fundedDebt+$L*$investment
        if ($noNewDebt -and $requested -gt $fundedDebt) { $requested=$fundedDebt }
        $closingDebt = [math]::Max(0d,[math]::Min([math]::Min($maxLeverageDebt,$maxCoverageDebt),$requested))
        $borrowing = $closingDebt-$fundedDebt
        $fcfe = $earnings + $p.DA-$p.Capex-$tradeInvestment-$cashInvestment+$borrowing
        $fundedEquity = $fundedEquity+$earnings-$fcfe
        Assert-Equal $netAssets ($closingDebt+$fundedEquity) "Balance-sheet tie at P$($p.Period)"
        $periodPV = $fcfe/$discountDenominator
        $pvExplicit += $periodPV
        $trace += [pscustomobject]@{
            Year=$p.Period; Sales=$p.Revenue; W=$p.W; Retail=$p.Retail; Gross=$p.Gross; EBIT=$p.EBIT; Interest=$interest
            Tax=$incomeTax; NI=$earnings; DA=$p.DA; CAPEX=$p.Capex; TradeInv=$tradeInvestment; OtherInv=$cashInvestment
            TotalInv=$investment; Borrow=$borrowing; FCFE=$fcfe; PV=$periodPV; Denom=$discountDenominator
            ClosingDebt=$closingDebt; TotalAssets=$assets; OperatingLiabs=$liabs; IC=$netAssets; OpEquity=$fundedEquity
            ImplicitLeverage=($closingDebt-$p.Cash)/$capacityEBITDA
            Core=$p.Core; RnD=$p.RnD; SBC=$p.SBC; Fees=$p.Fees; Rent=$p.Rent; Transition=$p.Transition
            Cash=$p.Cash; GrossAR=$p.GrossAR; ARsold=$p.ARsold; AR=$p.AR; Inventory=$p.Inv; Prepaid=$p.Prepaid
            PPE=$ppe; Intangibles=$ia; AP=$p.AP; EBT=$pretax; CreditTrim=$requested-$closingDebt
        }
        $netAssetsPrior = $netAssets
        $fundedDebt = $closingDebt
        $wmPrior = $p.WC
        $cashPrior = $p.Cash
    }
    $last = $plan[9]
    $g = [decimal]$model.G
    $capitalReturn = $model.R
    if ($null -eq $capitalReturn) { $capitalReturn = $requiredReturn }
    $nopat11 = ($last.EBIT+$last.EBIT*$g)*(1d-$last.Tax)
    $terminalInvestment = $g*$nopat11/$capitalReturn
    $terminalBorrowing = $L*$terminalInvestment
    if ($noNewDebt) { $terminalBorrowing=0d }
    $cashInterest11 = $last.Coupon*$fundedDebt*(1d-$last.Tax)
    $netIncome11 = $nopat11-$cashInterest11
    $owner11 = $netIncome11-$terminalInvestment+$terminalBorrowing
    $tv = $owner11/($requiredReturn-$g)
    $pvTerminal = $tv/$discountDenominator
    $equityValue = $pvExplicit+$pvTerminal+$excess

    # Diagnostic only. Compare a recursively scaled debt service stream with the prescribed Gordon sum.
    $steadyOpenDebt = $terminalBorrowing/$g
    $fixedDebt = $fundedDebt-$steadyOpenDebt
    $levelInterest = $fixedDebt*$last.Coupon*(1d-$last.Tax)
    $recurrenceDeltaPV = $levelInterest*(1d/($requiredReturn-$g)-1d/$requiredReturn)/$discountDenominator
    $terminalCapitalFromRatios = ($last.Capex-$last.DA)*(1d+$g)+($last.WC+$last.Cash)*$g
    if (!$holdRatios -and $requiredReturn -eq $r) {
        Assert-Equal $terminalInvestment $terminalCapitalFromRatios 'P11 operating ratios vs g/R'
    }
    [pscustomobject]@{
        Rows=$trace; P11NOPAT=$nopat11; P11Inv=$terminalInvestment; P11Bor=$terminalBorrowing
        P11NI=$netIncome11; P11Owner=$owner11; P11RatioInvestment=$terminalCapitalFromRatios
        P10Debt=$fundedDebt; BalanceForSteadyDebt=$steadyOpenDebt
        FixedDebt=$fixedDebt; RecurrenceDifferencePerShare=$recurrenceDeltaPV/$shares
        Unfloored=$equityValue/$shares; Value=[math]::Max(0d,$equityValue/$shares)
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
    }
}

'TTM|Revenue|EBIT|Cont NI|Total NI|DA|PPE capex|Int capex|WC cash|SBC|CFO|Cash M&A'
'TTM|' + (($ttm | ForEach-Object { $_.ToString('F3') }) -join '|')
'BASELINE|gross capex {0:F3}|WC investment excl tax {1:F3}|cash disposals paid {2:F3}' -f $ttmGrossCapex,$ttmTradeInvestment,$japanDispositionCash
'OPEN|r {0:F6}|shares {1:F6}|L {2:F12}|IC {3:F3}|debt {4:F3}|available cash {5:F6}|excess {6:F6}' -f $r,$shares,$L,$investedCapital,$debtAfterSale,$cashAfterSale,$excess
'STUB|weights {0:F9}/{1:F9}|Q4 sales {2:F3}|clean Q4 EBIT {3:F3}|Q4 EBIT after cash operating charges {4:F3}|Q4 capex {5:F3}|Q3 normalized gross margin {6:P4}|Q3 normalized EBIT margin ex refund and EDGF {7:P4}' -f $fy26Stub,$fy27Stub,$q4Sales,$q4CleanEBIT,$q4CashCostEBIT,$q4Capex,(($q3Gross+$q3InventoryStepUp-$q3Refund)/$q3Sales),(($q3Adjusted-$q3Refund-$q3EDGF)/$q3Sales)
'GUIDANCE BRIDGE|9M clean EBIT {0:F3}|9M after EDGF {1:F3}' -f ($ytdAdjusted-$ytdRefund),($ytdAdjusted-$ytdRefund-$ytdEDGF)

$columbiaCapital = for ($i=0; $i -lt 2; $i++) { $columbiaBookEquity[$i]-$columbiaCash[$i]-$columbiaShortTermInvestments[$i] }
$peerROIC = $columbiaEBIT*(1d-$columbiaTaxes/$columbiaPretax)/(($columbiaCapital[0]+$columbiaCapital[1])/2d)
'BENCHMARK|Columbia average capital {0:F6}|ROIC {1:P6}' -f (($columbiaCapital[0]+$columbiaCapital[1])/2d),$peerROIC
for ($i=0; $i -lt 3; $i++) {
    $from = $historicalCapitalInputs[$i]
    $to = $historicalCapitalInputs[$i+1]
    $avg = ($from[0]+$from[1]-$from[2]+$to[0]+$to[1]-$to[2])/2d
    $actualEBIT = $financials["FY$(2023+$i)"][1]
    'HIST|{0}|capital {1:F6}|reported ROIC {2:P6}|normalized ROIC {3:P6}' -f (2023+$i),$avg,($actualEBIT*(1d-$historicalTax[$i]/$historicalPretax[$i])/$avg),($historicalAdjEBIT[$i]*(1d-$normalizedHistoricalTax)/$avg)
}

$prob = $defaultProbability
$weighted = 0d
$weightedRecurrenceDifference = 0d
foreach ($k in $scenarios.Keys) {
    $s = $scenarios[$k]
    $prob += $s.Odds
    $base = Trace-Valuation $s $r $false $false
    $lower = Trace-Valuation $s ($r-0.01d) $false $false
    $higher = Trace-Valuation $s ($r+0.01d) $false $false
    $noNew = Trace-Valuation $s $r $true $false
    $held = Trace-Valuation $s $r $false $true
    $weighted += $s.Odds*$base.Value
    $weightedRecurrenceDifference += $s.Odds*$base.RecurrenceDifferencePerShare
    'CASE|{0}|value {1:F9}|lower {2:F9}|higher {3:F9}|no-new {4:F9}|held {5:F9}|PV explicit {6:F6}|PV terminal {7:F6}|P11 NOPAT {8:F6}|P11 inv {9:F6}|P11 borrow {10:F6}|P11 NI {11:F6}|P11 FCFE {12:F6}|P10 debt {13:F6}|steady debt {14:F6}|exact debt difference/sh {15:F9}|held-ratio-implied investment {16:F6}|held formula investment {17:F6}' -f $k,$base.Value,$lower.Value,$higher.Value,$noNew.Value,$held.Value,$base.PVExplicit,$base.PVTerminal,$base.P11NOPAT,$base.P11Inv,$base.P11Bor,$base.P11NI,$base.P11Owner,$base.P10Debt,$base.BalanceForSteadyDebt,$base.RecurrenceDifferencePerShare,$held.P11RatioInvestment,$held.P11Inv
    'TRACE|ID|Year|W|R|Sales|Gross|EBIT|Interest|Tax|NI|DA|Capex|Trade WC|Other reinv|Borrow|FCFE|PV|Assets|Op liabs|IC|Debt|Op equity|Credit multiple|Core SGA|R&D|SBC|Fees|Rent|Transition|Cash|Gross AR|AR sold|AR net|Inventory|Prepaid|PPE|Intangibles|AP|EBT|Credit trim|Total investment|DF'
    foreach ($row in $base.Rows) {
        $orderedValues = @($row.Year,$row.W,$row.Retail,$row.Sales,$row.Gross,$row.EBIT,$row.Interest,$row.Tax,$row.NI,
            $row.DA,$row.CAPEX,$row.TradeInv,$row.OtherInv,$row.Borrow,$row.FCFE,$row.PV,$row.TotalAssets,
            $row.OperatingLiabs,$row.IC,$row.ClosingDebt,$row.OpEquity,$row.ImplicitLeverage,
            $row.Core,$row.RnD,$row.SBC,$row.Fees,$row.Rent,$row.Transition,$row.Cash,$row.GrossAR,$row.ARsold,
            $row.AR,$row.Inventory,$row.Prepaid,$row.PPE,$row.Intangibles,$row.AP,$row.EBT,$row.CreditTrim,
            $row.TotalInv,(1d/$row.Denom))
        'TRACE|' + $k + '|' + (($orderedValues | ForEach-Object { $_.ToString('F6') }) -join '|')
    }
    $first = $base.Rows[0]
    $middle = $base.Rows[4]
    $last = $base.Rows[9]
    'ECON|{0}|incremental EBIT P1-P5 {1:P4}|incremental EBIT P5-P10 {2:P4}|P5 D&A share {3:P4}|P5 capex share {4:P4}|P10 growth {5:P4}' -f $k,(($middle.EBIT-$first.EBIT)/($middle.Sales-$first.Sales)),(($last.EBIT-$middle.EBIT)/($last.Sales-$middle.Sales)),($middle.DA/$middle.Sales),($middle.CAPEX/$middle.Sales),($last.Sales/$base.Rows[8].Sales-1d)
    $p1Margin = $first.EBIT/$first.Sales
    $p5Change = $middle.EBIT-$first.EBIT
    $p5FromSales = ($middle.Sales-$first.Sales)*$p1Margin
    'BRIDGE|{0}|P1 margin {1:P4}|P1/P5/P10 EBIT {2:F3}/{3:F3}/{4:F3}|P1-to-P5 EBIT change {5:F3}|at P1 operating margin {6:F3}|margin and transition change {7:F3}' -f $k,$p1Margin,$first.EBIT,$middle.EBIT,$last.EBIT,$p5Change,$p5FromSales,($p5Change-$p5FromSales)
}

$assets = $cashAfterSale
foreach ($key in $recovery.Keys) { $assets += $balance[$key]*$recovery[$key] }
$claims = $balance.AP+$balance.Pension+$balance.OtherLiabs+$balance.CashTaxClaim+$balance.Lease*$recoveryLeaseClaim+$dispositionCosts+$debtAfterSale
$denom = 1d
for ($period=1; $period -le $recoveryPeriod; $period++) { $denom *= 1d+$r }
$unflooredD = ($assets-$claims)/($denom*$shares)
$valueD = [math]::Max(0d,$unflooredD)
$weighted += $defaultProbability*$valueD
Assert-Equal 1d $prob 'Probability sum'
'D|proceeds {0:F6}|claims {1:F6}|residual {2:F6}|unfloored {3:F9}|floored {4:F9}' -f $assets,$claims,($assets-$claims),$unflooredD,$valueD
'TOTAL|probability {0:F6}|weighted {1:F9}|debt recursion diagnostic weighted difference {2:F9}' -f $prob,$weighted,$weightedRecurrenceDifference
