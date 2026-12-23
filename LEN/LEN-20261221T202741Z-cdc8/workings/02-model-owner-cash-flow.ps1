$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-21'
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$discountRate = $treasury + $premium
$growth = 0.0275
$shares = 238.0
$taxRate = 0.245
$legacyTaxBenefit = @(10.0,10.0,10.0)
$federalLossUtilizationCap = 0.80
$openingBorrowedPrincipal = 4271.605
$openingAccruedInterest = 45.0
$openingDebt = $openingBorrowedPrincipal + $openingAccruedInterest
$openingNci = 138.495
$openingCommon = 21437.733
$openingSurplusCash = 1287.295 - 750.0
$excludedBooks = 617.3 + 131.3 + 232.1 + 30.0
$excessAssets = $openingSurplusCash + (644 * 0.40 * 0.85) + (131.3 * 0.75) + (232.1 * 0.55)
$openingCapital = $openingCommon + $openingNci + $openingDebt - $openingSurplusCash - $excludedBooks
$leverage = $openingDebt / $openingCapital
$openingOperatingCommon = $openingCommon - $openingSurplusCash - $excludedBooks
$openingGrossOperatingAssets = 33347.517 - $openingSurplusCash - $excludedBooks
$openingOperatingLiabilities = 11771.289 - $openingDebt
$openingPpe = 650.0
$openingGoodwill = 3442.359
$openingHomeJv = 1461.575 - 617.3
$openingMfInvestment = 550.0
$openingNetOtherCapital = $openingGoodwill + $openingHomeJv + $openingMfInvestment
$openingNetWorkingCapital = $openingCapital - $openingPpe - $openingNetOtherCapital
$fy27Quarter1Units = 15.5
$fy27Quarter1Price = 350.0
$fy27Quarter1GrossCostBeforeHomeInterest = 308.9
$fy27Quarter1Sga = 0.11
$fy27Quarter1FsProfit = 70.0
$firstFiscalStubDays = 21.0
$fiscalFirstQuarterDays = 90.0
$embeddedInterestPerHome = 2.6
$fy27Quarter1Build = 158.9
$fy27Quarter1Lot = 102.0
$fy27Quarter1Carry = 12.0
$fy27Quarter1Other = 33.0
$fy27Quarter1Impairment = 3.0
$fy27Quarter1FsRevenue = 177.0
$fy28Quarter1UnitShare = 0.22
$fy28Quarter1PriceSeasonality = 4.0
$startingRegions = @(18682,18757,22329,17889,13)
$startingRegionalCommunities = @(339,519,485,434,1)
$regionalPriceIndex = @(376.0,360.0,230.0,572.0,617.0)
$regionalCostIndex = @(1.02,0.99,0.82,1.22,1.18)
$regionNames = @('East','Central','South Central','West','Urban')
$consolidatedUnitsShare = (77670.0 - 257.0) / 77670.0
$startingBacklog = 13.363
$openingConstructionPipeline = 77.670 * 124.0 / 365
$loanEligibility = 0.81
$titleCapture = 0.82
$averageLoanLtvProxy = 0.94
$depositsOpLiabilityShare = 0.879
$probabilityDefault = 0.02

# Arrays have ten entries. Entry 1 for units, price and construction components
# describes FY27 before the December timing bridge. Dollar amounts per home are
# in thousands, volumes in thousands, and revenue/capital in USD millions.
$cases = @(
    @{
        Id='A'; Name='Gradual Normalization'; Probability=0.55; Size5=35000; Size10=44000; ReturnSpread=0.004; Interest=0.056
        Fiscal2027Units=70; Pace=@(0,3.46,3.63,3.73,3.77,3.86,4.02,3.78,3.96,3.93); Communities=@(1740,1710,1770,1830,1890,1930,1960,1960,1970,1980)
        Backlog=@(13,14,16,17,17.5,18,18.5,16.5,18,18.3); CompletionDays=@(124,124,121,118,118,117,117,121,118,118)
        Prices=@(358,362,376,387,396,410,424,420,440,452); BuildRate=@(82,83,83.5,85,87,89,89,92,94,95); Area=@(1.94,1.93,1.92,1.91,1.90,1.90,1.90,1.89,1.89,1.89)
        Lot=@(103,103,105,110,113,117,117,124,129,133); Carry=@(12,12.5,11,10,9,9,8.5,10,9,9); OtherHouse=@(34,35,35,36,37,38,40,41,41,42); Impair=@(4,4.5,3.5,3,2.7,2.7,2.8,4,3,3)
        SellingRate=@(.043,.042,.040,.038,.036,.035,.032,.036,.034,.034); FieldPerHome=16.1; FieldFixed=450; HeadOffice=410
        InventoryDays=@(157,151,143,138,135,134,133,143,137,136); OwnedLotFactor=@(.13,.13,.12,.12,.12,.12,.12,.12,.12,.12); DepositFactor=@(.99,.91,.80,.71,.64,.59,.55,.56,.54,.53)
        RegionMix=@(.240,.254,.291,.2148,.0002); MortgageCapture=.83; MortgageSpread=.041; Commercial=66; FsFixed=93
        MfCapital=735; MfSales=113; HomeJvCapital=865; OtherRevenue=78; CapexRate=.0053; DepRate=.0044
    },
    @{
        Id='B'; Name='Builder Share Gains'; Probability=0.20; Size5=41000; Size10=55000; ReturnSpread=0.004; Interest=0.054
        Fiscal2027Units=71; Pace=@(0,3.58,3.84,3.90,3.99,4.08,4.20,3.99,4.18,4.15); Communities=@(1750,1740,1900,2040,2140,2210,2280,2310,2390,2420)
        Backlog=@(13.2,15,17.5,19,20.5,21.7,22.5,20,22,22.4); CompletionDays=@(122,120,117,114,113,112,112,116,113,113)
        Prices=@(355,357,365,380,390,400,409,410,428,438); BuildRate=@(82,81.5,82,84,86,88,88,91,93,94); Area=@(1.93,1.91,1.89,1.88,1.87,1.87,1.87,1.86,1.86,1.87)
        Lot=@(102,101,102,106,109,112,113,119,123,126); Carry=@(12,11.5,10,9,8.5,8,7.5,9,8.5,8.5); OtherHouse=@(34,34,34,35,36,37,38,39,40,41); Impair=@(4,4,3,2.7,2.4,2.4,2.6,3.5,2.7,2.6)
        SellingRate=@(.043,.041,.038,.036,.035,.034,.033,.034,.033,.033); FieldPerHome=15.6; FieldFixed=465; HeadOffice=425
        InventoryDays=@(153,145,135,130,126,125,124,134,125,125); OwnedLotFactor=@(.13,.12,.11,.11,.10,.10,.10,.10,.10,.10); DepositFactor=@(.97,.86,.73,.64,.57,.54,.50,.52,.50,.49)
        RegionMix=@(.232,.265,.312,.1908,.0002); MortgageCapture=.85; MortgageSpread=.0415; Commercial=70; FsFixed=96
        MfCapital=870; MfSales=135; HomeJvCapital=960; OtherRevenue=86; CapexRate=.0058; DepRate=.0045
    },
    @{
        Id='C'; Name='Formation Downshift'; Probability=0.15; Size5=27000; Size10=33000; ReturnSpread=0; Interest=0.060
        Fiscal2027Units=69; Pace=@(0,3.23,3.50,3.60,3.65,3.71,3.82,3.62,3.77,3.76); Communities=@(1730,1600,1570,1575,1610,1630,1670,1670,1700,1710)
        Backlog=@(12,11,12,13,13.5,14,14.5,13,14,14.2); CompletionDays=@(125,127,126,124,123,122,122,126,123,123)
        Prices=@(351,345,351,360,370,379,389,391,400,410); BuildRate=@(82,82,82,83,84,85.5,87,88,89,90); Area=@(1.93,1.90,1.89,1.88,1.87,1.86,1.86,1.85,1.85,1.85)
        Lot=@(102,101,101,102,105,107,104,112,112,112); Carry=@(13,14,13,12.5,12,11,10,12,11,10.5); OtherHouse=@(34,35,35,35,36,37,38,39,39,40); Impair=@(5,7,5,4.5,4,3.5,3.5,5,4,3.8)
        SellingRate=@(.045,.046,.045,.044,.043,.042,.041,.043,.041,.041); FieldPerHome=16.5; FieldFixed=425; HeadOffice=380
        InventoryDays=@(159,164,154,146,142,141,140,150,139,136); OwnedLotFactor=@(.13,.13,.13,.13,.13,.13,.13,.13,.13,.13); DepositFactor=@(1.01,1.02,.94,.86,.79,.76,.71,.73,.65,.60)
        RegionMix=@(.228,.253,.319,.1998,.0002); MortgageCapture=.82; MortgageSpread=.0395; Commercial=58; FsFixed=86
        MfCapital=670; MfSales=92; HomeJvCapital=715; OtherRevenue=72; CapexRate=.0047; DepRate=.0044
    },
    @{
        Id='D'; Name='Land Bank Break'; Probability=0.08; Size5=29000; Size10=36000; ReturnSpread=0; Interest=0.068
        Fiscal2027Units=69; Pace=@(0,3.23,3.47,3.64,3.73,3.78,3.82,3.64,3.79,3.78); Communities=@(1730,1660,1590,1580,1630,1670,1730,1730,1760,1770)
        Backlog=@(12.3,11.7,12,13,14,14.7,15,13.5,14.5,14.8); CompletionDays=@(125,129,129,126,124,123,123,127,123,123)
        Prices=@(354,351,359,370,380,391,404,406,418,430); BuildRate=@(82,83,84,85,86,88,90,91,93,94); Area=@(1.94,1.93,1.92,1.91,1.90,1.90,1.90,1.89,1.89,1.89)
        Lot=@(103,104,106,109,112,116,116,123,120,119); Carry=@(13,15,16,15,14.5,14,13.5,14.5,13,13); OtherHouse=@(34,35,35,36,37,38,39,40,40,40); Impair=@(5,9,12,8,5,4,3.8,5,3.8,3.5)
        SellingRate=@(.044,.046,.045,.043,.042,.041,.040,.041,.039,.039); FieldPerHome=16.0; FieldFixed=435; HeadOffice=392
        InventoryDays=@(161,166,167,164,157,154,151,160,145,139); OwnedLotFactor=@(.14,.20,.29,.35,.36,.36,.35,.35,.33,.32); DepositFactor=@(1.00,.99,.76,.62,.55,.50,.47,.48,.42,.37)
        RegionMix=@(.251,.242,.302,.2048,.0002); MortgageCapture=.82; MortgageSpread=.04; Commercial=60; FsFixed=89
        MfCapital=695; MfSales=96; HomeJvCapital=840; OtherRevenue=72; CapexRate=.0054; DepRate=.0044
    }
)

function Sum-Values($Values) { ($Values | Measure-Object -Sum).Sum }
function Blend([double]$Start, [double]$End, [double]$Weight) { $Start + ($End - $Start) * $Weight }
function Get-Closings($Case, [int]$Index) {
    if ($Index -eq 0) { return $Case.Fiscal2027Units }
    $Case.Communities[$Index] * $Case.Pace[$Index] * 12 / 1000 + $Case.Backlog[$Index - 1] - $Case.Backlog[$Index]
}

function Get-OperatingProjection($Case) {
    $fy27Q1StubUnits = $fy27Quarter1Units * $firstFiscalStubDays / $fiscalFirstQuarterDays
    $nextQ1Units = (Get-Closings $Case 1) * $fy28Quarter1UnitShare
    $fy28Q1StubUnits = $nextQ1Units * $firstFiscalStubDays / $fiscalFirstQuarterDays
    $oldBacklog = $startingBacklog
    $oldPipeline = $openingConstructionPipeline
    $oldWc = $openingNetWorkingCapital
    $oldOtherCapital = $openingNetOtherCapital
    $ppe = $openingPpe
    $openingRegionTotal = Sum-Values $startingRegions
    $openingCommunityTotal = Sum-Values $startingRegionalCommunities
    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $phase = $index / 9.0
        $units = Get-Closings $Case $index
        $asp = [double]$Case.Prices[$index]
        $build = $Case.BuildRate[$index] * $Case.Area[$index]
        $lot = $Case.Lot[$index]
        $carry = $Case.Carry[$index]
        $otherHouse = $Case.OtherHouse[$index]
        $impair = $Case.Impair[$index]
        $periodSga = 0.0
        if ($index -eq 0) {
            $restQuarterUnits = $fy27Quarter1Units - $fy27Q1StubUnits
            $restFiscalUnits = $units - $fy27Quarter1Units
            $units = $restQuarterUnits + $restFiscalUnits + $fy28Q1StubUnits
            $nextQ1Price = $Case.Prices[1] - $fy28Quarter1PriceSeasonality
            $asp = ($restQuarterUnits * $fy27Quarter1Price + $restFiscalUnits * $asp + $fy28Q1StubUnits * $nextQ1Price) / $units
            $build = ($restQuarterUnits * $fy27Quarter1Build + $restFiscalUnits * $build + $fy28Q1StubUnits * $Case.BuildRate[1] * $Case.Area[1]) / $units
            $lot = ($restQuarterUnits * $fy27Quarter1Lot + $restFiscalUnits * $lot + $fy28Q1StubUnits * $Case.Lot[1]) / $units
            $carry = ($restQuarterUnits * $fy27Quarter1Carry + $restFiscalUnits * $carry + $fy28Q1StubUnits * $Case.Carry[1]) / $units
            $otherHouse = ($restQuarterUnits * $fy27Quarter1Other + $restFiscalUnits * $otherHouse + $fy28Q1StubUnits * $Case.OtherHouse[1]) / $units
            $impair = ($restQuarterUnits * $fy27Quarter1Impairment + $restFiscalUnits * $impair + $fy28Q1StubUnits * $Case.Impair[1]) / $units
            $restSga = $restFiscalUnits * ($Case.FieldPerHome + $Case.Prices[0] * $Case.SellingRate[0]) + $Case.FieldFixed * 0.75
            $stubSga = $fy28Q1StubUnits * ($Case.FieldPerHome + $nextQ1Price * $Case.SellingRate[1]) + $Case.FieldFixed * $firstFiscalStubDays / 360
            $periodSga = $restQuarterUnits * $fy27Quarter1Price * $fy27Quarter1Sga + $restSga + $stubSga
        }
        $netOrders = $units + $Case.Backlog[$index] - $oldBacklog
        $absorption = 1000.0 * $netOrders / (12.0 * $Case.Communities[$index])
        $constructionPipeline = $Case.CompletionDays[$index] * $netOrders / 365.0
        $started = $units + $constructionPipeline - $oldPipeline
        $oldPipeline = $constructionPipeline
        $oldBacklog = $Case.Backlog[$index]
        $mix = for ($i = 0; $i -lt $startingRegions.Count; $i++) {
            Blend ($startingRegions[$i] / $openingRegionTotal) $Case.RegionMix[$i] $phase
        }
        $mixTotal = Sum-Values $mix
        $weightedPrice = 0.0
        $weightedCost = 0.0
        for ($i = 0; $i -lt $mix.Count; $i++) {
            $mix[$i] /= $mixTotal
            $weightedPrice += $mix[$i] * $regionalPriceIndex[$i]
            $weightedCost += $mix[$i] * $regionalCostIndex[$i]
        }
        $regionData = [ordered]@{}
        $netUnits = $units * $consolidatedUnitsShare
        $houseRevenue = 0.0
        $houseCost = 0.0
        $totalCostPerHome = $build + $lot + $carry + $otherHouse + $impair
        for ($i = 0; $i -lt $mix.Count; $i++) {
            $region = $regionNames[$i]
            $regionPrice = $asp * $regionalPriceIndex[$i] / $weightedPrice
            $regionCostPerUnit = $totalCostPerHome * $regionalCostIndex[$i] / $weightedCost
            $regionData["${region}Closings"] = $netUnits * $mix[$i]
            $regionData["${region}ASP"] = $regionPrice
            $communityMix = Blend ($startingRegionalCommunities[$i] / $openingCommunityTotal) $mix[$i] $phase
            $regionData["${region}Communities"] = $Case.Communities[$index] * $communityMix
            $regionData["${region}OrdersPerCommunityMonth"] = $netOrders * 1000 * $mix[$i] / (12 * $regionData["${region}Communities"])
            $regionData["${region}Revenue"] = $regionData["${region}Closings"] * $regionPrice
            $regionData["${region}Cost"] = $regionData["${region}Closings"] * $regionCostPerUnit
            $houseRevenue += $regionData["${region}Revenue"]
            $houseCost += $regionData["${region}Cost"]
        }
        $landSales = $houseRevenue * 0.0026
        $homeFees = $houseRevenue * 0.0012
        $homeRevenue = $houseRevenue + $landSales + $homeFees
        if ($index -gt 0) {
            $periodSga = $netUnits * $Case.FieldPerHome * [math]::Pow(1.012,$index) + $houseRevenue * $Case.SellingRate[$index] + $Case.FieldFixed * [math]::Pow(1.022,$index)
        }
        $homeJv = Blend $openingHomeJv $Case.HomeJvCapital $phase
        $homeJvNetDistributions = $homeJv * (Blend 0.043 0.058 $phase)
        $homeEbit = $homeRevenue - $houseCost - $landSales * 1.12 - $homeFees * 0.42 - $periodSga + $homeJvNetDistributions

        $mortgages = $units * $loanEligibility * $Case.MortgageCapture
        $loanProduction = $mortgages * $asp * $averageLoanLtvProxy
        $titleFiles = $units * $titleCapture
        $commercial = $Case.Commercial * [math]::Pow(1.023,$index)
        $titlePrice = 1.65 * [math]::Pow(1.02,$index)
        $fsRevenue = $loanProduction * $Case.MortgageSpread + $titleFiles * $titlePrice + $commercial
        $warehouseUse = $loanProduction * 0.088
        $warehouseRate = 0.052 + 0.45 * ($Case.Interest - 0.056)
        $fsCosts = $mortgages * 6.25 * [math]::Pow(1.018,$index) + $titleFiles * 0.80 * [math]::Pow(1.018,$index) + $commercial * 0.62 + $Case.FsFixed * [math]::Pow(1.02,$index) + $warehouseUse * $warehouseRate
        $fsEbit = $fsRevenue - $fsCosts
        if ($index -eq 0) {
            $fiscalRemainderShare = ($units - $restQuarterUnits) / $units
            $fsRevenue = $fsRevenue * $fiscalRemainderShare + $fy27Quarter1FsRevenue * (1 - $firstFiscalStubDays / $fiscalFirstQuarterDays)
            $fsEbit = $fsEbit * $fiscalRemainderShare + $fy27Quarter1FsProfit * (1 - $firstFiscalStubDays / $fiscalFirstQuarterDays)
            $fsCosts = $fsRevenue - $fsEbit
        }

        $mfAssets = Blend 815.073 $Case.MfCapital $phase
        $mfEquityInvestment = $mfAssets * (550.0 / 815.073)
        $mfFees = 45 * [math]::Pow(1.019,$index) + 0.065 * $mfAssets
        $mfProjectSales = $Case.MfSales * [math]::Pow(1.026,$index) * $(if ($index -eq 7) { 0.83 } else { 1.0 })
        $mfRevenue = $mfFees + $mfProjectSales
        $mfCosts = $mfFees * 0.87 + $mfProjectSales * 0.96
        $mfJvDistributions = $mfEquityInvestment * (Blend 0.038 0.047 $phase)
        $mfEbit = $mfRevenue - $mfCosts + $mfJvDistributions
        $otherRevenue = $Case.OtherRevenue * [math]::Pow(1.026,$index)
        $otherCost = $otherRevenue + (Blend 27 12 $phase)
        $otherEbit = $otherRevenue - $otherCost
        $revenue = $homeRevenue + $fsRevenue + $mfRevenue + $otherRevenue
        $corporateCashCost = $Case.HeadOffice * [math]::Pow(1.026,$index)
        $sbc = $revenue * 0.0048
        $charity = $units
        $ebit = $homeEbit + $fsEbit + $mfEbit + $otherEbit - $corporateCashCost - $sbc - $charity
        $capex = $revenue * $Case.CapexRate
        $depreciation = $revenue * $Case.DepRate
        $ppe += $capex - $depreciation

        $operatingCash = 750 * $homeRevenue / 29049.550
        $restrictedCash = 27.311 * $homeRevenue / 29049.550
        $homeReceivables = $homeRevenue * 0.0273
        $inventory = ($houseCost - $impair * $netUnits) * $Case.InventoryDays[$index] / 365
        $ownedLand = $netUnits * $lot * $Case.OwnedLotFactor[$index]
        $vieInventory = $netUnits * $lot * (Blend 0.153 0.127 $phase)
        $vieLiability = $vieInventory * $depositsOpLiabilityShare
        $lotDeposits = $netUnits * $lot * $Case.DepositFactor[$index]
        $homeOtherOpAssets = (1761.978 - $openingPpe - 30) * [math]::Pow(1.021,$index + 1)
        $accountsPayable = $houseCost * 0.0717
        $homeOtherLiabilities = $homeRevenue * 0.084
        $mortgageAssets = $warehouseUse * 1.25
        $fsOtherAssets = 670 + 0.022 * $loanProduction
        $fsOtherLiabilities = 195 + 0.017 * $loanProduction
        $mfWorkingAssets = $mfAssets - $mfEquityInvestment
        $mfOpLiability = $mfAssets * (77.128 / 815.073)
        $otherOpAssets = 302.006 * [math]::Pow(1.014,$index + 1)
        $otherOpLiabilities = 94.521 * [math]::Pow(1.014,$index + 1)
        $grossWcAssets = $operatingCash + $restrictedCash + $homeReceivables + $inventory + $ownedLand + $vieInventory + $lotDeposits + $homeOtherOpAssets + $mortgageAssets + $fsOtherAssets + $mfWorkingAssets + $otherOpAssets
        $opLiabilities = $vieLiability + $accountsPayable + $homeOtherLiabilities + $warehouseUse + $fsOtherLiabilities + $mfOpLiability + $otherOpLiabilities
        $netWc = $grossWcAssets - $opLiabilities
        $otherCapital = $openingGoodwill + $homeJv + $mfEquityInvestment
        $nciProfit = $revenue * 0.00033

        $row = [ordered]@{
            Id=$Case.Id; Period=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Communities=$Case.Communities[$index]; NetOrders=$netOrders; Absorption=$absorption; StartsProxy=$started; CompletionDays=$Case.CompletionDays[$index]; Backlog=$oldBacklog; Closings=$units; ASP=$asp
            BuildUnit=$build; LotUnit=$lot; CarryUnit=$carry; OtherHouseUnit=$otherHouse; ImpairmentUnit=$impair
            HouseRevenue=$houseRevenue; HouseCost=$houseCost; HomeLandAndFees=$landSales+$homeFees; HomeRevenue=$homeRevenue; HomeSga=$periodSga; HomeJvDistribution=$homeJvNetDistributions; HomeEbit=$homeEbit; HomeGrossMargin=($houseRevenue-$houseCost)/$houseRevenue
            Mortgages=$mortgages; LoanProduction=$loanProduction; TitleFiles=$titleFiles; FsRevenue=$fsRevenue; FsCost=$fsCosts; FsEbit=$fsEbit; MfFeeRevenue=$mfFees; MfSaleRevenue=$mfProjectSales; MfRevenue=$mfRevenue; MfCost=$mfCosts; MfJvDistribution=$mfJvDistributions; MfEbit=$mfEbit; OtherRevenue=$otherRevenue; OtherCost=$otherCost; OtherEbit=$otherEbit; CorporateCashCost=$corporateCashCost; SBC=$sbc; Charity=$charity; Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue; NciProfit=$nciProfit
            OpCash=$operatingCash; RestrictedCash=$restrictedCash; HomeReceivables=$homeReceivables; WipAndFinished=$inventory; OwnedLand=$ownedLand; VIEInventory=$vieInventory; LotDeposits=$lotDeposits; HomeOtherOpAssets=$homeOtherOpAssets; MortgageLoans=$mortgageAssets; FsOtherAssets=$fsOtherAssets; MfWorkingAssets=$mfWorkingAssets; OtherOpAssets=$otherOpAssets; VIELiability=$vieLiability; AccountsPayable=$accountsPayable; HomeOtherLiabilities=$homeOtherLiabilities; Warehouse=$warehouseUse; FsOtherLiabilities=$fsOtherLiabilities; MfLiabilities=$mfOpLiability; OtherOpLiabilities=$otherOpLiabilities
            GrossWcAssets=$grossWcAssets; OpLiabilities=$opLiabilities; NetWc=$netWc; WcInvestment=$netWc-$oldWc; Capex=$capex; Depreciation=$depreciation; PPE=$ppe; HomeJv=$homeJv; MfEquityInvestment=$mfEquityInvestment; Goodwill=$openingGoodwill; OtherInvestment=$otherCapital-$oldOtherCapital; NetOtherCapital=$otherCapital
        }
        foreach ($key in $regionData.Keys) { $row[$key] = $regionData[$key] }
        $oldWc = $netWc
        $oldOtherCapital = $otherCapital
        [pscustomobject]$row
    }
}

function Get-CashTax([double]$Ebt, [int]$Period, [double]$LossBenefit) {
    $gross = [math]::Max(0,$Ebt) * $taxRate
    $credit = 0.0
    if ($Period -le $legacyTaxBenefit.Count) { $credit = [math]::Min($legacyTaxBenefit[$Period - 1], $gross) }
    $lossUsed = [math]::Min($LossBenefit, [math]::Min($gross - $credit, $gross * $federalLossUtilizationCap))
    [pscustomobject]@{ Tax=$gross-$credit-$lossUsed; LossBenefit=$LossBenefit-$lossUsed+[math]::Max(0,-$Ebt)*$taxRate; Used=$credit+$lossUsed }
}

function Get-Valuation($Case, $Projection, [double]$Rate, [string]$Mode) {
    $peak = $Projection | Sort-Object @{Expression='Margin';Descending=$true}, Period | Select-Object -First 1
    $priorWc = $openingNetWorkingCapital
    $ppe = $openingPpe
    $common = $openingOperatingCommon
    $debt = $openingDebt
    $lossBenefit = 0.0
    $pv = 0.0
    $last = $null
    $rows = foreach ($operatingRow in $Projection) {
        $ebit = $operatingRow.EBIT
        $capex = $operatingRow.Capex
        $dep = $operatingRow.Depreciation
        $endingWc = $operatingRow.NetWc
        if ($Mode -eq 'Peak' -and $operatingRow.Period -ge $peak.Period) {
            $scale = $operatingRow.Revenue / $peak.Revenue
            $ebit = $peak.EBIT * $scale
            $capex = $peak.Capex * $scale
            $dep = $peak.Depreciation * $scale
            $endingWc = $peak.NetWc * $scale
        }
        $ppe += $capex - $dep
        $wcInvestment = $endingWc - $priorWc
        $netInvestment = $capex - $dep + $wcInvestment + $operatingRow.OtherInvestment
        $borrowing = $leverage * $netInvestment
        if ($Mode -eq 'NoNewDebt') { $borrowing = [math]::Min(0,$borrowing) }
        $nonInterestDebt = 0.0
        if ($operatingRow.Period -eq 1) {
            $nonInterestDebt = $openingAccruedInterest
            $borrowing -= $nonInterestDebt
        }
        $borrowing = [math]::Max(-$debt,$borrowing)
        $interest = ($debt - $nonInterestDebt) * $Case.Interest
        $ebt = $ebit - $interest
        $cashTax = Get-CashTax $ebt $operatingRow.Period $lossBenefit
        $lossBenefit = $cashTax.LossBenefit
        $netIncome = $ebt - $cashTax.Tax - $operatingRow.NciProfit
        $ownerCash = $netIncome - $netInvestment + $borrowing
        $pvCash = $ownerCash / [math]::Pow(1 + $Rate,$operatingRow.Period)
        $pv += $pvCash
        $debt += $borrowing
        $common += $netIncome - $ownerCash
        $capital = $endingWc + $ppe + $operatingRow.NetOtherCapital
        $fundedCapital = $debt + $common + $openingNci
        $grossOperatingAssets = $capital + $operatingRow.OpLiabilities
        if ([math]::Abs($capital - $fundedCapital) -gt 0.00001 -or $debt -lt 0) { throw "Balance error in $($Case.Id) period $($operatingRow.Period), $Mode" }
        $priorWc = $endingWc
        $last = [pscustomobject]@{
            Id=$Case.Id; Period=$operatingRow.Period; Date=$operatingRow.Date; Revenue=$operatingRow.Revenue; EBIT=$ebit; Margin=$ebit/$operatingRow.Revenue; Interest=$interest; EBT=$ebt; Tax=$cashTax.Tax; LegacyAndLossTaxUsed=$cashTax.Used; NciProfit=$operatingRow.NciProfit; NetCommon=$netIncome
            Capex=$capex; Depreciation=$dep; WcInvestment=$wcInvestment; OtherInvestment=$operatingRow.OtherInvestment; NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCash=$ownerCash; PresentValue=$pvCash
            Assets=$grossOperatingAssets; OpLiabilities=$operatingRow.OpLiabilities; NetWc=$endingWc; PPE=$ppe; OtherCapital=$operatingRow.NetOtherCapital; InvestedCapital=$capital; Debt=$debt; CommonEquity=$common; Nci=$openingNci; BalanceCheck=$capital-$fundedCapital
        }
        $last
    }
    $returnOnCapital = $Rate + $Case.ReturnSpread
    $termRevenue = $last.Revenue * (1 + $growth)
    $termEbit = $termRevenue * $last.Margin
    $termNopat = $termEbit * (1 - $taxRate)
    $termInvest = $growth / $returnOnCapital * $termNopat
    $termBorrow = $leverage * $termInvest
    if ($Mode -eq 'NoNewDebt') { $termBorrow = 0.0 }
    $termInterest = $last.Debt * $Case.Interest
    $termNetCommon = ($termEbit - $termInterest) * (1 - $taxRate) - $last.NciProfit * (1 + $growth)
    $termOwnerCash = $termNetCommon - $termInvest + $termBorrow
    $terminalValue = $termOwnerCash / ($Rate - $growth)
    $pvTerminal = $terminalValue / [math]::Pow(1 + $Rate,10)
    $terminalCapex = $last.Capex * (1 + $growth)
    $terminalDep = $last.Depreciation * (1 + $growth)
    $terminalInvestableWc = $last.NetWc * $growth
    $terminalOther = $termInvest - ($terminalCapex - $terminalDep) - $terminalInvestableWc
    [pscustomobject]@{
        Id=$Case.Id; Mode=$Mode; Rate=$Rate; ReturnOnCapital=$returnOnCapital; Rows=$rows; PeakPeriod=$peak.Period; TermRevenue=$termRevenue; TermEbit=$termEbit; TermNopat=$termNopat; TermInterest=$termInterest; TermNetCommon=$termNetCommon; TermInvestment=$termInvest; TermCapex=$terminalCapex; TermDep=$terminalDep; TermWc=$terminalInvestableWc; TermOther=$terminalOther; TermBorrowing=$termBorrow; TermOwnerCash=$termOwnerCash; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; PvExplicit=$pv; ExcessAssets=$excessAssets; Equity=$pv+$pvTerminal+$excessAssets; PerShare=($pv+$pvTerminal+$excessAssets)/$shares
    }
}

# Court process in P3. Incremental lender advances are consumed before filing.
# Recovery haircut factors are stress judgments applied to FY26 carrying bases.
$recoveryPeriod = 3
$noDebtRecoveryPeriod = 2
$noDebtWipRecovery = 0.58
$claimRows = @(
    @{ Item='Available cash and deposits at banks'; Book=1287.295+27.311; Fraction=.30 },
    @{ Item='Homebuilding receivables'; Book=792.850; Fraction=.65 },
    @{ Item='Finished homes and WIP'; Book=10573.718; Fraction=.62 },
    @{ Item='Owned development land'; Book=916.535; Fraction=.35 },
    @{ Item='Inventory not owned'; Book=1226.927; Fraction=.50 },
    @{ Item='Land deposits and pre-acquisition assets'; Book=7322.911; Fraction=.12 },
    @{ Item='Homebuilding JV stakes'; Book=1461.575; Fraction=.20 },
    @{ Item='Goodwill'; Book=3442.359; Fraction=0 },
    @{ Item='Other homebuilding assets'; Book=1761.978; Fraction=.22 },
    @{ Item='Financial Services assets'; Book=3053.579; Fraction=.76 },
    @{ Item='Multifamily assets'; Book=815.073; Fraction=.40 },
    @{ Item='Lennar Other assets'; Book=665.406; Fraction=.25 },
    @{ Item='Existing corporate financing claims including accrued interest'; Book=-4316.605; Fraction=1 },
    @{ Item='Homebuilding trade and other operating claims'; Book=-(1769.701+2489.435-45); Fraction=1 },
    @{ Item='Nonrecourse inventory entity claims limited to collateral'; Book=-1078.310; Fraction=(1226.927*.50/1078.310) },
    @{ Item='Warehouse loans and other Financial Services claims'; Book=-1990.589; Fraction=1 },
    @{ Item='Other segment claims'; Book=-(77.128+94.521); Fraction=1 },
    @{ Item='Incremental revolver debt spent before filing'; Book=-2600; Fraction=1 },
    @{ Item='Incremental option and guarantee claims'; Book=-480; Fraction=1 },
    @{ Item='Administration, carrying, sale costs'; Book=-675; Fraction=1 }
)
$recovery = foreach ($claim in $claimRows) {
    [pscustomobject]@{ Item=$claim.Item; Book=$claim.Book; Fraction=$claim.Fraction; Recovery=$claim.Book*$claim.Fraction }
}
$rawRecovery = Sum-Values $recovery.Recovery
$wipClaim = $recovery | Where-Object Item -eq 'Finished homes and WIP'
$revolverClaim = $recovery | Where-Object Item -eq 'Incremental revolver debt spent before filing'
$rawRecoveryNoDebt = $rawRecovery - $revolverClaim.Recovery + $wipClaim.Book * ($noDebtWipRecovery - $wipClaim.Fraction)

if ([math]::Abs(($openingGrossOperatingAssets-$openingOperatingLiabilities)-$openingCapital) -gt 0.00001) { throw 'Opening balance sheet does not reconcile.' }
$probabilitySum = [decimal]$probabilityDefault
$weighted = 0.0
$outputs = foreach ($scenario in $cases) {
    $projection = @(Get-OperatingProjection $scenario)
    $base = Get-Valuation $scenario $projection $discountRate 'Base'
    $lastRevenueGrowth = $base.Rows[-1].Revenue / $base.Rows[-2].Revenue - 1
    if ([math]::Abs($lastRevenueGrowth-$growth) -gt .02 -or $base.TermOther -lt 0) { throw "Terminal economics need reconciliation in $($scenario.Id)." }
    if ([math]::Abs($base.Rows[4].Revenue/$scenario.Size5-1) -gt .25 -or [math]::Abs($base.Rows[9].Revenue/$scenario.Size10-1) -gt .25) { throw "Research sizing must be revisited in $($scenario.Id)." }
    $down = Get-Valuation $scenario $projection ($discountRate - [decimal]0.01) 'RateDown'
    $up = Get-Valuation $scenario $projection ($discountRate + [decimal]0.01) 'RateUp'
    $noDebt = Get-Valuation $scenario $projection $discountRate 'NoNewDebt'
    $heldPeak = Get-Valuation $scenario $projection $discountRate 'Peak'
    $probabilitySum += [decimal]$scenario.Probability
    $weighted += $scenario.Probability * $base.PerShare
    [pscustomobject]@{ Case=$scenario; Projection=$projection; Base=$base; Down=$down; Up=$up; NoDebt=$noDebt; Peak=$heldPeak }
}
if ($probabilitySum -ne 1) { throw 'Probabilities fail to sum to one.' }

$allProjection = foreach ($output in $outputs) { $output.Projection }
$allFinancials = foreach ($output in $outputs) { $output.Base.Rows }
$recovery | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-recovery.csv') -NoTypeInformation
$allProjection | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv') -NoTypeInformation
$allFinancials | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-financials.csv') -NoTypeInformation

$schedule = [System.Collections.Generic.List[string]]::new()
$schedule.Add('# Lennar annual model schedules')
$schedule.Add('Amounts are USD millions unless specified. All dates are December 21 of the year shown in the financials CSV.')
foreach ($output in $outputs) {
    $base = $output.Base
    $schedule.Add('')
    $schedule.Add("## $($output.Case.Id) $($output.Case.Name)")
    $schedule.Add('')
    $schedule.Add('| P | Closings k | ASP $k | Homebuilding rev / EBIT | Financial rev / EBIT | Multifamily rev / EBIT | Other rev / EBIT | Consolidated rev / EBIT | Margin | Interest / tax / minority | Common NI |')
    $schedule.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    for ($i = 0; $i -lt $base.Rows.Count; $i++) {
        $segment = $output.Projection[$i]
        $fin = $base.Rows[$i]
        $schedule.Add(('| {0} | {1:N1} | {2:N0} | {3:N0} / {4:N0} | {5:N0} / {6:N0} | {7:N0} / {8:N0} | {9:N0} / {10:N0} | {11:N0} / {12:N0} | {13:P1} | {14:N0} / {15:N0} / {16:N0} | {17:N0} |' -f $fin.Period,$segment.Closings,$segment.ASP,$segment.HomeRevenue,$segment.HomeEbit,$segment.FsRevenue,$segment.FsEbit,$segment.MfRevenue,$segment.MfEbit,$segment.OtherRevenue,$segment.OtherEbit,$fin.Revenue,$fin.EBIT,$fin.Margin,$fin.Interest,$fin.Tax,$fin.NciProfit,$fin.NetCommon))
    }
    $schedule.Add('')
    $schedule.Add('| P | Gross operating assets / operating liabilities | Debt / operating common equity | Net WC | Capex / D&A | WC / other investment | Net investment | Net borrowing | Owner CF / PV |')
    $schedule.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($fin in $base.Rows) {
        $schedule.Add(('| {0} | {1:N0} / {2:N0} | {3:N0} / {4:N0} | {5:N0} | {6:N0} / {7:N0} | {8:N0} / {9:N0} | {10:N0} | {11:N0} | {12:N0} / {13:N0} |' -f $fin.Period,$fin.Assets,$fin.OpLiabilities,$fin.Debt,$fin.CommonEquity,$fin.NetWc,$fin.Capex,$fin.Depreciation,$fin.WcInvestment,$fin.OtherInvestment,$fin.NetInvestment,$fin.Borrowing,$fin.OwnerCash,$fin.PresentValue))
    }
}
$schedule | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8

"r={0} | g={1} | share count={2}m | invested capital={3:N3}m | L={4:P6} | excess assets={5:N3}m" -f $discountRate,$growth,$shares,$openingCapital,$leverage,$excessAssets
"Opening op assets={0:N3} | op liabilities={1:N3} | WC={2:N3} | PPE={3:N3} | other capital={4:N3} | operating common equity={5:N3}" -f $openingGrossOperatingAssets,$openingOperatingLiabilities,$openingNetWorkingCapital,$openingPpe,$openingNetOtherCapital,$openingOperatingCommon
foreach ($output in $outputs) {
    $result = $output.Base
    $case = $output.Case
    "{0} {1} | P5/P10 sizes={2:N0}/{3:N0} | size gaps={4:P2}/{5:P2} | peak P{6}" -f $case.Id,$case.Name,$result.Rows[4].Revenue,$result.Rows[9].Revenue,($result.Rows[4].Revenue/$case.Size5-1),($result.Rows[9].Revenue/$case.Size10-1),$result.PeakPeriod
    "P11 revenue={0:N1}; EBIT={1:N1}; NOPAT={2:N1}; interest={3:N1}; common income={4:N1}; investment={5:N1}; borrow={6:N1}; FCFE={7:N1}; TV={8:N1}; PV(TV)={9:N1}; PV(1-10)={10:N1}; equity={11:N1}; terminal other investment={12:N1}, term WC={13:N1}, term capex/D&A={14:N1}/{15:N1}" -f $result.TermRevenue,$result.TermEbit,$result.TermNopat,$result.TermInterest,$result.TermNetCommon,$result.TermInvestment,$result.TermBorrowing,$result.TermOwnerCash,$result.TerminalValue,$result.PvTerminal,$result.PvExplicit,$result.Equity,$result.TermOther,$result.TermWc,$result.TermCapex,$result.TermDep
    "Base={0:N2} | r-100={1:N2} | r+100={2:N2} | no new debt={3:N2} | peak={4:N2} | R={5:P3} | reinvestment/NOPAT={6:P3}" -f $result.PerShare,$output.Down.PerShare,$output.Up.PerShare,$output.NoDebt.PerShare,$output.Peak.PerShare,$result.ReturnOnCapital,($growth/$result.ReturnOnCapital)
}
"E unfloored recovery={0:N3}m | discounted unfloored per share={1:N2} | floored={2:N2}" -f $rawRecovery,($rawRecovery/[math]::Pow(1+$discountRate,$recoveryPeriod)/$shares),([math]::Max(0,$rawRecovery)/[math]::Pow(1+$discountRate,$recoveryPeriod)/$shares)
"E recovery assets={0:N3}m | claims and expenses={1:N3}m | unfloored/share at r-100={2:N2} and r+100={3:N2} | no new debt raw={4:N3}m or {5:N2}/share" -f (Sum-Values ($recovery | Where-Object Book -gt 0).Recovery), (-(Sum-Values ($recovery | Where-Object Book -lt 0).Recovery)), ($rawRecovery/[math]::Pow(1+$discountRate-0.01,$recoveryPeriod)/$shares), ($rawRecovery/[math]::Pow(1+$discountRate+0.01,$recoveryPeriod)/$shares), $rawRecoveryNoDebt, ($rawRecoveryNoDebt/[math]::Pow(1+$discountRate,$noDebtRecoveryPeriod)/$shares)
"Weighted value={0:N2}" -f ($weighted + $probabilityDefault * [math]::Max(0,$rawRecovery)/[math]::Pow(1+$discountRate,$recoveryPeriod)/$shares)
