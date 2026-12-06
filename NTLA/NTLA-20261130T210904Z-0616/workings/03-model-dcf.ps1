param([switch]$Schedules, [switch]$Report)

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

function Get-DiscountDivisor([decimal]$discount, [int]$period) {
    $factor = [decimal]1
    for ($index = 0; $index -lt $period; $index++) {
        $factor *= 1 + $discount
    }
    $factor
}

if (([decimal]121 / (Get-DiscountDivisor 0.10 2)) -ne [decimal]100 -or
    $rate -ne [decimal]0.0934) { throw 'Known discount or decimal rate check failed.' }

$q3CFO = $nineMonthCFO - $sixMonthCFO
$q3Capex = $nineMonthCapex - $sixMonthCapex
$liquidity = $septLiquidity + ($q3CFO - $q3Capex) * $stubFraction
$excess = $liquidity - $minCash + $kyverna + $privateInvestment * $privateRecovery
$openingWC = $septAR + $septPrepaid - $septAP - $septAccrued
$septNetLease = $septLeaseAssets - $septLeaseDebt
$investedSept = $minCash + $openingWC + $septPPE + $septNetLease + $restricted + $otherOpAssets
$leverage = $initialDebt / $investedSept
$openingPPE = $septPPE + ($q3Capex - $q3DA) * $stubFraction
$openingLease = $septNetLease - $leasePrepayUsePerYear * $stubFraction / 4
$openingAssets = $minCash + $openingWC + $openingPPE + $openingLease + $restricted + $otherOpAssets

$historicIC = foreach ($balance in $historical) {
    $minCash + $balance[0] + $balance[1] - $balance[2] - $balance[3] - $balance[4] +
        $balance[5] + $balance[6] - $balance[7] + $balance[8] + $balance[9]
}
$roic2024 = $historical[1][10] / (($historicIC[0] + $historicIC[1]) / 2)
$roic2025 = $historical[2][10] / (($historicIC[1] + $historicIC[2]) / 2)

function Get-Model([string]$id, [decimal]$discount, [bool]$noBorrow, [bool]$freeze) {
    $scenario = $outcomes[$id]
    $profile = $profiles[$scenario[1]]
    $exposed = $scenario[2]
    $pivot = $scenario[1] -eq 'Pivot'
    $termCoupon = $refiCoupon
    if ($pivot) { $termCoupon = $pivotRefiCoupon }
    $wc = $openingWC
    $ppe = $openingPPE
    $lease = $openingLease
    $equity = $openingAssets - $initialDebt
    $debt = $initialDebt
    $fundedDraws = [decimal]0
    $oldLoss = $oldFederalNOL
    $federalLoss = $postFederalNOL
    $localLoss = $otherNOL
    $federalCredit = $federalCredits
    $localCredit = $otherCredits
    $pv = [decimal]0
    $factor = [decimal]1
    $priceHAE = [decimal]1
    $priceATTR = [decimal]1
    $prefade = $null

    $rows = for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        $nextWC = $legacyWC[$i]
        $usPatients = [decimal]0
        $intlPatients = [decimal]0
        $cmPatients = [decimal]0
        $pnPatients = [decimal]0
        if ($profile.HAE) {
            $usPatients = $haeUsBacklog[$i] + $haeUsNew[$i]
            $intlPatients = $haeExBacklog[$i] + $haeExNew[$i]
        }
        if ($profile.CM) {
            $cmPatients = $cmSoloVolume[$i]
            if ($profile.HAE) { $cmPatients = $cmBacklog[$i] + $cmNew[$i] }
        }
        if ($profile.PN) {
            $pnPatients = $pnSoloVolume[$i]
            if ($profile.HAE) { $pnPatients = $pnBacklog[$i] + $pnNew[$i] }
            if ($profile.CM) { $pnPatients *= $pnIncrementInCardiac }
        }
        $priceFactor = [decimal]1
        if ($exposed) { $priceFactor -= $ipPriceHaircut[$i] }
        $haeSales = ($usPatients * $haeUsPrice + $intlPatients * $haeExPrice) * $priceHAE * $priceFactor
        $cmSales = $cmPatients * $cmPrice * $priceATTR * $priceFactor
        $pnSales = $pnPatients * $pnPrice * $priceATTR * $priceFactor
        $product = $haeSales + $cmSales + $pnSales
        $collab = $profile.Collab[$i]
        $baseRD = $profile.RD[$i]
        $baseGA = $profile.GA[$i]
        $sbc = $profile.SBC[$i] + $variableSBC * $product
        $capex = $fixedCapex[$i] * $profile.CapitalScale + $variableCapex[$i] * $product
        $da = $fixedDA[$i] * $profile.CapitalScale + $variableDA * $product
        if ($pivot) {
            $capex = $pivotCapex[$i]
            $da = $pivotDA[$i]
            $nextWC = $pivotWC[$i]
        }
        if ($period -eq 1) {
            $collab += $decCollab
            $baseRD += $decRD
            $baseGA += $decGA
            $sbc += $decSBC
            $capex += $decCapex
            $da += $decDA
        }
        $revenue = $product + $collab
        $nextWC += $productWC[$i] * $product + $collabWC * $collab
        $haeManufacturing = ($usPatients + $intlPatients) * $haeCogs[$i]
        $attrManufacturing = $cmPatients * $cmCogs[$i] + $pnPatients * $pnCogs[$i]
        $haeRoyalties = [decimal]0
        $attrRoyalties = [decimal]0
        $accessCost = [decimal]0
        if ($exposed) {
            if ($period -ge $profile.AccessYear) {
                $haeRoyalties = $haeSales * $ipRoyalty
                $attrRoyalties = ($cmSales + $pnSales) * $ipRoyalty
            }
            if ($period -eq $profile.AccessYear) { $accessCost = $ipAccessFee }
        }
        $attrRD = $cmVariableRD * $cmSales + $pnVariableRD * $pnSales
        $attrGA = $cmVariableGA * $cmSales + $pnVariableGA * $pnSales
        $rd = $baseRD + $haeVariableRD * $haeSales + $attrRD
        $ga = $baseGA + $haeVariableGA * $haeSales + $attrGA
        $partner = [decimal]0
        if ($cmSales + $pnSales -gt 0) {
            $attrAllocated = $profile.FixedAttrAllocation * ($baseRD + $baseGA + $da + $sbc)
            $attrAllocated = [math]::Max([decimal]0, $attrAllocated - [math]::Max([decimal]0, $collab - $otherCollabBase))
            # Development loss reimbursement is already in collaboration receipts.
            $partner = $regenShare * [math]::Max([decimal]0, $cmSales + $pnSales - $attrManufacturing -
                $attrRoyalties - $attrRD - $attrGA - $attrAllocated)
        }
        $cogs = $haeManufacturing + $attrManufacturing + $haeRoyalties + $attrRoyalties
        $ebit = $revenue - $cogs - $rd - $ga - $sbc - $da - $partner - $accessCost
        if ($period -eq $preFadePeriod) {
            $prefade = @(($ebit / $revenue), ($capex / $revenue), ($da / $revenue), ($nextWC / $revenue))
        }
        if ($freeze -and $period -gt $preFadePeriod) {
            $ebit = $prefade[0] * $revenue
            $capex = $prefade[1] * $revenue
            $da = $prefade[2] * $revenue
            $nextWC = $prefade[3] * $revenue
        }

        $newDebt = [decimal]0
        if ($period -eq 1 -and $profile.HAE -and !$noBorrow) { $newDebt = $approvalLoan }
        $interest = $debt * $baseCoupon
        if ($period -lt 4) {
            $commitmentFraction = [decimal]1
            if ($period -eq 3) { $commitmentFraction = [decimal]1 / 3 }
            $interest += ($delayedCommitments - $fundedDraws) * $commitmentFee * $commitmentFraction
        }
        $interest += $newDebt * $drawFee
        if ($period -eq $refiPeriod) {
            $interest = $debt * ($baseCoupon * $refiPeriodOldFraction +
                $termCoupon * (1 - $refiPeriodOldFraction) + $exitFee)
        }
        if ($period -gt $refiPeriod) { $interest = $debt * $termCoupon }
        $fundedDraws += $newDebt
        $debt += $newDebt
        $pretax = $ebit - $interest

        if ($period -eq $oldNOLAndFederalCreditsExpire) { $oldLoss = 0; $federalCredit *= [decimal]0.5 }
        if ($period -eq $otherCreditsExpire) { $localCredit *= [decimal]0.5 }
        $cashTax = [decimal]0
        if ($pretax -lt 0) {
            $federalLoss -= $pretax * $newNOLFraction
            $localLoss -= $pretax * $newNOLFraction
        } else {
            $oldDeduction = [math]::Min($pretax, $oldLoss)
            $oldLoss -= $oldDeduction
            $fedBase = $pretax - $oldDeduction
            $fedDeduction = [math]::Min($federalLoss, $fedBase * $annualNOLIncomeLimit)
            $localDeduction = [math]::Min($localLoss, $pretax * $annualNOLIncomeLimit)
            $federalLoss -= $fedDeduction
            $localLoss -= $localDeduction
            $fedTax = ($fedBase - $fedDeduction) * $federalRate
            $localTax = ($pretax - $localDeduction) * $otherTaxRate
            $useFedCredit = [math]::Min($federalCredit, $fedTax * $taxCreditUseLimit)
            $useLocalCredit = [math]::Min($localCredit, $localTax * $taxCreditUseLimit)
            $federalCredit -= $useFedCredit
            $localCredit -= $useLocalCredit
            $cashTax = $fedTax + $localTax - $useFedCredit - $useLocalCredit
        }
        $income = $pretax - $cashTax
        $netLease = [math]::Max([decimal]0, $lease - $leasePrepayUsePerYear)
        $otherInvestment = $netLease - $lease
        $wcSpend = $nextWC - $wc
        $investment = $capex - $da + $wcSpend + $otherInvestment
        $cashFlow = $income - $investment + $newDebt
        $equity += $income - $cashFlow
        $ppe += $capex - $da
        $wc = $nextWC
        $lease = $netLease
        $assets = $minCash + $restricted + $otherOpAssets + $ppe + $wc + $lease
        if ([math]::Abs($assets - $equity - $debt) -gt $workingsPrecision -or $ppe -lt 0) {
            throw "Asset reconciliation failed for $id period $period."
        }
        $factor *= 1 + $discount
        $pv += $cashFlow / $factor

        [pscustomobject][ordered]@{
            ID=$id; P=$period; Ending=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            HaeUsDoses=$usPatients; HaeIntlDoses=$intlPatients; CMDoses=$cmPatients; PNDoses=$pnPatients
            HAE=$haeSales; CM=$cmSales; PN=$pnSales; Collab=$collab; Sales=$revenue
            COGS=$cogs; RnD=$rd; GAndA=$ga; SBC=$sbc; DA=$da; Partner=$partner; Access=$accessCost
            EBIT=$ebit; EBITMargin=$ebit / $revenue; Interest=$interest; Tax=$cashTax; NI=$income
            Capex=$capex; ChangeWC=$wcSpend; OtherInv=$otherInvestment; NetInv=$investment; Draw=$newDebt
            OCF=$cashFlow; PV=$cashFlow / $factor; WC=$wc; PPE=$ppe; NetLease=$lease
            Cash=$minCash; RestrictedAndOther=$restricted + $otherOpAssets; OpAssets=$assets; Debt=$debt; Equity=$equity
            FederalNOL=$federalLoss + $oldLoss; OtherNOL=$localLoss; FedCredit=$federalCredit; OtherCredit=$localCredit
        }
        $priceHAE *= 1 + $haeInflation
        $priceATTR *= 1 + $attrInflation
    }

    $last = $rows[-1]
    $g = $profile.Growth
    $returnOnNewCapital = $discount
    $reinvestFraction = $g / $returnOnNewCapital
    $year11Sales = $last.Sales * (1 + $g)
    $year11EBIT = $year11Sales * $last.EBITMargin
    $statutory = $federalRate + $otherTaxRate
    $nopat = $year11EBIT - [math]::Max([decimal]0, $year11EBIT) * $statutory
    $terminalNetInv = $reinvestFraction * $nopat
    $terminalBorrow = [decimal]0
    if (!$noBorrow) { $terminalBorrow = $leverage * $terminalNetInv }
    $terminalInterest = $debt * $termCoupon
    $terminalTax = [math]::Max([decimal]0, $year11EBIT - $terminalInterest) * $statutory
    $terminalNI = $year11EBIT - $terminalInterest - $terminalTax
    $terminalOCF = $terminalNI - $terminalNetInv + $terminalBorrow
    $terminal = $terminalOCF / ($discount - $g)
    $terminalPV = $terminal / $factor
    $raw = ($pv + $terminalPV + $excess) / $shares
    [pscustomobject][ordered]@{
        ID=$id; Name=$scenario[0]; Probability=$scenario[3]; G=$g; R=$returnOnNewCapital
        Year10Growth=$last.Sales / $rows[-2].Sales - 1; Margin=$last.EBITMargin
        ReinvestmentRate=$reinvestFraction; Year11Sales=$year11Sales; Year11EBIT=$year11EBIT
        Year11NOPAT=$nopat; Year11Interest=$terminalInterest; Year11Tax=$terminalTax; Year11NI=$terminalNI
        Year11NetInv=$terminalNetInv; Year11Borrow=$terminalBorrow; Year11OCF=$terminalOCF
        Year11Capex=$last.Capex * (1 + $g); Year11DA=$last.DA * (1 + $g); Year11ChangeWC=$last.WC * $g
        Year11OtherInv=$terminalNetInv - ($last.Capex - $last.DA) * (1 + $g) - $last.WC * $g
        PVForecast=$pv; Terminal=$terminal; PVTerminal=$terminalPV; RawPerShare=$raw
        PerShare=[math]::Max([decimal]0, $raw); Rows=$rows
    }
}

$base = [ordered]@{}
$summary = foreach ($id in $outcomes.Keys) {
    if ($id -eq 'L') {
        $recoveryBeforeFloor = $defaultCash + $defaultWorkingAndFixedAssetProceeds + $defaultInvestmentProceeds -
            $defaultWindDown - $defaultOtherSeniorClaims - $initialDebt * (1 + $exitFee)
        $rawPerShare = $recoveryBeforeFloor / (Get-DiscountDivisor $rate $defaultPeriod) / $shares
        [pscustomobject][ordered]@{
            ID=$id; Probability=$outcomes[$id][3]; PVForecast=0; PVTerminal=0; Excess=0; Raw=$rawPerShare
            Value=[math]::Max([decimal]0, $rawPerShare)
            Minus100=[math]::Max([decimal]0, $recoveryBeforeFloor / (Get-DiscountDivisor ($rate - [decimal]0.01) $defaultPeriod) / $shares)
            Plus100=[math]::Max([decimal]0, $recoveryBeforeFloor / (Get-DiscountDivisor ($rate + [decimal]0.01) $defaultPeriod) / $shares)
            NoNewDebt=[math]::Max([decimal]0, $rawPerShare); Freeze=$null
        }
        continue
    }
    $result = Get-Model $id $rate $false $false
    if ([math]::Abs($result.Year10Growth - $result.G) -gt [decimal]0.02) {
        throw "Terminal growth convergence failed for $id."
    }
    $base[$id] = $result
    [pscustomobject][ordered]@{
        ID=$id; Probability=$result.Probability; PVForecast=$result.PVForecast; PVTerminal=$result.PVTerminal
        Excess=$excess; Raw=$result.RawPerShare; Value=$result.PerShare
        Minus100=(Get-Model $id ($rate - [decimal]0.01) $false $false).PerShare
        Plus100=(Get-Model $id ($rate + [decimal]0.01) $false $false).PerShare
        NoNewDebt=(Get-Model $id $rate $true $false).PerShare
        Freeze=(Get-Model $id $rate $false $true).PerShare
    }
}

$weighted = [decimal]0
$probability = [decimal]0
foreach ($row in $summary) {
    $weighted += $row.Value * $row.Probability
    $probability += $row.Probability
}
if ($probability -ne 1) { throw 'Scenario probabilities do not sum to one.' }

[pscustomobject][ordered]@{
    Rate=$rate; NovLiquidity=$liquidity; Excess=$excess; Shares=$shares; L=$leverage; InvestedSeptember=$investedSept
    OpeningWC=$openingWC; OpeningPPE=$openingPPE; OpeningLease=$openingLease; OpeningAssets=$openingAssets
    OpeningEquity=$openingAssets-$initialDebt; HistoricIC2023=$historicIC[0]; HistoricIC2024=$historicIC[1]
    HistoricIC2025=$historicIC[2]; ROIC2024=$roic2024; ROIC2025=$roic2025; DefaultRawRecovery=$recoveryBeforeFloor
    WeightedPerShare=$weighted
} | Format-List

$summary | Format-Table ID,Probability,
    @{Label='PVForecast';Expression={'{0:F2}' -f $_.PVForecast}},
    @{Label='PVTerminal';Expression={'{0:F2}' -f $_.PVTerminal}},
    @{Label='Raw';Expression={'{0:F4}' -f $_.Raw}},
    @{Label='Value';Expression={'{0:F4}' -f $_.Value}},
    @{Label='Minus100';Expression={'{0:F4}' -f $_.Minus100}},
    @{Label='Plus100';Expression={'{0:F4}' -f $_.Plus100}},
    @{Label='NoNewDebt';Expression={'{0:F4}' -f $_.NoNewDebt}},
    @{Label='Freeze';Expression={'{0:F4}' -f $_.Freeze}} -AutoSize

if ($Report) {
    foreach ($ids in @('AB','CD','EF','GH','IJ','K')) {
        $first = $base[[string]$ids[0]]
        $second = $null
        if ($ids.Length -gt 1) { $second = $base[[string]$ids[1]] }
        "**$ids**"
        '| P | HAE/CM/PN/collaboration | EBIT | Margin % | Tax | NI | Capex/D&A | WC/PPE/equity | Owner CF |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        for ($i = 0; $i -lt $first.Rows.Count; $i++) {
            $a = $first.Rows[$i]
            $profits = '{0:F1}' -f $a.EBIT
            $margins = '{0:F1}' -f ($a.EBITMargin * 100)
            $taxes = '{0:F1}' -f $a.Tax
            $net = '{0:F1}' -f $a.NI
            $spend = '{0:F1}/{1:F1}' -f $a.Capex,$a.DA
            $bs = '{0:F1}/{1:F1}/{2:F1}' -f $a.WC,$a.PPE,$a.Equity
            $ocf = '{0:F1}' -f $a.OCF
            if ($null -ne $second) {
                $b = $second.Rows[$i]
                $profits += ' / {0:F1}' -f $b.EBIT
                $margins += ' / {0:F1}' -f ($b.EBITMargin * 100)
                $taxes += ' / {0:F1}' -f $b.Tax
                $net += ' / {0:F1}' -f $b.NI
                $spend += ' // {0:F1}/{1:F1}' -f $b.Capex,$b.DA
                $bs += ' // {0:F1}/{1:F1}/{2:F1}' -f $b.WC,$b.PPE,$b.Equity
                $ocf += ' / {0:F1}' -f $b.OCF
            }
            $sales = '{0:F1}/{1:F1}/{2:F1}/{3:F1}' -f $a.HAE,$a.CM,$a.PN,$a.Collab
            '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $a.P,$sales,$profits,$margins,$taxes,$net,$spend,$bs,$ocf
        }
    }
    '| ID | P10 sales growth % | g % | P11 EBIT | P11 NOPAT | P11 tax | P11 NI | P11 invest | P11 draw | P11 other reinvestment | P11 owner CF | TV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($v in $base.Values) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f
            $v.ID,($v.Year10Growth*100),($v.G*100),$v.Year11EBIT,$v.Year11NOPAT,$v.Year11Tax,$v.Year11NI,$v.Year11NetInv,$v.Year11Borrow,$v.Year11OtherInv,$v.Year11OCF,$v.Terminal
    }
}

if ($Schedules) {
    $base.Values | Select-Object ID,G,R,Year10Growth,Margin,ReinvestmentRate,Year11Sales,Year11EBIT,Year11NOPAT,Year11Interest,Year11Tax,Year11NI,Year11NetInv,Year11Borrow,Year11OCF,Terminal,Year11OtherInv | Format-Table -AutoSize
    foreach ($result in $base.Values) {
        $result.Rows | Select-Object ID,P,HAE,CM,PN,Collab,Sales,COGS,RnD,GAndA,SBC,DA,Partner,Access,EBIT,EBITMargin,Interest,Tax,NI | Format-Table -AutoSize
        $result.Rows | Select-Object ID,P,Capex,DA,ChangeWC,OtherInv,NetInv,Draw,OCF,PV,WC,PPE,NetLease,OpAssets,Debt,Equity,FederalNOL,OtherNOL,FedCredit,OtherCredit | Format-Table -AutoSize
    }
}
