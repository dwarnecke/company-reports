param([switch]$Full)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Oracle at 2026-11-30, USD billions and billions of NYSE common-equivalent shares.
# Inputs are sourced or carried from the model's stated assumptions. No model schedules are read.
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$rate = $treasury + $premium
$shares = [decimal]3.031501149 + [decimal]0.086206897 + [decimal]0.034 + [decimal]0.031238285
$weights = [ordered]@{ A = [decimal]0.30; B = [decimal]0.40; C = [decimal]0.15; D = [decimal]0.10; E = [decimal]0.05 }
$augDebt = [decimal]125.337 + [decimal]9.185
$augExcess = [decimal]37.077 + [decimal]2.400 - [decimal]6
$debtShare = $augDebt / ($augDebt + [decimal]67.196 - $augExcess)
$augWorking = [decimal]6 + [decimal]11.394 + [decimal]4.594 - [decimal]14.180 - [decimal]6.247 - [decimal]14.834 - [decimal]15.955
$fixedNet = [decimal]2.565 + [decimal]62.267 + [decimal]6.498 - [decimal]15.704 + [decimal]33.967 - [decimal]34.621
$augCapital = $augWorking + [decimal]127.845 + [decimal]3.027 + [decimal]11.625 + $fixedNet
$noteCoupon = [decimal]2 * [decimal]0.070 + [decimal]1.75 * [decimal]0.0745 + [decimal]2.25 * [decimal]0.0785 +
    [decimal]2.5 * [decimal]0.080 + [decimal]1.5 * [decimal]0.0865
$q2Working = [decimal]6 + [decimal]12.7 + [decimal]4.9 - [decimal]13.95 - [decimal]6.5 - [decimal]14.8 - [decimal]20
$q2Capex = [decimal]24.5 + [decimal]1.5 + [decimal]6.5 - [decimal]6.247
$q2NI = ([decimal]7 - [decimal]1.428 - $noteCoupon * 26 / 365 + [decimal]0.3) * [decimal]0.81 - [decimal]0.06 - [decimal]0.08125
$q2NewLeaseDebt = [decimal]1.5 - [decimal]0.2
$q2Owner = $q2NI + [decimal]3.85 + [decimal]0.176 - $q2Capex - ($q2Working - $augWorking) - [decimal]0.06 + $q2NewLeaseDebt
$q2SbcCashAdjustment = [decimal]1.127
$openingExcess = $augExcess + [decimal]9.878500051 + [decimal]9.9573225 - [decimal]0.030 + $q2Owner - [decimal]1.5157505745
$openingDebt = $augDebt + [decimal]10 + $q2NewLeaseDebt
$openingInterest = [decimal]1.428 * 4 + $noteCoupon + $q2NewLeaseDebt * [decimal]0.060
$fundedTaxRates = @(0.190,0.195,0.200,0.205,0.210,0.210,0.210,0.210,0.210,0.210)
$taxAttributes = @(0.22,0.22,0.16,0.12,0,0,0,0,0,0)
$acquiredAmort = @(0.700,0.657,0.601,0.480,0.280,0.112,0.021,0,0,0)
$preferredCash = @(0.325,0.325,0.08125,0,0,0,0,0,0,0)
$oldMaturities = @(9,6,7.25,9.75,6,8,8,8,8,8)
# May 2026 10-K Note 7 and August 10-Q liquidity. Each list alternates
# maturity principal and prior coupon. Use May effective rates for floating
# debt, and the August current reclassification as the term-principal proxy.
# Unspecified revolving short-term obligations roll at the opening coupon.
$legacyTranches = @(
    @(2.25,0.028,2.75,0.0325,4.6,0.0529),
    @(2,0.023,0.75,0.045,1.5,0.048,0.5,0.0443),
    @(3,0.0455,1.5,0.042,1.25,0.0615,0.5,0.0478),
    @(3.25,0.0295,0.75,0.0465,0.5,0.0325,3,0.0445),
    @(3.5,0.0495,3.25,0.02875),
    @(1.25,0.0525,3,0.048,2.25,0.0625),
    @(1.5,0.049,3,0.0535),
    @(1.75,0.043,1.75,0.047),
    @(1.25,0.039,1.75,0.055,4,0.052),
    @(5,0.057,1.25,0.0385)
)
$offeringTranches = @{ 3 = @(2,0.070); 5 = @(1.75,0.0745); 7 = @(2.25,0.0785) }

# Source values in FY26, FY25, FY24, quarter Aug 2026, quarter Aug 2025 order.
$reported = [ordered]@{
    Revenue = @(67.357,57.399,52.961,19.345,14.926)
    OperatingIncome = @(20.606,17.678,15.353,6.728,4.277)
    NetIncome = @(17.087,12.443,10.467,4.760,2.927)
    NetCommon = @(16.984,12.443,10.467,4.679,2.927)
    Depreciation = @(7.623,3.867,3.129,3.156,1.351)
    IntangibleAmort = @(1.671,2.307,3.010,0.202,0.420)
    CashCapex = @(55.663,21.215,6.866,28.499,8.502)
    SBC = @(4.811,4.674,3.974,1.127,1.124)
    ResearchAndDevelopment = @(10.272,9.860,8.915,2.401,2.491)
    CFO = @(31.977,20.821,18.673,23.103,8.140)
    ReceivablesCash = @(-2.190,-0.653,-0.965,-1.009,-0.245)
    PrepaidCash = @(2.179,0.266,0.542,0.114,0.059)
    APAndOtherCash = @(-0.240,-0.608,-0.594,-1.076,-0.334)
    OrdinaryDeferralsCash = @(0.050,0.154,0.656,3.997,2.550)
    TaxPayableCash = @(-0.256,-0.659,-0.127,0.546,-0.391)
    CustomerAdvancesCash = @(4.592,0,0,11.363,0)
    SecuritiesAndOtherPurchases = @(2.039,1.272,1.066,0.306,0.471)
    SecuritiesAndOtherProceeds = @(5.848,0.776,0.572,0.225,0.255)
    OCI = @(18.101,$null,$null,7.388,3.347)
    MinorityIncome = @(0.222,$null,$null,0.053,0.047)
}
$oracleBookCapital = @(140.703,102.334,85.447,81.850)
$microsoftDebtAndEquity = @(482.681,386.630)
$microsoftCash = @(76.843,94.565)
$microsoftEBIT = [decimal]155.237

# Offering order OCI, applications, support, licenses, hardware and services.
# Base driver definitions are shared in substance, but cash flows are independently computed.
$scenarios = [ordered]@{
 A = @{
    Rest27 = @(27,9.7,10.3,3.2,1.7,3); First28 = @(38.5,10.8,9.9,1.6,1.75,3.15)
    SplitCapex = @(43,56)
    Oci = @(0.60,0.39,0.23,0.16,0.12,0.09,0.065,0.048,0.038)
    Apps = @(0.15,0.15,0.14,0.125,0.105,0.085,0.067,0.052,0.041)
    Support = @(-0.02,-0.03,-0.045,-0.045,-0.04,-0.03,-0.02,-0.01,0)
    License = @(-0.03,-0.05,-0.055,-0.055,-0.045,-0.035,-0.025,-0.015,0)
    Hardware = @(0.06,0.065,0.05,0.05,0.04,0.034,0.032,0.031,0.030)
    Services = @(0.08,0.085,0.08,0.075,0.064,0.055,0.046,0.038,0.031)
    OciContribution = @(0.740,0.750,0.763,0.768,0.766,0.760); EndOci = 0.745; EndApps = 0.81; EndSupport = 0.94
    Capex = @(99,111,91,87,88,92); LeaseCapex = @(6,6,5,4,4,4)
    Rent = @(6.5,11,15.5,18,19.5,20.7); EndRent = 24.3
    LeaseAdd = @(22,41,53,29,12,12); EndLeaseAdd = 13
    Sales = @(0.078,0.069,0.061,0.057,0.054,0.052); EndSales = 0.050
    RD = @(0.090,0.081,0.074,0.068,0.065,0.064); EndRD = 0.061
    GA = @(0.016,0.0145,0.0135,0.013,0.0127,0.0125); EndGA = 0.012
    SBC = @(0.051,0.045,0.040,0.037,0.035,0.034); EndSBC = 0.032
    CashExit = @(0.25,0.20,0.15,0.10,0.10,0.10); EndExit = 0.10
    Advances = @(26,30,29,26,23,21); EndAdvanceRatio = 0.055
    Receive = 0.145; EndReceive = 0.135; Trade = 0.161; EndTrade = 0.150
    Tech = 0.003; DepRate = 0.155; FirstNewDebt = @(6,6,5)
    RefiRate = 0.067; NewRate = 0.070; LeverageCap = 3.5; g = 0.033; Return = 0.140
 }
 B = @{
    Rest27 = @(24,9.5,10.0,3.0,1.55,3); First28 = @(34,10.55,10.1,1.5,1.65,3.15)
    SplitCapex = @(42,49)
    Oci = @(0.51,0.32,0.20,0.125,0.09,0.066,0.055,0.042,0.032)
    Apps = @(0.115,0.109,0.101,0.090,0.079,0.065,0.053,0.043,0.034)
    Support = @(-0.016,-0.027,-0.034,-0.034,-0.029,-0.024,-0.017,-0.01,0)
    License = @(-0.03,-0.05,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.01)
    Hardware = @(0.045,0.045,0.044,0.04,0.035,0.03,0.03,0.03,0.028)
    Services = @(0.065,0.06,0.058,0.055,0.05,0.045,0.038,0.034,0.029)
    OciContribution = @(0.715,0.725,0.730,0.725,0.715,0.705); EndOci = 0.670; EndApps = 0.78; EndSupport = 0.93
    Capex = @(91,102,78,75,76,77); LeaseCapex = @(6,6,5,4,4,4)
    Rent = @(6.5,11,15.6,17.7,18.8,19.8); EndRent = 23
    LeaseAdd = @(22,40,51,27,10,10); EndLeaseAdd = 12
    Sales = @(0.078,0.069,0.061,0.056,0.052,0.049); EndSales = 0.045
    RD = @(0.092,0.082,0.073,0.066,0.062,0.059); EndRD = 0.055
    GA = @(0.016,0.015,0.014,0.013,0.0125,0.012); EndGA = 0.011
    SBC = @(0.051,0.044,0.038,0.034,0.031,0.029); EndSBC = 0.027
    CashExit = @(0.25,0.20,0.15,0.12,0.10,0.10); EndExit = 0.10
    Advances = @(25,27,25,22,20,18); EndAdvanceRatio = 0.050
    Receive = 0.150; EndReceive = 0.145; Trade = 0.161; EndTrade = 0.150
    Tech = 0.0025; DepRate = 0.155; FirstNewDebt = @(6,6,5)
    RefiRate = 0.074; NewRate = 0.077675; LeverageCap = 3.25; g = 0.028; Return = 0.115
 }
 C = @{
    Rest27 = @(20,9.4,10,2.9,1.55,3); First28 = @(24,10.3,9.95,1.4,1.6,3.1)
    SplitCapex = @(33,38)
    Oci = @(0.25,0.09,-0.09,0.02,0.085,0.074,0.055,0.04,0.03)
    Apps = @(0.097,0.095,0.087,0.077,0.066,0.057,0.045,0.037,0.030)
    Support = @(-0.02,-0.03,-0.035,-0.034,-0.029,-0.025,-0.02,-0.015,-0.01)
    License = @(-0.035,-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0)
    Hardware = @(0.035,0.025,0.005,0.015,0.025,0.025,0.025,0.024,0.024)
    Services = @(0.05,0.04,0.01,0.03,0.04,0.04,0.035,0.03,0.025)
    OciContribution = @(0.690,0.660,0.620,0.640,0.665,0.670); EndOci = 0.650; EndApps = 0.77; EndSupport = 0.93
    Capex = @(71,60,44,35,31,29); LeaseCapex = @(4,3,2,2,2,2)
    Rent = @(6.7,10.5,12.4,12.5,12.2,12); EndRent = 12.9
    LeaseAdd = @(22,26,30,15,4,4); EndLeaseAdd = 8
    Sales = @(0.083,0.079,0.077,0.075,0.072,0.070); EndSales = 0.065
    RD = @(0.105,0.098,0.096,0.093,0.089,0.085); EndRD = 0.077
    GA = @(0.019,0.019,0.019,0.0185,0.018,0.0175); EndGA = 0.017
    SBC = @(0.054,0.050,0.048,0.046,0.044,0.042); EndSBC = 0.039
    CashExit = @(0.5,2.5,4,2,1,0.4); EndExit = 0.12
    Advances = @(19,14,10,8,7,7); EndAdvanceRatio = 0.055
    Receive = 0.160; EndReceive = 0.150; Trade = 0.150; EndTrade = 0.142
    Tech = 0.0018; DepRate = 0.155; FirstNewDebt = @(4,3,2)
    RefiRate = 0.087; NewRate = 0.090; LeverageCap = 2.75; g = 0.024; Return = 0.105
 }
 D = @{
    Rest27 = @(23.5,9.3,9.8,2.8,1.55,3); First28 = @(31,10.1,9.6,1.35,1.55,3.05)
    SplitCapex = @(39,46)
    Oci = @(0.43,0.27,0.135,0.085,0.064,0.051,0.042,0.031,0.026)
    Apps = @(0.09,0.07,0.05,0.03,0.01,0,0.01,0.02,0.025)
    Support = @(-0.04,-0.08,-0.13,-0.14,-0.12,-0.09,-0.065,-0.045,-0.03)
    License = @(-0.08,-0.14,-0.18,-0.18,-0.15,-0.12,-0.08,-0.05,-0.03)
    Hardware = @(0.025,0.01,-0.02,-0.02,-0.01,0,0.01,0.02,0.022)
    Services = @(0.045,0.035,0.015,0,-0.015,-0.015,0,0.015,0.02)
    OciContribution = @(0.705,0.710,0.705,0.690,0.665,0.650); EndOci = 0.630; EndApps = 0.73; EndSupport = 0.88
    Capex = @(85,88,61,51,47,45); LeaseCapex = @(5,4,3,3,2,2)
    Rent = @(6.5,10.7,14.8,17,18,18.7); EndRent = 21.2
    LeaseAdd = @(22,38,47,22,8,8); EndLeaseAdd = 10
    Sales = @(0.083,0.078,0.074,0.073,0.073,0.073); EndSales = 0.070
    RD = @(0.103,0.097,0.093,0.091,0.091,0.089); EndRD = 0.086
    GA = @(0.018,0.0175,0.0175,0.0175,0.0175,0.0175); EndGA = 0.017
    SBC = @(0.054,0.050,0.047,0.045,0.045,0.044); EndSBC = 0.042
    CashExit = @(0.35,0.45,0.60,0.60,0.50,0.35); EndExit = 0.15
    Advances = @(24,26,24,21,18,15); EndAdvanceRatio = 0.045
    Receive = 0.156; EndReceive = 0.152; Trade = 0.157; EndTrade = 0.143
    Tech = 0.0035; DepRate = 0.155; FirstNewDebt = @(5,4,3)
    RefiRate = 0.081; NewRate = 0.085; LeverageCap = 2.75; g = 0.022; Return = $null
 }
}

function Add-Decimals($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}

function Interpolate([decimal]$from, [decimal]$to, [decimal]$part) {
    (1 - $part) * $from + $part * $to
}

function Reported-TTM($values) {
    [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
}

function Check-Tie([decimal]$left, [decimal]$right, [string]$label) {
    if ([math]::Abs($left - $right) -gt [decimal]0.000001) {
        throw "$label failed: $left versus $right"
    }
}

$test = [decimal]1
foreach ($year in 1..2) { $test *= [decimal]1.10 }
Check-Tie ([decimal]121 / $test) 100 'Decimal check'
Check-Tie (Add-Decimals $weights.Values) 1 'Probability check'
Check-Tie $augCapital ($augDebt + [decimal]67.196 - $augExcess) 'August recast'
$minorityRate = (Reported-TTM $reported.MinorityIncome) / ((Reported-TTM $reported.Revenue) - (Reported-TTM $reported.OCI))

function Get-RefinancingChange($s, [int]$period, [decimal]$openingPrincipal, [int]$revision) {
    $index = $period - 1
    $amount = [math]::Min($openingPrincipal, [decimal]$oldMaturities[$index])
    $change = $amount * ([decimal]$s.RefiRate - [decimal]0.045)
    if ($revision -ge 3) {
        $change = [decimal]0
        $tranches = $legacyTranches[$index]
        for ($i = 0; $i -lt $tranches.Count; $i += 2) {
            $change += [decimal]$tranches[$i] * ([decimal]$s.RefiRate - [decimal]$tranches[$i+1])
        }
    }
    if ($offeringTranches.ContainsKey($period) -and ($period -ne 7 -or $revision -ge 2)) {
        $tranche = $offeringTranches[$period]
        $change += [decimal]$tranche[0] * ([decimal]$s.RefiRate - [decimal]$tranche[1])
    }
    $change
}

function Measure-GoingConcern($s, [decimal]$discount, [int]$revision, [bool]$noBorrow, [bool]$freeze) {
    $revenue = @(for ($i = 0; $i -lt 6; $i++) { [decimal]$s.Rest27[$i] + [decimal]$s.First28[$i] })
    $growthDrivers = @($s.Oci,$s.Apps,$s.Support,$s.License,$s.Hardware,$s.Services)
    $growth = [decimal]$s.g
    $newReturn = [decimal]$s.Return
    $fadeReturn = $newReturn
    if ($null -eq $s.Return) {
        $newReturn = $discount
        $fadeReturn = $rate
    }

    $ppe = [decimal]127.845 + $q2Capex - [decimal]3.85
    $construction = [decimal]51
    $intangibles = [decimal]3.027 + [decimal]0.06 - [decimal]0.176
    $technologyStock = [decimal]0.06
    $dta = [decimal]11.625
    $creditCarry = [decimal]0
    $payable = [decimal]6.5
    $working = $q2Working
    $leases = [decimal]34.621 + [decimal]6 - ([decimal]1.4 - [decimal]34.621 * [decimal]0.05 / 4)
    $debt = $openingDebt
    $interest = $openingInterest
    $equity = $augCapital - $augDebt + $q2NI - $q2Owner - [decimal]10
    $openingCapital = $working + $ppe + $intangibles + $dta + $fixedNet
    Check-Tie $openingCapital ($debt + $equity) 'November recast'

    $factor = [decimal]1
    $explicitPV = [decimal]0
    $previousRevenue = [decimal]0
    $rows = @(foreach ($period in 1..10) {
        $index = $period - 1
        if ($period -gt 1) {
            for ($i = 0; $i -lt 6; $i++) {
                $revenue[$i] *= 1 + [decimal]$growthDrivers[$i][$period - 2]
            }
        }
        $sales = Add-Decimals $revenue
        $yearGrowth = if ($previousRevenue -gt 0) { $sales / $previousRevenue - 1 } else { [decimal]0 }
        $at = [math]::Min($index, 5)
        $fade = [math]::Max([decimal]0, ([decimal]$period - 6) / 4)
        $oci = $revenue[0] * (Interpolate $s.OciContribution[$at] $s.EndOci $fade)
        $apps = $revenue[1] * (Interpolate 0.78 $s.EndApps $fade)
        $support = $revenue[2] * (Interpolate 0.94 $s.EndSupport $fade)
        $licensed = $revenue[3] * [decimal]0.96
        $grossCash = $oci + $apps + $support + $licensed + $revenue[4] * [decimal]0.68 + $revenue[5] * [decimal]0.28
        $rent = Interpolate $s.Rent[$at] $s.EndRent $fade
        $salesExpense = $sales * (Interpolate $s.Sales[$at] $s.EndSales $fade)
        $research = $sales * (Interpolate $s.RD[$at] $s.EndRD $fade)
        $admin = $sales * (Interpolate $s.GA[$at] $s.EndGA $fade)
        $sbc = $sales * (Interpolate $s.SBC[$at] $s.EndSBC $fade)
        $exitCost = Interpolate $s.CashExit[$at] $s.EndExit $fade
        $beforeDep = $grossCash - $rent - $salesExpense - $research - $admin - $sbc - $exitCost

        $taxRate = [decimal]$fundedTaxRates[$index]
        $tech = [decimal]$s.Tech * $sales
        $amort = [math]::Min($intangibles, [decimal]$acquiredAmort[$index] + [decimal]0.16 * $technologyStock)
        $capexFunding = [decimal]$s.Capex[$at] + [decimal]$s.LeaseCapex[$at]
        $receivables = $sales * (Interpolate $s.Receive $s.EndReceive $fade)
        $trade = $sales * (Interpolate $s.Trade $s.EndTrade $fade)
        $normalDeferral = [decimal]0.36 * ($revenue[1] + $revenue[2]) + [decimal]0.035 * $revenue[0] +
            [decimal]0.05 * ($revenue[3] + $revenue[4] + $revenue[5])
        $advances = Interpolate $s.Advances[$at] ([decimal]$s.EndAdvanceRatio * $sales) $fade
        $workingBeforeCapexPayable = [decimal]0.12 * $sales + $receivables - $trade - $normalDeferral - $advances

        if ($period -gt 6 -and -not $freeze) {
            # Solve the linear fade for funded additions; depreciation and capex accrual both depend on additions.
            $depRate = [decimal]$s.DepRate
            $depIntercept = $depRate * ($ppe - $construction + [decimal]0.5 * ([decimal]0.45 * $construction - [decimal]0.55 * $payable)) + $amort
            $depSlope = $depRate * [decimal]0.5 * [decimal]0.55 * [decimal]1.07
            $afterTaxInvestmentRate = ($growth / $fadeReturn) * (1 - $taxRate)
            $constant = $depIntercept * (1 - $afterTaxInvestmentRate) + $afterTaxInvestmentRate * $beforeDep -
                ($workingBeforeCapexPayable - $payable - $working) - $tech
            $capexFunding = ((1 - $fade) * $heldFunding * $sales + $fade * $constant) /
                (1 - $fade * $depSlope * (1 - $afterTaxInvestmentRate))
        }
        $newPayable = [decimal]0.07 * $capexFunding
        $capex = $capexFunding + $newPayable - $payable
        $placed = [decimal]0.45 * $construction + [decimal]0.55 * $capex
        $propertyDep = [decimal]$s.DepRate * ($ppe - $construction + [decimal]0.5 * $placed)
        $da = $propertyDep + $amort
        $newWorking = $workingBeforeCapexPayable - $newPayable
        $ebit = $beforeDep - $da
        if ($freeze -and $period -gt 6) {
            $capex = $heldCapex * $sales
            $capexFunding = ($capex + $payable) / [decimal]1.07
            $newPayable = [decimal]0.07 * $capexFunding
            $placed = [decimal]0.45 * $construction + [decimal]0.55 * $capex
            $da = $heldDA * $sales
            $propertyDep = $da - $amort
            $newWorking = $heldWorking * $sales
            $ebit = $heldMargin * $sales
        }
        $gross = $ebit + $salesExpense + $research + $admin + $sbc + $exitCost + $amort
        $ebitAfterInterest = $ebit - $interest
        $tax = [math]::Max([decimal]0, $ebitAfterInterest) * $taxRate
        $creditCarry += [decimal]$taxAttributes[$index]
        $credit = [math]::Min($tax, [math]::Min($dta, $creditCarry))
        $creditCarry -= $credit
        $dta -= $credit

        $minority = [decimal]0.0025 * $sales
        if ($revision -ge 4) { $minority = $minorityRate * ($sales - $revenue[0]) }
        $ni = $ebitAfterInterest - $tax - $minority - [decimal]$preferredCash[$index]
        $other = $tech - $credit
        $workingInvestment = $newWorking - $working
        $netInvestment = $capex - $da + $workingInvestment + $other
        $borrowing = $debtShare * $netInvestment
        if ($borrowing -gt 0) {
            $ceiling = [math]::Max([decimal]0, [decimal]$s.LeverageCap * ($ebit + $da) - $debt)
            if ($period -le 3) { $ceiling = [decimal]$s.FirstNewDebt[$index] }
            $borrowing = [math]::Min($borrowing, $ceiling)
        } else { $borrowing = [math]::Max(-$debt, $borrowing) }
        if ($noBorrow) { $borrowing = [decimal]0 }

        $borrowRate = [decimal]$s.NewRate
        if ($borrowing -lt 0) { $borrowRate = $interest / $debt }
        $refinancing = Get-RefinancingChange $s $period $debt $revision
        $closingInterest = [math]::Max([decimal]0, $interest + $refinancing + $borrowing * $borrowRate)

        $ownerCash = $ni + $da - $capex - $workingInvestment - $other + $borrowing
        Check-Tie $ownerCash ($ni - $netInvestment + $borrowing) "P$period cash flow"
        $equity += $ni - $ownerCash
        $ppe += $capex - $propertyDep
        $construction += $capex - $placed
        $intangibles += $tech - $amort
        $technologyStock = [math]::Max([decimal]0, $technologyStock * [decimal]0.84 + $tech)
        $leases = $leases * [decimal]1.05 + (Interpolate $s.LeaseAdd[$at] $s.EndLeaseAdd $fade) - $rent
        $working = $newWorking
        $payable = $newPayable
        $debt += $borrowing
        $capital = $working + $ppe + $intangibles + $dta + $fixedNet
        $balance = $capital - $debt - $equity
        Check-Tie $balance 0 "P$period balance sheet"
        if ($construction -lt 0 -or $ppe -lt $construction -or $intangibles -lt 0 -or $leases -lt 0) {
            throw "P$period invalid balance sheet carrying value"
        }
        if ($period -eq 6) {
            $heldFunding = $capexFunding / $sales
            $heldCapex = $capex / $sales
            $heldDA = $da / $sales
            $heldWorking = $working / $sales
            $heldMargin = $ebit / $sales
        }
        if ($period -eq 10 -and -not $freeze) {
            Check-Tie $netInvestment (($growth / $fadeReturn) * $ebit * (1 - $taxRate)) 'P10 convergence'
        }
        $factor *= 1 + $discount
        $explicitPV += $ownerCash / $factor
        [pscustomobject]@{
            Period = $period; Revenue = $sales; Growth = $yearGrowth; OCI = $revenue[0]; Apps = $revenue[1]; Support = $revenue[2]
            License = $revenue[3]; Hardware = $revenue[4]; Services = $revenue[5]; LegacyContribution = $apps + $support + $licensed
            Gross = $gross; SalesExpense = $salesExpense; Research = $research; Admin = $admin; SBC = $sbc
            Rent = $rent; EBIT = $ebit; Margin = $ebit / $sales; Interest = $interest; Tax = $tax
            Minority = $minority; NI = $ni; DA = $da; Capex = $capex; WC = $workingInvestment
            Other = $other; Investment = $netInvestment; Borrow = $borrowing; Owner = $ownerCash; PV = $ownerCash / $factor
            Debt = $debt; Capital = $capital; Equity = $equity; Balance = $balance; WCStockRatio = $working / $sales
        }
        $interest = $closingInterest
        $previousRevenue = $sales
    })

    $ending = $rows[-1]
    if ([math]::Abs($ending.Growth - $growth) -gt [decimal]0.02) { throw 'P10 growth did not converge' }
    $terminalRevenue = $ending.Revenue * (1 + $growth)
    $terminalEBIT = $ending.EBIT * (1 + $growth)
    $terminalNOPAT = $terminalEBIT * [decimal]0.79
    $terminalMinority = $ending.Minority * (1 + $growth)
    $terminalNI = $terminalNOPAT - $interest * [decimal]0.79 - $terminalMinority
    $netTerminal = ($growth / $newReturn) * $terminalNOPAT
    if ($freeze -and $revision -lt 5) {
        $netTerminal = ($heldCapex - $heldDA + [decimal]$s.Tech) * $terminalRevenue +
            $heldWorking * ($terminalRevenue - $ending.Revenue)
    }
    $terminalBorrow = $debtShare * $netTerminal
    if ($noBorrow) { $terminalBorrow = [decimal]0 }
    $terminalOwner = $terminalNI - $netTerminal + $terminalBorrow
    $terminalValue = $terminalOwner / ($discount - $growth)
    $terminalPV = $terminalValue / $factor
    $excess = $openingExcess
    if ($revision -ge 1) { $excess += $q2SbcCashAdjustment }
    $raw = ($explicitPV + $terminalPV + $excess) / $shares
    [pscustomobject]@{
        Floor = [math]::Max([decimal]0, $raw); Raw = $raw; Rows = $rows; ExplicitPV = $explicitPV; TerminalPV = $terminalPV
        TerminalValue = $terminalValue; TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEBIT; TerminalInterest = $interest
        TerminalNOPAT = $terminalNOPAT; TerminalNI = $terminalNI; TerminalInvestment = $netTerminal; TerminalBorrow = $terminalBorrow
        TerminalOwner = $terminalOwner; Factor = $factor; Return = $newReturn; ReinvestmentShare = $growth / $newReturn
    }
}

function Measure-Distress([decimal]$discount, [int]$revision, [bool]$noBorrow) {
    $estate = [decimal]10.5 / ($discount - [decimal]0.015) + [decimal]16 + [decimal]8
    $claims = $openingDebt + [decimal]25 + [decimal]5 + [decimal]5
    if (-not $noBorrow -or $revision -lt 6) { $claims += [decimal]9 }
    $factor = [decimal]1
    foreach ($year in 1..3) { $factor *= 1 + $discount }
    $raw = ($estate - $claims) / $factor / $shares
    [pscustomobject]@{ Estate = $estate; Claims = $claims; Raw = $raw; Floor = [math]::Max([decimal]0, $raw) }
}

'Decimal check: 121 divided by two successive 1.10 factors = 100; probabilities = 1.'
'Rate={0} Shares={1} L={2:F10} OldExcess={3:F9} NewExcess={4:F9} Q2Owner={5:F9} AugustCapital={6:F3} MinorityRate={7:P6}' -f $rate,$shares,$debtShare,$openingExcess,($openingExcess + $q2SbcCashAdjustment),$q2Owner,$augCapital,$minorityRate
foreach ($key in $reported.Keys) {
    if ($key -eq 'OCI' -or $key -eq 'MinorityIncome') { continue }
    $series = $reported[$key]
    '{0} TTM={1:F3} FY26={2:F3} FY25={3:F3} FY24={4:F3}' -f $key,(Reported-TTM $series),$series[0],$series[1],$series[2]
}
$ttmCFO = Reported-TTM $reported.CFO
$ttmCapex = Reported-TTM $reported.CashCapex
$ttmAdvance = Reported-TTM $reported.CustomerAdvancesCash
$ttmDA = (Reported-TTM $reported.Depreciation) + (Reported-TTM $reported.IntangibleAmort)
$ttmWC = -(Add-Decimals @(foreach ($key in @('ReceivablesCash','PrepaidCash','APAndOtherCash','OrdinaryDeferralsCash')) { Reported-TTM $reported[$key] }))
$ttmAllWC = $ttmWC - (Reported-TTM $reported.TaxPayableCash) - $ttmAdvance
'TTM D&A={0:F3} ordinary WC investment={1:F3} all-in WC investment={2:F3} CFO-less-capex={3:F3} excl advances={4:F3} OCI={5:F3}' -f $ttmDA,$ttmWC,$ttmAllWC,($ttmCFO-$ttmCapex),($ttmCFO-$ttmCapex-$ttmAdvance),(Reported-TTM $reported.OCI)
foreach ($i in 0..2) {
    $averageCapital = ([decimal]$oracleBookCapital[$i] + [decimal]$oracleBookCapital[$i+1]) / 2
    'Oracle FY{0} avg capital={1:F4} normalized book ROIC={2:P4}' -f (2026-$i),$averageCapital,([decimal]$reported.OperatingIncome[$i] * [decimal]0.79 / $averageCapital)
}
$microsoftAverage = ((Add-Decimals $microsoftDebtAndEquity) - (Add-Decimals $microsoftCash)) / 2
'Microsoft FY2026 avg capital={0:F4} normalized book ROIC={1:P4}' -f $microsoftAverage,($microsoftEBIT * [decimal]0.79 / $microsoftAverage)
foreach ($p in 1..10) {
    $tranches = $legacyTranches[$p-1]
    $face = [decimal]0
    $coupon = [decimal]0
    for ($i = 0; $i -lt $tranches.Count; $i += 2) {
        $face += [decimal]$tranches[$i]
        $coupon += [decimal]$tranches[$i] * [decimal]$tranches[$i+1]
    }
    'Legacy P{0} face={1:F3} annual coupon={2:F6}' -f $p,$face,$coupon
}

$previous = $null
foreach ($revision in 0..6) {
    $current = [ordered]@{}
    foreach ($id in $scenarios.Keys) { $current[$id] = Measure-GoingConcern $scenarios[$id] $rate $revision $false $false }
    $current['E'] = Measure-Distress $rate $revision $false
    $weighted = Add-Decimals @(foreach ($id in $current.Keys) { $weights[$id] * $current[$id].Floor })
    $delta = if ($null -eq $previous) { [decimal]0 } else { $weighted - $previous }
    'Revision {0} weighted={1:F9} delta={2:+0.000000000;-0.000000000;0.000000000}' -f $revision,$weighted,$delta
    foreach ($id in $current.Keys) {
        '    {0} floor={1:F9} raw={2:F9}' -f $id,$current[$id].Floor,$current[$id].Raw
    }
    $previous = $weighted
}
foreach ($id in $scenarios.Keys) {
    $s = $scenarios[$id]
    $base = $current[$id]
    $low = Measure-GoingConcern $s ($rate - [decimal]0.01) 6 $false $false
    $high = Measure-GoingConcern $s ($rate + [decimal]0.01) 6 $false $false
    $unfunded = Measure-GoingConcern $s $rate 6 $true $false
    $frozen = Measure-GoingConcern $s $rate 6 $false $true
    $originalFreeze = Measure-GoingConcern $s $rate 0 $false $true
    $intermediateFreeze = Measure-GoingConcern $s $rate 4 $false $true
    'CASE {0} P1={1:F3} P6={2:F3} P10={3:F3} P10grow={4:P4} P10Margin={5:P4} P10Capex={6:P4} P10DA={7:P4} P10WC={8:P4} P10LegacyContrib={9:F3} P10Gross={10:F3}' -f $id,$base.Rows[0].Revenue,$base.Rows[5].Revenue,$base.Rows[-1].Revenue,$base.Rows[-1].Growth,$base.Rows[-1].Margin,($base.Rows[-1].Capex/$base.Rows[-1].Revenue),($base.Rows[-1].DA/$base.Rows[-1].Revenue),$base.Rows[-1].WCStockRatio,$base.Rows[-1].LegacyContribution,$base.Rows[-1].Gross
    $early = $base.Rows[0]
    $preFade = $base.Rows[5]
    $end = $base.Rows[-1]
    'Operating FY27={0:F3} capexFY27={1:F3} P6margin={2:P4} P6capex={3:P4} P6DA={4:P4} P6WC={5:P4} P1-to-P6 incr EBIT={6:P4} P6-to-P10 incr EBIT={7:P4} P1-P3 Owner={8:F3}' -f (
        [decimal]19.345 + [decimal]21.3 + (Add-Decimals $s.Rest27)),([decimal]28.499 + [decimal]24.5 + [decimal]$s.SplitCapex[0]),
        $preFade.Margin,($preFade.Capex/$preFade.Revenue),($preFade.DA/$preFade.Revenue),$preFade.WCStockRatio,
        (($preFade.EBIT-$early.EBIT)/($preFade.Revenue-$early.Revenue)),(($end.EBIT-$preFade.EBIT)/($end.Revenue-$preFade.Revenue)),
        (Add-Decimals @($base.Rows[0].Owner,$base.Rows[1].Owner,$base.Rows[2].Owner))
    'P11 Rev={0:F3} EBIT={1:F3} Int={2:F3} NOPAT={3:F3} NI={4:F3} Inv={5:F3} Borrow={6:F3} Owner={7:F3} TV={8:F3} PVTV={9:F3} Explicit={10:F3} Factor={11:F8}' -f $base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalInterest,$base.TerminalNOPAT,$base.TerminalNI,$base.TerminalInvestment,$base.TerminalBorrow,$base.TerminalOwner,$base.TerminalValue,$base.TerminalPV,$base.ExplicitPV,$base.Factor
    'Sens {0} low={1:F6} high={2:F6} noBorrow={3:F6} frozen={4:F6}; raw={5:F6}/{6:F6}/{7:F6}/{8:F6}; frozenInvestment={9:F6} oldFrozenInvestment={10:F6}, freezeOld={11:F6}, rawFreezeBeforeR5={12:F6}; p10Debt={13:F6}' -f $id,$low.Floor,$high.Floor,$unfunded.Floor,$frozen.Floor,$low.Raw,$high.Raw,$unfunded.Raw,$frozen.Raw,$frozen.TerminalInvestment,$originalFreeze.TerminalInvestment,$originalFreeze.Floor,$intermediateFreeze.Raw,$base.Rows[-1].Debt
    if ($Full) {
        $base.Rows | ConvertTo-Csv -NoTypeInformation
    } else {
        $columns = @('Period','Revenue','Gross','SalesExpense','Research','Admin','SBC','EBIT','NI','DA','Capex','WC','Other','Borrow','Owner','PV','Capital','Debt','Equity','Balance')
        $columns -join '|'
        foreach ($row in $base.Rows) { ($columns | ForEach-Object { '{0:F4}' -f $row.$_ }) -join '|' }
    }
}
$oldStress = Measure-Distress $rate 0 $true
$newStress = Measure-Distress $rate 6 $true
$lowStress = Measure-Distress ($rate - [decimal]0.01) 6 $false
$highStress = Measure-Distress ($rate + [decimal]0.01) 6 $false
'Stress estate={0:F6} claims={1:F6} noBorrowClaims={2:F6} noBorrowRawOld={3:F6} noBorrowRawNew={4:F6} lowRaw={5:F6} highRaw={6:F6}' -f $current['E'].Estate,$current['E'].Claims,$newStress.Claims,$oldStress.Raw,$newStress.Raw,$lowStress.Raw,$highStress.Raw
