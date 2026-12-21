param(
    [string]$InputName,
    [decimal]$InputValue,
    [switch]$Schedules,
    [switch]$Export
)

$ErrorActionPreference = 'Stop'

# All money in USD millions unless labelled. Prices are USD thousands/tonne.
[decimal]$Treasury = 0.0484
[decimal]$EquityRiskPremium = 0.0462
[decimal]$RequiredReturn = $Treasury + $EquityRiskPremium
[decimal]$Shares = 173.1
[decimal]$ExarStake = 0.448
[decimal]$PpgStake = 0.33
[decimal]$NewNote = 180
[decimal]$Strike = 12.50
[decimal]$NoteShares = $NewNote / $Strike
[decimal]$JanuaryPrincipal = 58.750
[decimal]$JanuaryCoupon = $JanuaryPrincipal * [decimal]0.0175 / 2
[decimal]$ParentSeptemberCash = 312.332
[decimal]$ReportedExarDebt = 348.5
[decimal]$CollateralRepo = 112.5
[decimal]$ExarPrivateFunding = $ReportedExarDebt - [decimal]3.1 + [decimal]50
[decimal]$ExarProjectCash = 32.937
[decimal]$ExarShortInvestments = 154.124
[decimal]$ExarOpeningWC = [decimal]398.514 - [decimal]59.505
[decimal]$ExarOpeningFixed = 1374.536
[decimal]$ParentOpeningWC = [decimal]57.461 + [decimal]0.748 - [decimal]60.002 - [decimal]6.196
[decimal]$ParentFixed = [decimal]0.670 + [decimal]1.400
[decimal]$PpgOpeningFixed = [decimal]532.049 - [decimal]0.944 - [decimal]50.988
[decimal]$GrossAffiliatePrincipal = [decimal]845.291 - [decimal]30
[decimal]$LarAffiliatePrincipal = [decimal]295.995 - [decimal]13.692
[decimal]$AffiliateCost = 0.085
[decimal]$JemseClaim = 8.674
[decimal]$PotentialPriorCashTaxCredit = 12.090
[decimal]$OtherRecurringExar = 3.0
[decimal]$ExarCapexModule = 230
[decimal]$LowPriceParentRefinancing = 40
[decimal]$Quarter4Production = 9.0
[decimal]$Quarter4Shipments = 9.6
[decimal]$Quarter4Price = 12.75
[decimal]$NextFiscalShipments = 39.6
[decimal]$NextFiscalPrice = 12.4
[decimal]$ExarPriorInvested = [decimal]344.483 - [decimal]61.599 + [decimal]1409.357 + [decimal]70.799
[decimal]$ExarLatestInvested = $ExarOpeningWC + $ExarOpeningFixed + $ExarProjectCash
[decimal]$ExarPriorEbit = 1.532
[decimal]$ExarLtmEbit = 298.819
[decimal]$StubShipments = $Quarter4Shipments * 15 / 92
[decimal]$NextFiscalShipmentsInPeriod = $NextFiscalShipments * 350 / 365
[decimal]$P1Shipments = $StubShipments + $NextFiscalShipmentsInPeriod
[decimal]$P1Price = ($StubShipments * $Quarter4Price + $NextFiscalShipmentsInPeriod * $NextFiscalPrice) / $P1Shipments
$AffiliatePaydown = [decimal[]](.10,.16,.09,.04,.09,.11,.12,.10,.19,0)
$Zero = [decimal[]](0,0,0,0,0,0,0,0,0,0)

# Cash flow schedules are gross by project. Development schedules are scaled to budget.
$Cases = [ordered]@{
    A = @{ Name='Marginal Builds'; P=[decimal]0.45; PriceKey='Middle'; Exar=@($P1Shipments,44,49,52,62,70,77,79,80,80); Ppg=@(0,0,0,0,0,0,12,30,44,45); ExarDev=@(120,125,105,75,160,205,210,150,0,0); PpgDev=@(0,25,40,110,220,320,325,200,60,0); PpgBudget='First'; Moat=$true }
    B = @{ Name='Abundant Supply'; P=[decimal]0.25; PriceKey='Low'; Exar=@($P1Shipments,40,42,43,46,48,49,49,49,49); Ppg=$Zero; ExarDev=@(60,80,40,30,20,0,0,0,0,0); PpgDev=$Zero; PpgBudget='None'; Moat=$true }
    C = @{ Name='Scarce Capacity'; P=[decimal]0.15; PriceKey='High'; Exar=@($P1Shipments,48,57,68,78,82,83,83,83,83); Ppg=@(0,0,0,0,22,40,53,78,123,125); ExarDev=@(160,200,160,170,170,160,130,0,0,0); PpgDev=@(80,200,300,490,500,550,540,620,520,0); PpgBudget='Full'; Moat=$true }
    D = @{ Name='Water Curtailment'; P=[decimal]0.07; PriceKey='Middle'; Exar=@($P1Shipments,25,25,25,25,25,25,25,25,25); Ppg=@(0,0,0,0,0,0,0,12,39,40); ExarDev=@(60,20,0,0,0,0,0,0,0,0); PpgDev=@(0,0,20,50,120,280,350,300,180,0); PpgBudget='First'; Moat=$false }
    E = @{ Name='Partner Deadlock'; P=[decimal]0.05; PriceKey='Middle'; Exar=@($P1Shipments,39,39,39,39,39,39,39,39,39); Ppg=$Zero; ExarDev=@(30,0,0,0,0,0,0,0,0,0); PpgDev=$Zero; PpgBudget='None'; Moat=$true }
    F = @{ Name='Creditor Restructuring'; P=[decimal]0.03 }
}
$Base = @{
    MiddlePrice = [decimal]15
    LowPrice = [decimal]10
    HighPrice = [decimal]21
    MiddlePeak = [decimal]40
    LowPeak = [decimal]35
    HighPeak = [decimal]50
    ExarC1 = [decimal]5.80
    PpgC1 = [decimal]5.45
    ExarFullBudget = [decimal]1150
    ExarModuleBudget = $ExarCapexModule
    PpgFirstBudget = [decimal]1300
    PpgFullBudget = [decimal]3800
    PpgSchedule = [decimal]0
    ExarExpansionDelivery = [decimal]1
    PpgSaleableYield = [decimal]1
    LowPriceParentRefinancing = $LowPriceParentRefinancing
    Growth = [decimal]0.02
    ReturnNewCapital = [decimal]0.12
    Stage1Tax = [decimal]0.35
    NewTax = [decimal]0.25
    OpeningTaxCredit = [decimal]0
    ExarInventory = [decimal]230
    ProjectRefi = [decimal]0.075
    ParentRefi = [decimal]0.075
    MinimumParentCash = [decimal]25
    RestrictedExarVolume = [decimal]25
    ExarSustain = [decimal]0.65
    PpgSustain = [decimal]0.45
}
if ($InputName) {
    if (-not $Base.Contains($InputName)) { throw "Unknown input $InputName." }
    $Base[$InputName] = $InputValue
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$factor = 1
    for ($year = 1; $year -le $Period; $year++) { $factor *= [decimal]1 + $Rate }
    return $factor
}
if ((Get-DiscountFactor -Rate 0.10 -Period 2) -ne [decimal]1.21) {
    throw 'Expected 1.21 for 10% over two years.'
}

function Get-Opening {
    param($Inputs)
    [decimal]$netProjectDebt = $ExarStake * ($ExarPrivateFunding - $CollateralRepo)
    [decimal]$fixed = $ExarStake * $ExarOpeningFixed + $PpgOpeningFixed + $ParentFixed
    [decimal]$wc = $ExarStake * $ExarOpeningWC + $ParentOpeningWC
    [decimal]$operatingCash = $Inputs.MinimumParentCash + $ExarStake * $ExarProjectCash
    [decimal]$capital = $fixed + $wc + $operatingCash
    [decimal]$openingSharesNetDebt = $ExarStake * $GrossAffiliatePrincipal - $LarAffiliatePrincipal
    [decimal]$latestBalanceDebt = $NewNote + [decimal]258.750 + $ExarStake * ($ReportedExarDebt - $CollateralRepo)
    [decimal]$freeCash = $ParentSeptemberCash - [decimal]198.400 - [decimal]0.943 + [decimal]13.692 - $JanuaryPrincipal - $JanuaryCoupon - $Inputs.MinimumParentCash
    return @{
        Fixed=$fixed; WC=$wc; OperatingCash=$operatingCash; Invested=$capital; DebtShare=$latestBalanceDebt/$capital
        LatestDebt=$latestBalanceDebt; Excess=$freeCash; ProjectDebt=$netProjectDebt; AffiliateDebt=$openingSharesNetDebt
        RevolverCash=$ExarStake*($ExarShortInvestments-$CollateralRepo+[decimal]50-[decimal]3.1)
    }
}

function Get-PriceSchedule {
    param([string]$Key, $Inputs)
    [decimal]$midCycle = $Inputs[($Key + 'Price')]
    [decimal]$peak = $Inputs[($Key + 'Peak')]
    [decimal[]]$reference = switch ($Key) {
        'Low'    { 10, 35, 14, 7, 9, 10, 9.3, 9.4, 9.8, 10 }
        'Middle' { 15, 40, 18, 8, 13, 15, 13, 12, 14.8, 15 }
        'High'   { 21, 50, 23, 10, 18, 21, 19, 18, 20.7, 21 }
    }
    [decimal]$offset = $midCycle - $reference[0]
    $reference[0] = $P1Price
    $reference[1] = $peak
    $reference[2] += $offset / 2
    $reference[3] = $peak * [decimal]0.20
    for ($index = 4; $index -lt 10; $index++) { $reference[$index] += $offset }
    return ,$reference
}

function Get-ScheduleSum {
    param($Schedule)
    [decimal]$sum = 0
    foreach ($value in $Schedule) { $sum += [decimal]$value }
    return $sum
}

function Get-CashTax {
    param([decimal]$Taxable, [decimal]$Rate, [decimal]$NewDeductions, $TaxPool, [int]$Period)
    foreach ($lot in $TaxPool) {
        if ($lot.Expires -lt $Period) { $lot.Amount = [decimal]0 }
    }
    $taxableAfterDeductions = $Taxable - $NewDeductions
    if ($taxableAfterDeductions -le 0) {
        if ($taxableAfterDeductions -lt 0) {
            $TaxPool.Add(@{ Amount=-$taxableAfterDeductions; Expires=$Period+5 })
        }
        return [decimal]0
    }
    foreach ($lot in $TaxPool) {
        [decimal]$used = [math]::Min($taxableAfterDeductions, [decimal]$lot.Amount)
        $taxableAfterDeductions -= $used
        $lot.Amount -= $used
    }
    return $taxableAfterDeductions * $Rate
}

function Get-Case {
    param([string]$Id, $Inputs, [decimal]$Rate=$RequiredReturn, [switch]$NoBorrow, [switch]$Freeze)
    $case = $Cases[$Id]
    $start = Get-Opening $Inputs
    if ($Id -eq 'F') {
        # Liquidation recovery reflects trapped cash, administrative claims and loss of financing access.
        [decimal]$exarGrossRecovery = 560
        [decimal]$exarSeniorCosts = 55
        [decimal]$residualAffiliate = [math]::Max([decimal]0, $exarGrossRecovery - $ExarPrivateFunding - $exarSeniorCosts)
        [decimal]$parentExarRecovery = $residualAffiliate * $LarAffiliatePrincipal / $GrossAffiliatePrincipal
        [decimal]$ppgDistressedProceeds = 75
        [decimal]$parentCashAtEvent = 35
        [decimal]$parentAdminAndTradeClaims = 10
        [decimal]$commonBeforeFloor = $parentExarRecovery + $ppgDistressedProceeds + $parentCashAtEvent - $NewNote - $parentAdminAndTradeClaims
        [decimal]$discounted = $commonBeforeFloor / (Get-DiscountFactor -Rate $Rate -Period 2)
        return [pscustomobject]@{ Id=$Id; Name=$case.Name; Probability=$case.P; Raw=$discounted/$Shares; Value=[math]::Max([decimal]0,$discounted)/$Shares; Residual=$commonBeforeFloor; ExarRecovery=$parentExarRecovery; PresentEquity=$discounted; Rows=@() }
    }

    $prices = Get-PriceSchedule -Key $case.PriceKey -Inputs $Inputs
    [decimal]$exarScale = switch ($Id) {
        'B' { $Inputs.ExarModuleBudget / $ExarCapexModule }
        'D' { 1 }
        'E' { 1 }
        default { $Inputs.ExarFullBudget / [decimal]1150 }
    }
    [decimal]$ppgScale = switch ($case.PpgBudget) {
        'First' { $Inputs.PpgFirstBudget / [decimal]1300 }
        'Full'  { $Inputs.PpgFullBudget / [decimal]3800 }
        default { 0 }
    }

    $schedule = [System.Collections.Generic.List[object]]::new()
    $legacyTaxPool = [System.Collections.Generic.List[object]]::new()
    $expansionTaxPool = [System.Collections.Generic.List[object]]::new()
    $ppgTaxPool = [System.Collections.Generic.List[object]]::new()
    [decimal]$legacyCredit = $Inputs.OpeningTaxCredit
    [decimal]$parentDebt = $NewNote
    [decimal]$projectDebt = $start.ProjectDebt
    [decimal]$fixed = $start.Fixed
    [decimal]$wc = $start.WC
    [decimal]$remitCash = $start.RevolverCash
    [decimal]$grossAffiliate = $GrossAffiliatePrincipal
    [decimal]$larAffiliate = $LarAffiliatePrincipal
    [decimal]$jemse = $JemseClaim
    [decimal]$bookEquity = $fixed + $wc + $start.OperatingCash + $remitCash + $jemse - $projectDebt - $parentDebt - $start.AffiliateDebt
    [decimal]$accumulatedExarDev = 0
    [decimal]$accumulatedPpgDev = 0
    [decimal]$priorRevenue = 0
    [decimal]$priceInflator = 1
    [decimal]$inputInflator = 1
    [decimal]$capexInflator = 1
    [decimal]$discount = 1
    [decimal]$pvFlows = 0
    [decimal]$costVariable = $Inputs.ExarC1 - [decimal]1.55
    [decimal]$returnOnCapital = if ($case.Moat) { $Inputs.ReturnNewCapital } else { $Rate }
    [decimal]$exarExpansionTax = if ($Id -eq 'B') { $Inputs.Stage1Tax } else { $Inputs.NewTax }
    $frozenRatios = $null
    for ($index = 0; $index -lt 10; $index++) {
        [int]$period = $index + 1
        [decimal]$price = $prices[$index]
        [decimal]$exarKt = $case.Exar[$index]
        if ($Id -eq 'D' -and $index -gt 0) { $exarKt = $Inputs.RestrictedExarVolume }
        if ($exarKt -gt 40) { $exarKt = [math]::Min([decimal]85,[decimal]40+($exarKt-[decimal]40)*$Inputs.ExarExpansionDelivery) }
        [int]$ppgIndex = $index - [int]$Inputs.PpgSchedule
        [decimal]$ppgKt = if ($ppgIndex -lt 0) { 0 } else { $case.Ppg[[math]::Min(9,$ppgIndex)] }
        [decimal]$ppgNext = if ($ppgIndex -lt -1) { 0 } else { $case.Ppg[[math]::Min(9,$ppgIndex+1)] }
        $ppgKt *= $Inputs.PpgSaleableYield
        $ppgNext *= $Inputs.PpgSaleableYield
        [decimal]$exarDev = [decimal]$case.ExarDev[$index] * $exarScale
        [decimal]$ppgDev = if ($ppgIndex -lt 0) { 0 } else { [decimal]$case.PpgDev[[math]::Min(9,$ppgIndex)] * $ppgScale }
        if ($Inputs.PpgSchedule -lt 0 -and $period -eq 1) {
            $ppgDev += [decimal]$case.PpgDev[0]*$ppgScale
        }
        [decimal]$stage1Volume = [math]::Min([decimal]40,$exarKt)
        [decimal]$expansionVolume = $exarKt - $stage1Volume
        [decimal]$exarLegacyRevenue = $stage1Volume * $price
        [decimal]$exarGrowthRevenue = $expansionVolume * $price
        [decimal]$exarRevenue = $exarLegacyRevenue + $exarGrowthRevenue
        [decimal]$ppgRevenue = $ppgKt * $price
        [decimal]$revenue = $ExarStake * $exarRevenue + $PpgStake * $ppgRevenue
        [decimal]$legacyCost = ($stage1Volume*$costVariable + [decimal]62)*$inputInflator
        if ($Id -eq 'D' -and $period -gt 1) { $legacyCost += [decimal]8 * $inputInflator }
        [decimal]$newCost = ($expansionVolume * ($costVariable + [decimal]0.20) + [math]::Min([decimal]28,$expansionVolume * [decimal]0.70)) * $inputInflator
        if ($expansionVolume -gt 0 -and $expansionVolume -lt 15) { $newCost += $expansionVolume * [decimal]0.65 * $inputInflator }
        [decimal]$ppgCost = ($ppgKt * ($Inputs.PpgC1-[decimal]0.75) + $ppgKt * [decimal]0.75) * $inputInflator
        if ($ppgKt -gt 0 -and $ppgKt -lt 40) { $ppgCost += $ppgKt * [decimal]0.65 * $inputInflator }
        [decimal]$exarC2Increment = [decimal]0.043 * $exarLegacyRevenue + [decimal]0.027 * $exarGrowthRevenue + [decimal]0.24*$exarKt
        [decimal]$ppgC2Increment = [decimal]0.035 * $ppgRevenue + [decimal]0.23*$ppgKt
        [decimal]$ordinaryDandA = [decimal]52 + [decimal]9 * $stage1Volume / 40
        [decimal]$expandDandA = if ($expansionVolume -gt 0) { $accumulatedExarDev / 24 } else { 0 }
        [decimal]$ppgDandA = 0
        if ($ppgKt -gt 0) {
            [decimal]$inServicePpg = $accumulatedPpgDev
            if ($case.PpgBudget -eq 'Full') {
                [decimal]$commissionedPhases = [math]::Ceiling($case.Ppg[[math]::Min(9,$ppgIndex)] / [decimal]50)
                $inServicePpg = [math]::Min($inServicePpg,$Inputs.PpgFullBudget*$commissionedPhases/3)
            }
            $ppgDandA = $inServicePpg / 25
        }
        [decimal]$parentDandA = [decimal]0.26 * $priceInflator
        [decimal]$parentCashCorporate = [decimal]18 * $priceInflator
        [decimal]$sbc = [decimal]15.5 * $priceInflator
        if ($Id -eq 'B') {
            [decimal]$retrenchment = [math]::Min([decimal]1,[math]::Max([decimal]0,([decimal]$period-2)/4))
            $legacyCost -= ($stage1Volume*[decimal]0.45 + [decimal]7)*$inputInflator*$retrenchment
            $newCost -= $expansionVolume*[decimal]0.45*$inputInflator*$retrenchment
            $parentCashCorporate -= [decimal]9*$priceInflator*$retrenchment
            $sbc -= [decimal]11*$priceInflator*$retrenchment
        }
        [decimal]$parentEbit = -$parentCashCorporate - $parentDandA - $sbc
        [decimal]$legacyEbit = $exarLegacyRevenue-$legacyCost-$ordinaryDandA-[decimal]0.043*$exarLegacyRevenue-[decimal]0.24*$stage1Volume
        [decimal]$growthEbit = $exarGrowthRevenue-$newCost-$expandDandA-[decimal]0.027*$exarGrowthRevenue-[decimal]0.24*$expansionVolume
        [decimal]$ppgEbit = $ppgRevenue - $ppgCost - $ppgC2Increment - $ppgDandA
        [decimal]$exarEbit = $legacyEbit + $growthEbit
        [decimal]$ebit = $ExarStake*$exarEbit + $PpgStake*$ppgEbit + $parentEbit
        [decimal]$da = $ExarStake*($ordinaryDandA+$expandDandA) + $PpgStake*$ppgDandA + $parentDandA

        [decimal]$exarSustain = $Inputs.ExarSustain*$exarKt*$capexInflator
        [decimal]$ppgSustain = $Inputs.PpgSustain*$ppgKt*$capexInflator
        [decimal]$corpSustain = [decimal]0.4*$priceInflator
        [decimal]$capex = $ExarStake*($exarDev+$exarSustain) + $PpgStake*($ppgDev+$ppgSustain) + $corpSustain
        [decimal]$otherGross = $OtherRecurringExar*$priceInflator
        if ($Id -eq 'D' -and $period -gt 1) { $otherGross += [decimal]5*$priceInflator }
        [decimal]$other = $ExarStake*$otherGross + $PpgStake*([decimal]0.025*$ppgKt + [decimal]0.008*$ppgDev)
        [decimal]$exarInventory = $Inputs.ExarInventory * ( [decimal]0.75 + [decimal]0.25*$stage1Volume/40 ) + [decimal]0.85*$expansionVolume
        [decimal]$exarWC = $exarInventory*$inputInflator + [decimal]0.145*$exarRevenue + [decimal]0.055*$exarDev + [decimal]20*$priceInflator - [decimal]0.19*($legacyCost+$newCost)
        [decimal]$ppgWC = [decimal]1.2*[math]::Max($ppgKt,$ppgNext)*$inputInflator + [decimal]0.12*$ppgRevenue + [decimal]0.055*$ppgDev - [decimal]0.12*$ppgCost
        [decimal]$wcEnd = $ExarStake*$exarWC + $PpgStake*$ppgWC + $ParentOpeningWC*$priceInflator

        if ($Freeze -and $period -gt 8) {
            $da = $frozenRatios.DA*$revenue
            $capex = $frozenRatios.Capex*$revenue
            $wcEnd = $frozenRatios.WC*$revenue
            $legacyEbit = $frozenRatios.LegacyMargin*$exarLegacyRevenue
            $growthEbit = $frozenRatios.GrowthMargin*$exarGrowthRevenue
            $ppgEbit = $frozenRatios.PpgMargin*$ppgRevenue
            $parentEbit = $frozenRatios.ParentMargin*$revenue
            $exarEbit = $legacyEbit+$growthEbit
            $ebit = $ExarStake*$exarEbit + $PpgStake*$ppgEbit + $parentEbit
        }
        if ($period -eq 8) {
            $frozenRatios = @{
                DA=$da/$revenue; Capex=$capex/$revenue; WC=$wcEnd/$revenue
                LegacyMargin=$legacyEbit/$exarLegacyRevenue
                GrowthMargin=$(if ($exarGrowthRevenue -gt 0) { $growthEbit/$exarGrowthRevenue } else { 0 })
                PpgMargin=$(if ($ppgRevenue -gt 0) { $ppgEbit/$ppgRevenue } else { 0 })
                ParentMargin=$parentEbit/$revenue
            }
        }
        [decimal]$wcUse = $wcEnd - $wc
        [decimal]$operatingTax = $ExarStake*([math]::Max([decimal]0,$legacyEbit)*$Inputs.Stage1Tax+[math]::Max([decimal]0,$growthEbit)*$exarExpansionTax)+$PpgStake*[math]::Max([decimal]0,$ppgEbit)*$Inputs.NewTax
        [decimal]$nopat = $ebit - $operatingTax
        [decimal]$renewalCapex = 0
        if ($period -gt 8 -and -not $Freeze) {
            # Budget later wellfields, plant renewal and replacement resources as expansion winds down.
            [decimal]$targetNet = [math]::Max([decimal]0,$nopat)*$Inputs.Growth/$returnOnCapital
            [decimal]$unfundedRenewal = $targetNet-($capex-$da+$other)
            $renewalCapex = [math]::Max([decimal]0,$unfundedRenewal)*($period-8)/2
            $capex += $renewalCapex
        }
        [decimal]$netInvestment = $capex - $da + $wcUse + $other
        [decimal]$debtNew = [math]::Max(-$projectDebt, $start.DebtShare * $netInvestment)
        if ($NoBorrow) { $debtNew = [math]::Min([decimal]0,$debtNew) }
        [decimal]$projectDebtNew = [math]::Max(-$projectDebt,$debtNew)
        [decimal]$parentDebtNew = $debtNew - $projectDebtNew
        if ($Id -eq 'B' -and $period -eq 6) {
            $parentDebtNew -= $NewNote - $Inputs.LowPriceParentRefinancing
            $debtNew -= $NewNote - $Inputs.LowPriceParentRefinancing
        }
        [decimal]$parentCoupon = if ($period -le 5) { [decimal]0.04 } elseif ($period -eq 6) { [decimal]0.04*[decimal]0.75 + $Inputs.ParentRefi*[decimal]0.25 } else { $Inputs.ParentRefi }
        [decimal]$parentInterest = $parentDebt * $parentCoupon
        [decimal]$projectInterest = $projectDebt * $Inputs.ProjectRefi
        [decimal]$grossAffiliateInterest = $grossAffiliate * $AffiliateCost
        [decimal]$larAffiliateInterest = $larAffiliate * $AffiliateCost
        [decimal]$netAffiliateInterest = $ExarStake*$grossAffiliateInterest-$larAffiliateInterest
        [decimal]$grossAffiliatePay = $GrossAffiliatePrincipal*$AffiliatePaydown[$index]
        [decimal]$larAffiliatePay = $LarAffiliatePrincipal*$AffiliatePaydown[$index]
        [decimal]$affiliateBorrow = $larAffiliatePay-$ExarStake*$grossAffiliatePay
        [decimal]$jemseCash = if ($Id -in 'A','B','C','E' -and $period -ge 6) { $JemseClaim/5 } else { 0 }

        [decimal]$attributedExarCapital = $ExarStake * ($exarSustain+$exarDev+$exarRevenue*[decimal]0.08)
        [decimal]$attributedPpgCapital = $PpgStake * ($ppgSustain+$ppgDev+$ppgRevenue*[decimal]0.08)
        [decimal]$ppgInterest = $projectInterest * $attributedPpgCapital / ($attributedPpgCapital + $attributedExarCapital)
        [decimal]$exarInterest = $projectInterest - $ppgInterest
        [decimal]$growthInterest = $exarInterest * $exarGrowthRevenue / $exarRevenue
        [decimal]$legacyInterest = $exarInterest - $growthInterest
        [decimal]$legacyTaxable = $legacyEbit - $legacyInterest/$ExarStake
        [decimal]$legacyDeduction = [math]::Min($grossAffiliateInterest,[decimal]0.30*[math]::Max([decimal]0,$legacyEbit+$ordinaryDandA))
        [decimal]$taxLegacy = Get-CashTax $legacyTaxable $Inputs.Stage1Tax $legacyDeduction $legacyTaxPool $period
        [decimal]$usedCredit = [math]::Min($taxLegacy,$legacyCredit)
        $taxLegacy -= $usedCredit
        $legacyCredit -= $usedCredit
        [decimal]$expansionTax = Get-CashTax ($growthEbit-$growthInterest/$ExarStake) $exarExpansionTax 0 $expansionTaxPool $period
        [decimal]$ppgTax = Get-CashTax ($ppgEbit-$ppgInterest/$PpgStake) $Inputs.NewTax 0 $ppgTaxPool $period
        [decimal]$tax = $ExarStake*($taxLegacy+$expansionTax) + $PpgStake*$ppgTax
        [decimal]$remittance = [math]::Max([decimal]0,$nopat)*[decimal]0.025
        [decimal]$interest = $parentInterest+$projectInterest+$netAffiliateInterest
        [decimal]$netIncome = $ebit - $tax - $interest - $remittance
        [decimal]$netBorrow = $debtNew + $affiliateBorrow + $jemseCash
        [decimal]$ownerCash = $netIncome - $netInvestment + $netBorrow
        $discount *= [decimal]1 + $Rate
        $pvFlows += $ownerCash / $discount
        $fixed += $capex + $other - $da
        $wc = $wcEnd
        $projectDebt += $projectDebtNew
        $parentDebt += $parentDebtNew
        $grossAffiliate -= $grossAffiliatePay
        $larAffiliate -= $larAffiliatePay
        $jemse -= $jemseCash
        $bookEquity += $netIncome - $ownerCash
        [decimal]$operatingAssets = $fixed+$wc+$start.OperatingCash+$remitCash+$jemse
        [decimal]$liabilities = $projectDebt+$parentDebt+$ExarStake*$grossAffiliate-$larAffiliate
        if ([math]::Abs($operatingAssets-$liabilities-$bookEquity) -gt [decimal]0.00000001) { throw "Balance error in $Id period $period." }
        [decimal]$growth = if ($priorRevenue -gt 0) { $revenue/$priorRevenue-1 } else { 0 }
        $schedule.Add([pscustomobject]@{
            P=$period; ExarKt=$exarKt; PpgKt=$ppgKt; Price=$price; Revenue=$revenue
            ExarRevenue=$exarRevenue; PpgRevenue=$ppgRevenue; ExarC1=($legacyCost+$newCost)/$exarKt
            LegacyEbit=$legacyEbit; GrowthEbit=$growthEbit; ExarEbit=$exarEbit; PpgEbit=$ppgEbit
            ParentEbit=$parentEbit; ExarC2Total=$legacyCost+$newCost+$exarC2Increment
            PpgCashCost=$ppgCost+$ppgC2Increment; EBIT=$ebit; Margin=$ebit/$revenue
            Tax=$tax; OperatingTax=$operatingTax; NOPAT=$nopat; Remittance=$remittance
            Interest=$interest; SBC=$sbc; NetIncome=$netIncome; DA=$da; Capex=$capex; RenewalCapex=$renewalCapex
            ExarDevelopment=$exarDev; PpgDevelopment=$ppgDev; WCUse=$wcUse; Other=$other
            NetInvestment=$netInvestment; ExternalBorrowing=$debtNew; NetBorrowing=$netBorrow; OwnerCash=$ownerCash
            Fixed=$fixed; WC=$wc; Assets=$operatingAssets; Debt=$projectDebt+$parentDebt
            AffiliateNet=$ExarStake*$grossAffiliate-$larAffiliate; Jemse=$jemse
            BalanceLiabilities=$liabilities; Equity=$bookEquity; Growth=$growth; Discount=$discount
        })
        $accumulatedExarDev += $exarDev
        $accumulatedPpgDev += $ppgDev
        $priorRevenue = $revenue
        $priceInflator *= [decimal]1.02
        $inputInflator *= [decimal]1.015
        $capexInflator *= [decimal]1.02
    }

    $last = $schedule[9]
    [decimal]$g = $Inputs.Growth
    if ($g -ge $Rate -or $returnOnCapital -le 0) { throw 'Invalid terminal growth or return.' }
    [decimal]$next = 1 + $g
    [decimal]$termRevenue = $last.Revenue * $next
    [decimal]$termNopat = $last.NOPAT * $next
    [decimal]$termInterest = $parentDebt*$Inputs.ParentRefi + $projectDebt*$Inputs.ProjectRefi
    [decimal]$projectTaxShield = $projectDebt*$Inputs.ProjectRefi * ($last.OperatingTax / [math]::Max([decimal]1,($last.ExarEbit*$ExarStake+$last.PpgEbit*$PpgStake)))
    [decimal]$termNI = $termNopat-$termInterest+$projectTaxShield-$last.Remittance*$next
    [decimal]$termInvest = $g/$returnOnCapital * $termNopat
    if ($Freeze) {
        $termInvest = ($frozenRatios.Capex-$frozenRatios.DA)*$termRevenue + $g*$last.WC + $last.Other*$next
    }
    [decimal]$termBorrow = $start.DebtShare*$termInvest
    if ($NoBorrow) { $termBorrow = [math]::Min([decimal]0,$termBorrow) }
    [decimal]$termCash = $termNI - $termInvest + $termBorrow
    [decimal]$terminalValue = $termCash/($Rate-$g)
    [decimal]$pvTerminal = $terminalValue/$discount

    # Contractual option in the Ganfeng note. Constant share count; deduct the economic transfer
    # at refinancing if conversion at strike beats the principal claim in this outcome.
    [int]$exercisePeriod = 6
    [decimal]$exerciseDiscount = Get-DiscountFactor $Rate $exercisePeriod
    [decimal]$exerciseEquity = $pvTerminal*$exerciseDiscount
    foreach ($row in $schedule) {
        if ($row.P -gt $exercisePeriod) { $exerciseEquity += $row.OwnerCash*$exerciseDiscount/$row.Discount }
    }
    [decimal]$exerciseDebt = if ($Id -eq 'B') { 0 } else { $NewNote }
    [decimal]$optionIntrinsic = [math]::Max([decimal]0,($exerciseEquity+$exerciseDebt)*$NoteShares/($Shares+$NoteShares)-$exerciseDebt)
    if ($exerciseDebt -ne $NewNote) { $optionIntrinsic = 0 }
    [decimal]$pvOption = $optionIntrinsic/$exerciseDiscount
    [decimal]$raw = ($pvFlows+$pvTerminal+$start.Excess-$pvOption)/$Shares
    return [pscustomobject]@{
        Id=$Id; Name=$case.Name; Probability=$case.P; Value=[math]::Max([decimal]0,$raw); Raw=$raw
        CashPV=$pvFlows; TerminalPV=$pvTerminal; NoteOptionPV=$pvOption; BalanceOpening=$start
        TermRevenue=$termRevenue; TermNOPAT=$termNopat; TermNI=$termNI; TermInvest=$termInvest
        TermBorrow=$termBorrow; TermCash=$termCash; R=$returnOnCapital; TermReinvestment=$termInvest/$termNopat
        TermValue=$terminalValue; Rows=$schedule
    }
}

function Get-AllCases {
    param($Inputs)
    foreach ($id in $Cases.Keys) { Get-Case -Id $id -Inputs $Inputs }
}

function Get-Weighted {
    param($Valuations)
    [decimal]$total = 0
    [decimal]$weight = 0
    foreach ($valuation in $Valuations) {
        $total += $valuation.Probability*$valuation.Value
        $weight += $valuation.Probability
    }
    if ($weight -ne 1) { throw "Invalid probability total $weight." }
    return $total
}

$initial = Get-Opening $Base
$values = @(Get-AllCases $Base)
'Rate={0:F4} Shares={1:F1} Cash={2:F6} L={3:F12} IC={4:F6} P1 tonnes={5:F6} Price={6:F6}' -f $RequiredReturn,$Shares,$initial.Excess,$initial.DebtShare,$initial.Invested,$P1Shipments,$P1Price
'Weighted = {0:F8}' -f (Get-Weighted $values)
'Exar normalized operating ROIC FY25={0:P2} (ending book) LTM={1:P2} (average book)' -f ($ExarPriorEbit*[decimal]0.65/$ExarPriorInvested),($ExarLtmEbit*[decimal]0.65/(($ExarPriorInvested+$ExarLatestInvested)/2))
foreach ($value in $values) {
    $minus = Get-Case $value.Id $Base ($RequiredReturn-[decimal]0.01)
    $plus = Get-Case $value.Id $Base ($RequiredReturn+[decimal]0.01)
    $debt = Get-Case $value.Id $Base -NoBorrow
    $held = Get-Case $value.Id $Base -Freeze
    '{0} {1} Base={2:F6} Raw={3:F6} Minus={4:F6} Plus={5:F6} NoDraw={6:F6} Held={7:F6}' -f $value.Id,$value.Name,$value.Value,$value.Raw,$minus.Value,$plus.Value,$debt.Value,$held.Value
    if ($value.Id -eq 'F') {
        'Recovery before floor M={0:F4} LAR Exar recovery={1:F4}' -f $value.Residual,$value.ExarRecovery
        continue
    }
    '  FlowPV={0:F4} TerminalPV={1:F4} OptionPV={2:F4} TerminalRev={3:F4} TermNOPAT={4:F4} TermNI={5:F4} TermInvest={6:F4} TermBorrow={7:F4} TermCash={8:F4} R={9:F4} Reinvest={10:F4} TerminalValue={11:F4}' -f $value.CashPV,$value.TerminalPV,$value.NoteOptionPV,$value.TermRevenue,$value.TermNOPAT,$value.TermNI,$value.TermInvest,$value.TermBorrow,$value.TermCash,$value.R,$value.TermReinvestment,$value.TermValue
    if ($Schedules) {
        $value.Rows | ForEach-Object {
            $result = $_
            ($result.PSObject.Properties | ForEach-Object { '{0}={1:F3}' -f $_.Name,$_.Value }) -join ' '
        }
    }
    if ($Export) {
        $value.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot ('02-model-schedule-'+$value.Id+'.csv'))
    }
}

# Test each independent evidence-supported range with the same valuation path.
$Ranges = @(
    @{ Name='MiddlePrice'; Low=13; High=17 }
    @{ Name='LowPrice'; Low=9; High=11 }
    @{ Name='HighPrice'; Low=18; High=24 }
    @{ Name='MiddlePeak'; Low=22; High=40 }
    @{ Name='LowPeak'; Low=19; High=35 }
    @{ Name='HighPeak'; Low=28; High=50 }
    @{ Name='ExarC1'; Low=5.4; High=6.7 }
    @{ Name='PpgC1'; Low=5.0; High=6.6 }
    @{ Name='ExarFullBudget'; Low=1013; High=1450 }
    @{ Name='ExarModuleBudget'; Low=170; High=300 }
    @{ Name='PpgFirstBudget'; Low=1124; High=1650 }
    @{ Name='PpgFullBudget'; Low=3301; High=4350 }
    @{ Name='PpgSchedule'; Low=-1; High=1 }
    @{ Name='ExarExpansionDelivery'; Low=.85; High=1.05 }
    @{ Name='PpgSaleableYield'; Low=.80; High=1.10 }
    @{ Name='LowPriceParentRefinancing'; Low=0; High=80 }
    @{ Name='Growth'; Low=.01; High=.03 }
    @{ Name='ReturnNewCapital'; Low=$RequiredReturn; High=.14 }
    @{ Name='Stage1Tax'; Low=.30; High=.35 }
    @{ Name='NewTax'; Low=.25; High=.35 }
    @{ Name='OpeningTaxCredit'; Low=0; High=12.09 }
    @{ Name='ExarInventory'; Low=180; High=250 }
    @{ Name='ProjectRefi'; Low=.06; High=.09 }
    @{ Name='ParentRefi'; Low=.06; High=.09 }
    @{ Name='MinimumParentCash'; Low=15; High=35 }
    @{ Name='RestrictedExarVolume'; Low=20; High=30 }
    @{ Name='ExarSustain'; Low=.45; High=.90 }
    @{ Name='PpgSustain'; Low=.324; High=.70 }
)
$ranked = foreach ($range in $Ranges) {
    $low = $Base.Clone()
    $high = $Base.Clone()
    $low[$range.Name] = [decimal]$range.Low
    $high[$range.Name] = [decimal]$range.High
    [decimal]$lowValue = Get-Weighted @(Get-AllCases $low)
    [decimal]$highValue = Get-Weighted @(Get-AllCases $high)
    [pscustomobject]@{ Assumption=$range.Name; Low=$range.Low; High=$range.High; LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($highValue-$lowValue) }
}
$ranked | Sort-Object Span -Descending | ForEach-Object {
    'Range {0}: [{1},{2}] -> [{3:F6},{4:F6}] span {5:F6}' -f $_.Assumption,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Span
}

