$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# USD billions. Source inputs checked against Boeing's FY2025 10-K and 2026 Q3 10-Q.
# Scenario driver arrays alone are transcribed from the prior stage. No prior
# projection, discounting code or schedule is used by the audit.
$rate = [decimal]0.0493 + [decimal]0.0441
$shares = [decimal]0.829349940
$taxRate = [decimal]0.235
$taxFloor = [decimal]0.240
$creditBudget = [decimal]3.0
$creditLimits = [decimal[]](0.50,0.65,0.70,0.55,0.45,0.35,0.25,0.15,0.10,0.05)
$annualPreferredDividend = [decimal]0.345
$annualMinorityEarnings = [decimal]0.015
$stockCostRate = [decimal]0.0047 + [decimal]0.017
$prefadePeriod = 6
$liquidityFloor = [decimal]8.0
$debtCeiling = [decimal]55.920
$coverageMinimum = [decimal]2
$distressFees = [decimal]3
$distressProbability = [decimal]0.05
$stubCashFlowFraction = [decimal]0.60
$stubWorkingCapitalFraction = [decimal]0.50
$distressInventoryFraction = [decimal]0.50
$distressRecoveries = [decimal[]](1.00,0.85,0.85,0.55,0.65,0.55,0.35)

# Order of each item is FY2025, 9M2026, 9M2025.
$filingFlows = [ordered]@{
    Revenue = [decimal[]](89.463,70.965,65.515)
    EBIT = [decimal[]](4.281,0.958,-4.496)
    NetIncome = [decimal[]](2.238,-0.551,-5.982)
    BoeingNetIncome = [decimal[]](2.235,-0.564,-5.985)
    CommonNetIncome = [decimal[]](1.890,-0.823,-6.244)
    DA = [decimal[]](1.953,1.753,1.417)
    Capex = [decimal[]](2.942,3.040,1.986)
    SBC = [decimal[]](0.426,0.361,0.343)
    Stock401k = [decimal[]](1.530,1.275,1.173)
    CFO = [decimal[]](1.065,2.681,-0.266)
    RAndD = [decimal[]](3.615,2.654,2.651)
    Acquisitions = [decimal[]](1.248,0,0)
    Rights = [decimal[]](0.009,0,0)
    SupplierLoanOriginations = [decimal[]](0.662,0.011,0.292)
    SupplierLoanRepayments = [decimal[]](0.002,0.012,0)
    DispositionProceeds = [decimal[]](10.585,0,0.035)
    Interest = [decimal[]](2.771,1.789,2.112)
    BroadAssetsLiabilitiesCash = [decimal[]](-1.002,-0.285,-2.543)
}
$wcAnnual = [decimal[]](-0.095,-0.677,-0.723,-1.501,0.155,0.724,1.341)
$wcCurrentYtd = [decimal[]](-1.130,-1.039,8.113,-6.733,-0.127,2.436,-1.562)
$wcPriorYtd = [decimal[]](-0.836,-0.679,-2.065,-0.116,0.227,0.539,0.574)
$digitalGain = [decimal]9.566
$hrlGain = [decimal]0.252

$sep = @{
    Cash=[decimal]9.498; ShortInvest=[decimal]11.216; AR=[decimal]4.069
    Unbilled=[decimal]10.179; OtherCurrent=[decimal]2.674; Stock=[decimal]90.948
    HeldAssets=[decimal]0.688; Plant=[decimal]16.685; AcquiredIntangibles=[decimal]1.279
    OtherAssetLines=[decimal[]](0.334,17.778,0.193,0.970,4.228)
    AP=[decimal]15.288; Accrued=[decimal]26.441; Advances=[decimal]67.502
    HeldLiab=[decimal]0.161; OtherLiabLines=[decimal[]](0.310,1.995,4.018,2.542)
    CurrentDebt=[decimal]4.569; LongDebt=[decimal]41.351; Equity=[decimal]6.562
}
$ytd = @{BDS=[decimal]23.017; BGSCommercial=[decimal]9.133; BGSGovernment=[decimal]6.850; Internal=[decimal]0.305}
# The fourth quarter is a judgment at the valuation date. Cash flows are
# disaggregated here before forming the elapsed and remaining stubs.
$q4Inputs = @{
    Units=[decimal[]](119,25,9,9); NetUnitRevenue=[decimal[]](0.048,0.132,0.160,0.065)
    CommercialOther=[decimal]0.450; Defense=[decimal]8.650
    ServicesCommercial=[decimal]3.260; ServicesGovernment=[decimal]2.540
    ServicesInternal=[decimal]0.100; Eliminations=[decimal]-0.030
    Gross=[decimal[]](0.051,0.105,0.245); Overhead=[decimal[]](0.035,0.050,0.053)
    Research=[decimal[]](0.049,0.033,0.008); Corporate=[decimal]0.460
    Capex=[decimal]1.420; DA=[decimal]0.620; WCInvestment=[decimal]-2.700
    OtherInvestment=[decimal]0.080; DebtRate=[decimal]0.050
    CashTax=[decimal]0.060; TreasuryIncome=[decimal]0.110
}

$driverSets = [ordered]@{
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

function Sum-Decimal {
    param([decimal[]]$Values)
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}
function Dot-Decimal {
    param([decimal[]]$First, [decimal[]]$Second)
    $products = for ($i = 0; $i -lt $First.Count; $i++) { $First[$i] * $Second[$i] }
    Sum-Decimal $products
}
function Check-Equal {
    param([decimal]$Actual, [decimal]$Expected, [string]$Name, [decimal]$Tolerance = 0.00000001)
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "$Name failed. Calculated $Actual, expected $Expected."
    }
}
$known = [decimal]1.10
$known *= [decimal]1.10
Check-Equal ([decimal]::Round([decimal]100 / $known, 4)) ([decimal]82.6446) 'Decimal discount test'
Check-Equal (Sum-Decimal @($driverSets.A.p,$driverSets.B.p,$driverSets.C.p,$distressProbability)) ([decimal]1) 'Probability total'

$trailing = [ordered]@{}
foreach ($line in $filingFlows.Keys) {
    $values = $filingFlows[$line]
    $trailing[$line] = $values[0] + $values[1] - $values[2]
}
$trailing['OperatingWCInvestment'] = -((Sum-Decimal $wcAnnual) + (Sum-Decimal $wcCurrentYtd) - (Sum-Decimal $wcPriorYtd))
$trailing['SupplierLoanNetInvestment'] = $trailing.SupplierLoanOriginations - $trailing.SupplierLoanRepayments
$trailing['CFOAfterCapex'] = $trailing.CFO - $trailing.Capex
$trailing['EBITExGains'] = $trailing.EBIT - $digitalGain - $hrlGain
$trailing.Keys | ForEach-Object { "LTM $_ = $($trailing[$_])" }

$debtAtDate = $sep.CurrentDebt + $sep.LongDebt
$leverage = $debtAtDate / ($debtAtDate + $sep.Equity)
$startingCurrentAssets = $sep.AR + $sep.Unbilled + $sep.OtherCurrent + $sep.Stock
$startingCurrentLiabs = $sep.AP + $sep.Accrued + $sep.Advances
$sepWC = $startingCurrentAssets - $startingCurrentLiabs
$startingLiquidAssets = $sep.Cash + $sep.ShortInvest
$startingPlant = $sep.Plant + $sep.AcquiredIntangibles
$startingOtherAssets = Sum-Decimal $sep.OtherAssetLines
$startingOtherLiabs = Sum-Decimal $sep.OtherLiabLines
$sepOtherNet = $startingOtherAssets + $sep.HeldAssets - $startingOtherLiabs - $sep.HeldLiab
$sepAssets = $startingCurrentAssets + $startingLiquidAssets + $startingPlant + $startingOtherAssets + $sep.HeldAssets
$sepLiabs = $startingCurrentLiabs + $startingOtherLiabs + $sep.HeldLiab + $debtAtDate
Check-Equal $sepAssets ([decimal]170.739) 'September total assets'
Check-Equal $sepLiabs ([decimal]164.177) 'September total liabilities'
Check-Equal ($sepAssets - $sepLiabs) $sep.Equity 'September balance sheet'

$q4RevenueSegments = [decimal[]](
    ((Dot-Decimal $q4Inputs.Units $q4Inputs.NetUnitRevenue) + $q4Inputs.CommercialOther),
    $q4Inputs.Defense,
    ($q4Inputs.ServicesCommercial + $q4Inputs.ServicesGovernment + $q4Inputs.ServicesInternal)
)
$q4Revenue = (Sum-Decimal $q4RevenueSegments) + $q4Inputs.Eliminations
$q4Gross = Dot-Decimal $q4RevenueSegments $q4Inputs.Gross
$q4GA = Dot-Decimal $q4RevenueSegments $q4Inputs.Overhead
$q4RD = Dot-Decimal $q4RevenueSegments $q4Inputs.Research
$q4Ebit = $q4Gross - $q4GA - $q4RD - $q4Inputs.Corporate
$q4InvestmentBeforeWC = $q4Inputs.Capex - $q4Inputs.DA + $q4Inputs.OtherInvestment
$q4Interest = $debtAtDate * $q4Inputs.DebtRate / [decimal]4
$q4NI = $q4Ebit - $q4Interest - $q4Inputs.CashTax - $annualMinorityEarnings / [decimal]4
$q4StockCost = $q4Revenue * $stockCostRate
$elapsedWC = $q4Inputs.WCInvestment * $stubWorkingCapitalFraction
$oldPreferredPayment = $annualPreferredDividend / [decimal]4
$elapsedIncomeCashBasis = ($q4NI + $q4StockCost + $q4Inputs.TreasuryIncome) * $stubCashFlowFraction - $oldPreferredPayment
$elapsedCash = $elapsedIncomeCashBasis - $q4InvestmentBeforeWC * $stubCashFlowFraction - $elapsedWC
$excess = $startingLiquidAssets + $elapsedCash - $liquidityFloor
$opening = @{
    WC=$sepWC + $elapsedWC
    Plant=$startingPlant + ($q4Inputs.Capex - $q4Inputs.DA) * $stubCashFlowFraction
    OtherNet=$sepOtherNet + $q4Inputs.OtherInvestment * $stubCashFlowFraction
    Equity=$sep.Equity + $elapsedIncomeCashBasis - $excess
    Revenue=($filingFlows.Revenue[0] - $filingFlows.Revenue[2]) / [decimal]3 + $filingFlows.Revenue[1] + $q4Revenue * $stubCashFlowFraction
}
Check-Equal ($opening.Plant + $opening.WC + $opening.OtherNet + $liquidityFloor) ($debtAtDate + $opening.Equity) 'November opening balance sheet'
$q4CFOlessCapex = $q4NI + $q4StockCost + $q4Inputs.TreasuryIncome + $q4Inputs.DA - $q4Inputs.Capex - $q4Inputs.WCInvestment
Write-Output ('r {0:P2}, L {1:P8}, elapsed cash {2:F6}, excess {3:F6}, opening WC {4:F6}, opening productive {5:F6}, opening equity {6:F6}' -f $rate,$leverage,$elapsedCash,$excess,$opening.WC,$opening.Plant,$opening.Equity)
Write-Output ('Q4 revenue {0:F6}, EBIT {1:F6}, implied FY26 CFO less capex {2:F6}' -f $q4Revenue,$q4Ebit,($filingFlows.CFO[1]-$filingFlows.Capex[1]+$q4CFOlessCapex))

function Fiscal-Inputs {
    param($Drivers)
    $defenseRevenue = $ytd.BDS + $q4Inputs.Defense
    $civilServices = $ytd.BGSCommercial + $q4Inputs.ServicesCommercial
    $governmentServices = $ytd.BGSGovernment + $q4Inputs.ServicesGovernment
    $internalServices = $ytd.Internal + $q4Inputs.ServicesInternal
    $commercialOther = [decimal]1.80
    $priceLevel = [decimal]1
    for ($year = 0; $year -lt 10; $year++) {
        $defenseRevenue += $defenseRevenue * $Drivers.df[$year]
        $civilServices += $civilServices * $Drivers.cg[$year]
        $governmentServices += $governmentServices * $Drivers.gg[$year]
        $internalServices += $internalServices * [decimal]0.025
        $deliveries = [decimal[]]($Drivers.u737[$year],$Drivers.u787[$year],$Drivers.u777[$year],0)
        if ($year -eq 0) { $deliveries[3] = $Drivers.u767 }
        $priced = [decimal[]]($Drivers.prices[0],$Drivers.prices[1],($Drivers.prices[2] * $Drivers.mix[$year]),$Drivers.prices[3])
        $commercialRevenue = (Dot-Decimal $deliveries $priced) * $priceLevel + $commercialOther
        $serviceRevenue = $civilServices + $governmentServices + $internalServices
        $base = [decimal[]]($commercialRevenue,$defenseRevenue,$serviceRevenue)
        $gross = Dot-Decimal $base @($Drivers.bG[$year],$Drivers.dG[$year],$Drivers.sG[$year])
        $ga = Dot-Decimal $base @($Drivers.bA[$year],$Drivers.dGA[$year],$Drivers.sA[$year])
        $rd = Dot-Decimal $base @($Drivers.bR[$year],$Drivers.dRD[$year],$Drivers.sR)
        [pscustomobject]@{
            Revenue=(Sum-Decimal $base) - $internalServices + [decimal]0.35 * $priceLevel
            EBIT=$gross - $ga - $rd - $Drivers.corp[$year]
            Gross=$gross; GA=$ga; RD=$rd; Corporate=$Drivers.corp[$year]
            BCA=$commercialRevenue; BDS=$defenseRevenue; BGS=$serviceRevenue
            BcaOperating=$commercialRevenue * ($Drivers.bG[$year]-$Drivers.bA[$year]-$Drivers.bR[$year])
            BdsOperating=$defenseRevenue * ($Drivers.dG[$year]-$Drivers.dGA[$year]-$Drivers.dRD[$year])
            GovernmentServices=$governmentServices; CivilServices=$civilServices
            Capex=$Drivers.cap[$year]; DA=$Drivers.da[$year]; Other=$Drivers.oth[$year]
        }
        $priceLevel += $priceLevel * $Drivers.priceGrowth
        $commercialOther += $commercialOther * [decimal]0.025
    }
}

$q4BcaOp = $q4RevenueSegments[0] * ($q4Inputs.Gross[0]-$q4Inputs.Overhead[0]-$q4Inputs.Research[0])
$q4BdsOp = $q4RevenueSegments[1] * ($q4Inputs.Gross[1]-$q4Inputs.Overhead[1]-$q4Inputs.Research[1])
$q4Fiscal = [pscustomobject]@{
    Revenue=$q4Revenue; EBIT=$q4Ebit; Gross=$q4Gross; GA=$q4GA; RD=$q4RD
    Corporate=$q4Inputs.Corporate; BCA=$q4RevenueSegments[0]
    BDS=$q4RevenueSegments[1]; BGS=$q4RevenueSegments[2]
    BcaOperating=$q4BcaOp; BdsOperating=$q4BdsOp
    GovernmentServices=$q4Inputs.ServicesGovernment; CivilServices=$q4Inputs.ServicesCommercial
    Capex=$q4Inputs.Capex; DA=$q4Inputs.DA; Other=$q4Inputs.OtherInvestment
}

function Evaluate-Path {
    param($Drivers, [decimal]$DiscountRate, [bool]$Borrowing, [bool]$Freeze)
    $fiscal = @($q4Fiscal) + @(Fiscal-Inputs $Drivers)
    $periods = for ($number = 1; $number -le 10; $number++) {
        $previousWeight = [decimal]1 / [decimal]12
        if ($number -eq 1) { $previousWeight = [decimal]1 - $stubCashFlowFraction }
        $row = @{}
        foreach ($field in $q4Fiscal.PSObject.Properties.Name) {
            $row[$field] = ($fiscal[$number-1].$field * $previousWeight) +
                           ($fiscal[$number].$field * ([decimal]11 / [decimal]12))
        }
        [pscustomobject]$row
    }
    if ($periods.Count -ne 10) { throw 'Failed calendar alignment.' }
    $lastUnfaded = $periods[9]
    $growth = $Drivers.g
    $steadyNOPAT = $lastUnfaded.EBIT * ([decimal]1 - $taxRate)
    # Solve on period-10 revenue first. Growth through the November boundary
    # then gives (g/R) of period-11 NOPAT exactly.
    $capexPerRevenue = ($lastUnfaded.DA - $lastUnfaded.Other +
                        $growth / $Drivers.R * $steadyNOPAT -
                        $lastUnfaded.Revenue * $Drivers.wc[9] * $growth / ([decimal]1 + $growth)) / $lastUnfaded.Revenue
    $frozenRow = $periods[$prefadePeriod-1]
    $previousWC = $opening.WC
    $previousProductive = $opening.Plant
    $previousOtherNet = $opening.OtherNet
    $previousEquity = $opening.Equity
    $debt = $debtAtDate
    $remainingShield = $creditBudget
    $factor = [decimal]1
    $pv10 = [decimal]0
    $rows = for ($i = 0; $i -lt 10; $i++) {
        $p = $periods[$i]
        $number = $i + 1
        $endWcRatio = $Drivers.wc[$i]
        $capex = $p.Capex
        $da = $p.DA
        $ebit = $p.EBIT
        $earningsBuild = $p.Gross - $p.GA - $p.RD - $p.Corporate
        Check-Equal $ebit $earningsBuild "P$number segment operating income"
        if ($number -gt $prefadePeriod) {
            if ($Freeze) {
                $scale = $p.Revenue / $frozenRow.Revenue
                $ebit = $frozenRow.EBIT * $scale
                $capex = $frozenRow.Capex * $scale
                $da = $frozenRow.DA * $scale
                $endWcRatio = $Drivers.wc[$prefadePeriod-1]
            } else {
                $fade = [decimal]($number-$prefadePeriod) / [decimal](10-$prefadePeriod)
                $capex += ($capexPerRevenue * $p.Revenue - $capex) * $fade
            }
        }
        $endingWC = $p.Revenue * $endWcRatio
        $wcCashInvestment = $endingWC - $previousWC
        $productive = $previousProductive + $capex - $da
        $otherNet = $previousOtherNet + $p.Other
        $operatingAssetsLessLiabs = $liquidityFloor + $productive + $otherNet + $endingWC
        $netInvestment = $operatingAssetsLessLiabs - ($liquidityFloor + $previousProductive + $previousOtherNet + $previousWC)
        Check-Equal $netInvestment ($capex - $da + $wcCashInvestment + $p.Other) "P$number operating reinvestment"

        $interest = $debt * $Drivers.dr[$i]
        $pretax = $ebit - $interest
        $grossTax = [math]::Max($taxFloor, $pretax * $taxRate)
        $shield = [math]::Min($remainingShield, [math]::Min($creditLimits[$i],
                 [math]::Min([math]::Max([decimal]0, $pretax * [decimal]0.16), $grossTax - $taxFloor)))
        $remainingShield -= $shield
        $tax = $grossTax - $shield
        $commonIncome = $pretax - $tax - $annualMinorityEarnings
        if ($number -eq 1) { $commonIncome -= $annualPreferredDividend }

        $netBorrowing = [decimal]0
        if ($Borrowing) {
            $netBorrowing = $leverage * $netInvestment
            if ($netBorrowing -gt 0) {
                $facilityRoom = [math]::Max([decimal]0, $debtCeiling - $debt)
                $coverageRoom = [math]::Max([decimal]0, ($ebit + $da) / ($coverageMinimum * $Drivers.dr[$i]) - $debt)
                $netBorrowing = [math]::Min($netBorrowing, [math]::Min($facilityRoom, $coverageRoom))
            }
        }
        $debt += $netBorrowing
        $ownerCash = $commonIncome + $da - $capex - $wcCashInvestment - $p.Other + $netBorrowing
        $equity = $previousEquity + $commonIncome - $ownerCash

        # Independently reconstruct the gross operating balance sheet.
        $inventory = $p.Revenue * $Drivers.inv[$i]
        $otherOperatingCurrent = [decimal]0.17 * $p.Revenue
        $currentObligations = $inventory + $otherOperatingCurrent - $endingWC
        $advances = $currentObligations * $Drivers.ad[$i]
        $fixedLiabs = $startingOtherLiabs + $sep.HeldLiab
        $assets = $liquidityFloor + $productive + $otherNet + $fixedLiabs + $inventory + $otherOperatingCurrent
        $balancingClaims = $fixedLiabs + $advances + ($currentObligations - $advances) + $debt + $equity
        Check-Equal $assets $balancingClaims "P$number gross balance sheet"
        Check-Equal $operatingAssetsLessLiabs ($debt+$equity) "P$number net balance sheet"

        $factor *= [decimal]1 + $DiscountRate
        $flowPV = $ownerCash / $factor
        $pv10 += $flowPV
        $previousWC = $endingWC
        $previousProductive = $productive
        $previousOtherNet = $otherNet
        $previousEquity = $equity
        [pscustomobject][ordered]@{
            Period=$number; Revenue=$p.Revenue; BCA=$p.BCA; BDS=$p.BDS; BGS=$p.BGS
            BcaOperating=$p.BcaOperating; BdsOperating=$p.BdsOperating; BgsOperating=$p.EBIT+$p.Corporate-$p.BcaOperating-$p.BdsOperating
            GovernmentServices=$p.GovernmentServices
            CivilServices=$p.CivilServices; EBIT=$ebit; Gross=$p.Gross; GA=$p.GA; RD=$p.RD
            Interest=$interest; Tax=$tax; TaxShield=$shield; NetIncome=$commonIncome
            NetInv=$netInvestment; WC=$endingWC; WCInvest=$wcCashInvestment
            Capex=$capex; DA=$da; OtherInv=$p.Other; Borrow=$netBorrowing
            OwnerCash=$ownerCash; PV=$flowPV; Assets=$assets; Claims=$balancingClaims
            Cap=$operatingAssetsLessLiabs; Debt=$debt; Equity=$equity
        }
    }
    $last = $rows[-1]
    $terminalGrowth = [decimal]1 + $growth
    $terminalNOPAT = $last.EBIT * $terminalGrowth * ([decimal]1 - $taxRate)
    $investment11 = $growth / $Drivers.R * $terminalNOPAT
    $borrow11 = [decimal]0
    if ($Borrowing) { $borrow11 = $leverage * $investment11 }
    $wc11 = $last.WC * $growth
    $other11 = $investment11 - ($last.Capex - $last.DA) * $terminalGrowth - $wc11
    if (-not $Freeze) { Check-Equal $other11 ($last.OtherInv * $terminalGrowth) 'P11 reinvestment' }

    $rateDebt = $Drivers.dr[9]
    $beforeInterest11 = $terminalNOPAT - $annualMinorityEarnings * $terminalGrowth - $investment11 + $borrow11
    $afterTaxInterest11 = $debt * $rateDebt * ([decimal]1 - $taxRate)
    $owner11 = $beforeInterest11 - $afterTaxInterest11
    $gordon = $owner11 / ($DiscountRate - $growth)
    # Independent terminal debt service PV at P10. With beginning principal D,
    # each future year adds B11 times the nominal growth factor raised to n-1.
    $interestPV = $rateDebt * ([decimal]1-$taxRate) * (
                  $debt / $DiscountRate + $borrow11 / ($DiscountRate * ($DiscountRate-$growth)))
    $coherentTV = $beforeInterest11 / ($DiscountRate - $growth) - $interestPV
    $bridge = $rateDebt * ([decimal]1-$taxRate) * ($borrow11 - $growth * $debt) /
              ($DiscountRate * ($DiscountRate-$growth))
    Check-Equal ($gordon-$bridge) $coherentTV 'Closed-form interest bridge'

    # Verify the closed form by discounting the actual annual debt roll.
    $iterated = [decimal]0
    $iterDebt = $debt
    $iterPVFactor = [decimal]1
    $iterGrowthFactor = [decimal]1
    for ($n = 1; $n -le 500; $n++) {
        $iterPVFactor *= [decimal]1 + $DiscountRate
        $iterated += ($beforeInterest11 * $iterGrowthFactor -
             $rateDebt * ([decimal]1-$taxRate) * $iterDebt) / $iterPVFactor
        $iterDebt += $borrow11 * $iterGrowthFactor
        $iterGrowthFactor *= $terminalGrowth
    }
    Check-Equal $iterated $coherentTV '500-year terminal recurrence' ([decimal]0.000001)
    $original = ($pv10 + $gordon / $factor + $excess) / $shares
    $corrected = ($pv10 + $coherentTV / $factor + $excess) / $shares
    [pscustomobject]@{
        Rows=$rows; Original=$original; Corrected=$corrected; PV10=$pv10; Discount10=$factor
        PVTerminal0=$gordon/$factor; PVTerminal1=$coherentTV/$factor
        TV0=$gordon; TV1=$coherentTV; TVAdjustment=$coherentTV-$gordon
        InterestPV=$interestPV; NOPAT11=$terminalNOPAT; Invest11=$investment11; Borrow11=$borrow11
        Owner11=$owner11; Other11=$other11; UnusedTaxShield=$remainingShield
        OpeningDebt11=$debt
        InterestChange12=$rateDebt*($debt+$borrow11)
        PriorInterestChange12=$rateDebt*$debt*$terminalGrowth
    }
}

$result = [ordered]@{}
$weightedOld = [decimal]0
$weightedNew = [decimal]0
foreach ($scenario in $driverSets.Keys) {
    $drivers = $driverSets[$scenario]
    $base = Evaluate-Path $drivers $rate $true $false
    $low = Evaluate-Path $drivers ($rate-[decimal]0.01) $true $false
    $high = Evaluate-Path $drivers ($rate+[decimal]0.01) $true $false
    $noBorrow = Evaluate-Path $drivers $rate $false $false
    $freeze = Evaluate-Path $drivers $rate $true $true
    $weightedOld += $drivers.p * [math]::Max([decimal]0,$base.Original)
    $weightedNew += $drivers.p * [math]::Max([decimal]0,$base.Corrected)
    $result[$scenario] = $base
    Write-Output ('{0} ORIGINAL {1:F8} CORRECTED {2:F8} CHANGE {3:F8}' -f $scenario,$base.Original,$base.Corrected,($base.Corrected-$base.Original))
    Write-Output ('{0} PV explicit {1:F6}; terminal PV old {2:F6}; terminal PV new {3:F6}; terminal cash {4:F6}; NOPAT {5:F6}; reinvest {6:F6}; borrow {7:F6}; TV adjustment {8:F6}' -f $scenario,$base.PV10,$base.PVTerminal0,$base.PVTerminal1,$base.Owner11,$base.NOPAT11,$base.Invest11,$base.Borrow11,$base.TVAdjustment)
    $correctedSensitivities = foreach ($sensitiveCase in @($low,$high,$noBorrow,$freeze)) {
        [math]::Max([decimal]0,$sensitiveCase.Corrected)
    }
    Write-Output ('{0} OLD SENS {1:F6} {2:F6} {3:F6} {4:F6}; NEW SENS {5:F6} {6:F6} {7:F6} {8:F6}' -f $scenario,$low.Original,$high.Original,$noBorrow.Original,$freeze.Original,$correctedSensitivities[0],$correctedSensitivities[1],$correctedSensitivities[2],$correctedSensitivities[3])
    Write-Output ('{0} P10 factor {1:F12}, P12 interest actual {2:F6}, P12 interest assumed {3:F6}' -f $scenario,$base.Discount10,$base.InterestChange12,$base.PriorInterestChange12)
    $first = $base.Rows[0]
    $sixth = $base.Rows[5]
    $end = $base.Rows[9]
    Write-Output ('{0} EBIT gain per revenue dollar P1 to P10 {1:F5}, P6 to P10 {2:F5}; BCA EBIT change last four {3:F6}; BDS EBIT change last four {4:F6}' -f $scenario,(($end.EBIT-$first.EBIT)/($end.Revenue-$first.Revenue)),(($end.EBIT-$sixth.EBIT)/($end.Revenue-$sixth.Revenue)),($end.BcaOperating-$sixth.BcaOperating),($end.BdsOperating-$sixth.BdsOperating))
    Write-Output ('{0} freeze P6 margin {1:P3}; capex {2:P3}; DA {3:P3}; WC {4:P3}; other P11 {5:F6}' -f $scenario,($sixth.EBIT/$sixth.Revenue),($sixth.Capex/$sixth.Revenue),($sixth.DA/$sixth.Revenue),($sixth.WC/$sixth.Revenue),$freeze.Other11)
    Write-Output ('{0} P1 reinvestment {1:F6}; borrowing {2:F6}; P1 income {3:F6}; P1 owner cash {4:F6}; P1 no-borrow owner cash {5:F6}' -f $scenario,$first.NetInv,$first.Borrow,$first.NetIncome,$first.OwnerCash,$noBorrow.Rows[0].OwnerCash)
    $p1OperatingCashLessCapex = $first.OwnerCash - $first.Borrow + $first.OtherInv +
                              $first.Revenue * $stockCostRate + $annualPreferredDividend + $annualMinorityEarnings
    Write-Output ('{0} P1 CFO minus capex proxy {1:F6}, capex {2:F6}, DA {3:F6}, WC investment {4:F6}, other {5:F6}' -f $scenario,$p1OperatingCashLessCapex,$first.Capex,$first.DA,$first.WCInvest,$first.OtherInv)
    Write-Output ('{0} P1 cash tax {1:F6}; P10 BGS EBIT {2:F6}; P10 EBITDA/interest {3:F6}; tax shields used {4:F6}' -f $scenario,$first.Tax,$end.BgsOperating,(($end.EBIT+$end.DA)/$end.Interest),($creditBudget-$base.UnusedTaxShield))
    $base.Rows | Select-Object Period, Revenue, EBIT, NetIncome, NetInv, Borrow, OwnerCash, PV, Assets, Claims | ConvertTo-Csv -NoTypeInformation | Write-Output
}

# Recover from the model's own Nov. 30 stub date under the same haircut grid.
# A balance for inventory vs advance timing is undisclosed. The midpoint
# assigns half of the net WC release to inventory and half to advances.
$sourceAssets = [decimal[]](($startingLiquidAssets+$elapsedCash),($sep.AR+$sep.Unbilled),$sep.Stock,
                 $sep.OtherCurrent,$sep.HeldAssets,$startingPlant,$startingOtherAssets)
$oldRecovery = Dot-Decimal $sourceAssets $distressRecoveries
$oldClaims = $sepLiabs + $distressFees
$released = -$elapsedWC
$updatedAssets = [decimal[]]$sourceAssets.Clone()
$updatedAssets[2] -= $distressInventoryFraction * $released
$updatedAssets[5] += $opening.Plant - $startingPlant
$updatedAssets[6] += $q4Inputs.OtherInvestment * $stubCashFlowFraction
$updatedRecovery = Dot-Decimal $updatedAssets $distressRecoveries
$updatedClaims = $oldClaims + ([decimal]1-$distressInventoryFraction) * $released
$distressDiscount = [decimal]1 + $rate
$distressDiscount *= [decimal]1 + $rate
$oldDistress = ($oldRecovery-$oldClaims) / $distressDiscount / $shares
$newDistress = ($updatedRecovery-$updatedClaims) / $distressDiscount / $shares
$weightedOld += $distressProbability * [math]::Max([decimal]0,$oldDistress)
$weightedNew += $distressProbability * [math]::Max([decimal]0,$newDistress)
Write-Output ('D original assets {0:F6}; claims {1:F6}; raw {2:F6}; corrected assets {3:F6}; claims {4:F6}; raw {5:F6}' -f $oldRecovery,$oldClaims,$oldDistress,$updatedRecovery,$updatedClaims,$newDistress)
$realizedAssetAdditions = ($opening.Plant - $startingPlant) * $distressRecoveries[5] + $q4Inputs.OtherInvestment * $stubCashFlowFraction * $distressRecoveries[6]
$residualAllAdvances = $oldRecovery + $realizedAssetAdditions - $oldClaims - $released
$residualAllInventory = $oldRecovery + $realizedAssetAdditions - $oldClaims - $released * $distressRecoveries[2]
Write-Output ('D raw under all-advance and all-inventory releases {0:F6} / {1:F6}' -f ($residualAllAdvances/$distressDiscount/$shares),($residualAllInventory/$distressDiscount/$shares))
Write-Output ('WEIGHTED original {0:F8}; corrected {1:F8}; change {2:F8}' -f $weightedOld,$weightedNew,($weightedNew-$weightedOld))

