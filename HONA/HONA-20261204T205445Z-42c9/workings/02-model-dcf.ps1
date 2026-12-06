param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD billions and billions of shares. All rates are decimals.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$valuationDate = [datetime]'2026-12-04'
$shares = [decimal]0.317731836
$reportedCash = [decimal]1.558
$debtAtClose = [decimal]16.005
$minimumCash = [decimal]0.700
$unavailableCash = [decimal]0.150
$secondHalfFcf = [decimal]1.300
$q3Fcf = [decimal]0.500
$dividend = [decimal]0.40 * [decimal]0.317031836
$elapsedQ4 = [decimal]69 / 96
$stubQ4 = [decimal]27 / 96
$part2027 = [decimal]338 / 365
$fy2025NormalizedSales = [decimal]17.716
$fy2026SalesGrowth = [decimal]0.045
$salesNineMonths = [decimal]13.518
$q3Channel = @(0.690, 2.126, 1.828) # Commercial OE, commercial aftermarket, Defense & Space.
$q3Segment = @(1.784, 1.515, 1.345) # ES, E&PS, CS.
$mixSeed = @(@(0.22, 0.37, 0.41), @(0.13, 0.57, 0.30), @(0.12, 0.43, 0.45))
$costPerDollar = @(@(0.43, 0.37, 0.64), @(0.75, 0.60, 0.80), @(0.62, 0.47, 0.62))
$factory2025 = @(0.43, 0.26, 0.28)
$segmentOther2025 = @(1.008, 0.518, 0.433)
$segmentSales2025 = @(6.816, 5.723, 5.177)
$coreBalanceSep = @(2.324, 4.624, 1.467, 2.931, 2.687) # AR, stock, contract assets, AP, contract liabilities.
$plantAndIntangibles = [decimal]2.318 + [decimal]2.239
$goodwill = [decimal]3.035
$engineeringCapital = [decimal]1.250 # Estimated operating portion of other assets; FY2025 NRE was $1.185bn.
$nciBook = [decimal]0.083
$noncoreNetLiabilities = [decimal]0.900 # Ongoing lease/other operating liabilities net of their assets, excluding legacy remediation and income taxes.
$legacyLiability = [decimal]0.815
$preCloseWorkingCapitalRelease = [decimal]0.150
$preCloseNetFixedInvestment = [decimal]0.050
$maintenanceNwc = @(0.125, 0.248, 0.079, 0.248, 0.145) # AR/sales, inventory/sales, CA/sales, AP/COGS, CL/sales.
$stockComp = [decimal]0.006
$nciRatio = [decimal]0.0020
$cycleDepth = 1 - [decimal]11026 / 14054
$couponPrincipal = @(1.25, 1.25, 0.5, 2.0, 1.75, 3.25, 1.0, 3.5, 1.5)
$couponRate = @(0.039, 0.040, 0.0453, 0.043, 0.046, 0.0495, 0.05622, 0.05732, 0.05852)
$maturities = @(0.003, 1.251, 1.751, 0.0, 2.0, 0.0, 1.75, 0.0, 0.0, 3.25)
$maturityRates = @(0.05, 0.039, 0.04151, 0.0, 0.043, 0.0, 0.046, 0.0, 0.0, 0.0495)
$baseInputs = @{
    TrendGrowth = [decimal]0.030; MatureCost = [decimal]0.008; PostTroughDemand = [decimal]0; MoatReturn = [decimal]0.150
    CapitalSpend = [decimal]0; CoreInventory = [decimal]0; CashTax = [decimal]0.225; CreditSpread = [decimal]0
    DebtTarget = [decimal]2.50; Downturn = $cycleDepth; EarlyDemand = [decimal]0; ShopPrice = [decimal]0
    ErosionReturn = [decimal]0.120; ExtraEngineering = [decimal]0; LegacyCash = [decimal]0.075; DefaultProceeds = [decimal]9.000
}
$stress = [ordered]@{
    TrendGrowth = @(0.022, 0.037); MatureCost = @(-0.018, 0.025); PostTroughDemand = @(-0.026, 0.024)
    MoatReturn = @(0.115, 0.210); CapitalSpend = @(-0.005, 0.008); CoreInventory = @(-0.033, 0.042)
    CashTax = @(0.195, 0.260); CreditSpread = @(-0.007, 0.014); DebtTarget = @(2.00, 3.00)
    Downturn = @(0.155, 0.290); EarlyDemand = @(-0.018, 0.017); ShopPrice = @(-0.012, 0.010)
    ErosionReturn = @($baseRate, 0.145); ExtraEngineering = @(-0.002, 0.003); LegacyCash = @(0.045, 0.110); DefaultProceeds = @(7.0, 14.0)
}

# Each year's growth is delivered OE / paid aftermarket activity / funded defense units & content, before price.
# Unit content is further differentiated across product segments by the segment sensitivities below.
$cases = [ordered]@{
    A = @{ P=0.55; Size=@(19.5,30); Refi=0.059; Price=@(0.023,0.030,0.023); Volume=@(
        @(0.057,0.042,0.040),@(0.063,0.048,0.050),@(0.067,0.060,0.053),@(0.062,0.060,0.054),@(0,0,0),
        @(0.200,0.151,0.070),@(0.153,0.120,0.061),@(0.103,0.090,0.050),@(0.052,0.048,0.040),@(0.021,0.019,0.020));
        Factory=@(0.015,0.010,0.004,0.002,0.036,0.018,0.007,0.002,0.005,0.008);
        Capex=@(0.037,0.037,0.035,0.034,0.029,0.033,0.032,0.032,0.031,0.030);
        Stock=@(0.002,0.001,-0.002,-0.005,0.045,0.022,0.010,-0.006,-0.009,-0.008); Engineering=0.0030; Paydown=0.26 }
    B = @{ P=0.20; Size=@(17.5,25); Refi=0.067; Price=@(0.022,0.025,0.020); Volume=@(
        @(0.026,0.018,0.021),@(0.024,0.018,0.026),@(0.019,0.019,0.026),@(0.019,0.021,0.025),@(0,0,0),
        @(0.153,0.115,0.051),@(0.124,0.091,0.048),@(0.086,0.074,0.044),@(0.039,0.042,0.032),@(0.017,0.016,0.016));
        Factory=@(0.025,0.030,0.031,0.035,0.064,0.047,0.038,0.029,0.029,0.029);
        Capex=@(0.037,0.039,0.038,0.034,0.027,0.033,0.033,0.032,0.031,0.030);
        Stock=@(0.011,0.024,0.030,0.034,0.067,0.055,0.041,0.024,0.018,0.014); Engineering=0.0030; Paydown=0.16 }
    C = @{ P=0.20; Size=@(21.5,36); Refi=0.057; Price=@(0.025,0.033,0.026); Volume=@(
        @(0.081,0.059,0.068),@(0.099,0.071,0.074),@(0.105,0.084,0.083),@(0.101,0.082,0.081),@(0,0,0),
        @(0.220,0.168,0.087),@(0.172,0.138,0.076),@(0.115,0.102,0.061),@(0.053,0.052,0.047),@(0.028,0.027,0.024));
        Factory=@(0.023,0.017,0.011,0.002,0.039,0.013,-0.005,-0.013,-0.009,-0.005);
        Capex=@(0.042,0.046,0.043,0.041,0.033,0.040,0.038,0.036,0.034,0.033);
        Stock=@(0.007,0.006,0.008,0.004,0.047,0.021,0.006,-0.008,-0.010,-0.009); Engineering=0.0048; Paydown=0.29 }
    D = @{ P=0.04; Size=@(16.5,23); Refi=0.070; Price=@(0.020,0.009,0.022); Volume=@(
        @(0.042,0.014,0.032),@(0.041,-0.004,0.030),@(0.035,-0.012,0.030),@(0.030,-0.016,0.030),@(0,0,0),
        @(0.155,0.078,0.051),@(0.112,0.072,0.047),@(0.081,0.059,0.040),@(0.041,0.037,0.033),@(0.019,0.016,0.017));
        Factory=@(0.020,0.031,0.039,0.047,0.079,0.063,0.053,0.047,0.045,0.043);
        Capex=@(0.035,0.035,0.032,0.030,0.026,0.029,0.030,0.029,0.028,0.028);
        Stock=@(0.007,0.014,0.017,0.018,0.052,0.036,0.022,0.014,0.010,0.009); Engineering=0.0025; Paydown=0.20 }
}
$segmentContent = @(@(0.006,0.002,0.010),@(-0.003,0.004,-0.006),@(-0.003,-0.006,-0.004))
$daRates = @(0.025,0.025,0.025,0.024,0.024,0.024,0.024,0.025,0.025,0.025)
$terminalPrice = @(0.020,0.022,0.020)
$preFadeYear = 8
$priorClaims = [decimal]1.150
$defaultProbability = [decimal]0.01

function Floor-Zero([decimal]$value) { if ($value -gt 0) { return $value }; return [decimal]0 }
function Lesser([decimal]$one, [decimal]$two) { if ($one -le $two) { return $one }; return $two }

$test = [decimal]1
foreach ($i in 1..2) { $test *= [decimal]1.10 }
if ([decimal]121 / $test -ne [decimal]100) { throw 'Decimal discount check failed.' }
$probability = [decimal]$defaultProbability
foreach ($case in $cases.Values) { $probability += [decimal]$case.P }
if ($probability -ne 1) { throw 'Probabilities do not total one.' }

$q4Sales = $fy2025NormalizedSales * (1 + $fy2026SalesGrowth) - $salesNineMonths
$estimatedCash = $reportedCash + ($secondHalfFcf - $q3Fcf) * $elapsedQ4 - $dividend
$excessCash = Floor-Zero ($estimatedCash - $minimumCash - $unavailableCash)
$receivables0 = [decimal]$coreBalanceSep[0]
$inventory0 = [decimal]$coreBalanceSep[1]
$contractAssets0 = [decimal]$coreBalanceSep[2]
$payables0 = [decimal]$coreBalanceSep[3]
$contractLiabilities0 = [decimal]$coreBalanceSep[4]
$startingCore = $receivables0 + $inventory0 + $contractAssets0 - $payables0 - $contractLiabilities0
$reportedIC = $startingCore + $goodwill + $plantAndIntangibles + $engineeringCapital + $minimumCash - $noncoreNetLiabilities
$bookL = $debtAtClose / $reportedIC
$openingInterest = [decimal]0
for ($i = 0; $i -lt $couponPrincipal.Count; $i++) { $openingInterest += [decimal]$couponPrincipal[$i] * [decimal]$couponRate[$i] }

# Rake the Q3 seed to both disclosed segment and end-market totals. This estimates an unpublished cross-tab.
$q4Matrix = [decimal[,]]::new(3,3)
for ($s = 0; $s -lt 3; $s++) { for ($c = 0; $c -lt 3; $c++) { $q4Matrix[$s,$c] = [decimal]$q3Segment[$s] * [decimal]$mixSeed[$s][$c] } }
foreach ($step in 1..24) {
    for ($s = 0; $s -lt 3; $s++) {
        $total = $q4Matrix[$s,0] + $q4Matrix[$s,1] + $q4Matrix[$s,2]
        for ($c = 0; $c -lt 3; $c++) { $q4Matrix[$s,$c] *= [decimal]$q3Segment[$s] / $total }
    }
    for ($c = 0; $c -lt 3; $c++) {
        $total = $q4Matrix[0,$c] + $q4Matrix[1,$c] + $q4Matrix[2,$c]
        for ($s = 0; $s -lt 3; $s++) { $q4Matrix[$s,$c] *= [decimal]$q3Channel[$c] / $total }
    }
}
$fy2026Normalized = $salesNineMonths + $q4Sales
$fy2026ByChannel = @(2.026,6.123,5.369)

function Invoke-Case([string]$id, $inputs, [decimal]$rate, [switch]$NoNewDebt, [switch]$HoldRatios) {
    $case = $cases[$id]
    $refi = [decimal]$case.Refi + $inputs.CreditSpread
    $timeline = [System.Collections.Generic.List[object]]::new()
    $segments = [System.Collections.Generic.List[object]]::new()
    $mix = [decimal[,]]::new(3,3)
    $netFixed = $plantAndIntangibles + $preCloseNetFixedInvestment
    $netEngineering = $engineeringCapital
    $core = $startingCore - $preCloseWorkingCapitalRelease
    $debt = $debtAtClose
    $remainingLegacy = $legacyLiability
    $opCash = $minimumCash
    $equity = $core + $netFixed + $goodwill + $netEngineering + $opCash - $noncoreNetLiabilities - $debt - $nciBook - $remainingLegacy
    $interestRunRate = $openingInterest
    $discount = [decimal]1
    $pv = [decimal]0
    $lastSales = $fy2026Normalized
    $lastChannels = @([decimal]0,[decimal]0,[decimal]0)
    $adjustedEbitdaPrevious = [decimal]4.400 + [decimal]0.465 - [decimal]0.110
    $preFade = $null
    $priceIndexes = @([decimal]1,[decimal]1,[decimal]1)
    $relativeTrough = (1 - $inputs.Downturn) / (1 - $cycleDepth)
    $longRunScar = 1 - [decimal]0.20 * ($inputs.Downturn - $cycleDepth)
    $recoveryRatio = $relativeTrough

    for ($p = 0; $p -lt 10; $p++) {
        $year = $p + 1
        $price = @([decimal]0,[decimal]0,[decimal]0)
        $volume = @([decimal]0,[decimal]0,[decimal]0)
        for ($c = 0; $c -lt 3; $c++) {
            $price[$c] = [decimal]$case.Price[$c]
            if ($year -ge 9) { $price[$c] = [decimal]$terminalPrice[$c] }
            if ($id -eq 'D' -and $c -eq 1) { $price[$c] = [decimal]0.009 }
            if ($c -eq 1 -and $year -lt 10) { $price[$c] += $inputs.ShopPrice }
            $volume[$c] = [decimal]$case.Volume[$p][$c]
            if ($year -le 4) { $volume[$c] += $inputs.EarlyDemand }
            if ($year -ge 6 -and $year -le 9) { $volume[$c] += $inputs.PostTroughDemand }
            if ($year -eq 5) { $price[$c] = [decimal]0.01 }
            $priceIndexes[$c] *= 1 + $price[$c]
        }
        if ($year -eq 5) {
            $volume[0] = [decimal]-0.31
            $volume[2] = [decimal]-0.095
            $amSales = $lastSales * (1 - $inputs.Downturn) - $lastChannels[0] * (1 + $volume[0]) * (1 + $price[0]) -
                $lastChannels[2] * (1 + $volume[2]) * (1 + $price[2])
            $volume[1] = $amSales / ($lastChannels[1] * (1 + $price[1])) - 1
        }
        if ($year -ge 6 -and $year -le 8) {
            # Deeper cycles hold revenue down near term; three years of recovery reverse most of that effect.
            $nextRatio = $relativeTrough + ($longRunScar - $relativeTrough) * ([decimal]($year - 5) / 3)
            for ($c = 0; $c -lt 3; $c++) { $volume[$c] = (1 + $volume[$c]) * $nextRatio / $recoveryRatio - 1 }
            $recoveryRatio = $nextRatio
        }
        $revenue = [decimal]0
        $cost = [decimal]0
        $otherCost = [decimal]0
        $channel = @([decimal]0,[decimal]0,[decimal]0)
        for ($s = 0; $s -lt 3; $s++) {
            $segSales = [decimal]0
            $variableCost = [decimal]0
            for ($c = 0; $c -lt 3; $c++) {
                $content = [decimal]$segmentContent[$s][$c]
                if ($year -eq 5 -or $year -ge 9) { $content = [decimal]0 }
                if ($id -eq 'C' -and $s -eq 0 -and $year -ne 5 -and $year -lt 9) { $content += [decimal]0.008 }
                $salesFactor = (1 + $volume[$c]) * (1 + $price[$c]) * (1 + $content)
                if ($year -eq 1) {
                    $quarterWeight = $q4Matrix[$s,$c] / [decimal]$q3Channel[$c]
                    $quarterSales = $q4Matrix[$s,$c] / [decimal]4.644 * $q4Sales
                    $thisFY = $quarterWeight * [decimal]$fy2026ByChannel[$c] + $quarterSales
                    $mix[$s,$c] = $quarterSales * $stubQ4 + $thisFY * $salesFactor * $part2027
                } else {
                    $mix[$s,$c] *= $salesFactor
                }
                $channel[$c] += $mix[$s,$c]
                $segSales += $mix[$s,$c]
                # The production wedge represents unit scrap, premium freight, shop labor and sourcing productivity.
                $matureWeight = Lesser 1 ((Floor-Zero ([decimal]$year - 2)) / 4)
                $unitWedge = [decimal]$case.Factory[$p] + $inputs.MatureCost * $matureWeight
                if ($c -eq 1) { $unitWedge -= $inputs.ShopPrice * (Lesser 3 ([decimal]$year)) }
                $variableCost += $mix[$s,$c] * ([decimal]$costPerDollar[$s][$c] + $unitWedge)
            }
            $fixedFactor = [decimal]1
            foreach ($j in 1..($year + 1)) { $fixedFactor *= [decimal]1.030 }
            $fixedFactory = [decimal]$factory2025[$s] * $fixedFactor
            $rd = [decimal]$segmentOther2025[$s] * [decimal]0.36 * ([decimal]0.75 * $fixedFactor + [decimal]0.25 * $segSales / [decimal]$segmentSales2025[$s])
            $sga = [decimal]$segmentOther2025[$s] * [decimal]0.64 * ([decimal]0.45 * $fixedFactor + [decimal]0.55 * $segSales / [decimal]$segmentSales2025[$s])
            if ($id -eq 'C' -and $year -le 4) { $rd += $segSales * [decimal]0.004 }
            $revenue += $segSales
            $cost += $variableCost + $fixedFactory
            $otherCost += $rd + $sga
            $segments.Add([pscustomobject]@{ ID=$id; Year=$year; Segment=(@('ES','EPS','CS')[$s]); OE=($mix[$s,0]); AM=($mix[$s,1]); Defense=($mix[$s,2]); OEPrice=($priceIndexes[0]); AMPrice=($priceIndexes[1]); DefensePrice=($priceIndexes[2]); Revenue=$segSales; VariableCost=$variableCost; Factory=$fixedFactory; RAndD=$rd; SGAndA=$sga; Profit=$segSales-$variableCost-$fixedFactory-$rd-$sga })
        }
        $corp = [decimal]0.15 + $revenue * [decimal]0.0015
        $sbc = $revenue * $stockComp
        $acquiredAmort = [decimal]0.090 - [decimal]0.0035 * $p
        $license = [decimal]0
        if ($year -le 4) { $license = [decimal]0.225 }
        if ($year -eq 5) { $license = [decimal]0.128 }
        $ebit = $revenue - $cost - $otherCost - $corp - $sbc - $acquiredAmort - $license
        $capexRatio = [decimal]$case.Capex[$p] + $inputs.CapitalSpend
        $daRatio = [decimal]$daRates[$p]
        if ($id -eq 'C' -and $year -ge 4) { $daRatio += [decimal]0.002 }
        $cashTarget = $revenue * [decimal]0.037
        $accountsReceivable = $revenue * [decimal]$maintenanceNwc[0]
        $inventory = $revenue * ([decimal]$maintenanceNwc[1] + [decimal]$case.Stock[$p] + $inputs.CoreInventory)
        $contractAssets = $revenue * [decimal]$maintenanceNwc[2]
        $payables = $cost * [decimal]$maintenanceNwc[3]
        $contractLiabilities = $revenue * [decimal]$maintenanceNwc[4]
        $targetCore = $accountsReceivable + $inventory + $contractAssets - $payables - $contractLiabilities
        if ($year -eq $preFadeYear) { $preFade = @(($ebit / $revenue), $capexRatio, $daRatio, ($targetCore / $revenue)) }
        if ($HoldRatios -and $year -gt $preFadeYear) {
            $ebit = $revenue * $preFade[0]
            $capexRatio = $preFade[1]
            $daRatio = $preFade[2]
            $inventory += $revenue * $preFade[3] - $targetCore
            $targetCore = $revenue * $preFade[3]
        }
        $wcUse = $targetCore - $core + $cashTarget - $opCash
        $capex = $revenue * $capexRatio
        $da = $revenue * $daRatio
        $engineering = $revenue * ([decimal]$case.Engineering + $inputs.ExtraEngineering)
        $remediation = Lesser $inputs.LegacyCash $remainingLegacy
        $netInvestment = $capex - $da + $wcUse + $engineering
        $nci = $revenue * $nciRatio
        $credit = [decimal]0
        if ($year -le 3) { $credit = [decimal]0.010 }
        $ebt = $ebit - $interestRunRate
        $tax = Floor-Zero ($ebt * $inputs.CashTax - $credit - $remediation * $inputs.CashTax)
        $income = $ebt - $tax - $nci
        $preDebtFlow = $income - $netInvestment - $remediation
        # Smooth the borrowing base over a downturn; existing debt remains refinanceable in going concerns.
        $adjustedEbitda = $ebit + $da + $license
        $debtLimit = $inputs.DebtTarget * (($adjustedEbitda + $adjustedEbitdaPrevious) / 2) + $cashTarget
        $debtFlow = [decimal]0
        if ($debt -gt $debtLimit) {
            $debtFlow = -(Lesser ($debt - $debtLimit) ((Floor-Zero $preDebtFlow) * [decimal]$case.Paydown))
        } elseif (-not $NoNewDebt -and $netInvestment -gt 0) {
            $debtFlow = Lesser ($bookL * $netInvestment) ($debtLimit - $debt)
        }
        $cashFlow = $preDebtFlow + $debtFlow
        $startDebt = $debt
        $debt += $debtFlow
        $netFixed += $capex - $da
        $netEngineering += $engineering
        $core = $targetCore
        $opCash = $cashTarget
        $remainingLegacy -= $remediation
        $equity += $income - $cashFlow
        $operatingAssets = $accountsReceivable + $inventory + $contractAssets + $opCash + $netFixed + $netEngineering + $goodwill
        $operatingLiabilities = $payables + $contractLiabilities + $noncoreNetLiabilities + $remainingLegacy
        $balance = $operatingAssets - $operatingLiabilities - $debt - $nciBook - $equity
        if ($balance -gt [decimal]0.0000000001 -or $balance -lt [decimal]-0.0000000001) { throw "Unbalanced: $id period $year, $balance" }
        $discount *= 1 + $rate
        $presentFlow = $cashFlow / $discount
        $pv += $presentFlow
        $timeline.Add([pscustomobject]@{ ID=$id; P=$year; Ending=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$revenue/$lastSales-1; OE=$channel[0]; AM=$channel[1]; Defense=$channel[2]; COGS=$cost; OtherSegmentCost=$otherCost; Corporate=$corp; SBC=$sbc; AcquiredAmort=$acquiredAmort; License=$license; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interestRunRate; Tax=$tax; NCIincome=$nci; NI=$income; DA=$da; Capex=$capex; WCuse=$wcUse; OtherInvestment=$engineering; LegacyCash=$remediation; NewDebt=$debtFlow; OCF=$cashFlow; PV=$presentFlow; AR=$accountsReceivable; Inventory=$inventory; ContractAssets=$contractAssets; AP=$payables; ContractLiabs=$contractLiabilities; OWC=$core; OpCash=$opCash; NetFixed=$netFixed; EngineeringAsset=$netEngineering; Goodwill=$goodwill; OpAssets=$operatingAssets; OpLiabs=$operatingLiabilities; LegacyLiab=$remainingLegacy; Debt=$debt; Equity=$equity; NCIbook=$nciBook; Balance=$balance })
        $interestRunRate += [decimal]$maturities[$p] * ($refi - [decimal]$maturityRates[$p])
        if ($debtFlow -gt 0) { $interestRunRate += $debtFlow * $refi } else { $interestRunRate += $debtFlow * ($interestRunRate / $startDebt) }
        $lastSales = $revenue
        $lastChannels = $channel
        $adjustedEbitdaPrevious = $adjustedEbitda
    }
    $final = $timeline[9]
    $trend = [decimal]$inputs.TrendGrowth
    $returnOnNew = [decimal]$inputs.MoatReturn
    if ($id -eq 'D') { $returnOnNew = [decimal]$inputs.ErosionReturn }
    if ($returnOnNew -lt $rate) { $returnOnNew = $rate }
    if ($trend -ge $rate) { throw 'Terminal growth must be below discount rate.' }
    $terminalRevenue = $final.Revenue * (1 + $trend)
    $terminalEbit = $final.Margin * $terminalRevenue
    $terminalNopat = $terminalEbit * (1 - $inputs.CashTax)
    $terminalNI = ($terminalEbit - $interestRunRate) * (1 - $inputs.CashTax) - $terminalRevenue * $nciRatio
    $terminalInvestment = $trend / $returnOnNew * $terminalNopat
    $terminalDebtFlow = [decimal]0
    if (-not $NoNewDebt) {
        $terminalDebtCapacity = $inputs.DebtTarget * ($terminalEbit + $final.DA * (1 + $trend)) + $final.OpCash * (1 + $trend)
        $terminalDebtFlow = Lesser ($bookL * $terminalInvestment) (Lesser ($final.Debt * $trend) (Floor-Zero ($terminalDebtCapacity - $final.Debt)))
    }
    $terminalFlow = $terminalNI - $terminalInvestment + $terminalDebtFlow
    $terminalValue = $terminalFlow / ($rate - $trend)
    # Remaining legacy liability is paid after P10 and stays separate from a perpetual business flow.
    $legacyTailPV = $remainingLegacy * (1 - $inputs.CashTax) / (($rate + 1) * $discount)
    $pvTerminal = $terminalValue / $discount
    $unfloored = ($pv + $pvTerminal + $excessCash - $legacyTailPV) / $shares
    return [pscustomobject]@{ ID=$id; Prob=[decimal]$case.P; Unfloored=$unfloored; PerShare=(Floor-Zero $unfloored); PV=$pv; PVTerminal=$pvTerminal; LegacyTailPV=$legacyTailPV; TerminalRev=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNI=$terminalNI; TerminalNOPAT=$terminalNopat; TerminalInvest=$terminalInvestment; TerminalBorrow=$terminalDebtFlow; TerminalOCF=$terminalFlow; TV=$terminalValue; R=$returnOnNew; Fraction=$trend/$returnOnNew; Rows=$timeline; Segments=$segments; PreFade=$preFade }
}

function Invoke-Portfolio($inputs, [decimal]$rate, [switch]$NoNewDebt, [switch]$HoldRatios) {
    $all = @{}
    $residual = ($inputs.DefaultProceeds - $priorClaims - $debtAtClose) / $shares
    $weighted = [decimal]$defaultProbability * (Floor-Zero $residual)
    foreach ($id in $cases.Keys) {
        $result = Invoke-Case $id $inputs $rate -NoNewDebt:$NoNewDebt -HoldRatios:$HoldRatios
        $all[$id] = $result
        $weighted += $result.Prob * $result.PerShare
    }
    return [pscustomobject]@{ Cases=$all; Weighted=$weighted; DefaultUnfloored=$residual }
}

$base = Invoke-Portfolio $baseInputs $baseRate
$lower = Invoke-Portfolio $baseInputs ($baseRate - [decimal]0.01)
$upper = Invoke-Portfolio $baseInputs ($baseRate + [decimal]0.01)
$unfunded = Invoke-Portfolio $baseInputs $baseRate -NoNewDebt
$preFade = Invoke-Portfolio $baseInputs $baseRate -HoldRatios
$rangeResults = foreach ($name in $stress.Keys) {
    $lo = $baseInputs.Clone()
    $hi = $baseInputs.Clone()
    $lo[$name] = [decimal]$stress[$name][0]
    $hi[$name] = [decimal]$stress[$name][1]
    $loValue = (Invoke-Portfolio $lo $baseRate).Weighted
    $hiValue = (Invoke-Portfolio $hi $baseRate).Weighted
    $span = $hiValue - $loValue
    if ($span -lt 0) { $span = -$span }
    [pscustomobject]@{ Assumption=$name; Base=$baseInputs[$name]; Low=$lo[$name]; High=$hi[$name]; ValueLow=$loValue; ValueHigh=$hiValue; Span=$span }
}
$rangeResults = $rangeResults | Sort-Object Span -Descending
'r={0:P2}; L(book)={1:P2}; book operating capital={2:N3}; opening gross coupon={3:N3}; value-day cash={4:N3}; excess assets={5:N3}; weighted={6:N2}' -f $baseRate,$bookL,$reportedIC,$openingInterest,$estimatedCash,$excessCash,$base.Weighted
' FY2026 anchor {0:N3}; implied Q4 {1:N3}; default residual per share {2:N2}' -f $fy2026Normalized,$q4Sales,$base.DefaultUnfloored
foreach ($id in $cases.Keys) {
    $row = $base.Cases[$id]
    '{0} base {1:N2}; r-100 {2:N2}; r+100 {3:N2}; no new debt {4:N2}; pre-fade {5:N2}; P1/P5/P10 sales {6:N2}/{7:N2}/{8:N2}; P10 margin {9:P2}' -f $id,$row.PerShare,$lower.Cases[$id].PerShare,$upper.Cases[$id].PerShare,$unfunded.Cases[$id].PerShare,$preFade.Cases[$id].PerShare,$row.Rows[0].Revenue,$row.Rows[4].Revenue,$row.Rows[9].Revenue,$row.Rows[9].Margin
}
$rangeResults | Format-Table Assumption,Base,Low,High,@{L='LowValue';E={'{0:N2}' -f $_.ValueLow}},@{L='HighValue';E={'{0:N2}' -f $_.ValueHigh}},@{L='Span';E={'{0:N2}' -f $_.Span}} -AutoSize

if ($WriteSchedules) {
    $summaryRows = foreach ($id in $cases.Keys) {
        $base.Cases[$id] | Select-Object * -ExcludeProperty Rows,Segments,PreFade
    }
    $summaryRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-valuation.csv')
    $rangeResults | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-ranges.csv')
    foreach ($id in $cases.Keys) {
        $base.Cases[$id].Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-outcome-$id.csv")
        $base.Cases[$id].Segments | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-segments-$id.csv")
    }
}

