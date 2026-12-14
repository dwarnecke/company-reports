param(
    [string]$Assumption,
    [decimal]$Value,
    [switch]$Export,
    [switch]$Screen,
    [switch]$Detailed
)
$ErrorActionPreference = 'Stop'

# USD millions unless otherwise indicated. Forecasts are nominal.
$valuationDate = [datetime]'2026-12-11'
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$discountRate = $treasury + $erp
$cadPerUsd = [decimal]1.4371
$shares = [decimal]734.504012
$growth = [decimal]0
$physicalPounds = [decimal]2.702411
$cashSeptember = ([decimal]567.172 + [decimal]254.398) / $cadPerUsd
$septemberPpe = ([decimal]979.026 - [decimal]3.312) / $cadPerUsd
$septemberExploration = [decimal]161.796 / $cadPerUsd
$septemberTrade = ([decimal]5.926 + [decimal]9.856 - [decimal]67.308) / $cadPerUsd
$restricted = [decimal]5.266 / $cadPerUsd
$openingAro = [decimal]5.455 / $cadPerUsd
$septemberFaceDebt = [decimal]320
$openingBond = [decimal]250
$cashFloor = [decimal]60
$septemberIc = $septemberPpe + $septemberExploration + $septemberTrade + $cashFloor + $restricted - $openingAro
$leverage = $septemberFaceDebt / $septemberIc

# Estimated September close to December 11 cash roll. Q3 cash flow multiplied by 72/92.
$stubFraction = [decimal]72 / [decimal]92
$stubCapex = ([decimal]104.908 + [decimal]4.909) / $cadPerUsd * $stubFraction
$stubExploration = [decimal]11.280 / $cadPerUsd * $stubFraction
$stubCfo = [decimal]30.474 / $cadPerUsd * $stubFraction
$stubCashInterest = [decimal]7.5 + [decimal]0.5
$stubOptionCash = ([decimal]1.166667 + [decimal]0.708063) * [decimal]6.24 / $cadPerUsd
$openingCash = $cashSeptember - $stubCapex - $stubExploration - $stubCfo - $stubCashInterest + $stubOptionCash
$openingPpe = $septemberPpe + $stubCapex
$openingExploration = $septemberExploration + $stubExploration
$openingNwc = $cashFloor + $septemberTrade
# Q4 estimate treats PPE advances as project assets and holds other operating balances constant.
$openingIc = $openingPpe + $openingExploration + $openingNwc + $restricted - $openingAro
$priorYearIc = ([decimal]7.565 - [decimal]3.907 + [decimal]812.270 + [decimal]2.232 + [decimal]21.732 - [decimal]40.347 - [decimal]5.455 + [decimal]8) / $cadPerUsd + $cashFloor
$trailingEbit = [decimal]-136.188 / $cadPerUsd
$historyRoic = $trailingEbit / (($priorYearIc + $septemberIc) / [decimal]2)

$inflation = [decimal]0.02
$incomeTax = [decimal]0.27
$grossRoyalty = [decimal]0.0725
$royaltyTier = [decimal]28.732 / [decimal]2.20462262185 / $cadPerUsd
$ccaRate = [decimal]0.25
$workingCapitalRatio = [decimal]0.055
$oldCoupon = [decimal]0.09
$refiPeriod = 3
$corporateCash = [decimal]40
$corporateSbc = [decimal]24
$annualCorpDa = [decimal]1.25
$siteFixed = [decimal]108
$sitePerKt = [decimal]0.180
$freightPerLb = [decimal]0.80
$oreWorkingCapitalPerLb = [decimal]12
$tradeReceivableRatio = [decimal]0.09
$initialContractDiscount = [decimal]1
$secondContractDiscount = [decimal]0.50
$regularGradeConversion = [decimal]2204.62262185
$septemberIsoFair = [decimal]229.721 / $cadPerUsd
$remainingFiscalFraction = [decimal]20 / [decimal]92
$remainingFiscalCapex = ([decimal]104.908 + [decimal]4.909) / $cadPerUsd * $remainingFiscalFraction
$remainingFiscalExplore = [decimal]11.280 / $cadPerUsd * $remainingFiscalFraction
$remainingFiscalCashHq = ([decimal]3.004 + [decimal]10.533 + [decimal]3.640) / $cadPerUsd * $remainingFiscalFraction
$remainingFiscalSbc = [decimal]30.128 / $cadPerUsd * $remainingFiscalFraction

# These are the starting middle-case values. Arguments rerun a single input at a time.
$base = @{
    PriceShift = [decimal]0
    Inflation = $inflation
    BuildCapex = [decimal]1550
    SaleableVolume = [decimal]1
    SiteCost = [decimal]1.14
    FirstRampCarry = [decimal]0
    TroughPrice = [decimal]0.71
    TroughDeliveries = [decimal]0.70
    Sustaining = [decimal]50
    TaxPool = [decimal]470
    RoyaltyPool = [decimal]480
    RefinancingRate = [decimal]0.085
    DebtAccess = [decimal]1
    StrategicPrice = [decimal]80
    IsoValue = $septemberIsoFair
    PceCapex = [decimal]225
    PceVolume = [decimal]1
    CorporateCost = [decimal]1
    WorkingCapital = $workingCapitalRatio
    DefaultProjectSale = [decimal]75
    DropClosure = [decimal]1
}
$ranges = [ordered]@{
    PriceShift = @(-19,18)
    Inflation = @(0.01,0.03)
    BuildCapex = @(1150,2220)
    SaleableVolume = @(0.78,1.025)
    SiteCost = @(0.90,1.80)
    FirstRampCarry = @(0,12)
    TroughPrice = @(0.60,0.85)
    TroughDeliveries = @(0.60,0.90)
    Sustaining = @(35,80)
    TaxPool = @(290,577)
    RoyaltyPool = @(300,690)
    RefinancingRate = @(0.0675,0.115)
    DebtAccess = @(0.45,1)
    StrategicPrice = @(60,95)
    IsoValue = @(105,175)
    PceCapex = @(140,440)
    PceVolume = @(0.65,1.35)
    CorporateCost = @(0.8,1.30)
    WorkingCapital = @(0.02,0.10)
    DefaultProjectSale = @(25,250)
    DropClosure = @(0.75,1.60)
}
if ($Assumption) {
    if (!$base.ContainsKey($Assumption)) { throw "Unknown model assumption $Assumption" }
    $base[$Assumption] = $Value
}

# Production is calibrated to reserve pounds and then decomposed into tonnes, grade and recovery.
# p4 commissioning, p5 first substantial Arrow sales, p10 first low-grade size anchor.
$arrowPounds = @(0,0,0,4,24,29,29,29,29,16,17,18,15,16,7.6)
$arrowKt = @(0,0,0,55,335,432,455,455,455,455,455,455,455,417,263)
$closeArrow = @{16=24;17=19;18=13;19=4}
$baseBuild = @(430,505,435,180)
$baseExplore = @(31,27,22,22,15,15,12,8,8,6,6,6,5,4,2)
$realPrice = @(75,75,75,73,75,78,67,78,63,70,73,75,76,75,72,77,65,70,74,75)
$cases = @(
    @{Id='A'; Name='Arrow Mine Plan'; P=[decimal]0.55; Years=20; Pounds=$arrowPounds; Kt=$arrowKt; Recovery=[decimal]0.975; Build=$baseBuild; Explore=$baseExplore; Close=$closeArrow; End=19; Anchor=6; Cost=[decimal]1},
    @{Id='B'; Name='PCE Integration'; P=[decimal]0.10; Years=20; Pounds=$arrowPounds; Kt=$arrowKt; Recovery=[decimal]0.975; Build=$baseBuild; Explore=$baseExplore; Close=@{18=15;19=25;20=32}; End=20; Anchor=6; Cost=[decimal]1},
    @{Id='C'; Name='Cost Advantage Lost'; P=[decimal]0.15; Years=20; Pounds=@(0,0,0,0,8,15,20,21,19,14,15,16,14,15,12,10,7); Kt=@(0,0,0,0,185,340,415,435,435,420,425,430,425,400,345,310,260); Recovery=[decimal]0.91; Build=$baseBuild; Explore=$baseExplore; Close=@{18=31;19=32;20=25}; End=20; Anchor=11; Cost=[decimal]1.38},
    @{Id='D'; Name='Funding Pause'; P=[decimal]0.10; Years=20; Pounds=@(0,0,0,0,0,0,0,0,8,24,29,29,29,29,16,17,18,15,16); Kt=@(0,0,0,0,0,0,0,0,115,335,432,455,455,455,455,455,455,455,417); Recovery=[decimal]0.975; Build=@(300,0,0,0,210,420,480,370,90); Explore=@(21,8,7,9,15,17,18,18,15,15,12,10,8,8,6,6,5,4,3); Close=@{18=11;19=15;20=55}; End=20; Anchor=11; Cost=[decimal]1.08},
    @{Id='E'; Name='Operating Licence Block'; P=[decimal]0.05; Years=10; Pounds=@(); Kt=@(); Recovery=[decimal]0; Build=@(430,360,80); Explore=@(28,23,10,6,5,3); Close=@{4=30;5=55;6=40;7=20}; End=8; Anchor=0; Cost=[decimal]1},
    @{Id='F'; Name='Creditor Restructuring'; P=[decimal]0.05}
)
$pcePounds = @(0,0,0,0,0,0,0,0,0,9,8,7,8,8,9,8,8,6)
$pceKt = @(0,0,0,0,0,0,0,0,0,105,95,90,100,100,112,104,104,90)
$pceBuildWeights = @{7=[decimal]0.20;8=[decimal]0.45;9=[decimal]0.35}
$remediation = @{3=50;4=125;5=100;6=50}
$dPause = @{2=12;3=13;4=14}
$defaultCash = [decimal]90
$defaultStockTake = [decimal]0.87
$defaultIsoTake = [decimal]0.68
$defaultPriorityClaims = [decimal]160
$defaultOtherClaims = [decimal]100

function Lower([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Higher([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Sum-Decimal($values) {
    $sum = [decimal]0
    foreach ($item in $values) { $sum += [decimal]$item }
    return $sum
}
function Present([decimal]$amount,[decimal]$rate,[int]$years) {
    $factor = [decimal]1
    for ($period = 1; $period -le $years; $period++) { $factor *= [decimal]1 + $rate }
    return $amount / $factor
}

if ((Present 121 ([decimal]0.1) 2) -ne [decimal]100) { throw 'Discount calculation did not reproduce 121/1.21.' }
if ((Sum-Decimal ($cases | ForEach-Object { $_.P })) -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }

function Get-Excess($inputs) {
    $stock = $physicalPounds * $inputs.StrategicPrice * [decimal]0.95
    return $openingCash - $cashFloor + $stock + $inputs.IsoValue
}

function Get-Forecast($case,$inputs,[decimal]$rate,[switch]$NoNew,[switch]$Hold) {
    $id = $case.Id
    $excess = Get-Excess $inputs
    if ($id -eq 'F') {
        $stock = $physicalPounds * $inputs.StrategicPrice * [decimal]0.95
        $estate = $defaultCash + $stock * $defaultStockTake + $inputs.IsoValue * $defaultIsoTake + $inputs.DefaultProjectSale
        $claims = $openingBond + $defaultPriorityClaims + $defaultOtherClaims
        $raw = Present ($estate - $claims) $rate 3
        return [pscustomobject]@{Id=$id; Name=$case.Name; P=$case.P; Unfloored=$raw; Value=(Higher 0 ($raw / $shares)); Estate=$estate; Claims=$claims; PeriodPv=$raw; TerminalPv=0; Rows=@()}
    }
    $pounds = [decimal[]]::new($case.Years)
    $arrowProduction = [decimal[]]::new($case.Years)
    $pceProduction = [decimal[]]::new($case.Years)
    $feed = [decimal[]]::new($case.Years)
    $grade = [decimal[]]::new($case.Years)
    $sale = [decimal[]]::new($case.Years)
    $lastMine = 0
    for ($p = 1; $p -le $case.Years; $p++) {
        $j = $p - 1
        # Positive carry moves first-year saleable pounds to later years, with no change in total reserves.
        $planned = [decimal]$case.Pounds[$j]
        if ($id -in @('A','B')) {
            if ($p -eq 5) { $planned -= $inputs.FirstRampCarry }
            if ($p -ge 11 -and $p -le 14) { $planned += $inputs.FirstRampCarry / [decimal]4 }
        }
        if ($id -eq 'C') {
            if ($p -eq 5) { $planned -= Lower 7 $inputs.FirstRampCarry }
            if ($p -eq 12) { $planned += Lower 7 $inputs.FirstRampCarry }
        }
        if ($id -eq 'D') {
            if ($p -eq 10) { $planned -= $inputs.FirstRampCarry }
            if ($p -ge 15 -and $p -le 18) { $planned += $inputs.FirstRampCarry / [decimal]4 }
        }
        $feed[$j] = [decimal]$case.Kt[$j]
        $planArrow = $planned
        if ($id -eq 'B') {
            $planned += [decimal]$pcePounds[$j] * $inputs.PceVolume
            $feed[$j] += [decimal]$pceKt[$j] * $inputs.PceVolume
        }
        if ($feed[$j] -gt 0) {
            $grade[$j] = $planned * [decimal]1000 / ($feed[$j] * $regularGradeConversion * $case.Recovery)
            $effectiveRecovery = Lower 1 ($case.Recovery * $inputs.SaleableVolume)
            $pounds[$j] = $feed[$j] * $grade[$j] * $regularGradeConversion * $effectiveRecovery / [decimal]1000
            $arrowProduction[$j] = $pounds[$j]
            if ($id -eq 'B') {
                $arrowProduction[$j] = $planArrow * $effectiveRecovery / $case.Recovery
                $pceProduction[$j] = Higher 0 ($pounds[$j] - $arrowProduction[$j])
            }
            $lastMine = $p
        }
    }
    $ore = [decimal]0
    $oreBook = [decimal]0
    $pp = $openingPpe
    $pcePpe = [decimal]0
    $explorationBook = $openingExploration
    $nwc = $openingNwc
    $aro = $openingAro
    $blockedCash = $restricted
    $debt = $openingBond
    $legacy = $openingBond
    $equity = $openingIc - $debt
    $taxLoss = $inputs.TaxPool
    $royaltyShield = $inputs.RoyaltyPool
    $taxCredit = [decimal]0.427 / $cadPerUsd
    $capAllowance = [decimal]625 + $stubCapex * [decimal]0.80
    $cpi = [decimal]1
    $discount = [decimal]1
    $pv = [decimal]0
    $revenueMarginAnchor = $null
    $firstSale = 0
    $firstCommercial = 0
    $rows = New-Object 'System.Collections.Generic.List[object]'
    for ($p = 1; $p -le $case.Years; $p++) {
        $j = $p-1
        $cpi *= [decimal]1 + $inputs.Inflation
        $discount *= [decimal]1 + $rate
        $openDebt = $debt
        $openLegacy = $legacy
        $annualLegacyRate = $oldCoupon
        if ($p -eq $refiPeriod) { $annualLegacyRate = ($oldCoupon + $inputs.RefinancingRate) / [decimal]2 }
        $interest = $openLegacy * $annualLegacyRate + ($openDebt - $openLegacy) * $inputs.RefinancingRate
        if ($p -ge $refiPeriod) { $legacy = [decimal]0 }

        $salesFactor = [decimal]1
        $priceReal = [decimal]$realPrice[$j]
        if ($p -eq 7) { $salesFactor = [decimal]0.90 }
        if ($p -eq 8) { $salesFactor = $inputs.TroughDeliveries; $priceReal *= $inputs.TroughPrice }
        if ($p -eq 9 -and $id -ne 'D') { $salesFactor = [decimal]0.95 }
        if ($p -eq 16 -and $id -eq 'D') { $salesFactor = [decimal]0.82; $priceReal *= [decimal]0.77 }
        $bonus = [decimal]0
        if ($p -ge 11 -and $pounds[$j] -gt 0) { $bonus = Lower $ore (Lower 3 (Higher 0 (30 - $pounds[$j]))) }
        $sale[$j] = $pounds[$j] * $salesFactor + $bonus
        if ($p -eq $lastMine) { $sale[$j] = $pounds[$j] + $ore }
        $ore += $pounds[$j] - $sale[$j]
        if ($firstSale -eq 0 -and $sale[$j] -gt 0) { $firstSale = $p }
        if ($firstCommercial -eq 0 -and $sale[$j] -ge 8) { $firstCommercial = $p }
        $indexedPrice = ($priceReal + $inputs.PriceShift) * $cpi
        $book1 = [decimal]0; $book2 = [decimal]0
        if ($sale[$j] -gt 0 -and $p -lt $firstSale + 5) { $book1 = Lower 1 $sale[$j] }
        if ($firstCommercial -gt 0 -and $p -lt $firstCommercial + 5) { $book2 = Lower 1 ($sale[$j] - $book1) }
        $revenue = $sale[$j] * $indexedPrice - ($book1 * $initialContractDiscount + $book2 * $secondContractDiscount) * $cpi
        $price = $indexedPrice
        if ($sale[$j] -gt 0) { $price = $revenue / $sale[$j] }

        # Current-dollar capex allocations, with the research sizing retained at the base.
        $build = [decimal]$case.Build[$j] * $inputs.BuildCapex / [decimal]1550
        if ($p -eq 1) {
            $build = $remainingFiscalCapex + ([decimal]$case.Build[$j] - $remainingFiscalCapex) * $inputs.BuildCapex / [decimal]1550
        }
        $pceBuild = [decimal]0
        if ($id -eq 'B') {
            $pceBuild = [decimal]$pceBuildWeights[$p] * $inputs.PceCapex
            $build += $pceBuild
        }
        if ($id -eq 'C') { $build += [decimal]$remediation[$p] }
        $sustain = [decimal]0
        $site = [decimal]0
        if ($feed[$j] -gt 0) {
            $fixedUse = Lower 1 ([decimal]0.50 + $feed[$j] / [decimal]700)
            $site = ($siteFixed * $fixedUse + $sitePerKt * $feed[$j]) * $case.Cost * $inputs.SiteCost * $cpi
            $site += $freightPerLb * $sale[$j] * $cpi
            $sustain = $inputs.Sustaining * ([decimal]0.45 + [decimal]0.55 * $feed[$j] / [decimal]455) * $cpi
        }
        $capex = $build + $sustain
        $pceSustain = [decimal]0
        if ($pceProduction[$j] -gt 0) { $pceSustain = $sustain * [decimal]$pceKt[$j] * $inputs.PceVolume / $feed[$j] }
        $regional = [decimal]$case.Explore[$j] * $cpi
        if ($p -eq 1) { $regional = $remainingFiscalExplore + ([decimal]$case.Explore[$j] - $remainingFiscalExplore) * $cpi }
        $closure = [decimal]$case.Close[$p] * $inputs.DropClosure * $cpi
        $salvage = [decimal]0
        if ($id -eq 'E' -and $p -eq 6) { $salvage = [decimal]40 }
        if ($id -ne 'E' -and $p -eq $case.End) { $salvage = [decimal]10 }
        $grossFee = $grossRoyalty * (Higher 0 ($revenue - $freightPerLb * $sale[$j] * $cpi))

        $hq = [decimal]0
        $sbc = [decimal]0
        $corpDep = [decimal]0
        if ($p -lt $case.End) {
            $overheadFraction = [decimal]1
            if ($id -eq 'D' -and $dPause.ContainsKey($p)) { $overheadFraction = [decimal]0.75; $site = [decimal]$dPause[$p] * $cpi }
            if (($id -eq 'E' -and $p -ge 4) -or ($lastMine -gt 0 -and $p -gt $lastMine)) { $overheadFraction = [decimal]0.30 }
            $hq = $corporateCash * $overheadFraction * $cpi * $inputs.CorporateCost
            $sbc = $corporateSbc * $overheadFraction * $cpi * $inputs.CorporateCost
            if ($p -eq 1) {
                $hq = $remainingFiscalCashHq + ($corporateCash - $remainingFiscalCashHq) * $cpi * $inputs.CorporateCost
                $sbc = $remainingFiscalSbc + ($corporateSbc - $remainingFiscalSbc) * $cpi * $inputs.CorporateCost
            }
            $corpDep = $annualCorpDa * $overheadFraction
        }
        $da = Lower ($pp - $pcePpe + $capex - $pceBuild - $pceSustain) $corpDep
        if ($arrowProduction[$j] -gt 0) {
            $remaining = Sum-Decimal $arrowProduction[$j..($lastMine-1)]
            $assetForUse = Higher 0 ($pp - $pcePpe + $sustain - $pceSustain - $da)
            $da += $assetForUse * $arrowProduction[$j] / $remaining
        }
        $pceDa = [decimal]0
        if ($pceProduction[$j] -gt [decimal]0.000001) {
            $remainingPce = Sum-Decimal $pceProduction[$j..($lastMine-1)]
            $pceDa = ($pcePpe + $pceSustain) * $pceProduction[$j] / $remainingPce
        }
        $da += $pceDa
        $stockWc = $ore * $oreWorkingCapitalPerLb * $cpi
        $siteCash = $site
        $site -= $stockWc - $oreBook
        $oreBook = $stockWc
        $ebit = $revenue - $site - $grossFee - $hq - $sbc - $da

        $cashForOps = $cashFloor
        $trade = -[decimal]0.06 * $build
        $tradeReceivable = [decimal]0
        if ($build -gt 0) { $tradeReceivable = [decimal]6 }
        if ($revenue -gt 0) {
            $trade = $inputs.WorkingCapital * $revenue
            $tradeReceivable = (Higher $tradeReceivableRatio $inputs.WorkingCapital) * $revenue
        }
        if ($p -ge $case.End) { $cashForOps = 0; $trade = 0; $stockWc = 0; $tradeReceivable = 0 }
        $nwcClose = $cashForOps + $trade + $stockWc
        if ($p -eq $case.Anchor -and $revenue -gt 0) {
            $revenueMarginAnchor = @{Ebit=$ebit/$revenue; Capex=$sustain/$revenue; Da=$da/$revenue; Wc=($nwcClose-$cashForOps)/$revenue}
        }
        if ($Hold -and $p -gt $case.Anchor -and $revenue -gt 0 -and $null -ne $revenueMarginAnchor) {
            $sustain = $revenue * $revenueMarginAnchor.Capex
            $capex = $build + $sustain
            $da = Lower ($pp + $capex) ($revenue * $revenueMarginAnchor.Da)
            $pceSustain = Lower $sustain $pceSustain
            $pceDa = Lower $da $pceDa
            $ebit = $revenue * $revenueMarginAnchor.Ebit
            $site = $revenue - $grossFee - $hq - $sbc - $da - $ebit
            $nwcClose = $cashForOps + $revenue * $revenueMarginAnchor.Wc
            $siteCash = $site
        }
        $changeWc = $nwcClose - $nwc

        $royaltyEarnings = $revenue - $siteCash - $capex - $regional - $closure
        $profitRoyalty = [decimal]0
        if ($royaltyEarnings -le 0) {
            $royaltyShield -= $royaltyEarnings
        } else {
            $royaltyUse = Lower $royaltyShield $royaltyEarnings
            $royaltyShield -= $royaltyUse
            $royaltyProfit = $royaltyEarnings - $royaltyUse
            $lowTier = Lower ($royaltyTier * $cpi * $sale[$j]) $royaltyProfit
            $profitRoyalty = $lowTier * [decimal]0.10 + ($royaltyProfit - $lowTier) * [decimal]0.15
        }

        $capAllowance += $capex * [decimal]0.80
        $taxableBeforeCca = $ebit + $da + $sbc - $interest - $profitRoyalty
        $cca = [decimal]0
        if ($p -ge $firstSale -and $firstSale -gt 0 -and $taxableBeforeCca -gt 0) {
            $cca = Lower $taxableBeforeCca ($capAllowance * $ccaRate)
            $capAllowance -= $cca
        }
        $taxable = $taxableBeforeCca - $cca
        if ($p -eq 5 -or ($p -gt 5 -and $firstSale -eq 0)) { $taxLoss = Higher 0 ($taxLoss - [decimal]10) }
        $corpTax = [decimal]0
        if ($taxable -le 0) {
            $taxLoss -= $taxable
        } else {
            $lossUse = Lower $taxLoss $taxable
            $taxLoss -= $lossUse
            $corpTax = ($taxable - $lossUse) * $incomeTax
            if ($p -le 6) {
                $creditUse = Lower $taxCredit $corpTax
                $corpTax -= $creditUse
                $taxCredit -= $creditUse
            }
        }
        $normalizedIncome = $ebit - $interest - $profitRoyalty - $corpTax
        $oldRestricted = $blockedCash
        if ($p -eq $refiPeriod) { $blockedCash = [decimal]0 }
        $releasedAro = [decimal]0
        if ($closure -gt 0 -and $aro -gt 0) { $releasedAro = $aro; $aro = 0 }
        $other = $regional + $closure - $salvage + $blockedCash - $oldRestricted
        $netInvestment = $capex - $da + $changeWc + $other
        $netDebt = $leverage * $inputs.DebtAccess * $netInvestment
        if (($NoNew -or ($id -eq 'D' -and $dPause.ContainsKey($p)) -or ($id -eq 'E' -and $p -ge 4)) -and $netDebt -gt 0) { $netDebt = [decimal]0 }
        $netDebt = Higher (-$openDebt) $netDebt
        if ($p -ge $case.End -or ($id -eq 'E' -and $p -eq 6)) { $netDebt = -$openDebt }
        if ($p -ge $case.End) { $legacy = 0 }
        $debt += $netDebt
        $legacy = Lower $legacy $debt
        $ownerCf = $normalizedIncome + $da - $capex - $changeWc - $other + $netDebt
        $pv += $ownerCf / $discount

        $pp += $capex - $da
        $pcePpe += $pceBuild + $pceSustain - $pceDa
        $pcePpe = Lower $pp (Higher 0 $pcePpe)
        $explorationBook += $regional
        $writeOff = [decimal]0
        if ($p -eq $case.End -or ($id -eq 'E' -and $p -ge 4)) {
            $writeOff = $pp + $explorationBook
            $pp = 0; $pcePpe = 0; $explorationBook = 0
        }
        $currentOpAssets = Higher ($cashForOps+$tradeReceivable+$stockWc) $nwcClose
        $tradeLiab = $currentOpAssets - $nwcClose
        $assets = $pp + $explorationBook + $blockedCash + $currentOpAssets
        $operatingLiab = $aro + $tradeLiab
        $bookIncome = $normalizedIncome - $writeOff - $closure + $salvage + $releasedAro
        $equity += $bookIncome - $ownerCf
        if ((Higher ($assets-$operatingLiab-$debt-$equity) ($operatingLiab+$debt+$equity-$assets)) -gt [decimal]0.0000001) {
            throw "Operating balance sheet does not balance in $id, P$p."
        }
        $margin = $null
        if ($revenue -gt 0) { $margin = $ebit / $revenue }
        $rows.Add([pscustomobject]@{
            Period=$p; CalendarEnd=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); FeedKt=$feed[$j]; Grade=$grade[$j];
            Produced=$pounds[$j]; ArrowProduced=$arrowProduction[$j]; PceProduced=$pceProduction[$j]; Delivered=$sale[$j]; InventoryLb=$ore; Price=$price;
            LegacyBook=$book1; NewerBook=$book2; Revenue=$revenue; Revenue2026Usd=$revenue/$cpi;
            SiteCost=$site; CashHQ=$hq; SBC=$sbc; SalesRoyalties=$grossFee; DA=$da; EBIT=$ebit; Margin=$margin;
            Interest=$interest; ProfitRoyalty=$profitRoyalty; IncomeTax=$corpTax; NormalizedNetIncome=$normalizedIncome; ExceptionalNetIncome=$bookIncome;
            BuildCapex=$build; Sustaining=$sustain; Capex=$capex; ChangeWC=$changeWc; OtherReinvestment=$other; NetBorrowing=$netDebt; OwnerCF=$ownerCf;
            PV=$ownerCf/$discount; ClosingPPE=$pp; PcePPE=$pcePpe; PceDA=$pceDa; ClosingExploration=$explorationBook; ClosingNWC=$nwcClose; CashMinimum=$cashForOps;
            RestrictedCash=$blockedCash; OpAssets=$assets; OpLiabilities=$operatingLiab; ClosingDebt=$debt; ClosingEquity=$equity
        })
        $nwc = $nwcClose
    }
    # All modeled operating assets are exhausted/closed before the terminal cash-flow date.
    $terminalNopat = [decimal]0
    $terminalIncome = [decimal]0
    $returnOnNew = $rate
    $terminalInvestment = $growth / $returnOnNew * $terminalNopat
    $terminalDebt = $leverage
    if ($NoNew) { $terminalDebt = [decimal]0 }
    $terminalOwnerCf = $terminalIncome - $terminalInvestment + $terminalDebt*$terminalInvestment
    $terminalPv = Present ($terminalOwnerCf / ($rate - $growth)) $rate $case.Years
    $raw = $pv + $terminalPv + $excess
    return [pscustomobject]@{
        Id=$id; Name=$case.Name; P=$case.P; Unfloored=$raw; Value=(Higher 0 ($raw / $shares)); PeriodPv=$pv; TerminalPv=$terminalPv;
        Excess=$excess; R=$returnOnNew; ReinvestRate=$growth/$returnOnNew; Rows=$rows.ToArray()
    }
}

function Get-All($inputs,[decimal]$rate,[switch]$NoNew,[switch]$Hold) {
    foreach ($case in $cases) { Get-Forecast $case $inputs $rate -NoNew:$NoNew -Hold:$Hold }
}
function Get-Weighted($results) { return Sum-Decimal ($results | ForEach-Object { $_.P * $_.Value }) }

$central = @(Get-All $base $discountRate)
'Constants | as of={0:yyyy-MM-dd} | Treasury={1:F4} | ERP={2:F4} | r={3:F4} | diluted m={4:F6} | excess={5:F3} | L={6:P4} | historical ROIC={7:P2}' -f $valuationDate,$treasury,$erp,$discountRate,$shares,(Get-Excess $base),$leverage,$historyRoic
'Opening | liquidity Sep={0:F3} | capex={1:F3} | exploration={2:F3} | CFO use={3:F3} | interest={4:F3} | options={5:F3} | December liquidity={6:F3} | Sep IC={7:F3} | Dec IC={8:F3} | cash floor={9:F3}' -f $cashSeptember,$stubCapex,$stubExploration,$stubCfo,$stubCashInterest,$stubOptionCash,$openingCash,$septemberIc,$openingIc,$cashFloor
'December 12-31 P1 stub | capex={0:F3} | exploration={1:F3} | cash HQ={2:F3} | SBC={3:F3}' -f $remainingFiscalCapex,$remainingFiscalExplore,$remainingFiscalCashHq,$remainingFiscalSbc
'Weighted base: {0:F6}' -f (Get-Weighted $central)

if ($Screen) {
    $screenResults = foreach ($item in $ranges.GetEnumerator()) {
        $low = $base.Clone(); $high = $base.Clone()
        $low[$item.Key] = [decimal]$item.Value[0]; $high[$item.Key] = [decimal]$item.Value[1]
        $vLow = Get-Weighted @(Get-All $low $discountRate)
        $vHigh = Get-Weighted @(Get-All $high $discountRate)
        [pscustomobject]@{
            Parameter=$item.Key; Base=$base[$item.Key]; Low=$low[$item.Key]; High=$high[$item.Key];
            WeightedAtLow=$vLow; WeightedAtHigh=$vHigh; Swing=(Higher ($vLow-$vHigh) ($vHigh-$vLow))
        }
    }
    $screenResults | Sort-Object Swing -Descending | ForEach-Object {
        '{0}|{1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}' -f $_.Parameter,$_.Base,$_.Low,$_.High,$_.WeightedAtLow,$_.WeightedAtHigh,$_.Swing
    }
    if ($Export) { $screenResults | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-evidence-screen.csv') }
}

$lowRate = @(Get-All $base ($discountRate-[decimal]0.01))
$highRate = @(Get-All $base ($discountRate+[decimal]0.01))
$noNew = @(Get-All $base $discountRate -NoNew)
$hold = @(Get-All $base $discountRate -Hold)
'ID|probability|period PV|terminal PV|excess|unfloored equity|value|rate low|rate high|without new borrowing|ratios held'
for ($k=0; $k -lt $central.Count; $k++) {
    $result = $central[$k]
    '{0}|{1:P0}|{2:F3}|{3:F3}|{4:F3}|{5:F3}|{6:F6}|{7:F6}|{8:F6}|{9:F6}|{10:F6}' -f $result.Id,$result.P,$result.PeriodPv,$result.TerminalPv,$result.Excess,$result.Unfloored,$result.Value,$lowRate[$k].Value,$highRate[$k].Value,$noNew[$k].Value,$hold[$k].Value
    if ($result.Id -eq 'F') {
        'Default estate={0:F3}; claims={1:F3}' -f $result.Estate,$result.Claims
        continue
    }
    if ($Export) {
        $result.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot ('02-model-case-{0}.csv' -f $result.Id.ToLowerInvariant()))
    }
    if ($Detailed) {
        'P|lb made/sold|Rev|Mine/HQ/SBC|D&A|EBIT%|Int|PR/IT|NI|CapEx|dWC|Other|dDebt|OCF|Assets/Liab/Debt/Eq'
        foreach ($row in $result.Rows) {
            $marginText = '-'
            if ($null -ne $row.Margin) { $marginText = '{0:P0}' -f $row.Margin }
            '{0}|{1:F1}/{2:F1}|{3:F0}|{4:F0}/{5:F0}/{6:F0}|{7:F0}|{8}|{9:F0}|{10:F0}/{11:F0}|{12:F0}|{13:F0}|{14:F0}|{15:F0}|{16:F0}|{17:F0}|{18:F0}/{19:F0}/{20:F0}/{21:F0}' -f $row.Period,$row.Produced,$row.Delivered,$row.Revenue,$row.SiteCost,$row.CashHQ,$row.SBC,$row.DA,$marginText,$row.Interest,$row.ProfitRoyalty,$row.IncomeTax,$row.NormalizedNetIncome,$row.Capex,$row.ChangeWC,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCF,$row.OpAssets,$row.OpLiabilities,$row.ClosingDebt,$row.ClosingEquity
        }
    }
}
'Weighted sensitivities | -100bp {0:F6} | +100bp {1:F6} | no new borrow {2:F6} | pre-fade {3:F6}' -f (Get-Weighted $lowRate),(Get-Weighted $highRate),(Get-Weighted $noNew),(Get-Weighted $hold)
