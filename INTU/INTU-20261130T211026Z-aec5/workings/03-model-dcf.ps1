param([ValidateSet('All','Product','PL','Cash','Balance','Summary')][string]$Detail = 'All')
$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions. FY = July 31. Period ends are November 30.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$shares = [decimal]264.469358
$normalTax = [decimal]0.245
$federalLossTaxBenefit = [decimal]3
$minimumCash = [decimal]850
$qBalance = [ordered]@{
    Cash = 4042; CurrentInvestments = 1279; LongInvestments = 371; InterestPayable = 67
    Receivables = 612; TaxReceivables = 33; Prepaid = 714; Payables = 912; Compensation = 516
    DeferredRevenue = 1099; TaxesPayable = 103; OtherCurrentLiabilities = 870; CurrentLease = 103
    NetPPE = 1054; Goodwill = 14077; AcquiredIntangibles = 4517; LoansHeld = 1566; LoansForSale = 92
    Warehouse = 970; LeaseAsset = 652; LongLease = 686; DeferredTaxAsset = 168; OtherAssets = 772
    DeferredTaxLiability = 286; OtherLongLiab = 320; BookEquity = 18235; TotalCarryingDebt = 6922
}
# Note schedules cover senior debt only. Warehouse funding is netted against loans.
$notes = @(
    @{ Principal = 500; Coupon = [decimal]0.0135; MaturityPeriod = 1 }
    @{ Principal = 750; Coupon = [decimal]0.05125; MaturityPeriod = 2 }
    @{ Principal = 500; Coupon = [decimal]0.0165; MaturityPeriod = 4 }
    @{ Principal = 750; Coupon = [decimal]0.0495; MaturityPeriod = 5 }
    @{ Principal = 1250; Coupon = [decimal]0.052; MaturityPeriod = 7 }
    @{ Principal = 1000; Coupon = [decimal]0.055; MaturityPeriod = 10 }
    @{ Principal = 1250; Coupon = [decimal]0.055; MaturityPeriod = 27 }
)
# Product order: online accounting, online services, desktop, TurboTax, Credit Karma, ProTax, Mailchimp.
$fy27 = [decimal[]](5859,4234,3020,5415,2774,661,1261)
$q1 = [decimal[]](1434,999,650,199,708,51,313)
$q2 = [decimal[]](1485,1040,700,500,620,283,314.5)
$novFraction = [decimal[]](0.33,0.33,0.33,0.12,0.33,0.14,0.33)
$fy27Ebit = [decimal]7449
$q1Ebit = [decimal]868
$q2Ebit = [decimal]979.5
$novEbitFraction = [decimal]0.25
$remainingRestructuring = [decimal]10
$mailFullEbitMargin = [decimal]0.22
$fy27Capex = [decimal]255
$fy27CashTaxGuide = [decimal]2000
$q1Capex = [decimal]85
$novCapex = [decimal]21.25
$novDepreciation = [decimal]16
$novAcquiredAmort = [decimal]53
$novSbc = [decimal]165
$novRepurchases = [decimal]1472 / [decimal]3
$novNoncashWcChange = [decimal]0
$novAccrualCashTaxDifference = [decimal]0
$ttmRevenue = [decimal]21917

# Transaction financial claim and removed book capital are independent.
$saleCash = [decimal]3312
$saleStock = [decimal]368
$saleStockHaircut = [decimal]0.15
$saleCashTaxBasis = [decimal]2000
$saleFees = [decimal]55
$saleGoodwill = [decimal]641
$saleIntangibles = [decimal]2400

# Ratios are decimals. P1 is separately bridged. Nine-value arrays represent P2 through P10.
# QBO and tax use volume x price/mix; services use activity x yield; Karma uses actions x yield.
$paths = [ordered]@{
    A = @{
        Name = 'Embedded Workflows'; Probability = [decimal]0.50; G = [decimal]0.025; R = [decimal]0.20
        Refi = [decimal]0.055; StubEbit = [decimal]0.23; StubCapex = [decimal]105
        StubGrowth = [decimal[]](0.13,0.16,0.017,0.025,0.06,0.032)
        QboUsers = [decimal[]](0.080,0.073,0.066,0.058,0.049,0.041,0.035,0.030,0.025)
        QboMix = [decimal[]](0.045,0.043,0.040,0.036,0.032,0.027,0.022,0.018,0.015)
        OnlineActivity = [decimal[]](0.110,0.100,0.090,0.080,0.068,0.056,0.046,0.038,0.032)
        OnlineYield = [decimal[]](0.035,0.033,0.030,0.027,0.024,0.021,0.018,0.015,0.012)
        Desktop = [decimal[]](0.015,0.010,0.005,0,-0.005,-0.010,-0.010,-0.010,-0.010)
        TaxUnits = [decimal[]](0.010,0.012,0.012,0.013,0.013,0.012,0.011,0.010,0.009)
        TaxMix = [decimal[]](0.040,0.038,0.035,0.032,0.028,0.025,0.022,0.020,0.018)
        KarmaActions = [decimal[]](0.054,0.056,0.055,0.052,0.048,0.042,0.036,0.030,0.025)
        KarmaYield = [decimal[]](0.017,0.018,0.017,0.016,0.014,0.012,0.010,0.009,0.008)
        ProTax = [decimal[]](0.035,0.035,0.035,0.034,0.032,0.031,0.030,0.028,0.026)
        DirectCost = [decimal[]](0.206,0.207,0.208,0.208,0.209,0.210,0.211,0.212,0.213)
        Sales = [decimal[]](0.231,0.229,0.225,0.221,0.218,0.216,0.215,0.216,0.217)
        Development = [decimal[]](0.148,0.147,0.146,0.145,0.145,0.145,0.146,0.147,0.148)
        Admin = [decimal[]](0.080,0.079,0.078,0.077,0.076,0.076,0.076,0.077,0.078)
        Capex = [decimal[]](0.0115,0.0118,0.0122,0.0126,0.0129,0.0132,0.0135,0.0137,0.0140)
        Nwc = [decimal[]](-0.090,-0.090,-0.089,-0.088,-0.087,-0.086,-0.085,-0.084,-0.083,-0.082)
        LoanRatio = [decimal[]](0.052,0.051,0.050,0.049,0.048,0.047,0.046,0.045,0.044,0.043)
    }
    B = @{
        Name = 'Expert Conversion'; Probability = [decimal]0.20; G = [decimal]0.0275; R = [decimal]0.20
        Refi = [decimal]0.055; StubEbit = [decimal]0.225; StubCapex = [decimal]120
        StubGrowth = [decimal[]](0.14,0.17,0.018,0.08,0.075,0.037)
        QboUsers = [decimal[]](0.082,0.079,0.075,0.068,0.059,0.050,0.042,0.035,0.028)
        QboMix = [decimal[]](0.047,0.047,0.045,0.041,0.036,0.030,0.025,0.021,0.017)
        OnlineActivity = [decimal[]](0.115,0.110,0.105,0.095,0.081,0.067,0.055,0.046,0.036)
        OnlineYield = [decimal[]](0.039,0.038,0.036,0.033,0.029,0.025,0.021,0.017,0.014)
        Desktop = [decimal[]](0.016,0.013,0.008,0.004,0,-0.005,-0.008,-0.010,-0.010)
        TaxUnits = [decimal[]](0.035,0.070,0.095,0.100,0.085,0.065,0.048,0.034,0.024)
        TaxMix = [decimal[]](0.048,0.052,0.055,0.046,0.036,0.029,0.022,0.018,0.015)
        KarmaActions = [decimal[]](0.066,0.070,0.072,0.068,0.060,0.051,0.043,0.035,0.027)
        KarmaYield = [decimal[]](0.019,0.021,0.021,0.018,0.016,0.014,0.012,0.010,0.008)
        ProTax = [decimal[]](0.038,0.040,0.040,0.039,0.037,0.035,0.033,0.030,0.028)
        DirectCost = [decimal[]](0.216,0.220,0.219,0.215,0.209,0.205,0.205,0.206,0.208)
        Sales = [decimal[]](0.237,0.237,0.234,0.229,0.223,0.218,0.216,0.215,0.217)
        Development = [decimal[]](0.151,0.152,0.152,0.150,0.148,0.146,0.146,0.147,0.149)
        Admin = [decimal[]](0.080,0.079,0.077,0.075,0.073,0.072,0.072,0.073,0.075)
        Capex = [decimal[]](0.0135,0.0145,0.0155,0.0155,0.0150,0.0146,0.0144,0.0144,0.0145)
        Nwc = [decimal[]](-0.090,-0.089,-0.088,-0.087,-0.086,-0.086,-0.085,-0.085,-0.084,-0.083)
        LoanRatio = [decimal[]](0.053,0.053,0.052,0.051,0.050,0.049,0.048,0.046,0.044,0.043)
    }
    C = @{
        Name = 'Consumer Bypass'; Probability = [decimal]0.20; G = [decimal]0.0225; R = [decimal]0.20
        Refi = [decimal]0.060; StubEbit = [decimal]0.215; StubCapex = [decimal]100
        StubGrowth = [decimal[]](0.12,0.14,0.01,-0.045,-0.035,0.025)
        QboUsers = [decimal[]](0.073,0.068,0.063,0.056,0.047,0.040,0.034,0.028,0.023)
        QboMix = [decimal[]](0.044,0.042,0.038,0.034,0.030,0.026,0.022,0.017,0.014)
        OnlineActivity = [decimal[]](0.103,0.096,0.087,0.077,0.066,0.055,0.045,0.036,0.029)
        OnlineYield = [decimal[]](0.033,0.031,0.028,0.025,0.022,0.019,0.016,0.013,0.010)
        Desktop = [decimal[]](0.010,0.005,0,-0.005,-0.008,-0.010,-0.010,-0.010,-0.010)
        TaxUnits = [decimal[]](-0.045,-0.065,-0.061,-0.050,-0.032,-0.018,-0.006,0.003,0.005)
        TaxMix = [decimal[]](-0.025,-0.030,-0.028,-0.020,-0.012,-0.005,0.003,0.008,0.010)
        KarmaActions = [decimal[]](-0.030,-0.048,-0.040,-0.026,-0.013,-0.002,0.007,0.012,0.015)
        KarmaYield = [decimal[]](-0.035,-0.043,-0.032,-0.021,-0.009,-0.001,0.003,0.005,0.005)
        ProTax = [decimal[]](0.029,0.028,0.027,0.027,0.026,0.025,0.024,0.023,0.023)
        DirectCost = [decimal[]](0.216,0.225,0.231,0.234,0.236,0.237,0.237,0.236,0.235)
        Sales = [decimal[]](0.241,0.246,0.249,0.248,0.244,0.240,0.237,0.234,0.232)
        Development = [decimal[]](0.150,0.152,0.153,0.153,0.152,0.151,0.151,0.151,0.151)
        Admin = [decimal[]](0.081,0.082,0.083,0.083,0.082,0.081,0.080,0.079,0.079)
        Capex = [decimal[]](0.0118,0.0120,0.0121,0.0121,0.0121,0.0122,0.0125,0.0127,0.0130)
        Nwc = [decimal[]](-0.089,-0.086,-0.083,-0.080,-0.078,-0.077,-0.076,-0.075,-0.074,-0.073)
        LoanRatio = [decimal[]](0.050,0.047,0.044,0.042,0.040,0.038,0.037,0.036,0.036,0.036)
    }
    D = @{
        Name = 'Ledger Displacement'; Probability = [decimal]0.09; G = [decimal]0.0125; R = $null
        Refi = [decimal]0.075; StubEbit = [decimal]0.205; StubCapex = [decimal]110
        StubGrowth = [decimal[]](0.07,0.09,-0.035,0.02,0.03,0.022)
        QboUsers = [decimal[]](0.018,-0.040,-0.085,-0.080,-0.060,-0.040,-0.022,-0.008,0)
        QboMix = [decimal[]](0.019,-0.017,-0.035,-0.030,-0.020,-0.010,0,0.006,0.009)
        OnlineActivity = [decimal[]](0.040,-0.041,-0.090,-0.095,-0.067,-0.040,-0.021,-0.003,0.006)
        OnlineYield = [decimal[]](0.010,-0.025,-0.042,-0.038,-0.024,-0.013,-0.004,0.006,0.008)
        Desktop = [decimal[]](-0.050,-0.080,-0.100,-0.100,-0.080,-0.065,-0.050,-0.035,-0.025)
        TaxUnits = [decimal[]](0.002,0.003,0.004,0.005,0.005,0.006,0.006,0.006,0.006)
        TaxMix = [decimal[]](0.025,0.024,0.022,0.020,0.018,0.016,0.015,0.014,0.013)
        KarmaActions = [decimal[]](0.028,0.025,0.022,0.020,0.018,0.017,0.016,0.015,0.014)
        KarmaYield = [decimal[]](0.012,0.011,0.010,0.009,0.008,0.007,0.006,0.005,0.005)
        ProTax = [decimal[]](0.027,0.026,0.024,0.023,0.022,0.021,0.020,0.019,0.018)
        DirectCost = [decimal[]](0.225,0.241,0.256,0.269,0.276,0.279,0.276,0.273,0.270)
        Sales = [decimal[]](0.246,0.255,0.264,0.267,0.267,0.264,0.260,0.257,0.253)
        Development = [decimal[]](0.158,0.165,0.171,0.170,0.165,0.160,0.155,0.151,0.148)
        Admin = [decimal[]](0.085,0.089,0.092,0.092,0.090,0.088,0.086,0.084,0.083)
        Capex = [decimal[]](0.0130,0.0135,0.0140,0.0140,0.0135,0.0130,0.0128,0.0127,0.0125)
        Nwc = [decimal[]](-0.087,-0.080,-0.072,-0.066,-0.060,-0.056,-0.053,-0.051,-0.050,-0.050)
        LoanRatio = [decimal[]](0.047,0.043,0.039,0.034,0.030,0.027,0.024,0.021,0.020,0.020)
    }
}
$probE = [decimal]0.01
# Distressed aggregate realizations, senior workout claims and priority leakage.
$stressOperatingCashEarnings = [decimal]725
$stressSaleMultiple = [decimal]4
$stressFreeLiquidAssets = [decimal]2200
$stressPriorityClaims = [decimal]850
$stressTime = 2

$rate = $treasury + $erp
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) { throw 'Decimal check failed.' }
function Sum-Decimal($Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += [decimal]$value }
    $total
}
function Combine-Growth([decimal]$Volume,[decimal]$Price) {
    ([decimal]1 + $Volume) * ([decimal]1 + $Price)
}
function Max-Decimal([decimal]$Left,[decimal]$Right) {
    if ($Left -gt $Right) { $Left } else { $Right }
}
function Near-Equal([decimal]$Left,[decimal]$Right,[string]$What) {
    if ([math]::Abs([decimal]($Left - $Right)) -gt [decimal]0.000001) {
        throw "$What mismatch: $Left vs $Right"
    }
}
$debtPrincipal = Sum-Decimal ($notes | ForEach-Object { $_.Principal })
$openingCoupon = Sum-Decimal ($notes | ForEach-Object { $_.Principal * $_.Coupon })
$taxCatchup = $fy27CashTaxGuide - ($fy27Ebit - $openingCoupon) * $normalTax
$currentAssets = [decimal]($qBalance.Receivables + $qBalance.TaxReceivables + $qBalance.Prepaid)
$currentLiab = [decimal]($qBalance.Payables + $qBalance.Compensation + $qBalance.DeferredRevenue +
    $qBalance.TaxesPayable + $qBalance.OtherCurrentLiabilities - $qBalance.CurrentLease - $qBalance.InterestPayable)
$leaseAsset = [decimal]$qBalance.LeaseAsset
$leaseLiab = [decimal]($qBalance.CurrentLease + $qBalance.LongLease)
$otherAssets = [decimal]($qBalance.DeferredTaxAsset + $qBalance.OtherAssets)
$otherLiab = [decimal]($qBalance.DeferredTaxLiability + $qBalance.OtherLongLiab)
$otherNet = $leaseAsset + $otherAssets - $leaseLiab - $otherLiab
$startLoan = [decimal]($qBalance.LoansHeld + $qBalance.LoansForSale - $qBalance.Warehouse)
$netNwcOct = $currentAssets - $currentLiab + $minimumCash
$icOct = $netNwcOct + $qBalance.NetPPE + $qBalance.Goodwill + $qBalance.AcquiredIntangibles + $startLoan + $otherNet
$excessOct = [decimal]($qBalance.Cash + $qBalance.CurrentInvestments + $qBalance.LongInvestments - $qBalance.InterestPayable) - $minimumCash
Near-Equal $icOct ($qBalance.BookEquity + $qBalance.TotalCarryingDebt - $qBalance.Warehouse - $excessOct) 'October capital'
$leverage = $debtPrincipal / $icOct

$novEbit = $q2Ebit * $novEbitFraction
$novNet = ($novEbit - $openingCoupon / 12) * (1 - $normalTax)
$novCash = $novNet + $novDepreciation + $novAcquiredAmort + $novSbc - $novCapex - $novRepurchases -
    $novNoncashWcChange + $novAccrualCashTaxDifference
$excess = $excessOct + $novCash
$startPpe = [decimal]$qBalance.NetPPE + $novCapex - $novDepreciation
$startIntangibles = [decimal]$qBalance.AcquiredIntangibles - $novAcquiredAmort
$netNwcStart = $netNwcOct + $novNoncashWcChange
$icStart = $icOct + $novCapex - $novDepreciation - $novAcquiredAmort + $novNoncashWcChange
$saleTax = ($saleCash + $saleStock - $saleCashTaxBasis - $saleFees) * $normalTax
$saleNet = $saleCash + $saleStock * (1 - $saleStockHaircut) - $saleFees - $saleTax

# Historical ROIC uses FY-end balance sheet book capital including goodwill, and a fixed minimum cash buffer.
$histCap25 = [decimal](19710 + 5973 - 1014 - 4552 - 94 + 850)
$histCap26 = [decimal](18992 + 7669 - 970 - 7200 - 248 + 850)
$historicRoic = [decimal]5884 * (1 - [decimal]0.241) / (($histCap25 + $histCap26) / 2)
$historicNormalizedRoic = [decimal](5884 + 293) * (1 - [decimal]0.241) / (($histCap25 + $histCap26) / 2)

function Get-Stub($Path) {
    $nov = [decimal[]]::new(7)
    $decJul = [decimal[]]::new(7)
    $augNov = [decimal[]]::new(7)
    $product = [decimal[]]::new(7)
    for ($index = 0; $index -lt 7; $index++) {
        $nov[$index] = $q2[$index] * $novFraction[$index]
        if ($index -eq 6) {
            $decJul[$index] = $q2[$index] - $nov[$index]
        } else {
            $decJul[$index] = $fy27[$index] - $q1[$index] - $nov[$index]
            $augNov[$index] = ($q1[$index] + $nov[$index]) * (1 + $Path.StubGrowth[$index])
        }
        $product[$index] = $decJul[$index] + $augNov[$index]
    }
    $saleRemovedOperatingIncome = ($fy27[6] - $q1[6] - $q2[6]) * $mailFullEbitMargin
    $decJulEbit = $fy27Ebit - $q1Ebit - $novEbit - $saleRemovedOperatingIncome + $remainingRestructuring
    $augNovEbit = (Sum-Decimal $augNov) * $Path.StubEbit
    [pscustomobject]@{
        Nov = $nov; DecJul = $decJul; AugNov = $augNov; Products = $product
        DecJulEbit = $decJulEbit; AugNovEbit = $augNovEbit; Ebit = $decJulEbit + $augNovEbit
        Capex = $fy27Capex - $q1Capex - $novCapex + $Path.StubCapex
    }
}

# Fixed capex and depreciation concern property/equipment and qualifying software. Acquired
# amortization is a different line. The acquisition budget and terminal alignment are separate.
$acquiredAmort = [decimal[]](435,343,322,302,272,222,167,132,100,85)
$ppeDepRates = [decimal[]](0.0086,0.0087,0.0088,0.0089,0.0090,0.0090,0.0091,0.0092,0.0093,0.0094)
$boltOnRates = [decimal[]](0.0035,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004)
$fadeWeights = [decimal[]](0,0,0,0,0,0,0,0.3333333333,0.6666666667,1)
$finiteAcquisitionShare = [decimal]0.55
$finiteGrowthCapitalShare = [decimal]0.25
$preFade = 7

function Invoke-Forecast($Id,$Path,[decimal]$Discount,[bool]$WithoutBorrow,[bool]$FreezeRatios) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $stub = Get-Stub $Path
    $products = $stub.Products
    $priorRevenue = $ttmRevenue
    $nwcOpen = $netNwcStart
    $taxLiabOpen = $otherLiab
    $loanOpen = $startLoan
    $ppeOpen = $startPpe
    $intangibleOpen = $startIntangibles
    $goodwillOpen = [decimal]$qBalance.Goodwill
    $debtOpen = $debtPrincipal
    $bookEquity = $icStart - $debtOpen
    $refiPrincipal = [decimal]0
    $factor = [decimal]1
    $pv = [decimal]0
    $activeLeverage = $leverage
    if ($WithoutBorrow) { $activeLeverage = [decimal]0 }
    $terminalReturn = $Path.R
    if ($null -eq $terminalReturn) { $terminalReturn = $Discount }
    $stableShare = $Path.G / $terminalReturn
    for ($period = 1; $period -le 10; $period++) {
        $idx = $period - 1
        $j = $period - 2
        $disposed = [decimal]0
        if ($period -eq 1) {
            $disposed = $saleIntangibles + $saleGoodwill
            $divestedGoodwill = $saleGoodwill
            $divestedIntangibles = $saleIntangibles
        } else {
            $divestedGoodwill = [decimal]0
            $divestedIntangibles = [decimal]0
            $products = [decimal[]]@(
                ($products[0] * (Combine-Growth $Path.QboUsers[$j] $Path.QboMix[$j])),
                ($products[1] * (Combine-Growth $Path.OnlineActivity[$j] $Path.OnlineYield[$j])),
                ($products[2] * (1 + $Path.Desktop[$j])),
                ($products[3] * (Combine-Growth $Path.TaxUnits[$j] $Path.TaxMix[$j])),
                ($products[4] * (Combine-Growth $Path.KarmaActions[$j] $Path.KarmaYield[$j])),
                ($products[5] * (1 + $Path.ProTax[$j])),
                0
            )
        }
        $revenue = Sum-Decimal $products
        $propertyDep = $revenue * $ppeDepRates[$idx]
        $intangibleAmort = $acquiredAmort[$idx]
        $directRatio = [decimal]0.2075
        $salesRatio = [decimal]0.232
        $rdRatio = [decimal]0.147
        $capex = $stub.Capex
        if ($period -eq 1) {
            $adminRatio = ($revenue - $stub.Ebit - $intangibleAmort) / $revenue - $directRatio - $salesRatio - $rdRatio
        } else {
            $directRatio = $Path.DirectCost[$j]
            $salesRatio = $Path.Sales[$j]
            $rdRatio = $Path.Development[$j]
            $adminRatio = $Path.Admin[$j]
            $capex = $revenue * $Path.Capex[$j]
        }
        $nwcRatio = $Path.Nwc[$idx]
        if ($FreezeRatios -and $period -gt $preFade) {
            $anchor = $rows[$preFade - 1]
            $directRatio = $anchor.DirectRatio
            $salesRatio = $anchor.SalesRatio
            $rdRatio = $anchor.RdRatio
            $adminRatio = $anchor.AdminRatio
            $propertyDep = $anchor.Depreciation / $anchor.Revenue * $revenue
            $intangibleAmort = $anchor.Amortization / $anchor.Revenue * $revenue
            $capex = $anchor.Capex / $anchor.Revenue * $revenue
            $nwcRatio = $anchor.NwcRatio
        }
        # Split acquisition amortization between COGS and operating expenses at the FY26 mix.
        $cogs = $revenue * $directRatio + $intangibleAmort * ([decimal]174 / 659)
        $salesCost = $revenue * $salesRatio
        $rdCost = $revenue * $rdRatio
        $adminCost = $revenue * $adminRatio
        $da = $propertyDep + $intangibleAmort
        $ebit = $revenue - $cogs - $salesCost - $rdCost - $adminCost - $intangibleAmort * (1 - [decimal]174 / 659)
        if ($period -eq 1) { Near-Equal $ebit $stub.Ebit 'Period 1 stub' }
        $nopat = $ebit * (1 - $normalTax)
        $maturing = [decimal]0
        $interest = $refiPrincipal * $Path.Refi
        foreach ($note in $notes) {
            if ($note.MaturityPeriod -ge $period) { $interest += $note.Principal * $note.Coupon }
            if ($note.MaturityPeriod -eq $period) { $maturing += $note.Principal }
        }
        $pretax = $ebit - $interest
        $tax = (Max-Decimal $pretax 0) * $normalTax
        if ($period -eq 1) { $tax -= $federalLossTaxBenefit }
        $net = $pretax - $tax
        $opCash = $minimumCash * $revenue / $ttmRevenue
        $workingAsset = $currentAssets * $revenue / $ttmRevenue
        $workingLiab = $workingAsset - $revenue * $nwcRatio
        $workingClose = $opCash + $workingAsset - $workingLiab
        $taxLiabClose = $taxLiabOpen
        if ($period -eq 1) { $taxLiabClose -= $taxCatchup }
        $deltaWc = $workingClose - $nwcOpen + $taxLiabOpen - $taxLiabClose
        $loanClose = (Sum-Decimal ($products[0..2])) * $Path.LoanRatio[$idx]
        $deltaLoan = $loanClose - $loanOpen
        $boltOn = $revenue * $boltOnRates[$idx]
        $ordinaryInvestment = $capex - $da + $deltaWc + $deltaLoan + $boltOn
        $additionalCapital = $fadeWeights[$idx] * (Max-Decimal ($stableShare * $nopat - $ordinaryInvestment) 0)
        $otherInvestment = $deltaLoan + $boltOn + $additionalCapital
        $netInvestment = $capex - $da + $deltaWc + $otherInvestment
        $borrow = $activeLeverage * $netInvestment
        $refiPrincipal += $maturing + $borrow
        if ($refiPrincipal -lt 0) { throw 'Net repayment exceeds refinance pool.' }
        $debtClose = $debtOpen + $borrow
        $debtCheck = $refiPrincipal
        foreach ($note in $notes) {
            if ($note.MaturityPeriod -gt $period) { $debtCheck += $note.Principal }
        }
        Near-Equal $debtClose $debtCheck 'Debt roll'
        $owner = $net - $netInvestment + $borrow
        $ppeClose = $ppeOpen + $capex - $propertyDep
        $finiteInvestment = $finiteAcquisitionShare * $boltOn + $finiteGrowthCapitalShare * $additionalCapital
        $intangibleClose = $intangibleOpen + $finiteInvestment - $intangibleAmort - $divestedIntangibles
        $goodwillClose = $goodwillOpen + $boltOn + $additionalCapital - $finiteInvestment - $divestedGoodwill
        if ($intangibleClose -lt 0) { throw "$Id acquired intangibles exhausted in period $period (freeze=$FreezeRatios)." }
        $opAssets = $opCash + $workingAsset + $ppeClose + $intangibleClose + $goodwillClose + $loanClose + $leaseAsset + $otherAssets
        $opLiab = $workingLiab + $leaseLiab + $taxLiabClose
        $icClose = $opAssets - $opLiab
        $bookEquity += $net - $owner - $disposed
        Near-Equal $icClose ($debtClose + $bookEquity) "$Id operating balance $period"
        $otherNetOpen = $leaseAsset + $otherAssets - $leaseLiab - $taxLiabOpen
        Near-Equal ($icClose - ($nwcOpen + $loanOpen + $ppeOpen + $intangibleOpen + $goodwillOpen + $otherNetOpen)) ($netInvestment - $disposed) "$Id operating investment $period"
        $factor *= (1 + $Discount)
        $pv += $owner / $factor
        $rows.Add([pscustomobject]@{
            Period = $period; Revenue = $revenue; Growth = $revenue / $priorRevenue - 1
            QBO = $products[0]; Services = $products[1]; Desktop = $products[2]; TurboTax = $products[3]
            Karma = $products[4]; ProTax = $products[5]; Mailchimp = $products[6]
            Cogs = $cogs; Sales = $salesCost; Rnd = $rdCost; Admin = $adminCost
            DirectRatio = $directRatio; SalesRatio = $salesRatio; RdRatio = $rdRatio; AdminRatio = $adminRatio
            Margin = $ebit / $revenue; Ebit = $ebit; Nopat = $nopat; Interest = $interest; Tax = $tax; Net = $net
            Depreciation = $propertyDep; Amortization = $intangibleAmort; DA = $da; Capex = $capex; NwcRatio = $nwcRatio
            DeltaWC = $deltaWc; DeltaLoan = $deltaLoan; BoltOn = $boltOn; ExtraCapital = $additionalCapital
            OtherInvestment = $otherInvestment; NetInvestment = $netInvestment; Borrow = $borrow; Owner = $owner
            OpCash = $opCash; WcAssets = $workingAsset; WcLiabs = $workingLiab; OperatingWC = $workingClose
            PPE = $ppeClose; Intangibles = $intangibleClose; Goodwill = $goodwillClose; Loans = $loanClose
            Assets = $opAssets; Liabilities = $opLiab; IC = $icClose; Debt = $debtClose; BookEquity = $bookEquity
        })
        $priorRevenue = $revenue
        $nwcOpen = $workingClose
        $taxLiabOpen = $taxLiabClose
        $loanOpen = $loanClose
        $ppeOpen = $ppeClose
        $intangibleOpen = $intangibleClose
        $goodwillOpen = $goodwillClose
        $debtOpen = $debtClose
    }
    $last = $rows[9]
    $rev11 = $last.Revenue * (1 + $Path.G)
    $ebit11 = $rev11 * $last.Margin
    $int11 = $refiPrincipal * $Path.Refi
    foreach ($note in $notes) {
        if ($note.MaturityPeriod -gt 10) { $int11 += $note.Principal * $note.Coupon }
    }
    $nopat11 = $ebit11 * (1 - $normalTax)
    $net11 = ($ebit11 - $int11) * (1 - $normalTax)
    $investment11 = $stableShare * $nopat11
    $capex11 = $last.Capex * (1 + $Path.G)
    $da11 = $last.DA * (1 + $Path.G)
    $wc11 = $last.OperatingWC * $Path.G
    $other11 = $investment11 - ($capex11 - $da11 + $wc11)
    $borrow11 = $activeLeverage * $investment11
    $owner11 = $net11 - $investment11 + $borrow11
    $terminal = $owner11 / ($Discount - $Path.G)
    $termPv = $terminal / $factor
    $salePv = $saleNet / (1 + $Discount)
    $equity = $pv + $termPv + $salePv + $excess
    [pscustomobject]@{
        Id = $Id; Rows = $rows; Stub = $stub; R = $terminalReturn; G = $Path.G; Reinvest = $stableShare
        Nopat11 = $nopat11; Net11 = $net11; Invest11 = $investment11; Borrow11 = $borrow11; Owner11 = $owner11
        Capex11 = $capex11; Da11 = $da11; Wc11 = $wc11; Other11 = $other11
        Terminal = $terminal; pv = $pv; TerminalPv = $termPv; SalePV = $salePv
        Equity = $equity; RawPerShare = $equity / $shares; Value = (Max-Decimal $equity 0) / $shares
    }
}

function Show-Table($Rows,[string[]]$Columns) {
    '|' + ($Columns -join '|') + '|'
    '|' + (('--' * $Columns.Count) -replace '(..)(?!$)','$1|') + '|'
    foreach ($row in $Rows) {
        $cells = foreach ($column in $Columns) {
            if ($column -eq 'Period') { $row.Period }
            elseif ($column -eq 'Growth' -or $column -eq 'Margin') { '{0:P2}' -f $row.$column }
            else { '{0:F0}' -f $row.$column }
        }
        '|' + ($cells -join '|') + '|'
    }
}

'CONSTANTS'
[pscustomobject]@{
    Discount = $rate; DebtShare = $leverage; OctIC = $icOct; NovIC = $icStart; NovExcess = $excess
    OctExcess = $excessOct; NovNet = $novNet; NovCashMovt = $novCash; OpeningCoupon = $openingCoupon
    SaleTax = $saleTax; SaleNet = $saleNet; TaxCatchup = $taxCatchup; HistCap25 = $histCap25; HistCap26 = $histCap26
    FY26ROIC = $historicRoic; FY26NormalizedROIC = $historicNormalizedRoic
} | Format-List

$weighted = [decimal]0
$probSum = $probE
foreach ($id in $paths.Keys) {
    $path = $paths[$id]
    $case = Invoke-Forecast $id $path $rate $false $false
    $lower = Invoke-Forecast $id $path ($rate - [decimal]0.01) $false $false
    $upper = Invoke-Forecast $id $path ($rate + [decimal]0.01) $false $false
    $noborrow = Invoke-Forecast $id $path $rate $true $false
    $frozen = Invoke-Forecast $id $path $rate $false $true
    $weighted += $path.Probability * $case.Value
    $probSum += $path.Probability
    "OUTCOME $id $($path.Name)"
    "Nov product vector = $($case.Stub.Nov -join '/'). Dec-Jul = $($case.Stub.DecJul -join '/'). Aug-Nov = $($case.Stub.AugNov -join '/')."
    "Dec-Jul EBIT $($case.Stub.DecJulEbit), Aug-Nov EBIT $($case.Stub.AugNovEbit), stub capex $($case.Stub.Capex)."
    if ($Detail -eq 'Product' -or $Detail -eq 'All') {
        Show-Table $case.Rows @('Period','QBO','Services','Desktop','TurboTax','Karma','ProTax','Mailchimp','Revenue','Growth','Margin')
    }
    if ($Detail -eq 'PL' -or $Detail -eq 'All') {
        Show-Table $case.Rows @('Period','Revenue','Cogs','Sales','Rnd','Admin','Amortization','Ebit','Interest','Tax','Net')
    }
    if ($Detail -eq 'Cash' -or $Detail -eq 'All') {
        Show-Table $case.Rows @('Period','Ebit','Interest','Tax','Net','DA','Capex','DeltaWC','OtherInvestment','ExtraCapital','Borrow','Owner')
    }
    if ($Detail -eq 'Balance' -or $Detail -eq 'All') {
        Show-Table $case.Rows @('Period','OpCash','WcAssets','WcLiabs','PPE','Goodwill','Intangibles','Loans','Assets','Liabilities','IC','Debt','BookEquity')
    }
    'Terminal R {0:P2} g {1:P2} reinvest share {2:P3}; P11 NOPAT {3:F1}, net {4:F1}, invest {5:F1}, borrow {6:F1}, owner {7:F1}; TV {8:F1}; PV flows {9:F1}, PV term {10:F1}, PV Mailchimp {11:F1}; raw equity {12:F1}, raw/share {13:F2}, floored/share {14:F2}' -f $case.R,$case.G,$case.Reinvest,$case.Nopat11,$case.Net11,$case.Invest11,$case.Borrow11,$case.Owner11,$case.Terminal,$case.Pv,$case.TerminalPv,$case.SalePv,$case.Equity,$case.RawPerShare,$case.Value
    'P11 capex {0:F1}, D&A {1:F1}, working-capital investment {2:F1}, other reinvestment {3:F1}' -f $case.Capex11,$case.Da11,$case.Wc11,$case.Other11
    'Sensitivities/share low {0:F2}, high {1:F2}, no net borrowing {2:F2}, pre-fade ratios {3:F2}' -f $lower.Value,$upper.Value,$noborrow.Value,$frozen.Value
}
Near-Equal $probSum 1 'Probability total'
$distressGross = $stressOperatingCashEarnings * $stressSaleMultiple + $stressFreeLiquidAssets
$distressResidual = $distressGross - $stressPriorityClaims - $debtPrincipal
$distressFactor = [decimal]1
for ($period = 1; $period -le $stressTime; $period++) { $distressFactor *= (1 + $rate) }
'OUTCOME E Financial Restructuring'
'Gross recovery {0:F0}; residual {1:F0}; raw PV per share {2:F2}; common recovery {3:F2}' -f $distressGross,$distressResidual,($distressResidual / $distressFactor / $shares),((Max-Decimal $distressResidual 0) / $distressFactor / $shares)
'Probability-weighted equity value per share = {0:F2}' -f $weighted
