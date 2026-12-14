param(
    [ValidateSet('Base','Screen','Markdown','Compact')] [string]$Mode = 'Base',
    [string]$Assumption = '',
    [decimal]$Value = 0d
)

$ErrorActionPreference = 'Stop'
$CadPerUsd = 1.4371d
$Treasury = 0.0493d
$EquityPremium = 0.0462d
$DiscountRate = $Treasury + $EquityPremium
$Shares = 435.572041d
$FaceShares = 435.532978d
$OptionCash = 0.039063d * 15.27d / $CadPerUsd
$ThroughValuation = 72d / 92d
$RemainingQuarter = 20d / 92d
$NextCalendarFraction = 345d / 365d
$FirstForecastYear = 2027
$PreFadeIndex = 6
$Opening = @{
    Cash = 859.820d; Debt = 996.952d; Equity = 7233.876d; Plant = 3595.789d; Intangibles = 33.834d
    Receivables = 305.064d; Inventory = 828.516d; Prepaids = 232.815d; Payables = 563.140d
    DeferredSales = 46.959d; ProductReceivables = 288.294d; ProductLoans = 262.684d
    TaxClaims = 555.061d; Investee = 2959.597d; Pension = 72.515d; Lease = 12.092d
    ReclamationAndOtherProvisions = 979.229d
    WestDebt = 0.49d * (4868.338d - 347.857d); CreditPledge = 245.947d
}
$Actual9M = @{
    UVolume = 20.5d; UProduction = 13.6d; FVolume = 8.6d; URevenue = 1888d; FRevenue = 381d
    Revenue = 2278.201d; UCost = 1361d; FCost = 294.550d; DAndA = 203.436d
    EBIT = 314.937d; Capex = 321.505d; Exploration = 27.953d; RD = 36.472d; Administration = 260.139d
    WestRevenue = 0.49d*5360.459d; WestDA = 0.49d*594.854d; WestAdjustedEBITDA=427d
}
$Guide26 = @{
    UVolume = 30d; UProduction = 20d; UPrice = 93.50d; UCost = 68.50d
    FVolume = 13.5d; FRevenue = 630d; FCost = 34.65d; OtherRevenue = 15d
    Capex = 465d; DA = 296d; AdminSbcInclusive = 350d; Exploration = 32.5d; RD = 52.5d
    OtherMargin = 0d; WestRevenueShareUSD = 2550d; WestEBITDAShareUSD = 370d
    WestDAShareUSD = 282.5d; WestCapexShareUSD = 180d
}
$Settings = [ordered]@{
    Growth = 0.0225d; MoatReturn = 0.115d; MinimumCash = 220d
    ClaimRecovery = 145d; ClaimYear = 5d
    ParentTax = 0.269d; ParentTaxBenefit = 47d; ParentDebtCost = 0.055d
    WestDebtCost = 0.082d; WestCashTax = 0.24d
    Renewal = 91d; MineCash = 31d; BoughtDiscount = 5d; OwnedTerminal = 22d
    FuelPrice = 47d; MineCapital = 14d; WorkingCapital = 0.18d; Closure = 20d
    WestCoreMargin = 0.190d; WestFleetSales = 1360d; WestCoreCapex = 0.045d
    GLEVolume = 3.8d; GLECapital = 320d
    CycleVolume = 0.89d; CyclePrice = 0.80d; P1Quote = 70d; MatureCyclePriceDrag = 0.035d
    FuelCash = 21.8d; WestSpend = 8.1d; WestBuildMargin = 0.14d; WestMatureDA = 182d
    ReloadLoss = 0.18d; ImpairmentCost = 5d; ReorgProceeds = 1395d; WestFuelExpansion = 425d
}
$Ranges = [ordered]@{
    Growth=@(0.015d,0.030d); MoatReturn=@(0.100d,0.135d); MinimumCash=@(171d,310d)
    ClaimRecovery=@(0d,386d); ParentTax=@(0.23d,0.29d); ParentTaxBenefit=@(10d,95d)
    ParentDebtCost=@(0.049d,0.068d); WestDebtCost=@(0.070d,0.100d)
    Renewal=@(80d,105d); MineCash=@(27d,43d); BoughtDiscount=@(0d,17d); OwnedTerminal=@(18d,26d)
    FuelPrice=@(36d,58d); MineCapital=@(10.5d,19d); WorkingCapital=@(0.13d,0.24d); Closure=@(12d,32d)
    WestCoreMargin=@(0.165d,0.248d); WestFleetSales=@(650d,2200d); WestCoreCapex=@(0.032d,0.062d)
    GLEVolume=@(2.5d,5d); GLECapital=@(230d,500d)
    CycleVolume=@(0.85d,0.93d); CyclePrice=@(0.75d,0.84d); P1Quote=@(63d,74d); MatureCyclePriceDrag=@(0.020d,0.052d)
    FuelCash=@(19d,25d); WestSpend=@(7d,9.4d); WestBuildMargin=@(0.09d,0.20d); WestMatureDA=@(150d,220d)
    ReloadLoss=@(0.10d,0.31d); ImpairmentCost=@(2d,12d); ReorgProceeds=@(900d,1750d); WestCashTax=@(0.20d,0.29d)
    WestFuelExpansion=@(400d,450d)
}
$Cases = [ordered]@{
    A=@{Name='Contracted Fuel'; P=0.35d; Moat=$true; Anchor5=3096d; Anchor10=3703d; U=@(31,33,34,35,33,33,33,33,33,33); Own=@(21,23,25,25,24,24,25,25,24,22); Blend=@(70,75,83,88,81,85,87,88,89,91); F=@(14,14.2,14.5,14.2,14.6,14.9,15.1,15.2,15.3,15.4)}
    B=@{Name='Funded Fleet'; P=0.25d; Moat=$true; Anchor5=3625d; Anchor10=4562d; U=@(31,33,35,37,36,37,38,38,38,38); Own=@(21,23,25,26,25,26,27,27,27,26); Blend=@(70,76,85,93,88,92,95,96,97,99); F=@(14,14.4,14.9,14.8,15.5,15.8,16.1,16.3,16.5,16.7)}
    C=@{Name='Laser Commercialization'; P=0.08d; Moat=$true; Anchor5=3240d; Anchor10=3916d; U=@(31,33,34,35,34,34,34,34,34,34); Own=@(21,23,25,25,24,24,25,25,24,22); Blend=@(70,75,83,89,83,87,89,90,92,94); F=@(14,14.2,14.5,14.2,14.6,14.9,15.1,15.2,15.3,15.4)}
    D=@{Name='Supply Rebalance'; P=0.20d; Moat=$true; Anchor5=2276d; Anchor10=2650d; U=@(31,32,32,32,29,30,30,30,30,30); Own=@(21,22,23,22,21,22,23,23,22,21); Blend=@(70,72,74,76,65,65,65,66,67,68); F=@(14,14.2,14.3,14.0,14.3,14.5,14.6,14.7,14.8,14.9)}
    E=@{Name='Reload Erosion'; P=0.05d; Moat=$true; Anchor5=3096d; Anchor10=3703d; U=@(31,33,34,35,33,33,33,33,33,33); Own=@(21,23,25,25,24,24,25,25,24,22); Blend=@(70,75,83,88,81,85,87,88,89,91); F=@(14,14.2,14.5,14.2,14.6,14.9,15.1,15.2,15.3,15.4)}
    F=@{Name='Mine Impairment'; P=0.05d; Moat=$false; Anchor5=2384d; Anchor10=2930d; U=@(31,30,28,27,24,24,25,25,25,25); Own=@(21,17,12,11,11,11,11,11,10,9); Blend=@(70,75,83,88,81,85,86,87,88,90); F=@(14,14.1,14.2,14.0,14.4,14.6,14.8,15.0,15.1,15.2)}
}
$Distress = @{P=0.02d; LiquidationCashAndCollections=415d; CanadianPropertyAndInventory=540d; InvesteeStakeSales=440d; SecuredAndPriority=235d; ParentDebt=694d; TradeClaimsAndProduct=330d; ClosureAndResolution=240d; NewMoney=80d}
$Historical = @(
    @{Label='FY23'; Equity=6094.309d; Debt=1784.174d; Cash=566.809d; Claims=209.125d; EBIT=282.861d; EquityIncome=154.462d},
    @{Label='FY24'; Equity=6364.333d; Debt=1281.290d; Cash=600.462d; Claims=209.125d; EBIT=510.114d; EquityIncome=-10.844d},
    @{Label='FY25'; Equity=6903.378d; Debt=996.348d; Cash=1214.463d; Claims=274.778d; EBIT=618.142d; EquityIncome=216.386d},
    @{Label='TTM'; Equity=7233.876d; Debt=996.952d; Cash=859.820d; Claims=555.061d; EBIT=488.278d; EquityIncome=144.683d}
)

function Get-Power([decimal]$Base, [int]$Years) {
    [decimal]$result = 1
    for ($index = 0; $index -lt $Years; $index++) { $result *= $Base }
    return $result
}
if (100d * (Get-Power 0.9d 2) -ne 81d) { throw 'Decimal arithmetic check failed.' }
if ($Assumption) {
    if (-not $Settings.Contains($Assumption)) { throw "Unknown assumption: $Assumption" }
    $Settings[$Assumption] = $Value
}

function Get-QuarterBridge($S) {
    $uSales = ($Guide26.UVolume * $Guide26.UPrice - $Actual9M.URevenue) / $CadPerUsd
    $fSales = ($Guide26.FRevenue - $Actual9M.FRevenue) / $CadPerUsd
    $otherSales = ($Guide26.OtherRevenue - ($Actual9M.Revenue - $Actual9M.URevenue - $Actual9M.FRevenue)) / $CadPerUsd
    $da = ($Guide26.DA - $Actual9M.DAndA) / $CadPerUsd
    $uGross = $uSales - ($Guide26.UVolume * $Guide26.UCost - $Actual9M.UCost) / $CadPerUsd
    $fGross = $fSales - ($Guide26.FVolume * $Guide26.FCost - $Actual9M.FCost) / $CadPerUsd
    $office = (($Guide26.AdminSbcInclusive - $Actual9M.Administration) + ($Guide26.Exploration - $Actual9M.Exploration) + ($Guide26.RD - $Actual9M.RD)) / $CadPerUsd
    $westRevenue = $Guide26.WestRevenueShareUSD - $Actual9M.WestRevenue / $CadPerUsd
    $westEbitda = $Guide26.WestEBITDAShareUSD - $Actual9M.WestAdjustedEBITDA / $CadPerUsd
    $westDA = $Guide26.WestDAShareUSD - $Actual9M.WestDA / $CadPerUsd
    $westInterest = 32d
    $westNI = ($westEbitda-$westDA-$westInterest)*0.90d
    return @{
        UVolume=$Guide26.UVolume-$Actual9M.UVolume; UOwn=$Guide26.UProduction-$Actual9M.UProduction
        FVolume=$Guide26.FVolume-$Actual9M.FVolume; URev=$uSales; FRev=$fSales; OtherRev=$otherSales
        Revenue=$uSales+$fSales+$otherSales; UGross=$uGross; FGross=$fGross
        EBIT=$uGross+$fGross-$office; DA=$da
        Capex=($Guide26.Capex-$Actual9M.Capex)/$CadPerUsd; ReclaimExpense=5d; ReclaimCash=5d
        WestPlants=$westRevenue-85d; WestBuild=85d; WestDA=$westDA; WestEBITDA=$westEbitda
        WestCAPEX=52d; WestInterest=$westInterest; WestNI=$westNI; WestCash=0d
        InkNI=6d; InkCash=0d; GLENI=0d; GLECash=0d
        ParentCoupon=0.0515d; SeasonWC=85d
    }
}

function Get-CalendarInputs([string]$Id, [int]$Index, $S, [decimal]$WestDebt) {
    $case = $Cases[$Id]
    $ownershipFade = @(0d,0d,0.05d,0.10d,0.20d,0.35d,0.50d,0.70d,0.85d,1d)[$Index]
    $volumeCycle = @(1d,1d,0.96d,$S.CycleVolume,0.98d,1d,1d,1d,1d,1d)[$Index]
    $priceCycle = @(1d,0.98d,0.89d,$S.CyclePrice,0.965d,0.99d,1d,1d,1d,1d)[$Index]
    $uraniumVolume = [decimal]$case.U[$Index]*$volumeCycle
    $mineVolume = [decimal]$case.Own[$Index] + ($S.OwnedTerminal-22d)*$ownershipFade
    if ($Id -eq 'F') { $mineVolume = [decimal]$case.Own[$Index] + ($S.OwnedTerminal-22d)*$ownershipFade*0.25d }
    $mineVolume = [math]::Min($uraniumVolume, $mineVolume)
    $tradeVolume = $uraniumVolume-$mineVolume
    $fixedShare = @(0.43d,0.41d,0.37d,0.33d,0.28d,0.25d,0.22d,0.20d,0.20d,0.20d)[$Index]
    $indexedShare = @(0.49d,0.46d,0.44d,0.44d,0.46d,0.46d,0.46d,0.45d,0.45d,0.45d)[$Index]
    $fixedPrice = 62d*(Get-Power 1.023d $Index)
    $priceWeight = @(0d,0.12d,0.25d,0.38d,0.50d,0.65d,0.75d,0.85d,0.94d,1d)[$Index]
    $ordinaryRealization = [decimal]$case.Blend[$Index] + ($S.Renewal-91d)*$priceWeight
    if ($Index -eq 0) { $ordinaryRealization = $S.P1Quote }
    # Recover the renewal offer consistent with research's blended realization anchor.
    # Covered index prices clear four dollars below the renewal offer before a cycle shock.
    $renewalOffer = ($ordinaryRealization-$fixedShare*$fixedPrice+4d*$indexedShare)/(1d-$fixedShare)
    $indexedPrice = ($renewalOffer-4d)*$priceCycle
    $uncoveredPrice = $renewalOffer*$priceCycle
    $realized = $fixedShare*$fixedPrice+$indexedShare*$indexedPrice+(1d-$fixedShare-$indexedShare)*$uncoveredPrice
    # The inventory/renewal cycle also delays taking some contracted deliveries.
    if ($Index -eq 3) { $realized *= 0.94d }
    $cycleNormalization = @(0d,0d,0d,0d,0d,0d,0d,0.33d,0.67d,1d)[$Index]
    $realized *= 1d-$S.MatureCyclePriceDrag*$cycleNormalization
    $uRevenue = $uraniumVolume*$realized
    $primaryCash = @(25d,25.5d,26.5d,29.5d,29.5d,29.5d,30d,31.5d,33d,34d)[$Index]+($S.MineCash-34d)*$ownershipFade
    if ($Id -eq 'F' -and $Index -gt 0) { $primaryCash += $S.ImpairmentCost }
    $boughtPrice = [math]::Max(33d,$ordinaryRealization-$S.BoughtDiscount-(1d-$priceCycle)*$ordinaryRealization*0.52d)
    if ($Id -eq 'F' -and $Index -gt 0) { $boughtPrice += $S.ImpairmentCost }
    $royalty = 3.8d + [math]::Max(0d,($realized-62d)*0.10d)
    $uDa = (48d+$mineVolume*5.5d)*(Get-Power 1.019d $Index)
    $uCashCost = $mineVolume*($primaryCash+$royalty) + $tradeVolume*$boughtPrice + $uraniumVolume*1.4d + 23d
    if ($Index -eq 3) { $uCashCost += 21d }
    $uGross = $uRevenue-$uCashCost-$uDa
    $fVolume = [decimal]$case.F[$Index]
    $fPrice = @(34d,35.5d,37d,37d,39.8d,41.5d,43d,44.5d,46d,47d)[$Index] + ($S.FuelPrice-47d)*$priceWeight
    if ($Id -eq 'B') { $fPrice += 0.8d*$Index }
    if ($Id -eq 'D') { $fPrice -= 0.65d*$Index }
    $fuelRev = $fVolume*$fPrice
    $fuelDa = 22d*(Get-Power 1.026d $Index)
    $fuelCashCost = $fVolume * ($S.FuelCash*(Get-Power 1.028d $Index)) + 14d
    $fuelGross = $fuelRev-$fuelCashCost-$fuelDa
    $otherRevenue = 12d*(Get-Power 1.0225d $Index)
    $revenue = $uRevenue+$fuelRev+$otherRevenue
    $office = (165d+50d+31d+25d)*(Get-Power 1.02d $Index)
    $reclaimCash = $S.Closure*(Get-Power 1.0225d $Index)
    $closureAccrual = $reclaimCash-2d
    if ($Id -eq 'F') {
        $reclaimCash += @(0,10,35,55,48,35,20,10,5,0)[$Index]
        $office += @(0,8,15,20,12,7,0,0,0,0)[$Index]
    }
    $ebit = $uGross+$fuelGross-$office-$closureAccrual
    $da = $uDa+$fuelDa+5d
    $projectMineCapex = @(75d,88d,80d,70d,64d,58d,49d,36d,22d,10d)[$Index]
    if ($Id -eq 'D') { $projectMineCapex *= 0.55d }
    if ($Id -eq 'B') { $projectMineCapex += 32d }
    if ($Id -eq 'F') { $projectMineCapex = @(75d,85d,92d,60d,35d,26d,20d,16d,12d,10d)[$Index] }
    $capex = $mineVolume*($S.MineCapital-3d*(1d-$ownershipFade)) + $projectMineCapex + 45d*(Get-Power 1.023d $Index)+8d
    if ($Index -eq 0) { $capex += 22d }
    $wcRatio = $S.WorkingCapital + @(0d,0d,0.025d,0.046d,0.023d,0.015d,0.010d,0.005d,0.001d,0d)[$Index]
    if ($Id -eq 'F') { $wcRatio += 0.035d }
    $westUnits = @(266,269,273,276,280,283,286,289,292,295)[$Index]
    $westSpend = $S.WestSpend*(Get-Power 1.023d $Index)
    $plantRevenue = $westUnits*$westSpend
    $plantMargin = $S.WestCoreMargin - @(0.023d,0.018d,0.013d,0.008d,0.005d,0.002d,0d,0d,0d,0d)[$Index]
    if ($Id -eq 'E') {
        $plantRevenue *= 1d-@(0d,0.01d,0.04d,0.09d,0.14d,0.17d,0.18d,0.18d,0.18d,0.18d)[$Index]*$S.ReloadLoss/0.18d
        $plantMargin -= @(0d,0.005d,0.010d,0.019d,0.028d,0.035d,0.04d,0.041d,0.041d,0.041d)[$Index]
    }
    $otherBuild = @(390d,420d,480d,540d,575d,600d,615d,625d,640d,655d)[$Index]
    $fleetRevenue = 0d
    $sponsor = 0d
    if ($Id -eq 'B') {
        $fleetRevenue = @(0d,30d,140d,320d,610d,980d,1250d,1300d,1330d,1360d)[$Index]*$S.WestFleetSales/1360d
        $sponsor = @(0d,10d,55d,105d,90d,40d,0d,0d,0d,0d)[$Index]*$S.WestFleetSales/1360d
    }
    $buildRevenue = $otherBuild+$fleetRevenue
    $buildMargin = @(0.09d,0.10d,0.105d,0.11d,0.12d,0.125d,0.13d,0.135d,0.138d,0.14d)[$Index] + ($S.WestBuildMargin-0.14d)*$ownershipFade
    $westEBITDA = $plantRevenue*$plantMargin+$buildRevenue*$buildMargin
    $westDA = @(280d,271d,258d,243d,226d,210d,193d,181d,180d,182d)[$Index]+0.047d*$fleetRevenue+($S.WestMatureDA-182d)*$ownershipFade
    $westCapex = $plantRevenue*$S.WestCoreCapex + $otherBuild*0.10d + 0.095d*$fleetRevenue
    $westCapex += @(82d,111d,125d,107d,0d,0d,0d,0d,0d,0d)[$Index]*$S.WestFuelExpansion/425d
    $westWC = 0.035d*$plantRevenue+0.095d*$buildRevenue
    $westBorrow = 0d
    $westInterest = $S.WestDebtCost*$WestDebt
    $westPretax = $westEBITDA-$westDA-$westInterest
    $westNI = $westPretax-$S.WestCashTax*[math]::Max(0d,$westPretax)
    $inkVolume = @(4.2d,4.3d,4.4d,4.4d,4.4d,4.4d,4.5d,4.5d,4.5d,4.5d)[$Index]
    # Inkai's realized price is regulated at spot less five percent.
    $inkPrice = 0.95d*[math]::Max(28d,$uncoveredPrice-6d)
    $inkNI = $inkVolume*[math]::Max(8d,($inkPrice-27d))*0.54d*(1d-0.23d)
    $inkCash = $inkNI*0.89d
    if ($Index -eq 0) { $inkCash=112d }
    $gleNI = 0d; $gleCash = 0d
    if ($Id -eq 'C') {
        $gleIncomeVolume = @(0d,0d,0d,0d,0d,0.25d,0.52d,0.72d,0.88d,1d)[$Index]*$S.GLEVolume
        $gleNI = 0.49d*$gleIncomeVolume*($realized-49d)*(1d-0.24d)
        $gleSpend = @(0d,0.02d,0.08d,0.18d,0.24d,0.26d,0.15d,0.07d,0d,0d)[$Index]*$S.GLECapital
        $gleCash = $gleNI*0.88d-$gleSpend
    }
    return @{
        UVolume=$uraniumVolume; UOwn=$mineVolume; FVolume=$fVolume; URev=$uRevenue; FRev=$fuelRev; OtherRev=$otherRevenue
        UGross=$uGross; FGross=$fuelGross; Revenue=$revenue; EBIT=$ebit; DA=$da; Capex=$capex
        ReclaimExpense=$closureAccrual; ReclaimCash=$reclaimCash; WC=$revenue*$wcRatio
        WestPlants=$plantRevenue; WestBuild=$buildRevenue; WestDA=$westDA; WestEBITDA=$westEBITDA
        WestCAPEX=$westCapex; WestWC=$westWC; WestInterest=$westInterest; WestNI=$westNI
        WestSponsor=$sponsor; WestBorrow=$westBorrow; InkNI=$inkNI; InkCash=$inkCash
        GLENI=$gleNI; GLECash=$gleCash
    }
}

function Get-OpeningLedger($S, $Quarter) {
    $minCash = $S.MinimumCash
    $baseDebt = $Opening.Debt/$CadPerUsd
    $baseEquity = $Opening.Equity/$CadPerUsd
    $baseCash = $Opening.Cash/$CadPerUsd
    $claims = $Opening.TaxClaims/$CadPerUsd
    $operatingExcess = $baseCash-$minCash
    $ic = $baseDebt+$baseEquity-$claims-$operatingExcess
    $lendingShare = $baseDebt/$ic
    $baseWC = ($Opening.Receivables+$Opening.Inventory+$Opening.Prepaids+$Opening.ProductReceivables-$Opening.Payables-$Opening.DeferredSales-$Opening.ProductLoans)/$CadPerUsd
    $basePlant = ($Opening.Plant+$Opening.Intangibles)/$CadPerUsd
    $baseInvestees = $Opening.Investee/$CadPerUsd
    $other = $ic-$baseWC-$basePlant-$baseInvestees-$minCash
    $q4Interest = $baseDebt*$Quarter.ParentCoupon/4d
    $q4CorePretax = $Quarter.EBIT-$q4Interest
    $q4Tax = [math]::Max(0d,$q4CorePretax)*$S.ParentTax
    $quarterInvestee = $Quarter.WestNI+$Quarter.InkNI
    $quarterRetained = $quarterInvestee-$Quarter.WestCash-$Quarter.InkCash
    $q4CoreNI = $q4CorePretax-$q4Tax+$quarterInvestee
    $q4Investment = $Quarter.Capex-$Quarter.DA-$Quarter.SeasonWC+$quarterRetained
    # The financed forecasting policy starts on the valuation date.
    $pastCF = ($q4CoreNI-$q4Investment)*$ThroughValuation
    $dividend = $FaceShares*0.24d/$CadPerUsd
    $valuationCashExcess = $operatingExcess+$pastCF-$dividend+$OptionCash
    return @{
        L=$lendingShare; InitialIC=$ic; InitialWC=$baseWC; MinCash=$minCash
        ReportedCash=$baseCash; PastCF=$pastCF; Dividend=$dividend; Excess=$valuationCashExcess
        Debt=$baseDebt; PPE=$basePlant+($Quarter.Capex-$Quarter.DA)*$ThroughValuation
        IW=$baseInvestees+$quarterRetained*$ThroughValuation; NOAOther=$other
        WC=$baseWC-$Quarter.SeasonWC*$ThroughValuation
        Q4Tax=$q4Tax; Q4Interest=$q4Interest
        WestDebt=$Opening.WestDebt/$CadPerUsd; OpeningWestWC=110d
    }
}

function Get-Period($InputCalendar, $PriorCalendar, $Quarter, [int]$Index) {
    $period = @{}
    foreach ($field in $InputCalendar.Keys) { $period[$field] = $InputCalendar[$field] }
    if ($Index -eq 0) {
        foreach ($field in $Quarter.Keys) {
            if ($period.ContainsKey($field)) {
                $period[$field] = $InputCalendar[$field]*$NextCalendarFraction+$Quarter[$field]*$RemainingQuarter
            }
        }
    } else {
        $year = $FirstForecastYear+$Index
        $daysInYear = ([datetime]::new($year+1,1,1)-[datetime]::new($year,1,1)).Days
        $daysInPriorYear = ([datetime]::new($year,1,1)-[datetime]::new($year-1,1,1)).Days
        $currentWeight = ([decimal]$daysInYear-20d)/[decimal]$daysInYear
        $priorWeight = 20d/[decimal]$daysInPriorYear
        foreach ($field in $InputCalendar.Keys) {
            if ($field -in @('WC','WestWC')) {
                $period[$field] = $InputCalendar[$field]*$currentWeight+$PriorCalendar[$field]*(1d-$currentWeight)
            } else {
                $period[$field] = $InputCalendar[$field]*$currentWeight+$PriorCalendar[$field]*$priorWeight
            }
        }
    }
    return $period
}

function Get-CaseValue([string]$Id, $S, [decimal]$Rate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $quarter = Get-QuarterBridge $S
    $initial = Get-OpeningLedger $S $quarter
    $debt = $initial.Debt
    $minCash = $initial.MinCash
    $plant = $initial.PPE
    $investees = $initial.IW
    $wc = $initial.WC
    $otherNOA = $initial.NOAOther
    $westWC = $initial.OpeningWestWC
    $westDebt = $initial.WestDebt
    $bookCommon = $plant+$investees+$wc+$otherNOA+$minCash-$debt
    $taxCredits = $S.ParentTaxBenefit
    $discountFactor = 1d
    $lending = $initial.L
    if ($NoBorrow) { $lending=0d }
    $pastGovDistributions = 0d
    $pv = 0d
    $last = $null
    $preFade = $null
    $priorCalendar = $null
    $rows = @(
        for ($index=0; $index -lt 10; $index++) {
            $calendar = Get-CalendarInputs $Id $index $S $westDebt
            $period = Get-Period $calendar $priorCalendar $quarter $index
            $priorCalendar = $calendar
            $westSales = $period.WestPlants+$period.WestBuild
            if ($HoldRatios -and $index -gt $PreFadeIndex) {
                $period.EBIT = $period.Revenue*$preFade.Margin
                $period.Capex = $period.Revenue*$preFade.CapRatio
                $period.DA = $period.Revenue*$preFade.DARatio
                $period.WC = $period.Revenue*$preFade.WCRatio
                $period.WestDA = $westSales*$preFade.WestDARatio
                $period.WestCAPEX = $westSales*$preFade.WestCapRatio
                $period.WestWC = $westSales*$preFade.WestWCRatio
                $period.WestEBITDA = $westSales*$preFade.WestMargin+$period.WestDA
                $westPreTax = $period.WestEBITDA-$period.WestDA-$period.WestInterest
                $period.WestNI = $westPreTax-[math]::Max(0d,$westPreTax)*$S.WestCashTax
            }
            $westDeltaWC = $period.WestWC-$westWC
            $westCash = $period.WestNI+$period.WestDA-$period.WestCAPEX-$westDeltaWC-$period.WestSponsor+$period.WestBorrow
            if ($index -eq 0) {
                # Cap the first distribution at the ordinary payment precedent and fund scheduled capital first.
                $westCash = [math]::Min(55d,$westCash)
            }
            $westAvailable = $westCash
            $gov = 0d
            if ($Id -eq 'B' -and $westCash -gt 0d) {
                $oldAbove = [math]::Max(0d,$pastGovDistributions-17500d)
                $pastGovDistributions += $westCash/0.49d
                if ($index -ge 3) {
                    $gov = ([math]::Max(0d,$pastGovDistributions-17500d)-$oldAbove)*0.20d*0.49d
                    $westCash -= $gov
                }
            }
            $westWC = $period.WestWC
            $westDebt += $period.WestBorrow
            $investeeNI = $period.WestNI+$period.InkNI+$period.GLENI
            $investeeCash = $westCash+$period.InkCash+$period.GLECash
            $invRetained = $investeeNI-$investeeCash
            $nextWC = $period.WC
            $wcInvestment = $nextWC-$wc
            $reclaimGap = $period.ReclaimCash-$period.ReclaimExpense
            $otherInvestment = $invRetained+$reclaimGap
            $investment = $period.Capex-$period.DA+$wcInvestment+$otherInvestment
            $couponAdjustment = $S.ParentDebtCost-0.055d
            $coupon = @(0.048d,0.051d,0.0525d,0.0535d,0.054d,0.0545d,0.055d,0.055d,0.055d,0.055d)[$index]+$couponAdjustment
            if ($Id -eq 'F' -and $index -ge 1) { $coupon += 0.006d }
            $interest = $debt*$coupon
            $coreTaxBase = $period.EBIT-$interest
            $grossTax = [math]::Max(0d,$coreTaxBase)*$S.ParentTax
            if ($coreTaxBase -lt 0d) { $taxCredits += -0.45d*$coreTaxBase*$S.ParentTax }
            $taxCreditUsed = [math]::Min([math]::Min($taxCredits,$grossTax),18d)
            $taxCredits -= $taxCreditUsed
            $tax = $grossTax-$taxCreditUsed
            $netIncome = $coreTaxBase-$tax+$investeeNI
            $newBorrowing = $lending*$investment
            $fcfe = $netIncome-$investment+$newBorrowing
            $debt += $newBorrowing
            $plant += $period.Capex-$period.DA
            $investees += $invRetained
            $otherNOA += $reclaimGap
            $wc = $nextWC
            $bookCommon += $netIncome-$fcfe
            $balance = $plant+$investees+$otherNOA+$wc+$minCash-$debt-$bookCommon
            if ([math]::Abs($balance) -gt 0.0000001d) { throw "Operating balance sheet failed for $Id, period $index." }
            $discountFactor *= 1d/(1d+$Rate)
            $pv += $fcfe*$discountFactor
            $last = [pscustomobject]@{
                P=$index+1; EndYear=$FirstForecastYear+$index
                UVol=$period.UVolume; Own=$period.UOwn; UPrice=$period.URev/$period.UVolume; URevenue=$period.URev; UGross=$period.UGross
                FuelVol=$period.FVolume; FPrice=$period.FRev/$period.FVolume; FuelRevenue=$period.FRev; FGross=$period.FGross
                OtherSales=$period.OtherRev; Revenue=$period.Revenue; EBIT=$period.EBIT; Margin=$period.EBIT/$period.Revenue
                WestPlants=$period.WestPlants; WestBuild=$period.WestBuild; WestEBIT=$period.WestEBITDA-$period.WestDA; WestNI=$period.WestNI
                WestCapex=$period.WestCAPEX; WestDA=$period.WestDA; WestWC=$westDeltaWC; WestCash=$westCash; WestAvailable=$westAvailable
                WestInterest=$period.WestInterest; WestProjectEquity=$period.WestSponsor
                InkNI=$period.InkNI; InkCash=$period.InkCash; GLENI=$period.GLENI; GLECash=$period.GLECash
                Interest=$interest; Tax=$tax; TaxCredits=$taxCreditUsed; NetIncome=$netIncome; DA=$period.DA; Capex=$period.Capex
                DeltaWC=$wcInvestment; OtherReinvestment=$otherInvestment; Borrow=$newBorrowing; FCFE=$fcfe; PVCash=$fcfe*$discountFactor
                PPE=$plant; Investees=$investees; WC=$wc; OtherNOA=$otherNOA; MinCash=$minCash; Debt=$debt; Book=$bookCommon; Check=$balance
                CapRatio=$period.Capex/$period.Revenue; DARatio=$period.DA/$period.Revenue; WCRatio=$period.WC/$period.Revenue
                WestMargin=($period.WestEBITDA-$period.WestDA)/$westSales; WestDARatio=$period.WestDA/$westSales
                WestCapRatio=$period.WestCAPEX/$westSales; WestWCRatio=$period.WestWC/$westSales
                Coupon=$coupon; InvesteeNI=$investeeNI; Reclaim=$period.ReclaimCash; Gov=$gov
            }
            if ($index -eq $PreFadeIndex) { $preFade=$last }
            $last
        }
    )
    $growth = $S.Growth
    $roc = $Rate
    if ($Cases[$Id].Moat) { $roc = $S.MoatReturn }
    if ($growth -ge $Rate -or $roc -le 0d) { throw 'Terminal assumptions are invalid.' }
    $terminalRevenue = $last.Revenue*(1d+$growth)
    $termCoreEBIT = $last.EBIT*(1d+$growth)
    $termWestPretax = $last.WestEBIT*(1d+$growth)-$last.WestInterest
    $termWestIncome = $termWestPretax-[math]::Max(0d,$termWestPretax)*$S.WestCashTax
    $termInvesteeIncome = $termWestIncome+($last.InkNI+$last.GLENI)*(1d+$growth)
    $termNopat = $termCoreEBIT*(1d-$S.ParentTax)+$termInvesteeIncome
    $termNI = ($termCoreEBIT-$last.Debt*$last.Coupon)*(1d-$S.ParentTax)+$termInvesteeIncome
    $govDelay = 0
    $termGov = 0d
    if ($Id -eq 'B' -and $last.WestAvailable -gt 0d) {
        $qualified = $pastGovDistributions
        $firstDistribution = $last.WestAvailable*(1d+$growth)/0.49d
        $grossDistribution = $firstDistribution
        while ($qualified+$grossDistribution -lt 17500d -and $govDelay -lt 200) {
            $qualified += $grossDistribution
            $govDelay++
            $grossDistribution *= 1d+$growth
        }
        $growthDiscountRatio = (1d+$growth)/(1d+$Rate)
        $fullPaymentEquivalent = $firstDistribution*(Get-Power $growthDiscountRatio ($govDelay+1))
        $crossingYearPayment = $grossDistribution-[math]::Max(0d,17500d-$qualified)
        $crossingPaymentEquivalent = ($Rate-$growth)*$crossingYearPayment/(Get-Power (1d+$Rate) ($govDelay+1))
        $termGov = 0.20d*0.49d*($fullPaymentEquivalent+$crossingPaymentEquivalent)
        $termNI -= $termGov
    }
    $termInvestment = $growth/$roc*$termNopat
    $termBorrow = $lending*$termInvestment
    $termFCFE = $termNI-$termInvestment+$termBorrow
    $termValue = $termFCFE/($Rate-$growth)
    $pvTerminal = $termValue*$discountFactor
    $pvTaxClaim = $S.ClaimRecovery/(Get-Power (1d+$Rate) ([int]$S.ClaimYear))
    $equity = $pv+$pvTerminal+$initial.Excess+$pvTaxClaim
    return [pscustomobject]@{
        ID=$Id; P=$Cases[$Id].P; Name=$Cases[$Id].Name; Rows=$rows; Initial=$initial; Quarter=$quarter
        PVExplicit=$pv; PVTerminal=$pvTerminal; TaxClaim=$pvTaxClaim; Value=$equity/$Shares
        Floor=[math]::Max(0d,$equity/$Shares); R=$roc; ReinvestRate=$growth/$roc; TerminalValue=$termValue
        TerminalRevenue=$terminalRevenue; TerminalNOPAT=$termNopat; TerminalNI=$termNI; TerminalInvestment=$termInvestment
        TerminalDebtFunding=$termBorrow; TerminalFCFE=$termFCFE; GovernmentDelay=$govDelay; GovernmentEquivalent=$termGov
        Gap5=$rows[4].Revenue/$Cases[$Id].Anchor5-1d; Gap10=$rows[9].Revenue/$Cases[$Id].Anchor10-1d
    }
}

function Get-Distress([decimal]$Rate, $S) {
    $assetProceeds = $Distress.LiquidationCashAndCollections+$Distress.CanadianPropertyAndInventory+$Distress.InvesteeStakeSales+($S.ReorgProceeds-1395d)
    $priorityClaims = $Distress.SecuredAndPriority+$Distress.ParentDebt+$Distress.TradeClaimsAndProduct+$Distress.ClosureAndResolution+$Distress.NewMoney
    $residual = ($assetProceeds-$priorityClaims)/(Get-Power (1d+$Rate) 4)/$Shares
    return [pscustomobject]@{ID='G'; Name='Parent Restructuring'; P=$Distress.P; Value=$residual; Floor=[math]::Max(0d,$residual); Proceeds=$assetProceeds; Claims=$priorityClaims}
}

function Get-Portfolio($S, [decimal]$Rate, [bool]$NoBorrow=$false, [bool]$HoldRatios=$false) {
    $results = @(foreach ($id in $Cases.Keys) { Get-CaseValue $id $S $Rate $NoBorrow $HoldRatios })
    $results += Get-Distress $Rate $S
    $weighted = 0d
    $probability = 0d
    foreach ($row in $results) {
        $weighted += $row.P*$row.Floor
        $probability += $row.P
    }
    if ($probability -ne 1d) { throw 'Probabilities do not total one.' }
    return @{Outcomes=$results; Weighted=$weighted}
}

function Add-MdRow($Lines, $Fields) {
    $Lines.Add('| '+($Fields -join ' | ')+' |')
}
function Format-Amounts($Values, [string]$Format='N1') {
    foreach ($n in $Values) { $n.ToString($Format,[cultureinfo]::InvariantCulture) }
}

$base = Get-Portfolio $Settings $DiscountRate
if ($Mode -eq 'Screen') {
    $screens = @(foreach ($key in $Ranges.Keys) {
        $atLow = @{}; foreach ($item in $Settings.Keys) { $atLow[$item] = $Settings[$item] }
        $atHigh = @{}; foreach ($item in $Settings.Keys) { $atHigh[$item] = $Settings[$item] }
        $atLow[$key] = $Ranges[$key][0]
        $atHigh[$key] = $Ranges[$key][1]
        $lowResult = (Get-Portfolio $atLow $DiscountRate).Weighted
        $highResult = (Get-Portfolio $atHigh $DiscountRate).Weighted
        [pscustomobject]@{Key=$key; Base=$Settings[$key]; Low=$atLow[$key]; High=$atHigh[$key]; LowValue=$lowResult; HighValue=$highResult; Span=[math]::Abs($lowResult-$highResult)}
    })
    $screens | Sort-Object Span -Descending | ForEach-Object {
        '{0} | {1} | {2} | {3} | {4:N4} | {5:N4} | {6:N4}' -f $_.Key,$_.Base,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Span
    }
    return
}

$openingResult = $base.Outcomes[0].Initial
$q4 = $base.Outcomes[0].Quarter
Write-Output ('r={0}; shares={1}; opening IC={2:N3}; L={3:N8}; excess={4:N3}; weighted={5:N4}' -f $DiscountRate,$Shares,$openingResult.InitialIC,$openingResult.L,$openingResult.Excess,$base.Weighted)
Write-Output ('Stub: Sep cash {0:N3}, retained to date {1:N3}, excess reserve {2:N3}, ex-dividend {3:N3}, cash from options {4:N3}' -f $openingResult.ReportedCash,$openingResult.PastCF,$openingResult.MinCash,$openingResult.Dividend,$OptionCash)
Write-Output ('Q4: UVol {0:N2}, URev {1:N2}, FVol {2:N2}, FRev {3:N2}, total {4:N2}, EBIT {5:N2}, DA {6:N2}, capex {7:N2}, WC release {8:N2}, W revenue {9:N2}' -f $q4.UVolume,$q4.URev,$q4.FVolume,$q4.FRev,$q4.Revenue,$q4.EBIT,$q4.DA,$q4.Capex,$q4.SeasonWC,($q4.WestPlants+$q4.WestBuild))
$priorCapital = 0d
foreach ($year in $Historical) {
    $capital = $year.Equity+$year.Debt-$year.Cash-$year.Claims+$Settings.MinimumCash*$CadPerUsd
    $operatingReturn = ($year.EBIT*(1d-$Settings.ParentTax)+$year.EquityIncome)
    if ($priorCapital -gt 0d) {
        Write-Output ('{0} historical ROIC proxy: {1:P2}; ending IC {2:N1} USDm.' -f $year.Label,($operatingReturn/(($priorCapital+$capital)/2d)),($capital/$CadPerUsd))
    }
    $priorCapital = $capital
}
foreach ($outcome in $base.Outcomes) {
    if ($outcome.ID -eq 'G') {
        Write-Output ('G | proceeds {0:N2} | claims {1:N2} | raw {2:N4} | floor {3:N4}' -f $outcome.Proceeds,$outcome.Claims,$outcome.Value,$outcome.Floor)
        continue
    }
    Write-Output ('{0} | equity {1:N4} | PV cf {2:N2} | PV tv {3:N2} | terminal {4:N2} | gaps {5:P1} {6:P1} | p10 margin {7:P2} | p10 growth {8:P2} | p7 {9:P2}' -f $outcome.ID,$outcome.Floor,$outcome.PVExplicit,$outcome.PVTerminal,$outcome.TerminalValue,$outcome.Gap5,$outcome.Gap10,$outcome.Rows[9].Margin,($outcome.Rows[9].Revenue/$outcome.Rows[8].Revenue-1d),$outcome.Rows[6].Margin)
}
if ($Mode -eq 'Base') { return }

$lowRate = Get-Portfolio $Settings ($DiscountRate-0.01d)
$highRate = Get-Portfolio $Settings ($DiscountRate+0.01d)
$noDebt = Get-Portfolio $Settings $DiscountRate $true
$noFade = Get-Portfolio $Settings $DiscountRate $false $true
$lines = New-Object 'System.Collections.Generic.List[string]'
foreach ($outcome in $base.Outcomes) {
    if ($outcome.ID -eq 'G') { continue }
    $lines.Add('### '+$outcome.ID+' · '+$outcome.Name)
    $lines.Add('')
    if ($Mode -eq 'Compact') {
        $lines.Add('| P | U sold/mine/price | U rev/gross | Fuel vol/price | Fuel rev/gross | W plant/build/EBIT/cash | Sales/EBIT/margin % | Interest/tax/NI | D&A/capex/ΔWC/other | ΔDebt/FCFE/PV |')
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $outcome.Rows) {
            $cells = @(
                $row.P
                (@(Format-Amounts @($row.UVol,$row.Own,$row.UPrice)) -join '/')
                (@(Format-Amounts @($row.URevenue,$row.UGross) 'N0') -join '/')
                (@(Format-Amounts @($row.FuelVol,$row.FPrice)) -join '/')
                (@(Format-Amounts @($row.FuelRevenue,$row.FGross) 'N0') -join '/')
                (@(Format-Amounts @($row.WestPlants,$row.WestBuild,$row.WestEBIT,$row.WestCash) 'N0') -join '/')
                ((@(Format-Amounts @($row.Revenue,$row.EBIT) 'N0')+@(Format-Amounts @(100d*$row.Margin))) -join '/')
                (@(Format-Amounts @($row.Interest,$row.Tax,$row.NetIncome) 'N0') -join '/')
                (@(Format-Amounts @($row.DA,$row.Capex,$row.DeltaWC,$row.OtherReinvestment) 'N0') -join '/')
                (@(Format-Amounts @($row.Borrow,$row.FCFE,$row.PVCash) 'N0') -join '/')
            )
            Add-MdRow $lines $cells
        }
        $lines.Add('')
        $lines.Add('| P | PPE/investees/WC | Other/op. cash | Debt/book equity | West NI/D&A/capex/ΔWC/equity | Inkai NI/cash | GLE NI/cash |')
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $outcome.Rows) {
            $cells = @(
                $row.P
                (@(Format-Amounts @($row.PPE,$row.Investees,$row.WC) 'N0') -join '/')
                (@(Format-Amounts @($row.OtherNOA,$row.MinCash) 'N0') -join '/')
                (@(Format-Amounts @($row.Debt,$row.Book) 'N0') -join '/')
                (@(Format-Amounts @($row.WestNI,$row.WestDA,$row.WestCapex,$row.WestWC,$row.WestProjectEquity) 'N0') -join '/')
                (@(Format-Amounts @($row.InkNI,$row.InkCash) 'N0') -join '/')
                (@(Format-Amounts @($row.GLENI,$row.GLECash) 'N0') -join '/')
            )
            Add-MdRow $lines $cells
        }
        $lines.Add('')
    } else {
    $lines.Add('| P | U Mlb | Owned Mlb | U $/lb | U sales | U gross | Fuel m kgU | Fuel $/kgU | Fuel sales | Fuel gross | Revenue | EBIT | Margin % |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $outcome.Rows) {
        Add-MdRow $lines (@($row.P)+@(Format-Amounts @($row.UVol,$row.Own,$row.UPrice,$row.URevenue,$row.UGross,$row.FuelVol,$row.FPrice,$row.FuelRevenue,$row.FGross,$row.Revenue,$row.EBIT,100d*$row.Margin)))
    }
    $lines.Add('')
    $lines.Add('| P | W plants | W build | W EBIT | W NI | W D&A | W capex | W ΔWC | W sponsor | W cash | Inkai NI/cash | GLE NI/cash |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $outcome.Rows) {
        $ink = @(Format-Amounts @($row.InkNI,$row.InkCash)) -join '/'
        $gle = @(Format-Amounts @($row.GLENI,$row.GLECash)) -join '/'
        Add-MdRow $lines (@($row.P)+@(Format-Amounts @($row.WestPlants,$row.WestBuild,$row.WestEBIT,$row.WestNI,$row.WestDA,$row.WestCapex,$row.WestWC,$row.WestProjectEquity,$row.WestCash))+@($ink,$gle))
    }
    $lines.Add('')
    $lines.Add('| P | Interest | Tax | NI common | D&A | Capex | ΔWC | Other invest. | ΔDebt | FCFE | PV |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $outcome.Rows) {
        Add-MdRow $lines (@($row.P)+@(Format-Amounts @($row.Interest,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.DeltaWC,$row.OtherReinvestment,$row.Borrow,$row.FCFE,$row.PVCash)))
    }
    $lines.Add('')
    $lines.Add('| P | PPE and intangibles | Investee capital | Operating WC | Other net assets | Operating cash | Debt | Book equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $outcome.Rows) {
        Add-MdRow $lines (@($row.P)+@(Format-Amounts @($row.PPE,$row.Investees,$row.WC,$row.OtherNOA,$row.MinCash,$row.Debt,$row.Book)))
    }
    $lines.Add('')
    }
    $lines.Add(('Terminal revenue {0:N1}, NOPAT {1:N1}, net income {2:N1}, net investment {3:N1}, borrowing {4:N1}, FCFE {5:N1}, PV explicit {6:N1}, PV terminal {7:N1}, recovery PV {8:N1}, raw value/share {9:N4}, floored {10:N4}.' -f $outcome.TerminalRevenue,$outcome.TerminalNOPAT,$outcome.TerminalNI,$outcome.TerminalInvestment,$outcome.TerminalDebtFunding,$outcome.TerminalFCFE,$outcome.PVExplicit,$outcome.PVTerminal,$outcome.TaxClaim,$outcome.Value,$outcome.Floor))
    if ($outcome.ID -eq 'B') {
        $lines.Add(('Terminal government interest equivalent {0:N1}, deferred {1} years.' -f $outcome.GovernmentEquivalent,$outcome.GovernmentDelay))
    }
    $lines.Add('')
}
$lines.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |')
$lines.Add('|---|---:|---:|---:|---:|')
for ($i=0; $i -lt $base.Outcomes.Count; $i++) {
    Add-MdRow $lines (@($base.Outcomes[$i].ID)+@(Format-Amounts @($lowRate.Outcomes[$i].Floor,$highRate.Outcomes[$i].Floor,$noDebt.Outcomes[$i].Floor,$noFade.Outcomes[$i].Floor) 'N4'))
}
Add-MdRow $lines (@('Weighted')+@(Format-Amounts @($lowRate.Weighted,$highRate.Weighted,$noDebt.Weighted,$noFade.Weighted) 'N4'))
$lines.Add('')
$lines.Add('| ID | Name | Probability | Per-share value |')
$lines.Add('|---|---|---:|---:|')
foreach ($outcome in $base.Outcomes) {
    Add-MdRow $lines @($outcome.ID,$outcome.Name,$outcome.P.ToString('N2'),$outcome.Floor.ToString('N4'))
}
Add-MdRow $lines @('','Weighted','1.00',$base.Weighted.ToString('N4'))
$lines
