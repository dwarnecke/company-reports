$ErrorActionPreference = 'Stop'

# Inputs are in USD millions unless specified. Flow signs match the filings except
# cash capex and acquisitions, which are positive uses below. See research report.
# FY22: 2023 Form 10-K, statements of income and cash flows, Item 7 revenue table.
# FY23-FY25: 2025 Form 10-K, statements of income and cash flows, Notes 7, 13 and 15.
# Nine-month columns: Q3 2026 Form 10-Q, statements of income and cash flows, Notes 2, 9, 13 and 15.
$periods = @('FY22', 'FY23', 'FY24', 'FY25', '9M25', '9M26')
$rows = [ordered]@{
    Revenue             = 282836, 307394, 350018, 402836, 289007, 357269
    OperatingIncome     = 74842, 84293, 112390, 129039, 93105, 121042
    NetIncome           = 59972, 73795, 100118, 132170, 97715, 201239
    CommonNetIncome     = 59972, 73795, 100118, 132170, 97715, 200855
    PPEdepreciation     = 13475, 11946, 15311, 21136, 15096, 21955
    NonmarketableBuys   = 2531, 3027, 5034, 5716, 3312, 24160
    NonmarketableSales  = 150, 947, 882, 1367, 1196, 1875
    CashCapex           = 31485, 32251, 52535, 91447, 63596, 131953
    OperatingCashFlow   = 91495, 101746, 125299, 164713, 112311, 127149
    CashFlowSBC         = 19362, 22460, 22785, 24953, 17882, 23338
    TotalSBCApprox      = 19500, 22100, 22800, 27100, 17900, 23900
    AcquisitionsAndIP   = 6969, 495, 2931, 1592, 1425, 34103
    RDExpense           = 39500, 45427, 49326, 61087, 42515, 55891
    ReceivablesCF       = -2317, -7833, -5891, -8779, -3582, -10821
    InventoryCF         = 0, 0, 0, 0, -1154, -10959 # Annual amounts are embedded in OtherAssetsCF.
    OtherAssetsCF       = -5046, -2143, -1397, -4542, -2906, -17757
    AccountsPayableCF   = 707, 664, 359, 907, -771, 1925
    OtherLiabilitiesCF  = 3915, 3937, -1161, 12939, 6299, -860
    RevenueShareCF      = -445, 482, 1059, 899, 0, 0 # Quarterly amounts are embedded in OtherLiabilitiesCF.
    DeferredRevenueCF   = 367, 525, 1043, 2420, 1317, 3340
    NetIncomeTaxWC_CF   = 584, 523, -2418, -3226, -3292, 4602
    SecuritiesGain      = -5519, -823, 2671, 24620, 22266, 126755 # Gains positive. Cash-flow reconciliation.
    SearchRevenue       = 162450, 175033, 198084, 224532, 161459, 187020
    YouTubeAds          = 29243, 31510, 36147, 40367, 28984, 32145
    NetworkAds          = 32780, 31312, 30359, 29792, 21964, 21729
    SubsPlatformsDevices = 29055, 34688, 40340, 48030, 34452, 39585
    ServicesRevenue     = 253528, 272543, 304930, 342721, 246859, 280479
    CloudRevenue        = 26280, 33088, 43229, 58705, 41041, 75505
    OtherBetsRevenue    = 1068, 1527, 1648, 1537, 1167, 1165
    RevenueHedging     = 1960, 236, 211, -127, -60, 120
    ServicesOI          = 82699, 95858, 121263, 139404, 99272, 119290
    CloudOI             = -1922, 1716, 6112, 13910, 8597, 26533
    OtherBetsOI         = -4636, -4095, -4444, -7515, -3898, -5946
    AlphabetLevelOI     = -1299, -9186, -10541, -16760, -10866, -18835
}
$intangibleAmortization9M25 = [decimal]375
$intangibleAmortization9M26 = [decimal]920
$quarterly = [ordered]@{
    'Q3 2025 Search revenue' = 56567
    'Q3 2026 Search revenue' = 63350
    'Q3 2025 Cloud revenue' = 15157
    'Q3 2026 Cloud revenue' = 30709
    'Q3 2025 Cloud OI' = 3594
    'Q3 2026 Cloud OI' = 11121
    'Q3 2025 Services revenue' = 87052
    'Q3 2026 Services revenue' = 96302
    'Q3 2025 Services OI' = 33527
    'Q3 2026 Services OI' = 39157
    'Q3 2026 advertising revenue' = 82012
    'Q3 2026 TAC' = 16366
    'Q4 2021 Search revenue' = 43301
    'Q4 2022 Search revenue' = 42604
    'Q4 2021 YouTube ads' = 8633
    'Q4 2022 YouTube ads' = 7963
    'Q4 2021 Network ads' = 9305
    'Q4 2022 Network ads' = 8475
}
$fy2026CapexGuideLow = [decimal]195000
$fy2026CapexGuideHigh = [decimal]205000
$fy2025AdtechCharge = [decimal]3500
$fy2025OtherLegalAccrual = [decimal]1400
$fy2025WaymoCharge = [decimal]2100
$fy2026DMALegalCharge = [decimal]1000
$fy2026PriceRunnerPrincipal = [decimal]2100
$fy2026AndroidCashPayment = [decimal]5200

# 2026 Q3 Form 10-Q cover, Notes 6, 11 and 12. Share counts in millions.
$classA = [decimal]5888
$classB = [decimal]827
$classC = [decimal]5579
$q3IncrementalAwards = [decimal]112
$preferredDepositaryShares = [decimal]385
$depositaryPerPreferred = [decimal]20
$preferredDividendRate = [decimal]'0.0625'
$liquidationPreferencePerPreferred = [decimal]1000
$preferredConversionA = [decimal]'2.2520', [decimal]'2.8160'
$pageVotingPct = [decimal]27.4
$brinVotingPct = [decimal]25.3
$preferredConversionC = [decimal]'2.2740', [decimal]'2.8420'

# Closing 8-Ks for EUR and CAD. Deal counsel reports terms and planned HKD/SGD close.
# November 30, 2026 ECB reference rate, USD and foreign currency units per EUR.
$usdPerEur = [decimal]'1.0894'
$cadPerEur = [decimal]'1.5554'
$hkdPerEur = [decimal]'8.5326'
$sgdPerEur = [decimal]'1.4071'
$q3FaceDebt = [decimal]127485
$q3LongDebtCarrying = [decimal]125102
$q3CurrentDebtCarrying = [decimal]1016
$q3Cash = [decimal]56334
$q3MarketableDebt = [decimal]118380
$q3MarketableEquity = [decimal]90384
$q3Nonmarketable = [decimal]135230
$waymoTermLoan = [decimal]5000
# Cleary Gottlieb, November 19, 2026, CCCFA prepay closing announcement.
$novemberEnergyTermLoan = [decimal]1500
$postQuarterTranches = @(
    @{ Currency = 'EUR'; Due = 2028; Face = 1500 }
    @{ Currency = 'EUR'; Due = 2030; Face = 1250 }
    @{ Currency = 'EUR'; Due = 2032; Face = 750 }
    @{ Currency = 'EUR'; Due = 2035; Face = 750 }
    @{ Currency = 'EUR'; Due = 2039; Face = 750 }
    @{ Currency = 'EUR'; Due = 2045; Face = 1000 }
    @{ Currency = 'CAD'; Due = 2029; Face = 2000 }
    @{ Currency = 'CAD'; Due = 2034; Face = 1250 }
    @{ Currency = 'CAD'; Due = 2038; Face = 1500 }
    @{ Currency = 'CAD'; Due = 2066; Face = 1250 }
    @{ Currency = 'HKD'; Due = 2028; Face = 7500 }
    @{ Currency = 'HKD'; Due = 2031; Face = 7000 }
    @{ Currency = 'HKD'; Due = 2036; Face = 1500 }
    @{ Currency = 'SGD'; Due = 2028; Face = 370 }
    @{ Currency = 'SGD'; Due = 2031; Face = 900 }
    @{ Currency = 'SGD'; Due = 2036; Face = 330 }
    @{ Currency = 'SGD'; Due = 2056; Face = 680 }
)

if (([decimal]120 - [decimal]100) / [decimal]100 -ne [decimal]'0.20') {
    throw 'Decimal arithmetic check failed.'
}

$byPeriod = [ordered]@{}
for ($index = 0; $index -lt $periods.Count; $index++) {
    $period = $periods[$index]
    $values = [ordered]@{}
    foreach ($line in $rows.Keys) {
        $input = $rows[$line][$index]
        if ($null -ne $input) { $values[$line] = [decimal]$input }
        else { $values[$line] = $null }
    }
    $byPeriod[$period] = $values
}
$ttm = [ordered]@{}
foreach ($line in $rows.Keys) {
    $ttm[$line] = $byPeriod.FY25[$line] + $byPeriod.'9M26'[$line] - $byPeriod.'9M25'[$line]
}
$byPeriod['TTM'] = $ttm
foreach ($period in $byPeriod.Keys) {
    $values = $byPeriod[$period]
    $workingCapitalCashFlow = $values.ReceivablesCF + $values.InventoryCF + $values.OtherAssetsCF +
        $values.AccountsPayableCF + $values.OtherLiabilitiesCF + $values.RevenueShareCF + $values.DeferredRevenueCF
    $values['WorkingCapitalInvestment'] = -$workingCapitalCashFlow
    $values['InventoryAndOtherAssetsCF'] = $values.InventoryCF + $values.OtherAssetsCF
    $values['AccrualsAndRevenueShareCF'] = $values.OtherLiabilitiesCF + $values.RevenueShareCF
    $values['AllOperatingAssetLiabilityInvestment'] = -($workingCapitalCashFlow + $values.NetIncomeTaxWC_CF)
    $values['NetNonmarketablePurchases'] = $values.NonmarketableBuys - $values.NonmarketableSales
    $values['OperatingCashFlowLessCapex'] = $values.OperatingCashFlow - $values.CashCapex
    $values['OperatingMarginPct'] = 100 * $values.OperatingIncome / $values.Revenue
    $values['ServicesMarginPct'] = 100 * $values.ServicesOI / $values.ServicesRevenue
    $values['CloudMarginPct'] = 100 * $values.CloudOI / $values.CloudRevenue
    if ($values.ServicesRevenue + $values.CloudRevenue + $values.OtherBetsRevenue + $values.RevenueHedging -ne $values.Revenue) {
        throw "Segment revenue failed to reconcile for $period."
    }
    if ($values.ServicesOI + $values.CloudOI + $values.OtherBetsOI + $values.AlphabetLevelOI -ne $values.OperatingIncome) {
        throw "Segment operating income failed to reconcile for $period."
    }
}
$byPeriod['FY25']['KnownDAFloor'] = $byPeriod.FY25.PPEdepreciation + $intangibleAmortization9M25
$byPeriod['9M25']['DisclosedDA'] = $byPeriod.'9M25'.PPEdepreciation + $intangibleAmortization9M25
$byPeriod['9M26']['DisclosedDA'] = $byPeriod.'9M26'.PPEdepreciation + $intangibleAmortization9M26
$ttm['KnownDAFloor'] = $ttm.PPEdepreciation + $intangibleAmortization9M26

'OPERATING BASELINE AND RECONCILIATION (USD millions except margins)'
$baseline = foreach ($line in $ttm.Keys) {
    # Standalone inventory and revenue-share cash flows are unavailable for all periods.
    if ($line -in @('InventoryCF', 'OtherAssetsCF', 'OtherLiabilitiesCF', 'RevenueShareCF')) { continue }
    $result = [ordered]@{ Line = $line }
    foreach ($period in @('TTM', 'FY25', 'FY24', 'FY23', '9M26', '9M25', 'FY22')) {
        $value = $byPeriod[$period][$line]
        if ($null -ne $value) { $result[$period] = [decimal]::Round($value, 2) }
        else { $result[$period] = '' }
    }
    [pscustomobject]$result
}
$baseline | Format-Table -AutoSize | Out-String -Width 240
'Disclosed nine-month D&A (2025 / 2026, USD millions): {0} / {1}' -f $byPeriod.'9M25'.DisclosedDA, $byPeriod.'9M26'.DisclosedDA

$commonShares = $classA + $classB + $classC
$dilutedBeforePreferred = $commonShares + $q3IncrementalAwards
$preferredPerSeries = $preferredDepositaryShares / $depositaryPerPreferred / [decimal]2
$preferredMinimum = $preferredPerSeries * ($preferredConversionA[0] + $preferredConversionC[0])
$preferredMaximum = $preferredPerSeries * ($preferredConversionA[1] + $preferredConversionC[1])
[pscustomobject][ordered]@{
    CommonSharesMillions = $commonShares
    DilutedProxyBeforePreferredMillions = $dilutedBeforePreferred
    GrossPreferredConversionMinimumMillions = $preferredMinimum
    GrossPreferredConversionMaximumMillions = $preferredMaximum
    ConvertedDilutedMinimumMillions = $dilutedBeforePreferred + $preferredMinimum
    ConvertedDilutedMaximumMillions = $dilutedBeforePreferred + $preferredMaximum
    PreferredLiquidationPreferenceUSDMillions = $preferredPerSeries * 2 * $liquidationPreferencePerPreferred
    PreferredAnnualDividendsUSDMillions = $preferredPerSeries * 2 * $liquidationPreferencePerPreferred * $preferredDividendRate
    FounderCombinedVotingPct = $pageVotingPct + $brinVotingPct
    Q4ImpliedCapexGuidanceLow = $fy2026CapexGuideLow - $byPeriod.'9M26'.CashCapex
    Q4ImpliedCapexGuidanceHigh = $fy2026CapexGuideHigh - $byPeriod.'9M26'.CashCapex
    TTMWorkingCapitalByOtherAssetsIncrease = $byPeriod.'9M25'.InventoryAndOtherAssetsCF - $byPeriod.'9M26'.InventoryAndOtherAssetsCF
    SearchShareOfTTMRevenuePct = 100 * $ttm.SearchRevenue / $ttm.Revenue
    FY25AdShareOfRevenuePct = 100 * ($byPeriod.FY25.SearchRevenue + $byPeriod.FY25.YouTubeAds + $byPeriod.FY25.NetworkAds) / $byPeriod.FY25.Revenue
    FY25SelectedChargeAddback = $fy2025AdtechCharge + $fy2025OtherLegalAccrual + $fy2025WaymoCharge
    TTMSelectedChargeAddback = $fy2025WaymoCharge + $fy2026DMALegalCharge + $fy2026PriceRunnerPrincipal
    TTMExAndroidPaymentCashFlowLessCapex = $ttm.OperatingCashFlowLessCapex + $fy2026AndroidCashPayment
    Q3SearchGrowthPct = 100 * ($quarterly['Q3 2026 Search revenue'] / [decimal]$quarterly['Q3 2025 Search revenue'] - 1)
    Q3PriorCloudMarginPct = 100 * $quarterly['Q3 2025 Cloud OI'] / [decimal]$quarterly['Q3 2025 Cloud revenue']
    Q3CloudMarginPct = 100 * $quarterly['Q3 2026 Cloud OI'] / [decimal]$quarterly['Q3 2026 Cloud revenue']
    Q3ServicesMarginPct = 100 * $quarterly['Q3 2026 Services OI'] / [decimal]$quarterly['Q3 2026 Services revenue']
    Q3TACRatePct = 100 * $quarterly['Q3 2026 TAC'] / [decimal]$quarterly['Q3 2026 advertising revenue']
    Q4FY22SearchGrowthPct = 100 * ($quarterly['Q4 2022 Search revenue'] / [decimal]$quarterly['Q4 2021 Search revenue'] - 1)
    Q4FY22YouTubeAdGrowthPct = 100 * ($quarterly['Q4 2022 YouTube ads'] / [decimal]$quarterly['Q4 2021 YouTube ads'] - 1)
    Q4FY22NetworkAdGrowthPct = 100 * ($quarterly['Q4 2022 Network ads'] / [decimal]$quarterly['Q4 2021 Network ads'] - 1)
} | Format-List

$usdRate = @{ EUR = $usdPerEur; CAD = $usdPerEur / $cadPerEur; HKD = $usdPerEur / $hkdPerEur; SGD = $usdPerEur / $sgdPerEur }
$confirmedIssuance = [decimal]0
$pricedIssuance = [decimal]0
'POST-QUARTER BOND MATURITIES (face, millions)'
$tranches = foreach ($tranche in $postQuarterTranches) {
    $faceUSD = $usdRate[$tranche.Currency] * [decimal]$tranche.Face
    if ($tranche.Currency -in @('EUR', 'CAD')) { $confirmedIssuance += $faceUSD }
    else { $pricedIssuance += $faceUSD }
    [pscustomobject][ordered]@{
        Currency = $tranche.Currency
        Due = $tranche.Due
        LocalFace = $tranche.Face
        USDFace = [decimal]::Round($faceUSD, 3)
    }
}
$tranches | Format-Table -AutoSize
[pscustomobject][ordered]@{
    Sep30DebtFaceUSDMillions = $q3FaceDebt
    Sep30DebtCarryingUSDMillions = $q3LongDebtCarrying + $q3CurrentDebtCarrying
    ClosedEuroAndCanadianBondsUSDMillions = [decimal]::Round($confirmedIssuance, 3)
    PricedHongKongAndSingaporeBondsUSDMillions = [decimal]::Round($pricedIssuance, 3)
    AnnouncedWaymoLoanUSDMillions = $waymoTermLoan
    ClosedEnergyPrepayLoanUSDMillions = $novemberEnergyTermLoan
    FaceBeforeAsianBondsOrWaymoUSDMillions = [decimal]::Round($q3FaceDebt + $confirmedIssuance + $novemberEnergyTermLoan, 3)
    FaceIncludingAsianBondsAndWaymoUSDMillions = [decimal]::Round($q3FaceDebt + $confirmedIssuance + $novemberEnergyTermLoan + $pricedIssuance + $waymoTermLoan, 3)
    Sep30CashAndMarketableSecuritiesUSDMillions = $q3Cash + $q3MarketableDebt + $q3MarketableEquity
    Sep30CashAndMarketableDebtUSDMillions = $q3Cash + $q3MarketableDebt
    Sep30MarketableEquityUSDMillions = $q3MarketableEquity
    Sep30NonmarketableSecuritiesUSDMillions = $q3Nonmarketable
} | Format-List
