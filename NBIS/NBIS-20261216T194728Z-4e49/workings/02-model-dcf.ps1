param([switch]$Tables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Max-Decimal([decimal]$First, [decimal]$Second) {
    if ($First -gt $Second) { return $First }
    return $Second
}
function Min-Decimal([decimal]$First, [decimal]$Second) {
    if ($First -lt $Second) { return $First }
    return $Second
}
function Get-Factor([decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    for ($year = 0; $year -lt $Years; $year++) { $factor *= 1 + $Rate }
    return $factor
}
function Get-InputSet($Override) {
    $settings = [ordered]@{}
    foreach ($item in $Inputs.GetEnumerator()) { $settings[$item.Key] = $item.Value }
    foreach ($key in $Override.Keys) { $settings[$key] = [decimal]$Override[$key] }
    return $settings
}
function Get-Opening($I) {
    [decimal]$stubShare = [decimal]77 / 92
    [decimal]$q4Revenue = $I.Year2026Revenue - $I.NineMonthsRevenue
    [decimal]$q4Capex = $I.Year2026Capex - $I.NineMonthsCapex
    [decimal]$stubCapex = $q4Capex * $stubShare
    [decimal]$cash = $I.CashSept + $I.StubOperatingBeforeWC + $I.StubAdvanceInflow + $I.StubCitiDraw - $stubCapex - $I.StubOtherWC - $I.StubSiteLoan - $I.StubOrdinaryDebtPaydown - $I.StubInferize
    [decimal]$otherOpLiabs = $I.AccrualsSept - [decimal]0.1127 - $I.CapitalPayableSept + $I.TaxesPayableSept + $I.OtherLongLiabilitiesSept - $I.AcquisitionClaimsSept - $I.SafeClaim - $I.DeferredTaxLiabilitySept
    [decimal]$leaseNet = $I.LeaseAssetSept - $I.LeaseLiabilitySept
    [decimal]$fixedSept = $I.PPESept - $I.CapitalPayableSept + $I.IntangibleSept + $I.GoodwillSept
    [decimal]$nonCashWCSept = $I.CurrentAssetsSept - $I.CashSept + $I.OtherLongAssetsSept - $otherOpLiabs + $leaseNet
    [decimal]$icSept = $fixedSept + $I.CashFloor + $nonCashWCSept - $I.DeferredSept
    [decimal]$working = $I.CashFloor + $nonCashWCSept + $I.StubOtherWC + $I.StubSiteLoan - $I.DeferredSept - $I.StubAdvanceInflow
    [decimal]$fixedAssets = $fixedSept + $stubCapex - $I.StubDandA + $I.StubInferize
    [decimal]$debt = $I.PrincipalSept + $I.StubCitiDraw - $I.StubOrdinaryDebtPaydown + $I.StubAccretion
    [decimal]$excess = (Max-Decimal 0 ($cash - $I.CashFloor)) + $I.Portfolio - $I.SafeClaim - $I.AcquisitionClaimsSept
    return [pscustomobject]@{
        Leverage = $I.ReportDebt / $icSept; ICSept = $icSept; FixedSept = $fixedSept; WorkingSept = $icSept - $fixedSept
        Fixed = $fixedAssets; Working = $working; Invested = $fixedAssets + $working; Debt = $debt; Equity = $fixedAssets + $working - $debt
        Cash = $cash; Excess = $excess; Deferred = $I.DeferredSept + $I.StubAdvanceInflow
        Q4Revenue = $q4Revenue; Q4Capex = $q4Capex; StubCapex = $stubCapex; LastStubRevenue = $q4Revenue * $stubShare
    }
}

function Get-OperatingYear([string]$Id, [int]$Period, $I, $Opening) {
    $scenario = $Cases[$Id]
    $index = $Period - 1
    [decimal]$yearFraction = 1
    [decimal]$q4Tail = 0
    [decimal]$capacityShift = 1 + ($I.OwnedMWFactor - 1) * (Min-Decimal 1 ([decimal]$index / 3))
    [decimal]$priceShift = 1 + ($I.PriceFactor - 1) * (Min-Decimal 1 ([decimal]$index / 3))
    [decimal]$demandFactor = 1
    if ($Id -eq 'F') { $demandFactor = $SecularPriceFactors[$index] }
    if ($Period -eq 1) { $yearFraction = [decimal]350 / 365; $q4Tail = $Opening.Q4Revenue * [decimal]15 / 92 }

    [decimal]$dedicatedMW = [decimal]$scenario.Dedicated[$index] * $capacityShift
    [decimal]$merchantMW = [decimal]$scenario.Merchant[$index] * $capacityShift
    [decimal]$partnerScale = 1
    [decimal]$tokenScale = 1
    if ($Id -eq 'B') {
        $partnerScale += ($I.PlatformPartnerFactor - 1) * (Min-Decimal 1 ([decimal]$index / 3))
        $tokenScale += ($I.PlatformManagedFactor - 1) * (Min-Decimal 1 ([decimal]$index / 3))
    }
    [decimal]$partnerMW = $scenario.Partners[$index] * $partnerScale
    [decimal]$beginPartnerMW = 30
    if ($index -gt 0) {
        [decimal]$priorPartnerScale = 1
        if ($Id -eq 'B') { $priorPartnerScale += ($I.PlatformPartnerFactor - 1) * (Min-Decimal 1 (([decimal]$index - 1) / 3)) }
        $beginPartnerMW = $scenario.Partners[$index - 1] * $priorPartnerScale
    }
    [decimal]$dedicatedRate = $DedicatedRates[$index] * $demandFactor * $priceShift
    [decimal]$merchantRate = $MerchantRates[$index] * $demandFactor * $priceShift
    [decimal]$useRate = [decimal]$scenario.Util * $I.MerchantUtilFactor
    if ($Period -eq 1) { $useRate = Min-Decimal $useRate 0.74 }
    if ($Id -eq 'D' -and $Period -le 3) { $useRate -= [decimal]0.04 }
    [decimal]$merchantGHours = $merchantMW * $I.GPUPerMW * 8760 * $useRate / [decimal]1000000000
    [decimal]$dedicatedRevenue = $dedicatedMW * $dedicatedRate / 1000 * $yearFraction + $q4Tail * [decimal]0.79
    [decimal]$merchantRevenue = $merchantGHours * $merchantRate * $yearFraction + $q4Tail * [decimal]0.172
    [decimal]$tokensTrillions = ($dedicatedMW + $merchantMW) * [decimal]$scenario.TokenIntensity * $tokenScale * (Min-Decimal 1 ([decimal]$Period / 5))
    [decimal]$managedRevenue = $tokensTrillions * [decimal]0.76 / 1000 * $yearFraction + $q4Tail * [decimal]0.019
    [decimal]$feePerMW = $I.PartnerFee * $demandFactor
    [decimal]$partnerRevenue = ($partnerMW * $feePerMW + (Max-Decimal 0 ($partnerMW - $beginPartnerMW)) * [decimal]1.5) / 1000 * $yearFraction + $q4Tail * [decimal]0.006

    # Paid rides and deliveries, net platform receipts, and seats x net tuition.
    [decimal]$rides = [decimal]0.80 + [decimal]0.42 * $Period
    [decimal]$deliveries = [decimal]2.8 + [decimal]1.6 * $Period
    [decimal]$seats = [decimal]11400 + 360 * $Period
    [decimal]$avride = ($rides * [decimal]3.7 + $deliveries * [decimal]0.95) / 1000 * $yearFraction + $q4Tail * [decimal]0.003
    [decimal]$tripleTen = ($seats * 3300 / [decimal]1000000000 + [decimal]0.0035) * $yearFraction + $q4Tail * [decimal]0.010
    [decimal]$revenue = $dedicatedRevenue + $merchantRevenue + $managedRevenue + $partnerRevenue + $avride + $tripleTen
    [decimal]$cloud = $revenue - $tripleTen - $avride
    [decimal]$endMW = $dedicatedMW + $merchantMW
    [decimal]$billableMW = $endMW * $yearFraction
    [decimal]$power = $billableMW * 8760 * [decimal]0.93 * $I.PowerPrice / 1000000000 + $q4Tail * [decimal]0.04
    [decimal]$direct = $billableMW * ($I.DirectSiteCost + [decimal]$scenario.FacilityPenalty + [decimal]0.40 * $merchantMW / $endMW) / 1000 + $q4Tail * [decimal]0.23
    if ($Period -eq 1) {
        $direct += [decimal]0.65
        if ($Id -eq 'D') { $direct -= [decimal]0.35 }
    }
    [decimal]$economicReuse = 0
    if ($Id -eq 'F') {
        $economicReuse = Max-Decimal 0 (Min-Decimal 1 (([decimal]$Period - 4) / 5))
        $direct -= $billableMW * [decimal]0.55 * $economicReuse / 1000
    }
    [decimal]$serviceCost = $managedRevenue * [decimal]0.30 + $partnerRevenue * [decimal]0.27

    # Include overhead, support and SBC. Product development is expensed in the forecast.
    [decimal]$devRatio = [decimal]0.071 - [decimal]0.018 * (Min-Decimal 1 ([decimal]$index / 6))
    [decimal]$salesRatio = [decimal]0.083 - [decimal]0.014 * (Min-Decimal 1 ([decimal]$index / 6))
    [decimal]$sbcRatio = [decimal]0.035 - [decimal]0.012 * (Min-Decimal 1 ([decimal]$index / 8))
    if ($Id -eq 'B') { $devRatio += [decimal]0.013; $salesRatio += [decimal]0.008; $sbcRatio += [decimal]0.006 }
    if ($Id -in 'D','F') { $salesRatio += [decimal]0.009 }
    [decimal]$overheadDelta = $I.OverheadSpread * (Min-Decimal 1 ([decimal]$index / 4))
    $devRatio += $overheadDelta * [decimal]0.45
    $salesRatio += $overheadDelta * [decimal]0.55
    [decimal]$dev = $cloud * $devRatio
    [decimal]$sales = $cloud * $salesRatio
    [decimal]$sbc = $cloud * $sbcRatio + [decimal]0.004
    [decimal]$nonCloudOpex = $avride * [decimal]0.70 + $tripleTen * [decimal]0.76 + [decimal]0.135 - (Min-Decimal 0.13 ([decimal]0.012 * $index))
    [decimal]$exitCost = 0
    if ($index -lt $scenario.ExitCost.Count) { $exitCost = $scenario.ExitCost[$index] }

    # Estimate each active vintage's installed compute basis from a lagged cost schedule.
    [decimal]$vintageWeighted = 0
    [decimal]$vintageTotal = 0
    for ($age = 0; $age -lt 5; $age++) {
        $vintageIndex = [int](Max-Decimal 0 ($index - $age))
        [decimal]$weight = 5 - $age
        $vintageWeighted += $VintageCostFactors[$vintageIndex] * $weight
        $vintageTotal += $weight
    }
    [decimal]$gpuDA = $billableMW * $I.VintageCost * ($vintageWeighted / $vintageTotal) / (1000 * $I.FleetLife)
    $gpuDA *= 1 - [decimal]0.20 * $economicReuse
    [decimal]$siteDA = $billableMW * [decimal]0.62 / 1000 + $q4Tail * [decimal]0.40
    [decimal]$idleDA = 0
    if ($Id -in 'C','D','F') { $idleDA = $exitCost * [decimal]0.75 }
    if ($Period -eq 1) {
        $idleDA += [decimal]1.60
        if ($Id -eq 'D') { $idleDA -= [decimal]0.55 }
    }
    $intangAmort = [decimal[]](.0321,.0196,.0091,.0020,.0006)
    [decimal]$softwareDA = $managedRevenue * [decimal]0.018
    if ($index -lt $intangAmort.Count) { $softwareDA += $intangAmort[$index] }
    [decimal]$rawDA = $gpuDA + $siteDA + $softwareDA + $idleDA
    [decimal]$other = [decimal]0.13 * (Max-Decimal 0 (1 - [decimal]$index / 5)) + $managedRevenue * [decimal]0.012 + $avride * [decimal]0.06
    if ($Period -eq 1) { $other += [decimal]0.34 }
    [decimal]$reserve = Max-Decimal 1.2 ($I.CashFloor + ($revenue - [decimal]12.0) * [decimal]0.028)
    [decimal]$receivableRatio = Max-Decimal $I.ReceivableFloor ([decimal]0.4 - [decimal]0.0425 * $index)
    [decimal]$receivables = $revenue * $receivableRatio
    [decimal]$otherNonCashWC = $revenue * [decimal]0.13 + [decimal]0.90 * (Max-Decimal 0 (1 - [decimal]$index / 5))
    [decimal]$normalAdvance = $revenue * [decimal]0.25
    [decimal]$advance = $normalAdvance + ([decimal]$scenario.Advances[$index] - $normalAdvance) * $I.AdvanceFactor
    [decimal]$fade = Max-Decimal 0 (([decimal]$Period - ($scenario.Dedicated.Count - 3)) / 3)
    $advance = $advance * (1 - $fade) + $normalAdvance * $fade
    [decimal]$working = $reserve + $receivables + $otherNonCashWC - $advance

    return [pscustomobject]@{
        Revenue = $revenue; DedicatedRevenue = $dedicatedRevenue; MerchantRevenue = $merchantRevenue; ManagedRevenue = $managedRevenue; PartnerRevenue = $partnerRevenue; Avride = $avride; TripleTen = $tripleTen
        DedicatedMW = $dedicatedMW; MerchantMW = $merchantMW; PartnerMW = $partnerMW; DedicatedRate = $dedicatedRate; MerchantRate = $merchantRate; MerchantGHours = $merchantGHours; Util = $useRate; TokensTrillions = $tokensTrillions
        Power = $power; Site = $direct; Service = $serviceCost; Product = $dev; Sales = $sales; SBC = $sbc; NonCloudCost = $nonCloudOpex; ExitCost = $exitCost; DA = $rawDA; Other = $other
        GasAndOtherCashCosts = $power + $direct + $serviceCost + $dev + $sales + $nonCloudOpex + $exitCost
        Working = $working; Reserve = $reserve; Receivables = $receivables; OtherWC = $otherNonCashWC; Advances = $advance; Fade = $fade; MW = $endMW
    }
}

function Invoke-Scenario([string]$Id, $I, $Opening, [decimal]$Rate, [string]$Mode) {
    [decimal]$leverage = $Opening.Leverage
    if ($Id -eq 'E') {
        [decimal]$claims = $Opening.Debt + [decimal]2.4 + [decimal]2.8 + [decimal]1.0 + $I.SafeClaim + $I.AcquisitionClaimsSept
        [decimal]$raw = ($I.RecoveryGross - $claims) / (Get-Factor $Rate 2) / $I.Shares
        return [pscustomobject]@{ Id = $Id; Raw = $raw; Value = (Max-Decimal 0 $raw); RecoveryGross = $I.RecoveryGross; Claims = $claims; Rows = @() }
    }

    $caseDef = $Cases[$Id]
    $periods = $caseDef.Dedicated.Count
    $driverYears = @(for ($p = 1; $p -le $periods; $p++) { Get-OperatingYear $Id $p $I $Opening })
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$working = $Opening.Working
    [decimal]$fixedAssets = $Opening.Fixed
    [decimal]$debt = $Opening.Debt
    [decimal]$equity = $Opening.Equity
    [decimal]$losses = $I.UsableOpeningNOL
    [decimal]$pv = 0
    [decimal]$discount = 1
    [decimal]$interestRate = 0
    $prior = $null

    for ($index = 0; $index -lt $periods; $index++) {
        $period = $index + 1
        $item = $driverYears[$index]
        [decimal]$cost = $item.GasAndOtherCashCosts
        [decimal]$dAndA = $item.DA
        [decimal]$needWC = $item.Working
        [decimal]$otherSpend = $item.Other
        [decimal]$positiveGrowth = 0
        [decimal]$earlyExtra = 0
        if ($index -lt $caseDef.SupplementalCapex.Count) { $earlyExtra = $caseDef.SupplementalCapex[$index] }
        [decimal]$revenueGrowth = 0
        if ($index -gt 0) { $revenueGrowth = $item.Revenue / $prior.Revenue - 1 }
        if ($index -lt ($periods - 1)) { $positiveGrowth = Max-Decimal 0 ($driverYears[$index + 1].MW - $item.MW) }
        [decimal]$capacityBasis = $I.GrowthMWCost + [decimal]0.75 * ($I.VintageCost - [decimal]30.0)
        [decimal]$growthCapex = $positiveGrowth * $capacityBasis * [decimal]$caseDef.CapacityCost * $VintageCostFactors[$index] / 1000
        [decimal]$replacement = $dAndA * $I.MaintenanceRatio
        if ($Id -in 'C','D','F' -and $item.ExitCost -gt 0) { $replacement -= $item.ExitCost * [decimal]0.85 }
        if ($Id -eq 'F' -and $period -ge 3 -and $period -le 7) { $replacement *= [decimal]0.67 }
        [decimal]$capex = Max-Decimal 0.15 ($replacement + $growthCapex + $earlyExtra)
        if ($period -eq 1) { $capex = [decimal]$caseDef.Fiscal2027Capex * 350 / 365 + $Opening.Q4Capex * 15 / 92 }
        [decimal]$ebit = $item.Revenue - $cost - $item.SBC - $dAndA
        [decimal]$fadeWeight = $item.Fade * $I.TerminalFade
        if ($fadeWeight -gt 0) {
            [decimal]$growthForCapital = Max-Decimal $I.Growth $revenueGrowth
            [decimal]$targetInvestment = $growthForCapital / $Rate * (Max-Decimal 0 $ebit) * (1 - $I.TaxRate)
            [decimal]$capexAtTarget = Max-Decimal 0 ($dAndA + $targetInvestment - ($needWC - $working) - $otherSpend)
            $capex = $capex * (1 - $fadeWeight) + $capexAtTarget * $fadeWeight
        }

        # Where a project is dropped, distinguish sale cash, disposed book cost and secured loan paydown.
        [decimal]$bookSold = 0
        [decimal]$saleProceeds = 0
        if ($caseDef.ContainsKey('BookSales')) {
            [decimal]$capitalAvailable = Max-Decimal 0 ($fixedAssets + $capex - $dAndA + $otherSpend - $item.MW * [decimal]0.012)
            $bookSold = Min-Decimal ([decimal]$caseDef.BookSales[$index]) $capitalAvailable
            $saleProceeds = $bookSold * [decimal]$caseDef.SaleRecovery * $I.SaleRecoveryFactor
        }
        [decimal]$investment = $otherSpend - $saleProceeds
        if ($Mode -eq 'Frozen' -and $period -gt $caseDef.Prefade) {
            $frozen = $rows[$caseDef.Prefade - 1]
            $capex = $item.Revenue * ($frozen.Capex / $frozen.Revenue)
            $dAndA = $item.Revenue * ($frozen.DandA / $frozen.Revenue)
            $needWC = $item.Revenue * ($frozen.Working / $frozen.Revenue)
            $ebit = $item.Revenue * $frozen.Margin
            $cost = $item.Revenue - $item.SBC - $dAndA - $ebit
        }

        [decimal]$netWC = $needWC - $working
        [decimal]$netInvestment = $capex - $dAndA + $netWC + $investment
        [decimal]$netBorrow = $leverage * ($netInvestment + $saleProceeds) - $saleProceeds
        if ($Mode -eq 'NoBorrow') { $netBorrow = Min-Decimal 0 $netBorrow }
        $netBorrow = Max-Decimal (-$debt) $netBorrow
        $interestRate = [decimal]0.047 + ($I.InterestLong - [decimal]0.047) * (Min-Decimal 1 ([decimal]$index / 4))
        [decimal]$interest = $debt * $interestRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$used = Min-Decimal $losses ((Max-Decimal 0 $pretax) * [decimal]0.50)
        $losses -= $used
        $losses += (Max-Decimal 0 (-$pretax)) * [decimal]0.50
        [decimal]$tax = Max-Decimal ($item.Revenue * [decimal]0.0018) ((Max-Decimal 0 ($pretax - $used)) * $I.TaxRate)
        [decimal]$income = $pretax - $tax
        [decimal]$ownerCF = $income - $netInvestment + $netBorrow
        $discount *= 1 + $Rate
        $pv += $ownerCF / $discount

        $fixedAssets += $capex - $dAndA + $otherSpend - $bookSold
        $working = $needWC
        $debt += $netBorrow
        $equity += $income - $ownerCF - ($bookSold - $saleProceeds)
        [decimal]$gap = $fixedAssets + $working - $debt - $equity
        if ([math]::Abs($gap) -gt [decimal]0.00000001) { throw "Unbalanced operating balance sheet: $Id period $period" }
        if ($fixedAssets -lt 0 -or $debt -lt 0) { throw "Invalid asset or debt balance: $Id period $period" }

        $rows.Add([pscustomobject]@{
            ID = $Id; Period = $period; EndYear = 2026 + $period; Revenue = $item.Revenue; Growth = $revenueGrowth; Dedicated = $item.DedicatedRevenue; Merchant = $item.MerchantRevenue; Managed = $item.ManagedRevenue; Partner = $item.PartnerRevenue; Avride = $item.Avride; TripleTen = $item.TripleTen
            DedicatedMW = $item.DedicatedMW; MerchantMW = $item.MerchantMW; PartnerMW = $item.PartnerMW; DedicatedRate = $item.DedicatedRate; MerchantRate = $item.MerchantRate; BilledGPUHoursBn = $item.MerchantGHours; Utilization = $item.Util; TokensTrillions = $item.TokensTrillions
            Power = $item.Power; Site = $item.Site; Service = $item.Service; Product = $item.Product; Sales = $item.Sales; OtherCosts = $item.NonCloudCost; ExitCosts = $item.ExitCost; CashCosts = $cost; SBC = $item.SBC; DandA = $dAndA; EBIT = $ebit; Margin = $ebit / $item.Revenue; Interest = $interest; Pretax = $pretax; Tax = $tax; NOLused = $used; NOLclosing = $losses; NetIncome = $income
            Capex = $capex; DeltaWC = $netWC; Other = $investment; OtherGross = $otherSpend; BookSold = $bookSold; Proceeds = $saleProceeds; NetInvestment = $netInvestment; Borrow = $netBorrow; OwnerCF = $ownerCF; PV = $ownerCF / $discount
            OperatingCash = $item.Reserve; Receivables = $item.Receivables; OtherNetWC = $item.OtherWC; Deferred = $item.Advances; Working = $working; Fixed = $fixedAssets; IC = $working + $fixedAssets; Debt = $debt; Equity = $equity; BalanceCheck = $gap
        })
        $prior = $item
    }

    $last = $rows[$rows.Count - 1]
    [decimal]$g = $I.Growth
    [decimal]$termRevenue = $last.Revenue * (1 + $g)
    [decimal]$termEBIT = $termRevenue * $last.Margin
    [decimal]$termNOPAT = $termEBIT * (1 - $I.TaxRate)
    [decimal]$termInterest = $debt * $interestRate
    [decimal]$termPretax = $termEBIT - $termInterest
    [decimal]$termIncome = $termPretax - ((Max-Decimal 0 $termPretax) * $I.TaxRate)
    [decimal]$termNetInvestment = $g / $Rate * $termNOPAT
    [decimal]$termOther = $last.Other * (1 + $g)
    [decimal]$termDA = $last.DandA * (1 + $g)
    [decimal]$termWCInvestment = $last.Working * $g
    [decimal]$termCapex = $termDA + $termNetInvestment - $termOther - $termWCInvestment
    if ($Mode -eq 'Frozen') {
        $termCapex = $last.Capex * (1 + $g)
        $termNetInvestment = $termCapex - $termDA + $termWCInvestment + $termOther
    }
    [decimal]$termBorrow = $leverage * $termNetInvestment
    if ($Mode -eq 'NoBorrow') { $termBorrow = 0 }
    [decimal]$termOCF = $termIncome - $termNetInvestment + $termBorrow
    [decimal]$tv = $termOCF / ($Rate - $g)
    [decimal]$pvTV = $tv / $discount
    [decimal]$perShare = ($pv + $pvTV + $Opening.Excess) / $I.Shares
    return [pscustomobject]@{
        Id = $Id; Raw = $perShare; Value = (Max-Decimal 0 $perShare); Rows = $rows.ToArray(); PVYears = $pv; PVTerm = $pvTV; TV = $tv; Discount = $discount
        TRevenue = $termRevenue; TEBIT = $termEBIT; TNOPAT = $termNOPAT; TInterest = $termInterest; TIncome = $termIncome
        TDandA = $termDA; TCapex = $termCapex; TWC = $termWCInvestment; TOther = $termOther; TInvest = $termNetInvestment; TBorrow = $termBorrow; TOwner = $termOCF
    }
}

function Invoke-Weighted($Override, [decimal]$RateOffset = 0, [string]$Mode = 'Base') {
    $settings = Get-InputSet $Override
    [decimal]$r = $settings.Treasury + $settings.ERP + $RateOffset
    $opening = Get-Opening $settings
    [decimal]$weighted = 0
    $results = [ordered]@{}
    foreach ($key in $Probabilities.Keys) {
        $result = Invoke-Scenario $key $settings $opening $r $Mode
        $results[$key] = $result
        $weighted += $Probabilities[$key] * $result.Value
    }
    return [pscustomobject]@{ Weighted = $weighted; Results = $results; Opening = $opening; Rate = $r }
}

if ((Get-Factor ([decimal]0.10) 2) -ne [decimal]1.21) { throw 'Discount arithmetic check failed' }
[decimal]$probability = 0
foreach ($weight in $Probabilities.Values) { $probability += $weight }
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to one' }

$base = Invoke-Weighted @{}
$lower = Invoke-Weighted @{} ([decimal]-0.01)
$higher = Invoke-Weighted @{} ([decimal]0.01)
$without = Invoke-Weighted @{} 0 'NoBorrow'
$frozen = Invoke-Weighted @{} 0 'Frozen'
$ranked = @(
    foreach ($entry in $Ranges.GetEnumerator()) {
        $name = $entry.Key
        $lowInput = [decimal]$entry.Value[0]
        $highInput = [decimal]$entry.Value[1]
        $lo = Invoke-Weighted @{$name = $lowInput}
        $hi = Invoke-Weighted @{$name = $highInput}
        [pscustomobject]@{ Key = $name; Base = $Inputs[$name]; Low = $lowInput; High = $highInput; ValueLow = $lo.Weighted; ValueHigh = $hi.Weighted; Span = [math]::Abs($hi.Weighted - $lo.Weighted) }
    }
)
$ranked = $ranked | Sort-Object Span -Descending

if ($Tables) {
    foreach ($key in $Cases.Keys) {
        $base.Results[$key].Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$key.csv") -NoTypeInformation -Encoding UTF8
    }
    $ranked | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-runs.csv') -NoTypeInformation -Encoding UTF8
    $valuationRows = foreach ($key in $Probabilities.Keys) {
        $item = $base.Results[$key]
        [pscustomobject]@{ ID = $key; Probability = $Probabilities[$key]; Raw = $item.Raw; Value = $item.Value; RateMinus = $lower.Results[$key].Value; RatePlus = $higher.Results[$key].Value; NoBorrow = $without.Results[$key].Value; Frozen = $frozen.Results[$key].Value; PVYears = $item.PVYears; PVTerminal = $item.PVTerm; TerminalRevenue = $item.TRevenue; TerminalEBIT = $item.TEBIT; TerminalNOPAT = $item.TNOPAT; TerminalInterest = $item.TInterest; TerminalNI = $item.TIncome; TerminalDA = $item.TDandA; TerminalCapex = $item.TCapex; TerminalDeltaWC = $item.TWC; TerminalOther = $item.TOther; TerminalNetInvestment = $item.TInvest; TerminalBorrow = $item.TBorrow; TerminalOwnerCF = $item.TOwner; TerminalValue = $item.TV }
    }
    $valuationRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation -Encoding UTF8
    $base.Opening | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv') -NoTypeInformation -Encoding UTF8
}

'Rate {0:P2}, L {1:P4}, cash {2:N4}, excess {3:N4}, weighted ${4:N4}' -f $base.Rate, $base.Opening.Leverage, $base.Opening.Cash, $base.Opening.Excess, $base.Weighted
$base.Opening | Format-List | Out-String
$resultsTable = foreach ($key in $Probabilities.Keys) {
    $item = $base.Results[$key]
    $year5 = $null; $year10 = $null; $last = $null
    if ($item.Rows.Count) { $year5 = $item.Rows[4]; $year10 = $item.Rows[9]; $last = $item.Rows[-1] }
    [pscustomobject]@{ ID = $key; Raw = [decimal]::Round($item.Raw,4); Value = [decimal]::Round($item.Value,4); Down = [decimal]::Round($lower.Results[$key].Value,4); Up = [decimal]::Round($higher.Results[$key].Value,4); NoBorrow = [decimal]::Round($without.Results[$key].Value,4); Freeze = [decimal]::Round($frozen.Results[$key].Value,4); P5 = '{0:N2}' -f $year5.Revenue; P10 = '{0:N2}' -f $year10.Revenue; Last = '{0:P2} / {1:P2}' -f $last.Margin,$last.Growth; PVYears = '{0:N2}' -f $item.PVYears; PVTerm = '{0:N2}' -f $item.PVTerm }
}
$resultsTable | Format-Table -AutoSize | Out-String -Width 220
$ranked | Format-Table -AutoSize | Out-String -Width 160
'Weighted sensitivities: {0:N4} | {1:N4} | {2:N4} | {3:N4}' -f $lower.Weighted,$higher.Weighted,$without.Weighted,$frozen.Weighted
