param(
    [ValidateSet('Final','Checkpoint')][string]$Set = 'Final',
    [string]$Assumption,
    [decimal]$Value,
    [switch]$Scan,
    [switch]$WriteFiles
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ([decimal]'1.10' * [decimal]'1.10' -ne [decimal]'1.21') {
    throw 'Decimal multiplication check failed'
}

function Get-Factor([decimal]$growth, [int]$years) {
    [decimal]$factor = 1
    for ($year = 0; $year -lt $years; $year++) { $factor *= (1 + $growth) }
    $factor
}

function Get-Unit([int]$year, [object[]]$anchors, [decimal]$lastGrowth) {
    [decimal]$first = $anchors[0]
    [decimal]$fifth = $anchors[1]
    [decimal]$tenth = $anchors[2]
    if ($year -le 5) { return $first + ($fifth - $first) * ($year - 1) / 4 }
    if ($year -eq 10) { return $tenth }
    $ninth = $tenth / (1 + $lastGrowth)
    return $fifth + ($ninth - $fifth) * ($year - 5) / 4
}

function Get-PriceFactors([decimal]$early, [decimal]$late) {
    [decimal]$factor = 1
    for ($year = 1; $year -le 10; $year++) {
        [decimal]$fade = [math]::Max(0, $year - 5) / [decimal]5
        $factor *= 1 + $early + $fade * ($late - $early)
        $factor
    }
}

function Get-Inputs([string]$version, [string]$changed, [decimal]$newValue) {
    $settings = @{}
    foreach ($key in $assumptions.Keys) { $settings[$key] = [decimal]$assumptions[$key][$version] }
    $settings.PremiumMix = $premiumMix[$version]
    if ($changed) {
        if (!$settings.ContainsKey($changed)) { throw "Unknown assumption $changed" }
        $settings[$changed] = $newValue
    }
    return $settings
}

function Get-Constants($settings) {
    $startExcess = [math]::Max([decimal]0, $cashParent - $settings.Liquidity)
    $bridge = ($quarterCfo - $quarterCapex) * $elapsedQ4 - $novDividend
    $cashBeforeDistribution = $cashParent + $bridge
    $valuationExcess = [math]::Max([decimal]0, $cashBeforeDistribution - $settings.Liquidity)
    $liquidityShortfall = [math]::Max([decimal]0, $settings.Liquidity - $cashBeforeDistribution)
    $capital = $openingDebt + $filedEquity + $retirementClaim + $capitalizedDividendPayable - $startExcess
    return @{
        Excess = $valuationExcess; SepExcess = $startExcess; CashBridge = $bridge
        ParentCash = $cashBeforeDistribution; LiquidityShortfall = $liquidityShortfall
        Invested = $capital; L = $openingDebt / $capital
    }
}

function Get-Calendar($case, $a) {
    # Base rates by line are split into member/claim volume and realized payment/mix.
    $maPrice = Get-PriceFactors ([decimal]'.052' + $a.PremiumTrend) ([decimal]'.027')
    $pdpPrice = Get-PriceFactors ([decimal]'.050' + $a.PremiumTrend) ([decimal]'.025')
    $supplementPrice = Get-PriceFactors ([decimal]'.045' + $a.PremiumTrend) ([decimal]'.030')
    $medicaidPrice = Get-PriceFactors ([decimal]'.048' + $a.PremiumTrend) ([decimal]'.030')
    $commercialPrice = Get-PriceFactors ([decimal]'.060' + $a.PremiumTrend) ([decimal]'.030')
    $ascPrice = Get-PriceFactors ([decimal]'.033') ([decimal]'.025')
    $networkPrice = Get-PriceFactors ([decimal]'.034') ([decimal]'.026')
    $specialtyPrice = Get-PriceFactors ($a.Specialty + [decimal]$case.SpecialtyAdd) ([decimal]'.031')
    $retailPrice = Get-PriceFactors $a.DrugPrice ([decimal]'.026')
    $unitInflation = Get-PriceFactors ([decimal]'.023') ([decimal]'.022')
    $assessmentPrice = Get-PriceFactors ([decimal]'.027') ([decimal]'.023')
    $amortSchedule = @(1.65,1.53,1.42,1.30,1.17,1.03,0.90,0.76,0.62,0.52)
    $supplementMembers = @(1.12,0.99,0.92)
    $mix = $a.PremiumMix
    $annualMBR = @(0.889,0.894,0.890,0.889,0.888,0.889,0.890,0.892,0.893,0.894)
    $openingPremium = [decimal]136
    $oldCorpPortfolioIncome = [decimal]'0.31'
    $clinicalVisitsBase = [decimal]'5'

    for ($year = 1; $year -le 10; $year++) {
        $idx = $year - 1
        [decimal]$phase = [math]::Min([decimal]1, [decimal]($year - 1) / 4)
        [decimal]$fade = [math]::Max([decimal]0,[decimal]($year - 5)/5)
        $maLives = (Get-Unit $year $case.MA 0.012) * (1 + ($a.MAMembership - 1) * $phase)
        $pdpLives = Get-Unit $year $case.PDP -0.005
        $supplementLives = Get-Unit $year $supplementMembers -0.008
        $medicaidLives = Get-Unit $year $case.Medicaid -0.005
        $commercialLives = Get-Unit $year $case.Commercial 0.006
        $ascLives = Get-Unit $year $case.ASC 0.012
        $maAdjustment = 1 - $(if ($case.Id -eq 'S5') { [decimal]'0.07' * $phase } else { [decimal]0 })
        $maPremium = $maLives * ([decimal]$mix.MA/[decimal]'4.23') * $maPrice[$idx] * $maAdjustment
        $pdpPremium = $pdpLives * ([decimal]$mix.PDP/[decimal]'3.858') * $pdpPrice[$idx]
        $supplementPremium = $supplementLives * ([decimal]$mix.Supplement/[decimal]'1.164') * $supplementPrice[$idx]
        $medicaidPremium = $medicaidLives * ([decimal]$mix.Medicaid/[decimal]'1.96') * $medicaidPrice[$idx]
        $commercialPremium = $commercialLives * ([decimal]$mix.Commercial/[decimal]'2.565') * $commercialPrice[$idx]
        $premiums = $maPremium + $pdpPremium + $supplementPremium + $medicaidPremium + $commercialPremium
        $adminSales = $ascLives * ([decimal]'7.85'/[decimal]'16.2') * $ascPrice[$idx]
        $fundedReserves = ([decimal]'16.858' + [decimal]'0.904' + [decimal]'4.231') * $premiums/$openingPremium
        $portfolio = [decimal]$balance.Portfolio + $fundedReserves - [decimal]'21.993' +
            $a.RegCapital * ($premiums - $openingPremium)
        $investmentIncome = ($portfolio - [decimal]'4.215') * $a.PortfolioYield
        $benefitRev = $premiums + $adminSales + $investmentIncome
        $mbr = [decimal]$annualMBR[$idx] + ($a.MBR - [decimal]'0.894') * ([decimal]'0.55' + [decimal]'0.45' * $fade) + [decimal]$case.MbrShift * $phase
        if ($case.Id -eq 'S5' -and $year -in @(2,3)) { $mbr += [decimal]'0.004' }
        $insuranceClaims = $premiums * $mbr
        $adminRatio = [decimal]'0.109' - [decimal]'0.004' * $phase + ($a.Admin - [decimal]'0.105') * $phase
        $cashAdminCost = $premiums * $adminRatio + ($ascLives * [decimal]'0.142' * $unitInflation[$idx])

        $pbmUnits = (Get-Unit $year $case.Claims $(if ($case.Id -eq 'S3') { -0.005 } else { 0.012 })) *
            (1 + ($a.ContractFills - 1) * $phase)
        $rxUnits = (Get-Unit $year $case.Fills $(if ($case.Id -eq 'S3') { 0.005 } else { 0.012 })) *
            (1 + ($a.ContractFills - 1) * $phase * [decimal]'0.55')
        $pbmGrossAdjustment = 1 - $(if ($case.Id -eq 'S3') { $a.S3Gross * $phase } else { [decimal]0 })
        $networkSales = $pbmUnits * ([decimal]'106.9'/[decimal]'1.905') * $networkPrice[$idx] * $pbmGrossAdjustment
        $specialtySales = $pbmUnits * ([decimal]'89.3'/[decimal]'1.905') * $specialtyPrice[$idx] * $pbmGrossAdjustment
        $pbmSales = $networkSales + $specialtySales
        $cashGrossPbm = $pbmUnits * $a.PbmUnit * $unitInflation[$idx] * (1 + ([decimal]$case.PbmFactor - 1) * $phase)
        $pbmIngredientCost = $pbmSales - $cashGrossPbm
        $pbmAdminCost = $pbmUnits * $a.PBMService * $unitInflation[$idx]
        $oakPatients = (Get-Unit $year $case.Care 0.012) * (1 + ($a.CareVolume - 1) * $phase)
        $signifyVisits = (Get-Unit $year $case.Assess 0.012) * (1 + ($a.CareVolume - 1) * $phase)
        $capitation = $oakPatients * [decimal]'13.2' * $maPrice[$idx] * $maAdjustment
        $signifySales = $signifyVisits * [decimal]'0.45' * $assessmentPrice[$idx]
        $otherCareSales = [decimal]'2.18' * $assessmentPrice[$idx]
        $careSales = $capitation + $signifySales + $otherCareSales
        $clinicClaimCost = $capitation * ($a.CareMBR + $(if ($case.Id -eq 'S5') { [decimal]'0.025' * (1 - $fade) } else { [decimal]0 }))
        $careStaffCost = $oakPatients * [decimal]'1.73' * $unitInflation[$idx] +
            $signifySales * [decimal]'0.78' + $otherCareSales * [decimal]'0.85'
        $serviceRev = $pbmSales + $careSales

        $pharmacySales = $rxUnits * ([decimal]'114.8'/[decimal]'1.865') * $retailPrice[$idx]
        $frontVisits = Get-Factor ([decimal]'0.002' + ([decimal]$case.RetailFactor - 1) * [decimal]'0.12') $year
        $frontBasket = [decimal]'20.75' * $assessmentPrice[$idx]
        $frontSales = $frontVisits * $frontBasket
        $communityVisits = $clinicalVisitsBase * (Get-Factor ([decimal]'0.012') $year)
        $communitySales = $communityVisits * [decimal]'0.49' * $unitInflation[$idx]
        $retailRev = $pharmacySales + $frontSales + $communitySales
        $rxUnitSpread = $a.RetailUnit * $unitInflation[$idx] * (1 + ([decimal]$case.RetailFactor - 1) * $phase)
        $ingredientRetail = $pharmacySales - ($rxUnits * $rxUnitSpread)
        $frontCost = $frontSales * [decimal]'0.69'
        $storeFootprint = 1 + [decimal]'0.43' * ($rxUnits/[decimal]'1.865' - 1)
        $retailCashCosts = ([decimal]'12.70' * $storeFootprint + [decimal]'4.00' * $rxUnits +
            [decimal]'0.79') * $unitInflation[$idx] * (1 + ($a.StoreCosts - 1) * $phase) + $communitySales * [decimal]'0.67'
        $corpRev = [decimal]'0.30' * (Get-Factor ([decimal]'-0.025') $year) + $oldCorpPortfolioIncome
        $elimination = [decimal]'70.25' * (1 - [decimal]$case.ElimEnd +
            [decimal]$case.ElimEnd * ($pharmacySales/[decimal]'114.8')) * (1 + [decimal]'0.27' * ($pbmUnits/[decimal]'1.905' - 1))
        if ($case.Id -eq 'S3') { $elimination *= 1 - [decimal]'0.10' * $phase }
        $revenue = $benefitRev + $serviceRev + $retailRev + $corpRev - $elimination

        # Store, IT, claims, and clinical capital. Acquisition amortization uses a runoff.
        $capexRatio = [decimal]'0.0076' + ($a.Capex - [decimal]'0.0076') * $fade + [decimal]$case.CapexAdd * $phase
        if ($case.Id -ne 'S4' -and $year -in @(2,3)) { $capexRatio += [decimal]'0.00065' }
        $capex = $revenue * $capexRatio
        $dep = $revenue * ([decimal]'0.0067' + ($a.Dep - [decimal]'0.0067') * $fade)
        [decimal]$amort = $amortSchedule[$idx]
        $sbc = $revenue * [decimal]'0.00194'
        $benefitEBIT = $benefitRev - $insuranceClaims - $cashAdminCost - [decimal]'0.18' * $dep -
            [decimal]'0.54' * $amort - [decimal]'0.23' * $sbc
        $servicesEBIT = $serviceRev - $pbmIngredientCost - $pbmAdminCost - $clinicClaimCost - $careStaffCost -
            [decimal]'0.29' * $dep - [decimal]'0.32' * $amort - [decimal]'0.24' * $sbc
        $retailEBIT = $retailRev - $ingredientRetail - $frontCost - $retailCashCosts -
            [decimal]'0.46' * $dep - [decimal]'0.14' * $amort - [decimal]'0.28' * $sbc
        $standalone = $(if ($case.Id -ne 'S4' -and $year -ge 2) { $a.Standalone * $unitInflation[$idx] } else { [decimal]0 })
        $corpCashCost = [decimal]'2.40' * $unitInflation[$idx] + $standalone
        $corpEBIT = $corpRev - $corpCashCost - [decimal]'0.07' * $dep - [decimal]'0.25' * $sbc
        # Any investment income on excess cash is excluded. CorpRev includes base
        # matched reserve/rundown income only. Declining base cost efficiency offsets inflation.
        $ebit = $benefitEBIT + $servicesEBIT + $retailEBIT + $corpEBIT
        $productCost = $pbmIngredientCost + $ingredientRetail + $frontCost - $elimination
        [pscustomobject]@{
            Year=$year; Revenue=$revenue; Benefits=$benefitRev; Services=$serviceRev; Retail=$retailRev; Corp=$corpRev
            Eliminations=$elimination; MBR=$mbr; Premium=$premiums; MA=$maLives; PDP=$pdpLives; Medicaid=$medicaidLives; Supplement=$supplementLives
            Commercial=$commercialLives; ASC=$ascLives; PBMUnits=$pbmUnits; Fills=$rxUnits
            NetworkSales=$networkSales; SpecialtySales=$specialtySales; CareSales=$careSales
            RxSales=$pharmacySales; FrontSales=$frontSales; OtherRetail=$communitySales
            UnitPBMGross=$cashGrossPbm/$pbmUnits; UnitRxGross=$rxUnitSpread
            InsuranceClaims=$insuranceClaims; CashAdminCost=$cashAdminCost; PBMProduct=$pbmIngredientCost
            PBMAdmin=$pbmAdminCost; CareMedical=$clinicClaimCost; CareAdmin=$careStaffCost
            RetailProduct=$ingredientRetail + $frontCost; RetailAdmin=$retailCashCosts; CorpCash=$corpCashCost
            BenefitEBIT=$benefitEBIT; ServicesEBIT=$servicesEBIT; RetailEBIT=$retailEBIT; CorpEBIT=$corpEBIT
            EBIT=$ebit; Capex=$capex; Dep=$dep; Amort=$amort; SBC=$sbc
            Portfolio=$portfolio; ProductCost=$productCost
            LongInsurance=[decimal]$balance.InsuranceLong * $premiums/$openingPremium
        }
    }
}

function Get-Q4 {
    $q = @{}
    foreach ($key in $reported9M.Keys) { $q[$key] = [decimal]$anchor[$key] - [decimal]$reported9M[$key] }
    # Difference between quarterly adjusted and normalized GAAP excludes legacy
    # items and keeps SBC. Exclude earnings on excess cash.
    $q.BenefitEBIT = $q.BenefitsAdj - [decimal]'0.54' * $q.Amort
    $q.ServicesEBIT = $q.ServicesAdj - [decimal]'0.32' * $q.Amort
    $q.RetailEBIT = $q.RetailAdj - [decimal]'0.14' * $q.Amort
    $q.CorpEBIT = $q.CorpAdj - [decimal]'0.023'
    $q.EBIT = $q.BenefitEBIT + $q.ServicesEBIT + $q.RetailEBIT + $q.CorpEBIT
    $q
}

function Get-Forecast($case, $a, [decimal]$discount, [string]$mode) {
    $constants = Get-Constants $a
    $q = Get-Q4
    $calendar = @(Get-Calendar $case $a)
    [decimal]$debt = $openingDebt
    [decimal]$ownerEquity = $constants.Invested - $debt - $retirementClaim
    [decimal]$fixed = $balance.Fixed
    [decimal]$intangibles = $balance.Intangibles
    [decimal]$portfolio = $balance.Portfolio
    [decimal]$ltInsurance = $balance.InsuranceLong
    [decimal]$opCash = $cashTotal - $constants.SepExcess
    [decimal]$otherLT = [decimal]$balance.OtherLTAsset - $balance.OtherLTLiab - $balance.DeferredTax + $retirementClaim
    [decimal]$netLease = [decimal]$balance.LeaseAsset - $balance.LeaseLiab
    [decimal]$baseOtherWC = [decimal]$balance.OtherCurrentAsset - $balance.OtherCurrentLiab + $capitalizedDividendPayable
    [decimal]$netWC = [decimal]$balance.Receivables + $balance.Inventory - $balance.TradePayable -
        $balance.PharmacyPayable - $balance.CarePayable - $balance.InsuranceCurrent +
        $baseOtherWC
    [decimal]$openAssets = $fixed + $intangibles + $portfolio - $ltInsurance + $opCash + $otherLT + $netLease + $netWC + $balance.Goodwill
    if ([math]::Abs($openAssets - $constants.Invested) -gt [decimal]'0.000001') { throw "Opening balance does not tie $openAssets" }
    [decimal]$previousRevenue = $anchor.Revenue
    [decimal]$discountFactor = 1
    [decimal]$annualDiscountFactor = 1 / (1 + $discount)
    [decimal]$pv = 0
    $rows = @()
    $legacyCouponShare = @(1.00,0.94,0.86,0.80,0.73,0.66,0.60,0.54,0.48,0.42,0.37)
    for ($year = 1; $year -le 10; $year++) {
        $cal = $calendar[$year - 1]
        $ann = @{}
        foreach ($name in @('Revenue','Benefits','Services','Retail','Corp','Eliminations','BenefitEBIT',
            'ServicesEBIT','RetailEBIT','CorpEBIT','EBIT','Capex','Dep','Amort','SBC')) {
            if ($year -eq 1) {
                $ann[$name] = [decimal]$cal.$name * (1 - [decimal]16/365) + [decimal]$q[$name] * $lastQ4Days
            } else {
                $ann[$name] = [decimal]$cal.$name * (1 - [decimal]16/365) + [decimal]$calendar[$year - 2].$name * ([decimal]16/365)
            }
        }
        [decimal]$transition = 0
        if ($case.Id -ne 'S4' -and $year -le 4) {
            $transition = $a.Transition * [decimal](@(0.18,0.50,0.25,0.07)[$year-1])
        }
        if ($case.Id -eq 'S4' -and $year -le 2) { $transition = $a.Transition * [decimal]'0.16' }
        if ($case.Id -eq 'S3' -and $year -ge 2 -and $year -le 5) { $transition += [decimal]'0.24' }
        if ($case.Id -eq 'S5' -and $year -ge 2 -and $year -le 4) { $transition += [decimal]'0.16' }
        [decimal]$revenue = $ann.Revenue
        [decimal]$occEBIT = $ann.EBIT
        [decimal]$capex = $ann.Capex
        [decimal]$dep = $ann.Dep
        [decimal]$amort = $ann.Amort
        [decimal]$depreciation = $dep + $amort
        $ar = $revenue * $a.DaysAR / 365
        $inventory = [decimal]$balance.Inventory * $cal.ProductCost / [decimal]234
        $tradeAP = [decimal]$balance.TradePayable * $cal.ProductCost / [decimal]234
        $pharmacyAP = [decimal]$balance.PharmacyPayable * ($cal.NetworkSales + $cal.SpecialtySales) / [decimal]'196.2'
        $healthAP = [decimal]$balance.CarePayable * $cal.InsuranceClaims / ([decimal]136 * [decimal]'0.8965')
        $insuranceAP = [decimal]$balance.InsuranceCurrent * $cal.Premium / 136
        $otherWC = $baseOtherWC * ([decimal]'0.38' + [decimal]'0.62' * $revenue/$anchor.Revenue)
        $timing = $a.Reversal * $(if ($year -eq 1) { [decimal]'0.70' } elseif ($year -eq 2) { [decimal]1 } else { [decimal]1 })
        $closingWC = $ar + $inventory - $tradeAP - $pharmacyAP - $healthAP - $insuranceAP + $otherWC + $timing
        if ($mode -eq 'Freeze' -and $year -gt 5) {
            $hold = $rows[4]
            $occEBIT = $revenue * $hold.RecurringMargin
            $capex = $revenue * $hold.Capex/$hold.Revenue
            $dep = $revenue * $hold.Dep/$hold.Revenue
            $amort = $revenue * $hold.Amort/$hold.Revenue
            $depreciation = $dep + $amort
            $closingWC = $revenue * $hold.WC/$hold.Revenue
            foreach ($segment in @('BenefitEBIT','ServicesEBIT','RetailEBIT','CorpEBIT')) {
                $ann[$segment] = $revenue * $hold.$segment/$hold.Revenue
            }
        }
        $wcInvest = $closingWC - $netWC
        $endingPortfolio = $cal.Portfolio
        $endingLongInsurance = $cal.LongInsurance
        $endingCash = $opCash + ($cashTotal - $constants.SepExcess) * ($revenue - $previousRevenue)/$anchor.Revenue
        $filePurchases = [decimal]'0.15' * $revenue/$anchor.Revenue
        if ($case.Id -eq 'S2' -and $year -in @(2,3,4,5)) { $filePurchases += [decimal]'0.12' }
        # Settlement drawdowns of opening accruals move other operating capital.
        # The $315m October settlement is already absorbed in the opening cash bridge.
        $legalCash = [decimal]'0.38'
        if ($year -eq 1) { $legalCash += [decimal]'0.130' }
        if ($year -eq 2) { $legalCash += [decimal]'0.063' }
        if ($year -eq 3) { $legalCash += [decimal]'0.291' }
        if ($year -gt 8) { $legalCash = [decimal]'0.25' }
        $otherInvest = $endingPortfolio - $portfolio - ($endingLongInsurance - $ltInsurance) +
            ($endingCash - $opCash) + $filePurchases + $legalCash
        $netInvest = $capex - $depreciation + $wcInvest + $otherInvest
        $borrowing = $(if ($mode -eq 'NoBorrow') { [decimal]0 } else { $constants.L * $netInvest })
        [decimal]$oldShare = $legacyCouponShare[$year-1]
        $coupon = $oldShare * [decimal]'0.05075' + (1-$oldShare) * ($a.Refi + [decimal]$case.DebtAdd)
        $interest = $debt * $coupon
        $ebit = $occEBIT - $transition
        $pretax = $ebit - $interest
        $incomeTax = $pretax * $a.Tax
        $taxCredit = $(if ($year -eq 1) { $a.CarryCash * [decimal]'0.60' }
            elseif ($year -eq 2) { $a.CarryCash * [decimal]'0.40' } else { [decimal]0 })
        $minority = [decimal]'0.034' * $revenue/$anchor.Revenue
        $commonIncome = $pretax - $incomeTax - $minority
        $cashTaxCommonIncome = $commonIncome + $taxCredit
        $ownerCF = $cashTaxCommonIncome - $netInvest + $borrowing
        $debt += $borrowing
        $fixed += $capex - $dep
        $intangibles += $filePurchases - $amort
        $otherLT += $legalCash
        $portfolio = $endingPortfolio
        $ltInsurance = $endingLongInsurance
        $opCash = $endingCash
        $netWC = $closingWC
        $ownerEquity += $cashTaxCommonIncome - $ownerCF
        $opAssets = $fixed + $intangibles + $portfolio - $ltInsurance + $opCash + $otherLT + $netLease + $netWC + $balance.Goodwill
        $balanceGap = $opAssets - $debt - $ownerEquity - $retirementClaim
        if ([math]::Abs($balanceGap) -gt [decimal]'0.000001') { throw "Unbalanced $($case.Id) P$year, $balanceGap" }
        $discountFactor *= $annualDiscountFactor
        $pv += $ownerCF * $discountFactor
        $rows += [pscustomobject]@{
            ID=$case.Id; Year=$year; Revenue=$revenue; Growth=$revenue/$previousRevenue-1
            Benefits=$ann.Benefits; Services=$ann.Services; Retail=$ann.Retail; Corp=$ann.Corp; Eliminations=$ann.Eliminations
            BenefitEBIT=$ann.BenefitEBIT; ServicesEBIT=$ann.ServicesEBIT; RetailEBIT=$ann.RetailEBIT; CorpEBIT=$ann.CorpEBIT
            Transition=$transition; EBIT=$ebit; RecurringMargin=$occEBIT/$revenue; Margin=$ebit/$revenue
            MA=$cal.MA; PDP=$cal.PDP; Medicaid=$cal.Medicaid; ASC=$cal.ASC; Commercial=$cal.Commercial; Supplement=$cal.Supplement
            Premium=$cal.Premium; MBR=$cal.MBR; Claims=$cal.InsuranceClaims; InsuranceCashAdmin=$cal.CashAdminCost
            PBMScripts=$cal.PBMUnits; PBMUnitContribution=$cal.UnitPBMGross; NetworkSales=$cal.NetworkSales
            SpecialtySales=$cal.SpecialtySales; PBMProduct=$cal.PBMProduct; PBMAdmin=$cal.PBMAdmin
            CareSales=$cal.CareSales; CareMedical=$cal.CareMedical; CareAdmin=$cal.CareAdmin
            Fills=$cal.Fills; RxUnitContribution=$cal.UnitRxGross; RxSales=$cal.RxSales; FrontSales=$cal.FrontSales
            RetailProduct=$cal.RetailProduct; RetailAdmin=$cal.RetailAdmin; CorpCashCosts=$cal.CorpCash
            Interest=$interest; Pretax=$pretax; Tax=$incomeTax; CashTaxCredit=$taxCredit; Minority=$minority
            NICommon=$commonIncome; CashNICommon=$cashTaxCommonIncome; SBC=$ann.SBC; Dep=$dep; Amort=$amort; DA=$depreciation; Capex=$capex
            AR=$ar; Inventory=$inventory; TradeAP=$tradeAP; PharmacyAP=$pharmacyAP; HealthAP=$healthAP
            InsuranceAP=$insuranceAP; OtherWC=$otherWC+$timing; WC=$netWC; WCInvestment=$wcInvest
            OtherInvestment=$otherInvest; FilePurchases=$filePurchases; LegacyCash=$legalCash
            NetInvestment=$netInvest; Borrowing=$borrowing; OwnerCF=$ownerCF; DF=$discountFactor; PV=$ownerCF*$discountFactor
            Debt=$debt; Fixed=$fixed; Intangibles=$intangibles; Goodwill=$balance.Goodwill; Portfolio=$portfolio
            InsuranceLT=$ltInsurance; OperCash=$opCash; OtherLTNet=$otherLT; NetOperatingLease=$netLease
            NetOperatingAssets=$opAssets; TotalBookEquity=$ownerEquity; BalanceResidual=$balanceGap
        }
        $previousRevenue = $revenue
    }
    $last = $rows[9]
    $g = $a.TerminalG
    if ($g -ge $discount) { throw 'Terminal growth must be below the discount rate' }
    # M1 is not demonstrably durable for enough operating profit beyond year 10.
    $R = $discount
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.RecurringMargin
    $terminalNOPAT = $terminalEBIT * (1 - $a.Tax)
    $terminalReinvestment = $terminalNOPAT * $g / $R
    $terminalCoupon = [decimal]$legacyCouponShare[10] * [decimal]'0.05075' +
        (1-[decimal]$legacyCouponShare[10]) * ($a.Refi+[decimal]$case.DebtAdd)
    $terminalInterest = $debt * $terminalCoupon
    $terminalNI = ($terminalEBIT - $terminalInterest) * (1 - $a.Tax) - $last.Minority * (1+$g)
    $terminalBorrow = $(if ($mode -eq 'NoBorrow') { [decimal]0 } else { $constants.L * $terminalReinvestment })
    $terminalOwner = $terminalNI - $terminalReinvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($discount - $g)
    $pvTerminal = $terminalValue * $discountFactor
    $equity = $pv + $pvTerminal + $constants.Excess - $retirementClaim - $constants.LiquidityShortfall
    $raw = $equity/$shares
    return @{
        Rows=$rows; Calendar=$calendar; Q4=$q; ID=$case.Id; Name=$case.Name; P=[decimal]$case.P
        LastMargin=$last.RecurringMargin; R=$R; G=$g; ReinvestmentShare=$g/$R
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; NOPAT=$terminalNOPAT
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNI
        TerminalReinvestment=$terminalReinvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner
        TV=$terminalValue; PVTV=$pvTerminal; PVExplicit=$pv; Raw=$raw; Price=[math]::Max([decimal]0,$raw)
    }
}

function Get-Recovery([decimal]$discount) {
    $sale = [decimal]$recovery.EBITDA * [decimal]$recovery.Multiple
    $unfloored = $sale - [decimal]$recovery.Costs - [decimal]$recovery.OldDebt - [decimal]$recovery.OldRetirement
    $raw = $unfloored / (Get-Factor $discount $recovery.Period) / $shares
    return @{ID='S6'; Name='Creditor Restructuring'; P=[decimal]$recovery.P; Raw=$raw
        Price=[math]::Max([decimal]0,$raw); Sale=$sale; Waterfall=$unfloored}
}

function Get-Weighted($a, [decimal]$discount, [string]$mode) {
    $total = [decimal]0
    foreach ($case in $cases) {
        $caseValue = Get-Forecast $case $a $discount $mode
        $total += $caseValue.Price * $caseValue.P
    }
    $failed = Get-Recovery $discount
    $total + $failed.Price * $failed.P
}

$settings = Get-Inputs $Set $Assumption $Value
$constants = Get-Constants $settings
$probability = [decimal]$recovery.P
foreach ($case in $cases) { $probability += [decimal]$case.P }
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one' }

if ($Scan) {
    $scanResults = foreach ($key in $assumptions.Keys) {
        $x = $assumptions[$key]
        $low = Get-Weighted (Get-Inputs $Set $key ([decimal]$x.Low)) $baseRate 'Base'
        $high = Get-Weighted (Get-Inputs $Set $key ([decimal]$x.High)) $baseRate 'Base'
        [pscustomobject]@{Assumption=$key; Low=[decimal]$x.Low; High=[decimal]$x.High; LowValue=$low
            HighValue=$high; Swing=[math]::Abs($high-$low)}
    }
    $ranked = @($scanResults | Sort-Object Swing -Descending)
    if ($WriteFiles) { $ranked | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-scan-$Set.csv") -NoTypeInformation -Encoding UTF8 }
    $ranked | Format-Table -AutoSize
    return
}

'Decimal check: 100 / 1.10 / 1.10 = {0:N6}' -f ([decimal]100/(Get-Factor ([decimal]'0.1') 2))
'r={0}; excess={1:N6}; Sep invested capital={2:N6}; L={3:N10}; Dec parent cash={4:N6}; cash bridge={5:N6}' -f $baseRate,$constants.Excess,$constants.Invested,$constants.L,$constants.ParentCash,$constants.CashBridge
$historicalResults = for ($i=0; $i -lt 4; $i++) {
    $startCapital = [decimal]$historicalDebt[$i] + $historicalEquity[$i]
    $endCapital = [decimal]$historicalDebt[$i+1] + $historicalEquity[$i+1]
    $averageCapital = ($startCapital+$endCapital)/2
    [pscustomobject]@{
        Period=@('FY23','FY24','FY25','TTM26')[$i]
        AverageCapital=$averageCapital
        GAAP_ROIC=[decimal]$historicalOpexIncome[$i]*(1-$settings.Tax)/$averageCapital
        Adj_ROIC=[decimal]$historicalAdjIncome[$i]*(1-$settings.Tax)/$averageCapital
    }
}
$historicalResults | Format-Table -AutoSize
$results = foreach ($case in $cases) { Get-Forecast $case $settings $baseRate 'Base' }
if ($WriteFiles) {
    $results | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedules-$Set.csv") -NoTypeInformation -Encoding UTF8
}
$display = foreach ($result in $results) {
    $p5 = $result.Rows[4]
    $p10 = $result.Rows[9]
    [pscustomobject]@{
        ID=$result.ID; P=$result.P; P1=$result.Rows[0].Revenue; P1EBIT=$result.Rows[0].EBIT
        P5=$p5.Revenue; Gap5=$p5.Revenue/[decimal]$market[$result.ID][0]-1
        P10=$p10.Revenue; Gap10=$p10.Revenue/[decimal]$market[$result.ID][1]-1
        Growth10=$p10.Growth; Margin10=$p10.Margin; PVExplicit=$result.PVExplicit; PVTerminal=$result.PVTV
        Raw=$result.Raw; Price=$result.Price
    }
}
$display | Format-Table -AutoSize
if ($WriteFiles) { $display | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-values-$Set.csv") -NoTypeInformation -Encoding UTF8 }
$terminal = foreach ($r in $results) {
    [pscustomobject]@{
        ID=$r.ID; R=$r.R; G=$r.G; ReinvestmentShare=$r.ReinvestmentShare
        Revenue=$r.TerminalRevenue; EBIT=$r.TerminalEBIT; NOPAT=$r.NOPAT; Interest=$r.TerminalInterest
        Income=$r.TerminalNI; Reinvestment=$r.TerminalReinvestment; Borrow=$r.TerminalBorrow; OwnerCF=$r.TerminalOwner
        Value=$r.TV; PV=$r.PVTV
    }
}
if ($WriteFiles) { $terminal | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-terminal-$Set.csv") -NoTypeInformation -Encoding UTF8 }
$terminal | Format-Table -AutoSize
$failed = Get-Recovery $baseRate
'S6 sale {0:N3}; common waterfall before floor {1:N3}; unfloored per share {2:N4}' -f $failed.Sale,$failed.Waterfall,$failed.Raw

$sensitivities = foreach ($case in $cases) {
    $minus = Get-Forecast $case $settings ($baseRate-[decimal]'0.01') 'Base'
    $plus = Get-Forecast $case $settings ($baseRate+[decimal]'0.01') 'Base'
    $unlevered = Get-Forecast $case $settings $baseRate 'NoBorrow'
    $freeze = Get-Forecast $case $settings $baseRate 'Freeze'
    [pscustomobject]@{ID=$case.Id; Probability=[decimal]$case.P; Minus100=$minus.Price; Plus100=$plus.Price
        NoBorrow=$unlevered.Price; PreFade=$freeze.Price}
}
$sensitivities += [pscustomobject]@{ID='S6'; Probability=$failed.P; Minus100=0; Plus100=0; NoBorrow=0; PreFade=0}
if ($WriteFiles) { $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-sensitivities-$Set.csv") -NoTypeInformation -Encoding UTF8 }
$sensitivities | Format-Table -AutoSize
'Weighted value = {0:N6}' -f (Get-Weighted $settings $baseRate 'Base')
