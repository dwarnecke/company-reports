# The model's decimal values are USD millions, except shares (millions) and percentages.
# Run .\02-model-dcf.ps1. Use -Details to print all schedules, -Save to write them to workings.
param([switch]$Details, [switch]$Save, [switch]$Initial)
$ErrorActionPreference = 'Stop'

# Published rates, December 2026. Update the Treasury observation only if Treasury posts a later official row.
$treasuryYield = [decimal]0.0493
$adjustedErp = [decimal]0.0462
$baseRate = $treasuryYield + $adjustedErp
$shares = [decimal]107.942576
$minimumCash = [decimal]400
$unavailableCash = [decimal]130
$reportedCash = [decimal]1159.872
$disclosedBuybacks = [decimal]131.3
$openingDebt = [decimal]0
$reportedEquity = [decimal]4715.541
$latestInvestedCapital = $reportedEquity + $openingDebt - ($reportedCash - $minimumCash - $unavailableCash)
$debtShare = $openingDebt / $latestInvestedCapital
$borrowingRate = [decimal]0.060

# Q4 FY26 guidance $3.030bn–$3.130bn. November 2–December 11 approximated as 46% of sales.
$q4SegmentSales = @([decimal]2085,[decimal]590,[decimal]405)
$nineMonthSales = @([decimal]4686.218,[decimal]1405.176,[decimal]1139.234)
$remainingQ4 = [decimal]0.54
$followingFiscalYearPortion = [decimal]0.845
$q4Costs = @( @(36.4,9.8,25.4), @(22.9,12.6,24.0), @(30.4,16.3,28.8) )
$q4Central = [decimal]382
$q4Sbc = [decimal]27
$q4Capex = [decimal]205.262
$q4DA = [decimal]145
$q4Tax = [decimal]0.305
$footwearCash = [decimal]16

# November operating balance sheet and a judgment about balance movements to the valuation date.
$reportedInventory = [decimal]1994.100
$reportedTradeAssets = [decimal]239.036 + [decimal]194.570 - [decimal]8.885
$reportedTradeLiabilities = [decimal]335.646 + [decimal]715.717 + [decimal]166.164 + [decimal]268.719 + [decimal]33.026
$startInventory = $reportedInventory - [decimal]150
$startTradeAssets = $reportedTradeAssets + [decimal]20
$startTradeLiabilities = $reportedTradeLiabilities - [decimal]40
$startPpe = [decimal]2058.762 + [decimal]34
$startOtherAssets = [decimal]333.547 + [decimal]7
$startOtherLiabilities = [decimal]69.261
$startGoodwill = [decimal]174
$startTaxPrepaid = [decimal]526.847 - [decimal]106.078
$startLeaseAssets = [decimal]1979.188
$startLeaseLiabilities = [decimal]2177.518
$openingLeaseGap = $startLeaseLiabilities - $startLeaseAssets
$daOtherFraction = [decimal]0.18
$nonLeaseCashExpense = [decimal]0

# Q4 - FY27 store, digital, and other shares within each segment (unreported geographic cross-tab, judgment).
$channelMix = @( @(0.475,0.425,0.10), @(0.49,0.43,0.08), @(0.41,0.38,0.21) )
# Distressed recovery, conditional at the end of P4, excluding the going-concern excess cash add-on.
$distressYear = 4
$distressAssets = @(150,720,135,277.5,175,50)   # cash, inventory, receivables, PP&E, brand, other
$distressClaims = @(350,330,520,150,700,150)  # secured/debt, trade, accruals, gift cards, lease, wind-down

# For years 2–10. F27 inputs are full-year channel-neutral segment growth used for the opening stub.
# Space is growth in productive average space, Comp is mature sales per square foot, digital grows
# with the same demand baseline plus incremental reach, and Other uses productive door/orders growth.
# Cost rows at Y1(FY27 slice), Y3, Y6 and Y10 in regional product/other cost of sales/local selling expense.
# Central includes ordinary overhead excluding separately modeled SBC.
$scenarios = @(
    @{
        Id='A'; Name='Global Premium'; Probability=[decimal]0.35; F27=@(-6,10,4)
        Space=@(@(1,2,2.4,2.5,2.5,2,2.0,1.4,1),@(7,9,9,8,7,6,5,3,2),@(6,8,9,9,8,7,6,4,2.5))
        Comp=@(@(1.5,4,5.5,5.5,5.5,4.5,4.5,3,2.1),@(4,5,6,6,6,5.5,5,4,2.7),@(3,5,6,6.5,6.5,5.5,5.5,4,2.7))
        Digital=@(1.0,1.8,2.2); Other=@(1.3,3.0,4.8); Basket=@(2,2,2)
        C1=@(@(34.0,10.8,28.0),@(23.0,14.1,26.8),@(29.8,17.8,32.5))
        C3=@(@(32.8,10.1,27.2),@(23.2,13.5,26.6),@(29.1,16.8,31.4))
        C6=@(@(31.4,9.3,25.8),@(23.2,12.9,25.9),@(28.5,15.6,30.2))
        C10=@(@(31.7,9.7,26.0),@(24.0,13.2,26.0),@(28.9,15.6,30.1))
        Central=@(14.8,13.8,12.7,12.9); Sbc=@(0.95,0.86,0.82,0.80)
        Capex=@(6.3,6.6,6.7,6.3); DA=@(5.1,5.0,4.8,4.8); OtherCap=@(1.05,1.10,1.10,1.05)
        InvDays=@(190,177,169,172); PayDays=@(41,43,44,43); Tax=@(30.5,29.7,29.2,29.0)
        R=[decimal]0.13
    },
    @{
        Id='B'; Name='Core Franchise'; Probability=[decimal]0.40; F27=@(-8,7,2)
        Space=@(@(0,1,1.2,1.3,1.4,1.4,1.7,1.4,1),@(5,4,4,3.5,3.5,3,3,2.5,2),@(4.5,4.2,4,4,4,4,4,3,2))
        Comp=@(@(0,2,3.3,3.8,3.6,3.6,3.6,3.0,2.1),@(1,1,1.5,2,2.5,2.5,2.5,2.5,2),@(0,1.1,2,2.5,3,3.0,3.2,3.1,2.3))
        Digital=@(0.8,1.0,1.3); Other=@(1,1.4,3.8); Basket=@(1.7,1.8,1.8)
        C1=@(@(34.5,11.0,28.2),@(23.4,14.4,27.0),@(30.3,18.1,33.0))
        C3=@(@(33.3,10.7,27.8),@(24.2,14.5,27.3),@(30.3,17.8,32.5))
        C6=@(@(32.8,10.1,27.1),@(24.9,14.6,27.2),@(30.0,16.8,31.8))
        C10=@(@(32.9,10.1,26.9),@(25.3,14.8,27.2),@(30.0,16.7,31.7))
        Central=@(15.2,14.8,14.0,13.7); Sbc=@(0.95,0.88,0.82,0.80)
        Capex=@(6.0,5.9,5.9,5.7); DA=@(5.2,5.0,4.7,4.55); OtherCap=@(1.0,1.00,1.0,1.0)
        InvDays=@(198,185,180,180); PayDays=@(40,41,42,42); Tax=@(30.5,29.8,29.5,29.5)
        R=$null
    },
    @{
        Id='C'; Name='Premium Erosion'; Probability=[decimal]0.20; F27=@(-11,2,-1)
        Space=@(@(-2,-2.5,-2.0,-0.7,-0.4,-0.2,0,0,0),@(2,1.7,1.5,1.5,1,1,1,1,1),@(1.5,1.0,0.5,0.6,0.8,0.8,1,1,1))
        Comp=@(@(-6,-4,-2,-0.8,1.7,1.8,1.8,1.9,2.0),@(0,-1,0,0.3,2,2.2,2.4,2.4,2.0),@(-1.5,-0.8,-0.1,0.5,2.3,2.3,2.5,2.5,2.1))
        Digital=@(0.2,0.4,0.5); Other=@(1.1,1.0,1.5); Basket=@(0.1,0.7,0.6)
        C1=@(@(35.1,11.5,28.5),@(24.1,14.9,27.4),@(31.0,18.8,33.2))
        C3=@(@(36.4,12.1,29.6),@(26.2,16.0,28.2),@(32.5,18.8,33.0))
        C6=@(@(35.4,11.2,27.9),@(27.3,15.8,27.5),@(32.0,17.7,32.0))
        C10=@(@(35.2,10.7,27.2),@(27.5,15.7,27.3),@(31.8,17.3,31.7))
        Central=@(15.5,16.1,15.6,15.0); Sbc=@(0.95,0.9,0.83,0.75)
        Capex=@(5.3,4.5,4.8,5.0); DA=@(5.5,5.2,4.9,4.5); OtherCap=@(0.95,0.85,0.85,0.85)
        InvDays=@(211,213,199,192); PayDays=@(37,36,37,38); Tax=@(30.5,30.5,30.0,29.8)
        R=$null
    },
    @{
        Id='D'; Name='China Exclusion'; Probability=[decimal]0.04; F27=@(-7,6,3)
        Space=@(@(0.5,1.4,1.8,1.8,1.8,1.6,1.7,1.4,1.2),@(-73,-22,0,0,0,0,0,0,0),@(5,6,6.5,6.5,6,5.5,5,4,2.5))
        Comp=@(@(0.7,3,4.1,4.3,4.2,4.2,4.0,3,2.2),@(-51,-14,2,2.5,2.5,2.5,2.5,2.5,2.5),@(1.4,3.5,4,4.5,4.2,4.0,3.9,3.4,2.6))
        Digital=@(0.9,0.0,1.6); Other=@(1.1,0.0,4.0); Basket=@(1.8,1.5,1.7)
        C1=@(@(34.4,11.0,28.2),@(23.4,14.3,27.0),@(30.0,18.0,32.8))
        C3=@(@(33.8,10.8,28.0),@(31.8,23.0,34.0),@(30.0,17.3,31.9))
        C6=@(@(32.8,10.3,27.2),@(30.2,18.9,31.0),@(29.6,16.2,30.9))
        C10=@(@(33.1,10.3,27.0),@(30.2,18.4,30.8),@(29.9,16.0,30.6))
        Central=@(15.2,15.6,14.0,13.6); Sbc=@(0.95,0.90,0.84,0.79)
        Capex=@(6.0,5.3,5.8,5.85); DA=@(5.25,5.0,4.8,4.65); OtherCap=@(1.0,0.95,1.00,1.0)
        InvDays=@(203,201,185,181); PayDays=@(39,39,41,42); Tax=@(30.5,30.3,29.8,29.5)
        R=$null
    }
)
$assumptions = [ordered]@{
    ProductCost=@(0.40,-1.2,1.6)
    LocalOverhead=@(0,-1.1,1.2)
    CentralOverhead=@(0,-1.0,1.3)
    AmericasGrowth=@(-0.55,-2.0,2.2)
    InternationalGrowth=@(0,-2.5,2.0)
    LongGrowth=@(2.50,1.80,3.30)
    AReturn=@(13.0,10.5,18.0)
    Tax=@(0,-2.0,2.5)
    Capex=@(-0.25,-0.6,0.8)
    InventoryDays=@(0,-20,20)
    OpeningCashBridge=@(190,90,320)
    UnavailableCash=@(130,70,220)
    MinimumCash=@(400,300,550)
    ChinaExit=@(225,125,400)
    TaxPrepaidRelease=@(112.248,0,240)
}

function Sum-Decimal($items) {
    [decimal]$total = 0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}
function Get-Stage([int]$year, $points) {
    if ($year -le 3) { $left=0; $right=1; $position=$year-1; $width=2 }
    elseif ($year -le 6) { $left=1; $right=2; $position=$year-3; $width=3 }
    else { $left=2; $right=3; $position=$year-6; $width=4 }
    [decimal]$points[$left] + ([decimal]$points[$right]-[decimal]$points[$left]) * ([decimal]$position/$width)
}
function New-Inputs {
    $values = @{}
    foreach ($name in $assumptions.Keys) { $values[$name] = [decimal]$assumptions[$name][0] }
    if ($Initial) { $values.ProductCost=0; $values.AmericasGrowth=0; $values.Capex=0 }
    $values
}
function Get-Values($inputs, [decimal]$rate, [bool]$noBorrow, [bool]$holdRatios) {
    $g = $inputs.LongGrowth / 100
    if ($rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $excess = $reportedCash - $disclosedBuybacks + $inputs.OpeningCashBridge - $inputs.MinimumCash - $inputs.UnavailableCash
    $funding = $debtShare
    if ($noBorrow) { $funding = [decimal]0 }
    $q4Sales = Sum-Decimal $q4SegmentSales
    $q4CostTotal = [decimal]0
    foreach ($j in 0..2) { $q4CostTotal += $q4SegmentSales[$j] * (Sum-Decimal $q4Costs[$j]) / 100 }
    $q4Ebit = $q4Sales - $q4CostTotal - $q4Central - $q4Sbc
    $all = foreach ($scenario in $scenarios) {
        $channels = [object[]]::new(3)
        $spaceIndex = @([decimal]1,[decimal]1,[decimal]1)
        $equivalentDoors = @([decimal]486,[decimal]178,[decimal]173)
        $productivity = @([decimal]1,[decimal]1,[decimal]1)
        $oldDebt = $openingDebt
        $inventory = $startInventory
        $tradeAssets = $startTradeAssets
        $tradeLiabilities = $startTradeLiabilities
        $ppe = $startPpe
        $otherAssets = $startOtherAssets
        $otherLiabilities = $startOtherLiabilities
        $leaseAsset = $startLeaseAssets
        $leaseLiability = $startLeaseLiabilities
        $taxPrepaid = $startTaxPrepaid
        $operatingCash = $inputs.MinimumCash
        $nwc = $inventory+$tradeAssets-$tradeLiabilities+$taxPrepaid+$operatingCash
        $equity = $nwc + $ppe + $otherAssets - $otherLiabilities + $startGoodwill + $leaseAsset - $leaseLiability - $oldDebt
        $openingBalance = 'cash {0:N1}, inventory {1:N1}, trade assets {2:N1}, trade liabilities {3:N1}, net PPE {4:N1}, other net operating assets {5:N1}, goodwill {6:N1}, ROU {7:N1}, lease liabilities {8:N1}, debt {9:N1}, operating equity {10:N1}' -f $inputs.MinimumCash,$inventory,$tradeAssets,$tradeLiabilities,$ppe,($otherAssets-$otherLiabilities),$startGoodwill,$leaseAsset,$leaseLiability,$oldDebt,$equity
        $previousSales = (Sum-Decimal $nineMonthSales)+$q4Sales
        [decimal]$pv = 0
        [decimal]$factor = 1
        $fixed = $null
        $rows = foreach ($year in 1..10) {
            $cycle = [decimal]1
            $cycleAverage = [decimal]0
            if ($year -ge 9) { $cycleAverage = [decimal]($year-8)/2 }
            if ($year -eq 7) { $cycle = [decimal]0.890 }
            if ($year -eq 8) { $cycle = [decimal]1.12 }
            if ($year -eq 9) { $cycle = [decimal]1.003 }
            $nextFiscalEbit = [decimal]0
            [decimal]$productTotal = 0
            [decimal]$localCostTotal = 0
            [decimal]$occupancyTotal = 0
            [decimal]$sellingTotal = 0
            [decimal]$total = 0
            [decimal]$totalFiscal27 = 0
            [decimal]$newEquivalentDoors = 0
            $regionRows = foreach ($j in 0..2) {
                if ($year -eq 1) {
                    $fiscal27 = ($q4SegmentSales[$j]+$nineMonthSales[$j])*(1+[decimal]$scenario.F27[$j]/100)
                    $totalFiscal27 += $fiscal27
                    $regionSales = $q4SegmentSales[$j]*$remainingQ4 + $fiscal27*$followingFiscalYearPortion
                    $channels[$j] = @(
                        $regionSales * [decimal]$channelMix[$j][0]
                        $regionSales * [decimal]$channelMix[$j][1]
                        $regionSales * [decimal]$channelMix[$j][2]
                    )
                } else {
                    $index = $year-2
                    $space = [decimal]$scenario.Space[$j][$index]/100
                    $comp = [decimal]$scenario.Comp[$j][$index]/100
                    if ($year -le 6 -and $j -eq 0 -and $scenario.Id -in @('A','B','D')) { $comp += $inputs.AmericasGrowth/100 }
                    if ($year -le 6 -and $j -gt 0 -and $scenario.Id -in @('A','B')) { $comp += $inputs.InternationalGrowth/100 }
                    $basket = [decimal]$scenario.Basket[$j]/100
                    $visitsConversion = ((1+$comp)/(1+$basket))*$cycle
                    $scale = [decimal]1
                    if ($year -ge 7) { $scale = [decimal]0.5 }
                    if ($year -eq 10) { $scale = [decimal]0.25 }
                    $digitalReach = (1+[decimal]$scenario.Digital[$j]*$scale/100)
                    $partnerReach = (1+[decimal]$scenario.Other[$j]*$scale/100)
                    if ($scenario.Id -eq 'D' -and $j -eq 1 -and $year -eq 2) { $digitalReach=[decimal]0.23; $partnerReach=[decimal]0.32 }
                    if ($space -gt 0) { $newEquivalentDoors += $equivalentDoors[$j]*$space }
                    $equivalentDoors[$j] *= 1+$space
                    $spaceIndex[$j] *= (1+$space)
                    $productivity[$j] *= $visitsConversion*(1+$basket)
                    $channels[$j][0] *= (1+$space)*$visitsConversion*(1+$basket)
                    $channels[$j][1] *= $digitalReach*$visitsConversion*(1+$basket)
                    $channels[$j][2] *= $partnerReach*$visitsConversion*(1+$basket)
                    $regionSales = Sum-Decimal $channels[$j]
                }
                $costs = foreach ($k in 0..2) {
                    Get-Stage $year @($scenario.C1[$j][$k],$scenario.C3[$j][$k],$scenario.C6[$j][$k],$scenario.C10[$j][$k])
                }
                $weight = [decimal]($year-1)/9
                $costs[0] += $inputs.ProductCost*$weight
                $costs[1] += $inputs.LocalOverhead*$weight*[decimal]0.55
                $costs[2] += $inputs.LocalOverhead*$weight*[decimal]0.45
                if ($year -eq 7) { $costs[0]+=[decimal]0.75; $costs[1]+=[decimal]0.90; $costs[2]+=[decimal]0.60 }
                if ($year -eq 8) { $costs[0]+=[decimal]0.25; $costs[1]+=[decimal]0.20 }
                $costs[0] += [decimal]0.10*$cycleAverage
                $costs[1] += [decimal]0.15*$cycleAverage
                $costs[2] += [decimal]0.10*$cycleAverage
                [decimal]$product = $regionSales*$costs[0]/100
                [decimal]$occupancy = $regionSales*$costs[1]/100
                [decimal]$selling = $regionSales*$costs[2]/100
                if ($year -eq 1) {
                    $priorPart = $q4SegmentSales[$j]*$remainingQ4/100
                    $followingPart = $fiscal27*$followingFiscalYearPortion/100
                    $product = $priorPart*[decimal]$q4Costs[$j][0]+$followingPart*$costs[0]
                    $occupancy = $priorPart*[decimal]$q4Costs[$j][1]+$followingPart*$costs[1]
                    $selling = $priorPart*[decimal]$q4Costs[$j][2]+$followingPart*$costs[2]
                    $nextFiscalEbit += $fiscal27*(1-(Sum-Decimal $costs)/100)
                }
                $productTotal += $product
                $occupancyTotal += $occupancy
                $sellingTotal += $selling
                $localCostTotal += $product+$occupancy+$selling
                $total += $regionSales
                [pscustomobject]@{ Region=@('Americas','China Mainland','Rest of World')[$j]; Sales=$regionSales; Stores=$channels[$j][0]; Digital=$channels[$j][1]; Other=$channels[$j][2]; SpaceIndex=$spaceIndex[$j]; Productivity=$productivity[$j]; Product=$product; Occupancy=$occupancy; Selling=$selling; SegmentEbit=$regionSales-$product-$occupancy-$selling }
            }
            $centralRate = (Get-Stage $year $scenario.Central)+$inputs.CentralOverhead*([decimal]($year-1)/9)
            if ($year -eq 7) { $centralRate += [decimal]0.65 }
            if ($year -eq 8) { $centralRate += [decimal]0.10 }
            $centralRate += [decimal]0.10*$cycleAverage
            $sbcRate = Get-Stage $year $scenario.Sbc
            $corp = $total*$centralRate/100
            $sbc = $total*$sbcRate/100
            $margin = ($total-$localCostTotal-$corp-$sbc)/$total
            $capexRate = ((Get-Stage $year $scenario.Capex)+$inputs.Capex)/100
            $daRate = (Get-Stage $year $scenario.DA)/100
            $otherRate = (Get-Stage $year $scenario.OtherCap)/100
            $taxRate = ((Get-Stage $year $scenario.Tax)+$inputs.Tax*([decimal]($year-1)/9))/100
            if ($year -eq 1) {
                $corp = $q4Central*$remainingQ4+$totalFiscal27*$followingFiscalYearPortion*$centralRate/100
                $sbc = $q4Sbc*$remainingQ4+$totalFiscal27*$followingFiscalYearPortion*$sbcRate/100
                $nextFiscalEbit -= $totalFiscal27*($centralRate+$sbcRate)/100
                $margin = ($total-$localCostTotal-$corp-$sbc)/$total
                $capexRate = ($q4Capex*[decimal]0.52+$totalFiscal27*$followingFiscalYearPortion*[decimal]$scenario.Capex[0]/100)/$total
                $daRate = ($q4DA*$remainingQ4+$totalFiscal27*$followingFiscalYearPortion*[decimal]$scenario.DA[0]/100)/$total
            }
            $inventoryDays = (Get-Stage $year $scenario.InvDays)+$inputs.InventoryDays
            $payDays = Get-Stage $year $scenario.PayDays
            if ($year -eq 7) { $inventoryDays+=10 }
            if ($year -eq 8) { $inventoryDays+=3 }
            $inventory = $productTotal*$inventoryDays/365
            $tradeAssets = $total*[decimal]0.041
            $tradeLiabilities = $productTotal*$payDays/365 + $total*[decimal]0.108
            $previousNwc = $nwc
            $operatingCash = $inputs.MinimumCash*$total/((Sum-Decimal $nineMonthSales)+$q4Sales)
            $oldTaxPrepaid = $taxPrepaid
            if ($year -le 3) { $taxPrepaid -= $inputs.TaxPrepaidRelease*[decimal]@(0.50,0.32,0.18)[$year-1] }
            $nwc = $inventory+$tradeAssets-$tradeLiabilities+$taxPrepaid+$operatingCash
            if ($year -eq 6) {
                $fixed = @{ Margin=$margin; Capex=$capexRate; DA=$daRate; WC=$nwc/$total; Product=$productTotal/$total; Occupancy=$occupancyTotal/$total; Selling=$sellingTotal/$total; Corp=$corp/$total; Sbc=$sbc/$total; TradeWC=($nwc-$taxPrepaid-$operatingCash)/$total }
            }
            if ($holdRatios -and $year -gt 6) {
                $margin=$fixed.Margin
                $capexRate=$fixed.Capex
                $daRate=$fixed.DA
                $nwc=$total*$fixed.TradeWC+$taxPrepaid+$operatingCash
                $inventory=$nwc-$tradeAssets+$tradeLiabilities-$taxPrepaid-$operatingCash
                $productTotal=$total*$fixed.Product
                $occupancyTotal=$total*$fixed.Occupancy
                $sellingTotal=$total*$fixed.Selling
                $corp=$total*$fixed.Corp
                $sbc=$total*$fixed.Sbc
            }
            $ebit = $total*$margin
            $interest = $oldDebt*$borrowingRate
            $tax = ($ebit-$interest)*$taxRate
            if ($year -eq 1) { $tax = $q4Ebit*$remainingQ4*$q4Tax+$nextFiscalEbit*$followingFiscalYearPortion*$taxRate }
            $netIncome = $ebit-$interest-$tax
            $capex = $total*$capexRate
            $da = $total*$daRate
            $replacementCapex = $da*(1-$daOtherFraction)*[decimal]0.90
            if ($year -eq 1) { $newEquivalentDoors = [decimal]28 }
            $doorCapex = ($newEquivalentDoors+(Sum-Decimal $equivalentDoors)*[decimal]0.01)*[decimal]1.20*(1+[decimal]0.02*($year-1))
            $infrastructureCapex = $capex-$replacementCapex-$doorCapex
            $otherCapex = $total*$otherRate
            $transientCash = [decimal]0
            if ($year -eq 1) { $transientCash = $footwearCash }
            if ($year -eq 2 -and $scenario.Id -eq 'D') { $transientCash += $inputs.ChinaExit }
            if ($year -eq 3 -and $scenario.Id -eq 'C') { $transientCash += [decimal]35 }
            $deltaWc = $nwc-$previousNwc
            $netInvestment = $capex-$da+$deltaWc+$otherCapex+$transientCash
            $borrow = $funding*$netInvestment
            $debt = $oldDebt+$borrow
            $owner = $netIncome+$da-$capex-$deltaWc-$otherCapex-$transientCash+$borrow
            $ppe += $capex-$da*(1-$daOtherFraction)
            $otherAssets += $otherCapex-$da*$daOtherFraction
            $leaseLiability = [decimal]0
            $adjustedSpace = [decimal]0
            for ($j = 0; $j -lt 3; $j++) { $adjustedSpace += $spaceIndex[$j]*[decimal]@(0.58,0.22,0.20)[$j] }
            $leaseLiability = $startLeaseLiabilities*$adjustedSpace*(1+[decimal]0.018*($year-1))
            $leaseAsset = $leaseLiability-$openingLeaseGap
            $equity += $netIncome-$transientCash-$owner
            $operatingAssets = $operatingCash+$inventory+$tradeAssets+$taxPrepaid+$ppe+$otherAssets+$leaseAsset+$startGoodwill
            $operatingLiabilities = $tradeLiabilities+$leaseLiability+$otherLiabilities
            $balance = $operatingAssets-$operatingLiabilities-$debt-$equity
            if ([math]::Abs($balance) -gt [decimal]0.000001) { throw "Balance sheet failed for $($scenario.Id) at P$year, gap $balance" }
            $factor *= 1+$rate
            $pv += $owner/$factor
            [pscustomobject]@{
                Id=$scenario.Id; Year=$year; Ends=([datetime]'2026-12-11').AddYears($year).ToString('yyyy-MM-dd'); Sales=$total; Growth=$total/$previousSales-1;
                Americas=$regionRows[0].Sales; China=$regionRows[1].Sales; Rest=$regionRows[2].Sales; Regions=$regionRows
                Product=$productTotal; Occupancy=$occupancyTotal; Selling=$sellingTotal; Corporate=$corp; SBC=$sbc; EBIT=$ebit; Margin=$margin
                Tax=$tax; CashTax=$tax+$taxPrepaid-$oldTaxPrepaid; TaxPrepaid=$taxPrepaid; TaxRate=$taxRate; NI=$netIncome; NetIncomeCommon=$netIncome-$transientCash; Interest=$interest; DA=$da; Capex=$capex; ReplacementCapex=$replacementCapex; StoreProjectCapex=$doorCapex; InfrastructureCapex=$infrastructureCapex; WCInvestment=$deltaWc; OtherCapex=$otherCapex
                TransientCash=$transientCash; NetBorrowing=$borrow; OwnerCash=$owner; DiscountFactor=$factor; PV=$owner/$factor
                Cash=$operatingCash; Inventory=$inventory; TradeAssets=$tradeAssets; TradeLiabilities=$tradeLiabilities; WC=$nwc;
                PPE=$ppe; OtherAssets=$otherAssets; Goodwill=$startGoodwill; ROU=$leaseAsset; LeaseLiability=$leaseLiability
                OtherLiabilities=$otherLiabilities; Debt=$debt; Equity=$equity; Assets=$operatingAssets; Liabilities=$operatingLiabilities; BalanceCheck=$balance
                FY27=$totalFiscal27; Q4Ebit=$q4Ebit
            }
            $previousSales = $total
            $oldDebt = $debt
        }
        $last = $rows[-1]
        $terminalReturn = $rate
        if ($scenario.Id -eq 'A') { $terminalReturn=$inputs.AReturn/100 }
        $terminalSales = $last.Sales*(1+$g)
        $terminalEbit = $terminalSales*$last.Margin
        $terminalNopat = $terminalEbit*(1-$last.TaxRate)
        $terminalNI = ($terminalEbit-$oldDebt*$borrowingRate)*(1-$last.TaxRate)
        $reinvestmentShare = $g/$terminalReturn
        $terminalInvest = $reinvestmentShare*$terminalNopat
        $terminalBorrow = $funding*$terminalInvest
        $terminalDA = $last.DA*(1+$g)
        $terminalOtherCapex = $last.OtherCapex*(1+$g)
        $terminalWC = ($last.WC-$last.TaxPrepaid)*$g
        $terminalCapex = $terminalInvest+$terminalDA-$terminalWC-$terminalOtherCapex
        $terminalOwner = $terminalNI-$terminalInvest+$terminalBorrow
        $terminalValue = $terminalOwner/($rate-$g)
        $terminalPv = $terminalValue/$factor
        $raw = ($pv+$terminalPv+$excess)/$shares
        [pscustomobject]@{
            Id=$scenario.Id; Name=$scenario.Name; Probability=$scenario.Probability; Rows=$rows; Opening=$openingBalance; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
            PvCash=$pv; PvTV=$terminalPv; Excess=$excess; R=$terminalReturn; ReinvestShare=$reinvestmentShare; TS=$terminalSales; TEbit=$terminalEbit; TNopat=$terminalNopat;
            TNI=$terminalNI; TDA=$terminalDA; TCapex=$terminalCapex; TWC=$terminalWC; TOtherCapex=$terminalOtherCapex; TInvest=$terminalInvest; TBorrow=$terminalBorrow; TOwner=$terminalOwner; TV=$terminalValue; Rate=$rate
        }
    }
    $distressFactor = [decimal]1
    for ($i=1; $i -le $distressYear; $i++) { $distressFactor *= 1+$rate }
    $distressSurplus = (Sum-Decimal $distressAssets)-(Sum-Decimal $distressClaims)
    if ($noBorrow) { $distressSurplus += [decimal]$distressClaims[0] }
    $raw = $distressSurplus/$distressFactor/$shares
    $all += [pscustomobject]@{Id='E';Name='Financial Restructuring';Probability=[decimal]0.01;Raw=$raw;Value=[math]::Max([decimal]0,$raw);DistressSurplus=$distressSurplus}
    $weighted = Sum-Decimal ($all | ForEach-Object { $_.Probability*$_.Value })
    if ((Sum-Decimal $all.Probability) -ne 1) { throw 'Probabilities must sum to one' }
    [pscustomobject]@{All=$all; Weighted=$weighted; Excess=$excess; Yield=$treasuryYield; ERP=$adjustedErp; Rate=$rate; g=$g; L=$funding}
}

# Known ordinary annuity / Gordon dividend check.
$knownDiscount = [decimal]1
foreach ($year in 1..2) { $knownDiscount *= [decimal]1.10 }
if ($knownDiscount -ne [decimal]1.21 -or ([decimal]6/([decimal]0.08-[decimal]0.02)) -ne 100) { throw 'Known decimal checks failed.' }

$values = New-Inputs
$base = Get-Values $values $baseRate $false $false
$minus = Get-Values $values ($baseRate-[decimal]0.01) $false $false
$plus = Get-Values $values ($baseRate+[decimal]0.01) $false $false
$noDebt = Get-Values $values $baseRate $true $false
$frozen = Get-Values $values $baseRate $false $true
$summary = foreach ($i in 0..4) {
    $path = $base.All[$i]
    [pscustomobject]@{
        ID=$path.Id; P=$path.Probability; Value=[decimal]::Round($path.Value,2); Unfloored=[decimal]::Round($path.Raw,2);
        Minus100=[decimal]::Round($minus.All[$i].Value,2); Plus100=[decimal]::Round($plus.All[$i].Value,2);
        NoBorrowing=[decimal]::Round($noDebt.All[$i].Value,2); HoldRatios=[decimal]::Round($frozen.All[$i].Value,2)
    }
}
$ranges = foreach ($key in $assumptions.Keys) {
    $lo = New-Inputs
    $hi = New-Inputs
    $lo[$key]=[decimal]$assumptions[$key][1]
    $hi[$key]=[decimal]$assumptions[$key][2]
    $atLo = (Get-Values $lo $baseRate $false $false).Weighted
    $atHi = (Get-Values $hi $baseRate $false $false).Weighted
    [pscustomobject]@{Key=$key;Base=$values[$key];Low=$lo[$key];High=$hi[$key];ValueLow=[decimal]::Round($atLo,2);ValueHigh=[decimal]::Round($atHi,2);Spread=[decimal]::Round([math]::Abs($atHi-$atLo),2)}
}
'Rates: Treasury {0:P2}, ERP {1:P2}, r {2:P2}, g {3:P2}, L {4:P2}; excess {5:N3}, invested capital {6:N3}, outstanding {7:N6}m' -f $treasuryYield,$adjustedErp,$base.Rate,$base.g,$debtShare,$base.Excess,$latestInvestedCapital,$shares
$summary | Format-Table -AutoSize | Out-String -Width 200
'Weighted base {0:N2}; minus {1:N2}; plus {2:N2}; no borrowing {3:N2}; ratios held {4:N2}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noDebt.Weighted,$frozen.Weighted
$ranges | Sort-Object Spread -Descending | Format-Table -AutoSize | Out-String -Width 200
if ($Details -or $Save) {
    $annual = @($base.All | Where-Object { $_.Rows } | ForEach-Object { $_.Rows })
    $regional = foreach ($row in $annual) {
        foreach ($region in $row.Regions) {
            [pscustomobject]@{ID=$row.Id;Year=$row.Year; Region=$region.Region; Sales=$region.Sales; Stores=$region.Stores; Digital=$region.Digital; Other=$region.Other; SpaceIndex=$region.SpaceIndex; Productivity=$region.Productivity; Product=$region.Product; Occupancy=$region.Occupancy; Selling=$region.Selling; SegmentEbit=$region.SegmentEbit}
        }
    }
    $terminal = $base.All | Where-Object { $_.Rows } | Select-Object Id,R,ReinvestShare,TS,TEbit,TNopat,TNI,TDA,TCapex,TWC,TOtherCapex,TInvest,TBorrow,TOwner,TV,PvTV,PvCash,Excess
    if ($Details) {
        $base.All[0].Opening
        $annual | Select-Object Id,Year,@{n="Sales";e={[decimal]::Round($_.Sales,1)}},@{n="Margin";e={"{0:P2}" -f $_.Margin}},@{n="NI";e={[decimal]::Round($_.NI,1)}},@{n="OwnerCash";e={[decimal]::Round($_.OwnerCash,1)}},@{n="BSCheck";e={[decimal]::Round($_.BalanceCheck,8)}} | Format-Table -AutoSize | Out-String -Width 180
        $terminal | Format-Table -AutoSize | Out-String -Width 280
    }
    if ($Save) {
        $annual | Select-Object -Property * -ExcludeProperty Regions | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-schedules.csv') -Encoding UTF8
        $regional | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-segments.csv') -Encoding UTF8
        $terminal | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-terminal.csv') -Encoding UTF8
        $ranges | Sort-Object Spread -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-ranges.csv') -Encoding UTF8
        $summary | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv') -Encoding UTF8
    }
}






