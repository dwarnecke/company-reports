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
$cashToSales = [decimal]'0.05'
$withheldCash = [decimal]100
$privateCashShare = [decimal]'0.75'
$decemberFiscalShare = [decimal]'0.09'
$monthsLeft = 1
$recognitionMix = [decimal[]]@('0.5658','0.1242','0.13125','0.01875','0.16')
$chinaByStream = [decimal[]]@('0.148','0.20','0.17','0.10','0.07')
$stubSBC = [decimal]'0.09'
$stubDep = [decimal]'0.024'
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

# Filed numbers and forecast paths above are the inputs reviewed from the earlier stages.
# The phase order reproduces the published finding attribution. R4 affects the growth display only.
$edits = 'Opening Model','R1','R2','R3','R5'
$rootRun = Split-Path $PSScriptRoot -Parent
$stageFiles = @{
    Weigh = Join-Path $rootRun '02-weigh.md'
    Model = Join-Path $rootRun '03-model.md'
    Refute = Join-Path $rootRun '04-refute.md'
    Compare = Join-Path $rootRun '05-compare.md'
}
$locale = [System.Globalization.CultureInfo]::InvariantCulture
$tolerance = [decimal]'0.000000001'

function Confirm-Exact([decimal]$Actual, [decimal]$Expected, [string]$Check) {
    if ([Math]::Abs($Actual - $Expected) -gt $tolerance) {
        throw "$Check mismatch: expected $Expected, got $Actual."
    }
}
function Add-Values([decimal[]]$Numbers) {
    [decimal]$sum = 0
    foreach ($number in $Numbers) { $sum += $number }
    $sum
}
function Get-AnnualDivisors([decimal]$Rate, [int]$Years) {
    [decimal]$value = 1
    foreach ($year in 1..$Years) {
        $value *= 1 + $Rate
        $value
    }
}
function Get-Money([string]$Value) {
    [decimal]::Parse(($Value -replace '[^\d\.\-−]','' -replace '−','-'), $locale)
}

$checkFactors = @(Get-AnnualDivisors ([decimal]'0.10') 2)
Confirm-Exact (121 / $checkFactors[-1]) 100 'Known discount check'
$discountRate = $treasury + $erp
$discountDivisors = @(Get-AnnualDivisors $discountRate 10)
$ttm = @{}
$current9M = @{}
foreach ($record in $filings) {
    $current9M[$record.Line] = [decimal]$record.YTD26 / 1000
    $ttm[$record.Line] = (([decimal]$record.YTD26 - [decimal]$record.YTD25) + [decimal]$record.FY25) / 1000
}
$workingCapitalUse = -($ttm.ReceivablesCashChange + $ttm.InventoriesCashChange + $ttm.PrepaidAndOtherCashChange +
    $ttm.PayablesAndAccrualsCashChange + $ttm.DeferredRevenueCashChange)
$quarterAvgDilution = $quarterDiluted - $quarterBasic
$dilutedShares = $septemberBasic + $quarterAvgDilution
$debtFace = Add-Values @($notes | ForEach-Object { $_.Size })
$publicAssets = $balance.PublicDebtInvestments + $balance.PublicEquityInvestments
$openingSeptemberCapital = $balance.Equity + $balance.CarryingDebt - $publicAssets -
    $balance.PrivateInvestments - ($balance.Cash - $ttm.Revenue * $cashToSales)
$debtShare = $debtFace / $openingSeptemberCapital

$decemberQ4 = [decimal]$monthsLeft / 3
$elapsed = 1 - $decemberQ4
$quarterGuidedSales = ($guide.RevenueLow + $guide.RevenueHigh) / 2
$quarterGuidedOperating = $quarterGuidedSales * ($guide.MarginLow + $guide.MarginHigh) / 2
$stubSales = $quarterGuidedSales * $decemberQ4
$stubOperating = $quarterGuidedOperating * $decemberQ4
$quarterGuidedEPS = ($guide.EpsLow + $guide.EpsHigh) / 2
$quarterCapex = $guide.AnnualCapex - $current9M.CapitalExpenditure
$quarterCFO = $guide.AnnualCFO - $current9M.OperatingCashFlow
$year26Sales = $current9M.Revenue + $quarterGuidedSales
$salesFY25 = [decimal]($filings | Where-Object Line -eq Revenue).FY25 / 1000
$sales9MFY25 = [decimal]($filings | Where-Object Line -eq Revenue).YTD25 / 1000
$oldDecemberSales = ($salesFY25 - $sales9MFY25) * $decemberQ4
$comparableYearSales = $year26Sales - $stubSales + $oldDecemberSales
$operatingCash0 = $year26Sales * $cashToSales
$guidedCash0 = $balance.Cash + $elapsed * ($quarterCFO - $quarterCapex - $guide.Q4Buybacks) +
    ([decimal]2 / 9) * ($employeeExerciseProceeds - $employeeWithholding)
$excessAssets = $guidedCash0 - $operatingCash0 - $withheldCash + $publicAssets +
    $balance.PrivateInvestments * $privateCashShare

$dtlPool = $balance.DTLSeptember - $balance.DTLDecember
$amort2026Elapsed = $amortFiscal[0] * $elapsed
$legacyToHorizon = $balance.Intangibles - $amortFiscal[-1] / 12
$dtlMultiplier = $dtlPool / $legacyToHorizon
$openingTaxRunoff = $amort2026Elapsed * $dtlMultiplier
$normalizedQuarterTiming = $quarterGuidedEPS * $dilutedShares + $amortFiscal[0] +
    $quarterGuidedSales * ($stubDep + $stubSBC) - $quarterCFO
$guidedQuarterPretax = $quarterGuidedOperating + ($guide.AnnualNonOpLow + $guide.AnnualNonOpHigh) / 2 -
    ($reportedPretax9M - $current9M.OperatingIncome)
$guidedDecemberTax = ($guide.AnnualGAAPTax * ($reportedPretax9M + $guidedQuarterPretax) - $reportedTax9M) /
    $guidedQuarterPretax
$facilityFeeFull = ($facility - $facilityNote.Size) * $undrawnFee
$initialCoupons = Add-Values @($notes | ForEach-Object { $_.Size * $_.Coupon })

$openingProperty = $balance.Property + $elapsed * ($quarterCapex - $quarterGuidedSales * $stubDep)
$openingIntangibles = $balance.Intangibles - $amort2026Elapsed
$netLongOperating = $balance.LongAssets - $balance.PrivateInvestments - $balance.LongLiabilities -
    $balance.LongDeferredRevenue
$septemberNonCashWC = $balance.Receivables + $balance.Inventory + $balance.Prepaids -
    $balance.Payables - $balance.DeferredRevenue - $publicAssets
$openingOperatingWC = $operatingCash0 + $septemberNonCashWC + $elapsed * $normalizedQuarterTiming

Confirm-Exact (Add-Values $amortFiscal) $balance.Intangibles 'Filed acquired amortization schedule'
Confirm-Exact (Add-Values $recognitionMix) 1 'Starting product mix'
Confirm-Exact ($ttm.Revenue * $cashToSales + $septemberNonCashWC + $balance.Property + $balance.Intangibles +
    $balance.Goodwill + $balance.DTA + $netLongOperating) $openingSeptemberCapital 'September operating capital'

function Expand-Path($Source, [string]$ID, [string[]]$Fields) {
    $nodes = @($Source | Where-Object ID -eq $ID | Sort-Object { [int]$_.Period })
    for ($step = 0; $step -lt $nodes.Count - 1; $step++) {
        $start = $nodes[$step]
        $next = $nodes[$step + 1]
        $span = [int]$next.Period - [int]$start.Period
        for ($offset = 0; $offset -lt $span; $offset++) {
            $row = @{}
            foreach ($field in $Fields) {
                $row[$field] = (([decimal]$start.$field * ($span - $offset)) +
                    ([decimal]$next.$field * $offset)) / (100 * $span)
            }
            $row
        }
    }
    $last = @{}
    foreach ($field in $Fields) { $last[$field] = [decimal]$nodes[-1].$field / 100 }
    $last
}

function Get-Revenues([string]$ID) {
    $products = 'CoreSoftware','CoreHardware','IPLicense','IPRoyalty','StandaloneSDA'
    $path = @(Expand-Path $revenueKnots $ID ($products + @('Attach','ChinaLoss')))
    $clean = [decimal[]]@($recognitionMix | ForEach-Object { $_ * $year26Sales })
    $priorDecember = $stubSales
    foreach ($yearDriver in $path) {
        [decimal]$salesFiscal = 0
        for ($i = 0; $i -lt $products.Count; $i++) {
            $rate = $yearDriver[$products[$i]]
            if ($i -eq 4) { $rate += $yearDriver.Attach }
            $clean[$i] *= 1 + $rate
            $salesFiscal += $clean[$i] * (1 - $yearDriver.ChinaLoss * $chinaByStream[$i])
        }
        $december = $decemberFiscalShare * $salesFiscal
        $priorDecember + $salesFiscal - $december
        $priorDecember = $december
    }
}

function Get-ReportRows([string]$File, [string]$Heading) {
    $lines = @(Get-Content -LiteralPath $File -Encoding UTF8)
    $headingIndex = [array]::LastIndexOf($lines,"## $Heading")
    if ($headingIndex -lt 0) { throw "Missing heading $Heading in $File." }
    for ($i = $headingIndex + 1; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line -like '## *') { break }
        if ($line.StartsWith('|')) {
            $pieces = $line.Trim().Trim('|').Split('|')
            $values = [string[]]@($pieces | ForEach-Object { $_.Trim() })
            ,$values
        }
    }
}

function Read-OutcomeTable([string]$File) {
    $rows = @(Get-ReportRows $File 'Outcome table')
    foreach ($row in $rows) {
        if ($row[0] -notmatch '^[A-Z]$') { continue }
        [pscustomobject]@{ID=$row[0]; Name=$row[1]; Probability=Get-Money $row[2]; FairValue=Get-Money $row[3]}
    }
}

function Rebuild-Outcome($Case, [int]$Phase) {
    $revenue = @(Get-Revenues $Case.ID)
    $metrics = 'Gross','RD','Selling','Admin','OtherCost','Capex','Dep','NWC','OtherSpend'
    $expenses = @(Expand-Path $costKnots $Case.ID $metrics)
    $capitalReturn = [decimal]$Case.MoatReturn / 100
    if ($capitalReturn -eq 0) { $capitalReturn = $discountRate }
    $tax = [decimal]$Case.Tax / 100
    $renewalCoupon = [decimal]$Case.Refi / 100
    $growth = [decimal]$Case.g / 100
    $priorWC = $openingOperatingWC
    $netOtherAssets = $netLongOperating
    $released = [decimal]0
    if ($Phase -ge 3) {
        $priorWC -= $openingTaxRunoff
        $netOtherAssets += $openingTaxRunoff
        $released = $openingTaxRunoff
    }
    $propertyBook = $openingProperty
    $acquiredBook = $openingIntangibles
    $goodwillBook = $balance.Goodwill
    $taxAssetBook = $balance.DTA
    $debt = $debtFace
    $ownerBook = $priorWC + $netOtherAssets + $propertyBook + $acquiredBook + $goodwillBook + $taxAssetBook - $debt
    $vintages = [decimal[]]::new(10)
    [decimal]$explicitPV = 0
    $annual = @(for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $openingDate = $valuation.AddYears($index)
        $closingDate = $valuation.AddYears($period)
        [decimal]$fullDays = ($closingDate - $openingDate).Days
        $run = $revenue[$index]
        $firstStub = $period -eq 1
        if ($firstStub) { $run -= $stubSales }
        $line = $expenses[$index]
        $amort = $amortFiscal[$period] * ([decimal]11 / 12) + $amortFiscal[$index] / 12
        if ($firstStub) { $amort += $amortFiscal[0] * ($decemberQ4 - [decimal]1 / 12) }
        $replacementAmort = [decimal]0
        for ($age = 1; $age -le $newLife -and $age -le $index; $age++) {
            $replacementAmort += $vintages[$index - $age] / $newLife
        }
        $preAmortMargin = $line.Gross - $line.RD - $line.Selling - $line.Admin - $line.OtherCost
        $ebit = $run * $preAmortMargin - $amort - $replacementAmort
        $depreciation = $run * $line.Dep
        $capitalSpend = $run * $line.Capex
        if ($firstStub) {
            $ebit += $stubOperating + $amortFiscal[0] * $decemberQ4
            $capitalSpend += $quarterCapex * $decemberQ4
            $depreciation += $stubSales * $stubDep
        }
        $depreciationAndAmort = $depreciation + $amort + $replacementAmort
        $closingWC = $revenue[$index] * ($line.NWC + $cashToSales)
        $deltaWC = $closingWC - $priorWC
        $nopat = $ebit * (1 - $tax)
        $technology = $run * $line.OtherSpend
        if ($period -gt $preFadeYear) {
            $convergence = [decimal]($period - $preFadeYear) / (10 - $preFadeYear)
            $sustainableWCUse = $closingWC / (1 + $growth) * $growth
            $aggregateMatureInvestment = $nopat * $growth / $capitalReturn
            $targetTechnology = $aggregateMatureInvestment - $capitalSpend + $depreciationAndAmort - $sustainableWCUse
            $technology = $convergence * $targetTechnology + (1 - $convergence) * $technology
        }
        $dtlCashUse = [decimal]0
        if ($Phase -ge 3) {
            $dtlCashUse = [Math]::Min($dtlPool - $released, $amort * $dtlMultiplier)
            $released += $dtlCashUse
        }
        $investment = $capitalSpend + $deltaWC + $technology + $dtlCashUse - $dtaUse[$index] - $depreciationAndAmort
        [decimal]$legacyOpeningPrincipal = 0
        [decimal]$legacyInterest = 0
        foreach ($loan in $notes) {
            if ($loan.Due -le $openingDate) { continue }
            $legacyOpeningPrincipal += $loan.Size
            [decimal]$legacyDays = $fullDays
            if ($Phase -ge 1 -and $loan.Due -lt $closingDate) { $legacyDays = ($loan.Due - $openingDate).Days }
            $legacyInterest += $loan.Size * ($loan.Coupon * $legacyDays + $renewalCoupon * ($fullDays - $legacyDays)) / $fullDays
        }
        $interest = $legacyInterest + ($debt - $legacyOpeningPrincipal) * $renewalCoupon
        $commitment = [decimal]0
        if ($Phase -ge 2 -and $facilityNote.Due -gt $openingDate) {
            $lastCommitmentDate = $closingDate
            if ($facilityNote.Due -lt $closingDate) { $lastCommitmentDate = $facilityNote.Due }
            [decimal]$commitmentDays = ($lastCommitmentDate - $openingDate).Days
            $commitment = $facilityFeeFull * $commitmentDays / $fullDays
        }
        $pretax = $ebit - $interest - $commitment
        $income = $pretax * (1 - $tax)
        if ($firstStub -and $Phase -ge 4) {
            $stubPretax = $stubOperating - ($initialCoupons + $facilityFeeFull) / 12
            $income -= $stubPretax * ($guidedDecemberTax - $tax)
        }
        $borrowing = $investment * $debtShare
        $cf = $income + $borrowing - $investment
        $explicitPV += $cf / $discountDivisors[$index]

        $debt += $borrowing
        $ownerBook += $income - $cf
        $propertyBook += $capitalSpend - $depreciation
        $vintages[$index] = $technology * $newIntangibleRatio
        $acquiredBook += $vintages[$index] - $amort - $replacementAmort
        $goodwillBook += $technology - $vintages[$index]
        $taxAssetBook -= $dtaUse[$index]
        $netOtherAssets += $dtlCashUse
        $closingOperatingCapital = $closingWC + $netOtherAssets + $propertyBook + $acquiredBook + $goodwillBook + $taxAssetBook
        Confirm-Exact $closingOperatingCapital ($ownerBook + $debt) "$($Case.ID) period $period operating balance sheet"
        $priorWC = $closingWC
        [pscustomobject]@{ Sales=$revenue[$index]; EBIT=$ebit; Cash=$cf; Income=$income; NOPAT=$nopat; End=$closingDate }
    })
    if ($Phase -ge 3) { Confirm-Exact $released $dtlPool "Acquisition tax runoff $($Case.ID)" }
    $nopat11 = $annual[-1].NOPAT * (1 + $growth)
    $p11Invest = ($growth / $capitalReturn) * $nopat11
    $p11NI = $nopat11 - $debt * $renewalCoupon * (1 - $tax)
    $terminalFCFE = $p11NI - (1 - $debtShare) * $p11Invest
    $terminal = $terminalFCFE / ($discountRate - $growth)
    $terminalPV = $terminal / $discountDivisors[-1]
    $equityPV = $explicitPV + $terminalPV + $excessAssets
    $fair = $equityPV / $dilutedShares
    [pscustomobject]@{
        ID=$Case.ID; Phase=$Phase; Raw=$fair; Value=[Math]::Max([decimal]0,$fair); Revenue1=$annual[0].Sales
        Growth1=$annual[0].Sales / $comparableYearSales - 1; Cash1=$annual[0].Cash
        R=$capitalReturn; ReinvestRate=$growth/$capitalReturn; NOPAT11=$nopat11; Income11=$p11NI; Investment11=$p11Invest
        Borrow11=$debtShare*$p11Invest; FCFE11=$terminalFCFE; Terminal=$terminal
        ExplicitPV=$explicitPV; TerminalPV=$terminalPV; EquityPV=$equityPV; Annual=$annual
    }
}

$refuteRows = @(Read-OutcomeTable $stageFiles.Refute)
$compareRows = @(Read-OutcomeTable $stageFiles.Compare)
$modelRows = @(Read-OutcomeTable $stageFiles.Model)
$weighRows = @(Get-ReportRows $stageFiles.Weigh 'Outcomes' | Where-Object { $_[0] -match '^[A-Z]$' })
$logs = @(Get-ReportRows $stageFiles.Refute 'Change log' | Where-Object { $_[0] -match '^R\d+$' })
$compareLogs = @(Get-ReportRows $stageFiles.Compare 'Change log' | Where-Object { $_[0] -match '^C\d+$' })
$applyRows = @(Get-ReportRows $stageFiles.Refute 'Findings' | Where-Object { $_[0] -match '^R\d+$' -and $_[3] -like '*, applied' })
$compareApplied = @(Get-ReportRows $stageFiles.Compare 'Findings' | Where-Object { $_[0] -match '^C\d+$' -and $_[3] -like 'Confirmed*' })
if ($compareApplied.Count -ne 0 -or $compareLogs.Count -ne 0) { throw 'Compare contains adopted changes requiring review.' }
if ($compareRows.Count -ne 5 -or $refuteRows.Count -ne 5 -or $modelRows.Count -ne 5 -or $weighRows.Count -ne 5) {
    throw 'The four outcome tables must contain all five outcomes.'
}

$estate = $distress.Cash + ($balance.Receivables + $balance.LongReceivables) * $distress.Receivables +
    $balance.Inventory * $distress.Inventory + $balance.Property * $distress.Property +
    $balance.Intangibles * $distress.Intangibles + $publicAssets + $balance.PrivateInvestments * $distress.Private
$rawE = ($estate - $debtFace - $distress.Costs - $distress.OtherPriorityClaims) / $discountDivisors[0] / $dilutedShares
$eValue = [Math]::Max([decimal]0,$rawE)
$runs = @(for ($phase = 0; $phase -lt $edits.Count; $phase++) {
    foreach ($case in $outcomes | Where-Object ID -ne E) { Rebuild-Outcome $case $phase }
})
$phaseWeighted = [decimal[]]::new($edits.Count)
foreach ($case in $outcomes) {
    $id = $case.ID
    $probability = [decimal]$case.Weight
    $previous = $modelRows | Where-Object ID -eq $id
    $refute = $refuteRows | Where-Object ID -eq $id
    $compare = $compareRows | Where-Object ID -eq $id
    $weigh = $weighRows | Where-Object { $_[0] -eq $id }
    if ($compare.Name -ne $case.Name -or $refute.Name -ne $case.Name -or $previous.Name -ne $case.Name -or $weigh[1] -ne $case.Name) {
        throw "Outcome $id lacks its expected name in an earlier stage."
    }
    foreach ($entry in @($previous,$refute,$compare)) { Confirm-Exact $entry.Probability $probability "$id carried probability" }
    Confirm-Exact (Get-Money $weigh[3]) $probability "$id Weigh probability"
    $minimumStep = [decimal]'0.05'
    if ($probability -lt [decimal]'0.10') { $minimumStep = [decimal]'0.01' }
    Confirm-Exact ($probability % $minimumStep) 0 "$id Weigh increment"
    $path = @($runs | Where-Object ID -eq $id)
    for ($i = 0; $i -lt $edits.Count; $i++) {
        $value = $eValue
        if ($id -ne 'E') { $value = $path[$i].Value }
        $phaseWeighted[$i] += $value * $probability
        $displayed = [decimal]::Round($value,2)
        if ($i -eq 0) { Confirm-Exact $displayed $previous.FairValue "$id original Model value" }
        if ($i -eq $edits.Count - 1) {
            Confirm-Exact $displayed $refute.FairValue "$id Refute value"
            Confirm-Exact $displayed $compare.FairValue "$id Compare value"
        }
        if ($id -eq 'E' -or $i -eq 0) { continue }
        $finding = $edits[$i]
        $matched = @($logs | Where-Object { $_[0] -eq $finding -and $_[1] -eq $id })
        if ($matched.Count -ne 1) { throw "Missing or duplicate log row $finding $id." }
        $numberMatch = [regex]::Matches($matched[0][3], '[$]([0-9]+\.[0-9]{2})')
        if ($numberMatch.Count -ne 3) { throw "Expected before, after and effect for $finding $id." }
        Confirm-Exact (Get-Money $numberMatch[0].Value) ([decimal]::Round($path[$i-1].Value,2)) "$finding $id before"
        Confirm-Exact (Get-Money $numberMatch[1].Value) $displayed "$finding $id after"
        $effectToken = [regex]::Match($matched[0][3], '[−\-+][$][0-9]+\.[0-9]{2}(?=\))')
        Confirm-Exact (Get-Money $effectToken.Value) ([decimal]::Round($value - $path[$i-1].Value,2)) "$finding $id effect"
        $probMatched = $matched[0][2] -split '→'
        Confirm-Exact (Get-Money $probMatched[0]) $probability "$finding $id before probability"
        Confirm-Exact (Get-Money $probMatched[1]) $probability "$finding $id after probability"
    }
}
if ($logs.Count -ne 16 -or $applyRows.Count -ne 5) { throw 'Unexpected Refute finding or change log count.' }

$scheduleRows = @(Get-ReportRows $stageFiles.Refute 'Corrections and independent valuation')
$yearRows = @($scheduleRows | Where-Object { $_[0] -match '^20(2[7-9]|3[0-6])$' })
$terminalRows = @($scheduleRows | Where-Object { $_[0] -match '^[A-D]$' })
if ($yearRows.Count -ne 10 -or $terminalRows.Count -ne 4) { throw 'Refute schedule years or terminal rows are missing.' }
$terminalMetrics = 'R','ReinvestRate','NOPAT11','Income11','Investment11','Borrow11','FCFE11','Terminal','ExplicitPV','TerminalPV','EquityPV'
$finalRuns = @($runs | Where-Object Phase -eq 4)
for ($i = 0; $i -lt $finalRuns.Count; $i++) {
    $rebuild = $finalRuns[$i]
    $published = $terminalRows | Where-Object { $_[0] -eq $rebuild.ID }
    for ($yearIndex = 0; $yearIndex -lt $yearRows.Count; $yearIndex++) {
        $year = $rebuild.Annual[$yearIndex]
        Confirm-Exact $year.End.Year ([decimal]$yearRows[$yearIndex][0]) 'November schedule year'
        Confirm-Exact ([decimal]::Round($year.Cash,2)) (Get-Money $yearRows[$yearIndex][$i+1]) "$($rebuild.ID) year $($year.End.Year) cash flow"
    }
    for ($column = 0; $column -lt $terminalMetrics.Count; $column++) {
        $metric = $terminalMetrics[$column]
        $number = $rebuild.$metric
        if ($column -lt 2) { $number *= 100 }
        Confirm-Exact ([decimal]::Round($number,2)) (Get-Money $published[$column+1]) "$($rebuild.ID) $metric terminal schedule"
    }
}

foreach ($row in $applyRows) {
    $finding = $row[0]
    [decimal]$effect = 0
    if ($finding -ne 'R4') {
        $pathIndex = [array]::IndexOf($edits,$finding)
        $effect = $phaseWeighted[$pathIndex] - $phaseWeighted[$pathIndex - 1]
    }
    Confirm-Exact ([decimal]::Round($effect,6)) (Get-Money $row[4]) "$finding signed weighted value effect"
    '{0}, weighted change {1:F6}' -f $finding,$effect
}

$weightPrinted = Add-Values @($compareRows | ForEach-Object Probability)
$valuePrinted = Add-Values @($compareRows | ForEach-Object { $_.Probability * $_.FairValue })
Confirm-Exact $weightPrinted 1 'Printed probability sum'
foreach ($file in @($stageFiles.Refute,$stageFiles.Compare)) {
    $totalRow = @(Get-ReportRows $file 'Outcome table' | Where-Object { $_[0] -eq '**Total**' })
    if ($totalRow.Count -ne 1) { throw "Missing reported total in $file." }
    Confirm-Exact (Get-Money $totalRow[0][2]) 1 "$file printed weight total"
    Confirm-Exact (Get-Money $totalRow[0][3]) ([decimal]::Round($valuePrinted,2)) "$file printed value total"
}
Confirm-Exact ([decimal]::Round($valuePrinted,2)) ([decimal]::Round($phaseWeighted[-1],2)) 'Printed versus unrounded weighted result'

# Construct the exact bare array for the final answer and parse it back.
$jsonRows = foreach ($row in $compareRows) {
    $quoted = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $quoted,
        $row.Probability.ToString('0.00',$locale), $row.FairValue.ToString('0.00',$locale)
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
[object[]]$parsedJson = ConvertFrom-Json -InputObject $json
if ($parsedJson.Count -ne $compareRows.Count -or -not $json.StartsWith('[') -or -not $json.EndsWith(']')) {
    throw 'JSON output must be a bare array with one object per outcome.'
}
for ($i = 0; $i -lt $parsedJson.Count; $i++) {
    $names = @($parsedJson[$i].PSObject.Properties.Name)
    if (($names -join ',') -ne 'name,probability,fair_value' -or $parsedJson[$i].name -ne $compareRows[$i].Name) {
        throw 'JSON properties or outcome names fail the contract.'
    }
    Confirm-Exact ([decimal]$parsedJson[$i].probability) $compareRows[$i].Probability 'JSON probability'
    Confirm-Exact ([decimal]$parsedJson[$i].fair_value) $compareRows[$i].FairValue 'JSON fair_value'
}
'TTM revenue {0:F3}; EBIT {1:F3}; NI {2:F3}; D&A {3:F3}; WC investment {4:F3}; capex {5:F3}; SBC {6:F3}' -f $ttm.Revenue,
    $ttm.OperatingIncome,$ttm.NetIncome,$ttm.DepreciationAndAmortization,$workingCapitalUse,$ttm.CapitalExpenditure,$ttm.StockCompensation
'Discount rate {0:P2}; tenth year divisor {1}; opening debt share {2:P6}; excess assets {3:F6}; diluted shares {4:F3}' -f $discountRate,
    $discountDivisors[-1],$debtShare,$excessAssets,$dilutedShares
'R3 tax pool {0:F3}; estimated elapsed {1:F3}; R4 comparable November revenue {2:F3}; R5 implied December tax {3:P4}' -f $dtlPool,
    $openingTaxRunoff,$comparableYearSales,$guidedDecemberTax
'Q3 annualized revenue {0:F3}; EBIT margin {1:P4}; implied Q4 EBT {2:F3}.' -f (4 * $quarterSales),
    ($quarterOperatingIncome / $quarterSales),$guidedQuarterPretax
$runs | Where-Object Phase -eq 4 | Format-Table ID,Revenue1,Growth1,Cash1,NOPAT11,Investment11,Terminal,ExplicitPV,TerminalPV,Value -AutoSize |
    Out-String -Width 330
'Distress raw {0:F6}, floored {1:F2}. Printed weight {2} and weighted value {3:F4}; unrounded weighted value {4:F9}.' -f $rawE,
    $eValue,$weightPrinted,$valuePrinted,$phaseWeighted[-1]
'Every checked annual operating balance sheet, outcome table, finding total, change-log row and JSON field passed.'
$json

