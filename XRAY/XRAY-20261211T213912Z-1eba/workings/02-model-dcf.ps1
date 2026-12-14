param(
    [ValidateSet('Base','Initial','Screen','All')][string]$Mode = 'All',
    [string]$Assumption,
    [decimal]$TestValue
)
$ErrorActionPreference = 'Stop'

# USD millions, except decimal rates and millions of common shares.
$treasury = 0.0493d
$premium = 0.0462d
$shares = 199.153678d
$sep = @{
    Cash=195d; Trapped=51d; Debt=2200d; Jr=550d; Equity=1354d
    AR=605d; Inventory=707d; OtherCurrent=471d; AP=238d; Accrual=706d
    PPandE=845d; FiniteIntangible=574d; IndefiniteIntangible=241d; Goodwill=1136d
    RightOfUse=126d; OtherAsset=290d; CurrentTax=58d
    LongLease=87d; DeferredTax=74d; OtherLiability=473d
}
$octoberHedgeCash = 12d
$prob = [ordered]@{A=0.40d; B=0.40d; C=0.15d; D=0.05d}
$quarterSales = [decimal[]]@(150d,99d,365d,135d,40d,97d)
$fy26Sales = [decimal[]]@(559d,405d,1434d,578d,164d,360d)
$quarterEndFraction = 20d / 92d
$initial = [ordered]@{
    LongGrowth=0.025d; MinCash=110d; AVolume=0d; BCDentalVolume=0d; WellUsers=0d
    CatchupSavings=60d; CTSPrice=0d; EDSPrice=0d; OISPrice=0d
    CostInflation=0.020d; EarlyInputPremium=0d; TerminalCost=0d; CapexFactor=1d; WCFactor=1d
    CashTax=0.25d; NOLShield=20d; SeniorSpread=0d; SaleCash=900d; CycleScale=1d
    IPRecovery=700d; SaleBook=450d; PensionCash=8d; WellGrossCost=0d; CarveoutOverhead=60d; BPaydown=550d
}
# Override this block only when newly researched evidence changes a judgment.
$revisions = [ordered]@{EarlyInputPremium=0.004d}
$ranges = [ordered]@{
    LongGrowth=@(0.0175d,0.035d); MinCash=@(85d,145d)
    AVolume=@(-0.014d,0.012d); BCDentalVolume=@(-0.017d,0.012d)
    WellUsers=@(-0.02d,0.025d); CatchupSavings=@(30d,85d)
    CTSPrice=@(-0.010d,0.008d); EDSPrice=@(-0.010d,0.008d); OISPrice=@(-0.012d,0.008d)
    CostInflation=@(0.016d,0.025d); EarlyInputPremium=@(0d,0.008d); TerminalCost=@(-0.012d,0.014d)
    CapexFactor=@(0.85d,1.15d); WCFactor=@(0.90d,1.10d)
    CashTax=@(0.22d,0.30d); NOLShield=@(0d,23d)
    SeniorSpread=@(-0.005d,0.0125d); SaleCash=@(700d,1150d)
    CycleScale=@(0.85d,1.15d); IPRecovery=@(400d,1150d)
    SaleBook=@(410d,525d); PensionCash=@(4d,12d); WellGrossCost=@(-0.025d,0.035d)
    CarveoutOverhead=@(30d,82d); BPaydown=@(350d,720d)
}
# Dental drivers in order: equipment installations, CAD/CAM installations / usage,
# EDS procedure volume, implant procedures, and clinician-led orthodontic starts.
$baseVolume = @{
 A=@(
    , @(0.012d,0.038d,0.048d,0.054d,0.040d,0.032d,0.025d,0.020d,0.015d,0.012d)
    , @(0.040d,0.062d,0.073d,0.061d,0.057d,0.043d,0.035d,0.029d,0.023d,0.019d)
    , @(-0.020d,0.012d,0.020d,0.020d,0.019d,0.021d,0.019d,0.017d,0.015d,0.013d)
    , @(-0.030d,0.008d,0.020d,0.033d,0.035d,0.035d,0.025d,0.022d,0.017d,0.015d)
    , @(0.015d,0.030d,0.040d,0.040d,0.042d,0.037d,0.030d,0.025d,0.022d,0.019d)
 )
 B=@(
    , @(-0.055d,-0.040d,-0.029d,-0.024d,-0.019d,-0.012d,-0.008d,-0.001d,0.003d,0.006d)
    , @(-0.075d,-0.055d,-0.038d,-0.028d,-0.022d,-0.017d,-0.009d,-0.002d,0.004d,0.007d)
    , @(-0.030d,-0.015d,-0.012d,-0.005d,0d,0.004d,0.007d,0.009d,0.010d,0.010d)
    , @(-0.070d,-0.063d,-0.044d,-0.034d,-0.026d,-0.017d,-0.011d,-0.005d,0d,0.004d)
    , @(-0.070d,-0.048d,-0.043d,-0.035d,-0.020d,-0.010d,-0.003d,0.004d,0.008d,0.010d)
 )
 C=@(
    , @(-0.048d,-0.032d,-0.022d,-0.015d,-0.012d,-0.007d,-0.001d,0.002d,0.006d,0.008d)
    , @(-0.068d,-0.050d,-0.031d,-0.022d,-0.018d,-0.012d,-0.004d,0.003d,0.008d,0.010d)
    , @(-0.026d,-0.011d,-0.007d,0d,0.004d,0.006d,0.009d,0.011d,0.011d,0.011d)
    , @(-0.060d,-0.053d,-0.033d,-0.026d,-0.020d,-0.011d,-0.004d,0.002d,0.006d,0.008d)
    , @(-0.059d,-0.040d,-0.028d,-0.021d,-0.011d,-0.004d,0.002d,0.007d,0.011d,0.013d)
 )
}
$price = @{
    A=@(0.016d,0.014d,0.022d,0.012d,0.005d,0.014d)
    B=@(0.008d,0.004d,0.017d,0.003d,0d,0.014d)
    C=@(0.008d,0.004d,0.017d,0.003d,0d,0.014d)
}
$wellPatient = @(0.045d,0.045d,0.035d,0.035d,0.030d,0.029d,0.028d,0.029d,0.030d,0.027d)
$maturePricing = @(0.018d,0.016d,0.020d,0.016d,0.014d,0.014d)
$priceConvergence = @(0d,0d,0d,0d,0d,0.25d,0.50d,0.70d,0.85d,1d)
$wellUse = 0.007d
$cadServicesMix = 0.20d
$closure = @(0.22d,0.24d,0.115d,0.22d,0.23d)
$reopenGap = @(0.052d,0.076d,0.030d,0.058d,0.067d)
$variableProduct = @(0.50d,0.307d,0.401d,0.338d)
$plant = @(130d,108d,80d,37d)
$variableSelling = @(0.126d,0.128d,0.160d,0.115d)
$field = @(92d,99d,82d,17d)
$admin = @(80d,75d,78d,27d)
$research = @(0.075d,0.020d,0.065d,0.039d)
$baselineSegment = @(964d,1434d,742d,360d)
$corporate = 297d
$corePensionNonService = 6d
$amortPlan = @(140d,121d,115d,100d,65d,33d,0d,0d,0d,0d)
$capRatios = @{
 A=@(0.050d,0.050d,0.045d,0.048d,0.049d,0.049d,0.048d,0.046d,0.044d,0.043d)
 B=@(0.046d,0.044d,0.042d,0.043d,0.044d,0.043d,0.043d,0.041d,0.039d,0.038d)
 C=@(0.047d,0.045d,0.043d,0.045d,0.046d,0.046d,0.045d,0.043d,0.042d,0.041d)
}
$deprRatio = @{ A=0.038d; B=0.037d; C=0.038d }
$deprProfile = @(0.042d,0.042d,0.044d,0.041d,0.040d,0.040d,0.039d,0.039d,0.038d,0.038d)
$workingTarget = @{A=0.220d; B=0.235d; C=0.225d}
$workingFade = @(0.30d,0.50d,0.62d,0.72d,0.81d,0.87d,0.91d,0.95d,0.98d,1d)
$carveoutSavings = @(0d,0d,0.20d,0.55d,0.80d,1d,1d,1d,1d,1d)
$BRepaymentShares = @(0d,0.08d,0d,0.15d,0.20d,0.20d,0.15d,0.12d,0.10d,0d)
$recoveryProgress = @(0.32d,0.72d,0.88d,1d,1d,1d,1d,1d,1d,1d)
$costFade = @(0d,0d,0.009d,0.004d,0.002d,0d,0d,0.0015d,0.0035d,0.005d)
$senior = @{
 A=@(0.0365d,0.042d,0.0475d,0.051d,0.052d,0.052d,0.052d,0.052d,0.052d,0.052d)
 B=@(0.0365d,0.047d,0.055d,0.061d,0.061d,0.061d,0.060d,0.060d,0.060d,0.060d)
 C=@(0.0365d,0.043d,0.048d,0.053d,0.054d,0.054d,0.054d,0.054d,0.054d,0.054d)
}
$juniorStart = 0.08375d
$juniorReset = 0.089d
$standaloneTaxFloor = 26d
$saleQuarter = 0.92d
$salePeriod = 2
$saleTangible = 60d
$saleNWC = 40d
$saleFinite = 15d
$saleIndefinite = 50d
$saleGoodwill = 285d
$preFadeP = 7
$defaultYear = 3

function Get-Max([decimal]$first, [decimal]$second) {
    if ($first -gt $second) { return $first }
    return $second
}
function Get-Min([decimal]$first, [decimal]$second) {
    if ($first -lt $second) { return $first }
    return $second
}
if ((100d / (1d + 0.10d) / (1d + 0.10d)) -lt 82.6446d -or
    (100d / (1d + 0.10d) / (1d + 0.10d)) -gt 82.6447d) { throw 'Known PV test failed.' }
if (($prob.A+$prob.B+$prob.C+$prob.D) -ne 1d) { throw 'Invalid probability total.' }

function Get-Case([string]$id, [System.Collections.IDictionary]$i, [decimal]$r,
                  [string]$variant = 'Base') {
    $cash = $i.MinCash + $sep.Trapped
    $excess = Get-Max 0d ($sep.Cash - $octoberHedgeCash - $cash)
    $latestExcess = Get-Max 0d ($sep.Cash - $cash)
    $l = $sep.Debt / ($sep.Debt + $sep.Equity - $latestExcess)
    $funding = $l
    if ($variant -eq 'NoDebt') { $funding = 0d }
    if ($i.LongGrowth -ge $r) { throw 'Terminal growth must be lower than the discount rate.' }
    if ($id -eq 'D') {
        # Distressed realization assumptions after any matched balance has been removed.
        $cashAvailable = $sep.Cash - $octoberHedgeCash - $sep.Trapped
        $collect = $sep.AR * 0.75d
        $stock = $sep.Inventory * 0.38d
        $otherCurrent = ($sep.OtherCurrent - 75d) * 0.16d
        $tangible = $sep.PPandE * 0.45d
        $other = $sep.OtherAsset * 0.10d
        $assets = $cashAvailable + $collect + $stock + $otherCurrent + $tangible + $other + $i.IPRecovery
        $priority = 300d
        $expense = 100d
        $net = $assets - $priority - $expense - $sep.Debt
        $factor = 1d
        for ($year = 1; $year -le $defaultYear; $year++) { $factor /= 1d + $r }
        $per = $net * $factor / $shares
        return [pscustomobject]@{
            ID=$id; Value=(Get-Max 0d $per); Raw=$per; Recovery=$net; Assets=$assets
            Growth=0d; Details=@(); L=$l; Excess=0d; Discount=$factor
            AdminAndPriority=$priority+$expense; Cash=$cashAvailable; AR=$collect
            Stock=$stock; OtherCurrent=$otherCurrent; Tangible=$tangible; Other=$other; IP=$i.IPRecovery
        }
    }

    $netWC = $sep.AR + $sep.Inventory + $sep.OtherCurrent - $sep.AP - $sep.Accrual
    $openingWC = $netWC
    $fixed = $sep.PPandE
    $finite = $sep.FiniteIntangible
    $indefinite = $sep.IndefiniteIntangible
    $goodwill = $sep.Goodwill
    $otherNet = $sep.RightOfUse + $sep.OtherAsset - $sep.CurrentTax - $sep.LongLease - $sep.DeferredTax - $sep.OtherLiability
    $debt = $sep.Debt
    $cash = Get-Min $cash ($sep.Cash - $octoberHedgeCash)
    $eq = $sep.Equity - $sep.Cash + $cash
    $discount = 1d
    $pv = 0d
    $pension = $i.PensionCash
    $nominalSales = [decimal[]]$fy26Sales.Clone()
    $netPrice = [decimal[]]@(1d,1d,1d,1d,1d,1d)
    $groupPrice = [decimal[]]@(1d,1d,1d,1d)
    $lastRev = 3500d
    $priceAdjust = @($i.CTSPrice,$i.CTSPrice,$i.EDSPrice,$i.OISPrice,$i.OISPrice,0d)
    $factoryCostIndex = 1d
    $overheadIndex = 1d
    $nolRemaining = $i.NOLShield
    $details = [System.Collections.Generic.List[object]]::new()
    for ($p = 1; $p -le 10; $p++) {
        $x = $p - 1
        $manufacturingInflation = $i.CostInflation
        if ($p -le 3) { $manufacturingInflation += $i.EarlyInputPremium }
        $factoryCostIndex *= 1d + $manufacturingInflation
        $overheadIndex *= 1.02d
        $revParts = [decimal[]]@(0d,0d,0d,0d,0d,0d)
        for ($j = 0; $j -lt 6; $j++) {
            $unit = 0d
            if ($j -eq 5) {
                $unit = (1d+$wellPatient[$x]+$i.WellUsers) * (1d+$wellUse) - 1d
            } else {
                $unit = $baseVolume[$id][$j][$x]
                if ($id -eq 'A') { $unit += $i.AVolume } else { $unit += $i.BCDentalVolume }
                if ($j -eq 1) {
                    # Model installed recurring volume as less cyclical than new placements.
                    $service = 0.009d
                    if ($id -eq 'A') { $service = 0.045d }
                    $unit = $unit*(1d-$cadServicesMix) + $service*$cadServicesMix
                }
            }
            $realization = $price[$id][$j] + ($maturePricing[$j]-$price[$id][$j])*$priceConvergence[$x] + $priceAdjust[$j]
            $beforeGrowth = $nominalSales[$j]
            $netPrice[$j] *= 1d + $realization
            $nominalSales[$j] *= (1d+$unit)*(1d+$realization)
            $revParts[$j] = $nominalSales[$j]
            if ($p -eq 1) {
                # Equal 20-day portions of the modeled comparable fourth quarters swap in and out.
                $replacement = $quarterSales[$j]*(1d+$unit)*(1d+$realization)
                $revParts[$j] += ($quarterSales[$j] - $replacement) * $quarterEndFraction
                $nominalSales[$j] = $revParts[$j]
            }
            if ($j -lt 5 -and $p -eq 3) {
                $loss = $closure[$j]
                if ($j -eq 1) { $loss = $loss*(1d-$cadServicesMix)+0.055d*$cadServicesMix }
                $revParts[$j] = $beforeGrowth*(1d-$loss*$i.CycleScale)
            }
            if ($j -lt 5 -and $p -eq 4) {
                $revParts[$j] *= 1d-$reopenGap[$j]*$i.CycleScale
            }
        }
        $presence = 1d
        $divest = $id -eq 'C' -and $p -eq $salePeriod
        if ($divest) { $presence = $saleQuarter }
        if ($id -eq 'C' -and $p -gt $salePeriod) { $presence = 0d }
        $revParts[5] *= $presence
        $segSales = [decimal[]]@(($revParts[0]+$revParts[1]),$revParts[2],($revParts[3]+$revParts[4]),$revParts[5])
        $rev = $segSales[0]+$segSales[1]+$segSales[2]+$segSales[3]
        $groupPrice[0] = ($netPrice[0]*559d+$netPrice[1]*405d)/964d
        $groupPrice[1] = $netPrice[2]
        $groupPrice[2] = ($netPrice[3]*578d+$netPrice[4]*164d)/742d
        $groupPrice[3] = $netPrice[5]
        $units = [decimal[]]@((($nominalSales[0]+$nominalSales[1])/$groupPrice[0]),
            ($nominalSales[2]/$groupPrice[1]),(($nominalSales[3]+$nominalSales[4])/$groupPrice[2]),
            ($nominalSales[5]/$groupPrice[3]))
        $salesExpense = 0d
        $gaExpense = 0d
        $rdExpense = 0d
        $prodExpense = 0d
        $segEbit = [decimal[]]@(0d,0d,0d,0d)
        $earnEfficiency = $i.CatchupSavings*$recoveryProgress[$x]*$overheadIndex
        $saveMultiplier = 1d
        if ($id -eq 'B') { $saveMultiplier=0.76d }
        if ($id -eq 'C') { $saveMultiplier=0.82d }
        $earned = $earnEfficiency*$saveMultiplier
        for ($j = 0; $j -lt 4; $j++) {
            $fixedScale = $overheadIndex*(0.68d+0.32d*$units[$j]/$baselineSegment[$j])
            $active = 1d
            if ($j -eq 3) { $active = $presence }
            $unitCostPremium = 0d
            if ($j -ne 3) {
                $unitCostPremium = $costFade[$x]+$i.TerminalCost*$workingFade[$x]
                if ($id -eq 'A') { $unitCostPremium -= 0.008d*$recoveryProgress[$x] }
                if ($id -ne 'A') { $unitCostPremium += 0.004d*$recoveryProgress[$x] }
            } else { $unitCostPremium = $i.WellGrossCost }
            $prod = $segSales[$j]*($variableProduct[$j]*$factoryCostIndex/$groupPrice[$j]+$unitCostPremium) +
                $plant[$j]*$fixedScale*$active
            $sell = $segSales[$j]*$variableSelling[$j]+$field[$j]*$fixedScale*$active
            $ga = $admin[$j]*$fixedScale*$active
            $rd = $research[$j]*$segSales[$j]
            if ($j -lt 3) {
                $prod -= $earned*0.11d*$baselineSegment[$j]/3140d
                $sell -= $earned*0.26d*$baselineSegment[$j]/3140d
                $ga -= $earned*0.10d*$baselineSegment[$j]/3140d
                $rd += $earned*0.09d*$baselineSegment[$j]/3140d
            }
            $prodExpense += $prod
            $salesExpense += $sell
            $gaExpense += $ga
            $rdExpense += $rd
            $segEbit[$j] = $segSales[$j]-$prod-$sell-$ga-$rd
        }
        $corp = $corporate*$overheadIndex*(0.85d+0.15d*$rev/3500d)-$earned*0.53d
        if ($id -eq 'C') { $corp -= $i.CarveoutOverhead*$carveoutSavings[$x]*$overheadIndex }
        $transition = 0d
        if ($p -eq 1) { $transition=18d }
        if ($p -eq 2) { $transition=4d }
        if ($id -eq 'C' -and $p -eq 3) { $transition=12d }
        if ($id -eq 'C' -and $p -eq 4) { $transition=6d }
        $amort = Get-Min $finite $amortPlan[$x]
        $depr = ($deprProfile[$x]+$deprRatio[$id]-0.038d)*$rev
        $capex = $capRatios[$id][$x]*$rev*$i.CapexFactor
        $workingRatio = ($openingWC/3500d)*(1d-$workingFade[$x])+$workingTarget[$id]*$workingFade[$x]
        $targetWC = $workingRatio*$rev*$i.WCFactor
        if ($p -eq 3) { $targetWC += 32d*$i.CycleScale }
        $ebit = $rev-$prodExpense-$salesExpense-$gaExpense-$rdExpense-$corp-$corePensionNonService-$transition-$amort
        if ($p -ge 9) {
            $returnBased = $depr+$amort+($i.LongGrowth/($treasury+$premium))*$ebit*(1d-$i.CashTax) -
                $targetWC*$i.LongGrowth/(1d+$i.LongGrowth)-$pension
            if ($p -eq 9) { $capex = 0.60d*$capex+0.40d*$returnBased }
            if ($p -eq 10) { $capex = $returnBased }
        }
        if ($variant -eq 'Freeze' -and $p -gt $preFadeP) {
            $anchor = $details[$preFadeP-1]
            $newEbit = $anchor.Margin*$rev
            $prodExpense += $ebit-$newEbit
            $ebit = $newEbit
            $capex = $anchor.Capex/$anchor.Revenue*$rev
            $depr = $anchor.DA/$anchor.Revenue*$rev-$amort
            $targetWC = $anchor.NWC/$anchor.Revenue*$rev
        }
        $wcSold = 0d
        $saleProceeds = 0d
        $requiredPaydown = 0d
        $bookSold = 0d
        if ($divest) {
            $wcSold = $saleNWC
            $saleProceeds = $i.SaleCash
            $requiredPaydown = Get-Min $saleProceeds ($debt-$sep.Jr)
            $bookSold = $i.SaleBook
        }
        $wcInvestment = $targetWC-$netWC+$wcSold
        $da = $depr+$amort
        $organicInvestment = $capex-$da+$wcInvestment+$pension
        $additionalPaydown = 0d
        if ($id -eq 'B') { $additionalPaydown = $i.BPaydown*$BRepaymentShares[$x] }
        $borrowing = $funding*$organicInvestment-$requiredPaydown-$additionalPaydown
        $jrRate = $juniorReset
        if ($p -lt 4) { $jrRate = $juniorStart }
        if ($p -eq 4) { $jrRate = $juniorStart + ($juniorReset-$juniorStart)*90d/365d }
        $seniorRate = $senior[$id][$x]
        if ($p -gt 1) { $seniorRate += $i.SeniorSpread }
        $interest = ($debt-$sep.Jr)*$seniorRate+$sep.Jr*$jrRate
        $pretax = $ebit-$interest
        $taxFloor = $standaloneTaxFloor
        if ($id -eq 'C' -and $p -gt $salePeriod) { $taxFloor -= 6d }
        $tax = Get-Max $taxFloor ($pretax*$i.CashTax)
        $usable = Get-Min $nolRemaining (Get-Max 0d ($tax-$taxFloor))
        $shield = Get-Min $usable 5d
        $nolRemaining -= $shield
        $tax -= $shield
        $ni = $pretax-$tax
        $otherReinvestment = $pension-$saleProceeds
        $ocf = $ni+$da-$capex-$wcInvestment-$otherReinvestment+$borrowing
        $discount /= 1d + $r
        $pv += $ocf*$discount
        $netWC = $targetWC
        $fixed += $capex-$depr
        $finite -= $amort
        $otherNet += $pension
        if ($divest) {
            $fixed -= $saleTangible
            $finite -= $saleFinite
            $indefinite -= $saleIndefinite
            $goodwill -= $saleGoodwill
            $otherNet -= $bookSold-$saleTangible-$saleFinite-$saleIndefinite-$saleGoodwill-$saleNWC
        }
        $debt += $borrowing
        $eq += $ni + $saleProceeds - $bookSold - $ocf
        $assetsNet = $cash+$netWC+$fixed+$finite+$indefinite+$goodwill+$otherNet
        $diff = $assetsNet-$debt-$eq
        if ($diff -gt 0.00000001d -or $diff -lt -0.00000001d) { throw "Balance difference in $id period ${p}: $diff" }
        # Components sum to net working capital. Gross presentation of equal settlement assets and liabilities runs off.
        $ar = $netWC*$sep.AR/$openingWC
        $stock = $netWC*$sep.Inventory/$openingWC
        $prepaid = $netWC*$sep.OtherCurrent/$openingWC
        $ap = $netWC*$sep.AP/$openingWC
        $accrual = $netWC*$sep.Accrual/$openingWC
        $ebitda = $ebit+$da
        $debtToEbitda = 0d
        $seniorToEbitda = 0d
        if ($ebitda -gt 0d) {
            $debtToEbitda=$debt/$ebitda
            $seniorToEbitda=($debt-$sep.Jr)/$ebitda
        }
        $details.Add([pscustomobject]@{
            ID=$id; P=$p; Revenue=$rev; Growth=$rev/$lastRev-1d; Equip=$revParts[0]; CAD=$revParts[1]
            CTS=$segSales[0]; EDS=$segSales[1]; Implants=$revParts[3]; Aligners=$revParts[4]; OIS=$segSales[2]
            Well=$segSales[3]; CTSEBIT=$segEbit[0]; EDSEBIT=$segEbit[1]; OISEBIT=$segEbit[2]; WellEBIT=$segEbit[3]
            Product=$prodExpense; Selling=$salesExpense; Admin=$gaExpense; Research=$rdExpense
            Corporate=$corp; PensionCost=$corePensionNonService; Transition=$transition; Amort=$amort
            EBIT=$ebit; EBITDA=$ebitda; Margin=$ebit/$rev; NetIncome=$ni; Interest=$interest; Tax=$tax; NOL=$shield
            Depr=$depr; DA=$da; Capex=$capex; WCI=$wcInvestment; Other=$otherReinvestment; OrganicInv=$organicInvestment
            Sale=$saleProceeds; SalePaydown=$requiredPaydown; AdditionalPaydown=$additionalPaydown; Borrowing=$borrowing; OCF=$ocf; Discount=$discount; PV=$ocf*$discount
            Cash=$cash; NWC=$netWC; AR=$ar; Inventory=$stock; Prepaid=$prepaid; AP=$ap; Accrual=$accrual
            PPE=$fixed; Identifiable=$finite+$indefinite; Goodwill=$goodwill; OtherNet=$otherNet
            OpCapital=$assetsNet; Debt=$debt; Equity=$eq; BalanceCheck=$diff; DebtEbitda=$debtToEbitda; SeniorEbitda=$seniorToEbitda
        })
        $lastRev = $rev
    }
    $last = $details[9]
    $g = $i.LongGrowth
    $Rnew = $r
    $terminalRevenue = $last.Revenue*(1d+$g)
    $termEBIT = $terminalRevenue*$last.Margin
    $termInterest = ($debt-$sep.Jr)*($senior[$id][9]+$i.SeniorSpread)+$sep.Jr*$juniorReset
    $termTaxFloor = $standaloneTaxFloor
    if ($id -eq 'C') { $termTaxFloor -= 6d }
    $termTax = Get-Max ($termTaxFloor*(1d+$g)) (($termEBIT-$termInterest)*$i.CashTax)
    $termNI = $termEBIT-$termInterest-$termTax
    $nopat = $termEBIT*(1d-$i.CashTax)
    $reinvest = $g/$Rnew*$nopat
    $termDandA = $last.DA*(1d+$g)
    $termWC = $last.NWC*$g
    $termOther = $pension*(1d+$g)
    $termCapex = $reinvest+$termDandA-$termWC-$termOther
    $termBorrow = $funding*$reinvest
    $termCash = $termNI-$reinvest+$termBorrow
    $termValue = $termCash/($r-$g)
    $termPV = $termValue*$discount
    $raw = ($pv+$termPV+$excess)/$shares
    return [pscustomobject]@{
        ID=$id; Value=(Get-Max 0d $raw); Raw=$raw; Details=$details.ToArray()
        L=$l; Excess=$excess; ExplicitPV=$pv; TerminalPV=$termPV; TerminalValue=$termValue
        TermCash=$termCash; TerminalRevenue=$terminalRevenue; TermEBIT=$termEBIT; TermInterest=$termInterest
        TermNI=$termNI; TermTax=$termTax; NOPAT=$nopat; Reinvestment=$reinvest; R=$Rnew; Growth=$g
        TermDA=$termDandA; TermCapex=$termCapex; TermWC=$termWC; TermOther=$termOther; TermBorrow=$termBorrow
    }
}

function Get-Portfolio([System.Collections.IDictionary]$i, [decimal]$r, [string]$variant='Base') {
    $cases = [ordered]@{}
    $total = 0d
    foreach ($id in $prob.Keys) {
        $case = Get-Case $id $i $r $variant
        $cases[$id] = $case
        $total += $prob[$id]*$case.Value
    }
    return [pscustomobject]@{Cases=$cases; Weighted=$total}
}

function Get-Inputs([bool]$withRevisions) {
    $out = [ordered]@{}
    foreach ($key in $initial.Keys) { $out[$key]=$initial[$key] }
    if ($withRevisions) {
        foreach ($key in $revisions.Keys) { $out[$key]=$revisions[$key] }
    }
    return $out
}
$r = $treasury+$premium
$i = Get-Inputs ($Mode -ne 'Initial' -and $Mode -ne 'Screen')
if ($Assumption) {
    if (!$i.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $i[$Assumption]=$TestValue
}
$base = Get-Portfolio $i $r
'Discount {0}; shares {1}; equity excess {2}; L {3}; weighted {4:N4}' -f $r,$shares,$base.Cases.A.Excess,$base.Cases.A.L,$base.Weighted
foreach ($id in $prob.Keys) {
    $v = $base.Cases[$id]
    '{0} value {1:N4}; raw {2:N4}; explicit PV {3:N2}; terminal PV {4:N2}' -f $id,$v.Value,$v.Raw,$v.ExplicitPV,$v.TerminalPV
}
if ($Mode -eq 'Screen' -or $Mode -eq 'All') {
    $screen = foreach ($key in $ranges.Keys) {
        $control = $i[$key]
        $i[$key] = $ranges[$key][0]
        $low = (Get-Portfolio $i $r).Weighted
        $i[$key] = $ranges[$key][1]
        $high = (Get-Portfolio $i $r).Weighted
        $i[$key] = $control
        $span=Get-Max ($high-$low) ($low-$high)
        [pscustomobject]@{Assumption=$key; Figure=$control; Low=$ranges[$key][0]; High=$ranges[$key][1]; LowValue=$low; HighValue=$high; Span=$span}
    }
    $screen | Sort-Object Span -Descending | Format-Table -AutoSize
}
if ($Mode -eq 'All' -or $Mode -eq 'Base') {
    $down=Get-Portfolio $i ($r-0.01d)
    $up=Get-Portfolio $i ($r+0.01d)
    $no=Get-Portfolio $i $r 'NoDebt'
    $freeze=Get-Portfolio $i $r 'Freeze'
    foreach ($id in $prob.Keys) {
        $v=$base.Cases[$id]
        '{0} sensitivities: {1:N4} | {2:N4} | {3:N4} | {4:N4}' -f $id,
          $down.Cases[$id].Value,$up.Cases[$id].Value,$no.Cases[$id].Value,$freeze.Cases[$id].Value
        '{0} raw sensitivities: {1:N4} | {2:N4} | {3:N4} | {4:N4}' -f $id,
          $down.Cases[$id].Raw,$up.Cases[$id].Raw,$no.Cases[$id].Raw,$freeze.Cases[$id].Raw
        if ($id -ne 'D') {
            $v.Details | Format-Table P,Revenue,EBIT,Margin,Debt,OCF,PV -AutoSize
            $v | Select-Object * -ExcludeProperty Details | Format-List
        } else { $v | Select-Object * -ExcludeProperty Details | Format-List }
    }
    if (!$Assumption) {
        $fileDirectory = $PSScriptRoot
        $base.Cases.A.Details + $base.Cases.B.Details + $base.Cases.C.Details |
            Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $fileDirectory '02-model-annual-schedules.csv')
        $base.Cases.Values | Select-Object * -ExcludeProperty Details |
            Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $fileDirectory '02-model-valuation.csv')
        if ($Mode -eq 'All') {
            $screen | Sort-Object Span -Descending |
                Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $fileDirectory '02-model-assumption-screen.csv')
        }
    }
}
