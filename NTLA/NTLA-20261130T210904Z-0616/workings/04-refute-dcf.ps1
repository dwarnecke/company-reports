
$ErrorActionPreference = 'Stop'

# USD millions, except rates and treated people. P1 is Dec 2026-Nov 2027.
# Treasury 2026-11-30 nominal par 10Y and Damodaran 2026-11-01 adjusted payout ERP.
$yield10 = [decimal]0.0493
$erp = [decimal]0.0441
$rate = $yield10 + $erp
$shares = [decimal]146.913840
$valuationDate = Get-Date -Date '2026-11-30'
$septLiquidity = [decimal]614.807
$sixMonthCFO = [decimal]-200.459
$nineMonthCFO = [decimal]-285.889
$sixMonthCapex = [decimal]1.888
$nineMonthCapex = [decimal]2.776
$q3DA = [decimal]1.9
$stubFraction = [decimal]2 / 3
$minCash = [decimal]60
$kyverna = [decimal]7.982
$privateInvestment = [decimal]3.515
$privateRecovery = [decimal]0.5
$initialDebt = [decimal]75
$septAR = [decimal]7.499
$septPrepaid = [decimal]24.741
$septAP = [decimal]12.553
$septAccrued = [decimal]46.774
$septPPE = [decimal]13.919
$septLeaseAssets = [decimal]212.489
$septLeaseDebt = [decimal]156.413
$leasePrepayUsePerYear = [decimal]4.7
$restricted = [decimal]15.404
$otherOpAssets = [decimal]2.204 - [decimal]1.7

# Historical comparable invested capital inputs, 2023-25. Include current and noncurrent deferred revenue.
# AR, current prepaids, AP, accruals, total deferred, net PPE, ROU, total lease liability, restricted cash, other operating assets, EBIT.
$historical = @(
    [decimal[]]@(36.456,47.551,7.452,67.017,60.993,32.760,115.375,115.346,13.605,4.518,-515.291),
    [decimal[]]@(8.517,29.831,14.589,55.355,38.917,27.381,219.292,210.198,13.605,3.788,-534.263),
    [decimal[]]@(9.468,68.359,20.252,49.862,7.290,17.671,105.955,93.329,12.104,0.978,-440.990)
)

# Period-one base arrays start with the Jan-Nov 2027 portion. Add one month of the last reported quarter.
$decRD = ([decimal]83.346 - [decimal]7.4 - $q3DA) / 3
$decGA = ([decimal]46.142 - [decimal]7.0) / 3
$decSBC = [decimal]14.396 / 3
$decCollab = [decimal]7.163 / 3
$decCapex = ($nineMonthCapex - $sixMonthCapex) / 3
$decDA = $q3DA / 3

# Volumes are constructed from existing eligible cohorts and new eligible cohorts, allocated once per program.
$haeUsBacklog = [decimal[]]@(100,375,605,670,570,445,325,236,174,165)
$haeUsNew = [decimal[]]@(20,55,95,110,130,135,145,154,156,160)
$haeExBacklog = [decimal[]]@(0,0,100,245,345,380,365,335,302,308)
$haeExNew = [decimal[]]@(0,0,20,55,105,145,170,175,178,182)
$cmBacklog = [decimal[]]@(0,0,0,300,1100,1850,2200,2100,1800,1450)
$cmNew = [decimal[]]@(0,0,0,100,450,1150,2000,2800,3550,4000)
$pnBacklog = [decimal[]]@(0,0,145,370,560,630,575,470,365,365)
$pnNew = [decimal[]]@(0,0,35,110,220,320,375,430,470,485)
$cmSoloVolume = [decimal[]]@(0,0,0,250,950,2200,3400,4300,4900,5010)
$pnSoloVolume = [decimal[]]@(0,0,105,300,530,700,775,788,790,805)
$pnIncrementInCardiac = [decimal]0.75
$haeUsPrice = [decimal]0.900
$haeExPrice = [decimal]0.520
$cmPrice = [decimal]0.580
$pnPrice = [decimal]0.640
$haeInflation = [decimal]0.01
$attrInflation = [decimal]0.005
$ipPriceHaircut = [decimal[]]@(0,0,0,0.02,0.04,0.06,0.08,0.10,0.12,0.12)
$ipRoyalty = [decimal]0.045
$ipAccessFee = [decimal]20
$haeCogs = [decimal[]]@(0.255,0.235,0.213,0.195,0.181,0.174,0.170,0.170,0.172,0.174)
$cmCogs = [decimal[]]@(0,0,0,0.210,0.183,0.163,0.150,0.145,0.145,0.148)
$pnCogs = [decimal[]]@(0,0,0.233,0.210,0.192,0.176,0.167,0.164,0.164,0.167)
$haeVariableRD = [decimal]0.045
$cmVariableRD = [decimal]0.05
$pnVariableRD = [decimal]0.06
$haeVariableGA = [decimal]0.10
$cmVariableGA = [decimal]0.09
$pnVariableGA = [decimal]0.10
$variableSBC = [decimal]0.012
$regenShare = [decimal]0.25
$otherCollabBase = [decimal]5

$legacyWC = [decimal[]]@(-23,-20,-16,-14,-13,-12,-11,-10,-9,-9.18)
$pivotWC = [decimal[]]@(-24,-18,-12,-8,-6,-5,-4,-3,-2,-2.02)
$productWC = [decimal[]]@(0.19,0.19,0.18,0.175,0.17,0.16,0.155,0.15,0.14,0.14)
$collabWC = [decimal]0.10
$fixedCapex = [decimal[]]@(3.7,7,10,12,16,17,16,14,12,12.24)
$variableCapex = [decimal[]]@(0.020,0.020,0.019,0.016,0.014,0.013,0.012,0.011,0.010,0.010)
$fixedDA = [decimal[]]@(5.6,6,6,7,8.5,9.5,10,10.5,10.5,10.71)
$variableDA = [decimal]0.007
$pivotCapex = [decimal[]]@(2.2,1.8,1.3,1.1,0.9,0.8,0.8,0.8,0.8,0.808)
$pivotDA = [decimal[]]@(5.2,4.4,3,2,1.3,0.9,0.8,0.8,0.8,0.808)

# HAE, cardiac ATTR, PN-only ATTR, and an ATTR-only financing bridge change the operating footprint.
$profiles = @{
    HaeCardiac = @{
        HAE = $true; CM = $true; PN = $true; FixedAttrAllocation = [decimal]0.55
        Growth = [decimal]0.02; CapitalScale = [decimal]1; AccessYear = 2
        RD = [decimal[]]@(270,280,240,195,180,165,150,140,135,137.7)
        GA = [decimal[]]@(150,166,161,170,175,170,162,159,154,157.08)
        SBC = [decimal[]]@(51,52,50,48,44,42,40,38,36,36.72)
        Collab = [decimal[]]@(25.6,30,24,15,8,6,6,6,6,6.12)
    }
    HaeNeuropathy = @{
        HAE = $true; CM = $false; PN = $true; FixedAttrAllocation = [decimal]0.35
        Growth = [decimal]0.02; CapitalScale = [decimal]0.85; AccessYear = 2
        RD = [decimal[]]@(270,265,205,155,130,120,114,110,108,110.16)
        GA = [decimal[]]@(150,158,143,135,128,123,118,115,113,115.26)
        SBC = [decimal[]]@(51,50,46,40,35,32,30,29,28,28.56)
        Collab = [decimal[]]@(25.6,26,17,10,6,6,6,6,6,6.12)
    }
    HaeOnly = @{
        HAE = $true; CM = $false; PN = $false; FixedAttrAllocation = [decimal]0
        Growth = [decimal]0.015; CapitalScale = [decimal]0.8; AccessYear = 2
        RD = [decimal[]]@(260,235,165,125,110,105,100,96,95,96.425)
        GA = [decimal[]]@(150,148,129,112,105,101,97,94,92,93.38)
        SBC = [decimal[]]@(49,47,40,33,29,27,25,24,23,23.345)
        Collab = [decimal[]]@(25.6,22,10,5,5,5,5,5,5,5.075)
    }
    CardiacOnly = @{
        HAE = $false; CM = $true; PN = $true; FixedAttrAllocation = [decimal]0.72
        Growth = [decimal]0.02; CapitalScale = [decimal]0.9; AccessYear = 3
        RD = [decimal[]]@(255,270,225,180,160,148,135,125,120,122.4)
        GA = [decimal[]]@(132,112,105,125,139,138,136,132,131,133.62)
        SBC = [decimal[]]@(48,46,43,40,37,35,34,34,33,33.66)
        Collab = [decimal[]]@(25.6,29,25,15,8,5,5,5,5,5.10)
    }
    NeuropathyOnly = @{
        HAE = $false; CM = $false; PN = $true; FixedAttrAllocation = [decimal]0.60
        Growth = [decimal]0.015; CapitalScale = [decimal]0.7; AccessYear = 3
        RD = [decimal[]]@(250,228,165,128,110,98,88,80,76,77.14)
        GA = [decimal[]]@(127,100,90,81,77,75,72,70,68,69.02)
        SBC = [decimal[]]@(46,40,34,29,25,22,20,19,18,18.27)
        Collab = [decimal[]]@(25.6,26,17,10,5,5,5,5,5,5.075)
    }
    Pivot = @{
        HAE = $false; CM = $false; PN = $false; FixedAttrAllocation = [decimal]0
        Growth = [decimal]0.01; CapitalScale = [decimal]1; AccessYear = 0
        RD = [decimal[]]@(173,65,32,24,18,15,13,12,12,12.12)
        GA = [decimal[]]@(105,40,23,18,15,14,12,11,11,11.11)
        SBC = [decimal[]]@(35,17,10,7,5,4,3,2.5,2.5,2.525)
        Collab = [decimal[]]@(21.6,15,14,17,21,25,31,36,39,39.39)
    }
}

$outcomes = [ordered]@{
    A = @('Protected HAE Cardiac','HaeCardiac',$false,[decimal]0.10)
    B = @('Exposed HAE Cardiac','HaeCardiac',$true,[decimal]0.15)
    C = @('Protected HAE Neuropathy','HaeNeuropathy',$false,[decimal]0.05)
    D = @('Exposed HAE Neuropathy','HaeNeuropathy',$true,[decimal]0.10)
    E = @('Protected HAE Franchise','HaeOnly',$false,[decimal]0.15)
    F = @('Exposed HAE Franchise','HaeOnly',$true,[decimal]0.25)
    G = @('Protected Cardiac Franchise','CardiacOnly',$false,[decimal]0.01)
    H = @('Exposed Cardiac Franchise','CardiacOnly',$true,[decimal]0.04)
    I = @('Protected Neuropathy Franchise','NeuropathyOnly',$false,[decimal]0.01)
    J = @('Exposed Neuropathy Franchise','NeuropathyOnly',$true,[decimal]0.04)
    K = @('Funded Pipeline Pivot','Pivot',$false,[decimal]0.05)
    L = @('Creditor Resolution','Default',$false,[decimal]0.05)
}

$approvalLoan = [decimal]75
$delayedCommitments = [decimal]225
$commitmentFee = [decimal]0.005
$drawFee = [decimal]0.01
$baseCoupon = [decimal]0.105
$refiCoupon = [decimal]0.095
$pivotRefiCoupon = [decimal]0.11
$exitFee = [decimal]0.0475
$refiPeriod = 5
$refiPeriodOldFraction = [decimal]0.75
$federalRate = [decimal]0.21
$otherTaxRate = [decimal]0.04
$taxAvailability = [decimal]0.50
$oldFederalNOL = [decimal]36.9 * $taxAvailability
$interimBookLossForTax = [decimal]400
$postFederalNOL = ([decimal]1634.4 + $interimBookLossForTax) * $taxAvailability
$otherNOL = ([decimal]1678.0 + $interimBookLossForTax) * $taxAvailability
$federalCredits = [decimal]175.5 * $taxAvailability
$otherCredits = [decimal]86.4 * $taxAvailability
$newNOLFraction = [decimal]0.85
$annualNOLIncomeLimit = [decimal]0.8
$taxCreditUseLimit = [decimal]0.25
$oldNOLAndFederalCreditsExpire = 8
$otherCreditsExpire = 3
$preFadePeriod = 7
$workingsPrecision = [decimal]0.0000001

$defaultPeriod = 2
$defaultCash = [decimal]35
$defaultWorkingAndFixedAssetProceeds = [decimal]12
$defaultInvestmentProceeds = [decimal]4
$defaultWindDown = [decimal]25
$defaultOtherSeniorClaims = [decimal]48

# Refute parameters. The block above contains prior disclosed driver inputs only.
$legacyRunoff = [decimal]0.85
$terminalYears = 400
$interestLimit = [decimal]0.30
$receiptsTest2026 = [decimal]32
$receiptsTestIndex = [decimal]0.02
$calendar2026Receipts = [decimal]29.870 + [decimal]7.163
$janBrooklinePayment = [decimal]3.9 / 2

# Filed FY 2025, nine months 2025, nine months 2026. USD millions.
$trailingBridge = [ordered]@{
    Collaboration = [decimal[]]@(67.671,44.654,29.870)
    RD = [decimal[]]@(388.861,300.209,246.678)
    GA = [decimal[]]@(119.800,86.725,118.809)
    NetIncome = [decimal[]]@(-412.694,-316.908,-330.350)
    DA = [decimal[]]@(9.767,7.387,6.207)
    Capex = [decimal[]]@(1.129,1.003,2.776)
    SBC = [decimal[]]@(80.219,63.480,45.950)
    AccountsReceivableCash = [decimal[]]@(-0.951,-2.533,1.969)
    PrepaidsCash = [decimal[]]@(-26.352,-17.662,-11.188)
    AccountsPayableCash = [decimal[]]@(5.987,-0.972,-9.167)
    AccruedExpensesCash = [decimal[]]@(-5.271,-14.298,-3.093)
    DeferredRevenueCash = [decimal[]]@(-28.111,-14.131,-7.290)
    CashFromOperations = [decimal[]]@(-394.736,-325.451,-285.889)
}

$publishedBase = [decimal[]]@(66.5407,48.2700,18.0757,11.5323,8.1341,3.8327,41.6696,28.6298,-1.0050,-3.3768,0.1083,-0.5726)
$publishedFreeze = [decimal[]]@(64.9252,48.0903,19.2163,13.3044,9.3871,5.5424,36.8363,25.2318,0,0,0,0)

function Get-Factor([decimal]$r, [int]$n) {
    $product = [decimal]1
    for ($j=0; $j -lt $n; $j++) { $product *= 1 + $r }
    $product
}

if ([decimal]121 / (Get-Factor 0.10 2) -ne 100 -or $rate -ne [decimal]0.0934) {
    throw 'Known discount and rate check failed.'
}

$trailing = [ordered]@{}
foreach ($line in $trailingBridge.Keys) {
    $a = $trailingBridge[$line]
    $trailing[$line] = $a[0] - $a[1] + $a[2]
}
$trailing['EBIT'] = $trailing.Collaboration - $trailing.RD - $trailing.GA
$trailing['WCInvestment'] = -($trailing.AccountsReceivableCash + $trailing.PrepaidsCash +
    $trailing.AccountsPayableCash + $trailing.AccruedExpensesCash + $trailing.DeferredRevenueCash)
$cashAtValuation = $septLiquidity - (($sixMonthCFO - $nineMonthCFO) + ($nineMonthCapex - $sixMonthCapex)) * $stubFraction
$assetAddback = $cashAtValuation + $kyverna + $privateInvestment * $privateRecovery - $minCash
$wcOpening = ($septAR + $septPrepaid) - ($septAP + $septAccrued)
$ppeOpening = $septPPE + ($nineMonthCapex - $sixMonthCapex - $q3DA) * $stubFraction
$leaseOpening = ($septLeaseAssets - $septLeaseDebt) - $leasePrepayUsePerYear * $stubFraction / 4
$fixedOpBalances = $minCash + $restricted + $otherOpAssets
$debtShare = $initialDebt / ($fixedOpBalances + $wcOpening + $septPPE + $septLeaseAssets - $septLeaseDebt)
$p10HaeUsDoses = $haeUsBacklog[9]+$haeUsNew[9]
$p10HaeExDoses = $haeExBacklog[9]+$haeExNew[9]
$p10HaeGrossPrice = ($p10HaeUsDoses*$haeUsPrice+$p10HaeExDoses*$haeExPrice) *
    (Get-Factor $haeInflation 9) / ($p10HaeUsDoses+$p10HaeExDoses)
$p10CmGrossPrice = $cmPrice*(Get-Factor $attrInflation 9)
$p10HaeMarginIncrement = 1-$haeCogs[9]/$p10HaeGrossPrice-$haeVariableRD-$haeVariableGA-$variableSBC-$variableDA
$p10CmBeforeShare = 1-$cmCogs[9]/$p10CmGrossPrice-$cmVariableRD-$cmVariableGA
$p10CmMarginIncrement = $p10CmBeforeShare-$variableSBC-$variableDA-
    $regenShare*($p10CmBeforeShare-$profiles.HaeCardiac.FixedAttrAllocation*($variableSBC+$variableDA))

function Get-Value([string]$id,[decimal]$r,[int]$revision,[bool]$noNewDebt,[bool]$frozen) {
    if ($id -eq 'L') {
        $recovery = $defaultCash + $defaultWorkingAndFixedAssetProceeds + $defaultInvestmentProceeds -
            $defaultWindDown - $defaultOtherSeniorClaims - $initialDebt * (1 + $exitFee)
        $unfloored = $recovery / (Get-Factor $r $defaultPeriod) / $shares
        return [pscustomobject]@{ Raw=$unfloored; Value=[math]::Max([decimal]0,$unfloored) }
    }

    $descriptor = $outcomes[$id]
    $op = $profiles[$descriptor[1]]
    $isPivot = $descriptor[1] -eq 'Pivot'
    $couponAfter2031 = $refiCoupon
    if ($isPivot) { $couponAfter2031 = $pivotRefiCoupon }
    $debt = $initialDebt
    $undrawn = $delayedCommitments
    $workingCapital = $wcOpening
    $equipment = $ppeOpening
    $lease = $leaseOpening
    $equity = $fixedOpBalances + $workingCapital + $equipment + $lease - $debt
    $oldNol = $oldFederalNOL
    $newNol = $postFederalNOL
    $regionalNol = $otherNOL
    $nationalCredit = $federalCredits
    $regionalCredit = $otherCredits
    $disallowedInterest = [decimal]0
    $receipts = [decimal[]]@(57.877,67.671,$calendar2026Receipts)
    $limitAmount = $receiptsTest2026
    $discountFactor = [decimal]1
    $forecastPV = [decimal]0
    $years = for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $volume = [decimal[]]@(0,0,0,0)
        if ($op.HAE) {
            $volume[0] = $haeUsBacklog[$i] + $haeUsNew[$i]
            $volume[1] = $haeExBacklog[$i] + $haeExNew[$i]
        }
        if ($op.CM) {
            $volume[2] = $cmSoloVolume[$i]
            if ($op.HAE) { $volume[2] = $cmBacklog[$i] + $cmNew[$i] }
        }
        if ($op.PN) {
            $volume[3] = $pnSoloVolume[$i]
            if ($op.HAE) { $volume[3] = $pnBacklog[$i] + $pnNew[$i] }
            if ($op.CM) { $volume[3] *= $pnIncrementInCardiac }
        }
        $priceMultiplier = [decimal]1
        $royaltyRate = [decimal]0
        $licenseFee = [decimal]0
        if ($descriptor[2]) {
            $priceMultiplier -= $ipPriceHaircut[$i]
            if ($period -ge $op.AccessYear) { $royaltyRate = $ipRoyalty }
            if ($period -eq $op.AccessYear) { $licenseFee = $ipAccessFee }
        }
        $paidPrice = [decimal[]]@($haeUsPrice,$haeExPrice,$cmPrice,$pnPrice)
        $manufacture = [decimal[]]@($haeCogs[$i],$haeCogs[$i],$cmCogs[$i],$pnCogs[$i])
        $sellRD = [decimal[]]@($haeVariableRD,$haeVariableRD,$cmVariableRD,$pnVariableRD)
        $sellGA = [decimal[]]@($haeVariableGA,$haeVariableGA,$cmVariableGA,$pnVariableGA)
        $sales = [decimal[]]@(0,0,0,0)
        $productRevenue = [decimal]0
        $totalDirectCost = [decimal]0
        $productContributionATTR = [decimal]0
        for ($k=0; $k -lt 4; $k++) {
            $priceGrowth = $haeInflation
            if ($k -ge 2) { $priceGrowth = $attrInflation }
            $sales[$k] = $volume[$k] * $paidPrice[$k] * (Get-Factor $priceGrowth $i) * $priceMultiplier
            $direct = $volume[$k] * $manufacture[$k] + $sales[$k] * ($sellRD[$k]+$sellGA[$k]+$royaltyRate)
            $productRevenue += $sales[$k]
            $totalDirectCost += $direct
            if ($k -ge 2) { $productContributionATTR += $sales[$k] - $direct }
        }
        $collaboration = $op.Collab[$i]
        $fixedRD = $op.RD[$i]
        $fixedGA = $op.GA[$i]
        $sbcExpense = $op.SBC[$i] + $productRevenue * $variableSBC
        $wcBase = $legacyWC[$i]
        $capex = $fixedCapex[$i] * $op.CapitalScale + $variableCapex[$i] * $productRevenue
        $dAndA = $fixedDA[$i] * $op.CapitalScale + $variableDA * $productRevenue
        if ($isPivot) { $wcBase=$pivotWC[$i]; $capex=$pivotCapex[$i]; $dAndA=$pivotDA[$i] }
        if ($i -eq 0) {
            $fixedRD += $decRD; $fixedGA += $decGA; $sbcExpense += $decSBC
            $collaboration += $decCollab; $capex += $decCapex; $dAndA += $decDA
        }
        $revenue = $productRevenue + $collaboration
        $nextWC = $wcBase + $productRevenue * $productWC[$i] + $collaboration * $collabWC
        $shared = [decimal]0
        if ($sales[2] + $sales[3] -gt 0) {
            $unreimbursedFixed = [math]::Max([decimal]0, $op.FixedAttrAllocation *
                ($fixedRD+$fixedGA+$dAndA+$sbcExpense) - [math]::Max([decimal]0,$collaboration-$otherCollabBase))
            $commercialResult = $productContributionATTR - $unreimbursedFixed
            if ($revision -lt 3) { $commercialResult = [math]::Max([decimal]0,$commercialResult) }
            $shared = $regenShare * $commercialResult
        }
        $ebit = $revenue - ($totalDirectCost+$fixedRD+$fixedGA+$sbcExpense+$dAndA+$shared+$licenseFee)
        if ($period -eq $preFadePeriod) {
            $steadyRatios = [decimal[]]@(($ebit/$revenue),($capex/$revenue),($dAndA/$revenue),($nextWC/$revenue))
        }
        if ($frozen -and $period -gt $preFadePeriod) {
            $ebit=$revenue*$steadyRatios[0]; $capex=$revenue*$steadyRatios[1]
            $dAndA=$revenue*$steadyRatios[2]; $nextWC=$revenue*$steadyRatios[3]
        }

        $draw = [decimal]0
        if ($period -eq 1 -and $op.HAE -and !$noNewDebt) { $draw=$approvalLoan }
        $fees = [decimal]0
        if ($period -le 2) { $fees = $undrawn * $commitmentFee }
        if ($period -eq 3) { $fees = $undrawn * $commitmentFee / 3 }
        $fees += $draw * $drawFee
        $coupon = $baseCoupon
        if ($period -eq $refiPeriod) {
            $coupon = $baseCoupon*$refiPeriodOldFraction + $couponAfter2031*(1-$refiPeriodOldFraction)
            $fees += $debt*$exitFee
        }
        if ($period -gt $refiPeriod) { $coupon=$couponAfter2031 }
        $interest = $debt*$coupon
        $pretaxIncome = $ebit - $fees - $interest
        $federalTaxable = $pretaxIncome
        $limitAmount *= 1 + $receiptsTestIndex
        if ($revision -ge 4) {
            $interestExpense = $interest + $disallowedInterest
            $allowable = $interestExpense
            if (($receipts[0]+$receipts[1]+$receipts[2])/3 -gt $limitAmount) {
                $allowable = [math]::Min($interestExpense,[math]::Max([decimal]0,$interestLimit*($ebit+$dAndA)))
            }
            $disallowedInterest = $interestExpense - $allowable
            $federalTaxable = $ebit - $fees - $allowable
        }
        $receipts = [decimal[]]@($receipts[1],$receipts[2],$revenue)
        $debt += $draw
        $undrawn -= $draw

        if ($period -eq $oldNOLAndFederalCreditsExpire) { $oldNol=0; $nationalCredit /= 2 }
        if ($period -eq $otherCreditsExpire) { $regionalCredit /= 2 }
        $fed = [decimal]0
        $regional = [decimal]0
        if ($federalTaxable -lt 0) {
            $newNol += -$federalTaxable*$newNOLFraction
        } else {
            $useOld = [math]::Min($oldNol,$federalTaxable)
            $oldNol -= $useOld
            $afterOld = $federalTaxable - $useOld
            $useNew = [math]::Min($newNol,$annualNOLIncomeLimit*$afterOld)
            $newNol -= $useNew
            $beforeCredit = $federalRate*($afterOld-$useNew)
            $credit = [math]::Min($nationalCredit,$taxCreditUseLimit*$beforeCredit)
            $nationalCredit -= $credit
            $fed = $beforeCredit - $credit
        }
        if ($pretaxIncome -lt 0) {
            $regionalNol += -$pretaxIncome*$newNOLFraction
        } else {
            $useRegional = [math]::Min($regionalNol,$pretaxIncome*$annualNOLIncomeLimit)
            $regionalNol -= $useRegional
            $beforeCredit = $otherTaxRate*($pretaxIncome-$useRegional)
            $credit = [math]::Min($regionalCredit,$taxCreditUseLimit*$beforeCredit)
            $regionalCredit -= $credit
            $regional = $beforeCredit - $credit
        }
        $net = $pretaxIncome - $fed - $regional
        $endLease = [math]::Max([decimal]0,$lease-$leasePrepayUsePerYear)
        if ($revision -ge 5 -and $period -eq 1) { $endLease += $janBrooklinePayment }
        $investment = ($capex-$dAndA) + ($nextWC-$workingCapital) + ($endLease-$lease)
        $ownerCash = $net - $investment + $draw
        $discountFactor *= 1 + $r
        $forecastPV += $ownerCash / $discountFactor
        $equity += $net - $ownerCash
        $equipment += $capex-$dAndA
        $workingCapital = $nextWC
        $lease = $endLease
        $assetCheck = $fixedOpBalances+$workingCapital+$lease+$equipment
        if ([math]::Abs($assetCheck-$equity-$debt)-gt $workingsPrecision -or $equipment -lt 0) { throw "Unbalanced $id P$period." }
        [pscustomobject]@{
            P=$period; Revenue=$revenue; Cash=$ownerCash; Sales=$sales; EBIT=$ebit; DA=$dAndA
            NetIncome=$net; Tax=$fed+$regional; Share=$shared; Investment=$investment; Draw=$draw
            WC=$workingCapital; PPE=$equipment; Lease=$lease; Debt=$debt; Equity=$equity
        }
    }

    $last = $years[9]
    $margin = $last.EBIT / $last.Revenue
    $stableRevenue = $last.Revenue
    $runoffRevenue = [decimal]0
    if ($revision -ge 2) {
        # Carry forward P10 new-eligible flow and collaboration. Standalone ATTR uses the paired cohort mix.
        $legacyShares = [decimal[]]@(
            ($haeUsBacklog[9]/($haeUsBacklog[9]+$haeUsNew[9])),
            ($haeExBacklog[9]/($haeExBacklog[9]+$haeExNew[9])),
            ($cmBacklog[9]/($cmBacklog[9]+$cmNew[9])),
            ($pnBacklog[9]/($pnBacklog[9]+$pnNew[9]))
        )
        for ($k=0; $k -lt 4; $k++) { $runoffRevenue += $last.Sales[$k]*$legacyShares[$k] }
        $stableRevenue -= $runoffRevenue
    }
    $steadyEbit = $margin * $stableRevenue
    $growth = $op.Growth
    $matureTax = $federalRate+$otherTaxRate
    $termDebtShare = $debtShare
    if ($noNewDebt) { $termDebtShare=0 }
    $p11Ebit = $steadyEbit*(1+$growth)
    $p11Nopat = $p11Ebit-[math]::Max([decimal]0,$p11Ebit)*$matureTax
    $p11Investment = $growth/$r*$p11Nopat
    $p11NewDebt = $termDebtShare*$p11Investment
    $p11Interest = $debt*$couponAfter2031
    $p11NetIncome = $p11Ebit-$p11Interest-[math]::Max([decimal]0,($p11Ebit-$p11Interest))*$matureTax
    $terminal = ($p11NetIncome - $p11Investment + $p11NewDebt)/($r-$growth)
    if ($revision -ge 1) {
        $terminal = [decimal]0
        $terminalFactor = [decimal]1
        $tailValue = $runoffRevenue
        $previousTail = $runoffRevenue
        $tailWC = $productWC[9]
        if ($frozen) { $tailWC = $steadyRatios[3] }
        $currentVolume = $stableRevenue
        $closingDebt = $debt
        $reinvestmentFraction = $growth/$r
        $daRatio = $last.DA/$last.Revenue
        for ($future=1; $future -le $terminalYears; $future++) {
            $currentVolume *= 1+$growth
            $tailValue *= $legacyRunoff
            $periodEbit = $margin*($currentVolume+$tailValue)
            $steadyPeriodEbit = $margin*$currentVolume
            $recurringReinvestment = $reinvestmentFraction*($steadyPeriodEbit -
                [math]::Max([decimal]0,$steadyPeriodEbit)*$matureTax)
            if ($future -eq 1 -and [math]::Abs($recurringReinvestment-$p11Investment) -gt $workingsPrecision) {
                throw "P11 reinvestment failed the g/R check for $id."
            }
            $wcReleased = $tailWC*($previousTail-$tailValue)
            $previousTail = $tailValue
            $futureDraw = $termDebtShare*$recurringReinvestment
            $interestDue = $closingDebt*$couponAfter2031
            $deductible = $interestDue
            if ($revision -ge 4 -and !$isPivot) {
                $deductible = [math]::Min($interestDue,[math]::Max([decimal]0,
                    $interestLimit*($periodEbit+$daRatio*($currentVolume+$tailValue))))
            }
            $net = $periodEbit-$interestDue -
                [math]::Max([decimal]0,($periodEbit-$deductible))*$federalRate -
                [math]::Max([decimal]0,($periodEbit-$interestDue))*$otherTaxRate
            $cash = $net-$recurringReinvestment+$futureDraw+$wcReleased
            $terminalFactor *= 1+$r
            $terminal += $cash/$terminalFactor
            $closingDebt += $futureDraw
        }
        if ([math]::Abs($cash/$terminalFactor) -gt [decimal]0.00001) { throw "Terminal tail did not converge for $id." }
        if ($revision -eq 1 -and $id -eq 'A') {
            $closed = ($p11NetIncome-$p11Investment+$p11NewDebt)/($r-$growth) -
                $couponAfter2031*(1-$matureTax)*($p11NewDebt-$growth*$debt)/($r*($r-$growth))
            if ([math]::Abs($closed-$terminal) -gt [decimal]0.001) { throw 'Terminal debt cross-check failed.' }
        }
    }
    $unfloored = ($forecastPV+$terminal/$discountFactor+$assetAddback)/$shares
    [pscustomobject]@{
        Raw=$unfloored; Value=[math]::Max([decimal]0,$unfloored); PV=$forecastPV; TV=$terminal
        Runoff=$runoffRevenue; Stable=$stableRevenue; P11NOPAT=$p11Nopat; P11Investment=$p11Investment
        P11Debt=$p11NewDebt; Rows=$years
    }
}

$probTotal = [decimal]0
$oldTotal = [decimal]0
$stepTotals = [decimal[]]@(0,0,0,0,0,0)
$out = foreach ($id in $outcomes.Keys) {
    $prob = $outcomes[$id][3]
    $probTotal += $prob
    $v = for ($step=0; $step -le 5; $step++) { Get-Value $id $rate $step $false $false }
    $expected = $publishedBase[[int][char]$id - [int][char]'A']
    if ([math]::Abs($v[0].Raw - $expected) -gt [decimal]0.000051) { throw "Pre-correction replication failed for $id. Rebuilt $($v[0].Raw) expected $expected." }
    for ($step=0; $step -le 5; $step++) { $stepTotals[$step] += $prob*$v[$step].Value }
    $base = $v[0]
    $last = $v[5]
    $lower = Get-Value $id ($rate-[decimal]0.01) 5 $false $false
    $upper = Get-Value $id ($rate+[decimal]0.01) 5 $false $false
    $noNew = Get-Value $id $rate 5 $true $false
    $freeze = Get-Value $id $rate 5 $false $true
    $oldFreeze = Get-Value $id $rate 0 $false $true
    if ([math]::Abs($oldFreeze.Value - $publishedFreeze[[int][char]$id - [int][char]'A']) -gt [decimal]0.000051) {
        throw "Pre-fade replication failed for $id."
    }
    $periodOne = $null
    $largestCashRequirement = [decimal]0
    if ($last.Rows) {
        $periodOne = $last.Rows[0].Cash
        $cumulative = [decimal]0
        foreach ($periodResult in $last.Rows) {
            $cumulative += $periodResult.Cash
            $largestCashRequirement = [math]::Max($largestCashRequirement,-$cumulative)
        }
    }
    [pscustomobject][ordered]@{
        ID=$id; P=$prob; Old=$base.Value; Raw=$base.Raw
        R1=$v[1].Value; R2=$v[2].Value; R3=$v[3].Value; R4=$v[4].Value; R5=$last.Value
        NewRaw=$last.Raw; Down=$lower.Value; Up=$upper.Value; NoDebt=$noNew.Value; Freeze=$freeze.Value
        OldFreeze=$oldFreeze.Value; Stable=$last.Stable; Runoff=$last.Runoff; NOPAT=$last.P11NOPAT
        Invest=$last.P11Investment; Draw=$last.P11Debt; PV=$last.PV; TV=$last.TV
        Margin=if ($last.Rows) { $last.Rows[9].EBIT/$last.Rows[9].Revenue } else { $null }
        P1Cash=$periodOne; PeakCumulativeCashUse=$largestCashRequirement
    }
}
if ($probTotal -ne 1) { throw 'Probabilities do not sum to one.' }

'Filed-history TTM recomputation'
[pscustomobject]$trailing | Format-List
"Rate $rate | November liquidity $cashAtValuation | excess $assetAddback | L $debtShare | P $probTotal"
'A P10 incremental EBIT per revenue dollar before capacity step: HAE {0:F6}, CM {1:F6}' -f $p10HaeMarginIncrement,$p10CmMarginIncrement
for ($step=0; $step -le 5; $step++) {
    $effect = [decimal]0
    if ($step -gt 0) { $effect = $stepTotals[$step]-$stepTotals[$step-1] }
    'Step {0} weighted {1:F9} effect {2:+0.000000000;-0.000000000;0.000000000}' -f $step,$stepTotals[$step],$effect
}
$columns = $out[0].PSObject.Properties.Name
$formatted = foreach ($scenario in $out) {
    $formattedRow = [ordered]@{}
    foreach ($property in $columns) {
        $value = $scenario.$property
        if ($value -is [decimal]) { $value = '{0:F6}' -f $value }
        $formattedRow[$property]=$value
    }
    [pscustomobject]$formattedRow
}
$formatted | Format-Table ID,P,Old,Raw,R1,R2,R3,R4,R5,NewRaw,Down,Up,NoDebt,Freeze,OldFreeze -AutoSize
$formatted | Format-Table ID,Stable,Runoff,NOPAT,Invest,Draw,PV,TV,Margin,P1Cash,PeakCumulativeCashUse -AutoSize
