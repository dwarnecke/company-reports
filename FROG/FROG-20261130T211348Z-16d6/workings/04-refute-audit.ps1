$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions. Source data transcribed from the issuer filings.
[decimal]$treasury10Year = '0.0493'
[decimal]$equityPremium = '0.0441'
[decimal]$riskRate = $treasury10Year + $equityPremium
$weights = [ordered]@{ A=[decimal]0.50; B=[decimal]0.25; C=[decimal]0.20; D=[decimal]0.04; E=[decimal]0.01 }
$published = @{ A=[decimal]23.7338; B=[decimal]44.3783; C=[decimal]6.5314; D=[decimal]26.1054; E=[decimal]0 }
$publishedSensitivity = @{
    A=[decimal[]]@(26.9461,21.3809,23.7338,25.2823)
    B=[decimal[]]@(52.7450,38.4536,44.3783,46.2309)
    C=[decimal[]]@(6.8165,6.3138,6.5314,6.3088)
    D=[decimal[]]@(29.9248,23.3184,26.1054,27.5603)
    E=[decimal[]]@(0,0,0,0)
}
[decimal]$basic = '124.622515'
[decimal]$options = '0.761775'
[decimal]$strike = '12.07'
[decimal]$shares = $basic + $options + [decimal]'8.050150' + [decimal]'0.251452'
[decimal]$latestCash = [decimal]'75.187' + [decimal]'805.701'

# Data are FY2025, 9M2026, 9M2025, respectively.
$statement = [ordered]@{
    Revenue = [decimal[]]@(531.840,496.919,386.534)
    Gross = [decimal[]]@(408.387,390.649,295.251)
    EBIT = [decimal[]]@(-91.853,-28.029,-70.531)
    NetIncome = [decimal[]]@(-71.819,-5.879,-56.609)
    DepAm = [decimal[]]@(24.503,15.142,18.931)
    AcquiredAmort = [decimal[]]@(20.918,12.367,16.245)
    Capex = [decimal[]]@(3.460,7.200,2.620)
    SBC = [decimal[]]@(156.657,120.997,115.714)
    CFO = [decimal[]]@(145.729,164.726,95.034)
    AcquisitionCash = [decimal[]]@(0,0,0)
    RD = [decimal[]]@(195.089,162.193,141.926)
    Sales = [decimal[]]@(223.932,181.526,164.212)
    GNA = [decimal[]]@(81.219,74.959,59.644)
    AcquisitionExpense = [decimal[]]@(6.338,4.530,4.887)
    IncomeTax = [decimal[]]@(5.782,0.762,5.025)
}
# Cash-flow signs: AR, prepaids, deferred commissions, AP, accruals, deferred revenue.
$annualBalances = [decimal[]]@(-29.328,-5.491,-15.069,3.618,20.775,67.757)
$newBalances = [decimal[]]@(-16.994,-14.317,-24.260,1.315,9.934,80.622)
$oldBalances = [decimal[]]@(-13.922,-2.973,-6.661,6.712,4.301,34.533)
$ttm = [ordered]@{}
foreach ($line in $statement.Keys) {
    $entry = $statement[$line]
    $ttm[$line] = ($entry[0] - $entry[2]) + $entry[1]
}

# Reviewed forecast inputs from stage 03. These are drivers, with no forecast
# rows or valuation code used from the prior stage.
$outcomes = [ordered]@{
    A = @{
        Name = 'Repository Anchor'; P = [decimal]'0.50'; G = [decimal]'0.03'; MoatReturn = [decimal]'0.125'; ForeignFloor = [decimal]'0.06'
        CloudExisting = [decimal[]]@(0.260,0.200,0.155,0.120,0.095,0.080,0.063,0.050,0.037,0.030)
        CloudNew = [decimal[]]@(0.04,0.04,0.035,0.03,0.025,0.02,0.017,0.015,0.013,0.012)
        SelfExisting = [decimal[]]@(0.040,0.025,0.020,0.017,0.017,0.016,0.013,0.014,0.013,0.012)
        SelfNew = [decimal[]]@(0.02,0.015,0.015,0.013,0.013,0.012,0.012,0.011,0.01,0.01)
        Gross = [decimal[]]@(0.805,0.801,0.798,0.796,0.795,0.795,0.794,0.789,0.785,0.782)
        RD = [decimal[]]@(0.313,0.297,0.277,0.260,0.248,0.239,0.231,0.230,0.231,0.231)
        SM = [decimal[]]@(0.323,0.305,0.293,0.281,0.270,0.262,0.254,0.258,0.261,0.263)
        GA = [decimal[]]@(0.123,0.116,0.109,0.103,0.098,0.094,0.092,0.096,0.097,0.098)
        SBC = [decimal[]]@(0.197,0.175,0.155,0.135,0.120,0.105,0.095,0.090,0.085,0.080)
        Capex = [decimal[]]@(0.014,0.015,0.016,0.017,0.018,0.018,0.018,0.0175,0.017,0.017)
        Dep = [decimal[]]@(0.0075,0.009,0.010,0.011,0.012,0.013,0.014,0.0145,0.015,0.015)
        Acq = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        AR = [decimal[]]@(0.218,0.215,0.213,0.211,0.21,0.208,0.206,0.204,0.202,0.20)
        OtherA = [decimal]0.060; Contract = [decimal]0.125; AP = [decimal]0.025; OtherL = [decimal]0.145
        Deferred = [decimal[]]@(0.650,0.645,0.640,0.635,0.630,0.628,0.625,0.620,0.615,0.610)
    }
    B = @{
        Name = 'Policy Standard'; P = [decimal]'0.25'; G = [decimal]'0.035'; MoatReturn = [decimal]'0.16'; ForeignFloor = [decimal]'0.06'
        CloudExisting = [decimal[]]@(0.335,0.305,0.255,0.210,0.165,0.130,0.095,0.068,0.047,0.035)
        CloudNew = [decimal[]]@(0.045,0.045,0.045,0.04,0.035,0.03,0.025,0.022,0.018,0.015)
        SelfExisting = [decimal[]]@(0.055,0.068,0.067,0.063,0.055,0.048,0.040,0.032,0.029,0.025)
        SelfNew = [decimal[]]@(0.025,0.027,0.028,0.027,0.025,0.022,0.02,0.018,0.016,0.015)
        Gross = [decimal[]]@(0.810,0.813,0.818,0.823,0.828,0.832,0.835,0.833,0.829,0.826)
        RD = [decimal[]]@(0.323,0.304,0.283,0.267,0.250,0.233,0.222,0.223,0.223,0.223)
        SM = [decimal[]]@(0.323,0.309,0.293,0.281,0.263,0.250,0.242,0.242,0.244,0.246)
        GA = [decimal[]]@(0.122,0.111,0.105,0.099,0.094,0.088,0.084,0.085,0.085,0.087)
        SBC = [decimal[]]@(0.200,0.180,0.160,0.140,0.125,0.110,0.100,0.095,0.090,0.085)
        Capex = [decimal[]]@(0.017,0.019,0.021,0.022,0.023,0.023,0.023,0.0225,0.022,0.021)
        Dep = [decimal[]]@(0.008,0.010,0.012,0.014,0.015,0.016,0.017,0.0175,0.018,0.018)
        Acq = [decimal[]]@(0.010,0.0125,0.015,0.0175,0.020,0.020,0.020,0.020,0.020,0.020)
        AR = [decimal[]]@(0.219,0.219,0.218,0.218,0.217,0.216,0.216,0.214,0.212,0.21)
        OtherA = [decimal]0.063; Contract = [decimal]0.130; AP = [decimal]0.025; OtherL = [decimal]0.150
        Deferred = [decimal[]]@(0.662,0.670,0.677,0.683,0.687,0.690,0.690,0.685,0.680,0.675)
    }
    C = @{
        Name = 'Repository Displacement'; P = [decimal]'0.20'; G = [decimal]'0.02'; MoatReturn = [decimal]0; ForeignFloor = [decimal]'0.05'
        CloudExisting = [decimal[]]@(0.140,0.075,0.023,-0.020,-0.046,-0.044,-0.032,-0.012,-0.002,0.008)
        CloudNew = [decimal[]]@(0.03,0.025,0.022,0.02,0.016,0.014,0.012,0.012,0.012,0.012)
        SelfExisting = [decimal[]]@(-0.040,-0.058,-0.076,-0.070,-0.054,-0.044,-0.034,-0.024,-0.005,0.004)
        SelfNew = [decimal[]]@(0.01,0.008,0.006,0.005,0.004,0.004,0.004,0.004,0.005,0.006)
        Gross = [decimal[]]@(0.788,0.769,0.745,0.725,0.715,0.718,0.722,0.724,0.725,0.725)
        RD = [decimal[]]@(0.340,0.342,0.326,0.300,0.285,0.273,0.266,0.266,0.264,0.263)
        SM = [decimal[]]@(0.350,0.350,0.338,0.317,0.303,0.294,0.287,0.285,0.285,0.283)
        GA = [decimal[]]@(0.130,0.139,0.137,0.129,0.122,0.115,0.109,0.109,0.108,0.109)
        SBC = [decimal[]]@(0.220,0.210,0.200,0.180,0.160,0.150,0.140,0.125,0.115,0.100)
        Capex = [decimal[]]@(0.013,0.013,0.013,0.012,0.012,0.012,0.012,0.013,0.013,0.013)
        Dep = [decimal[]]@(0.0075,0.009,0.010,0.010,0.010,0.010,0.011,0.0115,0.012,0.012)
        Acq = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        AR = [decimal[]]@(0.223,0.225,0.229,0.231,0.231,0.230,0.228,0.226,0.225,0.225)
        OtherA = [decimal]0.060; Contract = [decimal]0.100; AP = [decimal]0.025; OtherL = [decimal]0.135
        Deferred = [decimal[]]@(0.620,0.590,0.555,0.525,0.500,0.482,0.468,0.462,0.460,0.460)
    }
}

# Opening point-in-time balances and Q4 operating driver assumptions.
[decimal]$opCashShare = '0.07'
[decimal]$novCut = [decimal]2 / 3
[decimal]$q4Sales = ([decimal]183 + 185) / 2
[decimal]$q4Cloud = 109
[decimal]$q4NoSBC = ([decimal]'36.2' + [decimal]'38.2') / 2
[decimal]$q4SBC = '41.8'
[decimal[]]$initialIntAmort = @(2.607,10.117,9.733,5.084)
[decimal]$q4TangibleDep = '0.85'
[decimal]$q4PhysicalCapex = '2.6'
[decimal]$q4Interest = '8.4'
[decimal]$q4PaidTax = '1.5'
[decimal]$q4RnDGrant = '1.2'
[decimal]$q4CoreGross = '0.806'
[decimal]$q4RD = '0.343'
[decimal]$q4Selling = '0.352'
[decimal]$dec27Weight = '0.09'
[decimal]$p1LegacyPaymentExpense = [decimal]'5.654' * 7 / 12
[decimal]$fundedDebt = 0
[decimal]$foreverRentNetRatio = '-0.004'
[decimal]$forecastLeaseShare = '0.14'
[decimal]$cogsAmortShare = '0.94'
[decimal]$acquiredTechShare = '0.30'
[decimal[]]$grants = @(0.003,0.003,0.003,0.002,0.0015,0.001,0.0005,0,0,0)

[decimal]$stateNOL0 = '76.5'
[decimal]$israelNOL0 = '239.7'
[decimal]$ordinaryIsrael = '0.23'
[decimal]$preferredIsrael = '0.12'
[decimal]$topUpIsrael = '0.15'
[decimal]$grossNolDta = '32.303'
[decimal]$preferredShare = '0.87'
[decimal]$usdPerEuro = '1.0894'
[decimal]$revenueThreshold = [decimal]750 * $usdPerEuro

[decimal]$closeAt = 5
[decimal]$sellerSynergyShare = '0.50'
[decimal]$synergySellingRate = '0.15'
[decimal]$synergyGnaRate = '0.20'
[decimal]$dRecovery = 75
[decimal]$seniorClaims = [decimal]'15.478' + [decimal]'88.780' + 40
[decimal]$cashRestrictionProxy = '25.9'

function Total([decimal[]]$Amounts) {
    [decimal]$sum = 0
    foreach ($amount in $Amounts) { $sum += $amount }
    $sum
}
function DiscountFactors([decimal]$Rate, [int]$Years) {
    [decimal[]]$discounts = [decimal[]]::new($Years+1)
    $discounts[0] = 1
    for ($n=1; $n -le $Years; $n++) { $discounts[$n] = $discounts[$n-1] * (1 + $Rate) }
    ,$discounts
}
$known = DiscountFactors ([decimal]'0.10') 2
if ($known[2] -ne [decimal]'1.21' -or [decimal]121 / $known[2] -ne [decimal]100) { throw 'Discount check failed' }
if ((Total ([decimal[]]@($weights.Values))) -ne 1) { throw 'Probability check failed' }

$ttm.WcInvestment = -(Total $annualBalances) - (Total $newBalances) + (Total $oldBalances)
$ttm.OwnerCashDiagnostic = $ttm.CFO - $ttm.Capex - $ttm.SBC
$ttm.OperatingMargin = $ttm.EBIT / $ttm.Revenue
$ttm.SbcShare = $ttm.SBC / $ttm.Revenue
$ttm.ExRefundEbit = $ttm.EBIT - [decimal]'6.3'
$ttm | Format-Table -AutoSize | Out-String -Width 145

$confirmed2026Sales = $statement.Revenue[1] + $q4Sales
$confirmed2026Cloud = (Total @(78.9,87.5,101.5)) + $q4Cloud
$priorComparableRevenue = $ttm.Revenue + $novCut * ($q4Sales - [decimal]'145.306')
$septOpCash = $ttm.Revenue * $opCashShare
$decOpCash = $confirmed2026Sales * $opCashShare
$openOpCash = $septOpCash + $novCut * ($decOpCash - $septOpCash)

[decimal[]]$sepWc = @(136.951,41.803,80.823,-15.478,-98.590,-422.626)
[decimal[]]$decRates = @(0.220,0.060,0.128,-0.025,-0.150,-0.670)
$septNonCashNwc = Total $sepWc
$decNonCashNwc = (Total $decRates) * $confirmed2026Sales
$octNovNwc = $septNonCashNwc + $novCut * ($decNonCashNwc-$septNonCashNwc)
$capSept = $septNonCashNwc + $septOpCash + [decimal]'9.947' + [decimal]'27.541' + [decimal]'371.512' - [decimal]'2.723'
$leverage = $fundedDebt / $capSept
$q4Cash = $q4NoSBC - $q4PaidTax + $q4Interest + $q4TangibleDep - $q4PhysicalCapex - ($decNonCashNwc - $septNonCashNwc)
$opening = [ordered]@{
    Nwc = $octNovNwc + $openOpCash
    PPE = [decimal]'9.947' + $novCut * ($q4PhysicalCapex - $q4TangibleDep)
    Intangible = [decimal]'27.541' - $novCut * $initialIntAmort[0]
    Goodwill = [decimal]'371.512'
    Lease = [decimal]'-2.723'
    Growth = [decimal]0
}
$openingEquity = Total ([decimal[]]@($opening.Values))
$novCashChange = $q4Cash * $novCut
$excessAssets = $latestCash + $novCashChange - $openOpCash - $cashRestrictionProxy + $options*$strike
$q4Gs = $q4CoreGross*$q4Sales
$q4Research = $q4RD*$q4Sales - $q4RnDGrant
$q4Sell = $q4Selling*$q4Sales
$q4Admin = $q4Gs - $q4Research - $q4Sell - ($q4NoSBC - $q4SBC)
[decimal]$effectiveBeforeTopUp = $preferredShare*$preferredIsrael + (1-$preferredShare)*$ordinaryIsrael
[decimal]$effectiveAfterTopUp = [math]::Max($effectiveBeforeTopUp, $topUpIsrael)
[pscustomobject]@{
    Discount=$riskRate; SepCapital=$capSept; L=$leverage; Shares=$shares; Q4CashAfterCapex=$q4Cash
    CashMovement=$novCashChange; OpCash=$openOpCash; ExcessAssets=$excessAssets
    OpeningNWC=$opening.Nwc; OpeningEquity=$openingEquity; FY2026Revenue=$confirmed2026Sales
    Q4UnderlyingEBIT=($q4NoSBC-$q4SBC-$initialIntAmort[0]); NOLImpliedMaximum=($grossNolDta/$israelNOL0)
    ImpliedMinimumPteShare=(($ordinaryIsrael-$grossNolDta/$israelNOL0)/($ordinaryIsrael-$preferredIsrael))
    UsdRevenueThreshold=$revenueThreshold; EarlyIsraelRate=$effectiveBeforeTopUp; MatureIsraelRate=$effectiveAfterTopUp
} | Format-List | Out-String -Width 150

function IsraelsRate([bool]$ApplyTaxChange, $RevenueRecord) {
    if (!$ApplyTaxChange) { return $ordinaryIsrael }
    [int]$eligibleYears = 0
    $begin = [math]::Max(0, $RevenueRecord.Count-4)
    for ($i=$begin; $i -lt $RevenueRecord.Count; $i++) {
        if ($RevenueRecord[$i] -ge $revenueThreshold) { $eligibleYears++ }
    }
    if ($eligibleYears -ge 2) { return $effectiveAfterTopUp }
    $effectiveBeforeTopUp
}
function LocalTax([decimal]$Revenue, [decimal]$EBIT, [decimal]$Floor, [decimal]$IsraelTax,
                  [decimal]$StateAvailable, [decimal]$IsraelAvailable) {
    [decimal]$foreignBase = $Revenue * $Floor
    if ($EBIT*[decimal]'0.70' -gt $foreignBase) { $foreignBase = $EBIT*[decimal]'0.70' }
    $israelBase = [math]::Max($EBIT-$foreignBase, [decimal]0)
    $shieldState = [math]::Min($StateAvailable, $foreignBase / 4)
    $shieldIsrael = [math]::Min($IsraelAvailable, $israelBase)
    [pscustomobject]@{
        Tax=($foreignBase*[decimal]'0.24' - $shieldState*[decimal]'0.03' + ($israelBase-$shieldIsrael)*$IsraelTax)
        State=$shieldState; Israel=$shieldIsrael
    }
}
function CalculatePath($Case, [decimal]$Rate, [bool]$Freeze, [bool]$NewTax, [decimal]$BorrowShare) {
    $df = DiscountFactors $Rate 60
    $prior = [pscustomobject]$opening
    $periods = [System.Collections.Generic.List[object]]::new()
    $purchased = [System.Collections.Generic.List[decimal]]::new()
    $revenueHistory = [System.Collections.Generic.List[decimal]]::new()
    foreach ($past in [decimal[]]@(349.886,428.488,531.840,$confirmed2026Sales)) { $revenueHistory.Add($past) }
    $useState = $stateNOL0
    $useIsrael = $israelNOL0
    $cloud = $confirmed2026Cloud
    $managed = $confirmed2026Sales - $cloud
    $rolledEquity = $openingEquity
    $stableTax = $ordinaryIsrael
    if ($NewTax) { $stableTax = $effectiveAfterTopUp }
    $capitalReturn = $Case.MoatReturn
    if ($capitalReturn -eq 0) { $capitalReturn = $Rate }
    $initialReturn = $Case.MoatReturn
    if ($initialReturn -eq 0) { $initialReturn = $riskRate }
    [decimal]$prevDebt = 0
    [decimal]$maxBalanceGap = 0
    [decimal]$pvYears = 0
    foreach ($yr in 1..10) {
        $j = $yr-1
        $oldRevenue = $cloud + $managed
        $cloud += $cloud*$Case.CloudExisting[$j] + $cloud*$Case.CloudNew[$j]
        $managed += $managed*$Case.SelfExisting[$j] + $managed*$Case.SelfNew[$j]
        $yrSales = $cloud + $managed
        $fiscalSales = $yrSales
        $depreciation = $yrSales*$Case.Dep[$j]
        $gross = $yrSales*$Case.Gross[$j]
        $research = $yrSales*($Case.RD[$j]-$grants[$j])
        $selling = $yrSales*$Case.SM[$j]
        $admin = $yrSales*$Case.GA[$j]
        $physical = $yrSales*$Case.Capex[$j]
        $comp = $yrSales*$Case.SBC[$j]
        if ($yr -eq 1) {
            $oldRevenue = $priorComparableRevenue
            $futureWeight = 1-$dec27Weight
            $cloud = $cloud*$futureWeight + $q4Cloud/3
            $managed = $managed*$futureWeight + ($q4Sales-$q4Cloud)/3
            $yrSales = $cloud+$managed
            $depreciation = $futureWeight*$depreciation+$q4TangibleDep/3
            $gross = $futureWeight*$gross+$q4Gs/3
            $research = $futureWeight*$research+$q4Research/3+$p1LegacyPaymentExpense
            $selling = $futureWeight*$selling+$q4Sell/3
            $admin = $futureWeight*$admin+$q4Admin/3
            $physical = $futureWeight*$physical+$q4PhysicalCapex/3
            $comp = $futureWeight*$comp+$q4SBC/3
        }
        $acquisition = $yrSales*$Case.Acq[$j]
        [decimal]$amortization = 0
        switch ($yr) {
            1 { $amortization=$initialIntAmort[0]/3+$initialIntAmort[1]*11/12 }
            2 { $amortization=$initialIntAmort[1]/12+$initialIntAmort[2]*11/12 }
            3 { $amortization=$initialIntAmort[2]/12+$initialIntAmort[3]*11/12 }
            4 { $amortization=$initialIntAmort[3]/12 }
        }
        for ($k=[math]::Max(0,$j-5); $k -lt $j; $k++) { $amortization += $purchased[$k]*$acquiredTechShare/5 }
        $amortization = [math]::Min($amortization,$prior.Intangible)
        $purchased.Add($acquisition)
        $gross -= $amortization*$cogsAmortShare
        $selling += $amortization*(1-$cogsAmortShare)
        $totalDA = $amortization+$depreciation
        $cash = $yrSales*$opCashShare
        $receivables = $yrSales*$Case.AR[$j]
        $assets = $yrSales*($Case.OtherA+$Case.Contract)
        $operatingPayables = $yrSales*($Case.AP+$Case.OtherL+$Case.Deferred[$j])
        $nwc = $cash+$receivables+$assets-$operatingPayables
        if ($Freeze -and $yr -ge 8) {
            $peak = $periods[6]
            $scale = $yrSales/$peak.Revenue
            $gross=$peak.Gross*$scale; $research=$peak.RD*$scale; $selling=$peak.SM*$scale; $admin=$peak.GA*$scale
            $totalDA=$peak.DA*$scale; $physical=$peak.Capex*$scale; $nwc=$peak.Nwc*$scale
        }
        $newLease = $yrSales*$foreverRentNetRatio
        $leaseChange = $newLease-$prior.Lease
        $ebit = $gross-$research-$selling-$admin
        $rateIsrael = IsraelsRate $NewTax $revenueHistory
        $assessed = LocalTax $yrSales $ebit $Case.ForeignFloor $rateIsrael $useState $useIsrael
        $useState -= $assessed.State; $useIsrael -= $assessed.Israel
        $profit = $ebit-$assessed.Tax
        $nwcMove = $nwc-$prior.Nwc
        $netReinvest = $physical-$totalDA+$nwcMove+$leaseChange+$acquisition
        [decimal]$development = 0
        if ($yr -ge 8) {
            $fullTax = (LocalTax $yrSales $ebit $Case.ForeignFloor $stableTax 0 0).Tax
            $investmentGoal = ($ebit-$fullTax)*$Case.G/$initialReturn
            $development = [math]::Max([decimal]0, $investmentGoal-$netReinvest)*($yr-7)/3
            $netReinvest += $development
        }
        $netBorrow = $BorrowShare*$netReinvest
        $debtEnd = $prevDebt+$netBorrow
        $owner = $profit-$netReinvest+$netBorrow
        $netPpe = $prior.PPE+$physical-$totalDA+$amortization
        $netIntang = $prior.Intangible+$acquisition*$acquiredTechShare-$amortization
        $gw = $prior.Goodwill+$acquisition*(1-$acquiredTechShare)
        $longSpend = $prior.Growth+$development
        $endingCap = Total @($nwc,$netPpe,$netIntang,$gw,$longSpend,$newLease)
        $rolledEquity += $profit-$owner
        $gap = $endingCap-$debtEnd-$rolledEquity
        $maxBalanceGap = [math]::Max($maxBalanceGap,[math]::Abs($gap))
        if ([math]::Abs($gap) -gt [decimal]'0.00000001' -or $netIntang -lt 0 -or $netPpe -lt 0) {
            throw "Balance check failed in $($Case.Name) at period $yr"
        }
        $pvYears += $owner/$df[$yr]
        $periods.Add([pscustomobject]@{
            Period=$yr; Revenue=$yrSales; Fiscal=$fiscalSales; Cloud=$cloud; Self=$managed; GrowthPct=$yrSales/$oldRevenue-1
            EBIT=$ebit; Gross=$gross; RD=$research; SM=$selling; GA=$admin; Tax=$assessed.Tax; NI=$profit; SBC=$comp;
            DA=$totalDA; Capex=$physical; Nwc=$nwc; WcChange=$nwcMove; NetInvestment=$netReinvest; Owner=$owner
            PresentValue=$owner/$df[$yr]; TaxRate=$rateIsrael; TaxIsraelLeft=$useIsrael; TaxStateLeft=$useState;
            Capital=$endingCap; Equity=$rolledEquity; Check=$gap
        })
        $prior=[pscustomobject]@{ Nwc=$nwc; PPE=$netPpe; Intangible=$netIntang; Goodwill=$gw; Growth=$longSpend; Lease=$newLease }
        $prevDebt=$debtEnd
        $revenueHistory.Add($fiscalSales)
    }
    $y10=$periods[9]
    $y11Sales=$y10.Revenue*(1+$Case.G)
    $y11Ebit=$y10.EBIT*(1+$Case.G)
    $nopat=$y11Ebit-(LocalTax $y11Sales $y11Ebit $Case.ForeignFloor $stableTax 0 0).Tax
    $terminalInvestment=$nopat*$Case.G/$capitalReturn
    $terminalOwner=$nopat-(1-$BorrowShare)*$terminalInvestment
    $perpetuity=$terminalOwner/($Rate-$Case.G)
    [decimal]$tempValue=0
    $currentRevenue=$y10.Revenue
    $currentEbit=$y10.EBIT
    foreach ($yr in 11..60) {
        $israelTax = IsraelsRate $NewTax $revenueHistory
        if ($useIsrael -eq 0 -and $useState -eq 0 -and $israelTax -eq $stableTax) { break }
        if ($yr+2026 -gt 2044) { $useState=0 }
        $currentRevenue *= (1+$Case.G)
        $currentEbit *= (1+$Case.G)
        $steady=(LocalTax $currentRevenue $currentEbit $Case.ForeignFloor $stableTax 0 0).Tax
        $temporary=LocalTax $currentRevenue $currentEbit $Case.ForeignFloor $israelTax $useState $useIsrael
        $useState -= $temporary.State; $useIsrael -= $temporary.Israel
        $tempValue += ($steady-$temporary.Tax)/$df[$yr]
        $revenueHistory.Add($currentRevenue)
        if (!$NewTax -and $temporary.State -eq 0 -and $temporary.Israel -eq 0) { break }
    }
    $raw=($pvYears+$perpetuity/$df[10]+$tempValue+$excessAssets)/$shares
    [pscustomobject]@{
        Rows=$periods; PVExplicit=$pvYears; TerminalValue=$perpetuity; PVTerminal=$perpetuity/$df[10]
        TaxBridge=$tempValue; R=$capitalReturn; NOPAT11=$nopat; Invest11=$terminalInvestment; Flow11=$terminalOwner
        BalanceGap=$maxBalanceGap; Raw=$raw; Value=[math]::Max($raw,[decimal]0)
    }
}

function PriceSale($Anchor, [decimal]$Discount, [bool]$CorrectReinvestment, [bool]$NewTax) {
    $discounts=DiscountFactors $Discount 10
    [decimal]$before=0
    [decimal]$after=($Anchor.PVTerminal+$Anchor.TaxBridge)*$discounts[$closeAt]
    [decimal]$buyerIncrement=0
    [decimal]$buyerInvestmentPV=0
    $rentalFloor = $outcomes.A.ForeignFloor
    $reinvestFraction = $outcomes.A.G/$Anchor.R
    $synergyRows = [System.Collections.Generic.List[object]]::new()
    foreach ($yr in 1..10) {
        $row=$Anchor.Rows[$yr-1]
        if ($yr -le $closeAt) { $before += $row.PresentValue; continue }
        $discountToClose = $discounts[$yr-$closeAt]
        $after += $row.Owner/$discountToClose
        $save=$row.SM*$synergySellingRate+$row.GA*$synergyGnaRate
        $marginal = $ordinaryIsrael
        if ($NewTax) { $marginal=$row.TaxRate }
        $incrementTax = (LocalTax $row.Revenue ($row.EBIT+$save) $rentalFloor $marginal 0 0).Tax -
                        (LocalTax $row.Revenue $row.EBIT $rentalFloor $marginal 0 0).Tax
        $afterTax = $save-$incrementTax
        $cashSave=$afterTax
        if ($yr -eq $closeAt+1) { $cashSave=0 }
        [decimal]$incrementalInvestment=0
        if ($CorrectReinvestment -and $yr -ge 8) { $incrementalInvestment=$afterTax*$reinvestFraction*($yr-7)/3 }
        $buyerIncrement += ($cashSave-$incrementalInvestment)/$discountToClose
        $buyerInvestmentPV += $incrementalInvestment/$discountToClose
        $synergyRows.Add([pscustomobject]@{ Period=$yr; AfterTax=$afterTax; Investment=$incrementalInvestment })
    }
    $year11Savings=$synergyRows[4].AfterTax*(1+$outcomes.A.G)
    [decimal]$year11Investment=0
    if ($CorrectReinvestment) { $year11Investment=$year11Savings*$reinvestFraction }
    $buyerIncrement += ($year11Savings-$year11Investment)/($Discount-$outcomes.A.G)/$discounts[10-$closeAt]
    $deal=$after+$sellerSynergyShare*$buyerIncrement
    $v=($before+$deal/$discounts[$closeAt]+$excessAssets)/$shares
    [pscustomobject]@{
        Raw=$v; Value=[math]::Max($v,[decimal]0); Consideration=$deal; Underlying=$after; BuyerNetSynergy=$buyerIncrement
        BuyerAfterTax11=$year11Savings; BuyerInvest11=$year11Investment; BuyerInvestmentPV=$buyerInvestmentPV; Rows=$synergyRows
    }
}
function AuditValue([decimal]$Rate, [bool]$Freeze, [bool]$R1, [bool]$R2, [decimal]$BorrowShare) {
    $recomputed=[ordered]@{}
    foreach ($id in @('A','B','C')) { $recomputed[$id]=CalculatePath $outcomes[$id] $Rate $Freeze $R2 $BorrowShare }
    $recomputed.D=PriceSale $recomputed.A $Rate $R1 $R2
    $discounts=DiscountFactors $Rate 5
    $distressRaw=($dRecovery-$seniorClaims)/$discounts[5]/$shares
    $recomputed.E=[pscustomobject]@{ Raw=$distressRaw; Value=[math]::Max($distressRaw,[decimal]0) }
    $recomputed
}

$original=AuditValue $riskRate $false $false $false $leverage
$first=AuditValue $riskRate $false $true $false $leverage
$fixed=AuditValue $riskRate $false $true $true $leverage
$low=AuditValue ($riskRate-[decimal]'0.01') $false $true $true $leverage
$high=AuditValue ($riskRate+[decimal]'0.01') $false $true $true $leverage
$noL=AuditValue $riskRate $false $true $true 0
$freeze=AuditValue $riskRate $true $true $true $leverage
$baselineFreeze=AuditValue $riskRate $true $false $false $leverage
$baselineLow=AuditValue ($riskRate-[decimal]'0.01') $false $false $false $leverage
$baselineHigh=AuditValue ($riskRate+[decimal]'0.01') $false $false $false $leverage
$baselineNoL=AuditValue $riskRate $false $false $false 0
[decimal]$initialW=0
[decimal]$r1W=0
[decimal]$finalW=0
'ID | Filed model | Independent old | R1 | Final | Raw | Low | High | No debt | Frozen | Old frozen'
foreach ($id in $weights.Keys) {
    $old=$original[$id].Value
    if ([math]::Abs($old-$published[$id]) -gt [decimal]'0.00010') { throw "Original value does not reproduce for $id" }
    $priorTests = @($baselineLow[$id].Value,$baselineHigh[$id].Value,$baselineNoL[$id].Value,$baselineFreeze[$id].Value)
    for ($check=0; $check -lt $priorTests.Length; $check++) {
        if ([math]::Abs($priorTests[$check]-$publishedSensitivity[$id][$check]) -gt [decimal]'0.00010') {
            throw "Original sensitivity does not reproduce for $id"
        }
    }
    $initialW+=$old*$weights[$id]
    $r1W+=$first[$id].Value*$weights[$id]
    $finalW+=$fixed[$id].Value*$weights[$id]
    '{0} | {1:F4} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6} | {8:F6} | {9:F6} | {10:F6}' -f
        $id,$published[$id],$old,$first[$id].Value,$fixed[$id].Value,$fixed[$id].Raw,$low[$id].Value,
        $high[$id].Value,$noL[$id].Value,$freeze[$id].Value,$baselineFreeze[$id].Value
}
'Original {0:F8}; R1 {1:F8}; final {2:F8}; R1 delta {3:F8}; R2 delta {4:F8}' -f $initialW,$r1W,$finalW,($r1W-$initialW),($finalW-$r1W)
foreach ($id in @('A','B','C')) {
    "PATH $id"
    $peak=$freeze[$id].Rows[6]
    foreach ($row in $freeze[$id].Rows | Where-Object Period -ge 8) {
        foreach ($line in @('EBIT','Gross','RD','SM','GA','DA','Capex','Nwc')) {
            if ([math]::Abs($row.$line/$row.Revenue-$peak.$line/$peak.Revenue) -gt [decimal]'0.00000001') {
                throw "Frozen rate did not hold for $id $line"
            }
        }
    }
    foreach ($x in @($original[$id],$fixed[$id])) {
        $row1=$x.Rows[0]; $row7=$x.Rows[6]; $row10=$x.Rows[9]
        'Fiscal27 {0:F3}; P1 revenue {1:F3}; P1 EBIT {2:F3}; P1 owner flow {3:F3}; P1 growth {4:P3}; incremental EBIT P1-P7 {5:P3}' -f
            $row1.Fiscal,$row1.Revenue,$row1.EBIT,$row1.Owner,$row1.GrowthPct,(($row7.EBIT-$row1.EBIT)/($row7.Revenue-$row1.Revenue))
        'P7 margin {0:P3}; capex {1:P3}; D&A {2:P3}; NWC {3:P3}; P10 growth {4:P3}; P10 capital {5:F3}; max balance gap {6:F12}' -f
            ($row7.EBIT/$row7.Revenue),($row7.Capex/$row7.Revenue),($row7.DA/$row7.Revenue),($row7.Nwc/$row7.Revenue),$row10.GrowthPct,$row10.Capital,$x.BalanceGap
        'PV Years {0:F3}; P11 NOPAT {1:F3}; Inv {2:F3}; CF {3:F3}; TV {4:F3}; PV TV {5:F3}; finite tax PV {6:F3}; R {7:P2}' -f
            $x.PVExplicit,$x.NOPAT11,$x.Invest11,$x.Flow11,$x.TerminalValue,$x.PVTerminal,$x.TaxBridge,$x.R
    }
    'Period | Revenue | EBIT | Tax | Owner cash | PV | Capital | Cash tax rate Israel'
    [decimal]$ownerContributions=0
    foreach ($row in $fixed[$id].Rows) {
        if ($row.Owner -lt 0) { $ownerContributions -= $row.Owner }
        '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:P2}' -f
            $row.Period,$row.Revenue,$row.EBIT,$row.Tax,$row.Owner,$row.PresentValue,$row.Capital,$row.TaxRate
    }
    'December stub revenue {0:F3}; Jan-Nov FY27 revenue {1:F3}; all owner contributions {2:F3}' -f
        ($q4Sales/3),($fixed[$id].Rows[0].Revenue-$q4Sales/3),$ownerContributions
}
'PATH D'
foreach ($x in @($original.D,$first.D,$fixed.D)) {
    'Consideration {0:F3}; Standalone at close {1:F3}; net synergy {2:F3}; synergy NOPAT11 {3:F3}; extra invest11 {4:F3}; explicit extra investment PV at close {5:F3}' -f
        $x.Consideration,$x.Underlying,$x.BuyerNetSynergy,$x.BuyerAfterTax11,$x.BuyerInvest11,$x.BuyerInvestmentPV
}
$lastBuyerNopat = $fixed.A.NOPAT11 + $fixed.D.BuyerAfterTax11
$lastBuyerInvest = $fixed.A.Invest11 + $fixed.D.BuyerInvest11
if ([math]::Abs($lastBuyerInvest - $lastBuyerNopat*$outcomes.A.G/$fixed.A.R) -gt [decimal]'0.00000001') {
    throw 'Buyer terminal reinvestment failed'
}
'D combined P11 NOPAT {0:F3}; combined P11 net investment {1:F3}' -f $lastBuyerNopat,$lastBuyerInvest
