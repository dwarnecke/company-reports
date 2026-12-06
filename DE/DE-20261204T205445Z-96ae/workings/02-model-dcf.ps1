[CmdletBinding()]
param(
    [ValidateSet('Base','Screen','Sensitivity','All')][string]$Run = 'All',
    [switch]$Export
)

$ErrorActionPreference = 'Stop'

# Monetary amounts are USD billions; share counts in billions. Multipliers and rates are decimals.
$treasury = [decimal]0.0508
$equityRiskPremium = [decimal]0.0462
$discountRate = $treasury + $equityRiskPremium
$g = [decimal]0.026
$shares = [decimal]0.2706
$probability = @{A=[decimal]0.65; B=[decimal]0.25; C=[decimal]0.08; D=[decimal]0.02}
$lastPeriod = 10
$preFade = 6

# Deere Exhibit 99.1 FY26, Exhibit 99.2 FY27 outlook, and FY26 Q1 for seasonal weights.
$equipmentCash = [decimal]5.180
$equipmentSecurities = [decimal]0.153
$cashReserve = [decimal]3.000
$knownDividend = [decimal]1.62 * [decimal]0.269625412
$stubOwnerCash = [decimal]-0.21
$stubInvestment = [decimal]0.55
$openingDebt = [decimal]9.315
$filedEquity = [decimal]28.255
$openingTrade = [decimal]1.641
$openingInventory = [decimal]7.566
$openingTradePayables = [decimal]4.250
$openingPPAndSoftware = [decimal]8.130 + [decimal]0.470 + [decimal]0.890
$openingPortfolio = [decimal]56.758
$openingLeaseBook = [decimal]7.517
$openingCaptiveDebt = [decimal]51.901
$openingCaptiveEquity = [decimal]7.077
$leaseShare = $openingLeaseBook / $openingPortfolio
$captiveOtherRatio = ($openingCaptiveEquity - $openingPortfolio + $openingCaptiveDebt)/$openingPortfolio
$industrialInterest = [decimal]0.048
$operatingCashYield = [decimal]0.038
$earlyTax = [decimal]0.245
$normalizedTax = [decimal]0.25
$annualTaxAttribute = @([decimal]0.025,[decimal]0.025,[decimal]0.015,[decimal]0.005,0,0,0,0,0,0)
$firstStubFraction = [decimal]33 / 91
$baseSales = @(15.682,11.739,13.871)
$seasonShare = @(([decimal]3.163/[decimal]15.682),([decimal]2.168/[decimal]11.739),([decimal]2.670/[decimal]13.871))
$otherSeasonShare = [decimal]0.235
$fiscal27Price = @(1.025,1.016,1.027)
$fiscal27Service = @(1.040,1.033,1.055)
$fiscal27RegionWeights = @(@(0.55,0.18,0.18,0.09),@(0.51,0.25,0.06,0.18),@(0.63,0.21,0.08,0.08))
$fiscal27Retail = @(@(1.10,0.98,1.025,1.00),@(0.99,1.00,1.025,1.015),@(1.035,1.035,1.02,1.02))
$fiscal27Inventory = @(0.025,-0.015,0.002)
$aftermarketShare = @(0.18,0.13,0.17)

# End-of-period indices relative to FY26. FY27 index is built from regional retail, stock and price.
# P7 and P8 hardware shipments are solved from the cycle revenue contractions and the parts path.
$shipmentIndices = @{
    A=@(@(1.13,1.05,1.08),@(1.22,1.08,1.11),@(1.26,1.10,1.13),@(1.29,1.10,1.16),@(1.55,1.22,1.27),@(0,0,0),@(0,0,0),@(1.34,1.17,1.24),@(1.35,1.18,1.25))
    B=@(@(1.14,1.055,1.09),@(1.25,1.095,1.12),@(1.30,1.12,1.15),@(1.34,1.15,1.185),@(1.67,1.27,1.32),@(0,0,0),@(0,0,0),@(1.44,1.205,1.275),@(1.46,1.22,1.29))
    C=@(@(1.12,1.04,1.07),@(1.16,1.055,1.10),@(1.15,1.065,1.12),@(1.13,1.07,1.145),@(1.37,1.17,1.25),@(0,0,0),@(0,0,0),@(1.105,1.10,1.21),@(1.11,1.11,1.22))
}
$corePrices = @(1.024,1.048,1.070,1.090,1.113,1.136,1.143,1.157,1.204,1.222)
$serviceIndices = @(1.04,1.095,1.15,1.205,1.255,1.322,1.315,1.284,1.361,1.407)
$techRevenue = @{
    A=@(0,0,0,0,0,0,0,0,0,0)
    B=@(0,0.30,0.70,1.30,2.00,2.85,3.38,3.75,4.80,4.98)
    C=@(0,0,0,0,0,0,0,0,0,0)
}
$techAllocation = @(0.78,0.08,0.14)
$techCostRatio = [decimal]0.48
$techFixedInvestment = @(0,0.031,0.062,0.095,0.150,0.190,0.240,0.265,0.320,0.335)
$lostPricing = @(@(0,0,0),@(0.010,0.004,0),@(0.022,0.009,0),@(0.036,0.016,0),@(0.050,0.023,0),@(0.065,0.028,0),@(0.084,0.037,0),@(0.105,0.048,0),@(0.109,0.054,0),@(0.111,0.055,0))
$halfFall = @(0.79,0.86,0.88)
$fullFall = @(0.58,0.73,0.76)
$cycleConcessions = @(0,0,0,0,0,0,0.020,0.037,0.011,0)
$cycleCost = @(0,0,0,0,0,-0.006,0.010,0.021,0.007,0)

# Cost groups from equipment product cost, incentive/net price bridges, warranty, R&D, and SG&A.
$directMaterialsLaborFreight = @(0.658,0.684,0.716)
$warranty = @(0.027,0.027,0.025)
$dealerAndSelling = @(0.038,0.051,0.041)
$stockCompensationRate = [decimal]0.00395
$engineering = @(0.063,0.047,0.040)
$fiscal27EngineeringReallocation = [decimal]0.0036
$fixedFactory = @(1.30,0.67,0.98)
$fixedFactoryIndex = @(1.00,1.029,1.060,1.094,1.129,1.166,1.178,1.162,1.198,1.225)
$productivityProgress = @(0,0.15,0.30,0.47,0.63,0.77,0.82,0.84,0.93,1.00)
$maturityCostReduction = @(0.019,0.011,0.017)
$corpCost = [decimal]0.245
$corpGrowth = @(1,1.03,1.06,1.09,1.12,1.15,1.16,1.16,1.20,1.23)

# Industrial cash reinvestment and captive matched funding. Captive operating cash is in its equity.
$inventoryToCost = [decimal]0.245
$tradeReceivableRate = [decimal]0.040
$tradePayablesToCost = [decimal]0.140
$leaseDARate = [decimal]0.0164
$capitalIntensity = @(0.0345,0.0340,0.0335,0.0334,0.0333,0.0340,0.0342,0.0306,0.0330,0.0333)
$industrialDARate = [decimal]0.130
$industryOtherRate = [decimal]0.0055
$fsRunoffRate = [decimal]0.46
$captiveOrigination = [decimal]0.617
$captiveEquityRatio = [decimal]0.125
$fsYield = [decimal]0.0955
$fsRate = [decimal]0.0495
$fsLoss = [decimal]0.0045
$fsServicing = [decimal]0.0090
$fsLossCycle = @(0,0,0,0,0,0,0.0015,0.0043,0.0012,0)
$fsRateCycle = @(0,0,0,0,0,0,0.001,0.004,0.0015,0)
$otherRevenue = @(0.96,0.98,1.00,1.025,1.05,1.08,1.04,1.02,1.10,1.13)
$returnOnCapital = @{ A=[decimal]0.120; B=[decimal]0.135 }

# D recovery uses FY26 consolidated balance sheet in stress-year dollars. Net secured debt is not deducted twice.
$stressYear = 8
$stressClaims = [decimal]77.313
$stressCosts = [decimal]2.00
$stressAssetRecovery = @(
    @(7.211,1.00),@(1.324,0.95),@(7.149,0.58),@(43.573,0.79),@(5.668,0.92),
    @(7.517,0.52),@(7.566,0.52),@(8.162,0.52),@(2.927,0.50),@(3.310,0.25),
    @(5.282,0),@(3.438,0),@(2.441,0)
)

# Single-variable screening ranges. Each value is a level or signed adjustment as named.
$ranges = [ordered]@{
    DirectCostDelta=@(-0.014,0.019)
    EquipmentPriceDelta=@(-0.040,0.044)
    LargeAgVolumeDelta=@(-0.13,0.13)
    TerminalGrowth=@(0.018,0.034)
    CaptiveFundingRate=@(0.042,0.061)
    CaptiveYield=@(0.089,0.104)
    CashTax=@(0.225,0.273)
    CapexDelta=@(-0.005,0.008)
    InventoryToCost=@(0.205,0.292)
    CaptiveLoss=@(0.0027,0.0080)
    CaptiveCapital=@(0.105,0.155)
    TechScale=@(0.50,1.35)
    ReturnShift=@(-0.015,0.030)
    TroughDepth=@(-0.045,0.037)
    CashReserve=@(2.25,4.05)
    IndustrialRate=@(0.041,0.060)
    OtherReinvest=@(0.003,0.009)
}

if ([decimal]1.1 * [decimal]1.1 -ne [decimal]1.21 -or [decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) {
    throw 'Decimal self-test failed.'
}
if ($probability.A + $probability.B + $probability.C + $probability.D -ne 1) {
    throw 'Scenario probabilities do not sum to 1.'
}

function Get-Setting($changes, [string]$name, [decimal]$value) {
    if ($changes.ContainsKey($name)) { return [decimal]$changes[$name] }
    return $value
}

function Get-SeriesTotal($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

function Get-EquipmentFiscal27 {
    $rows = @()
    for ($s=0; $s -lt 3; $s++) {
        [decimal]$weightedRetail = 0
        for ($region=0; $region -lt 4; $region++) {
            $weightedRetail += [decimal]$fiscal27RegionWeights[$s][$region] * [decimal]$fiscal27Retail[$s][$region]
        }
        $source = [decimal]$baseSales[$s]
        $partShare = [decimal]$aftermarketShare[$s]
        $machine = $source * (1-$partShare) * ($weightedRetail+[decimal]$fiscal27Inventory[$s]) * [decimal]$fiscal27Price[$s]
        $parts = $source * $partShare * [decimal]$fiscal27Service[$s]
        $rows += [pscustomobject]@{Machine=$machine; Parts=$parts; UnitIndex=$weightedRetail+[decimal]$fiscal27Inventory[$s]}
    }
    return $rows
}

function Get-EquipmentYear([string]$id,[int]$year,$changes,$start,$peak) {
    $rows = @()
    $i = $year-1
    $priceDelta = Get-Setting $changes 'EquipmentPriceDelta' 0
    $volumeDelta = Get-Setting $changes 'LargeAgVolumeDelta' 0
    $costDelta = Get-Setting $changes 'DirectCostDelta' 0
    $techScale = Get-Setting $changes 'TechScale' 1
    $shock = Get-Setting $changes 'TroughDepth' 0
    $phase = [decimal]$productivityProgress[$i]
    for ($s=0; $s -lt 3; $s++) {
        $base = [decimal]$baseSales[$s]
        $partsFraction = [decimal]$aftermarketShare[$s]
        [decimal]$technology = [decimal]$techRevenue[$id][$i] * [decimal]$techAllocation[$s] * $techScale
        [decimal]$attrition = 0
        if ($id -eq 'C') { $attrition = [decimal]$lostPricing[$i][$s] }
        [decimal]$price = [decimal]$corePrices[$i] * (1-$attrition-[decimal]$cycleConcessions[$i]+$priceDelta*$phase)
        [decimal]$parts = $base * $partsFraction * [decimal]$serviceIndices[$i] * (1-$attrition+[decimal]0.35*$priceDelta*$phase)
        [decimal]$units = 0
        if ($year -eq 1) {
            $fiscal28Price = [decimal]$corePrices[1] * (1+[decimal]0.15*$priceDelta)
            $fiscal28Units = [decimal]$shipmentIndices[$id][0][$s]
            if ($s -eq 0) { $fiscal28Units *= (1+[decimal]0.15*$volumeDelta) }
            $fiscal28Hardware = $base*(1-$partsFraction)*$fiscal28Units*$fiscal28Price
            $fiscal28Parts = $base*$partsFraction*[decimal]$serviceIndices[1]
            $seasonWeight = [decimal]$seasonShare[$s]*$firstStubFraction
            $machine = (1-$seasonWeight)*$start[$s].Machine+$seasonWeight*$fiscal28Hardware
            $parts = (1-$seasonWeight)*$start[$s].Parts+$seasonWeight*$fiscal28Parts
            $units = (1-$seasonWeight)*$start[$s].UnitIndex+$seasonWeight*$fiscal28Units
            $price = $machine/($base*(1-$partsFraction)*$units)
            $technology += $seasonWeight*[decimal]$techRevenue[$id][1]*[decimal]$techAllocation[$s]*$techScale
        } elseif ($year -eq 7 -or $year -eq 8) {
            $factor = [decimal]$fullFall[$s]+$shock
            if ($year -eq 7) { $factor = [decimal]$halfFall[$s]+$shock/2 }
            $machine = $peak[$s].CoreRevenue*$factor-$parts
            if ($machine -le 0) { throw 'The contraction implies negative machine sales.' }
            $units = $machine/($base*(1-$partsFraction)*$price)
        } else {
            $units = [decimal]$shipmentIndices[$id][$year-2][$s]
            if ($s -eq 0) { $units *= 1+$volumeDelta*$phase }
            $machine = $base*(1-$partsFraction)*$units*$price
        }
        $core = $machine+$parts
        $revenue = $core+$technology
        $costOfEquipment = $core*([decimal]$directMaterialsLaborFreight[$s]-[decimal]$maturityCostReduction[$s]*$phase+[decimal]$cycleCost[$i]+$attrition/[decimal]5+$costDelta*$phase)
        # Net ASP changes flow through margin, with only the sales-linked share of costs adjusting.
        $aspEffects = $machine*[decimal]0.37*($priceDelta*$phase-$attrition)
        $costOfEquipment -= $aspEffects
        $factory = [decimal]$fixedFactory[$s] * [decimal]$fixedFactoryIndex[$i]
        $warrantyCost = $core*[decimal]$warranty[$s]
        $sbc = $core*$stockCompensationRate
        $sellingCost = $core*([decimal]$dealerAndSelling[$s]+$attrition/[decimal]10)-$sbc
        $researchCost = $core*[decimal]$engineering[$s]
        if ($year -eq 1) {
            $developmentCost = $core*$fiscal27EngineeringReallocation
            $sellingCost -= $developmentCost
            $researchCost += $developmentCost
        }
        $techCost = $technology*$techCostRatio
        if ($id -eq 'B') { $techCost += [decimal]$techFixedInvestment[$i]*[decimal]$techAllocation[$s]*$techScale }
        $profit = $revenue-$costOfEquipment-$factory-$warrantyCost-$sellingCost-$sbc-$researchCost-$techCost
        $rows += [pscustomobject]@{Machine=$machine; Parts=$parts; UnitIndex=$units; PriceIndex=$price; Tech=$technology; CoreRevenue=$core; Revenue=$revenue; Direct=$costOfEquipment; Factory=$factory; Warranty=$warrantyCost; Selling=$sellingCost; SBC=$sbc; Research=$researchCost; TechCost=$techCost; Profit=$profit }
    }
    return $rows
}

function Value-Outcome([string]$id,$changes,[decimal]$rate,[switch]$NoBorrowing,[switch]$Freeze) {
    $discount = [decimal]1
    if ($id -eq 'D') {
        [decimal]$gross = 0
        foreach ($asset in $stressAssetRecovery) { $gross += [decimal]$asset[0]*[decimal]$asset[1] }
        for ($n=1;$n -le $stressYear;$n++) { $discount /= 1+$rate }
        $unfloored = ($gross-$stressClaims-$stressCosts)*$discount/$shares
        $value = [decimal]0
        if ($unfloored -gt 0) { $value=$unfloored }
        return [pscustomobject]@{Id=$id; Value=$value; Unfloored=$unfloored; RecoveryAssets=$gross}
    }
    $terminalG = Get-Setting $changes 'TerminalGrowth' $g
    $reserve = Get-Setting $changes 'CashReserve' $cashReserve
    $tax = Get-Setting $changes 'CashTax' $normalizedTax
    $rateIndustrial = Get-Setting $changes 'IndustrialRate' $industrialInterest
    $rateCaptive = Get-Setting $changes 'CaptiveFundingRate' $fsRate
    $yieldCaptive = Get-Setting $changes 'CaptiveYield' $fsYield
    $lossCaptive = Get-Setting $changes 'CaptiveLoss' $fsLoss
    $capEqRatio = Get-Setting $changes 'CaptiveCapital' $captiveEquityRatio
    $netOtherRate = Get-Setting $changes 'OtherReinvest' $industryOtherRate
    $inventoryRatio = Get-Setting $changes 'InventoryToCost' $inventoryToCost
    $capexDelta = Get-Setting $changes 'CapexDelta' 0
    $excessNov = $equipmentCash+$equipmentSecurities-$reserve
    # The dividend payable is a financing settlement to the September record holders.
    $initialCapital = $filedEquity+$openingDebt+$knownDividend-$excessNov
    $leverage = $openingDebt/$initialCapital
    $excess = $excessNov-$knownDividend+$stubOwnerCash
    $fundingLeverage = $leverage
    if ($NoBorrowing) { $fundingLeverage = 0 }

    # Unreported 33-day stub is mainly manufacturing seasonal WC. Finance/plant held at last statement.
    $debt = $openingDebt+$leverage*$stubInvestment
    $portfolio = $openingPortfolio
    $captiveDebt = $openingCaptiveDebt
    $captiveEquity = $openingCaptiveEquity
    $leaseBook = $openingLeaseBook
    $plantAndSoftware = $openingPPAndSoftware
    $nwcNov = $openingTrade+$openingInventory-$openingTradePayables
    $nwc = $nwcNov+$stubInvestment
    $fixedNetOther = $initialCapital-$reserve-$nwcNov-$openingPPAndSoftware-$openingCaptiveEquity
    $equity = $initialCapital+$stubInvestment-$debt
    $openingEquity = $equity
    $openingModelDebt = $debt
    $openingModelNOA = $initialCapital+$stubInvestment
    $fiscal27 = Get-EquipmentFiscal27
    $peak = $null
    $reference = $null
    $lines = @()
    [decimal]$pv = 0
    [decimal]$previousTotal = 47.704
    for ($year=1;$year -le $lastPeriod;$year++) {
        $i=$year-1
        $seg = Get-EquipmentYear $id $year $changes $fiscal27 $peak
        if ($year -eq 6) { $peak = $seg }
        $equipmentSales = Get-SeriesTotal $seg.Revenue
        $machinePlusParts = Get-SeriesTotal $seg.CoreRevenue
        $equipmentCosts = (Get-SeriesTotal $seg.Direct)+(Get-SeriesTotal $seg.Factory)+(Get-SeriesTotal $seg.Warranty)
        $orp = $captiveOrigination
        if ($id -eq 'B') { $orp += [decimal]0.014*[decimal]$productivityProgress[$i] }
        if ($id -eq 'C') { $orp -= [decimal]0.048*[decimal]$productivityProgress[$i] }
        $scheduledRunoff = $portfolio*$fsRunoffRate
        $portfolioEnd = $portfolio-$scheduledRunoff+$machinePlusParts*$orp
        $averagePortfolio = ($portfolio+$portfolioEnd)/2
        $leaseBookEnd = $leaseBook+($portfolioEnd-$portfolio)*$leaseShare
        $captiveEquityEnd = $captiveEquity+($portfolioEnd-$portfolio)*$capEqRatio
        $captiveDebtEnd = $captiveDebt+($portfolioEnd-$portfolio)*(1+$captiveOtherRatio-$capEqRatio)
        $financeRevenue = $averagePortfolio*$yieldCaptive
        $captiveInterest = $captiveDebt*($rateCaptive+[decimal]$fsRateCycle[$i])
        $financeCredit = $averagePortfolio*($lossCaptive+[decimal]$fsLossCycle[$i])
        $financeLeaseDA = $averagePortfolio*$leaseDARate
        $financeOpex = $averagePortfolio*$fsServicing
        $financeProfit = $financeRevenue-$captiveInterest-$financeCredit-$financeLeaseDA-$financeOpex
        $corporate = $corpCost*[decimal]$corpGrowth[$i]
        $revenueOther = [decimal]$otherRevenue[$i]
        if ($year -eq 1) { $revenueOther += $firstStubFraction*$otherSeasonShare*([decimal]$otherRevenue[1]-$revenueOther) }
        $revenue = $equipmentSales+$financeRevenue+$revenueOther
        $nwcEnd = $machinePlusParts*$tradeReceivableRate+$equipmentCosts*($inventoryRatio-$tradePayablesToCost)
        $capex = $equipmentSales*([decimal]$capitalIntensity[$i]+$capexDelta)
        $other = $equipmentSales*$netOtherRate
        if ($id -eq 'B') { $other += (Get-SeriesTotal $seg.Tech)*[decimal]0.037 }
        $industrialDA = $plantAndSoftware*$industrialDARate+($capex+$other)*[decimal]0.031
        $deltaLease = $leaseBookEnd-$leaseBook
        $leaseInvestment = $deltaLease+$financeLeaseDA
        if ($Freeze -and $year -gt $preFade) {
            for ($s=0;$s -lt 3;$s++) { $seg[$s].Profit = $seg[$s].Revenue*$reference.SegmentMargins[$s] }
            $financeProfit = $financeRevenue*$reference.FinanceMargin
            $corporate = $equipmentSales*$reference.CorporateRatio
            $segmentAdjustment = ($revenue*$reference.Margin+$corporate) / ((Get-SeriesTotal $seg.Profit)+$financeProfit)
            foreach ($segment in $seg) { $segment.Profit *= $segmentAdjustment }
            $financeProfit *= $segmentAdjustment
            $nwcEnd = $revenue*$reference.WCRatio
            $capex = $revenue*$reference.CapexRatio-$leaseInvestment
            $industrialDA = $revenue*$reference.DARatio-$financeLeaseDA
        }
        if ($year -eq $preFade) {
            $reference = [pscustomobject]@{
                SegmentMargins=@(($seg[0].Profit/$seg[0].Revenue),($seg[1].Profit/$seg[1].Revenue),($seg[2].Profit/$seg[2].Revenue))
                FinanceMargin=$financeProfit/$financeRevenue; CorporateRatio=$corporate/$equipmentSales
                Margin=((Get-SeriesTotal $seg.Profit)+$financeProfit-$corporate)/$revenue
                WCRatio=$nwcEnd/$revenue; CapexRatio=($capex+$leaseInvestment)/$revenue; DARatio=($industrialDA+$financeLeaseDA)/$revenue
            }
        }
        $equipmentProfit = Get-SeriesTotal $seg.Profit
        $ebit = $equipmentProfit+$financeProfit-$corporate
        $interest = $debt*$rateIndustrial
        $cashInterest = $reserve*$operatingCashYield
        $pretax = $ebit-$interest+$cashInterest
        $taxRate=$tax
        if ($year -eq 1) { $taxRate = $earlyTax+($tax-$normalizedTax)/2 }
        $cashTaxes = $pretax*$taxRate-[decimal]$annualTaxAttribute[$i]
        $nci = [decimal]0.008*[decimal]$corpGrowth[$i]
        $income = $pretax-$cashTaxes-$nci
        $nopat = $ebit*(1-$taxRate)
        $plantEnd = $plantAndSoftware+$capex+$other-$industrialDA
        $deltaWC = $nwcEnd-$nwc
        $fullCapex = $capex+$leaseInvestment
        $fullDA = $industrialDA+$financeLeaseDA
        $fullOther = $other+$captiveEquityEnd-$captiveEquity-$deltaLease
        $investment = $fullCapex-$fullDA+$deltaWC+$fullOther
        $netBorrowing = $fundingLeverage*$investment
        $debtEnd = $debt+$netBorrowing
        $owner = $income-$investment+$netBorrowing
        $equityEnd = $equity+$income-$owner
        $noa = $reserve+$nwcEnd+$plantEnd+$captiveEquityEnd+$fixedNetOther
        if ([math]::Abs([decimal]($noa-$debtEnd-$equityEnd)) -gt [decimal]0.00000001) {
            throw "Operating balance sheet failed for $id period $year."
        }
        $growth = $revenue/$previousTotal-1
        $discount /= 1+$rate
        $pv += $owner*$discount
        $lines += [pscustomobject]@{
            Year=$year; Ppa=$seg[0].Revenue; Sat=$seg[1].Revenue; Cf=$seg[2].Revenue; Finance=$financeRevenue; OtherRevenue=$revenueOther; Revenue=$revenue; Growth=$growth
            PpaProfit=$seg[0].Profit; SatProfit=$seg[1].Profit; CfProfit=$seg[2].Profit; FinanceProfit=$financeProfit; Corporate=$corporate; Ebit=$ebit; Margin=$ebit/$revenue
            IndustrialInterest=$interest; MinimumCashInterest=$cashInterest; CashTaxes=$cashTaxes; Income=$income; Nopat=$nopat; IndustrialDA=$industrialDA; IndustrialCapex=$capex; TotalDA=$fullDA
            TotalCapex=$fullCapex; WorkingCapitalInvestment=$deltaWC; OtherInvestment=$fullOther; NetInvestment=$investment; NetBorrowing=$netBorrowing; OwnerCash=$owner; Discount=$discount; PV=$owner*$discount
            CashReserve=$reserve; OperatingWC=$nwcEnd; ProductiveAssets=$plantEnd; Portfolio=$portfolioEnd; LeaseBook=$leaseBookEnd; CaptiveFunding=$captiveDebtEnd; CaptiveEquity=$captiveEquityEnd
            OtherNetOperating=$fixedNetOther; NetOperatingAssets=$noa; Debt=$debtEnd; Equity=$equityEnd; CreditCost=$financeCredit; CaptiveInterest=$captiveInterest
            MachineSales=(Get-SeriesTotal $seg.Machine); PartsSales=(Get-SeriesTotal $seg.Parts); TechSales=(Get-SeriesTotal $seg.Tech)
            Direct=(Get-SeriesTotal $seg.Direct); Factory=(Get-SeriesTotal $seg.Factory); Warranty=(Get-SeriesTotal $seg.Warranty); Selling=(Get-SeriesTotal $seg.Selling); SBC=(Get-SeriesTotal $seg.SBC); Engineering=(Get-SeriesTotal $seg.Research); TechCost=(Get-SeriesTotal $seg.TechCost)
            PpaUnits=$seg[0].UnitIndex; SatUnits=$seg[1].UnitIndex; CfUnits=$seg[2].UnitIndex; PpaPrice=$seg[0].PriceIndex; SatPrice=$seg[1].PriceIndex; CfPrice=$seg[2].PriceIndex
        }
        $previousTotal=$revenue
        $portfolio=$portfolioEnd
        $leaseBook=$leaseBookEnd
        $captiveEquity=$captiveEquityEnd
        $captiveDebt=$captiveDebtEnd
        $plantAndSoftware=$plantEnd
        $nwc=$nwcEnd
        $equity=$equityEnd
        $debt=$debtEnd
    }
    $last = $lines[-1]
    $return = $rate
    if ($returnOnCapital.ContainsKey($id)) { $return = [decimal]$returnOnCapital[$id]+(Get-Setting $changes 'ReturnShift' 0) }
    if ($return -lt $rate) { $return=$rate }
    if ($terminalG -ge $rate) { throw 'Terminal growth must be below the discount rate.' }
    $terminalNopat = $last.Nopat*(1+$terminalG)
    $terminalIncome = (($last.Ebit*(1+$terminalG))-$debt*$rateIndustrial+$reserve*(1+$terminalG)*$operatingCashYield)*(1-$tax)-[decimal]0.008*[decimal]$corpGrowth[-1]*(1+$terminalG)
    $terminalInvestment = $terminalG/$return*$terminalNopat
    $terminalBorrowing = $terminalInvestment*$fundingLeverage
    $terminalOwner = $terminalIncome-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($rate-$terminalG)
    $terminalPV = $terminalValue*$discount
    $unfloored = ($pv+$terminalPV+$excess)/$shares
    $value = [decimal]0
    if ($unfloored -gt 0) { $value=$unfloored }
    return [pscustomobject]@{
        Id=$id; Value=$value; Unfloored=$unfloored; Lines=$lines; ExplicitPV=$pv; TerminalPV=$terminalPV; Excess=$excess; L=$leverage; R=$return; G=$terminalG
        TerminalRevenue=$last.Revenue*(1+$terminalG); TerminalNopat=$terminalNopat; TerminalIncome=$terminalIncome; TerminalReinvest=$terminalInvestment
        TerminalBorrow=$terminalBorrowing; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue; ReinvestRate=$terminalG/$return
        OpeningNOA=$openingModelNOA; OpeningDebt=$openingModelDebt; OpeningEquity=$openingEquity
    }
}

function Get-WeightedValue($changes) {
    [decimal]$total=0
    foreach ($id in @('A','B','C','D')) { $total += (Value-Outcome $id $changes $discountRate).Value*$probability[$id] }
    return $total
}

# Report formatting preserves rerunnable full precision in the CSV.
$baseResults = @()
foreach ($id in @('A','B','C','D')) { $baseResults += Value-Outcome $id @{} $discountRate }
$weighted = [decimal]0
foreach ($item in $baseResults) { $weighted += $item.Value*$probability[$item.Id] }
'Discount {0:P2}; g {1:P2}; weighted value {2:F4}; shares {3:F4}' -f $discountRate,$g,$weighted,$shares
if ($Run -eq 'Base' -or $Run -eq 'All') {
    foreach ($item in $baseResults) {
        $item | Select-Object Id,Value,Unfloored,OpeningNOA,OpeningDebt,OpeningEquity,ExplicitPV,TerminalPV,Excess,L,R,ReinvestRate,TerminalRevenue,TerminalNopat,TerminalIncome,TerminalReinvest,TerminalBorrow,TerminalOwner,TerminalValue,RecoveryAssets | Format-List
        if ($item.Lines) {
            $item.Lines | Select-Object Year,Ppa,Sat,Cf,Finance,Revenue,Margin,Income,OwnerCash | Format-Table -AutoSize
            if ($Export) { $item.Lines | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($item.Id).csv") }
        }
    }
}
if ($Run -eq 'Sensitivity' -or $Run -eq 'All') {
    foreach ($item in $baseResults) {
        $id=$item.Id
        '{0}: minus {1:F4}, plus {2:F4}, zero new debt {3:F4}, frozen ratios {4:F4}' -f $id,(Value-Outcome $id @{} ($discountRate-[decimal]0.01)).Value,(Value-Outcome $id @{} ($discountRate+[decimal]0.01)).Value,(Value-Outcome $id @{} $discountRate -NoBorrowing).Value,(Value-Outcome $id @{} $discountRate -Freeze).Value
    }
}
if ($Run -eq 'Screen' -or $Run -eq 'All') {
    $screen = foreach ($key in $ranges.Keys) {
        $low = Get-WeightedValue @{ $key=[decimal]$ranges[$key][0] }
        $high = Get-WeightedValue @{ $key=[decimal]$ranges[$key][1] }
        [pscustomobject]@{Assumption=$key; Low=$ranges[$key][0]; High=$ranges[$key][1]; ValueLow=$low; ValueHigh=$high; Span=[math]::Abs([decimal]($high-$low))}
    }
    $screen | Sort-Object Span -Descending | Format-Table -AutoSize
    if ($Export) { $screen | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-assumptions.csv') }
}
