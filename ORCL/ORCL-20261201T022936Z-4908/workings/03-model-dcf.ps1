param([switch]$Full)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions, billions of shares, rates as fractions. Inputs are as of Nov. 30, 2026.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$rate = $treasury + $premium
$shares = [decimal]3.182946331
$weights = [ordered]@{ A = [decimal]0.30; B = [decimal]0.40; C = [decimal]0.15; D = [decimal]0.10; E = [decimal]0.05 }

# August 2026 10-Q balance sheet and notes. Capex payables are included in AP.
$aug = @{
    Liquid = [decimal]37.077; Investments = [decimal]2.400; MinCash = [decimal]6
    AR = [decimal]11.394; Prepaid = [decimal]4.594; Restricted = [decimal]2.565
    PPE = [decimal]127.845; CIP = [decimal]48.546; ROU = [decimal]33.967
    Goodwill = [decimal]62.267; Intangibles = [decimal]3.027; DTA = [decimal]11.625
    OtherAssets = [decimal]6.498; Trade = [decimal]14.180; CapPay = [decimal]6.247
    Deferred = [decimal]14.834; Advances = [decimal]15.955; OpLease = [decimal]34.621
    OtherLiabs = [decimal]15.704; Debt = [decimal]134.522; BookEquity = [decimal]67.196
}
$augExcess = $aug.Liquid - $aug.MinCash + $aug.Investments
$L = $aug.Debt / ($aug.Debt + $aug.BookEquity - $augExcess)
$novEquityCash = [decimal]9.878500051
$novDebtCash = [decimal]9.9573225
$novDebt = [decimal]10
$novCoupon = [decimal]0.77675
$dealExpenses = [decimal]0.030
$legacyInterest = [decimal]1.428 * [decimal]4
$openingPrefBook = [decimal]4.954
$preferred = @([decimal]0.325, [decimal]0.325, [decimal]0.08125, 0, 0, 0, 0, 0, 0, 0)

# Offering order throughout: OCI, cloud applications, software support, licenses, hardware, services.
$q1Revenue = @(7.388, 4.219, 4.895, 0.655, 0.774, 1.414)
$q2Revenue = @(9.10, 4.30, 4.92, 0.78, 0.79, 1.41)
$q2 = @{
    EBIT = [decimal]7.0; PropertyDep = [decimal]3.85; IntangAmort = [decimal]0.176
    CashCapex = [decimal]24.5; LeaseCapex = [decimal]1.5; LeasePrincipal = [decimal]0.2
    RRInterest = [decimal]0.3; OtherTech = [decimal]0.06; Minority = [decimal]0.06
    TaxRate = [decimal]0.19; PrefDiv = [decimal]0.08125; CommonDiv = [decimal]1.5157505745
    AR = [decimal]12.7; Prepaid = [decimal]4.9; Trade = [decimal]13.95
    CapPay = [decimal]6.5; Deferred = [decimal]14.8; Advances = [decimal]20
    CIP = [decimal]51; NewOpLeasePV = [decimal]6; OpRent = [decimal]1.4
}
$cashReserve = [decimal]0.07
$opLeaseDiscount = [decimal]0.05
$oldRefiCoupon = [decimal]0.045
# Remainder of near-term borrowing schedule translated to Nov.-ended periods, then normalized maturities.
$refi = @(9.0, 6.0, 7.25, 9.75, 6.0, 8, 8, 8, 8, 8)
$prefConversionPeriod = 3
$cashTaxRate = @(0.190,0.195,0.200,0.205,0.210,0.210,0.210,0.210,0.210,0.210)
$taxAttributeUse = @(0.22,0.22,0.16,0.12,0,0,0,0,0,0)
$legacyAmort = @(0.700,0.657,0.601,0.480,0.280,0.112,0.021,0,0,0)
$prefCashToCommon = [decimal]0
$preFade = 6
$federalTaxRate = [decimal]0.21
$cashCostRatios = @(0.78,0.94,0.96,0.68,0.28)
$nonControllingRate = [decimal]0.0025
# Microsoft's FY26 10-K historical book-capital comparison. Amounts are USD billions.
$peerEbit = [decimal]155.237
$peerDebt = @(40.294,43.151)
$peerEquity = @(442.387,343.479)
$peerCash = @(76.843,94.565)

# Three financing sources affect cash differently: equipment financing in borrowings,
# customer advances in working capital, and customer-owned equipment outside owned capex.
# Growth arrays run P2-P10. Other first-six arrays run P1-P6. Terminal is the P10 target.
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

$recovery = @{
    Period = 3; LegacyCash = [decimal]10.5; LegacyGrowth = [decimal]0.015
    Equipment = [decimal]16; CashInvestments = [decimal]8
    StressDraw = [decimal]9; LeaseClaims = [decimal]25; OtherSenior = [decimal]5; Preferred = [decimal]5
}

function Limit-Min([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Limit-Max([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Sum-Decimal($items) {
    $sum = [decimal]0
    foreach ($item in $items) { $sum += [decimal]$item }
    $sum
}
function Fade([decimal]$start, [decimal]$end, [decimal]$progress) { $start + ($end - $start) * $progress }
function Measure-OperatingWC($b) {
    $b.MinCash + $b.AR + $b.Prepaid - $b.Trade - $b.CapPay - $b.Deferred - $b.Advances
}
function Measure-Capital($b) {
    (Measure-OperatingWC $b) + $b.Restricted + $b.PPE + $b.ROU + $b.Goodwill +
        $b.Intangibles + $b.DTA + $b.OtherAssets - $b.OpLease - $b.OtherLiabs
}
function Measure-BalanceError($b) {
    (Measure-Capital $b) - $b.Debt - $b.BookEquity
}

$check = [decimal]1
foreach ($i in 1..2) { $check *= [decimal]1.10 }
if ([decimal]121 / $check -ne [decimal]100) { throw 'Decimal factor check failed.' }
if ((Sum-Decimal $weights.Values) -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$aug.BookEquity -= $augExcess
if ([math]::Abs([decimal](Measure-BalanceError $aug)) -gt [decimal]0.000001) { throw 'August recast does not tie.' }

# No September-November actuals were filed. Cash before the valuation date is estimated once.
$b0 = $aug.Clone()
foreach ($key in @('AR','Prepaid','Trade','CapPay','Deferred','Advances','CIP')) { $b0[$key] = $q2[$key] }
$q2Capex = $q2.CashCapex + $q2.LeaseCapex + $b0.CapPay - $aug.CapPay
$q2DA = $q2.PropertyDep + $q2.IntangAmort
$q2WC = (Measure-OperatingWC $b0) - (Measure-OperatingWC $aug)
$q2LeasePrincipal = $q2.OpRent - $aug.OpLease * $opLeaseDiscount / [decimal]4
$b0.OpLease += $q2.NewOpLeasePV - $q2LeasePrincipal
$b0.ROU += $q2.NewOpLeasePV - $q2LeasePrincipal
$b0.PPE += $q2Capex - $q2.PropertyDep
$b0.Intangibles += $q2.OtherTech - $q2.IntangAmort
$q2Interest = [decimal]1.428 + $novCoupon * [decimal]26 / [decimal]365
$q2PBT = $q2.EBIT - $q2Interest + $q2.RRInterest
$q2Net = $q2PBT * ([decimal]1 - $q2.TaxRate) - $q2.Minority - $q2.PrefDiv
$q2NewLeaseDebt = $q2.LeaseCapex - $q2.LeasePrincipal
$q2Owner = $q2Net + $q2DA - $q2Capex - $q2WC - $q2.OtherTech + $q2NewLeaseDebt
$excessAssets = $augExcess + $novEquityCash + $novDebtCash - $dealExpenses + $q2Owner - $q2.CommonDiv
$b0.Debt += $novDebt + $q2NewLeaseDebt
$b0.InterestRunRate = $legacyInterest + $novCoupon + $q2NewLeaseDebt * [decimal]0.060
$b0.PrefBook = $openingPrefBook
$b0.BookEquity = $aug.BookEquity + $q2Net - $q2Owner - $novDebt
if ([math]::Abs([decimal](Measure-BalanceError $b0)) -gt [decimal]0.000001) { throw 'November bridge does not tie.' }

function Invoke-Scenario($s, [decimal]$discount, [bool]$noBorrow, [bool]$freeze) {
    $b = $b0.Clone()
    $rev = foreach ($i in 0..5) { [decimal]$s.Rest27[$i] + [decimal]$s.First28[$i] }
    $prevRevenue = [decimal]0
    $g = [decimal]$s.g
    $R = if ($null -eq $s.Return) { $discount } else { [decimal]$s.Return }
    $baseReturn = if ($null -eq $s.Return) { $rate } else { [decimal]$s.Return }
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $rows = foreach ($p in 1..10) {
        $i = $p - 1
        if ($p -gt 1) {
            $growths = @($s.Oci[$i-1],$s.Apps[$i-1],$s.Support[$i-1],$s.License[$i-1],$s.Hardware[$i-1],$s.Services[$i-1])
            for ($j = 0; $j -lt $rev.Count; $j++) { $rev[$j] *= [decimal]1 + [decimal]$growths[$j] }
        }
        $total = Sum-Decimal $rev
        $progress = Limit-Max 0 (([decimal]$p - [decimal]$preFade) / [decimal](10 - $preFade))
        $t = Limit-Min $i ($preFade - 1)
        $ociGM = Fade $s.OciContribution[$t] $s.EndOci $progress
        $appsGM = Fade $cashCostRatios[0] $s.EndApps $progress
        $supportGM = Fade $cashCostRatios[1] $s.EndSupport $progress
        $sales = $total * (Fade $s.Sales[$t] $s.EndSales $progress)
        $rd = $total * (Fade $s.RD[$t] $s.EndRD $progress)
        $ga = $total * (Fade $s.GA[$t] $s.EndGA $progress)
        $sbc = $total * (Fade $s.SBC[$t] $s.EndSBC $progress)
        $exit = Fade $s.CashExit[$t] $s.EndExit $progress
        $rent = Fade $s.Rent[$t] $s.EndRent $progress

        $cashContribution = $rev[0] * $ociGM + $rev[1] * $appsGM + $rev[2] * $supportGM
        for ($j = 3; $j -lt $rev.Count; $j++) { $cashContribution += $rev[$j] * [decimal]$cashCostRatios[$j-1] }
        $grossBeforeDep = $cashContribution - $rent
        $tech = [decimal]$s.Tech * $total
        $intangAmort = Limit-Min $b.Intangibles ([decimal]$legacyAmort[$i] + [decimal]0.16 * $b.NewTechStock)
        $creditTarget = $b.DeferredCredit + [decimal]$taxAttributeUse[$i]
        $other = $tech
        $n = $b.Clone()
        $n.MinCash = $cashReserve * $total
        $n.AR = $total * (Fade $s.Receive $s.EndReceive $progress)
        $n.Prepaid = [decimal]0.050 * $total
        $n.Trade = $total * (Fade $s.Trade $s.EndTrade $progress)
        $n.Deferred = [decimal]0.36 * ($rev[1] + $rev[2]) + [decimal]0.035 * $rev[0] +
            [decimal]0.05 * ($rev[3] + $rev[4] + $rev[5])
        $n.Advances = if ($p -le $preFade) { [decimal]$s.Advances[$i] } else {
            Fade $s.Advances[$preFade-1] ($total * [decimal]$s.EndAdvanceRatio) $progress
        }

        # Work from effective capex before the capex-payable accrual. In sustainable years
        # its target equals depreciation plus required net investment less ordinary WC and other.
        $n.CapPay = $b.CapPay
        $wcNoPayable = (Measure-OperatingWC $n) - (Measure-OperatingWC $b)
        $fundedCapex = [decimal]$s.Capex[$t] + [decimal]$s.LeaseCapex[$t]
        if ($p -gt $preFade) { $fundedCapex = $held.FundedCapexRatio * $total }
        $depRate = [decimal]$s.DepRate
        $preDAEBIT = $grossBeforeDep - $sales - $rd - $ga - $sbc - $exit
        $taxRate = [decimal]$cashTaxRate[$i]

        if ($p -gt $preFade -and -not $freeze) {
            # Solve capex = D&A + (g/R)*NOPAT - ordinary WC - other at the fade target.
            # Depreciation uses opening placed assets plus half the year's placements.
            # Iterate through the effect of additions on depreciation and NOPAT.
            for ($iteration = 0; $iteration -lt 18; $iteration++) {
                $newCapPay = [decimal]0.07 * $fundedCapex
                $economicCapex = $fundedCapex + $newCapPay - $b.CapPay
                $placed = [decimal]0.45 * $b.CIP + [decimal]0.55 * $economicCapex
                $da = $depRate * ($b.PPE - $b.CIP + [decimal]0.5 * $placed) + $intangAmort
                $nopat = ($preDAEBIT - $da) * ([decimal]1 - $taxRate)
                $steadyCapex = $da + ($g / $baseReturn) * $nopat - $wcNoPayable - $other
                $fundedCapex = Fade ($held.FundedCapexRatio * $total) $steadyCapex $progress
            }
        }
        $n.CapPay = [decimal]0.07 * $fundedCapex
        $economicCapex = $fundedCapex + $n.CapPay - $b.CapPay
        $placed = [decimal]0.45 * $b.CIP + [decimal]0.55 * $economicCapex
        $propertyDep = $depRate * ($b.PPE - $b.CIP + [decimal]0.5 * $placed)
        $da = $propertyDep + $intangAmort
        $wc = (Measure-OperatingWC $n) - (Measure-OperatingWC $b)
        $gross = $grossBeforeDep - $propertyDep
        $ebit = $gross - $sales - $rd - $ga - $sbc - $exit - $intangAmort

        if ($freeze -and $p -gt $preFade) {
            $economicCapex = $held.EconomicCapexRatio * $total
            $fundedCapex = ($economicCapex + $b.CapPay) / [decimal]1.07
            $n.CapPay = [decimal]0.07 * $fundedCapex
            $placed = [decimal]0.45 * $b.CIP + [decimal]0.55 * $economicCapex
            $da = $held.DARatio * $total
            $propertyDep = $da - $intangAmort
            $targetWC = $held.WCStockRatio * $total
            $n.Deferred += (Measure-OperatingWC $n) - $targetWC
            $wc = (Measure-OperatingWC $n) - (Measure-OperatingWC $b)
            $ebit = $held.Margin * $total
            $gross = $ebit + $sales + $rd + $ga + $sbc + $exit + $intangAmort
        }
        $n.PPE = $b.PPE + $economicCapex - $propertyDep
        $n.CIP = $b.CIP + $economicCapex - $placed
        $n.Intangibles = $b.Intangibles + $tech - $intangAmort
        $n.NewTechStock = Limit-Max 0 ($b.NewTechStock + $tech - [decimal]0.16 * $b.NewTechStock)
        $leaseAdd = Fade $s.LeaseAdd[$t] $s.EndLeaseAdd $progress
        $principal = $rent - $b.OpLease * $opLeaseDiscount
        $n.OpLease = $b.OpLease + $leaseAdd - $principal
        $n.ROU = $b.ROU + $leaseAdd - $principal

        $interest = $b.InterestRunRate
        $normalizedEBIT = $ebit
        $pbt = $normalizedEBIT - $interest
        $tax = (Limit-Max 0 $pbt) * $taxRate
        $credit = Limit-Min (Limit-Min $b.DTA $creditTarget) $tax
        $n.DeferredCredit = $creditTarget - $credit
        $n.DTA = $b.DTA - $credit
        $other = $tech - $credit
        $cashTax = $tax - $credit
        $minority = $nonControllingRate * $total
        $div = [decimal]$preferred[$i]
        $ni = $pbt - $tax - $minority - $div
        $netInvestment = $economicCapex - $da + $wc + $other
        $policyBorrow = $L * $netInvestment
        if ($policyBorrow -gt 0) {
            $limit = Limit-Max 0 (([decimal]$s.LeverageCap * ($normalizedEBIT + $da)) - $b.Debt)
            if ($p -le 3) { $limit = [decimal]$s.FirstNewDebt[$i] }
            $netBorrow = Limit-Min $policyBorrow $limit
        } else { $netBorrow = Limit-Max (-$b.Debt) $policyBorrow }
        if ($noBorrow) { $netBorrow = [decimal]0 }
        $n.Debt = $b.Debt + $netBorrow

        # Opening financing expense. Roll the annual coupon as principal is refinanced.
        $maturity = Limit-Min $b.Debt ([decimal]$refi[$i])
        $novMaturity = if ($p -eq 3) { [decimal]2 } elseif ($p -eq 5) { [decimal]1.75 } else { [decimal]0 }
        $incrementalRefi = $maturity * ([decimal]$s.RefiRate - $oldRefiCoupon)
        if ($p -eq 3) { $incrementalRefi += $novMaturity * ([decimal]$s.RefiRate - [decimal]0.0700) }
        if ($p -eq 5) { $incrementalRefi += $novMaturity * ([decimal]$s.RefiRate - [decimal]0.0745) }
        $borrowCoupon = if ($netBorrow -ge 0) { [decimal]$s.NewRate } else { $b.InterestRunRate / $b.Debt }
        $n.InterestRunRate = Limit-Max 0 ($b.InterestRunRate + $incrementalRefi + $netBorrow * $borrowCoupon)
        if ($p -eq $prefConversionPeriod) { $n.PrefBook = $prefCashToCommon }
        $owner = $ni - $netInvestment + $netBorrow
        # Paid out or contributed in cash, constant share count. The preferred conversion is internal equity.
        $n.BookEquity = $b.BookEquity + $ni - $owner
        $balanceError = Measure-BalanceError $n
        if ([math]::Abs([decimal]$balanceError) -gt [decimal]0.000001) { throw "Operating balance error $balanceError in P$p." }
        if ($n.CIP -lt 0 -or $n.PPE -lt $n.CIP -or $n.Intangibles -lt 0 -or $n.OpLease -lt 0) {
            throw "Invalid carrying amount in P$p."
        }
        if ($p -eq $preFade) {
            $held = @{
                Margin = $normalizedEBIT / $total; FundedCapexRatio = $fundedCapex / $total
                EconomicCapexRatio = $economicCapex / $total
                DARatio = $da / $total; WCStockRatio = (Measure-OperatingWC $n) / $total
            }
        }
        $discountFactor *= [decimal]1 + $discount
        $pv = $owner / $discountFactor
        $pvExplicit += $pv
        $growth = if ($prevRevenue -gt 0) { $total / $prevRevenue - [decimal]1 } else { $null }
        [pscustomobject]@{
            Period = $p; End = $valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            OCI = $rev[0]; Apps = $rev[1]; Support = $rev[2]; License = $rev[3]; Hardware = $rev[4]; Services = $rev[5]
            Revenue = $total; Growth = $growth; Gross = $gross; Rent = $rent
            Sales = $sales; RD = $rd; GA = $ga; SBC = $sbc; Exit = $exit; Amort = $intangAmort
            EBIT = $normalizedEBIT; Margin = $normalizedEBIT / $total
            Interest = $interest; PBT = $pbt; Tax = $tax; CashTax = $cashTax; Minority = $minority; Pref = $div; NI = $ni
            DA = $da; Capex = $economicCapex; FundedCapex = $fundedCapex; WC = $wc; Other = $other
            Investment = $netInvestment; Borrow = $netBorrow; Owner = $owner; PV = $pv
            OpCash = $n.MinCash; AR = $n.AR; Prepaids = $n.Prepaid; Trade = $n.Trade; CapPay = $n.CapPay
            Deferred = $n.Deferred; Advances = $n.Advances; WCStock = Measure-OperatingWC $n
            PPE = $n.PPE; CIP = $n.CIP; ROU = $n.ROU; OpLease = $n.OpLease
            Intangibles = $n.Intangibles; DTA = $n.DTA; Invested = Measure-Capital $n
            Debt = $n.Debt; Equity = $n.BookEquity; PrefBook = $n.PrefBook; Balance = $balanceError
        }
        $b = $n
        $prevRevenue = $total
    }

    $last = $rows[-1]
    if ([math]::Abs([decimal]($last.Growth - $g)) -gt [decimal]0.02) {
        throw 'Period 10 growth did not converge.'
    }
    if (-not $freeze) {
        $p10SteadyInvestment = ($g / $baseReturn) * $last.EBIT * ([decimal]1 - $federalTaxRate)
        if ([math]::Abs([decimal]($last.Investment - $p10SteadyInvestment)) -gt [decimal]0.00001) {
            throw 'Period 10 reinvestment did not converge.'
        }
    }
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalEBIT = $last.Margin * $terminalRevenue
    $terminalInterest = $b.InterestRunRate
    $terminalNopat = $terminalEBIT * ([decimal]1 - $federalTaxRate)
    $terminalNINet = ($terminalEBIT - $terminalInterest) * ([decimal]1 - $federalTaxRate) -
        $nonControllingRate * $terminalRevenue
    $terminalReinvest = ($g / $R) * $terminalNopat
    if ($freeze) {
        $terminalReinvest = ($held.EconomicCapexRatio - $held.DARatio + [decimal]$s.Tech) * $terminalRevenue +
            $held.WCStockRatio * ($terminalRevenue - $last.Revenue)
    }
    $terminalBorrow = if ($noBorrow) { [decimal]0 } else { $L * $terminalReinvest }
    $terminalOwner = $terminalNINet - $terminalReinvest + $terminalBorrow
    $terminalValue = $terminalOwner / ($discount - $g)
    $terminalPV = $terminalValue / $discountFactor
    $raw = ($pvExplicit + $terminalPV + $excessAssets) / $shares
    [pscustomobject]@{
        Rows = $rows; R = $R; g = $g; Rate = $discount; ReinvestmentShare = $g / $R
        P11Revenue = $terminalRevenue; P11EBIT = $terminalEBIT; P11Interest = $terminalInterest
        P11NOPAT = $terminalNopat; P11NI = $terminalNINet; P11Investment = $terminalReinvest; P11Borrow = $terminalBorrow
        P11Owner = $terminalOwner; TV = $terminalValue; PVTV = $terminalPV; PVYears = $pvExplicit
        Raw = $raw; Floor = Limit-Max 0 $raw
    }
}

function Invoke-Recovery([decimal]$discount) {
    $legacy = $recovery.LegacyCash / ($discount - $recovery.LegacyGrowth)
    $assets = $legacy + $recovery.Equipment + $recovery.CashInvestments
    $claims = $b0.Debt + $recovery.StressDraw + $recovery.LeaseClaims + $recovery.OtherSenior + $recovery.Preferred
    $factor = [decimal]1
    for ($i = 0; $i -lt $recovery.Period; $i++) { $factor *= [decimal]1 + $discount }
    $raw = ($assets - $claims) / $factor / $shares
    [pscustomobject]@{ Legacy = $legacy; Estate = $assets; Claims = $claims; Raw = $raw; Floor = Limit-Max 0 $raw }
}

# Print bridge and valuations. -Full adds all model columns.
$b0.NewTechStock = $q2.OtherTech
$b0.DeferredCredit = [decimal]0
$peerCapital = (Sum-Decimal $peerDebt) + (Sum-Decimal $peerEquity) - (Sum-Decimal $peerCash)
$peerReturn = $peerEbit * ([decimal]1 - $federalTaxRate) / ($peerCapital / [decimal]2)
'Check: 121 discounted twice at 10% equals 100.'
'Rate={0:P2} L={1:P6} Shares={2} Excess={3:F6}' -f $rate, $L, $shares, $excessAssets
'Microsoft FY26 comparable book ROIC={0:P2}' -f $peerReturn
'Q2 bridge revenue={0:F3} EBIT={1:F3} NI={2:F3} D&A={3:F3} Capex={4:F3} WC={5:F3} NetBorrow={6:F3} Owner={7:F3} Dividend={8:F3}' -f (Sum-Decimal $q2Revenue),$q2.EBIT,$q2Net,$q2DA,$q2Capex,$q2WC,$q2NewLeaseDebt,$q2Owner,$q2.CommonDiv
'Bridge opening components:'
foreach ($key in @('Debt','InterestRunRate','PPE','CIP','AR','Prepaid','Trade','CapPay','Deferred','Advances','OpLease','ROU','Intangibles','DTA','BookEquity')) {
    '{0}={1:F6}' -f $key,$b0[$key]
}
'Capital={0:F6} WCStock={1:F6} CashSecurities={2:F6}' -f (Measure-Capital $b0),(Measure-OperatingWC $b0),($excessAssets - $b0.Investments + $b0.MinCash)
$weighted = [decimal]0
foreach ($id in $scenarios.Keys) {
    $s = $scenarios[$id]
    $base = Invoke-Scenario $s $rate $false $false
    $low = Invoke-Scenario $s ($rate - [decimal]0.01) $false $false
    $high = Invoke-Scenario $s ($rate + [decimal]0.01) $false $false
    $debtless = Invoke-Scenario $s $rate $true $false
    $static = Invoke-Scenario $s $rate $false $true
    $weighted += $weights[$id] * $base.Floor
    'CASE {0} FY27={1:F3} Rest27={2:F3} First28={3:F3} R={4:P3} g={5:P3} Reinvest={6:P3}' -f $id,((Sum-Decimal $q1Revenue)+(Sum-Decimal $q2Revenue)+(Sum-Decimal $s.Rest27)),(Sum-Decimal $s.Rest27),(Sum-Decimal $s.First28),$base.R,$base.g,$base.ReinvestmentShare
    'P11 Rev={0:F3} EBIT={1:F3} Int={2:F3} NOPAT={3:F3} NI={4:F3} Inv={5:F3} Borrow={6:F3} Owner={7:F3} TV={8:F3} PVTV={9:F3} Explicit={10:F3}' -f $base.P11Revenue,$base.P11EBIT,$base.P11Interest,$base.P11NOPAT,$base.P11NI,$base.P11Investment,$base.P11Borrow,$base.P11Owner,$base.TV,$base.PVTV,$base.PVYears
    'Value floor={0:F4} raw={1:F4} minus100={2:F4} plus100={3:F4} noBorrow={4:F4} holdRatios={5:F4} rawHold={6:F4}' -f $base.Floor,$base.Raw,$low.Floor,$high.Floor,$debtless.Floor,$static.Floor,$static.Raw
    'Sensitivity raw: minus100={0:F4} plus100={1:F4} noBorrow={2:F4}; frozen P11 investment={3:F4}' -f $low.Raw,$high.Raw,$debtless.Raw,$static.P11Investment
    'P10 ratios: margin={0:P4} Capex={1:P4} DA={2:P4} WCstock={3:P4} growth={4:P4}; preFade margin={5:P4} Capex={6:P4} DA={7:P4} WCstock={8:P4}' -f $base.Rows[-1].Margin,($base.Rows[-1].Capex/$base.Rows[-1].Revenue),($base.Rows[-1].DA/$base.Rows[-1].Revenue),($base.Rows[-1].WCStock/$base.Rows[-1].Revenue),$base.Rows[-1].Growth,$base.Rows[5].Margin,($base.Rows[5].Capex/$base.Rows[5].Revenue),($base.Rows[5].DA/$base.Rows[5].Revenue),($base.Rows[5].WCStock/$base.Rows[5].Revenue)
    if ($Full) {
        $base.Rows | ConvertTo-Csv -NoTypeInformation
    } else {
        $columns = @('Period','OCI','Apps','Support','License','Hardware','Services','Revenue','Gross','Sales','RD','GA','SBC','Exit','EBIT','Margin','Interest','Tax','NI','DA','Capex','WC','Other','Borrow','Owner','PV')
        $columns -join '|'
        foreach ($row in $base.Rows) { ($columns | ForEach-Object { '{0:F2}' -f $row.$_ }) -join '|' }
        $columns = @('Period','OpCash','AR','Prepaids','Trade','CapPay','Deferred','Advances','WCStock','PPE','CIP','ROU','OpLease','Intangibles','DTA','Invested','Debt','Equity','Balance')
        $columns -join '|'
        foreach ($row in $base.Rows) { ($columns | ForEach-Object { '{0:F2}' -f $row.$_ }) -join '|' }
    }
}
$estate = Invoke-Recovery $rate
$lowerRateEstate = Invoke-Recovery ($rate-[decimal]0.01)
$higherRateEstate = Invoke-Recovery ($rate+[decimal]0.01)
$weighted += $weights.E * $estate.Floor
'CASE E Legacy={0:F3} Estate={1:F3} Claims={2:F3} Raw={3:F4} Floor={4:F4} Minus100={5:F4} Plus100={6:F4}' -f $estate.Legacy,$estate.Estate,$estate.Claims,$estate.Raw,$estate.Floor,$lowerRateEstate.Floor,$higherRateEstate.Floor
'WEIGHTED={0:F6}' -f $weighted
