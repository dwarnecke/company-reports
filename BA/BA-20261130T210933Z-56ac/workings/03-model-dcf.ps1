$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# All financial amounts are USD billions. Share count is in billions.
# Treasury daily par curve, 2026-11-30, and Damodaran adjusted-payout ERP, 2026-11-01.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$r = $treasury + $erp
$shares = [decimal]0.829349940
$operatingCash = [decimal]8.0
$stubShare = [decimal]0.60
$stubWCShare = [decimal]0.50
$taxRate = [decimal]0.235
$taxFloor = [decimal]0.24
$creditOpening = [decimal]3.0
$creditAnnualLimit = [decimal[]](0.50, 0.65, 0.70, 0.55, 0.45, 0.35, 0.25, 0.15, 0.10, 0.05)
$preferredAnnual = [decimal]0.345
$nciAnnual = [decimal]0.015
$sbcRate = [decimal]0.0047
$stockMatchRate = [decimal]0.017
$preFade = 6
$distressProbability = [decimal]0.05
$maxProjectedIncrement = [decimal]10
$minEbitdaCoverage = [decimal]2

# September 2026 10-Q balance sheet; totals include noncontrolling interests.
$sept = @{
    Cash = [decimal]9.498; ShortInvest = [decimal]11.216
    Receivables = [decimal]4.069; Unbilled = [decimal]10.179; Inventory = [decimal]90.948
    OtherCurrent = [decimal]2.674; HeldAssets = [decimal]0.688
    PPandE = [decimal]16.685; AcquiredIntangibles = [decimal]1.279
    OtherAssets = [decimal]23.503
    AP = [decimal]15.288; Accrued = [decimal]26.441; Advances = [decimal]67.502
    HeldLiabilities = [decimal]0.161; OtherLiabilities = [decimal]8.865
    Debt = [decimal]45.920; Equity = [decimal]6.562
}
# Filed first nine months and FY2025 comparator, 10-Q and 10-K.
$nine26 = @{
    Total = [decimal]70.965; Bca = [decimal]31.674; Bds = [decimal]23.017
    BgsCommercial = [decimal]9.133; BgsGovernment = [decimal]6.850
    BgsIntersegment = [decimal]0.305; Elimination = [decimal]-0.014
    CashFromOperations = [decimal]2.681; Capex = [decimal]3.040
}
$priorDecemberRevenue = ([decimal]89.463 - [decimal]65.515) / [decimal]3

# Calendar Q4 estimate. Aircraft count includes intercompany units. Price coefficients
# are effective segment revenue per delivered unit, after allowing for internal sales.
$q4 = @{
    Units = [int[]](119, 25, 9, 9); UnitRevenue = [decimal[]](0.048, 0.132, 0.160, 0.065)
    BcaOther = [decimal]0.450; Bds = [decimal]8.650
    BgsCommercial = [decimal]3.260; BgsGovernment = [decimal]2.540
    BgsIntersegment = [decimal]0.100; Elimination = [decimal]-0.030
    Gross = [decimal[]](0.051, 0.105, 0.245)
    GA = [decimal[]](0.035, 0.050, 0.053)
    RD = [decimal[]](0.049, 0.033, 0.008)
    Corporate = [decimal]0.46; Capex = [decimal]1.42; DA = [decimal]0.62
    WCInvestment = [decimal]-2.70; OtherInvestment = [decimal]0.08
    DebtRate = [decimal]0.050; Tax = [decimal]0.06
    CashInterestApprox = [decimal]0.11
}

# FY2027-FY2036 inputs in ascending chronological order.
# df=BDS funded work growth; cg/gg=BGS commercial/government growth;
# b/d/s prefixes denote segment ratios, G=gross, A=G&A, R=R&D.
# wc=net operating working capital / sales; inv=inventory / sales;
# ad=advance share of operating current liabilities; oth=other net reinvestment.

$scenarios = [ordered]@{
    A = @{
        label = 'Commercial Recovery'
        p = [decimal]0.55
        g = [decimal]0.025
        R = [decimal]0.12
        df = [decimal[]](0.075, 0.078, 0.069, 0.056, 0.047, 0.041, 0.036, 0.033, 0.031, 0.03)
        cg = [decimal[]](0.075, 0.075, 0.067, 0.054, 0.048, 0.043, 0.039, 0.035, 0.032, 0.03)
        gg = [decimal[]](0.066, 0.065, 0.061, 0.056, 0.051, 0.046, 0.042, 0.038, 0.035, 0.033)
        u737 = [int[]](530, 595, 640, 680, 690, 695, 700, 705, 708, 710)
        u787 = [int[]](105, 118, 128, 138, 143, 145, 147, 148, 149, 150)
        u777 = [int[]](25, 42, 55, 61, 65, 67, 69, 71, 72, 73)
        u767 = [decimal]15
        prices = [decimal[]](0.05, 0.137, 0.166, 0.068)
        priceGrowth = [decimal]0.024
        mix = [decimal[]](1, 1.03, 1.07, 1.1, 1.11, 1.12, 1.12, 1.12, 1.12, 1.12)
        bG = [decimal[]](0.1, 0.135, 0.164, 0.185, 0.196, 0.201, 0.198, 0.194, 0.191, 0.189)
        bA = [decimal[]](0.035, 0.033, 0.032, 0.031, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03)
        bR = [decimal[]](0.049, 0.046, 0.044, 0.043, 0.044, 0.045, 0.046, 0.047, 0.047, 0.047)
        dG = [decimal[]](0.111, 0.128, 0.14, 0.149, 0.156, 0.158, 0.157, 0.156, 0.154, 0.153)
        dGA = [decimal[]](0.052, 0.051, 0.05, 0.049, 0.048, 0.048, 0.048, 0.048, 0.048, 0.048)
        dRD = [decimal[]](0.033, 0.033, 0.034, 0.034, 0.033, 0.032, 0.032, 0.032, 0.032, 0.032)
        sG = [decimal[]](0.246, 0.249, 0.251, 0.253, 0.255, 0.255, 0.253, 0.251, 0.25, 0.249)
        sA = [decimal[]](0.054, 0.053, 0.052, 0.052, 0.052, 0.052, 0.052, 0.052, 0.052, 0.052)
        sR = [decimal]0.01
        corp = [decimal[]](1.95, 2, 2.05, 2.1, 2.15, 2.2, 2.24, 2.28, 2.32, 2.36)
        cap = [decimal[]](5.4, 5.5, 5.45, 5.35, 5.25, 5.2, 5.2, 5.25, 5.3, 5.36)
        da = [decimal[]](2.55, 2.82, 3.17, 3.5, 3.78, 4.03, 4.2, 4.34, 4.46, 4.57)
        wc = [decimal[]](-0.013, -0.011, -0.016, -0.015, -0.017, -0.019, -0.02, -0.02, -0.02, -0.02)
        inv = [decimal[]](0.88, 0.82, 0.8, 0.77, 0.745, 0.73, 0.72, 0.71, 0.7, 0.7)
        oth = [decimal[]](0.19, 0.18, 0.17, 0.16, 0.15, 0.15, 0.15, 0.15, 0.15, 0.15)
        dr = [decimal[]](0.051, 0.052, 0.053, 0.054, 0.055, 0.056, 0.056, 0.056, 0.056, 0.056)
        ad = [decimal[]](0.61, 0.61, 0.61, 0.61, 0.61, 0.61, 0.61, 0.61, 0.61, 0.61)
    }
    B = @{
        label = 'Defense Reorientation'
        p = [decimal]0.2
        g = [decimal]0.027
        R = [decimal]0.125
        df = [decimal[]](0.095, 0.115, 0.12, 0.1, 0.087, 0.074, 0.06, 0.05, 0.043, 0.037)
        cg = [decimal[]](0.064, 0.06, 0.054, 0.049, 0.044, 0.041, 0.037, 0.034, 0.032, 0.031)
        gg = [decimal[]](0.09, 0.09, 0.085, 0.078, 0.068, 0.058, 0.05, 0.046, 0.041, 0.037)
        u737 = [int[]](510, 554, 585, 606, 620, 628, 632, 636, 640, 645)
        u787 = [int[]](98, 110, 118, 125, 128, 131, 134, 135, 136, 138)
        u777 = [int[]](20, 36, 47, 55, 59, 62, 64, 66, 67, 68)
        u767 = [decimal]15
        prices = [decimal[]](0.0495, 0.136, 0.164, 0.068)
        priceGrowth = [decimal]0.022
        mix = [decimal[]](1, 1.03, 1.06, 1.08, 1.1, 1.11, 1.11, 1.11, 1.11, 1.11)
        bG = [decimal[]](0.09, 0.118, 0.145, 0.165, 0.177, 0.184, 0.186, 0.184, 0.181, 0.178)
        bA = [decimal[]](0.035, 0.034, 0.033, 0.033, 0.032, 0.032, 0.032, 0.032, 0.032, 0.032)
        bR = [decimal[]](0.048, 0.046, 0.043, 0.042, 0.043, 0.044, 0.045, 0.046, 0.047, 0.047)
        dG = [decimal[]](0.115, 0.13, 0.15, 0.168, 0.181, 0.188, 0.19, 0.188, 0.187, 0.186)
        dGA = [decimal[]](0.052, 0.052, 0.051, 0.05, 0.049, 0.048, 0.047, 0.046, 0.046, 0.046)
        dRD = [decimal[]](0.037, 0.039, 0.041, 0.041, 0.04, 0.037, 0.035, 0.034, 0.034, 0.034)
        sG = [decimal[]](0.245, 0.247, 0.25, 0.255, 0.258, 0.26, 0.26, 0.259, 0.258, 0.257)
        sA = [decimal[]](0.054, 0.054, 0.054, 0.054, 0.054, 0.054, 0.054, 0.054, 0.054, 0.054)
        sR = [decimal]0.012
        corp = [decimal[]](2.02, 2.12, 2.22, 2.31, 2.4, 2.48, 2.53, 2.58, 2.63, 2.68)
        cap = [decimal[]](5.8, 6.35, 6.6, 6.55, 6.45, 6.3, 6.18, 6.12, 6.1, 6.12)
        da = [decimal[]](2.6, 2.95, 3.4, 3.9, 4.35, 4.68, 4.95, 5.13, 5.32, 5.48)
        wc = [decimal[]](-0.008, 0, 0.006, 0.012, 0.014, 0.016, 0.014, 0.012, 0.01, 0.01)
        inv = [decimal[]](0.89, 0.85, 0.82, 0.81, 0.79, 0.78, 0.775, 0.765, 0.76, 0.75)
        oth = [decimal[]](0.28, 0.32, 0.35, 0.37, 0.36, 0.33, 0.3, 0.27, 0.25, 0.25)
        dr = [decimal[]](0.052, 0.054, 0.055, 0.056, 0.057, 0.057, 0.057, 0.057, 0.057, 0.057)
        ad = [decimal[]](0.61, 0.61, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6)
    }
    C = @{
        label = 'Fleet Displacement'
        p = [decimal]0.2
        g = [decimal]0.018
        R = [decimal]0.105
        df = [decimal[]](0.067, 0.072, 0.064, 0.053, 0.048, 0.043, 0.038, 0.035, 0.033, 0.031)
        cg = [decimal[]](0.057, 0.055, 0.046, 0.037, 0.029, 0.025, 0.022, 0.019, 0.018, 0.018)
        gg = [decimal[]](0.064, 0.062, 0.059, 0.054, 0.05, 0.046, 0.043, 0.039, 0.036, 0.033)
        u737 = [int[]](485, 515, 525, 538, 530, 520, 510, 503, 500, 500)
        u787 = [int[]](94, 104, 110, 116, 120, 122, 124, 125, 126, 127)
        u777 = [int[]](16, 27, 35, 42, 47, 49, 50, 51, 52, 53)
        u767 = [decimal]14
        prices = [decimal[]](0.0485, 0.134, 0.161, 0.066)
        priceGrowth = [decimal]0.017
        mix = [decimal[]](1, 1.03, 1.05, 1.065, 1.07, 1.08, 1.08, 1.08, 1.08, 1.08)
        bG = [decimal[]](0.084, 0.104, 0.12, 0.136, 0.139, 0.136, 0.133, 0.132, 0.131, 0.13)
        bA = [decimal[]](0.036, 0.035, 0.035, 0.034, 0.034, 0.034, 0.034, 0.034, 0.034, 0.034)
        bR = [decimal[]](0.049, 0.048, 0.047, 0.046, 0.046, 0.046, 0.046, 0.046, 0.046, 0.046)
        dG = [decimal[]](0.11, 0.126, 0.14, 0.149, 0.154, 0.156, 0.155, 0.153, 0.151, 0.15)
        dGA = [decimal[]](0.052, 0.051, 0.05, 0.049, 0.048, 0.048, 0.048, 0.048, 0.048, 0.048)
        dRD = [decimal[]](0.033, 0.033, 0.034, 0.034, 0.033, 0.032, 0.032, 0.032, 0.032, 0.032)
        sG = [decimal[]](0.245, 0.245, 0.245, 0.245, 0.244, 0.242, 0.241, 0.239, 0.238, 0.237)
        sA = [decimal[]](0.055, 0.055, 0.055, 0.054, 0.054, 0.054, 0.054, 0.054, 0.054, 0.054)
        sR = [decimal]0.01
        corp = [decimal[]](1.92, 1.96, 2, 2.04, 2.06, 2.08, 2.1, 2.12, 2.14, 2.16)
        cap = [decimal[]](4.95, 5, 4.85, 4.7, 4.58, 4.47, 4.37, 4.35, 4.36, 4.39)
        da = [decimal[]](2.53, 2.8, 3.08, 3.33, 3.55, 3.71, 3.85, 3.96, 4.04, 4.12)
        wc = [decimal[]](-0.005, 0.004, 0.014, 0.022, 0.026, 0.029, 0.03, 0.031, 0.031, 0.031)
        inv = [decimal[]](0.92, 0.89, 0.88, 0.86, 0.84, 0.83, 0.82, 0.81, 0.8, 0.8)
        oth = [decimal[]](0.25, 0.28, 0.3, 0.28, 0.25, 0.22, 0.2, 0.17, 0.15, 0.15)
        dr = [decimal[]](0.053, 0.055, 0.057, 0.059, 0.06, 0.061, 0.061, 0.061, 0.061, 0.061)
        ad = [decimal[]](0.61, 0.6, 0.6, 0.59, 0.59, 0.58, 0.58, 0.58, 0.58, 0.58)
    }
}


$known = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($known, 4) -ne [decimal]82.6446 -or ([math]::Max([decimal]1, [decimal]2)).GetType() -ne [decimal]) { throw 'Decimal arithmetic check failed.' }

function New-OperatingResult {
    param([decimal[]]$Revenue, [decimal[]]$Gross, [decimal[]]$GA, [decimal[]]$RD,
          [decimal]$Elimination, [decimal]$Corporate, [decimal]$Capex,
          [decimal]$DA, [decimal]$OtherInvestment, [decimal[]]$Units)
    $row = [ordered]@{
        Bca = $Revenue[0]; Bds = $Revenue[1]; Bgs = $Revenue[2]; Elimination = $Elimination
        Total = $Revenue[0] + $Revenue[1] + $Revenue[2] + $Elimination
        Gross = [decimal]0; GA = [decimal]0; RD = [decimal]0
        Corporate = $Corporate; Capex = $Capex; DA = $DA; OtherInvestment = $OtherInvestment
        U737 = $Units[0]; U787 = $Units[1]; U777 = $Units[2]; U767 = $Units[3]
    }
    $segmentEbit = [decimal[]](0, 0, 0)
    for ($j = 0; $j -lt 3; $j++) {
        $row.Gross += $Revenue[$j] * $Gross[$j]
        $row.GA += $Revenue[$j] * $GA[$j]
        $row.RD += $Revenue[$j] * $RD[$j]
        $segmentEbit[$j] = $Revenue[$j] * ($Gross[$j] - $GA[$j] - $RD[$j])
    }
    $row['BcaEbit'] = $segmentEbit[0]
    $row['BdsEbit'] = $segmentEbit[1]
    $row['BgsEbit'] = $segmentEbit[2]
    $row['Ebit'] = $row.Gross - $row.GA - $row.RD - $Corporate
    return $row
}

function Get-ValuationPeriod {
    param($PriorYear, $CurrentYear, [decimal]$PriorShare)
    $result = [ordered]@{}
    foreach ($key in $CurrentYear.Keys) {
        $result[$key] = $PriorYear[$key] * $PriorShare + $CurrentYear[$key] * ([decimal]11 / [decimal]12)
    }
    return $result
}

$q4Bca = $q4.BcaOther
for ($j = 0; $j -lt 4; $j++) { $q4Bca += $q4.Units[$j] * $q4.UnitRevenue[$j] }
$q4ActualModel = New-OperatingResult -Revenue ($q4Bca, $q4.Bds, ($q4.BgsCommercial + $q4.BgsGovernment + $q4.BgsIntersegment)) -Gross $q4.Gross -GA $q4.GA -RD $q4.RD -Elimination $q4.Elimination -Corporate $q4.Corporate -Capex $q4.Capex -DA $q4.DA -OtherInvestment $q4.OtherInvestment -Units $q4.Units

$liquidSept = $sept.Cash + $sept.ShortInvest
$bookCapital = $sept.Debt + $sept.Equity
$L = $sept.Debt / $bookCapital
$septOtherCurrent = $sept.Receivables + $sept.Unbilled + $sept.OtherCurrent
$septOpCurrentLiabilities = $sept.AP + $sept.Accrued + $sept.Advances
$septWC = $sept.Inventory + $septOtherCurrent - $septOpCurrentLiabilities
$septProductive = $sept.PPandE + $sept.AcquiredIntangibles
$fixedOtherAssets = $sept.OtherAssets + $sept.HeldAssets
$fixedOtherLiabilities = $sept.OtherLiabilities + $sept.HeldLiabilities
$septAssets = $liquidSept + $septOtherCurrent + $sept.Inventory + $septProductive + $fixedOtherAssets
$septLiabilities = $septOpCurrentLiabilities + $fixedOtherLiabilities + $sept.Debt
if ($septAssets -ne [decimal]170.739 -or ($septAssets - $septLiabilities) -ne $sept.Equity) {
    throw 'Filed balance sheet does not balance.'
}

$q4Interest = $sept.Debt * $q4.DebtRate / [decimal]4
$q4OperatingNI = $q4ActualModel.Ebit - $q4Interest - $q4.Tax - $nciAnnual / [decimal]4
$q4CashBeforePref = $q4OperatingNI + $q4.DA - $q4.Capex - $q4.WCInvestment - $q4.OtherInvestment
# October's preferred dividend is inside the elapsed stub. There was no separately
# verified debt movement. Use a zero-net-borrowing stub and retain its cash.
# Cash already saved through equity compensation in the elapsed stub is a
# balance-sheet movement. The forecast keeps the compensation expense in full.
$stubPref = $preferredAnnual / [decimal]4
$stubAlreadyPaidInStock = $stubShare * $q4ActualModel.Total * ($sbcRate + $stockMatchRate)
$stubInvestmentIncome = $stubShare * $q4.CashInterestApprox
$stubWCInvestment = $stubWCShare * $q4.WCInvestment
$stubCash = $stubShare * ($q4CashBeforePref + $q4.WCInvestment) -
    $stubWCInvestment + $stubAlreadyPaidInStock + $stubInvestmentIncome - $stubPref
$excess = $liquidSept - $operatingCash + $stubCash
$openingWC = $septWC + $stubWCInvestment
$openingProductive = $septProductive + $stubShare * ($q4.Capex - $q4.DA)
$openingOtherInvestment = $stubShare * $q4.OtherInvestment
$openingCapital = $operatingCash + $openingWC + $openingProductive + $fixedOtherAssets - $fixedOtherLiabilities + $openingOtherInvestment
$openingEq = $sept.Equity + $stubShare * $q4OperatingNI + $stubAlreadyPaidInStock + $stubInvestmentIncome - $stubPref - $excess
if ([math]::Abs($openingCapital - $sept.Debt - $openingEq) -gt [decimal]0.00000001) {
    throw 'Valuation-date balance sheet does not balance.'
}
$openingRevenue = $priorDecemberRevenue + $nine26.Total + $stubShare * $q4ActualModel.Total
# Management FCF is CFO minus capex, so restore the two stock expenses and approximate
# interest income on liquidity, while backing out other investment outside capex.
$q4ReportedBasisFcf = $q4CashBeforePref + $q4.OtherInvestment + $q4.CashInterestApprox + $q4ActualModel.Total * ($sbcRate + $stockMatchRate)

function Get-FiscalPath {
    param($Case)
    $bds = $nine26.Bds + $q4.Bds
    $servicesCommercial = $nine26.BgsCommercial + $q4.BgsCommercial
    $servicesGovernment = $nine26.BgsGovernment + $q4.BgsGovernment
    $servicesIntersegment = $nine26.BgsIntersegment + $q4.BgsIntersegment
    $priceIndex = [decimal]1
    $aerospaceOtherRevenue = [decimal]1.80
    for ($i = 0; $i -lt 10; $i++) {
        $bds *= [decimal]1 + $Case.df[$i]
        $servicesCommercial *= [decimal]1 + $Case.cg[$i]
        $servicesGovernment *= [decimal]1 + $Case.gg[$i]
        $servicesIntersegment *= [decimal]1.025
        $bgs = $servicesCommercial + $servicesGovernment + $servicesIntersegment
        $u767 = [decimal]0
        if ($i -eq 0) { $u767 = $Case.u767 }
        $units = [decimal[]]($Case.u737[$i], $Case.u787[$i], $Case.u777[$i], $u767)
        $bca = $priceIndex * ($units[0] * $Case.prices[0] + $units[1] * $Case.prices[1] +
                              $units[2] * $Case.prices[2] * $Case.mix[$i] + $units[3] * $Case.prices[3]) +
               $aerospaceOtherRevenue
        $row = New-OperatingResult -Revenue ($bca, $bds, $bgs) -Gross ($Case.bG[$i], $Case.dG[$i], $Case.sG[$i]) -GA ($Case.bA[$i], $Case.dGA[$i], $Case.sA[$i]) -RD ($Case.bR[$i], $Case.dRD[$i], $Case.sR) -Elimination (-$servicesIntersegment + [decimal]0.35 * $priceIndex) -Corporate $Case.corp[$i] -Capex $Case.cap[$i] -DA $Case.da[$i] -OtherInvestment $Case.oth[$i] -Units $units
        $row['BgsCommercial'] = $servicesCommercial
        $row['BgsGovernment'] = $servicesGovernment
        $row['BgsIntersegment'] = $servicesIntersegment
        $row
        $aerospaceOtherRevenue *= [decimal]1.025
        $priceIndex *= [decimal]1 + $Case.priceGrowth
    }
}

# The first period uses 40% of Q4 plus eleven months of FY2027. Each
# subsequent period uses one month of the prior fiscal year plus eleven of the next.
$q4ActualModel['BgsCommercial'] = $q4.BgsCommercial
$q4ActualModel['BgsGovernment'] = $q4.BgsGovernment
$q4ActualModel['BgsIntersegment'] = $q4.BgsIntersegment

function Get-Projection {
    param($Case, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$Freeze)
    $fiscal = @(Get-FiscalPath $Case)
    $periods = @()
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $periods += Get-ValuationPeriod -PriorYear $q4ActualModel -CurrentYear $fiscal[$i] -PriorShare ([decimal]1 - $stubShare)
        } else {
            $periods += Get-ValuationPeriod -PriorYear $fiscal[$i - 1] -CurrentYear $fiscal[$i] -PriorShare ([decimal]1 / [decimal]12)
        }
    }

    # Fade gross capex to a sustainable ratio that makes period-11 operating
    # reinvestment consistent with the stipulated g/R amount.
    $terminalBase = $periods[9]
    $terminalGrowthFactor = [decimal]1 + $Case.g
    $steadyNetInvestment = $Case.g / $Case.R * $terminalBase.Ebit * $terminalGrowthFactor * ([decimal]1 - $taxRate)
    $steadyWorkingCapitalChange = $terminalBase.Total * $Case.wc[9] * $Case.g
    $steadyCapexRatio = ($terminalBase.DA - $terminalBase.OtherInvestment +
                        ($steadyNetInvestment - $steadyWorkingCapitalChange) / $terminalGrowthFactor) / $terminalBase.Total
    for ($i = $preFade; $i -lt 10; $i++) {
        $fadeWeight = [decimal]($i + 1 - $preFade) / [decimal](10 - $preFade)
        $period = $periods[$i]
        $period.Capex = $period.Capex * ([decimal]1 - $fadeWeight) + $steadyCapexRatio * $period.Total * $fadeWeight
    }

    $priorRevenue = $openingRevenue
    $wc = $openingWC
    $productive = $openingProductive
    $otherInvestmentAssets = $openingOtherInvestment
    $openingDebt = $sept.Debt
    $equity = $openingEq
    $taxPool = $creditOpening
    $discountFactor = [decimal]1
    $presentCash = [decimal]0
    $result = @()
    $last = $null
    $freezeIndex = $preFade - 1
    $frozen = $periods[$freezeIndex]

    for ($i = 0; $i -lt 10; $i++) {
        $period = $periods[$i]
        $wcRatio = $Case.wc[$i]
        if ($Freeze -and $i -gt $freezeIndex) {
            foreach ($field in @('Gross', 'GA', 'RD', 'Corporate', 'Ebit', 'Capex', 'DA')) {
                $period[$field] = $frozen[$field] / $frozen.Total * $period.Total
            }
            $wcRatio = $Case.wc[$freezeIndex]
        }
        $wcEnd = $period.Total * $wcRatio
        $wcInvestment = $wcEnd - $wc
        $netInvestment = $period.Capex - $period.DA + $wcInvestment + $period.OtherInvestment

        $rate = $Case.dr[$i]
        $interest = $openingDebt * $rate
        $borrow = [decimal]0
        if (-not $NoBorrow) {
            $borrow = $L * $netInvestment
            if ($borrow -gt 0) {
                $standingCapacity = [math]::Max([decimal]0, $sept.Debt + $maxProjectedIncrement - $openingDebt)
                $coverageCapacity = [math]::Max([decimal]0, ($period.Ebit + $period.DA) / ($minEbitdaCoverage * $rate) - $openingDebt)
                $borrow = [math]::Min($borrow, [math]::Min($standingCapacity, $coverageCapacity))
            }
        }
        $debt = $openingDebt + $borrow
        $pretax = $period.Ebit - $interest
        $grossTax = [math]::Max($taxFloor, $taxRate * $pretax)
        $benefit = [math]::Min($taxPool, [math]::Min($creditAnnualLimit[$i],
                   [math]::Min([math]::Max([decimal]0, [decimal]0.16 * $pretax), $grossTax - $taxFloor)))
        $tax = $grossTax - $benefit
        $taxPool -= $benefit
        $pref = [decimal]0
        if ($i -eq 0) { $pref = $preferredAnnual }
        $netIncome = $pretax - $tax - $nciAnnual - $pref
        $ownerCash = $netIncome - $netInvestment + $borrow
        $discountFactor *= [decimal]1 + $DiscountRate
        $presentCash += $ownerCash / $discountFactor

        $productive += $period.Capex - $period.DA
        $otherInvestmentAssets += $period.OtherInvestment
        $inventory = $period.Total * $Case.inv[$i]
        $otherCurrent = $period.Total * [decimal]0.17
        $opLiabilities = $inventory + $otherCurrent - $wcEnd
        $advances = $opLiabilities * $Case.ad[$i]
        $otherOpAssets = $fixedOtherAssets + $otherInvestmentAssets
        $assets = $operatingCash + $inventory + $otherCurrent + $productive + $otherOpAssets
        $liabilities = $opLiabilities + $fixedOtherLiabilities + $debt
        $equity += $netIncome - $ownerCash
        $balanceError = $assets - $liabilities - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.00000001) { throw "Unbalanced period $($i + 1): $balanceError" }
        $last = [pscustomobject][ordered]@{
            P = $i + 1; Date = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Revenue = $period.Total; Growth = [decimal]100 * ($period.Total / $priorRevenue - [decimal]1)
            Bca = $period.Bca; Bds = $period.Bds; Bgs = $period.Bgs; Elim = $period.Elimination
            U737 = $period.U737; U787 = $period.U787; U777 = $period.U777; U767 = $period.U767
            Gross = $period.Gross; GA = $period.GA; RD = $period.RD; Corporate = $period.Corporate
            EBIT = $period.Ebit; EbitMargin = [decimal]100 * $period.Ebit / $period.Total
            BcaMargin = [decimal]100 * $period.BcaEbit / $period.Bca
            BdsMargin = [decimal]100 * $period.BdsEbit / $period.Bds
            BgsMargin = [decimal]100 * $period.BgsEbit / $period.Bgs
            Interest = $interest; Tax = $tax; Benefit = $benefit; Pref = $pref; NetIncome = $netIncome
            SBC = $period.Total * $sbcRate; StockMatch = $period.Total * $stockMatchRate
            DA = $period.DA; Capex = $period.Capex; WCInvestment = $wcInvestment
            OtherInvestment = $period.OtherInvestment; NetInvestment = $netInvestment; Borrow = $borrow
            NetOtherOperating = $otherOpAssets - $fixedOtherLiabilities
            OwnerCash = $ownerCash; PV = $ownerCash / $discountFactor
            Inventory = $inventory; OtherCurrent = $otherCurrent; Advance = $advances
            OtherCurrentLiab = $opLiabilities - $advances; WC = $wcEnd
            Productive = $productive; OtherAssets = $otherOpAssets; Assets = $assets
            Debt = $debt; Equity = $equity; Invested = $debt + $equity
            Cash = $operatingCash; OtherLiabilities = $fixedOtherLiabilities
            BgsCommercial = $period.BgsCommercial; BgsGovernment = $period.BgsGovernment
        }
        $result += $last
        $wc = $wcEnd
        $priorRevenue = $period.Total
        $openingDebt = $debt
    }

    # The period 11 cash flow uses steady state tax and the period-10 opening
    # financing terms. The terminal rule uses the specified L on steady-state
    # reinvestment. The no-borrow sensitivity sets both net borrowing terms to zero.
    $terminalRevenue = $last.Revenue * ([decimal]1 + $Case.g)
    $terminalEbit = $last.EBIT * ([decimal]1 + $Case.g)
    $terminalInterest = $openingDebt * $Case.dr[9]
    $terminalNOPAT = $terminalEbit * ([decimal]1 - $taxRate)
    $terminalNetIncome = ($terminalEbit - $terminalInterest) * ([decimal]1 - $taxRate) - $nciAnnual * ([decimal]1 + $Case.g)
    $reinvestmentRate = $Case.g / $Case.R
    $terminalInvest = $reinvestmentRate * $terminalNOPAT
    $terminalCapex = $last.Capex * ([decimal]1 + $Case.g)
    $terminalDA = $last.DA * ([decimal]1 + $Case.g)
    $terminalWCChange = $last.WC * $Case.g
    $terminalOtherInvestment = $terminalInvest - $terminalCapex + $terminalDA - $terminalWCChange
    if (-not $Freeze -and [math]::Abs($terminalOtherInvestment - $last.OtherInvestment * ([decimal]1 + $Case.g)) -gt [decimal]0.00000001) {
        throw 'Terminal reinvestment ratios do not reconcile.'
    }
    $terminalBorrow = [decimal]0
    if (-not $NoBorrow) { $terminalBorrow = $L * $terminalInvest }
    $terminalCash = $terminalNetIncome - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalCash / ($DiscountRate - $Case.g)
    $terminalPV = $terminalValue / $discountFactor
    $equityRaw = $presentCash + $terminalPV + $excess
    return [pscustomobject][ordered]@{
        Rows = $result; PVRuns = $presentCash; PVTerminal = $terminalPV; TerminalValue = $terminalValue
        Raw = $equityRaw / $shares; Floored = [math]::Max([decimal]0, $equityRaw) / $shares
        EquityRaw = $equityRaw; Revenue11 = $terminalRevenue; EBIT11 = $terminalEbit
        DebtInterest11 = $terminalInterest; NOPAT11 = $terminalNOPAT; NetIncome11 = $terminalNetIncome
        Invest11 = $terminalInvest; Borrow11 = $terminalBorrow; Cash11 = $terminalCash
        Capex11 = $terminalCapex; DA11 = $terminalDA; WCInvestment11 = $terminalWCChange
        OtherInvestment11 = $terminalOtherInvestment
        DebtGrowth11 = [decimal]100 * $terminalBorrow / $openingDebt
        ReinvestShare = [decimal]100 * $reinvestmentRate; TaxShieldRemaining = $taxPool
    }
}

# Recovery by asset type based on filed September values. No realization of
# franchise premiums is assumed in distress. Book operating claims and debt
# are carried once, prior to any preferred or common recovery.
$distressRecovery = [ordered]@{
    Receivables = [decimal]0.85; Inventory = [decimal]0.85
    OtherCurrent = [decimal]0.55; HeldAssets = [decimal]0.65
    Productive = [decimal]0.55; OtherAssets = [decimal]0.35
}
$distressFees = [decimal]3.0
$distressCapital = $liquidSept * [decimal]1 + $stubCash +
    ($sept.Receivables + $sept.Unbilled) * $distressRecovery.Receivables +
    $sept.Inventory * $distressRecovery.Inventory + $sept.OtherCurrent * $distressRecovery.OtherCurrent +
    $sept.HeldAssets * $distressRecovery.HeldAssets + $septProductive * $distressRecovery.Productive +
    $sept.OtherAssets * $distressRecovery.OtherAssets
$distressPriorClaims = $septLiabilities + $distressFees
$distressFactor = ([decimal]1 + $r) * ([decimal]1 + $r)
$distressRaw = ($distressCapital - $distressPriorClaims) / $distressFactor / $shares
$distressValue = [math]::Max([decimal]0, $distressRaw)

# Historical ROIC calculated separately from the valuation using average
# gross book invested capital and a common normalized tax rate.
# 2018/17 and 2023-25 annual consolidated statements and year-end debt.
$historical = @(
    @{Year='FY2018'; EBIT=[decimal]11.987; Opening=[decimal]12.830; Closing=[decimal]14.257},
    @{Year='FY2024'; EBIT=[decimal]-10.707; Opening=[decimal]35.079; Closing=[decimal]49.950},
    @{Year='FY2025 ex digital gain'; EBIT=[decimal]-5.285; Opening=[decimal]49.950; Closing=[decimal]59.555}
)


function Write-Grid {
    param($Rows, [string[]]$Fields, [string[]]$AsText = @())
    Write-Output ('| ' + ($Fields -join ' | ') + ' |')
    Write-Output ('| ' + ((@('---') * $Fields.Count) -join ' | ') + ' |')
    foreach ($row in $Rows) {
        $values = foreach ($field in $Fields) {
            $value = $row.$field
            if ($field -in $AsText) { $value }
            else { '{0:F3}' -f $value }
        }
        Write-Output ('| ' + ($values -join ' | ') + ' |')
    }
}
Write-Output ('Decimal check {0:F4}; Rf {1:F4}; ERP {2:F4}; r {3:F4}; L {4:F12}; shares {5:F9}' -f $known,$treasury,$erp,$r,$L,$shares)
Write-Output ('September liquid assets {0:F4}; stub cash {1:F4}; excess {2:F4}; starting WC {3:F4}; productive assets {4:F4}; other investment assets {5:F4}; starting operating equity {6:F4}; starting operating capital {7:F4}' -f $liquidSept,$stubCash,$excess,$openingWC,$openingProductive,$openingOtherInvestment,$openingEq,$openingCapital)
Write-Output ('Q4 revenue {0:F4}, BCA {1:F4}, BDS {2:F4}, BGS {3:F4}, EBIT {4:F4}, normalized pre-pref cash {5:F4}, reported basis FCF {6:F4}, modeled FY26 reported basis FCF {7:F4}' -f $q4ActualModel.Total,$q4ActualModel.Bca,$q4ActualModel.Bds,$q4ActualModel.Bgs,$q4ActualModel.Ebit,$q4CashBeforePref,$q4ReportedBasisFcf,($nine26.CashFromOperations-$nine26.Capex+$q4ReportedBasisFcf))
Write-Output ('Distress realizable assets {0:F4}; prior claims {1:F4}; raw per share {2:F4}; floored per share {3:F4}' -f $distressCapital,$distressPriorClaims,$distressRaw,$distressValue)
foreach ($h in $historical) {
    $return = $h.EBIT * ([decimal]1 - $taxRate) / (($h.Opening + $h.Closing) / [decimal]2)
    Write-Output ('{0} historical ROIC {1:P3}' -f $h.Year,$return)
}
$weighted = $distressProbability * $distressValue
$probability = $distressProbability
foreach ($entry in $scenarios.GetEnumerator()) {
    $case = $entry.Value
    $base = Get-Projection -Case $case -DiscountRate $r -NoBorrow $false -Freeze $false
    $low = Get-Projection -Case $case -DiscountRate ($r - [decimal]0.01) -NoBorrow $false -Freeze $false
    $high = Get-Projection -Case $case -DiscountRate ($r + [decimal]0.01) -NoBorrow $false -Freeze $false
    $zero = Get-Projection -Case $case -DiscountRate $r -NoBorrow $true -Freeze $false
    $freeze = Get-Projection -Case $case -DiscountRate $r -NoBorrow $false -Freeze $true
    $weighted += $case.p * $base.Floored
    $probability += $case.p
    Write-Output ""
    Write-Output ('OUTCOME {0}: {1}' -f $entry.Key,$case.label)
    $base | Select-Object -Property * -ExcludeProperty Rows | Format-List | Out-String | Write-Output
    Write-Output ('Sensitivity low {0:F4}, high {1:F4}, zero {2:F4}, freeze {3:F4}' -f $low.Floored,$high.Floored,$zero.Floored,$freeze.Floored)
    Write-Grid $base.Rows @('P','Bca','Bds','Bgs','Elim','Revenue','Growth','U737','U787','U777','U767','BgsCommercial','BgsGovernment') @('P')
    Write-Output ""
    Write-Grid $base.Rows @('P','Gross','GA','RD','Corporate','BcaMargin','BdsMargin','BgsMargin','EBIT','EbitMargin','Interest','Tax','Benefit','Pref','NetIncome') @('P')
    Write-Output ""
    Write-Grid $base.Rows @('P','DA','Capex','WCInvestment','OtherInvestment','NetInvestment','Borrow','OwnerCash','PV','SBC','StockMatch') @('P')
    Write-Output ""
    Write-Grid $base.Rows @('P','Cash','Inventory','OtherCurrent','Advance','OtherCurrentLiab','WC','Productive','OtherAssets','OtherLiabilities','Assets','Debt','Equity','Invested','NetOtherOperating') @('P')
}
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
Write-Output ('Weighted value per share {0:F4}' -f $weighted)

