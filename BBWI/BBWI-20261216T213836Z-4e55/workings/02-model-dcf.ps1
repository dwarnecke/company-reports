param(
    [hashtable]$Overrides = @{},
    [switch]$Save,
    [switch]$SkipScreen
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
foreach ($item in $Overrides.GetEnumerator()) {
    if (-not $ModelInputs.Contains($item.Key)) { throw "Unknown input $($item.Key)" }
    $ModelInputs[$item.Key] = [decimal]$item.Value
}

function Get-PresentValue([decimal]$Cash, [decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($year = 1; $year -le $Period; $year++) { $factor *= (1 + $Rate) }
    $Cash / $factor
}

$knownPV = (Get-PresentValue 110 0.10 1) + (Get-PresentValue 121 0.10 2)
if ($knownPV -ne [decimal]200) { throw 'Discount-factor check failed.' }

function Get-Opening($x) {
    $fy26End = [datetime]'2027-01-30'
    $q3End = [datetime]'2026-10-31'
    $elapsedDays = ($x.ValuationDate - $q3End).Days
    $q4Days = ($fy26End - $q3End).Days
    $timeElapsed = [decimal]$elapsedDays / [decimal]$q4Days
    $q4Sales = $x.PriorQ4Sales * (1 + $x.Q4SalesChange)
    $q4 = [decimal[]]@(($q4Sales - $x.Q4NonStore[0] - $x.Q4NonStore[1] - $x.Q4NonStore[2]),
        $x.Q4NonStore[0],$x.Q4NonStore[1],$x.Q4NonStore[2])
    $base = [decimal[]]::new(4)
    $baseSales = [decimal]0
    for ($channel = 0; $channel -lt $base.Length; $channel++) {
        $base[$channel] = $x.Ytd26[$channel] + $q4[$channel]
        $baseSales += $base[$channel]
    }
    $q4CostRates = [decimal[]]($x.Q4MerchRate,$x.Q4OccupancyRate,$x.Q4SellingRate,
        $x.Q4MarketingRate,$x.Q4GandAExSBCRate,$x.Q4SBCRate)
    $q4Margin = [decimal]1
    foreach ($cost in $q4CostRates) { $q4Margin -= $cost }
    $q4Free = $x.FCF26 - ($x.YtdCFO - $x.YtdCapex)
    $stubFree = $q4Free * $x.StubCashElapsed
    $stubDA = $x.Q4Da * $timeElapsed
    $stubCapex = $x.Q4Capex * $x.StubCapexElapsed
    $stubIncome = ($q4Sales * $x.StubSalesElapsed * $q4Margin - $x.Q4Interest * $timeElapsed) * (1 - $x.Q4Tax)
    $stubIncomeAndDA = $stubIncome + $stubDA
    $stubWC = $stubIncomeAndDA - $stubCapex - $stubFree
    $stubDividend = $x.BasicShares * $x.Dividend
    $grossCash = $x.OctCash + $stubFree - $stubDividend - $x.ExtraStubUses
    $excessCash = [math]::Max([decimal]0, $grossCash - $x.OperatingCash - $x.TrappedCash)
    $retainedCash = $grossCash - $excessCash
    $eastonBook = $x.EastonCurrent + $x.EastonOther
    $eastonValue = $eastonBook * $x.EastonRecovery
    $leaseCurrent = $x.FinanceLease / 2
    $octOpAccrued = $x.OctAccrued - $leaseCurrent
    $octWC = $x.OctAR + $x.OctInventory + $x.OctPrepaid - $x.OctAP - $octOpAccrued
    $openingWC = $octWC + $stubWC
    $stubAccrued = $x.OctAR + $x.StubInventory + $x.OctPrepaid - $x.StubAP - $openingWC
    $bondFace = [decimal]0
    foreach ($bond in $Bonds) { $bondFace += $bond.Principal }
    $bookFinancingDebt = $x.BondBook + $x.FinanceLease
    $bookCapital = $bookFinancingDebt + $x.ReportedCommonEquity + $x.Minority - $eastonBook -
        [math]::Max([decimal]0, $x.OctCash - $x.OperatingCash - $x.TrappedCash)
    $opEquity = $x.ReportedCommonEquity - ($bondFace - $x.BondBook) + $stubIncome -
        $stubDividend - $x.ExtraStubUses - $excessCash - $eastonBook
    return [pscustomobject]@{
        Q4 = $q4; Q4Sales = $q4Sales; Base = $base; Sales = $baseSales; Q4CostRates = $q4CostRates
        OctWC = $octWC; WC = $openingWC; AR = $x.OctAR; Inventory = $x.StubInventory
        Prepaid = $x.OctPrepaid; AP = $x.StubAP; Accrued = $stubAccrued
        PPE = $x.OctPPE + $stubCapex - $stubDA; GrossCash = $grossCash; Cash = $retainedCash
        ExcessCash = $excessCash; EastonValue = $eastonValue; ExcessAssets = $excessCash + $eastonValue
        StubFCF = $stubFree; StubCapex = $stubCapex; StubDA = $stubDA; StubWC = $stubWC
        StubIncome = $stubIncome; StubDividend = $stubDividend; TimeElapsed = $timeElapsed
        OtherAssets = $x.OctOtherAssets - $x.EastonOther
        OtherLiabilities = $x.OctLongOther - ($x.FinanceLease - $leaseCurrent)
        BookCapital = $bookCapital; L = $bookFinancingDebt / $bookCapital
        Equity = $opEquity; BondFace = $bondFace; Debt = $bondFace + $x.FinanceLease
    }
}

function Get-RevenueSchedule($x, $c, $opening) {
    $space = $x.BaselineSpace
    $storeVolumePerArea = $opening.Base[0] / $space
    $storePriceIndex = [decimal]1
    $directOrders = $opening.Base[1]
    $directBasket = [decimal]1 - $x.DirectShipMix
    $directShip = $x.DirectShipMix
    $intlDoors = $x.BaselinePartners
    $productPerDoor = $opening.Base[2] * (1 - $x.IntlRoyaltyMix) / $intlDoors
    $royaltyPerDoor = $opening.Base[2] * $x.IntlRoyaltyMix / $intlDoors
    $ultaDoors = $x.BaselineUltaDoors
    $ultaRevenuePerDoor = $opening.Base[3] * $x.WholesaleStoreMix / $ultaDoors
    $amazonOrders = $opening.Base[3] * (1 - $x.WholesaleStoreMix)
    $amazonPrice = [decimal]1
    $priorSales = $opening.Sales
    $priorQuarter = $opening.Q4
    $remaining = 1 - $x.StubSalesElapsed
    $catchup = [decimal]1
    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $space *= (1 + $c.Space[$i])
        $storeVolumePerArea *= (1 + $c.Traffic[$i] + $x.StoreTrafficAdj) * (1 + $x.BasketUnits[$i])
        $storePriceIndex *= (1 + $x.StorePrice[$i] + $c.PartnerPrice)
        $directOrders *= 1 + $c.Orders[$i] + $x.OwnDirectAdj
        $directBasket *= 1 + $x.StorePrice[$i] + $c.PartnerPrice
        $directShip *= 1 + $x.DirectShipGrowth
        $intlDoors *= 1 + $c.IntlDoors[$i]
        $productPerDoor *= (1 + $c.PartnerVelocity[$i] + $x.PartnerAdj / 3) * (1 + $x.IntlNetPriceGrowth + $c.PartnerPrice)
        $royaltyPerDoor *= (1 + $c.PartnerVelocity[$i] + $x.PartnerAdj / 3) * (1 + $x.IntlNetPriceGrowth)
        $ultaDoors *= 1 + $c.UltaDoors[$i]
        $ultaRevenuePerDoor *= (1 + $x.DomesticWholesalePrice + $c.PartnerPrice) * (1 + $x.PartnerAdj)
        $amazonOrders *= 1 + $c.AmazonOrders[$i] + $x.PartnerAdj
        $amazonPrice *= 1 + $x.DomesticWholesalePrice + $c.PartnerPrice
        if ($year -eq 4) {
            $storeVolumePerArea *= $catchup
            $directOrders *= $catchup
            $productPerDoor *= $catchup
            $royaltyPerDoor *= $catchup
            $ultaRevenuePerDoor *= $catchup
            $amazonOrders *= $catchup
        }
        $stores = $space * $storeVolumePerArea * $storePriceIndex
        $direct = $directOrders * ($directBasket + $directShip)
        $international = $intlDoors * ($productPerDoor + $royaltyPerDoor)
        $wholesale = $ultaDoors * $ultaRevenuePerDoor + $amazonOrders * $amazonPrice
        $annualSales = $stores + $direct + $international + $wholesale
        if ($year -eq 3) {
            $quarterBeforeShock = $stores * $opening.Q4[0] / $opening.Base[0] +
                $direct * $opening.Q4[1] / $opening.Base[1] +
                $international * $opening.Q4[2] / $opening.Base[2] +
                $wholesale * $opening.Q4[3] / $opening.Base[3]
            $carryover = $priorQuarter[0] + $priorQuarter[1] + $priorQuarter[2] + $priorQuarter[3]
            $shock = ($priorSales * (1 - $x.CycleDepth) - $remaining * $carryover) /
                ($annualSales - $remaining * $quarterBeforeShock)
            $referenceShock = ($priorSales * (1 - $x.ReferenceCycleDepth) - $remaining * $carryover) /
                ($annualSales - $remaining * $quarterBeforeShock)
            $catchup += $c.CycleRecovery * ($referenceShock / $shock - 1)
            $storeVolumePerArea *= $shock
            $directOrders *= $shock
            $productPerDoor *= $shock
            $royaltyPerDoor *= $shock
            $ultaRevenuePerDoor *= $shock
            $amazonOrders *= $shock
            $stores *= $shock
            $direct *= $shock
            $international *= $shock
            $wholesale *= $shock
            $annualSales = $stores + $direct + $international + $wholesale
        }
        $revenue = [decimal[]]($stores,$direct,$international,$wholesale)
        $quarter = [decimal[]]::new(4)
        for ($channel = 0; $channel -lt $quarter.Length; $channel++) {
            $quarter[$channel] = $revenue[$channel] * $opening.Q4[$channel] / $opening.Base[$channel]
            $revenue[$channel] += $remaining * ($priorQuarter[$channel] - $quarter[$channel])
        }
        $priorSales = $revenue[0] + $revenue[1] + $revenue[2] + $revenue[3]
        $priorQuarter = $quarter
        [pscustomobject]@{
            Stores = $revenue[0]; Direct = $revenue[1]; International = $revenue[2]; Wholesale = $revenue[3]
            Sales = $priorSales; AnnualSales = $annualSales
            AnnualStores = $stores; AnnualDirect = $direct; AnnualInternational = $international; AnnualWholesale = $wholesale
            Q4 = $quarter[0] + $quarter[1] + $quarter[2] + $quarter[3]
            Space = $space; StorePriceIndex = $storePriceIndex; DirectBasket = $directBasket + $directShip
            IntlDoors = $intlDoors; DomesticPartnerDoorIndex = $ultaDoors / $x.BaselineUltaDoors
        }
    }
}

function Get-BaseInterest($x, $c, [int]$Year) {
    $rate = $c.RefiRate + $x.RefiAdj
    $interest = [decimal]0
    foreach ($bond in $Bonds) {
        $coupon = $bond.Coupon
        if ($Year -gt $bond.Refi) { $coupon = $rate }
        $interest += $bond.Principal * $coupon
    }
    $leasingRate = [decimal]0.065
    if ($Year -ge 3) { $leasingRate = $rate }
    $interest + $x.FinanceLease * $leasingRate
}

function Get-MarginalCollateral($x, $c, [decimal]$AR, [decimal]$Inventory) {
    $c.CreditHaircut * ($AR * $x.EligibleAR * $x.ARAdvance +
        $Inventory * $x.EligibleFinishedGoods * $x.NOLV * $x.InventoryAdvance)
}

function Invoke-Case($x, $c, [decimal]$Rate, [bool]$NoBorrow, [bool]$Freeze) {
    $opening = Get-Opening $x
    $rev = @(Get-RevenueSchedule $x $c $opening)
    $ppe = $opening.PPE
    $wc = $opening.WC
    $dta = $x.OctDTA
    $equity = $opening.Equity
    $draw = [decimal]0
    $retiredDebt = [decimal]0
    $pv = [decimal]0
    $wage = [decimal]1
    $overhead = [decimal]1
    $occupancyEscalation = [decimal]1
    $basePartnerAR = ($opening.Base[2] + $opening.Base[3]) * $x.ARPartnerDays / 365
    $baseAROther = $opening.AR - $basePartnerAR
    $lastSales = $opening.Sales
    $lendable = $x.ABLAvailable - $x.ABLReserve
    $baseCollateral = Get-MarginalCollateral $x $c $opening.AR $opening.Inventory
    $shieldWeights = [decimal[]](.30,.25,.20,.15,.10,0,0,0,0,0)
    $q4AnchorCost = [decimal[]](.412,.164,.173,.043,.075,.0043)
    $priorQuarterCosts = [decimal[]]@($opening.Q4CostRates | ForEach-Object { $_ * $opening.Q4Sales })
    $priorQuarterCapex = $x.Q4Capex
    $priorQuarterDA = $x.Q4Da
    $remaining = 1 - $x.StubSalesElapsed
    $forecast = @(
        for ($year = 1; $year -le 10; $year++) {
            $k = $year - 1
            $sales = $rev[$k].Sales
            $annual = $rev[$k].AnnualSales
            $areaIndex = $rev[$k].Space / $x.BaselineSpace
            $wage *= 1 + $x.WageEscalator
            $overhead *= 1 + $x.OverheadEscalator
            $occupancyEscalation *= 1 + [decimal]0.022
            $efficiencyProgress = [decimal]$year / 10
            $depreciation = $ppe * $x.DAndARate
            $capex = $annual * ($x.InvestmentRate + $x.CapexAdj) + $c.Projects[$k]
            $mixProduct = [decimal]0.25 * ($rev[$k].AnnualWholesale / $annual - $opening.Base[3] / $opening.Sales) +
                [decimal]0.10 * ($rev[$k].AnnualInternational / $annual - $opening.Base[2] / $opening.Sales)
            $product = $annual * ($c.Product[$k] + $x.ProductRateAdj + $mixProduct)
            $pruningSavings = $c.PruningSavings[$k] * $x.PruningSavingsFactor
            $occupancy = $x.BOPurchaseFixed * $areaIndex * $occupancyEscalation +
                $x.BOPurchaseFlex * $annual / 7291 + $depreciation * [decimal]0.73 - $pruningSavings * [decimal]0.35
            $selling = $x.SellingFixed * $areaIndex * $wage * (1 - $efficiencyProgress * $c.LaborSavings) +
                $rev[$k].AnnualStores * [decimal]0.046 + $rev[$k].AnnualDirect * [decimal]0.119 +
                $rev[$k].AnnualInternational * [decimal]0.02 + $rev[$k].AnnualWholesale * [decimal]0.028 -
                $pruningSavings * [decimal]0.40
            $competitiveSupport = $annual * $c.RecurringReinvestment * $efficiencyProgress * $x.CompetitiveSupportFactor
            $marketing = $annual * ($c.Marketing[$k] + $x.MarketingAdj) + $competitiveSupport * [decimal]0.60
            $gaExSbc = $x.HOFixed * $overhead - $c.FixedSavings * $x.OverheadSavingsFactor * $efficiencyProgress +
                $x.HOVariable * $annual + $depreciation * [decimal]0.27 +
                $competitiveSupport * [decimal]0.40 - $pruningSavings * [decimal]0.25 + $c.PruningCharges[$k]
            $sbc = $annual * $x.SBC
            $costs = [decimal[]]($product,$occupancy,$selling,$marketing,$gaExSbc,$sbc)
            for ($line = 0; $line -lt $costs.Length; $line++) {
                $q4Rate = $opening.Q4CostRates[$line] + $costs[$line] / $annual - $q4AnchorCost[$line]
                $q4Cost = $rev[$k].Q4 * $q4Rate
                $costs[$line] += $remaining * ($priorQuarterCosts[$line] - $q4Cost)
                $priorQuarterCosts[$line] = $q4Cost
            }
            $q4Capex = $capex * ([decimal]60 / [decimal]215)
            $q4DA = $depreciation / 4
            $capex += (1 - $x.StubCapexElapsed) * ($priorQuarterCapex - $q4Capex)
            $depreciation += (1 - $opening.TimeElapsed) * ($priorQuarterDA - $q4DA)
            $priorQuarterCapex = $q4Capex
            $priorQuarterDA = $q4DA
            $ar = $baseAROther * ($rev[$k].Stores + $rev[$k].Direct) / ($opening.Base[0] + $opening.Base[1]) +
                ($rev[$k].International + $rev[$k].Wholesale) * $x.ARPartnerDays / 365
            $inventoryDays = $c.StockDays + $x.StockDaysAdj
            if ($year -eq 3) { $inventoryDays += $c.InventoryStress }
            $inventory = $costs[0] * $inventoryDays / 365
            $ap = $costs[0] * ($c.PayDays + $x.PayableDaysAdj) / 365
            $prepaid = $opening.Prepaid * $sales / $opening.Sales
            $accrued = $opening.Accrued * ($costs[2] + $costs[3] + $costs[4] + $costs[5]) / [decimal]2080
            if ($Freeze -and $year -ge $x.FadeStart) {
                for ($line = 0; $line -lt $costs.Length; $line++) { $costs[$line] = $beforeFade.CostRates[$line] * $sales }
                $capex = $beforeFade.Capex / $beforeFade.Sales * $sales
                $depreciation = $beforeFade.DA / $beforeFade.Sales * $sales
                $ar = $beforeFade.AR / $beforeFade.Sales * $sales
                $inventory = $beforeFade.Inventory / $beforeFade.Sales * $sales
                $ap = $beforeFade.AP / $beforeFade.Sales * $sales
                $prepaid = $beforeFade.Prepaid / $beforeFade.Sales * $sales
                $accrued = $beforeFade.Accrued / $beforeFade.Sales * $sales
            }
            $profit = $sales
            foreach ($cost in $costs) { $profit -= $cost }
            $debtOpen = $opening.Debt + $draw - $retiredDebt
            $interest = (Get-BaseInterest $x $c $year) + $draw * $x.ABLRate - $retiredDebt * ($c.RefiRate + $x.RefiAdj)
            $pretax = $profit - $interest
            $tax = [math]::Max([decimal]0, $pretax * $x.BaseTax)
            $cashTaxBenefit = [math]::Min($tax, $x.LossShield * $shieldWeights[$k])
            $netIncome = $pretax - $tax
            $newWC = $ar + $inventory + $prepaid - $ap - $accrued
            $deltaWC = $newWC - $wc
            $otherInvestment = -$cashTaxBenefit
            $netInvestment = $capex - $depreciation + $deltaWC + $otherInvestment
            $newDraw = [decimal]0
            if (-not $NoBorrow) {
                $deltaCollateral = (Get-MarginalCollateral $x $c $ar $inventory) - $baseCollateral
                $creditCap = [math]::Max([decimal]0, [math]::Min($lendable, $deltaCollateral))
                $newDraw = [math]::Max([decimal]0, [math]::Min($creditCap, $draw + $opening.L * $netInvestment))
            }
            $retiredDebt += $c.DebtRetirement[$k]
            $borrow = $newDraw - $draw - $c.DebtRetirement[$k]
            $fcfe = $netIncome - $netInvestment + $borrow
            $pvPeriod = Get-PresentValue $fcfe $Rate $year
            $pv += $pvPeriod
            $ppe += $capex - $depreciation
            $dta += $otherInvestment
            $equity += $netIncome - $fcfe
            $rou = $x.OctROU * $areaIndex
            $operatingLease = $rou + $x.OctLease - $x.OctROU
            $assets = $opening.Cash + $ar + $inventory + $prepaid + $ppe + $rou +
                $x.GoodwillAndName + $dta + $opening.OtherAssets
            $opLiabilities = $ap + $accrued + $operatingLease + $x.OctDTL + $opening.OtherLiabilities
            $debtClose = $opening.Debt + $newDraw - $retiredDebt
            $gap = $assets - $opLiabilities - $debtClose - $x.Minority - $equity
            if ([math]::Abs($gap) -gt [decimal]0.000001) { throw "Balance sheet difference in P${year}: $gap" }
            $row = [pscustomobject][ordered]@{
                Year = $year; Date = $x.ValuationDate.AddYears($year).ToString('yyyy-MM-dd')
                Stores = $rev[$k].Stores; Direct = $rev[$k].Direct; International = $rev[$k].International; Wholesale = $rev[$k].Wholesale
                Sales = $sales; Growth = $sales / $lastSales - 1; Space = $rev[$k].Space
                StorePriceIndex = $rev[$k].StorePriceIndex; DirectBasket = $rev[$k].DirectBasket
                IntlDoors = $rev[$k].IntlDoors; DomesticPartnerDoorIndex = $rev[$k].DomesticPartnerDoorIndex
                Product = $costs[0]; Occupancy = $costs[1]; Selling = $costs[2]; Marketing = $costs[3]
                GAndA = $costs[4]; SBC = $costs[5]; EBIT = $profit; Margin = $profit / $sales
                OpeningDebt = $debtOpen; Interest = $interest; Pretax = $pretax
                Tax = $tax; CashTax = $tax - $cashTaxBenefit; NetIncome = $netIncome
                DA = $depreciation; Capex = $capex; DeltaWC = $deltaWC; OtherInvestment = $otherInvestment
                NetInvestment = $netInvestment; Borrowing = $borrow; FCFE = $fcfe; PV = $pvPeriod
                Cash = $opening.Cash; AR = $ar; Inventory = $inventory; Prepaid = $prepaid; AP = $ap; Accrued = $accrued
                WC = $newWC; PPE = $ppe; ROU = $rou; OperatingLease = $operatingLease
                GoodwillAndName = $x.GoodwillAndName; DTA = $dta; DTL = $x.OctDTL
                OtherAssets = $opening.OtherAssets; OtherLiabilities = $opening.OtherLiabilities
                Assets = $assets; OpLiabilities = $opLiabilities; Debt = $debtClose; ABL = $newDraw
                Minority = $x.Minority; Equity = $equity; Gap = $gap
                CostRates = [decimal[]]@($costs | ForEach-Object { $_ / $sales })
            }
            if ($year -eq ($x.FadeStart - 1)) { $beforeFade = $row }
            $row
            $wc = $newWC
            $draw = $newDraw
            $lastSales = $sales
        }
    )
    $last = $forecast[-1]
    $terminalSales = $last.Sales * (1 + $x.Growth)
    $terminalEBIT = $terminalSales * $last.Margin
    $terminalInterest = (Get-BaseInterest $x $c 11) + $last.ABL * $x.ABLRate - $retiredDebt * ($c.RefiRate + $x.RefiAdj)
    $terminalNOPAT = $terminalEBIT * (1 - $x.BaseTax)
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalIncome = $terminalPretax - [math]::Max([decimal]0, $terminalPretax * $x.BaseTax)
    # The research only supports moat retention through P10, so the marginal return is r.
    $terminalReturn = $Rate
    $terminalInvestment = $x.Growth / $terminalReturn * $terminalNOPAT
    $terminalCapex = $last.Capex * (1 + $x.Growth)
    $terminalDA = $last.DA * (1 + $x.Growth)
    $terminalDeltaWC = $last.WC * $x.Growth
    $terminalOtherInvestment = $terminalInvestment - ($terminalCapex - $terminalDA + $terminalDeltaWC)
    $termBorrow = [decimal]0
    if (-not $NoBorrow) {
        $futureCollateral = Get-MarginalCollateral $x $c ($last.AR * $x.Growth) ($last.Inventory * $x.Growth)
        $termBorrow = [math]::Min($opening.L * $terminalInvestment, $futureCollateral)
    }
    $terminalFlow = $terminalIncome - $terminalInvestment + $termBorrow
    $terminalValue = $terminalFlow / ($Rate - $x.Growth)
    $pvTerminal = Get-PresentValue $terminalValue $Rate 10
    $raw = ($pv + $pvTerminal + $opening.ExcessAssets) / $x.Shares
    [pscustomobject]@{
        Forecast = $forecast; Rate = $Rate; PreSD = $opening; PVPeriods = $pv; PVTerminal = $pvTerminal
        TerminalSales = $terminalSales; TerminalEBIT = $terminalEBIT; TerminalInterest = $terminalInterest
        TerminalNOPAT = $terminalNOPAT; TerminalIncome = $terminalIncome; R = $terminalReturn
        ReinvestmentShare = $x.Growth / $terminalReturn; TerminalInvestment = $terminalInvestment
        TerminalCapex = $terminalCapex; TerminalDA = $terminalDA
        TerminalDeltaWC = $terminalDeltaWC; TerminalOtherInvestment = $terminalOtherInvestment
        TerminalBorrow = $termBorrow; TerminalL = $termBorrow / $terminalInvestment
        TerminalFCFE = $terminalFlow; TerminalValue = $terminalValue
        Raw = $raw; Value = [math]::Max([decimal]0, $raw)
    }
}

function Get-Distress($x, $opening) {
    $gross = $opening.GrossCash + $opening.AR * $Distress.ReceivableRecovery +
        $opening.Inventory * $Distress.StockRecovery + $opening.PPE * $Distress.PPERecovery +
        $opening.EastonValue + $Distress.IPProceeds
    $claims = $opening.Debt + $opening.AP + $Distress.PriorityAndOtherClaims + $Distress.ProcessCosts
    [pscustomobject]@{
        Gross = $gross; Claims = $claims; Raw = ($gross - $claims) / $x.Shares
        Value = [math]::Max([decimal]0, $gross - $claims) / $x.Shares
    }
}

function Get-Weighted($x, [decimal]$Rate) {
    $total = [decimal]0
    foreach ($id in $Cases.Keys) {
        $value = Invoke-Case $x $Cases[$id] $Rate $false $false
        $total += $value.Value * $Cases[$id].Probability
    }
    $loss = Get-Distress $x (Get-Opening $x)
    $total + $loss.Value * $Distress.Probability
}

$r = $ModelInputs.Treasury + $ModelInputs.Premium
if ($r -le $ModelInputs.Growth) { throw 'Discount rate must exceed terminal growth.' }
foreach ($case in $Cases.Values) {
    if ($null -eq $case.RecurringReinvestment) { throw "Missing competitive spending for $($case.Name)." }
}
$p = $Distress.Probability
foreach ($id in $Cases.Keys) { $p += $Cases[$id].Probability }
if ($p -ne 1) { throw 'Probabilities must sum to 1.' }
$initial = Get-Opening $ModelInputs
$caseResults = [ordered]@{}
$valuationRows = foreach ($id in $Cases.Keys) {
    $case = $Cases[$id]
    $base = Invoke-Case $ModelInputs $case $r $false $false
    $caseResults[$id] = $base
    $lower = Invoke-Case $ModelInputs $case ($r - [decimal]0.01) $false $false
    $higher = Invoke-Case $ModelInputs $case ($r + [decimal]0.01) $false $false
    $noDebt = Invoke-Case $ModelInputs $case $r $true $false
    $frozen = Invoke-Case $ModelInputs $case $r $false $true
    [pscustomobject][ordered]@{
        ID = $id; Name = $case.Name; Probability = $case.Probability; Raw = $base.Raw; Value = $base.Value
        Lower = $lower.Value; Higher = $higher.Value; NoBorrow = $noDebt.Value; Frozen = $frozen.Value
    }
}
$default = Get-Distress $ModelInputs $initial
$valuationRows += [pscustomobject][ordered]@{
    ID = 'D'; Name = $Distress.Name; Probability = $Distress.Probability; Raw = $default.Raw; Value = $default.Value
    Lower = $default.Value; Higher = $default.Value; NoBorrow = $default.Value; Frozen = $default.Value
}
$weighted = [decimal]0
foreach ($row in $valuationRows) { $weighted += $row.Probability * $row.Value }
$screen = @()
if (-not $SkipScreen) {
    $screen = @(
        foreach ($key in $Ranges.Keys) {
            $atLow = [ordered]@{}
            $atHigh = [ordered]@{}
            foreach ($item in $ModelInputs.GetEnumerator()) {
                $atLow[$item.Key] = $item.Value
                $atHigh[$item.Key] = $item.Value
            }
            $atLow[$key] = $Ranges[$key][0]
            $atHigh[$key] = $Ranges[$key][1]
            $lowValue = Get-Weighted $atLow $r
            $highValue = Get-Weighted $atHigh $r
            [pscustomobject][ordered]@{
                Driver = $key; Input = $ModelInputs[$key]; Low = $atLow[$key]; High = $atHigh[$key];
                ValueLow = $lowValue; ValueHigh = $highValue; Span = [math]::Abs($highValue - $lowValue)
            }
        }
    ) | Sort-Object Span -Descending
}

"Rate = $r. Weighted equity value per share = $weighted"
$initial | Format-List | Out-String -Width 180 | Write-Output
$valuationRows | Format-Table | Out-String -Width 240 | Write-Output
foreach ($id in $caseResults.Keys) {
    $case = $caseResults[$id]
    "Outcome ${id}:"
    $case.Forecast | Format-Table Year,Sales,EBIT,Margin,NetInvestment,FCFE,Debt,Equity -AutoSize |
        Out-String -Width 240 | Write-Output
    $case | Select-Object -Property PVPeriods,PVTerminal,TerminalSales,TerminalEBIT,TerminalInterest,TerminalNOPAT,TerminalIncome,
        R,ReinvestmentShare,TerminalInvestment,TerminalCapex,TerminalDA,TerminalDeltaWC,TerminalOtherInvestment,
        TerminalBorrow,TerminalL,TerminalFCFE,TerminalValue |
        Format-List | Out-String -Width 180 | Write-Output
}
$default | Format-List | Out-String | Write-Output
if ($screen.Count -gt 0) { $screen | Format-Table | Out-String -Width 240 | Write-Output }
if ($Save) {
    $initial | Select-Object -Property * -ExcludeProperty Q4,Base,Q4CostRates |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv') -NoTypeInformation
    $default | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-distress.csv') -NoTypeInformation
    $valuationRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    if ($screen.Count -gt 0) {
        $screen | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-screen.csv') -NoTypeInformation
    }
    foreach ($id in $caseResults.Keys) {
        $caseResults[$id].Forecast | Select-Object -Property * -ExcludeProperty CostRates |
            Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") -NoTypeInformation
    }
    $terminalRows = foreach ($id in $caseResults.Keys) {
        $caseResults[$id] | Select-Object -Property @{Name='ID';Expression={$id}},* -ExcludeProperty Forecast,PreSD
    }
    $terminalRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
}
