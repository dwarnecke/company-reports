# Nebius stage 03. Dollar amounts in USD billions, shares in millions; MW and USD million/MW.
$ErrorActionPreference = 'Stop'
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$shares = 326.197152
[decimal]$taxRate = 0.24
[decimal]$taxLeakage = 0.003
[decimal]$initialNol = 0.45
[decimal]$nolUseLimit = 0.50
[decimal]$nolCreationShare = 0.40
[decimal]$maxNol = 1.50
[decimal]$minimumCash = 1.50
[decimal]$restrictedCash = 1.2155
[decimal]$cashSep = 7.4256
[decimal]$totalAssetsSep = 38.7441
[decimal]$totalLiabilitiesSep = 26.4449
[decimal]$bookDebtSep = 14.1908
[decimal]$contractDebtSep = 16.5060
[decimal]$availablePrivateInvestments = 1.6039
[decimal]$safeClaim = 0.1771
[decimal]$minorityClaim = 0.0010
[decimal]$plantIntangiblesSep = 19.3419d + 0.0819d + 0.6057d
[decimal]$netLeases = 2.1343d - 1.8815d
[decimal]$developerCapitalSep = 0.3486
[decimal]$deferredSep = 9.4092

# Shared pro forma for October and November 2026. Actual November balances were unavailable.
[decimal]$fy26Sales = 3.0
[decimal]$nineMonthSales = 1.9621
[decimal]$fy26Capex = 27.0
[decimal]$nineMonthCapex = 15.4307
[decimal]$decemberShareOfQ4 = 0.45
[decimal]$janNovShareOfFY27Sales = 0.86
[decimal]$janNovShareOfFY27Capex = 0.90
[decimal]$octNovNI = -0.22
[decimal]$octNovDA = 0.31
[decimal]$octNovTradeUse = 0.45
[decimal]$octNovNetAdvances = 1.40
[decimal]$octNovDeveloper = 0.2306
[decimal]$octNovPrincipalRepaid = 0.0215
[decimal]$decAvride = 0.003
[decimal]$decTripleTen = 0.004
[decimal]$decPartner = 0.005
[decimal]$decEnablement = 0.040
[decimal]$fy27Avride = 0.030
[decimal]$fy27TripleTen = 0.050
[decimal]$enablementCost = 0.35
[decimal]$partnerDepreciationRate = 0.01
[decimal]$balanceTolerance = 0.000000001
[int]$lastHighGrowthFundingYear = 5
[decimal]$retrenchedSiteImpairment = 2.50
[int]$impairmentYear = 2

$probabilities = [ordered]@{ A = 0.30d; B = 0.10d; C = 0.40d; D = 0.15d; E = 0.05d }
# Each annual vector is period 1 through 10, unless labeled 2-10. Period 10 capex is derived.
$cases = [ordered]@{
 A = @{
    Name='Integrated Cloud'; G=0.030d; R=0.140d; NewRate=0.0675d; FySales=12.60d; FyCapex=43d
    FyPartner=0.20d; FyEnable=0.22d; P1Advances=17.5d; P1AdvEarned=6.3d; PartnerCost=0.43d; OtherSteady=0.005d
    MW=@(900d,1450d,1970d,2500d,2950d,3350d,3650d,3910d,4080d)
    Yield=@(24d,24d,23d,22d,21.5d,20.8d,20.4d,20d,20d)
    PartnerMW=@(110d,200d,300d,400d,500d,600d,700d,800d,860d); Fee=@(5d,5d,5d,5d,5d,5d,5d,5d,5d)
    Enable=@(0.22d,0.16d,0.12d,0.08d,0.05d,0.04d,0.03d,0.02d,0.02d)
    OwnedCost=@(0.37d,0.35d,0.335d,0.32d,0.31d,0.30d,0.30d,0.30d,0.30d,0.30d)
    Rd=@(0.105d,0.095d,0.085d,0.078d,0.075d,0.072d,0.070d,0.070d,0.070d,0.070d)
    Sga=@(0.110d,0.100d,0.090d,0.082d,0.078d,0.074d,0.073d,0.073d,0.073d,0.073d)
    Sbc=@(0.052d,0.047d,0.043d,0.040d,0.037d,0.035d,0.034d,0.034d,0.034d,0.034d)
    Da=@(0.32d,0.29d,0.275d,0.265d,0.260d,0.255d,0.250d,0.245d,0.240d,0.240d)
    Capex=@(36d,32d,29d,27d,25d,23d,22d,21d)
    Trade=@(0.46d,0.37d,0.32d,0.28d,0.25d,0.24d,0.23d,0.225d,0.22d,0.22d)
    Def=@(26d,29d,30d,30d,30d,29d,28d,27d)
    Other=@(0.50d,0.70d,0.70d,0.60d,0.50d,0.50d,0.50d,0.45d,0.45d)
    LoanCaps=@(16d); MinorScale=1d
 }
 B = @{
    Name='Partner Platform'; G=0.030d; R=0.170d; NewRate=0.070d; FySales=12.20d; FyCapex=41d
    FyPartner=0.40d; FyEnable=0.32d; P1Advances=17d; P1AdvEarned=6.3d; PartnerCost=0.42d; OtherSteady=0.012d
    MW=@(800d,1200d,1530d,1720d,1840d,1940d,2010d,2050d,2110d)
    Yield=@(23d,23d,22d,21d,20.5d,20.3d,20d,20d,20d)
    PartnerMW=@(250d,650d,1250d,2000d,3000d,4200d,5600d,6800d,7200d)
    Fee=@(4d,4.5d,5d,5.25d,5.5d,5.4d,5.2d,4.9d,4.85d)
    Enable=@(0.50d,0.55d,0.50d,0.42d,0.35d,0.30d,0.25d,0.20d,0.20d)
    OwnedCost=@(0.38d,0.36d,0.35d,0.345d,0.345d,0.345d,0.345d,0.345d,0.345d,0.345d)
    Rd=@(0.110d,0.108d,0.108d,0.110d,0.110d,0.110d,0.110d,0.110d,0.110d,0.110d)
    Sga=@(0.115d,0.108d,0.10d,0.095d,0.092d,0.090d,0.088d,0.086d,0.085d,0.085d)
    Sbc=@(0.055d,0.052d,0.048d,0.045d,0.042d,0.041d,0.04d,0.04d,0.04d,0.04d)
    Da=@(0.33d,0.30d,0.285d,0.275d,0.265d,0.255d,0.25d,0.248d,0.245d,0.245d)
    Capex=@(27d,23d,20d,18d,16d,15d,14.5d,14d)
    Trade=@(0.45d,0.36d,0.30d,0.27d,0.24d,0.22d,0.20d,0.19d,0.18d,0.18d)
    Def=@(24d,24d,23d,22d,21d,20d,19d,18d)
    Other=@(0.45d,0.70d,0.90d,0.90d,0.90d,0.95d,0.95d,0.95d,0.95d)
    LoanCaps=@(14d); MinorScale=1d
 }
 C = @{
    Name='Commodity Compute'; G=0.025d; R=0d; NewRate=0.075d; FySales=12d; FyCapex=40d
    FyPartner=0.12d; FyEnable=0.15d; P1Advances=16d; P1AdvEarned=6.3d; PartnerCost=0.50d; OtherSteady=0.003d
    MW=@(850d,1290d,1580d,1890d,2160d,2310d,2460d,2590d,2670d)
    Yield=@(22d,21d,20d,19d,18.5d,18d,17.6d,17.3d,17.25d)
    PartnerMW=@(40d,60d,80d,100d,120d,140d,160d,180d,190d); Fee=@(5d,5d,5d,5d,5d,5d,5d,5d,5d)
    Enable=@(0.12d,0.06d,0.035d,0.02d,0.01d,0.01d,0.01d,0d,0d)
    OwnedCost=@(0.39d,0.39d,0.40d,0.414d,0.427d,0.44d,0.45d,0.455d,0.46d,0.46d)
    Rd=@(0.105d,0.10d,0.09d,0.085d,0.08d,0.075d,0.07d,0.067d,0.065d,0.065d)
    Sga=@(0.12d,0.106d,0.099d,0.094d,0.091d,0.088d,0.083d,0.080d,0.079d,0.079d)
    Sbc=@(0.052d,0.048d,0.043d,0.040d,0.038d,0.036d,0.035d,0.034d,0.033d,0.033d)
    Da=@(0.34d,0.31d,0.30d,0.29d,0.285d,0.28d,0.278d,0.275d,0.275d,0.275d)
    Capex=@(22d,18d,15d,15d,14.6d,14.1d,13.9d,13.8d)
    Trade=@(0.48d,0.41d,0.36d,0.32d,0.29d,0.27d,0.26d,0.25d,0.24d,0.24d)
    Def=@(22d,22d,20d,17d,14d,12d,11d,10d)
    Other=@(0.35d,0.40d,0.35d,0.30d,0.28d,0.25d,0.23d,0.20d,0.17d)
    LoanCaps=@(12d); MinorScale=0.80d
 }
 D = @{
    Name='Buildout Retrenchment'; G=0.020d; R=0d; NewRate=0.085d; FySales=8.75d; FyCapex=24d
    FyPartner=0.10d; FyEnable=0.10d; P1Advances=10d; P1AdvEarned=7d; PartnerCost=0.55d; OtherSteady=0.003d
    MW=@(500d,630d,750d,820d,870d,905d,940d,970d,990d)
    Yield=@(21d,20d,19d,19d,18.7d,18.5d,18.5d,18.5d,18.5d)
    PartnerMW=@(24d,32d,40d,48d,56d,64d,72d,80d,82d); Fee=@(5d,5d,5d,5d,5d,5d,5d,5d,5d)
    Enable=@(0.08d,0.04d,0.02d,0.01d,0d,0d,0d,0d,0d)
    OwnedCost=@(0.50d,0.47d,0.44d,0.43d,0.42d,0.41d,0.41d,0.41d,0.41d,0.41d)
    Rd=@(0.12d,0.11d,0.102d,0.095d,0.086d,0.081d,0.078d,0.075d,0.075d,0.075d)
    Sga=@(0.14d,0.13d,0.12d,0.116d,0.11d,0.107d,0.104d,0.10d,0.10d,0.10d)
    Sbc=@(0.055d,0.050d,0.046d,0.044d,0.042d,0.04d,0.04d,0.04d,0.04d,0.04d)
    Da=@(0.42d,0.36d,0.32d,0.30d,0.29d,0.28d,0.27d,0.265d,0.26d,0.26d)
    Capex=@(10d,7d,6d,5.8d,5.6d,5.4d,5.3d,5.2d)
    Trade=@(0.55d,0.49d,0.40d,0.35d,0.31d,0.29d,0.28d,0.27d,0.26d,0.26d)
    Def=@(12d,10d,8d,6d,5d,4.5d,4d,3.8d)
    Other=@(0.20d,0.10d,-0.15d,-0.20d,-0.15d,0.08d,0.07d,0.06d,0.06d)
    LoanCaps=@(3d,2.5d,2d); MinorScale=0.60d
 }
}

$avrideSales = @(0.08d,0.18d,0.32d,0.50d,0.68d,0.80d,0.90d,1.00d,1.04d)
$tripleSales = @(0.065d,0.08d,0.10d,0.12d,0.14d,0.16d,0.18d,0.19d,0.196d)
$avrideMargin = @(-5d,-2d,-0.8d,-0.33d,-0.12d,0.03d,0.08d,0.10d,0.12d,0.12d)
$tripleMargin = @(-0.55d,-0.30d,-0.10d,0.02d,0.06d,0.08d,0.10d,0.10d,0.10d,0.10d)
$legacy = @(
    @{ Mature=1; Principal=0.0280d; Interest=0.0021d }
    @{ Mature=3; Principal=0.1050d; Interest=0.0875d*0.020d }
    @{ Mature=4; Principal=3.7950d; Interest=3.4500d*0.005d }
    @{ Mature=4; Principal=1.8184d; Interest=1.59375d*0.010d }
    @{ Mature=4; Principal=0.7518d-$octNovPrincipalRepaid; Interest=(0.7518d-$octNovPrincipalRepaid)*0.064d }
    @{ Mature=5; Principal=3.1050d; Interest=2.5875d*0.0125d }
    @{ Mature=5; Principal=0.1094d; Interest=0.0875d*0.030d }
    @{ Mature=6; Principal=1.8184d; Interest=1.59375d*0.0275d }
    @{ Mature=7; Principal=2.1000d; Interest=1.7500d*0.02625d }
    @{ Mature=8; Principal=2.8750d; Interest=2.3000d*0.045d }
)
[decimal]$prefadePeriod = 6
# Distress amounts use the November bridge and September PP&E composition.
[decimal]$distressCashFraction = 0.80
[decimal]$distressInUseRecovery = 0.55
[decimal]$distressCipRecovery = 0.30
[decimal]$distressReceivableRecovery = 0.40
[decimal]$distressPrivateRecovery = 0.60
[decimal]$distressCustomerClaimFraction = 0.45
[decimal]$distressTradeLeaseAdmin = 1.50
[decimal]$distressPrincipalAccretion = 0.70
[decimal]$bookPpe = 19.3419
[decimal]$bookCip = 12.5004
[decimal]$bookReceivables = 4.0399

if ([decimal]::Round(100d / (1.10d * 1.10d), 4) -ne 82.6446d) { throw 'Discount test failed.' }

$investedSep = $totalAssetsSep - ($cashSep - $minimumCash) - $availablePrivateInvestments -
    ($totalLiabilitiesSep - $bookDebtSep - $safeClaim)
$leverage = $bookDebtSep / $investedSep
$tradeSep = $investedSep - $plantIntangiblesSep - $developerCapitalSep - $netLeases - $minimumCash -
    $restrictedCash + $deferredSep
$q4Sales = $fy26Sales - $nineMonthSales
$q4Capex = $fy26Capex - $nineMonthCapex
$octNovCapex = $q4Capex * (1d - $decemberShareOfQ4)
$cashNov = $cashSep + $octNovNI + $octNovDA - $octNovCapex - $octNovTradeUse +
    $octNovNetAdvances - $octNovDeveloper - $octNovPrincipalRepaid
$excessAssets = $cashNov - $minimumCash + $availablePrivateInvestments - $safeClaim - $minorityClaim
$openingPlant = $plantIntangiblesSep + $octNovCapex - $octNovDA
$openingOther = $developerCapitalSep + $octNovDeveloper
$openingTrade = $tradeSep + $octNovTradeUse
$openingDeferred = $deferredSep + $octNovNetAdvances
$fixedOperating = $minimumCash + $restrictedCash + $netLeases
$openingIC = $openingPlant + $openingOther + $openingTrade - $openingDeferred + $fixedOperating
$openingDebt = $contractDebtSep - $octNovPrincipalRepaid
$openingEquity = $openingIC - $openingDebt
[decimal]$legacyCheck = 0
foreach ($note in $legacy) { $legacyCheck += $note.Principal }
if ([math]::Abs($legacyCheck - $openingDebt) -gt $balanceTolerance) { throw 'Legacy debt inputs do not reconcile.' }

$historicalFy = 4.5940d + 4.1277d + 0.1027d - (3.6781d - 0.75d) - 0.8477d
$historicalReturnFy = -0.6117d / $historicalFy
$historicalReturnTtm = -0.5035d / $investedSep

function Get-OperatingCosts($case, [int]$index, [decimal]$owned, [decimal]$partner,
                            [decimal]$enable, [decimal]$avride, [decimal]$triple) {
    $cloudSales = $owned + $partner + $enable
    $costs = @{
        Service = $owned * $case.OwnedCost[$index] + $partner * $case.PartnerCost + $enable * $enablementCost
        Rd = $cloudSales * $case.Rd[$index]
        Sga = $cloudSales * $case.Sga[$index]
        Sbc = $cloudSales * $case.Sbc[$index]
        Da = $owned * $case.Da[$index] + $partner * $partnerDepreciationRate
        MinorEbit = $avride * $avrideMargin[$index] + $triple * $tripleMargin[$index]
    }
    $costs.Ebit = $cloudSales - $costs.Service - $costs.Rd - $costs.Sga - $costs.Sbc - $costs.Da + $costs.MinorEbit
    $costs
}

function Get-CaseValue($id, $case, [decimal]$discountRate, [bool]$noNewDebt, [bool]$freezeRatios) {
    $baseReturn = $case.R
    $terminalReturn = $case.R
    if ($case.R -eq 0d) {
        $baseReturn = $r
        $terminalReturn = $discountRate
    }
    # Year 11 lending is L times required reinvestment. At the end of year 10,
    # that loan advance must equal g times debt for debt and interest to grow at g.
    $steadyOperating = Get-OperatingCosts $case 9 ($case.MW[8] * $case.Yield[8] / 1000d) `
        ($case.PartnerMW[8] * $case.Fee[8] / 1000d) $case.Enable[8] `
        ($avrideSales[8] * $case.MinorScale) ($tripleSales[8] * $case.MinorScale)
    $steadyNopat = $steadyOperating.Ebit * (1d - $taxRate)
    $steadyDebt = $leverage * $steadyNopat * (1d + $case.G) / $baseReturn

    $plant = $openingPlant
    $otherAssets = $openingOther
    $trade = $openingTrade
    $deferred = $openingDeferred
    $debt = $openingDebt
    $equity = $openingEquity
    $nol = $initialNol
    $priorRevenue = 0d
    $discountFactor = 1d
    $pvFlows = 0d
    $ownerCalls = 0d
    $prefade = $null
    $growthFundingDebt = 0d
    $rows = for ($year = 1; $year -le 10; $year++) {
        $index = $year - 1
        if ($year -eq 1) {
            $revenue = $q4Sales * $decemberShareOfQ4 + $case.FySales * $janNovShareOfFY27Sales
            $avride = $decAvride + $fy27Avride * $janNovShareOfFY27Sales
            $triple = $decTripleTen + $fy27TripleTen * $janNovShareOfFY27Sales
            $partner = $decPartner + $case.FyPartner * $janNovShareOfFY27Sales
            $enable = $decEnablement + $case.FyEnable * $janNovShareOfFY27Sales
            $owned = $revenue - $avride - $triple - $partner - $enable
            $capex = $q4Capex * $decemberShareOfQ4 + $case.FyCapex * $janNovShareOfFY27Capex
            $endDeferred = $openingDeferred + $case.P1Advances - $case.P1AdvEarned
        } else {
            $driverIndex = $year - 2
            $owned = $case.MW[$driverIndex] * $case.Yield[$driverIndex] / 1000d
            $partner = $case.PartnerMW[$driverIndex] * $case.Fee[$driverIndex] / 1000d
            $enable = $case.Enable[$driverIndex]
            $avride = $avrideSales[$driverIndex] * $case.MinorScale
            $triple = $tripleSales[$driverIndex] * $case.MinorScale
            $revenue = $owned + $partner + $enable + $avride + $triple
            if ($year -eq 10) {
                $endDeferred = $deferred * $revenue / $priorRevenue
            } else {
                $capex = $case.Capex[$driverIndex]
                $endDeferred = $case.Def[$driverIndex]
            }
        }

        $costs = Get-OperatingCosts $case $index $owned $partner $enable $avride $triple
        $da = $costs.Da
        $ebit = $costs.Ebit
        $endTrade = $case.Trade[$index] * $revenue
        if ($year -lt 10) { $other = $case.Other[$index] }
        else { $other = $case.OtherSteady * $revenue }
        if ($freezeRatios -and $year -gt $prefadePeriod) {
            $ebit = $prefade.OpMargin * $revenue
            $da = $prefade.DaRatio * $revenue
            $endTrade = $prefade.TradeRatio * $revenue
            $endDeferred = $prefade.DeferredRatio * $revenue
            $capex = $prefade.CapexRatio * $revenue
        }
        $working = $endTrade - $trade - ($endDeferred - $deferred)
        $nopat = $ebit - [math]::Max(0d, $ebit) * $taxRate
        if ($year -eq 10 -and -not $freezeRatios) {
            # Mature replacement capex plus investment at the case's marginal return.
            $capex = $da + ($case.G / $baseReturn) * $nopat - $working - $other
        }
        if ($capex -lt 0d) { throw "$id period ${year}: negative capex." }
        $investment = $capex - $da + $working + $other

        [decimal]$legacyPrincipal = 0
        [decimal]$legacyInterest = 0
        [decimal]$maturing = 0
        foreach ($note in $legacy) {
            if ($year -le $note.Mature) {
                $legacyPrincipal += $note.Principal
                $legacyInterest += $note.Interest
                if ($year -eq $note.Mature) { $maturing += $note.Principal }
            }
        }
        $interest = $legacyInterest + ($debt - $legacyPrincipal) * $case.NewRate
        $pretax = $ebit - $interest
        $protectedProfit = [math]::Min($nol, [math]::Max(0d, $pretax) * $nolUseLimit)
        $tax = [math]::Max($taxLeakage * $revenue, [math]::Max(0d, $pretax - $protectedProfit) * $taxRate)
        $nol = [math]::Min($maxNol, $nol - $protectedProfit + [math]::Max(0d, -$pretax) * $nolCreationShare)
        $netIncome = $pretax - $tax
        $borrowing = $leverage * $investment
        if ($year -le $case.LoanCaps.Count) { $borrowing = [math]::Min($borrowing, $case.LoanCaps[$index]) }
        if ($year -gt $lastHighGrowthFundingYear) {
            # Legacy construction funding runs off as the loan vintages amortize or mature.
            $transition = [decimal]($year - $lastHighGrowthFundingYear) / (10d - $lastHighGrowthFundingYear)
            $maximumDebt = $growthFundingDebt + ($steadyDebt - $growthFundingDebt) * $transition
            $borrowing = [math]::Min($borrowing, $maximumDebt - $debt)
        }
        $borrowing = [math]::Max($borrowing, -($debt - $legacyPrincipal + $maturing))
        if ($noNewDebt) { $borrowing = [math]::Min(0d, $borrowing) }
        $ownerFlow = $netIncome - $investment + $borrowing
        $ownerCalls += [math]::Max(0d, -$ownerFlow)
        $discountFactor *= 1d + $discountRate
        $pvFlows += $ownerFlow / $discountFactor

        $impairment = 0d
        if ($id -eq 'D' -and $year -eq $impairmentYear) { $impairment = $retrenchedSiteImpairment }
        $plant += $capex - $da - $impairment
        $otherAssets += $other
        $trade = $endTrade
        $deferred = $endDeferred
        $debt += $borrowing
        if ($year -eq $lastHighGrowthFundingYear) { $growthFundingDebt = $debt }
        $equity += $netIncome - $impairment - $ownerFlow
        $invested = $plant + $otherAssets + $fixedOperating + $trade - $deferred
        if ([math]::Abs($invested - $debt - $equity) -gt $balanceTolerance) {
            throw "$id period ${year}: operating balance sheet does not balance."
        }
        $growth = 0d
        if ($priorRevenue -gt 0d) { $growth = $revenue / $priorRevenue - 1d }
        $priorRevenue = $revenue
        $row = [pscustomobject][ordered]@{
            Period=$year; Owned=$owned; Partner=$partner; Enable=$enable; Avride=$avride; TripleTen=$triple
            Sales=$revenue; Growth=$growth; ServiceCost=$costs.Service; RnD=$costs.Rd; SGA=$costs.Sga; SBC=$costs.Sbc
            MinorEBIT=$costs.MinorEbit; EBIT=$ebit; OpMargin=$ebit/$revenue; Interest=$interest; Tax=$tax; NOL=$nol
            NI=$netIncome; Impairment=$impairment; BookNI=$netIncome-$impairment
            DA=$da; Capex=$capex; WC=$working; Other=$other; Borrow=$borrowing; OwnerFlow=$ownerFlow
            Plant=$plant; OtherAssets=$otherAssets; GrossOpWC=$trade; Deferred=$deferred; IC=$invested; Debt=$debt; Equity=$equity
            DaRatio=$da/$revenue; CapexRatio=$capex/$revenue; TradeRatio=$trade/$revenue; DeferredRatio=$deferred/$revenue
        }
        if ($year -eq $prefadePeriod) { $prefade = $row }
        $row
    }

    $last = $rows[-1]
    if (-not $noNewDebt -and -not $freezeRatios -and $discountRate -eq $r -and
        [math]::Abs($last.Debt - $steadyDebt) -gt $balanceTolerance) {
        throw "${id}: debt does not reach its steady-state amount."
    }
    $sales11 = $last.Sales * (1d + $case.G)
    $ebit11 = $last.OpMargin * $sales11
    $nopat11 = $ebit11 - [math]::Max(0d, $ebit11) * $taxRate
    $interest11 = $last.Debt * $case.NewRate
    $pretax11 = $ebit11 - $interest11
    $tax11 = [math]::Max($taxLeakage * $sales11, [math]::Max(0d, $pretax11) * $taxRate)
    $ni11 = $pretax11 - $tax11
    $invest11 = $case.G / $terminalReturn * $nopat11
    if ($freezeRatios) {
        $invest11 = ($last.CapexRatio - $last.DaRatio + $case.OtherSteady) * $sales11 +
            ($last.TradeRatio - $last.DeferredRatio) * ($sales11 - $last.Sales)
    }
    $borrow11 = $leverage * $invest11
    if ($noNewDebt) { $borrow11 = [math]::Min(0d, $borrow11) }
    $owner11 = $ni11 - $invest11 + $borrow11
    $tv = $owner11 / ($discountRate - $case.G)
    $pvTv = $tv / $discountFactor
    $value = $pvFlows + $pvTv + $excessAssets
    $working11 = ($last.TradeRatio - $last.DeferredRatio) * ($sales11 - $last.Sales)
    $capex11 = $invest11 + $last.DaRatio * $sales11 - $working11 - $case.OtherSteady * $sales11
    [pscustomobject]@{
        ID=$id; Rows=$rows; Rate=$discountRate; R=$terminalReturn; G=$case.G
        PVFlows=$pvFlows; PVTV=$pvTv; TV=$tv; RawEquity=$value; Value=[math]::Max(0d,$value)*1000d/$shares
        RawShare=$value*1000d/$shares; Sales11=$sales11; EBIT11=$ebit11; Interest11=$interest11; Tax11=$tax11
        NOPAT11=$nopat11; NI11=$ni11; Invest11=$invest11; Borrow11=$borrow11; Owner11=$owner11
        ReinvestShare=$invest11/$nopat11; OwnerCalls=$ownerCalls; Disc10=$discountFactor; Capex11=$capex11
    }
}

$distressCash = $cashNov * $distressCashFraction
$distressInstalled = ($bookPpe - $bookCip) * $distressInUseRecovery
$distressCip = ($bookCip + $octNovCapex) * $distressCipRecovery
$distressAr = $bookReceivables * $distressReceivableRecovery
$distressPrivate = $availablePrivateInvestments * $distressPrivateRecovery
$recoverable = $distressCash + $distressInstalled + $distressCip + $distressAr + $distressPrivate
$distressCustomers = $openingDeferred * $distressCustomerClaimFraction
$distressFinancialDebt = $bookDebtSep - $octNovPrincipalRepaid + $distressPrincipalAccretion
$claims = $distressFinancialDebt + $distressCustomers + $distressTradeLeaseAdmin + $safeClaim
$distressResidual = $recoverable - $claims
$distressRawPerShare = $distressResidual / (1d + $r) * 1000d / $shares

function Write-Values($label, $values) {
    $formatted = foreach ($value in $values) { ([decimal]$value).ToString('0.0000', [cultureinfo]::InvariantCulture) }
    "$label " + ($formatted -join ' ')
}

Write-Values 'CONSTANTS r L sepIC novIC novDebt novEq cashNov excess FY25ROIC TTMROIC' @(
    $r,$leverage,$investedSep,$openingIC,$openingDebt,$openingEquity,$cashNov,$excessAssets,$historicalReturnFy,$historicalReturnTtm
)
Write-Values 'BRIDGE Q4Sales Q4Capex OctNovCapex NovPlant NovOther NovTrade NovAdv FixedOps' @(
    $q4Sales,$q4Capex,$octNovCapex,$openingPlant,$openingOther,$openingTrade,$openingDeferred,$fixedOperating
)
Write-Values 'DISTRESS cash installed CIP receivable private recoverable financialDebt customerClaims claims residual rawPerShare' @(
    $distressCash,$distressInstalled,$distressCip,$distressAr,$distressPrivate,$recoverable,$distressFinancialDebt,$distressCustomers,$claims,$distressResidual,$distressRawPerShare
)

[decimal]$weighted = 0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Get-CaseValue $id $case $r $false $false
    $less = Get-CaseValue $id $case ($r - 0.01d) $false $false
    $more = Get-CaseValue $id $case ($r + 0.01d) $false $false
    $noDebt = Get-CaseValue $id $case $r $true $false
    $frozen = Get-CaseValue $id $case $r $false $true
    $weighted += $probabilities[$id] * $base.Value
    "$id $($case.Name)"
    'Period Owned Partner Enable Avride TripleTen Sales Growth EBIT OpMargin Interest Tax NI DA Capex WC Other Borrow OwnerFlow Plant OtherAssets GrossOpWC Deferred IC Debt Equity'
    foreach ($row in $base.Rows) {
        Write-Values $row.Period @($row.Owned,$row.Partner,$row.Enable,$row.Avride,$row.TripleTen,$row.Sales,$row.Growth,$row.EBIT,$row.OpMargin,$row.Interest,$row.Tax,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.Borrow,$row.OwnerFlow,$row.Plant,$row.OtherAssets,$row.GrossOpWC,$row.Deferred,$row.IC,$row.Debt,$row.Equity)
    }
    'Period CloudServiceCosts RnD SGA SBC OtherEbit NOL BookNI Impairment'
    foreach ($row in $base.Rows) {
        Write-Values $row.Period @($row.ServiceCost,$row.RnD,$row.SGA,$row.SBC,$row.MinorEBIT,$row.NOL,$row.BookNI,$row.Impairment)
    }
    Write-Values 'TERMINAL G R Sales EBIT Interest Tax NOPAT NI Invest Borrow Owner ReinvestPct Disc10 Capex' @(
        $base.G,$base.R,$base.Sales11,$base.EBIT11,$base.Interest11,$base.Tax11,$base.NOPAT11,$base.NI11,$base.Invest11,$base.Borrow11,$base.Owner11,$base.ReinvestShare,$base.Disc10,$base.Capex11
    )
    Write-Values 'VALUE PVFlows TV PVTV RawEquity RawShare FloorShare OwnerCalls' @(
        $base.PVFlows,$base.TV,$base.PVTV,$base.RawEquity,$base.RawShare,$base.Value,$base.OwnerCalls
    )
    Write-Values 'SENS minus plus noNew frozen (floored), then same unfloored' @(
        $less.Value,$more.Value,$noDebt.Value,$frozen.Value,$less.RawShare,$more.RawShare,$noDebt.RawShare,$frozen.RawShare
    )
}
Write-Values 'WEIGHTED' @($weighted)

