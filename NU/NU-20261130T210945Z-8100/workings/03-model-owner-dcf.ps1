# Nu Holdings Ltd. U.S. dollars in billions. Model date: November 30, 2026.
param([switch]$Compact)

$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$r = $treasury + $erp
$shares = [decimal]4.898519048

# Q3 2026 Form 6-K, pp. 3, 7-8 and Notes 6-8, 13-14, 24, 30 and 34.
$assets = [decimal]87.428575
$liabilities = [decimal]73.083638
$groupEquity = [decimal]14.344937
$financingBills = [decimal]3.081238
$cashAndSecurities = [decimal]13.772277 + [decimal]21.151515 + [decimal]10.220487
$grossLoans = [decimal]41.657770
$netLoans = [decimal]22.361493 + [decimal]12.209458
$deposits = [decimal]47.486801
$network = [decimal]16.853704
$secured = [decimal]1.898884 + [decimal]1.004997
$acquiredIntangibles = [decimal]0.045176
$fixedAssets = [decimal]0.078959 + [decimal]0.812107 + [decimal]0.067099 - $acquiredIntangibles
$otherAssets = $assets - $cashAndSecurities - $netLoans - $fixedAssets - $acquiredIntangibles
$otherLiabilities = $liabilities - $financingBills - $deposits - $network - $secured
$fixedOtherAssets = [decimal]0.409371 + [decimal]3.345530
$holdcoAssets = [decimal]3.6
$holdcoReserve = [decimal]2.0
$excess = $holdcoAssets - $holdcoReserve
$excessYield = [decimal]0.045
$investedCapital = $groupEquity + $financingBills - $excess
$L = $financingBills / $investedCapital
$netWorkingCapital = $investedCapital - $fixedAssets - $acquiredIntangibles
$bankCapitalRatio = ($netLoans + $cashAndSecurities - $excess - $deposits - $network - $secured) / $grossLoans
$cardShare = [decimal]27.245921 / $grossLoans
$depositRatio = $deposits / $grossLoans
$securedRatio = $secured / $deposits
$networkRatio = $network / [decimal]27.245921
$allowance = ($grossLoans - $netLoans) / $grossLoans
$geoQ3 = [decimal[]](4.035623, 0.348676, 0.142957)
$q3CustomerRevenue = $geoQ3[0] + $geoQ3[1] + $geoQ3[2]
$q3CreditInterest = [decimal]1.905602 + [decimal]1.770960
$q3FeesOtherReceivables = $q3CustomerRevenue - $q3CreditInterest
$q3Float = [decimal]5.820364 - $q3CustomerRevenue
$q2GrossLoans = [decimal]39.4
$q2Deposits = [decimal]45.3
$q3Yield = 4 * $q3CreditInterest / (($q2GrossLoans + $grossLoans) / 2)
$q3CreditLoss = [decimal]1.668487
$q3LegacyLossProxy = [decimal]0.110
$q3RecurringLossRate = 4 * ($q3CreditLoss - $q3LegacyLossProxy) / (($q2GrossLoans + $grossLoans) / 2)
$minorityShare = [decimal]0.001
$leaseReplacement = [decimal]0.025
$lossTaxAsset = [decimal]0.155099
$taxAssetUse = [decimal[]](0.050, 0.045, 0.035, 0.025099, 0, 0, 0, 0, 0, 0)

# Q4/common November estimate. Quarterly judgments except the nine-month managerial totals.
$q4BookGrowth = [decimal]0.06
$q4ActiveGrowth = [decimal[]](0.02, 0.045, 0.095)
$q4FeeMultiplier = [decimal]1.10
$q4FloatMultiplier = [decimal]1.03
$q4DepositGrowth = [decimal]0.045
$q4DepositInterest = [decimal]1.304
$q4SecuredInterest = [decimal]0.072
$q4OtherInterest = [decimal]0.128
$q4TransactionRate = [decimal]0.025
$q4ManagerialNetRevenue = [decimal]4.70
$nineMonthManagerialNetRevenue = [decimal]12.190
$nineMonthManagerialOpex = [decimal]2.300
$fyEfficiencyMidpoint = [decimal]0.1925
$q4OpexBridge = [decimal]0.233
$q4GlobalRevenue = [decimal]0.012
$q4CashCapex = [decimal]0.126
$q4DA = [decimal]0.048
$q4SBC = [decimal]0.125
$q4TaxRate = [decimal]0.28
$q4BillRate = [decimal]0.1425
$q4AssociateLoss = [decimal]0.008
$q4OtherInvest = [decimal]0.003

# Rates below are percentages. P1 through P10 entries drive rolling November balance endpoints.
# Shapes: customer = regional active customers; intensity = loans per active;
# volume = regional fee and transaction income per active at unchanged fee yield.
# The P5 margin/capex/D&A/WC-to-revenue ratios are the pre-fade sensitivity.
$cases = [ordered]@{
 B = @{
  Name='Brazil Deepening'; P=[decimal]0.40; G=[decimal]0.035; R=[decimal]0.14
  BR=7,6,5,4,3.5,3,2.7,2.4,2.2,2; MX=14,12,10,8,7,6,5,4.5,4,3.5; CO=21,17,14,11,8,7,6,5,4.5,4
  Intensity=11,9,8,6,5,4,3,2.5,2,1.7; FeeActive=8,7,6,5,4,3.5,3,2.5,2.2,2
  Yield=35.1,34.2,33.2,32.3,31.5,31,30.5,30.1,29.8,29.8; ECL=14.5,14.4,14.25,14.1,13.95,13.8,13.65,13.55,13.5,13.5
  Tax=28,29,29.5,30,30,30,30,30,30,30; Ops=12.5,12.3,12.15,12,11.9,11.8,11.7,11.65,11.6,11.6
  Capex=2.05,2,1.95,1.9,1.85,1.8,1.75,1.73,1.7,1.7; DA=0.78,0.85,0.94,1.02,1.1,1.19,1.25,1.31,1.36,1.42
  WC=25.5,24.8,24.1,23.5,23,22.65,22.3,22.1,22,22; Dep=113,112,111,110,109,108.5,108,107.5,107,107
  CardEnd=[decimal]0.59; AllowEnd=[decimal]0.143; DepEnd=[decimal]0.084; FloatEnd=[decimal]0.085; Other=[decimal]0.001
  RegionalIntensity=0; Global=0.055,0.085,0.115,0.145,0.17,0.195,0.215,0.231,0.244,0.256
 }
 R = @{
  Name='Regional Replication'; P=[decimal]0.25; G=[decimal]0.038; R=[decimal]0.14
  BR=6.5,5.8,5,4,3.5,3,2.7,2.4,2.2,2; MX=19,17,15,13,11,9,8,7,6,5; CO=26,23,20,17,14,11,9,8,7,5.5
  Intensity=11,9,8,7,5,4,3.5,2.8,2.2,1.7; FeeActive=8,8,7,6,5,4,3,2.7,2.4,2
  Yield=35.1,34.3,33.5,32.7,32,31.4,30.9,30.5,30.1,30.1; ECL=15.5,15.2,14.8,14.5,14.2,13.95,13.7,13.5,13.35,13.35
  Tax=28,28.7,29,29.3,29.5,29.5,29.5,29.5,29.5,29.5; Ops=13.15,13.05,12.8,12.55,12.3,12.05,11.85,11.7,11.6,11.6
  Capex=2.3,2.28,2.2,2.1,2,1.92,1.87,1.82,1.8,1.8; DA=0.79,0.9,1.02,1.11,1.2,1.28,1.36,1.42,1.47,1.53
  WC=26.5,25.8,25,24.2,23.5,22.95,22.50,22.2,22,22; Dep=112,112,113,114,115,116,117,117.5,118,118
  CardEnd=[decimal]0.59; AllowEnd=[decimal]0.15; DepEnd=[decimal]0.082; FloatEnd=[decimal]0.084; Other=[decimal]0.0015
  RegionalIntensity=4; Global=0.055,0.085,0.115,0.145,0.17,0.195,0.215,0.231,0.244,0.256
 }
 G = @{
  Name='Cross-Border Scale'; P=[decimal]0.05; G=[decimal]0.04; R=[decimal]0.14
  BR=7,6,5,4,3.5,3,2.7,2.4,2.2,2; MX=14,12,10,8,7,6,5,4.5,4,3.5; CO=21,17,14,11,8,7,6,5,4.5,4
  Intensity=11,9,8,6,5,4,3,2.5,2,1.7; FeeActive=8,7,6,5,4,3.5,3,2.5,2.2,2
  Yield=35.1,34.2,33.2,32.3,31.5,31,30.5,30.1,29.8,29.8; ECL=14.5,14.4,14.25,14.1,13.95,13.8,13.65,13.55,13.5,13.5
  Tax=28,29,29.5,30,30,30,30,30,30,30; Ops=12.55,12.35,12.20,12.05,11.95,11.85,11.75,11.70,11.65,11.65
  Capex=2.2,2.3,2.35,2.3,2.15,2,1.94,1.9,1.87,1.85; DA=0.79,0.9,1.04,1.17,1.29,1.4,1.48,1.54,1.59,1.63
  WC=25.5,24.8,24.1,23.5,23,22.65,22.3,22.1,22,22; Dep=113,112,111,110,109,108.5,108,107.5,107,107
  CardEnd=[decimal]0.59; AllowEnd=[decimal]0.143; DepEnd=[decimal]0.084; FloatEnd=[decimal]0.085; Other=[decimal]0.0015
  RegionalIntensity=0
  # USD bn of settled flow and effective revenue as percent of flow, including cards and balance services.
  CrossVolume=7,24,65,130,228,345,454,550,628,683
  CrossYield=0.72,0.78,0.83,0.88,0.91,0.94,0.95,0.95,0.95,0.95
  CrossDirect=80,72,66,61,58,55,53,52,51,51
  CrossOpex=0.19,0.26,0.36,0.48,0.59,0.69,0.80,0.89,0.96,1.00
 }
 C = @{
  Name='Competitive Convergence'; P=[decimal]0.20; G=[decimal]0.0275; R=$null
  BR=5.5,4.2,3.5,3,2.6,2.3,2,1.9,1.8,1.8; MX=12,10,8,7,6,5,4,3.5,3,3; CO=17,14,11,9,7,6,5,4,3.5,3
  Intensity=8,6,4.5,3.5,3,2.5,2,1.6,1.35,1.25; FeeActive=4,3.5,3,2.5,2,1.7,1.55,1.5,1.4,1.35
  Yield=34.4,32.8,31.5,30.4,29.5,28.7,28.0,27.4,27.1,27.1; ECL=15.2,14.9,14.55,14.2,13.85,13.5,13.2,12.9,12.75,12.75
  Tax=28,29,30,30,30,30,30,30,30,30; Ops=13.2,13.45,13.65,13.85,14.05,14.2,14.35,14.45,14.5,14.55
  Capex=2.06,2,1.96,1.92,1.87,1.83,1.8,1.77,1.75,1.75; DA=0.79,0.88,0.97,1.05,1.15,1.23,1.32,1.38,1.43,1.49
  WC=26,25.8,25.5,25.2,25,24.8,24.65,24.5,24.4,24.4; Dep=113,112,111,110,109,108,107,106,105,105
  CardEnd=[decimal]0.64; AllowEnd=[decimal]0.154; DepEnd=[decimal]0.092; FloatEnd=[decimal]0.083; Other=[decimal]0.0007
  RegionalIntensity=0; Global=0.045,0.058,0.066,0.073,0.078,0.081,0.083,0.085,0.087,0.089
 }
 T = @{
  Name='Capital Retrenchment'; P=[decimal]0.08; G=[decimal]0.025; R=$null
  BR=3,0,0.5,1,2,2.5,2.5,2.3,2.1,2; MX=8,2,1.5,2,4,5,5,4.4,4,3.5; CO=10,3,2,3,5,6,5.5,5,4.5,4
  Intensity=-3,-9,-6,0,2,3,3,2.5,1.8,1.3; FeeActive=1,-1,0,1,2,2.5,2.2,2,1.8,1.5
  Yield=34,31.3,29,27.8,27.1,26.8,26.6,26.5,26.5,26.5; ECL=21.5,22,18.5,15.7,14.6,14.0,13.6,13.25,13,13
  Tax=30,31,31,31,31,31,31,31,31,31; Ops=15.4,16.2,16.1,15.7,15.45,15.2,15.05,14.95,14.85,14.85
  Capex=1.9,1.7,1.6,1.6,1.64,1.67,1.7,1.7,1.7,1.7; DA=0.82,0.91,1.02,1.1,1.18,1.25,1.32,1.37,1.42,1.46
  WC=30,35,35.5,34,32,30.5,29.5,28.5,28,28; Dep=108,105,104,104,104,105,105,105,105,105
  CardEnd=[decimal]0.53; AllowEnd=[decimal]0.152; DepEnd=[decimal]0.091; FloatEnd=[decimal]0.081; Other=[decimal]0.0003
  RegionalIntensity=0; Global=0.035,0.041,0.044,0.046,0.048,0.05,0.052,0.054,0.056,0.058
 }
}
$distressAssetsHaircut = [decimal]0.50
$distressLiquidityHaircut = [decimal]0.04
$distressResolutionCosts = [decimal]0.75
$distressP = [decimal]0.02
$parentCashDeployedInResolution = [decimal]3.6
# Extra restricted operating liquidity for local capital restoration in T.
$retainedStressCash = [decimal[]](0, 0, 0.65, 1.30, 1.80, 2, 1.75, 1.25, 0.75, 0)

function D ([object]$value) { return [decimal]$value }
function Blend ([decimal]$from, [decimal]$to, [decimal]$amount) { return $from + ($to - $from) * $amount }
function Sum-Decimal ($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

$known = [decimal]1
foreach ($i in 1..2) { $known *= [decimal]1.10 }
if ([decimal]121 / $known -ne [decimal]100 -or $r -ne [decimal]0.0934) { throw 'Decimal check failed.' }
if ($assets -ne ($liabilities + $groupEquity)) { throw 'Opening IFRS balance sheet does not balance.' }

$geoLoanSep = [decimal[]]@(foreach ($revenue in $geoQ3) { $grossLoans * $revenue / $q3CustomerRevenue })
$geoFeesSep = [decimal[]]@(foreach ($revenue in $geoQ3) { 4 * $q3FeesOtherReceivables * $revenue / $q3CustomerRevenue })
$q4Credit = $grossLoans * (1 + $q4BookGrowth / 2) * $q3Yield / 4
$q4Fee = $q3FeesOtherReceivables * $q4FeeMultiplier
$q4OpFloat = $q3Float * $q4FloatMultiplier - $excess * $excessYield / 4
$q4Revenue = $q4Credit + $q4Fee + $q4OpFloat + $q4GlobalRevenue
$q4ManagerialOpex = $fyEfficiencyMidpoint * ($nineMonthManagerialNetRevenue + $q4ManagerialNetRevenue) - $nineMonthManagerialOpex
$q4Opex = $q4ManagerialOpex + $q4OpexBridge
$q4ECL = $grossLoans * (1 + $q4BookGrowth / 2) * $q3RecurringLossRate / 4
$q4Interest = $financingBills * $q4BillRate / 4
$q4GrossProfit = $q4Revenue - $q4DepositInterest - $q4SecuredInterest - $q4OtherInterest - $q4ECL - $q4Revenue * $q4TransactionRate
$q4OperatingIncome = $q4GrossProfit - $q4Opex
$q4Pretax = $q4OperatingIncome - $q4Interest - $q4AssociateLoss
$q4Tax = $q4Pretax * $q4TaxRate
$q4Net = ($q4Pretax - $q4Tax) * (1 - $minorityShare)
$q4AllCapex = $q4CashCapex + $leaseReplacement / 4
$stubFraction = [decimal]2 / 3
$stubCapex = $q4AllCapex * $stubFraction
$stubDA = $q4DA * $stubFraction
$stubOther = $q4OtherInvest * $stubFraction
$stubNI = $q4Net * $stubFraction
# The valuation-date estimate retains the elapsed stub's earnings. No post-quarter payout is assumed.
$openingWC = $netWorkingCapital + $stubNI - $stubCapex + $stubDA - $stubOther
$openingFixed = $fixedAssets + $stubCapex - $stubDA
$openingOther = $acquiredIntangibles + $stubOther
$openingGross = $grossLoans * (1 + $q4BookGrowth * $stubFraction)
$openingDeposits = $deposits * (1 + $q4DepositGrowth * $stubFraction)
$openingSecured = $openingDeposits * $securedRatio
$openingEquity = $groupEquity - $excess + $stubNI
$openingGeo = [decimal[]]@(foreach ($loan in $geoLoanSep) { $loan * (1 + $q4BookGrowth * $stubFraction) })
$openingFee = [decimal[]]@(for ($j = 0; $j -lt 3; $j++) { $geoFeesSep[$j] * (1 + $q4ActiveGrowth[$j] * $stubFraction) })
# Gross Q3 portfolio allowance and residual balance categories remain at observed ratios in the stub.
$openingNetLoans = $openingGross * (1 - $allowance)
$openingNetwork = $openingGross * $cardShare * $networkRatio
$openingOtherAssets = $otherAssets
$openingOtherLiabilities = $otherLiabilities
$openingLiquid = $openingWC - $openingNetLoans - $openingOtherAssets + $openingDeposits + $openingNetwork + $openingSecured + $openingOtherLiabilities
$openingAssets = $openingNetLoans + $openingLiquid + $openingOtherAssets + $openingOther + $openingFixed
$openingOpLiab = $openingDeposits + $openingNetwork + $openingSecured + $openingOtherLiabilities
if ([math]::Abs($openingAssets - $openingOpLiab - $financingBills - $openingEquity) -gt [decimal]0.00000001) { throw 'Valuation date balance error.' }

function Get-Case ($case, [string]$id, [decimal]$discount, [switch]$NoBorrow, [switch]$HoldRatios) {
    $rows = @()
    $factor = [decimal]1
    $pv = [decimal]0
    $openingDebt = $financingBills
    $lastWC = $openingWC
    $lastFixed = $openingFixed
    $lastOther = $openingOther
    $lastEquity = $openingEquity
    $lastLoans = $openingGeo.Clone()
    $lastFee = $openingFee.Clone()
    $lastLiquid = $openingLiquid
    $lastRestrictedCash = [decimal]0
    $lastDeposits = $openingDeposits
    $lastSecured = $openingSecured
    $lastRevenue = [decimal]0
    $debtShare = $L
    if ($NoBorrow -or $id -eq 'T') { $debtShare = [decimal]0 }
    $globalWorkCapitalRatio = [decimal]0.10
    $remainingTaxAsset = $lossTaxAsset
    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $fade = [decimal]$p / 10
        $geoNames = 'BR', 'MX', 'CO'
        $loans = [decimal[]]::new(3)
        $feeRun = [decimal[]]::new(3)
        $geoRev = [decimal[]]::new(3)
        $newYield = (D $case.Yield[$i]) / 100
        $eclRate = (D $case.ECL[$i]) / 100
        $globalDirect = [decimal]0.75
        $globalOpex = [decimal]0.07
        if ($id -eq 'G') {
            $globalAnnual = (D $case.CrossVolume[$i]) * (D $case.CrossYield[$i]) / 100
            $globalDirect = (D $case.CrossDirect[$i]) / 100
            $globalOpex = D $case.CrossOpex[$i]
        } else { $globalAnnual = D $case.Global[$i] }
        for ($j = 0; $j -lt 3; $j++) {
            $customer = (D ($case[$geoNames[$j]][$i])) / 100
            $intensity = (D $case.Intensity[$i]) / 100
            if ($j -gt 0) { $intensity += (D $case.RegionalIntensity) * (1 - $fade) / 100 }
            $loans[$j] = $lastLoans[$j] * (1 + $customer) * (1 + $intensity)
            $feeRun[$j] = $lastFee[$j] * (1 + $customer) * (1 + (D $case.FeeActive[$i]) / 100)
            $geoRev[$j] = ($lastLoans[$j] + $loans[$j]) * $newYield / 2 + ($lastFee[$j] + $feeRun[$j]) / 2
            if ($p -eq 1) {
                $q4Geo = ($q4Credit + $q4Fee) * $geoQ3[$j] / $q3CustomerRevenue
                $geoRev[$j] = $q4Geo / 3 + $geoRev[$j] * [decimal]11 / 12
            }
        }
        $global = $globalAnnual
        if ($p -eq 1) { $global = $q4GlobalRevenue / 3 + $globalAnnual * [decimal]11 / 12 }
        $gross = Sum-Decimal $loans
        $averageGross = ($gross + (Sum-Decimal $lastLoans)) / 2
        $currentDep = $gross * (D $case.Dep[$i]) / 100
        $currentNetLoans = $gross * (1 - (Blend $allowance $case.AllowEnd $fade))
        $currentNetwork = $gross * (Blend $cardShare $case.CardEnd $fade) * $networkRatio
        $currentSecured = $currentDep * $securedRatio
        if ($id -eq 'T') { $currentSecured *= [decimal]0.85 }
        $feeScale = (Sum-Decimal $feeRun) / (Sum-Decimal $geoFeesSep)
        $newOtherAssets = $fixedOtherAssets + ($otherAssets - $fixedOtherAssets) * $feeScale - ($lossTaxAsset - $remainingTaxAsset)
        $newOtherLiab = $otherLiabilities * $feeScale
        $restrictedCash = [decimal]0
        if ($id -eq 'T') { $restrictedCash = $retainedStressCash[$i] }
        $bankNet = $gross * (D $case.WC[$i]) / 100 + $restrictedCash
        $wc = $bankNet + $newOtherAssets - $newOtherLiab + $global * $globalWorkCapitalRatio
        $liquid = $wc - $currentNetLoans - $newOtherAssets + $currentDep + $currentNetwork + $currentSecured + $newOtherLiab
        $floatYield = Blend ([decimal]0.116) $case.FloatEnd $fade
        $coreRevenue = Sum-Decimal $geoRev
        if ($HoldRatios -and $p -gt 5) {
            # Solve for WC = fixed WC/revenue times revenue, with float = yield on average liquidity.
            $wcRatio = $rows[4].WC / $rows[4].Revenue
            $liquidOffset = -$currentNetLoans - $newOtherAssets + $currentDep + $currentNetwork + $currentSecured + $newOtherLiab
            $revenue = ($coreRevenue + $global + $floatYield * ($lastLiquid + $liquidOffset - $lastRestrictedCash - $restrictedCash) / 2) / (1 - $floatYield * $wcRatio / 2)
            $wc = $wcRatio * $revenue
            $liquid = $wc + $liquidOffset
        }
        $float = ($lastLiquid + $liquid - $lastRestrictedCash - $restrictedCash) * $floatYield / 2
        if ($p -eq 1) { $float = $q4OpFloat / 3 + $float * [decimal]11 / 12 }
        $bankRevenue = $coreRevenue + $float
        $revenue = $bankRevenue + $global
        $depositRate = Blend ([decimal]0.109) $case.DepEnd $fade
        $securedRate = Blend ([decimal]0.096) ([decimal]0.076) $fade
        $billRate = Blend $q4BillRate ([decimal]0.104) $fade
        if ($id -eq 'C') { $billRate += [decimal]0.005 * $fade }
        if ($id -eq 'T') {
            $securedRate += [decimal]0.028 * (1 - $fade)
            $billRate += [decimal]0.018 * (1 - $fade) + [decimal]0.008
        }
        $depositCost = ($lastDeposits + $currentDep) * $depositRate / 2
        $securedCost = ($lastSecured + $currentSecured) * $securedRate / 2
        $ecl = $averageGross * $eclRate
        $otherFinancial = $bankRevenue * (Blend ([decimal]0.021) ([decimal]0.015) $fade)
        $transaction = $bankRevenue * (Blend $q4TransactionRate ([decimal]0.0225) $fade) + $global * $globalDirect
        if ($p -eq 1) {
            $depositCost = $q4DepositInterest / 3 + $depositCost * [decimal]11 / 12
            $securedCost = $q4SecuredInterest / 3 + $securedCost * [decimal]11 / 12
            $ecl = $q4ECL / 3 + $ecl * [decimal]11 / 12
            $otherFinancial = $q4OtherInterest / 3 + $otherFinancial * [decimal]11 / 12
        }
        $grossProfit = $revenue - $depositCost - $securedCost - $otherFinancial - $ecl - $transaction
        $da = $revenue * (D $case.DA[$i]) / 100
        $sbc = $revenue * (Blend ([decimal]0.0200) ([decimal]0.0140) $fade)
        $cashOps = $bankRevenue * (D $case.Ops[$i]) / 100 + $globalOpex
        $revenueTaxes = $bankRevenue * [decimal]0.0265
        $capex = $revenue * (D $case.Capex[$i]) / 100 + $leaseReplacement
        $opex = $cashOps + $revenueTaxes + $sbc + $da
        if ($p -eq 1) {
            $annualizer = [decimal]11 / 12
            $da = $q4DA / 3 + $da * $annualizer
            $sbc = $q4SBC / 3 + $sbc * $annualizer
            $capex = $q4AllCapex / 3 + $capex * $annualizer
            $opex = $q4Opex / 3 + $opex * $annualizer
        }
        if ($HoldRatios -and $p -gt 5) {
            $baseYear = $rows[4]
            $da = $revenue * $baseYear.DA / $baseYear.Revenue
            $capex = $revenue * $baseYear.Capex / $baseYear.Revenue
            $opex = $grossProfit - $revenue * $baseYear.Margin
        }
        $oi = $grossProfit - $opex
        $associateLoss = $revenue * [decimal]0.0013
        $interest = $openingDebt * $billRate
        if ($p -eq 1) { $interest = $openingDebt * ($q4BillRate / 12 + $billRate * [decimal]11 / 12) }
        $pretax = $oi - $associateLoss - $interest
        $taxRate = (D $case.Tax[$i]) / 100
        $beforeCredit = [math]::Max([decimal]0, $pretax * $taxRate)
        $creditUsed = [math]::Min($remainingTaxAsset, [math]::Min($taxAssetUse[$i], $beforeCredit * [decimal]0.30))
        $remainingTaxAsset -= $creditUsed
        $tax = $beforeCredit
        $cashTax = $beforeCredit - $creditUsed
        $wc -= $creditUsed
        $newOtherAssets -= $creditUsed
        $profit = $pretax - $tax
        $minority = [math]::Max([decimal]0, $profit * $minorityShare)
        $net = $profit - $minority
        $otherInvestment = $bankRevenue * $case.Other
        $wcInvestment = $wc - $lastWC
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrowing = [math]::Max(-$openingDebt, $debtShare * $netInvestment)
        $owner = $net - $netInvestment + $borrowing
        $fixed = $lastFixed + $capex - $da
        $other = $lastOther + $otherInvestment
        $debt = $openingDebt + $borrowing
        $equity = $lastEquity + $net - $owner
        $opLiab = $currentDep + $currentNetwork + $currentSecured + $newOtherLiab
        $asset = $currentNetLoans + $liquid + $newOtherAssets + $fixed + $other
        $gap = $asset - $opLiab - $debt - $equity
        # Group equity check against a conservative combined local capital proxy; not a legal-entity ratio.
        $riskWeightedAssets = $gross * [decimal]0.955
        $capitalBuffer = $equity - $holdcoReserve - $riskWeightedAssets * [decimal]0.135
        if ($liquid -lt $currentDep * [decimal]0.22 + $currentSecured -or $fixed -le 0 -or $capitalBuffer -lt 0 -or [math]::Abs($gap) -gt [decimal]0.00000001) {
            throw "Balance, liquidity or modeled capital floor failed for $id year $p."
        }
        $factor *= 1 + $discount
        $pv += $owner / $factor
        $growth = [decimal]0
        if ($p -gt 1) { $growth = $revenue / $lastRevenue - 1 }
        $rows += [pscustomobject]@{
            ID=$id; Year=$p; BR=$geoRev[0]; MX=$geoRev[1]; CO=$geoRev[2]; X=$global; Float=$float; Revenue=$revenue
            GrossProfit=$grossProfit; Opex=$opex; OI=$oi; Margin=$oi/$revenue; Interest=$interest; AssociateLoss=$associateLoss; Tax=$tax; CashTax=$cashTax; NI=$net; SBC=$sbc
            DA=$da; Capex=$capex; WCI=$wcInvestment; OtherInv=$otherInvestment; Borrow=$borrowing; FCFE=$owner
            Loans=$currentNetLoans; Liquid=$liquid; OtherAssets=($newOtherAssets+$other); Fixed=$fixed; Assets=$asset
            Deposits=$currentDep; Network=$currentNetwork; Secured=$currentSecured; OtherLiab=$newOtherLiab; OpLiab=$opLiab; Debt=$debt; Equity=$equity
            WC=$wc; BillRate=$billRate; TaxRate=$taxRate; RevenueGrowth=$growth; CapBuffer=$capitalBuffer
            GrossLoans=$gross; ECL=$ecl; DepCost=$depositCost; SecCost=$securedCost; OtherFinancial=$otherFinancial; Transaction=$transaction
        }
        $lastLoans=$loans
        $lastFee=$feeRun
        $lastDeposits=$currentDep
        $lastSecured=$currentSecured
        $lastLiquid=$liquid
        $lastRestrictedCash=$restrictedCash
        $lastWC=$wc
        $lastOther=$other
        $lastFixed=$fixed
        $openingDebt=$debt
        $lastEquity=$equity
        $lastRevenue=$revenue
    }
    $last = $rows[-1]
    $terminalR = $discount
    if ($null -ne $case.R) { $terminalR = $case.R }
    $terminalGrowth = $case.G
    if ($terminalGrowth -ge $discount -or [math]::Abs($last.RevenueGrowth-$terminalGrowth) -gt [decimal]0.02) { throw "Terminal growth check failed for $id." }
    $terminalOp = ($last.OI - $last.AssociateLoss) * (1 + $terminalGrowth)
    $terminalNOPAT = $terminalOp * (1 - $last.TaxRate)
    $terminalNI = ($terminalOp - $last.Debt * $last.BillRate) * (1 - $last.TaxRate) * (1 - $minorityShare)
    $reinvestmentRate = $terminalGrowth / $terminalR
    $terminalInvestment = $reinvestmentRate * $terminalNOPAT
    $mechanicalTerminalInvestment = $terminalGrowth * ($last.WC + $last.Fixed + $lastOther)
    $terminalOwner = $terminalNI - $terminalInvestment + $debtShare * $terminalInvestment
    $terminalValue = $terminalOwner / ($discount - $terminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $raw = ($pv + $pvTerminal + $excess) / $shares
    return [pscustomobject]@{ Rows=$rows; PV=$pv; PVTV=$pvTerminal; R=$terminalR; ReinvestRate=$reinvestmentRate; NOPAT11=$terminalNOPAT; NI11=$terminalNI; Inv11=$terminalInvestment; MechanicalInv11=$mechanicalTerminalInvestment; Owner11=$terminalOwner; TV=$terminalValue; Raw=$raw; Value=[math]::Max([decimal]0,$raw); MinCapBuffer=($rows | Measure-Object CapBuffer -Minimum).Minimum }
}

# Historical ROIC diagnostic uses actual reported NOPAT bridge and average period-end invested capital.
# December 2025 holdco cash per FY25 earnings release; 2024 excess held at zero given missing matching data.
$fy24capital = [decimal]7.647076 + [decimal]1.178603 + [decimal]0.350261
$fy25capital = [decimal]11.321562 + [decimal]2.529590 - [decimal]1.0
$fy25WC = $fy25capital - ([decimal]0.027550 + [decimal]0.601669 + [decimal]0.022244)
$fy25tax = [decimal]0.996747 / [decimal]3.868419
# Financial-bill accrual is used as interest expense proxy for the return metric.
$fy25BillInt = [decimal]0.255926
$ttmBillInt = $fy25BillInt + [decimal]0.286162 - [decimal]0.166610
$fy25SyndicatedInterest = [decimal]0.002704
$fy25roic = ([decimal]2.871672 + ($fy25BillInt + $fy25SyndicatedInterest - [decimal]1.0 * $excessYield) * (1 - $fy25tax)) / (($fy24capital + $fy25capital) / 2)
$ttmNormalizedTax = [decimal]0.29
$ttmRoic = (([decimal]4.618607 + $ttmBillInt + [decimal]0.133551 - $excess * $excessYield) * (1 - $ttmNormalizedTax)) / (($fy25capital + $investedCapital) / 2)

function Fmt ($values, [string]$pattern='0.00') {
    return (($values | ForEach-Object { ([decimal]$_).ToString($pattern, [cultureinfo]::InvariantCulture) }) -join '|')
}
"DATES|$($valuationDate.ToString('yyyy-MM-dd'))|$($valuationDate.AddYears(1).ToString('yyyy-MM-dd'))|$($valuationDate.AddYears(10).ToString('yyyy-MM-dd'))"
"CONSTANTS|$(Fmt @($r,$shares,$excess,$investedCapital,$L,$fy25roic,$ttmRoic,$q3Yield,$q3RecurringLossRate,$bankCapitalRatio) '0.000000000')"
"HISTORY|$(Fmt @($fy24capital,$fy25capital,$fy25WC,$netWorkingCapital,($netWorkingCapital-$fy25WC)) '0.000000')"
"Q4|$(Fmt @($q4Revenue,$q4Credit,$q4Fee,$q4OpFloat,$q4GlobalRevenue,$q4GrossProfit,$q4Opex,$q4OperatingIncome,$q4Interest,$q4ECL,$q4Tax,$q4Net,$q4AllCapex,$q4DA,$q4ManagerialOpex,$q4ManagerialNetRevenue) '0.000000')"
"OPEN|$(Fmt @($openingGross,$openingNetLoans,$openingLiquid,($openingOtherAssets+$openingOther),$openingFixed,$openingAssets,$openingDeposits,$openingNetwork,$openingSecured,$openingOtherLiabilities,$openingOpLiab,$financingBills,$openingEquity,$openingWC,$stubNI,$stubCapex,$stubDA,($openingWC-$netWorkingCapital)) '0.000000')"
$weighted = [decimal]0
$probTotal = $distressP
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Get-Case $case $id $r
    $low = Get-Case $case $id ($r - [decimal]0.01)
    $high = Get-Case $case $id ($r + [decimal]0.01)
    $noBorrow = Get-Case $case $id $r -NoBorrow
    $held = Get-Case $case $id $r -HoldRatios
    $weighted += $case.P * $base.Value
    $probTotal += $case.P
    "CASE|$id|$(Fmt @($base.PV,$base.PVTV,$base.Raw,$base.Value,$case.G,$base.R,$base.ReinvestRate,$base.NOPAT11,$base.NI11,$base.Inv11,$base.Owner11,$base.TV,$low.Value,$high.Value,$noBorrow.Value,$held.Value,$base.Rows[-1].RevenueGrowth,$base.Rows[-1].Margin,$base.MinCapBuffer,$base.MechanicalInv11) '0.000000')"
    foreach ($row in $base.Rows) {
        "P|$id|$($row.Year)|$(Fmt @($row.BR,$row.MX,$row.CO,$row.X,$row.Float,$row.Revenue,$row.GrossProfit,$row.Opex,($row.Margin*100),$row.Interest,$row.Tax,$row.NI,$row.DA,$row.Capex,$row.WCI,$row.OtherInv,$row.Borrow,$row.FCFE))"
        "S|$id|$($row.Year)|$(Fmt @($row.Loans,$row.Liquid,$row.OtherAssets,$row.Fixed,$row.Assets,$row.Deposits,$row.Network,$row.Secured,$row.OtherLiab,$row.OpLiab,$row.Debt,$row.Equity))"
        if (!$Compact) {
            "X|$id|$($row.Year)|$(Fmt @($row.CashTax,$row.ECL,$row.DepCost,$row.SecCost,$row.OtherFinancial,$row.Transaction,$row.SBC,$row.GrossLoans,$row.WC,$row.AssociateLoss,$row.CapBuffer,($row.RevenueGrowth*100)))"
        }
    }
}
$distressedResidual = $groupEquity - $netLoans * $distressAssetsHaircut - ($cashAndSecurities-$holdcoAssets) * $distressLiquidityHaircut - $distressResolutionCosts
$distressedPerShare = $distressedResidual / (1 + $r) / $shares
$parentResidual = [math]::Max([decimal]0, $holdcoAssets - $parentCashDeployedInResolution)
# No subsidiary distributions are available if claims exhaust subsidiary recoveries after parent support.
$recoveryAtResolution = $parentResidual + [math]::Max([decimal]0, $distressedResidual - $parentResidual)
$distressedValue = $recoveryAtResolution / (1 + $r) / $shares
$cashRingfenceUpperBound = $holdcoAssets / (1 + $r) / $shares
$weighted += $distressP * $distressedValue
if ($probTotal -ne [decimal]1) { throw 'Scenario probabilities do not sum to 1.' }
"D|$(Fmt @($distressedResidual,$distressedPerShare,$distressedValue,$weighted,$probTotal,$parentResidual,$cashRingfenceUpperBound) '0.000000')"

