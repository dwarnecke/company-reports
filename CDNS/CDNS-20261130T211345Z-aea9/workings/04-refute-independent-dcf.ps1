$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. Raw financial-statement inputs are in USD thousands.
# Cadence 2025 10-K and Sept. 2026 10-Q, consolidated statements and Notes 2-6, 12-15, 17.
$filings = @'
Line,FY25,FY24,FY23,YTD26,YTD25
Revenue,5296759,4641264,4089986,4691982,3856645
ProductAndMaintenanceCost,518673,436600,331760,502362,374672
ServicesCost,203576,210902,103281,187123,158823
OperatingIncome,1492042,1350763,1251225,1310360,1028707
ResearchAndDevelopmentExpense,1768772,1549093,1441796,1577251,1304190
CashIncomeTaxesNetOfRefunds,247367,510000,253700,448605,198770
NetIncome,1108888,1055484,1041144,992483,720752
DepreciationAndAmortization,227828,196935,145292,320159,163269
AcquiredIntangibleAmortization,105332,90449,61970,210741,75103
StockCompensation,455175,391219,325611,429836,342011
ReceivablesCashChange,-274894,-180287,-11748,-84285,-90666
InventoriesCashChange,-91029,-82771,-65895,-172927,-60858
PrepaidAndOtherCashChange,43382,-81529,39015,39812,-14834
OtherAssetsCashChange,-18569,11866,-45784,-38982,5811
PayablesAndAccrualsCashChange,184897,33676,5415,-263024,-23237
DeferredRevenueCashChange,69411,66478,-21583,148835,44456
OtherLongTermLiabilitiesCashChange,13551,23592,1802,7295,14546
OperatingCashFlow,1728781,1260551,1349176,1414436,1175286
CapitalExpenditure,141871,142542,102337,163254,100830
PurchasedIntangibles,0,0,166,6975,0
BusinessCombinationsNetCash,429538,737574,198351,2143429,250695
ContingentLiabilityExpense,128545,8322,0,0,128545
DivestitureAndInvestmentGain,69089,49593,34602,88611,22135
ChinaRevenue,679971,573096,679538,680715,505113
'@ | ConvertFrom-Csv
$balance = @{
    Cash = [decimal]'1452.020'; Equity = [decimal]'6875.251'; CarryingDebt = [decimal]'2633.242'
    Receivables = [decimal]'1110.591'; LongReceivables = [decimal]'60.900'
    Inventory = [decimal]'448.824'; Prepaids = [decimal]'342.452'; Payables = [decimal]'805.365'
    DeferredRevenue = [decimal]'1012.305'; LongDeferredRevenue = [decimal]'138.228'
    Property = [decimal]'603.189'; Goodwill = [decimal]'4926.955'; Intangibles = [decimal]'1792.006'
    DTA = [decimal]'789.077'; LongAssets = [decimal]'759.660'; LongLiabilities = [decimal]'760.383'
    PublicDebtInvestments = [decimal]'80.663'; PublicEquityInvestments = [decimal]'10.530'
    PrivateInvestments = [decimal]'145.037'; Trust = [decimal]'131.956'
    DTLSeptember = [decimal]'347.500'; DTLDecember = [decimal]'47.997'
}
$septemberBasic = [decimal]'274.379'
$quarterBasic = [decimal]'273.748'
$quarterDiluted = [decimal]'275.278'
$quarterSales = [decimal]'1633.311'
$quarterOperatingIncome = [decimal]'428.716'
$reportedPretax9M = [decimal]'1346.672'
$reportedTax9M = [decimal]'354.189'
$employeeExerciseProceeds = [decimal]'139.073'
$employeeWithholding = [decimal]'195.608'
$notes = @(
    @{ Size = [decimal]500; Coupon = [decimal]'0.042'; Due = [datetime]'2027-09-10' }
    @{ Size = [decimal]1000; Coupon = [decimal]'0.043'; Due = [datetime]'2029-09-10' }
    @{ Size = [decimal]150; Coupon = [decimal]'0.04955'; Due = [datetime]'2029-08-14' }
    @{ Size = [decimal]1000; Coupon = [decimal]'0.047'; Due = [datetime]'2034-09-10' }
)
$facility = [decimal]1250
$undrawnFee = [decimal]'0.000875'
$facilityNote = $notes[2]

# Cadence Oct. 26, 2026 CFO commentary, forecast ranges and cash flow figures.
$guide = @{
    RevenueLow = [decimal]1695; RevenueHigh = [decimal]1725
    MarginLow = [decimal]'0.30'; MarginHigh = [decimal]'0.31'
    EpsLow = [decimal]'1.23'; EpsHigh = [decimal]'1.29'
    AnnualCFO = [decimal]2000; AnnualCapex = [decimal]240; Q4Buybacks = [decimal]400
    AnnualGAAPTax = [decimal]'0.27'; AnnualNonOpLow = [decimal]0; AnnualNonOpHigh = [decimal]10
}
# Market rates as of the valuation date, and original scenario inputs.
$valuation = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$bump = [decimal]'0.01'
$cashToSales = [decimal]'0.05'
$withheldCash = [decimal]100
$privateCashShare = [decimal]'0.75'
$decemberFiscalShare = [decimal]'0.09'
$monthsLeft = 1
$recognitionMix = [decimal[]]@('0.5658','0.1242','0.13125','0.01875','0.16')
$chinaByStream = [decimal[]]@('0.148','0.20','0.17','0.10','0.07')
$stubGross = [decimal]'0.883'
$stubRD = [decimal]'0.323'
$stubSelling = [decimal]'0.147'
$stubAdmin = [decimal]'0.054'
$stubSBC = [decimal]'0.09'
$stubDep = [decimal]'0.024'
$acquiredToCost = [decimal]'0.58'
$newIntangibleRatio = [decimal]'0.40'
$newLife = 7
$preFadeYear = 5
$dtaUse = [decimal[]]@(30,30,25,15,0,0,0,0,0,0)
# The first six amounts are as filed in Note 6. Later buckets apportion filed 460.077.
$amortFiscal = [decimal[]]@('78.406','294.327','286.974','261.410','216.778','194.034',170,140,90,45,'15.077')

$outcomes = @'
ID,Name,Weight,g,MoatReturn,Tax,Refi
A,Qualified Workflows,0.55,3.5,14.0,25.5,5.75
B,Integrated Systems,0.20,4.0,14.0,25.5,5.95
C,Workflow Displacement,0.15,2.0,0,26.0,6.75
D,China Access Loss,0.09,3.0,14.0,26.5,6.45
E,Financial Restructuring,0.01,0,0,0,0
'@ | ConvertFrom-Csv
$revenueKnots = @'
ID,Period,CoreSoftware,CoreHardware,IPLicense,IPRoyalty,StandaloneSDA,Attach,ChinaLoss
A,1,13,16,16,24,15,0,0
A,3,11,12,13,17,13,0,0
A,5,8,8,9,11,9,0,0
A,10,4,3.5,4,4.5,4.5,0,0
B,1,14,18,18,27,16,7,0
B,3,13,16,17,22,15,12,0
B,5,10,12,13,17,12,9,0
B,10,4.9,4,5,6,5.2,1,0
C,1,9,10,11,18,9,0,0
C,3,0,-3,1,6,5,0,0
C,5,-1,-1,0,2,3,0,0
C,10,2.2,1.8,2,2.5,2.7,0,0
D,1,13,16,16,24,15,0,55
D,2,12,14,14.5,20.5,14,0,75
D,3,11,12,13,17,13,0,78
D,5,8,8,9,11,9,0,78
D,10,4,3.5,4,4.5,4.5,0,78
'@ | ConvertFrom-Csv
$costKnots = @'
ID,Period,Gross,RD,Selling,Admin,OtherCost,SBC,Capex,Dep,NWC,OtherSpend
A,1,88.4,32.8,14.7,5.7,0.9,8.9,3.6,2.4,2.3,1.6
A,3,89.2,32.5,14.2,5.2,0.7,8.5,3.6,2.45,3.5,1.9
A,5,89.2,32.7,14.2,5.2,0.7,8.3,3.5,2.5,3.5,2.2
A,10,87.9,32.8,14.5,5.3,0.8,8.0,3.2,2.6,3.0,2.2
B,1,88.1,33.3,15.1,5.7,1.1,9.2,4.0,2.5,3.5,2.5
B,3,89.2,32.7,14.6,5.2,1.0,8.9,4.3,2.65,5.0,3.2
B,5,89.9,31.5,13.8,4.9,0.9,8.6,4.1,2.85,5.0,3.5
B,10,89.5,31.8,14.1,5.0,0.8,8.3,3.5,2.9,4.5,3.5
C,1,87.5,33.6,15.3,5.9,1.1,9.0,3.2,2.4,3.2,0.8
C,3,84.5,35.4,16.2,6.3,1.6,9.4,3.0,2.4,4.5,0.7
C,5,83.3,35.3,15.9,6.3,1.5,9.2,2.7,2.35,3.7,0.65
C,10,83.1,34.9,15.7,6.2,1.2,8.8,2.5,2.3,3.0,0.65
D,1,87.4,34.3,15.0,6.2,1.1,9.0,3.4,2.4,4.2,1.4
D,3,86.9,34.5,15.1,6.1,1.1,8.8,3.3,2.4,3.8,1.4
D,5,88.2,33.6,14.7,5.7,0.9,8.5,3.2,2.45,3.3,1.5
D,10,87.4,33.4,14.5,5.5,0.9,8.1,3.1,2.5,3.0,1.5
'@ | ConvertFrom-Csv
$distress = @{
    Cash = [decimal]150; Receivables = [decimal]'0.65'; Inventory = [decimal]'0.30'
    Property = [decimal]'0.45'; Intangibles = [decimal]'0.35'; Private = [decimal]'0.35'
    Costs = [decimal]150; OtherPriorityClaims = [decimal]600
}
# Cadence and ANSYS 10-K financial statements for book-return cross-check.
$benchmarks = @'
Company,FY,Sales,EBIT,AddBack,Tax,Equity,Debt,Cash,Investments
Cadence,2023,4089.986,1251.225,0,0.255,3404.271,649.056,1008.152,268.680
Cadence,2024,4641.264,1350.763,8.322,0.255,4673.578,2476.183,2644.030,264.711
Cadence,2025,5296.759,1492.042,128.545,0.255,5474.181,2480.150,3001.317,221.730
ANSYS,2023,2269.949,626.135,0,0.155,5390.364,753.891,860.201,0.189
ANSYS,2024,2544.809,717.888,0,0.198,6086.440,754.208,1446.743,50.774
'@ | ConvertFrom-Csv

function Sum-Decimal([decimal[]]$Values) {
    [decimal]$total = 0
    foreach ($value in $Values) { $total += $value }
    $total
}

function Discount([decimal]$Rate, [int]$Years) {
    [decimal]$product = 1
    for ($i = 0; $i -lt $Years; $i++) { $product *= 1 + $Rate }
    $product
}

function Check-Close([decimal]$Actual, [decimal]$Expected, [string]$Name) {
    if ([Math]::Abs($Actual - $Expected) -gt [decimal]'0.0000001') {
        throw "$Name failed: $Actual versus $Expected"
    }
}

Check-Close ([decimal]121 / (Discount ([decimal]'0.10') 2)) 100 'Known discount'
Check-Close (Sum-Decimal @($outcomes.Weight)) 1 'Probability sum'
Check-Close (Sum-Decimal $recognitionMix) 1 'Sales mix'
Check-Close (Sum-Decimal $amortFiscal) $balance.Intangibles 'Legacy amortization'
$r = $treasury + $erp

$ttm = @{}
$ytd = @{}
foreach ($row in $filings) {
    $ttm[$row.Line] = ([decimal]$row.FY25 + [decimal]$row.YTD26 - [decimal]$row.YTD25) / 1000
    $ytd[$row.Line] = [decimal]$row.YTD26 / 1000
}
$ttmWC = -($ttm.ReceivablesCashChange + $ttm.InventoriesCashChange + $ttm.PrepaidAndOtherCashChange +
    $ttm.PayablesAndAccrualsCashChange + $ttm.DeferredRevenueCashChange)
$ttmAllWC = $ttmWC - $ttm.OtherAssetsCashChange - $ttm.OtherLongTermLiabilitiesCashChange
$ttmGross = 1 - ($ttm.ProductAndMaintenanceCost + $ttm.ServicesCost) / $ttm.Revenue
$ttmOtherDA = $ttm.DepreciationAndAmortization - $ttm.AcquiredIntangibleAmortization
$shares = $septemberBasic + $quarterDiluted - $quarterBasic
$debtStart = Sum-Decimal @($notes | ForEach-Object { $_.Size })
$publicInvestments = $balance.PublicDebtInvestments + $balance.PublicEquityInvestments
$septemberFunds = $ttm.Revenue * $cashToSales
$capital = $balance.Equity + $balance.CarryingDebt - $balance.Cash +
    $septemberFunds - $publicInvestments - $balance.PrivateInvestments
$leverage = $debtStart / $capital

$lastQuarterFraction = [decimal]$monthsLeft / 3
$elapsed = 1 - $lastQuarterFraction
$q4Revenue = ($guide.RevenueLow + $guide.RevenueHigh) / 2
$q4NIMidpoint = ($guide.EpsLow + $guide.EpsHigh) / 2 * $shares
$q4Margin = ($guide.MarginLow + $guide.MarginHigh) / 2
$q4NonOp = ($guide.AnnualNonOpLow + $guide.AnnualNonOpHigh) / 2 - ($reportedPretax9M - $ytd.OperatingIncome)
$q4Pretax = $q4Revenue * $q4Margin + $q4NonOp
$q4TaxRate = ($guide.AnnualGAAPTax * ($reportedPretax9M + $q4Pretax) - $reportedTax9M) / $q4Pretax
$openingCoupon = Sum-Decimal @($notes | ForEach-Object { $_.Size * $_.Coupon })
$q4CFO = $guide.AnnualCFO - $ytd.OperatingCashFlow
$q4Capex = $guide.AnnualCapex - $ytd.CapitalExpenditure
$q4Timing = $q4NIMidpoint + ($stubDep + $stubSBC) * $q4Revenue + $amortFiscal[0] - $q4CFO
$fy26 = $ytd.Revenue + $q4Revenue
$revenueRow = $filings | Where-Object Line -eq Revenue
$q4FY25 = ([decimal]$revenueRow.FY25 - [decimal]$revenueRow.YTD25) / 1000
$comparableSales = $fy26 + ($q4FY25 - $q4Revenue) * $lastQuarterFraction
$valuationCash = $balance.Cash + $elapsed * ($q4CFO - $q4Capex - $guide.Q4Buybacks) +
    ([decimal]2 / 9) * ($employeeExerciseProceeds - $employeeWithholding)
$openingMinCash = $fy26 * $cashToSales
$excess = $valuationCash - $openingMinCash - $withheldCash + $publicInvestments +
    $balance.PrivateInvestments * $privateCashShare
$septemberCurr = $balance.Receivables + $balance.Inventory + $balance.Prepaids - $publicInvestments
$openingCurrentPayable = $balance.Payables + $balance.DeferredRevenue
$fixedAssets = $balance.LongAssets - $balance.Trust - $balance.PrivateInvestments
$fixedLiabilities = $balance.LongLiabilities - $balance.Trust + $balance.LongDeferredRevenue
$septemberCheck = $septemberFunds + $septemberCurr + $balance.Property + $balance.Goodwill +
    $balance.Intangibles + $balance.DTA + $fixedAssets - $openingCurrentPayable - $fixedLiabilities
Check-Close $septemberCheck $capital 'September capital'
$openingProperty = $balance.Property + $elapsed * ($q4Capex - $q4Revenue * $stubDep)
$openingLegacy = $balance.Intangibles - $elapsed * $amortFiscal[0]
$dtlPoolSeptember = $balance.DTLSeptember - $balance.DTLDecember
# Use the combined book-amortization profile through Nov. 2036 as the runoff proxy.
# The last December's residual is outside the acquisition-specific tax proxy.
$amortThroughYear10 = $balance.Intangibles - $amortFiscal[-1] / 12
$dtlPerAmort = $dtlPoolSeptember / $amortThroughYear10
$dtlElapsed = $elapsed * $amortFiscal[0] * $dtlPerAmort

function Rate-Path($Anchors, [string]$Metric, [int]$Year) {
    $lo = @($Anchors | Where-Object { [int]$_.Period -le $Year })[-1]
    $hi = @($Anchors | Where-Object { [int]$_.Period -ge $Year })[0]
    $lowRate = [decimal]$lo.$Metric / 100
    if ($lo.Period -eq $hi.Period) { return $lowRate }
    $slope = ([decimal]$hi.$Metric / 100 - $lowRate) / ([int]$hi.Period - [int]$lo.Period)
    $lowRate + ($Year - [int]$lo.Period) * $slope
}

function Calculate($Case, [decimal]$Rate, [decimal]$Funding, [int]$Version, $Freeze, $SpendOverride) {
    $drivers = @($revenueKnots | Where-Object ID -eq $Case.ID)
    $costs = @($costKnots | Where-Object ID -eq $Case.ID)
    $metrics = 'CoreSoftware','CoreHardware','IPLicense','IPRoyalty','StandaloneSDA'
    $rates = 'Gross','RD','Selling','Admin','OtherCost','SBC','Capex','Dep','NWC','OtherSpend'
    $g = [decimal]$Case.g / 100
    $Rcapital = [decimal]$Case.MoatReturn / 100
    if ($Rcapital -eq 0) { $Rcapital = $Rate }
    $tax = [decimal]$Case.Tax / 100
    $refi = [decimal]$Case.Refi / 100
    $dtlActive = $Version -ge 3
    $correctedOpeningCurrent = $septemberCurr + $elapsed * $q4Timing
    $workingLiability = $fixedLiabilities
    $remainingDTL = [decimal]0
    if ($dtlActive) {
        $correctedOpeningCurrent -= $dtlElapsed
        $workingLiability -= $dtlElapsed
        $remainingDTL = $dtlPoolSeptember - $dtlElapsed
    }
    $currentAssetRatio = $correctedOpeningCurrent / $fy26
    $wc = $openingMinCash + $correctedOpeningCurrent - $openingCurrentPayable
    $pp = $openingProperty
    $legacy = $openingLegacy
    $newIP = [decimal]0
    $goodwill = $balance.Goodwill
    $deferredAsset = $balance.DTA
    $debt = $debtStart
    $ownerEquity = $wc + $pp + $legacy + $goodwill + $deferredAsset + $fixedAssets - $workingLiability - $debt
    $counterfactual = [decimal[]]@($recognitionMix | ForEach-Object { $_ * $fy26 })
    $lastFiscal = [decimal[]]@($recognitionMix | ForEach-Object { $_ * $q4Revenue * $lastQuarterFraction / $decemberFiscalShare })
    $investedInIP = [decimal[]]::new(10)
    $prevSales = $comparableSales
    $prevEbit = [decimal]0
    $prevNopat = [decimal]0
    $pv = [decimal]0
    $factor = [decimal]1
    $rows = @(for ($n = 1; $n -le 10; $n++) {
        $openingDate = $valuation.AddYears($n - 1)
        $closeDate = $valuation.AddYears($n)
        $days = [decimal]($closeDate - $openingDate).Days
        $fiscal = [decimal[]]::new(5)
        $sales = [decimal[]]::new(5)
        $loss = Rate-Path $drivers ChinaLoss $n
        for ($j = 0; $j -lt 5; $j++) {
            $growth = Rate-Path $drivers $metrics[$j] $n
            if ($j -eq 4) { $growth += Rate-Path $drivers Attach $n }
            $counterfactual[$j] += $counterfactual[$j] * $growth
            $fiscal[$j] = $counterfactual[$j] * (1 - $chinaByStream[$j] * $loss)
            $sales[$j] = $fiscal[$j] + $decemberFiscalShare * ($lastFiscal[$j] - $fiscal[$j])
        }
        $revenue = Sum-Decimal $sales
        $lastFiscal = $fiscal
        $p = @{}
        foreach ($metric in $rates) { $p[$metric] = Rate-Path $costs $metric $n }
        $stub = [decimal]0
        $stubAmortFraction = [decimal]1 / 12
        if ($n -eq 1) {
            $stub = $q4Revenue * $lastQuarterFraction
            $stubAmortFraction = $lastQuarterFraction
        }
        $q4Amort = $amortFiscal[$n - 1] * $stubAmortFraction
        $legacyA = $q4Amort + $amortFiscal[$n] * ([decimal]11 / 12)
        $newA = [decimal]0
        for ($v = [Math]::Max(0,$n - $newLife - 1); $v -lt $n - 1; $v++) {
            $newA += $investedInIP[$v] / $newLife
        }
        $daAcquired = $legacyA + $newA
        $run = $revenue - $stub
        $gross = $run * $p.Gross + $stub * $stubGross - $acquiredToCost * $daAcquired
        $rd = $run * $p.RD + $stub * $stubRD
        $selling = $run * $p.Selling + $stub * $stubSelling
        $admin = $run * $p.Admin + $stub * $stubAdmin
        $sbc = $run * $p.SBC + $stub * $stubSBC
        $ebit = $run * ($p.Gross - $p.RD - $p.Selling - $p.Admin - $p.OtherCost) +
            $stub * $q4Margin - $daAcquired
        if ($n -eq 1) { $ebit += $q4Amort }
        $capex = $run * $p.Capex
        if ($n -eq 1) { $capex += $q4Capex * $lastQuarterFraction }
        $ordinaryDep = $run * $p.Dep + $stub * $stubDep
        $da = $ordinaryDep + $daAcquired
        $wcRatio = $p.NWC
        if ($null -ne $Freeze -and $n -gt $preFadeYear) {
            $ebit = $revenue * $Freeze.Margin
            $capex = $revenue * $Freeze.CapexRatio
            $da = $revenue * $Freeze.DARatio
            $ordinaryDep = $da - $daAcquired
            $wcRatio = $Freeze.WCRatio
        }
        $endCash = $revenue * $cashToSales
        $endWC = $endCash + $revenue * $wcRatio
        $deltaWC = $endWC - $wc
        $nopat = $ebit * (1 - $tax)
        $other = $run * $p.OtherSpend
        if ($n -gt $preFadeYear) {
            $normalDeltaWC = $endWC * $g / (1 + $g)
            $longRunOther = $nopat * $g / $Rcapital + $da - $capex - $normalDeltaWC
            $progress = [decimal]($n - $preFadeYear) / (10 - $preFadeYear)
            $other = (1 - $progress) * $other + $progress * $longRunOther
            if ($null -ne $SpendOverride) { $other = $SpendOverride[$n - 1].CashTechnology }
        }
        $dtlUse = [decimal]0
        if ($dtlActive) {
            $dtlUse = [Math]::Min($remainingDTL, $legacyA * $dtlPerAmort)
            $remainingDTL -= $dtlUse
        }
        $otherNet = $other + $dtlUse - $dtaUse[$n - 1]
        $netReinvestment = $capex + $deltaWC + $otherNet - $da
        $interest = $debt * $refi
        foreach ($issue in $notes) {
            if ($issue.Due -le $openingDate) { continue }
            $couponFraction = [decimal]1
            if ($Version -ge 1 -and $issue.Due -lt $closeDate) {
                $couponFraction = [decimal]($issue.Due - $openingDate).Days / $days
            }
            $interest += $issue.Size * ($issue.Coupon - $refi) * $couponFraction
        }
        $commitFee = [decimal]0
        if ($Version -ge 2 -and $facilityNote.Due -gt $openingDate) {
            $feeDays = $days
            if ($facilityNote.Due -lt $closeDate) { $feeDays = [decimal]($facilityNote.Due - $openingDate).Days }
            $commitFee = ($facility - $facilityNote.Size) * $undrawnFee * $feeDays / $days
        }
        $bookTax = ($ebit - $interest - $commitFee) * $tax
        if ($Version -ge 4 -and $n -eq 1) {
            $decemberInterest = ($openingCoupon + ($facility - $facilityNote.Size) * $undrawnFee) / 12
            $decemberPretax = $stub * $q4Margin - $decemberInterest
            $bookTax += $decemberPretax * ($q4TaxRate - $tax)
        }
        $ni = $ebit - $interest - $commitFee - $bookTax
        $borrow = $Funding * $netReinvestment
        $ownerCash = $ni + $da - $capex - $deltaWC - $otherNet + $borrow
        $debt += $borrow
        $cashTax = $bookTax + $dtlUse - $dtaUse[$n - 1]
        $ownerEquity += $ni - $ownerCash
        $pp += $capex - $ordinaryDep
        $investedInIP[$n - 1] = $other * $newIntangibleRatio
        $legacy -= $legacyA
        $newIP += $investedInIP[$n - 1] - $newA
        $goodwill += $other - $investedInIP[$n - 1]
        $deferredAsset -= $dtaUse[$n - 1]
        $currentAssets = $revenue * $currentAssetRatio
        $currentLiabilities = $currentAssets + $endCash - $endWC
        $workingLiability -= $dtlUse
        $assets = $endCash + $currentAssets + $pp + $legacy + $newIP + $goodwill + $deferredAsset + $fixedAssets
        $liabilities = $currentLiabilities + $workingLiability
        $plug = $assets - $liabilities - $debt - $ownerEquity
        Check-Close $plug 0 "Balance sheet $($Case.ID) period $n"
        $factor *= 1 + $Rate
        $ownerPV = $ownerCash / $factor
        $pv += $ownerPV
        $marginalEbit = $null
        $marginalNopat = $null
        if ($n -gt 1) {
            $marginalEbit = ($ebit - $prevEbit) / ($revenue - $prevSales)
            $marginalNopat = ($nopat - $prevNopat) / ($revenue - $prevSales)
        }
        [pscustomobject]@{
            Year = $n; End = $closeDate.ToString('yyyy-MM-dd'); Sales = $revenue; Fiscal = Sum-Decimal $fiscal;
            Core = $sales[0] + $sales[1]; IP = $sales[2] + $sales[3]; SDA = $sales[4]
            Growth = $revenue / $prevSales - 1; Gross = $gross; RD = $rd; Selling = $selling; Admin = $admin
            EBIT = $ebit; NOPAT = $nopat; Margin = $ebit / $revenue; MarginalEBIT = $marginalEbit
            MarginalNOPAT = $marginalNopat; Interest = $interest; Fees = $commitFee; BookTax = $bookTax
            CashTax = $cashTax; NI = $ni; SBC = $sbc; DA = $da; ProprietaryDA = $ordinaryDep
            LegacyAmort = $legacyA; NewAmort = $newA; Capex = $capex; DeltaWC = $deltaWC
            CashTechnology = $other; OtherNet = $otherNet; DTLReleased = $dtlUse; NetInvestment = $netReinvestment
            Borrow = $borrow; OwnerCash = $ownerCash; Factor = $factor; OwnerPV = $ownerPV
            Assets = $assets; Liabilities = $liabilities; Debt = $debt; Equity = $ownerEquity
            BalanceDifference = $plug; CapexRatio = $capex / $revenue; DARatio = $da / $revenue
            WCRatio = $wcRatio; Leverage = $debt / ($ebit + $da); Coverage = $ebit / ($interest + $commitFee)
        }
        $wc = $endWC
        $prevSales = $revenue
        $prevEbit = $ebit
        $prevNopat = $nopat
    })

    $last = $rows[-1]
    $sales11 = $last.Sales * (1 + $g)
    $ebit11 = $last.Margin * $sales11
    $nopat11 = $ebit11 * (1 - $tax)
    $interest11 = $debt * $refi
    $ni11 = $nopat11 - $interest11 * (1 - $tax)
    $reinvest11 = $g / $Rcapital * $nopat11
    $borrow11 = $Funding * $reinvest11
    $wc11 = $g * $last.Sales * ($cashToSales + $last.WCRatio)
    $other11 = $reinvest11 - $last.CapexRatio * $sales11 + $last.DARatio * $sales11 - $wc11
    if ($null -eq $SpendOverride) {
        Check-Close $other11 ($last.CashTechnology * (1 + $g)) "Terminal reinvestment $($Case.ID)"
    }
    if ($dtlActive) { Check-Close $remainingDTL 0 "Runoff of DTL in $($Case.ID)" }
    $ocf11 = $ni11 - $reinvest11 + $borrow11
    $terminal = $ocf11 / ($Rate - $g)
    $pvTerminal = $terminal / $factor
    $equityValue = $pv + $pvTerminal + $excess
    $raw = $equityValue / $shares
    $preFade = $rows[$preFadeYear - 1]
    $steadyDA = $last.ProprietaryDA * (1 + $g)
    for ($age = 1; $age -le $newLife; $age++) {
        $steadyDA += $other11 * $newIntangibleRatio / $newLife / (Discount $g $age)
    }
    [pscustomobject]@{
        ID = $Case.ID; Weight = [decimal]$Case.Weight; Rows = $rows; Growth = $g; Return = $Rcapital
        FY27 = $rows[0].Fiscal; Discount10 = $factor; ExplicitPV = $pv; PVTerminal = $pvTerminal
        Terminal = $terminal; EquityValue = $equityValue; NOPAT11 = $nopat11; Interest11 = $interest11; NI11 = $ni11
        Reinvest11 = $reinvest11; Borrow11 = $borrow11; Other11 = $other11; OwnerCash11 = $ocf11
        Raw = $raw; Value = [Math]::Max([decimal]0,$raw); DebtGrowthGap = $borrow11 - $g * $debt
        SteadyDAGap11 = $steadyDA - $last.DARatio * $sales11
        TerminalCoreShare = $last.Core / $last.Sales
        P1Operating = $rows[0].Margin; PreFadeOperating = $preFade.Margin
        IncrementalEBITFromFade = ($last.EBIT - $preFade.EBIT) / ($last.Sales - $preFade.Sales)
    }
}

$recovery = $distress.Cash +
    ($balance.Receivables + $balance.LongReceivables) * $distress.Receivables +
    $balance.Inventory * $distress.Inventory + $balance.Property * $distress.Property +
    $balance.Intangibles * $distress.Intangibles + $publicInvestments + $balance.PrivateInvestments * $distress.Private
$rawDefault = ($recovery - $distress.Costs - $distress.OtherPriorityClaims - $debtStart) / (1 + $r) / $shares
$defaultValue = [Math]::Max([decimal]0,$rawDefault)
$defaultWeight = [decimal]($outcomes | Where-Object ID -eq E).Weight
$weighted = [decimal[]]::new(5)
$stages = @(for ($version = 0; $version -le 4; $version++) {
    $weighted[$version] = $defaultValue * $defaultWeight
    foreach ($case in $outcomes | Where-Object ID -ne E) {
        $base = Calculate $case $r $leverage $version $null $null
        $weighted[$version] += $base.Value * $base.Weight
        [pscustomobject]@{ Version = $version; ID = $case.ID; Value = $base.Value; Results = $base }
    }
})
$final = @($stages | Where-Object Version -eq 4)
function Calculate-Sensitivities([int]$Version) {
    foreach ($case in $outcomes | Where-Object ID -ne E) {
        $base = ($stages | Where-Object { $_.Version -eq $Version -and $_.ID -eq $case.ID }).Results
        $checked = $base.Rows[$preFadeYear - 1]
        $low = Calculate $case ($r - $bump) $leverage $Version $null $base.Rows
        $high = Calculate $case ($r + $bump) $leverage $Version $null $base.Rows
        $no = Calculate $case $r 0 $Version $null $null
        $freeze = Calculate $case $r $leverage $Version $checked $base.Rows
        foreach ($row in $freeze.Rows | Where-Object Year -gt $preFadeYear) {
            foreach ($property in 'Margin','CapexRatio','DARatio','WCRatio') {
                Check-Close $row.$property $checked.$property "Frozen $property $($case.ID)"
            }
        }
        [pscustomobject]@{
            Version = $Version; ID = $case.ID; Minus100 = $low.Value; Plus100 = $high.Value
            NoBorrow = $no.Value; Freeze = $freeze.Value
        }
    }
}
$sensitivities = @(Calculate-Sensitivities 0; Calculate-Sensitivities 4)
$priorCapital = @{}
$returns = @(foreach ($item in $benchmarks) {
    $book = [decimal]$item.Equity + [decimal]$item.Debt - [decimal]$item.Cash -
        [decimal]$item.Investments + $cashToSales * [decimal]$item.Sales
    $nopat = ([decimal]$item.EBIT + [decimal]$item.AddBack) * (1 - [decimal]$item.Tax)
    if ($priorCapital.ContainsKey($item.Company)) {
        [pscustomobject]@{
            Company = $item.Company; FY = $item.FY; Capital = $book; NOPAT = $nopat
            ROIC = $nopat / (($book + $priorCapital[$item.Company]) / 2)
        }
    }
    $priorCapital[$item.Company] = $book
})

'Known decimal calculation, share mix, weight and balance checks passed.'
$ttm.GetEnumerator() | Sort-Object Key | Format-Table -AutoSize | Out-String -Width 160
[pscustomobject]@{
    R = $r; Shares = $shares; Capital = $capital; L = $leverage; ExcessAssets = $excess
    Cash = $valuationCash; SalesFY26 = $fy26; SalesPriorNovemberYear = $comparableSales
    Q3Annualized = $quarterSales * 4; Q3EBITMargin = $quarterOperatingIncome / $quarterSales
    Q4ImpliedGAAPPretax = $q4Pretax; Q4ImpliedGAAPTaxRate = $q4TaxRate
    Q4EPSFromPretaxAndTax = $q4Pretax * (1 - $q4TaxRate) / $shares
    TTMGross = $ttmGross; TTMOtherDA = $ttmOtherDA; TTMWorkingCap = $ttmWC; TTMExtendedWorkingCap = $ttmAllWC
    DTLCashPoolSeptember = $dtlPoolSeptember; DTLElapsed = $dtlElapsed; DTLElapsedTaxRate = $dtlPerAmort
    DistressEstate = $recovery; DistressRawPerShare = $rawDefault; DistressFloor = $defaultValue
    TrailingROIC = $ttm.OperatingIncome * [decimal]'0.745' / $capital
} | Format-List | Out-String
$returns | Format-Table -AutoSize | Out-String -Width 160
$stages | Select-Object Version,ID,Value | Format-Table -AutoSize | Out-String -Width 130
for ($v = 0; $v -le 4; $v++) {
    $delta = [decimal]0
    if ($v -gt 0) { $delta = $weighted[$v] - $weighted[$v - 1] }
    'Version {0} weighted {1:F9}; sequential effect {2:+0.000000;-0.000000;0}' -f $v,$weighted[$v],$delta
    if ($v -eq 0) { continue }
    foreach ($current in $stages | Where-Object Version -eq $v) {
        $previous = $stages | Where-Object { $_.Version -eq ($v - 1) -and $_.ID -eq $current.ID }
        'Version {0}, {1}: {2:F2} to {3:F2}; effect {4:+0.00;-0.00;0.00}' -f $v,$current.ID,$previous.Value,
            $current.Value,($current.Value - $previous.Value)
    }
}
$sensitivities | Format-Table -AutoSize | Out-String -Width 160
function Print-Schedule($Schedule, [string[]]$Columns) {
    $Columns -join ','
    foreach ($row in $Schedule) {
        $values = foreach ($key in $Columns) {
            if ($row.$key -is [decimal]) { '{0:0.000000}' -f $row.$key }
            else { $row.$key }
        }
        $values -join ','
    }
}
foreach ($item in $final) {
    $result = $item.Results
    $result | Select-Object * -ExcludeProperty Rows | Format-List | Out-String -Width 170
    Print-Schedule $result.Rows @('Year','Sales','Core','IP','SDA','Growth','EBIT','Margin','MarginalEBIT',
        'SBC','Capex','DA','DeltaWC','CashTechnology','DTLReleased','OtherNet','NetInvestment','NI','Borrow','OwnerCash')
    Print-Schedule $result.Rows @('Year','End','Interest','Fees','BookTax','CashTax','Factor','OwnerPV',
        'Assets','Liabilities','Debt','Equity','BalanceDifference','Leverage','Coverage')
}

