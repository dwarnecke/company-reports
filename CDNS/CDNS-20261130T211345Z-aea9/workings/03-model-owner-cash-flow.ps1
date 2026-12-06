$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. CSV rates are percentage points.
$treasury = [decimal]'0.0493' # Treasury nominal par yield, November 30, 2026
$erp = [decimal]'0.0441' # Damodaran adjusted-payout ERP, November 1, 2026
$rateBump = [decimal]'0.01'
$valuationDate = [datetime]::new(2026,11,30)
$shares = [decimal]'275.909'

# Cadence September 2026 10-Q, balance sheet, cash flows, Notes 3-6 and 12-15.
$latest = @{
    Revenue = [decimal]'6132.096'; Revenue9M = [decimal]'4691.982'; RevenueQ3 = [decimal]'1633.311'
    EBIT = [decimal]'1773.695'
    BookEquity = [decimal]'6875.251'; DebtBook = [decimal]'2633.242'
    Cash = [decimal]'1452.020'; Receivables = [decimal]'1110.591'; Inventory = [decimal]'448.824'
    Prepaids = [decimal]'342.452'; Payables = [decimal]'805.365'; CurrentDeferredRevenue = [decimal]'1012.305'
    PPandE = [decimal]'603.189'; Goodwill = [decimal]'4926.955'; Intangibles = [decimal]'1792.006'
    DeferredTaxAsset = [decimal]'789.077'; OtherLongAssets = [decimal]'759.660'
    OtherLongLiabilities = [decimal]'760.383'; LongDeferredRevenue = [decimal]'138.228'
    LongReceivables = [decimal]'60.900'; MarketDebt = [decimal]'80.663'
    MarketEquity = [decimal]'10.530'; PrivateEquity = [decimal]'145.037'; DeferredCompTrust = [decimal]'131.956'
    Ocf9M = [decimal]'1414.436'; Capex9M = [decimal]'163.254'
    EquityProceeds9M = [decimal]'139.073'; StockTaxWithholding9M = [decimal]'195.608'
}
# Revolver uses November 27 SOFR of 3.98%, midpoint spread 0.875%, adjustment 0.10%.
$notes = @(
    @{ Face = [decimal]500; Coupon = [decimal]'0.042'; Maturity = 1 }
    @{ Face = [decimal]1000; Coupon = [decimal]'0.043'; Maturity = 3 }
    @{ Face = [decimal]150; Coupon = [decimal]'0.04955'; Maturity = 3 }
    @{ Face = [decimal]1000; Coupon = [decimal]'0.047'; Maturity = 8 }
)
# Cadence CFO commentary, October 26, 2026.
$guide = @{
    Q4SalesLow = [decimal]1695; Q4SalesHigh = [decimal]1725
    Q4MarginLow = [decimal]'0.30'; Q4MarginHigh = [decimal]'0.31'
    Q4EpsLow = [decimal]'1.23'; Q4EpsHigh = [decimal]'1.29'
    OcfFY = [decimal]2000; CapexFY = [decimal]240; Q4Repurchases = [decimal]400
}
$minCashRatio = [decimal]'0.05'
$trappedCashReserve = [decimal]100
$privateRealization = [decimal]'0.75'
$decShareQ4 = [decimal]1 / 3
$decShareFY = [decimal]'0.09'
$coreHardwareShare = [decimal]'0.18'
$ipRoyaltyShare = [decimal]'0.125'
$categoryMix = [decimal[]]@('0.69','0.15','0.16')
$chinaWeights = [decimal[]]@('0.148','0.20','0.17','0.10','0.07')
$q4Gross = [decimal]'0.883'
$q4RD = [decimal]'0.323'
$q4Selling = [decimal]'0.147'
$q4Admin = [decimal]'0.054'
$q4SbcRatio = [decimal]'0.09'
$q4DepRatio = [decimal]'0.024'
$amortInCogs = [decimal]'0.58'
$amortizableShare = [decimal]'0.40'
$newIntangibleLife = 7
$preFade = 5
$taxAssetCashUse = [decimal[]]@(30,30,25,15,0,0,0,0,0,0)
# 10-Q Note 6 through FY2031. FY2032-36 split of $460.077m is a judgment.
$legacyAmortFY = [decimal[]]@('78.406','294.327','286.974','261.410','216.778','194.034',170,140,90,45,'15.077')

# Cadence 2025 and 2024 10-Ks, ANSYS 2024 10-K, income and balance sheets.
$cadenceHistory = @'
Year,Revenue,EBIT,Charge,Tax,Equity,Debt,Cash,ShortInvest,LongInvest
2023,4089.986,1251.225,0,25.5,3404.271,649.056,1008.152,130.359,138.321
2024,4641.264,1350.763,8.322,25.5,4673.578,2476.183,2644.030,140.625,124.086
2025,5296.759,1492.042,128.545,25.5,5474.181,2480.150,3001.317,154.213,67.517
'@ | ConvertFrom-Csv
$ansysHistory = @'
Year,Revenue,EBIT,Charge,Tax,Equity,Debt,Cash,ShortInvest,LongInvest
2023,2269.949,626.135,0,15.5,5390.364,753.891,860.201,0.189,0
2024,2544.809,717.888,0,19.8,6086.440,754.208,1446.743,50.774,0
'@ | ConvertFrom-Csv

$cases = @'
ID,Name,Weight,g,MoatReturn,Tax,Refi
A,Qualified Workflows,0.55,3.5,14.0,25.5,5.75
B,Integrated Systems,0.20,4.0,14.0,25.5,5.95
C,Workflow Displacement,0.15,2.0,0,26.0,6.75
D,China Access Loss,0.09,3.0,14.0,26.5,6.45
E,Financial Restructuring,0.01,0,0,0,0
'@ | ConvertFrom-Csv

# Linear between specified periods. Attach is additional growth on prior fiscal SD&A sales.
$driverRows = @'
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
# Gross margin before acquired amortization and operating expense ratios include SBC.
# NWC is closing noncash operating working capital divided by sales.
$costRows = @'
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
    PPandE = [decimal]'0.45'; IP = [decimal]'0.35'; PrivateInvest = [decimal]'0.35'
    EstateCosts = [decimal]150; OtherClaims = [decimal]600
}

function Get-Sum([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    $total
}

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($i = 1; $i -le $Periods; $i++) { $factor *= 1 + $Rate }
    $factor
}

if (([decimal]121 / (Get-DiscountFactor ([decimal]'0.10') 2)) -ne [decimal]100) {
    throw 'Known decimal discount calculation failed.'
}
$r = $treasury + $erp
if ((Get-Sum @($cases | ForEach-Object { [decimal]$_.Weight })) -ne 1) {
    throw 'Outcome weights do not sum to one.'
}

function Get-Knot($Rows, [string]$Field, [int]$Period) {
    $lower = $Rows[0]
    foreach ($upper in $Rows) {
        if ([int]$upper.Period -eq $Period) { return [decimal]$upper.$Field / 100 }
        if ([int]$upper.Period -gt $Period) {
            $fraction = [decimal]($Period - [int]$lower.Period) / ([int]$upper.Period - [int]$lower.Period)
            return ([decimal]$lower.$Field + $fraction * ([decimal]$upper.$Field - [decimal]$lower.$Field)) / 100
        }
        $lower = $upper
    }
    return [decimal]$lower.$Field / 100
}

function Get-BookCapital($row) {
    [decimal]$row.Equity + [decimal]$row.Debt - [decimal]$row.Cash -
        [decimal]$row.ShortInvest - [decimal]$row.LongInvest + $minCashRatio * [decimal]$row.Revenue
}

function Get-HistoricalROIC($Rows) {
    for ($i = 1; $i -lt $Rows.Count; $i++) {
        $row = $Rows[$i]
        $before = Get-BookCapital $Rows[$i - 1]
        $after = Get-BookCapital $row
        $nopat = ([decimal]$row.EBIT + [decimal]$row.Charge) * (1 - [decimal]$row.Tax / 100)
        [pscustomobject]@{
            Year = $row.Year; CapitalStart = $before; CapitalEnd = $after
            NOPAT = $nopat; ROIC = $nopat / (($before + $after) / 2)
        }
    }
}

$initialDebt = Get-Sum @($notes | ForEach-Object { $_.Face })
$liquidInvestments = $latest.MarketDebt + $latest.MarketEquity
$septMinCash = $latest.Revenue * $minCashRatio
$capital = $latest.BookEquity + $latest.DebtBook - $latest.Cash + $septMinCash - $liquidInvestments - $latest.PrivateEquity
$L = $initialDebt / $capital

$q4Sales = ($guide.Q4SalesLow + $guide.Q4SalesHigh) / 2
$q4Margin = ($guide.Q4MarginLow + $guide.Q4MarginHigh) / 2
$q4NI = ($guide.Q4EpsLow + $guide.Q4EpsHigh) / 2 * $shares
$q4OCF = $guide.OcfFY - $latest.Ocf9M
$q4Capex = $guide.CapexFY - $latest.Capex9M
$q4Dep = $q4Sales * $q4DepRatio
$q4SBC = $q4Sales * $q4SbcRatio
$q4CashTiming = $q4NI + $q4Dep + $legacyAmortFY[0] + $q4SBC - $q4OCF
$elapsedQ4 = 1 - $decShareQ4
$employeeCash = ([decimal]2 / 9) * ($latest.EquityProceeds9M - $latest.StockTaxWithholding9M)
$valuationCash = $latest.Cash + $elapsedQ4 * ($q4OCF - $q4Capex - $guide.Q4Repurchases) + $employeeCash
$fy26Sales = $latest.Revenue9M + $q4Sales
$valuationMinCash = $fy26Sales * $minCashRatio
$excess = $valuationCash - $valuationMinCash - $trappedCashReserve + $liquidInvestments + $privateRealization * $latest.PrivateEquity

$otherAssets = $latest.OtherLongAssets - $latest.PrivateEquity - $latest.DeferredCompTrust
$otherLiabilities = $latest.OtherLongLiabilities - $latest.DeferredCompTrust + $latest.LongDeferredRevenue
$septCurrentAssets = $latest.Receivables + $latest.Inventory + $latest.Prepaids - $liquidInvestments
$opCurrentLiability = $latest.Payables + $latest.CurrentDeferredRevenue
$checkCapital = $septMinCash + $septCurrentAssets + $latest.PPandE + $latest.Goodwill +
    $latest.Intangibles + $latest.DeferredTaxAsset + $otherAssets - $opCurrentLiability - $otherLiabilities
if ([Math]::Abs($checkCapital - $capital) -gt [decimal]'0.00001') {
    throw 'September operating balance sheet does not reconcile.'
}
$opening = @{
    Cash = $valuationMinCash; CurrentAssets = $septCurrentAssets + $elapsedQ4 * $q4CashTiming
    CurrentLiabilities = $opCurrentLiability
    PPandE = $latest.PPandE + $elapsedQ4 * ($q4Capex - $q4Dep)
    LegacyIP = $latest.Intangibles - $elapsedQ4 * $legacyAmortFY[0]
    Goodwill = $latest.Goodwill; DTA = $latest.DeferredTaxAsset
}
$opAssetsStart = $opening.Cash + $opening.CurrentAssets + $opening.PPandE + $opening.LegacyIP +
    $opening.Goodwill + $opening.DTA + $otherAssets
$opLiabStart = $opening.CurrentLiabilities + $otherLiabilities
$opEquityStart = $opAssetsStart - $opLiabStart - $initialDebt
$grossCurrentRatio = $opening.CurrentAssets / $fy26Sales

$streams = 'CoreSoftware','CoreHardware','IPLicense','IPRoyalty','StandaloneSDA'
$openingMix = [decimal[]]@(
    ($categoryMix[0]*(1 - $coreHardwareShare)), ($categoryMix[0]*$coreHardwareShare),
    ($categoryMix[1]*(1 - $ipRoyaltyShare)), ($categoryMix[1]*$ipRoyaltyShare), $categoryMix[2]
)
if ((Get-Sum $openingMix) -ne 1) { throw 'Opening sales mix does not sum to one.' }

function Get-RevenueSchedule($Drivers) {
    $counterfactual = [decimal[]]@($openingMix | ForEach-Object { $_ * $fy26Sales })
    $priorFiscal = [decimal[]]@($openingMix | ForEach-Object { $_ * $fy26Sales })
    for ($n = 1; $n -le 10; $n++) {
        $loss = Get-Knot $Drivers 'ChinaLoss' $n
        $fiscal = [decimal[]]::new(5)
        $period = [decimal[]]::new(5)
        for ($j = 0; $j -lt $streams.Length; $j++) {
            $growth = Get-Knot $Drivers $streams[$j] $n
            if ($j -eq 4) { $growth += Get-Knot $Drivers 'Attach' $n }
            $counterfactual[$j] *= 1 + $growth
            $fiscal[$j] = $counterfactual[$j] * (1 - $chinaWeights[$j] * $loss)
            $priorDecember = $priorFiscal[$j] * $decShareFY
            if ($n -eq 1) { $priorDecember = $openingMix[$j] * $q4Sales * $decShareQ4 }
            $period[$j] = $priorDecember + (1 - $decShareFY) * $fiscal[$j]
        }
        [pscustomobject]@{
            Core = $period[0] + $period[1]; IP = $period[2] + $period[3]; SDA = $period[4]
            Revenue = Get-Sum $period; FiscalRevenue = Get-Sum $fiscal
            CoreSoftware = $period[0]; CoreHardware = $period[1]; IPLicense = $period[2]; IPRoyalty = $period[3]
        }
        $priorFiscal = $fiscal
    }
}

function Invoke-Case($case, [decimal]$discountRate, [decimal]$debtShare, $frozen, $baseSpend) {
    $id = $case.ID
    $drivers = @($driverRows | Where-Object ID -eq $id)
    $costs = @($costRows | Where-Object ID -eq $id)
    $revenueRows = @(Get-RevenueSchedule $drivers)
    $g = [decimal]$case.g / 100
    $return = [decimal]$case.MoatReturn / 100
    if ($return -eq 0) { $return = $discountRate }
    if ($discountRate -le $g) { throw 'Terminal discount rate must exceed growth.' }
    $taxRate = [decimal]$case.Tax / 100
    $refiRate = [decimal]$case.Refi / 100
    $debt = $initialDebt
    $legacyDebt = [decimal[]]@($notes | ForEach-Object { $_.Face })
    $netWC = $opening.Cash + $opening.CurrentAssets - $opening.CurrentLiabilities
    $PPandE = $opening.PPandE
    $legacyIP = $opening.LegacyIP
    $newIP = [decimal]0
    $gw = $opening.Goodwill
    $dta = $opening.DTA
    $opEquity = $opEquityStart
    $cohorts = [decimal[]]::new(10)
    $priorRevenue = $fy26Sales
    $cashPV = [decimal]0

    $schedule = @(for ($n = 1; $n -le 10; $n++) {
        $sales = $revenueRows[$n - 1]
        $revenue = $sales.Revenue
        $regularRevenue = $revenue
        $decemberSales = [decimal]0
        if ($n -eq 1) {
            $decemberSales = $q4Sales * $decShareQ4
            $regularRevenue -= $decemberSales
        }
        $grossBeforeAmort = $regularRevenue * (Get-Knot $costs 'Gross' $n) + $decemberSales * $q4Gross
        $rd = $regularRevenue * (Get-Knot $costs 'RD' $n) + $decemberSales * $q4RD
        $selling = $regularRevenue * (Get-Knot $costs 'Selling' $n) + $decemberSales * $q4Selling
        $admin = $regularRevenue * (Get-Knot $costs 'Admin' $n) + $decemberSales * $q4Admin
        $opOther = $regularRevenue * (Get-Knot $costs 'OtherCost' $n)
        $sbc = $regularRevenue * (Get-Knot $costs 'SBC' $n) + $decemberSales * $q4SbcRatio
        $capex = $regularRevenue * (Get-Knot $costs 'Capex' $n)
        $dep = $regularRevenue * (Get-Knot $costs 'Dep' $n) + $decemberSales * $q4DepRatio
        $wcRatio = Get-Knot $costs 'NWC' $n
        $priorDecember = [decimal]1 / 12
        if ($n -eq 1) {
            $priorDecember = $decShareQ4
            $capex += $q4Capex * $decShareQ4
            $opOther += $decemberSales * ($q4Gross - $q4RD - $q4Selling - $q4Admin - $q4Margin) -
                $legacyAmortFY[0] * $decShareQ4
        }
        $legacyAmort = $legacyAmortFY[$n - 1] * $priorDecember + $legacyAmortFY[$n] * ([decimal]11 / 12)
        $newAmort = [decimal]0
        for ($j = [Math]::Max(0, $n - 1 - $newIntangibleLife); $j -lt $n - 1; $j++) {
            $newAmort += $cohorts[$j] / $newIntangibleLife
        }
        $amort = $legacyAmort + $newAmort
        $da = $dep + $amort
        $gross = $grossBeforeAmort - $amortInCogs * $amort
        $ebit = $grossBeforeAmort - $rd - $selling - $admin - $opOther - $amort
        if ($null -ne $frozen -and $n -gt $preFade) {
            $anchor = $frozen[$preFade - 1]
            $ebit = $revenue * $anchor.Margin
            $capex = $revenue * $anchor.CapexRatio
            $da = $revenue * $anchor.DARatio
            $dep = $da - $amort
            if ($dep -lt 0) { throw 'Frozen D&A is below scheduled amortization.' }
            $wcRatio = $anchor.NonCashWCRatio
        }
        $opCash = $revenue * $minCashRatio
        $wcEnd = $opCash + $revenue * $wcRatio
        $wcChange = $wcEnd - $netWC
        $nopat = $ebit * (1 - $taxRate)
        $normalOther = $regularRevenue * (Get-Knot $costs 'OtherSpend' $n)
        $otherGross = $normalOther
        if ($n -gt $preFade) {
            # Fade cash technology investment to the amount implied by the terminal capital rule.
            $steadyWC = $wcEnd * $g / (1 + $g)
            $steadyOther = $g / $return * $nopat - $capex + $da - $steadyWC
            $fraction = [decimal]($n - $preFade) / (10 - $preFade)
            $otherGross += $fraction * ($steadyOther - $normalOther)
            if ($null -ne $baseSpend) { $otherGross = $baseSpend[$n - 1].OtherGross }
        }
        if ($otherGross -lt 0) { throw "Negative cash investment in $id period $n." }
        $taxRelief = $taxAssetCashUse[$n - 1]
        $otherNet = $otherGross - $taxRelief
        $investment = $capex - $da + $wcChange + $otherNet
        $interest = ($debt - (Get-Sum $legacyDebt)) * $refiRate
        for ($j = 0; $j -lt $notes.Count; $j++) { $interest += $legacyDebt[$j] * $notes[$j].Coupon }
        $pretax = $ebit - $interest
        $taxes = $pretax * $taxRate
        $ni = $pretax - $taxes
        $borrowing = $debtShare * $investment
        $ownerCash = $ni - $investment + $borrowing
        $debt += $borrowing
        for ($j = 0; $j -lt $notes.Count; $j++) {
            if ($n -eq $notes[$j].Maturity) { $legacyDebt[$j] = 0 }
        }
        if ($debt -lt (Get-Sum $legacyDebt)) { throw 'Remaining legacy principal exceeds closing debt.' }
        $cohorts[$n - 1] = $otherGross * $amortizableShare
        $PPandE += $capex - $dep
        $legacyIP -= $legacyAmort
        $newIP += $cohorts[$n - 1] - $newAmort
        $gw += $otherGross - $cohorts[$n - 1]
        $dta -= $taxRelief
        $opCurrentAssets = $revenue * $grossCurrentRatio
        $opCurrentLiabilities = $opCurrentAssets - ($wcEnd - $opCash)
        $opAssets = $opCash + $opCurrentAssets + $PPandE + $legacyIP + $newIP + $gw + $dta + $otherAssets
        $opLiabilities = $opCurrentLiabilities + $otherLiabilities
        $opEquity += $ni - $ownerCash
        $difference = $opAssets - $opLiabilities - $debt - $opEquity
        if ([Math]::Abs($difference) -gt [decimal]'0.00001') {
            throw "Operating balance sheet failed for $id period $n."
        }
        $cashPV += $ownerCash / (Get-DiscountFactor $discountRate $n)
        [pscustomobject]@{
            Period = $n; End = $valuationDate.AddYears($n).ToString('yyyy-MM-dd')
            Core = $sales.Core; IP = $sales.IP; SDA = $sales.SDA; Revenue = $revenue; FiscalRevenue = $sales.FiscalRevenue
            CoreSoftware = $sales.CoreSoftware; CoreHardware = $sales.CoreHardware
            IPLicense = $sales.IPLicense; IPRoyalty = $sales.IPRoyalty
            Growth = $revenue / $priorRevenue - 1; GrossMargin = $gross / $revenue
            RD = $rd; Selling = $selling; Admin = $admin; OtherOpCost = $opOther; SBC = $sbc
            EBIT = $ebit; Margin = $ebit / $revenue; Interest = $interest; Tax = $taxes
            CashTax = $taxes - $taxRelief; NI = $ni; DA = $da; AcquiredAmort = $amort
            Capex = $capex; WCInvestment = $wcChange; OtherGross = $otherGross; OtherNet = $otherNet
            NetInvestment = $investment; Borrowing = $borrowing; OwnerCash = $ownerCash
            Cash = $opCash; CurrentAssets = $opCurrentAssets; CurrentLiabilities = $opCurrentLiabilities
            OpCapital = $opAssets - $opLiabilities; PPandE = $PPandE; LegacyIP = $legacyIP; NewIP = $newIP
            Goodwill = $gw; DTA = $dta; Assets = $opAssets; Liabilities = $opLiabilities
            Debt = $debt; Equity = $opEquity; BalanceDifference = $difference
            DebtOverEBITDA = $debt / ($ebit + $da); InterestCover = $ebit / $interest
            CapexRatio = $capex / $revenue; DARatio = $da / $revenue; NonCashWCRatio = $wcRatio
        }
        $netWC = $wcEnd
        $priorRevenue = $revenue
    })

    $last = $schedule[-1]
    $revenue11 = $last.Revenue * (1 + $g)
    $ebit11 = $revenue11 * $last.Margin
    $interest11 = $last.Debt * $refiRate
    $ni11 = ($ebit11 - $interest11) * (1 - $taxRate)
    $nopat11 = $ebit11 * (1 - $taxRate)
    $investment11 = $g / $return * $nopat11
    $borrowing11 = $debtShare * $investment11
    $ownerCash11 = $ni11 - $investment11 + $borrowing11
    $terminalValue = $ownerCash11 / ($discountRate - $g)
    $terminalPV = $terminalValue / (Get-DiscountFactor $discountRate 10)
    $capex11 = $revenue11 * $last.CapexRatio
    $da11 = $revenue11 * $last.DARatio
    $wc11 = $last.Revenue * ($minCashRatio + $last.NonCashWCRatio) * $g
    $other11 = $investment11 - $capex11 + $da11 - $wc11
    if ($null -eq $baseSpend -and
        [Math]::Abs($last.OtherGross * (1 + $g) - $other11) -gt [decimal]'0.00001') {
        throw 'Terminal reinvestment does not reconcile to the final forecast ratios.'
    }
    $equityPV = $cashPV + $terminalPV + $excess
    [pscustomobject]@{
        ID = $id; Name = $case.Name; Weight = [decimal]$case.Weight; Schedule = $schedule
        Growth = $g; Return = $return; ReinvestmentShare = $g / $return
        Revenue11 = $revenue11; EBIT11 = $ebit11; Interest11 = $interest11; NI11 = $ni11; NOPAT11 = $nopat11
        Capex11 = $capex11; DA11 = $da11; WC11 = $wc11; Other11 = $other11
        Investment11 = $investment11; Borrowing11 = $borrowing11; OwnerCash11 = $ownerCash11
        TerminalValue = $terminalValue; ExplicitPV = $cashPV; TerminalPV = $terminalPV; EquityPV = $equityPV
        RawPerShare = $equityPV / $shares; PerShare = [Math]::Max([decimal]0, $equityPV / $shares)
    }
}

$results = @(foreach ($case in $cases | Where-Object ID -ne 'E') {
    Invoke-Case $case $r $L $null $null
})
$recoveries = [ordered]@{
    Cash = $distress.Cash
    Receivables = ($latest.Receivables + $latest.LongReceivables) * $distress.Receivables
    Inventory = $latest.Inventory * $distress.Inventory
    PPandE = $latest.PPandE * $distress.PPandE
    IP = $latest.Intangibles * $distress.IP
    Investments = $liquidInvestments + $latest.PrivateEquity * $distress.PrivateInvest
}
$estate = Get-Sum @($recoveries.Values)
$commonResidual = $estate - $distress.EstateCosts - $distress.OtherClaims - $initialDebt
$rawDistress = $commonResidual / (Get-DiscountFactor $r 1) / $shares
$distressValue = [Math]::Max([decimal]0, $rawDistress)
$defaultRow = $cases | Where-Object ID -eq 'E'
$weighted = $distressValue * [decimal]$defaultRow.Weight
$sensitivity = @(foreach ($case in $cases | Where-Object ID -ne 'E') {
    $base = $results | Where-Object ID -eq $case.ID
    $weighted += $base.PerShare * $base.Weight
    [pscustomobject]@{
        ID = $case.ID
        Minus100 = (Invoke-Case $case ($r - $rateBump) $L $null $base.Schedule).PerShare
        Plus100 = (Invoke-Case $case ($r + $rateBump) $L $null $base.Schedule).PerShare
        NoBorrowing = (Invoke-Case $case $r 0 $null $null).PerShare
        FrozenRatios = (Invoke-Case $case $r $L $base.Schedule $base.Schedule).PerShare
    }
})

# Round only the displayed results.
function Write-Schedule([object[]]$Rows, [string[]]$Fields) {
    '| ' + ($Fields -join ' | ') + ' |'
    '| ' + (($Fields | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $cells = foreach ($field in $Fields) {
            $value = $row.$field
            if ($value -is [decimal]) {
                if ($field -in @('Margin','GrossMargin','Growth','ReinvestmentShare','Return','ROIC',
                    'CapexRatio','DARatio','NonCashWCRatio')) { '{0:P2}' -f $value }
                else { '{0:F2}' -f $value }
            } else { $value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

'Discount {0:P2} | Shares {1:F3} | Excess {2:F3} | Invested capital {3:F3} | L {4:P6}' -f $r,$shares,$excess,$capital,$L
'Bridge: Q4 sales {0:F3}, operating cash flow {1:F3}, capex {2:F3}, estimated NI {3:F3}, timing use {4:F3}, employee cash {5:F3}, valuation cash {6:F3}, cash reserve {7:F3}' -f $q4Sales,$q4OCF,$q4Capex,$q4NI,$q4CashTiming,$employeeCash,$valuationCash,$valuationMinCash
'Opening: cash {0:F3}, current assets {1:F3}, current liabilities {2:F3}, PP&E {3:F3}, legacy IP {4:F3}, goodwill {5:F3}, DTA {6:F3}, other assets {7:F3}, other liabilities {8:F3}, equity {9:F3}' -f $opening.Cash,$opening.CurrentAssets,$opening.CurrentLiabilities,$opening.PPandE,$opening.LegacyIP,$opening.Goodwill,$opening.DTA,$otherAssets,$otherLiabilities,$opEquityStart
'Opening operating assets {0:F3}, op liabilities {1:F3}, debt {2:F3}, invested capital {3:F3}' -f $opAssetsStart,$opLiabStart,$initialDebt,($opAssetsStart - $opLiabStart)
'Historical Cadence'
Write-Schedule @(Get-HistoricalROIC $cadenceHistory) @('Year','CapitalStart','CapitalEnd','NOPAT','ROIC')
'Recent ROIC on ending capital {0:P2}, annualized Q3 sales {1:F3}, guided FY26 sales {2:F3}' -f
    ($latest.EBIT * (1 - [decimal]$cases[0].Tax / 100) / $capital), ($latest.RevenueQ3 * 4), $fy26Sales
'Historical ANSYS'
Write-Schedule @(Get-HistoricalROIC $ansysHistory) @('Year','CapitalStart','CapitalEnd','NOPAT','ROIC')
foreach ($result in $results) {
    ''
    "$($result.ID) $($result.Name)"
    Write-Schedule $result.Schedule @('End','Core','IP','SDA','Revenue','Growth','GrossMargin','Margin','EBIT','Interest','Tax','NI')
    Write-Schedule $result.Schedule @('Period','DA','Capex','WCInvestment','OtherNet','Borrowing','OwnerCash','Assets','Liabilities','Debt','Equity')
    Write-Schedule @($result) @('ID','Growth','Return','ReinvestmentShare','Revenue11','EBIT11','Interest11','NI11','NOPAT11','Investment11','Borrowing11','OwnerCash11','TerminalValue','ExplicitPV','TerminalPV','EquityPV','RawPerShare','PerShare')
    Write-Schedule @($result) @('ID','Capex11','DA11','WC11','Other11')
    Write-Schedule @($result.Schedule[0],$result.Schedule[$preFade - 1],$result.Schedule[-1]) @('Period','FiscalRevenue','SBC','RD','Selling','Admin','OtherOpCost','AcquiredAmort','CashTax','OtherGross','OpCapital','DebtOverEBITDA','InterestCover','CapexRatio','DARatio','NonCashWCRatio')
    $maxLeverage = ($result.Schedule.DebtOverEBITDA | Measure-Object -Maximum).Maximum
    $minCover = ($result.Schedule.InterestCover | Measure-Object -Minimum).Minimum
    'Max debt/EBITDA proxy {0:F2}x, min EBIT/interest {1:F2}x' -f $maxLeverage,$minCover
}
'Distress assets'
foreach ($key in $recoveries.Keys) { '{0}: {1:F3}' -f $key,$recoveries[$key] }
'E estate {0:F3} common residual {1:F3} raw per share {2:F2} floored {3:F2}' -f $estate,$commonResidual,$rawDistress,$distressValue
'Sensitivities'
Write-Schedule $sensitivity @('ID','Minus100','Plus100','NoBorrowing','FrozenRatios')
'Probability-weighted per share {0:F6}' -f $weighted
