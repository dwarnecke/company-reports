# Inputs in millions of RMB unless a variable specifies different units.
# Annual inputs are in FY2024, FY2025, FY2026 order.
# Interim inputs are in September 2025, September 2026 order.
# Alibaba FY2026 Form 20-F, Items 4 and 5 and audited financial statements.
# Alibaba September 2026 Form 6-K exhibit 99.1 and September 2025 comparatives.
$ErrorActionPreference = 'Stop'

$usdPerEur = [decimal] '1.0894'
$cnyPerEur = [decimal] '7.2472'
$hkdPerEur = [decimal] '8.5326'

$annual = [ordered] @{
    Revenue = @(941168, 996347, 1023670)
    OperatingIncome = @(113350, 140905, 50150)
    NetIncome = @(71332, 125976, 102127)
    OrdinaryShareholderNetIncome = @(79741, 129470, 105904)
    InterestAndInvestmentIncome = @(-9964, 20759, 87512)
    PropertyDepreciationBundled = @(26640, 29260, 37067)
    IntangibleAmortizationAndImpairment = @(21592, 6336, 5079)
    IntangibleImpairment = @(12089, 634, 1729)
    AmortizationIncludingLicensedCopyrights = @(17864, 13199, 10051)
    TotalCapex = @(32087, 85972, 126063)
    FcfCapex = @(27579, 84278, 122021)
    OperatingCashFlow = @(182593, 163509, 76213)
    CompanyFreeCashFlow = @(156210, 73870, -46609)
    TotalSbc = @(18546, 15577, 14821)
    NonCashSbc = @(18546, 13970, 11180)
    ProductDevelopmentExpense = @(52256, 57151, 66533)
    GrossBusinessCombinationPayments = @(2325, 612, 1503)
    NetBusinessCombinationPayments = @(2204, -353, 1212)
    PurchasedIntangibles = @(842, 0, 874)
    AdditionalSubsidiaryStakes = @(5821, 21949, 16768)
    EquityAndDebtSecuritiesAcquisitions = @(15240, 10342, 63753)
    EquityAndDebtSecuritiesDisposals = @(21966, 18214, 80685)
    EquityMethodAcquisitions = @(3525, 3822, 3723)
    EquityMethodDisposalsAndDistributions = @(1265, 1520, 5627)
    SubsidiaryDisposalProceeds = @(699, -5077, 11421)
    WorkingCapitalAssetCashUse = @(37621, 50590, 67931)
    WorkingCapitalAccrualCashSource = @(27126, 25873, 37933)
    WorkingCapitalDepositCashSource = @(-560, -12463, -38)
    WorkingCapitalAdvanceCashSource = @(2070, 11224, 9462)
    GoodwillImpairment = @(10521, 6171, 9515)
    CompanyAdjustedEbita = @(165028, 173065, 76416)
    CompanyNonGaapNetIncome = @(157479, 158122, 60658)
}
$halfYear = [ordered] @{
    Revenue = @(495447, 540472)
    OperatingIncome = @(40353, 44277)
    NetIncome = @(62994, 74864)
    OrdinaryShareholderNetIncome = @(64106, 75072)
    InterestAndInvestmentIncome = @(37468, 82309)
    PropertyDepreciationBundled = @(15074, 25233)
    IntangibleAmortization = @(1633, 1321)
    TotalCapex = @(70177, 118155)
    FcfCapex = @(70057, 118123)
    OperatingCashFlow = @(30771, 38635)
    CompanyFreeCashFlow = @(-40655, -79142)
    TotalSbc = @(6870, 6731)
    NonCashSbc = @(6076, 5826)
    ProductDevelopmentExpense = @(32096, 45161)
    NetInvestmentAndAcquisitionInflows = @(29710, 7303)
    GoodwillImpairment = @(0, 4458)
    CompanyAdjustedEbita = @(47917, 59965)
    CompanyNonGaapNetIncome = @(43862, 40624)
    ReceivablesPrepaymentsOtherCurrent = @(232673, 350307)
    AccruedPayablesOtherCurrent = @(340769, 412610)
    MerchantDeposits = @(251, 231)
    DeferredRevenueAdvancesCurrent = @(71241, 90805)
}
$annualSegments = @(
    @{ Name = 'China E-commerce'; Revenue = @(508380, 554217); Ebita = @(193223, 107509) }
    @{ Name = 'International Digital Commerce'; Revenue = @(132300, 144170); Ebita = @(-15137, -2051) }
    @{ Name = 'Cloud Intelligence'; Revenue = @(118028, 158132); Ebita = @(10556, 14265) }
    @{ Name = 'All others'; Revenue = @(338347, 254367); Ebita = @(-9499, -35737) }
    @{ Name = 'Unallocated'; Revenue = @(1924, 2340); Ebita = @(-4337, -5150) }
    @{ Name = 'Intersegment elimination'; Revenue = @(-102632, -89556); Ebita = @(-1741, -2420) }
)
$interimSegments = @(
    @{ Name = 'Alibaba E-commerce'; Revenue = @(392241, 403099); Ebita = @(51324, 78600) }
    @{ Name = 'AI Cloud and Compute Services'; Revenue = @(73332, 109410); Ebita = @(6419, 14466) }
    @{ Name = 'AI Labs and Applications'; Revenue = @(5822, 7773); Ebita = @(-6659, -24364) }
    @{ Name = 'All others'; Revenue = @(57747, 56517); Ebita = @(-307, -6644) }
    @{ Name = 'Unallocated'; Revenue = @(1096, 1325); Ebita = @(-1640, -786) }
    @{ Name = 'Intersegment elimination'; Revenue = @(-34791, -37652); Ebita = @(-1220, -1307) }
)
$debtSeptember = [ordered] @{
    CurrentBank = 23250
    NoncurrentBank = 66241
    SeniorNotes = 114577
    ConvertibleNotes = 54298
    ExchangeableBonds = 8843
}
$bankMaturitiesMarch = @(28224, 1453, 4849, 5420, 26951, 8777)
$noteMaturitiesMarch = @(0, 17617, 8400, 5000, 17271, 69922)
$cashAndEquivalents = 192143
$shortTermInvestments = 168017
$unrestrictedTreasury = 487929
$marchUnrestrictedTreasury = 520824
$otherInvestments = @(67081, 403249)
$equityMethodInvestments = 192558
$nonControllingInterests = 56101
$mezzanineEquity = 7643
$placementHkdMillions = 80000
$placementNetHkdMillions = 79700
$placementPriceHkd = [decimal] '112.70'
$exchangeablesHkdMillions = 12000
$marchUsGaapShares = [decimal] 18580374278
$mayUsGaapShares = [decimal] 18669888147
$mayHkexIssuedShares = [decimal] 19193071958
$placementShares = [decimal] 710000000
$octoberHkexIssuedShares = [decimal] 19901959514
$quarterBasicSharesMillions = [decimal] 19127
$quarterDilutedSharesMillions = [decimal] 19777
$halfYearBasicSharesMillions = [decimal] 18899
$halfYearDilutedSharesMillions = [decimal] 19550
$halfYearEmployeeDilutionMillions = [decimal] 119
$halfYearNoteDilutionMillions = [decimal] 532
$ordinaryPerAds = [decimal] 8
$contextCny = [ordered] @{
    FY2023Revenue = 868687
    FY2023OperatingIncome = 100351
    FY2023NetIncome = 65573
    FY2023OperatingCashFlow = 199752
    FY2023Capex = 34330
    FY2025SunArtDisposalLoss = 13123
    FY2025IntimeDisposalLoss = 8515
    FY2025ClassActionProvision = 3145
    FY2026TrendyolGoDisposalGain = 6000
    FY2026ChinaCommerceCmr = 343867
    FY2025ChinaCommerceCmr = 326769
    FY2026ChinaQuickCommerce = 78520
    FY2025ChinaQuickCommerce = 53588
    H126ChinaCommerceCmr = 157580
    H125ChinaCommerceCmr = 168054
    H126ChinaQuickCommerce = 112052
    H125ChinaQuickCommerce = 84851
    H126InternationalCommerce = 53484
    H125InternationalCommerce = 56056
    SeptemberCloudQuarterRevenue = 60973
    SeptemberCloudQuarterEbita = 8838
    SeptemberAiProductQuarterRevenue = 17918
    H126InvestmentRevaluationAndDisposalGains = 92432
    H125InvestmentRevaluationAndDisposalGains = 29320
    FY2026InvestmentRevaluationAndDisposalGains = 74416
    H126AntDividends = 3286
    H126AntShareOfProfit = 5023
    FY2026CloudRevenueFromAntAndAffiliates = 19134
    SeptemberCapitalCommitments = 62091
    MarchCapitalCommitments = 54136
    ChinaCalendar2025OnlineRetail = 15972200
    ChinaJanuaryOctober2026OnlineRetail = 16981100
    ChinaJanuaryOctober2026OnlineGoods = 10727400
    ChinaJanuaryOctober2026OnlineServices = 6253700
    PddSeptemberQuarterRevenue = 108300
    JdSeptemberQuarterRevenue = 309600
    MeituanLocalCommerceSeptemberQuarterRevenue = 78300
    MeituanLocalCommerceSeptemberQuarterOperatingProfit = 5700
}
$aliExpressFineEurMillions = [decimal] 550
$euDutyEur = [decimal] 3
$euHandlingFeeEur = [decimal] 2
$euDutyThresholdEur = [decimal] 150

# Check a known translation and a known ADS conversion before using either.
if (([decimal] 2000 / [decimal] 2 / 1000) -ne 1 -or ([decimal] 80 / $ordinaryPerAds) -ne 10) {
    throw 'Known calculation failed.'
}

$cnyPerUsd = $cnyPerEur / $usdPerEur
$hkdPerUsd = $hkdPerEur / $usdPerEur
function Convert-CnyMillionsToUsdBillions([decimal] $amount) {
    [decimal]::Round($amount / $cnyPerUsd / 1000, 3)
}

$ttm = [ordered] @{}
foreach ($line in $annual.Keys) {
    if ($halfYear.Contains($line)) {
        $ttm[$line] = [decimal] $annual[$line][2] + $halfYear[$line][1] - $halfYear[$line][0]
    }
}

$annual['PropertyDaPlusIntangibleAmortization'] = @()
$annual['PropertyDaPlusCopyrightAmortization'] = @()
$annual['WorkingCapitalInvestment'] = @()
$annual['NetInvestmentAndAcquisitionInflows'] = @()
for ($i = 0; $i -lt 3; $i++) {
    $annualAmortization = $annual.IntangibleAmortizationAndImpairment[$i] - $annual.IntangibleImpairment[$i]
    $workingCapitalInvestment = $annual.WorkingCapitalAssetCashUse[$i] - $annual.WorkingCapitalAccrualCashSource[$i] -
        $annual.WorkingCapitalDepositCashSource[$i] - $annual.WorkingCapitalAdvanceCashSource[$i]
    $netInvesting = $annual.EquityAndDebtSecuritiesDisposals[$i] - $annual.EquityAndDebtSecuritiesAcquisitions[$i] +
        $annual.EquityMethodDisposalsAndDistributions[$i] - $annual.EquityMethodAcquisitions[$i] -
        $annual.NetBusinessCombinationPayments[$i] + $annual.SubsidiaryDisposalProceeds[$i]
    $annual.PropertyDaPlusIntangibleAmortization += @($annual.PropertyDepreciationBundled[$i] + $annualAmortization)
    $annual.PropertyDaPlusCopyrightAmortization += @($annual.PropertyDepreciationBundled[$i] + $annual.AmortizationIncludingLicensedCopyrights[$i])
    $annual.WorkingCapitalInvestment += @($workingCapitalInvestment)
    $annual.NetInvestmentAndAcquisitionInflows += @($netInvesting)
}
$ttm.PropertyDaPlusIntangibleAmortization = $ttm.PropertyDepreciationBundled +
    $annual.IntangibleAmortizationAndImpairment[2] - $annual.IntangibleImpairment[2] +
    $halfYear.IntangibleAmortization[1] - $halfYear.IntangibleAmortization[0]
$ttm.NetInvestmentAndAcquisitionInflows = $annual.NetInvestmentAndAcquisitionInflows[2] +
    $halfYear.NetInvestmentAndAcquisitionInflows[1] - $halfYear.NetInvestmentAndAcquisitionInflows[0]
$balanceSheetWorkingCapital = for ($i = 0; $i -lt 2; $i++) {
    [decimal] $halfYear.ReceivablesPrepaymentsOtherCurrent[$i] - $halfYear.AccruedPayablesOtherCurrent[$i] -
        $halfYear.MerchantDeposits[$i] - $halfYear.DeferredRevenueAdvancesCurrent[$i]
}
$ttmWorkingCapitalProxy = $balanceSheetWorkingCapital[1] - $balanceSheetWorkingCapital[0]
$mayBasisDifference = $mayHkexIssuedShares - $mayUsGaapShares
$estimatedBasicShares = $octoberHkexIssuedShares - $mayBasisDifference

[pscustomobject] @{ CNYPerUSD = $cnyPerUsd; HKDPerUSD = $hkdPerUsd } | Format-List
$baselineRows = foreach ($line in $annual.Keys) {
    $ttmUsd = if ($ttm.Contains($line)) { Convert-CnyMillionsToUsdBillions $ttm[$line] }
    [pscustomobject] @{
        Line = $line
        FY2024 = Convert-CnyMillionsToUsdBillions $annual[$line][0]
        FY2025 = Convert-CnyMillionsToUsdBillions $annual[$line][1]
        FY2026 = Convert-CnyMillionsToUsdBillions $annual[$line][2]
        TTM = $ttmUsd
        TTM_RMB = $ttm[$line]
    }
}
$baselineRows | Format-Table -AutoSize

foreach ($segments in @($annualSegments, $interimSegments)) {
    $segmentRows = foreach ($segment in $segments) {
        [pscustomobject] @{
            Segment = $segment.Name
            PriorRevenue = Convert-CnyMillionsToUsdBillions $segment.Revenue[0]
            LatestRevenue = Convert-CnyMillionsToUsdBillions $segment.Revenue[1]
            PriorEbita = Convert-CnyMillionsToUsdBillions $segment.Ebita[0]
            LatestEbita = Convert-CnyMillionsToUsdBillions $segment.Ebita[1]
            LatestEbitaMargin = [decimal]::Round([decimal] $segment.Ebita[1] / $segment.Revenue[1] * 100, 1)
        }
    }
    $segmentRows | Format-Table -AutoSize
}

for ($i = 0; $i -lt 2; $i++) {
    $annualRevenueTotal = [decimal] 0
    $interimRevenueTotal = [decimal] 0
    $annualEbitaTotal = [decimal] 0
    $interimEbitaTotal = [decimal] 0
    foreach ($segment in $annualSegments) {
        $annualRevenueTotal += $segment.Revenue[$i]
        $annualEbitaTotal += $segment.Ebita[$i]
    }
    foreach ($segment in $interimSegments) {
        $interimRevenueTotal += $segment.Revenue[$i]
        $interimEbitaTotal += $segment.Ebita[$i]
    }
    if ($annualRevenueTotal -ne $annual.Revenue[$i + 1] -or
        $interimRevenueTotal -ne $halfYear.Revenue[$i] -or
        $annualEbitaTotal -ne $annual.CompanyAdjustedEbita[$i + 1] -or
        $interimEbitaTotal -ne $halfYear.CompanyAdjustedEbita[$i]) {
        throw 'Segment results do not reconcile to consolidated results.'
    }
}

$debtRmb = [decimal] 0
$debtRows = foreach ($line in $debtSeptember.Keys) {
    $debtRmb += $debtSeptember[$line]
    [pscustomobject] @{ Instrument = $line; RMBMillions = $debtSeptember[$line]; USDBillions = Convert-CnyMillionsToUsdBillions $debtSeptember[$line] }
}
$debtRows | Format-Table -AutoSize
$maturityRows = for ($i = 0; $i -lt $bankMaturitiesMarch.Count; $i++) {
    [pscustomobject] @{
        YearsFromMarch2026 = @('0-1', '1-2', '2-3', '3-4', '4-5', '5+')[$i]
        BankUSDBillions = Convert-CnyMillionsToUsdBillions $bankMaturitiesMarch[$i]
        NotesUSDBillions = Convert-CnyMillionsToUsdBillions $noteMaturitiesMarch[$i]
    }
}
$maturityRows | Format-Table -AutoSize

$contextRows = foreach ($line in $contextCny.Keys) {
    [pscustomobject] @{ Item = $line; RMBMillions = $contextCny[$line]; USDBillions = Convert-CnyMillionsToUsdBillions $contextCny[$line] }
}
$contextRows | Format-Table -AutoSize

[pscustomobject] @{
    TtmWorkingCapitalProxyRMBMillions = $ttmWorkingCapitalProxy
    TtmWorkingCapitalProxyUSDBillions = Convert-CnyMillionsToUsdBillions $ttmWorkingCapitalProxy
    GrossDebtRMBMillions = $debtRmb
    GrossDebtUSDBillions = Convert-CnyMillionsToUsdBillions $debtRmb
    CashAndShortTermInvestmentsUSDBillions = Convert-CnyMillionsToUsdBillions ($cashAndEquivalents + $shortTermInvestments)
    UnrestrictedTreasuryUSDBillions = Convert-CnyMillionsToUsdBillions $unrestrictedTreasury
    MarchUnrestrictedTreasuryUSDBillions = Convert-CnyMillionsToUsdBillions $marchUnrestrictedTreasury
    TreasuryLessGrossDebtUSDBillions = Convert-CnyMillionsToUsdBillions ($unrestrictedTreasury - $debtRmb)
    OtherInvestmentsExcludingTreasuryUSDBillions = Convert-CnyMillionsToUsdBillions ($otherInvestments[0] + $otherInvestments[1] - ($unrestrictedTreasury - $cashAndEquivalents - $shortTermInvestments))
    EquityMethodInvestmentsUSDBillions = Convert-CnyMillionsToUsdBillions $equityMethodInvestments
    NonControllingInterestsUSDBillions = Convert-CnyMillionsToUsdBillions $nonControllingInterests
    MezzanineEquityUSDBillions = Convert-CnyMillionsToUsdBillions $mezzanineEquity
    PlacementUSDBillions = $placementHkdMillions / $hkdPerUsd / 1000
    NetPlacementUSDBillions = $placementNetHkdMillions / $hkdPerUsd / 1000
    PlacementUSDDollarsPerOrdinary = $placementPriceHkd / $hkdPerUsd
    ExchangeableOriginalPrincipalUSDBillions = $exchangeablesHkdMillions / $hkdPerUsd / 1000
    MarchPlusPlacementAdsMillions = ($marchUsGaapShares + $placementShares) / $ordinaryPerAds / 1000000
    MayBasisDifferenceOrdinary = $mayBasisDifference
    BasicOrdinaryProxy = $estimatedBasicShares
    BasicAdsProxyMillions = $estimatedBasicShares / $ordinaryPerAds / 1000000
    OctoberHkexIssuedAdsEquivalentMillions = $octoberHkexIssuedShares / $ordinaryPerAds / 1000000
    QuarterBasicAdsMillions = $quarterBasicSharesMillions / $ordinaryPerAds
    QuarterDilutedAdsMillions = $quarterDilutedSharesMillions / $ordinaryPerAds
    HalfYearBasicAdsMillions = $halfYearBasicSharesMillions / $ordinaryPerAds
    HalfYearDilutedAdsMillions = $halfYearDilutedSharesMillions / $ordinaryPerAds
    PointInTimeDilutedAdsProxyMillions = ($estimatedBasicShares / 1000000 + $halfYearEmployeeDilutionMillions + $halfYearNoteDilutionMillions) / $ordinaryPerAds
    PointInTimeEmployeeDilutedAdsProxyMillions = ($estimatedBasicShares / 1000000 + $halfYearEmployeeDilutionMillions) / $ordinaryPerAds
    AliExpressFineUSDBillions = $aliExpressFineEurMillions * $usdPerEur / 1000
    EuDutyUSD = $euDutyEur * $usdPerEur
    EuHandlingFeeUSD = $euHandlingFeeEur * $usdPerEur
    EuDutyThresholdUSD = $euDutyThresholdEur * $usdPerEur
    TtmOperatingMarginPercent = $ttm.OperatingIncome / $ttm.Revenue * 100
    TtmCapexPercentRevenue = $ttm.TotalCapex / $ttm.Revenue * 100
    TtmCashFlowLessTotalCapexUSDBillions = Convert-CnyMillionsToUsdBillions ($ttm.OperatingCashFlow - $ttm.TotalCapex)
} | Format-List
