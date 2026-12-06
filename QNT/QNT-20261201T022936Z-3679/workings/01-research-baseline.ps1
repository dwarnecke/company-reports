$ErrorActionPreference = 'Stop'

# Amounts are in USD thousands unless the name specifies shares or percentages.
# Annual figures: Quantinuum June 2026 424B4, pp. F-7 and F-9 to F-10, notes 10 and 14.
# Interim figures: Quantinuum September 2026 10-Q, pp. 4 and 6, notes 2, 9 and 13.
$periods = [ordered]@{
    FY2024 = @{
        Revenue = 22979; OperatingIncome = -152754; NetIncome = -144071
        DA = 32225; Capex = 13982; SBC = 363; LicenseCash = 0
        OperatingCashFlow = -120910; ResearchExpense = 122242; WarrantLoss = 700
        NetInterestIncome = 10025; CostOfRevenue = 10807; SeparateAmortization = 11357
        Hardware = 0; Services = 23256; Prioritization = -277; Sublease = 0
        CurrentOperatingChanges = @(-3773, -469, -9306, -5140, -2, -86, 631)
        OtherOperatingChanges = @(0, -399, 0)
    }
    FY2025 = @{
        Revenue = 30931; OperatingIncome = -199295; NetIncome = -192561
        DA = 29775; Capex = 65077; SBC = 0; LicenseCash = 10000
        OperatingCashFlow = -160273; ResearchExpense = 165421; WarrantLoss = 2900
        NetInterestIncome = 12682; CostOfRevenue = 4730; SeparateAmortization = 11357
        Hardware = 16526; Services = 14780; Prioritization = -375; Sublease = 0
        CurrentOperatingChanges = @(-258, -98, -6762, -5431, 1155, 0, 11746)
        OtherOperatingChanges = @(5773, -1161, 585)
    }
    NineMonths2025 = @{
        Revenue = 23908; OperatingIncome = -133841; NetIncome = -139442
        DA = 22442; Capex = 61021; SBC = 0; LicenseCash = 0
        OperatingCashFlow = -96859; ResearchExpense = 117822; WarrantLoss = 9900
        NetInterestIncome = 5415; CostOfRevenue = 3728; SeparateAmortization = 8517
        Hardware = 16526; Services = 7712; Prioritization = -330; Sublease = 0
        CurrentOperatingChanges = @(1769, 424, -1064, 5718, 76, 0, 7052)
        OtherOperatingChanges = @(4330, 926, 84)
    }
    NineMonths2026 = @{
        Revenue = 22285; OperatingIncome = -764992; NetIncome = -850964
        DA = 27868; Capex = 64705; SBC = 484699; LicenseCash = 0
        OperatingCashFlow = -229912; ResearchExpense = 519433; WarrantLoss = 111815
        NetInterestIncome = 23807; CostOfRevenue = 14618; SeparateAmortization = 12554
        Hardware = 0; Services = 22102; Prioritization = -65; Sublease = 248
        CurrentOperatingChanges = @(1804, 224, -20836, 4864, -1126, 0, 12481)
        OtherOperatingChanges = @(4330, -16100, -253)
    }
}

# 10-Q cover, balance sheet, notes 11, 12 and 16. The government shares are in the
# Class A legal count, as are legally issued unvested restricted shares. Full
# vesting of reported unissued RSUs is a dilution convention.
$novemberClassA = [decimal]45555575
$novemberClassB = [decimal]220260482
$septemberClassA = [decimal]43313266
$septemberClassB = [decimal]222338654
$septemberCommonUnits = [decimal]263282392
$governmentShares = [decimal]2369528
$legacyRestrictedShares = [decimal]939755
$legacyRSUs = [decimal]189452
$newRSUs = [decimal]5584728
$options = [decimal]122791
$optionStrike = [decimal]60
$septemberTreasuryShares = [decimal]72863
$septemberTreasuryCost = [decimal]3803

# Other filed inputs: 10-Q notes 6, 10, 13, 16 and MD&A, IPO prospectus note 10,
# and the November earnings release under Financial Outlook and Appendix.
$transactionStockCompCatchUp = [decimal]431651
$rpoJune = [decimal]74200
$rpo = [decimal]149400
$rpoPercentages = @([decimal]46.9, [decimal]82.6, [decimal]94.1, [decimal]99.2)
$originalSalesTypeInvestment = [decimal]21600
$cashAtQuarterEnd = [decimal]1936114
$licenseRemainingPayments = [decimal]90000
$licenseCurrent = [decimal]4607
$licenseNonCurrent = [decimal]55345
$licenseAccruedInterest = [decimal]3974
$operatingLeasePV = [decimal]31995
$initialPublicOfferPrice = [decimal]60
$initialPublicOfferShares = [decimal]28500000
$initialPublicOfferNetUnderwriting = [decimal]1628774
$initialPublicOfferCashIssuanceCosts = [decimal]28844
$nineMonthAwardTaxWithholding = [decimal]130780
$q3Revenue = [decimal]9050
$priorQ3Revenue = [decimal]2715
$q3Services = [decimal]8834
$priorQ3Services = [decimal]2742
$q3GrossProfit = [decimal]3017
$q3AdjustedGrossProfit = [decimal]6750
$fy2026RevenueGuideLow = [decimal]31000
$fy2026RevenueGuideHigh = [decimal]34000
$forecast2026GlobalRevenue = [decimal]869900
$forecast2026GlobalGrowthPercent = [decimal]22.9
$ipoProspectusDate = [datetime]'2026-06-03'
$standardLockupDays = 180

$discountFactor = [decimal]1
foreach ($year in 1..2) {
    $discountFactor *= [decimal]1.10
}
if ([decimal]121 / $discountFactor -ne [decimal]100) {
    throw 'Known decimal calculation failed.'
}
'Known calculation: $121 discounted at 10% for two periods equals $100.'

foreach ($period in $periods.Values) {
    $currentEffect = [decimal]0
    foreach ($value in $period.CurrentOperatingChanges) { $currentEffect += [decimal]$value }
    $otherEffect = [decimal]0
    foreach ($value in $period.OtherOperatingChanges) { $otherEffect += [decimal]$value }
    $period.CurrentWorkingCapitalInvestment = -$currentEffect
    $period.BroadOperatingAssetInvestment = -($currentEffect + $otherEffect)
    $period.OperatingAndInvestingCashUse = -[decimal]$period.OperatingCashFlow + [decimal]$period.Capex + [decimal]$period.LicenseCash
    if ($period.Revenue -ne ($period.Hardware + $period.Services + $period.Prioritization + $period.Sublease)) {
        throw 'Revenue disaggregation did not reconcile.'
    }
}

$ttm = @{}
$metrics = @('Revenue', 'OperatingIncome', 'NetIncome', 'DA', 'Capex', 'SBC', 'LicenseCash',
    'OperatingCashFlow', 'ResearchExpense', 'WarrantLoss', 'NetInterestIncome', 'CostOfRevenue',
    'SeparateAmortization', 'Hardware', 'Services', 'Prioritization', 'Sublease',
    'CurrentWorkingCapitalInvestment', 'BroadOperatingAssetInvestment', 'OperatingAndInvestingCashUse')
foreach ($metric in $metrics) {
    $ttm[$metric] = [decimal]$periods.FY2025[$metric] + [decimal]$periods.NineMonths2026[$metric] - [decimal]$periods.NineMonths2025[$metric]
}
$metrics | ForEach-Object {
    [pscustomobject]@{
        Line = $_; TTM = $ttm[$_]; FY2025 = $periods.FY2025[$_]; FY2024 = $periods.FY2024[$_]
        NineMonths2026 = $periods.NineMonths2026[$_]; NineMonths2025 = $periods.NineMonths2025[$_]
    }
} | Format-Table -AutoSize

if ($septemberClassA + $septemberClassB - $governmentShares -ne $septemberCommonUnits) {
    throw 'September securities did not reconcile to reported Common Units.'
}
$basicLegalEquivalents = $novemberClassA + $novemberClassB
$basicNoncontingentEquivalents = $basicLegalEquivalents - $governmentShares
$unissuedRSUs = $legacyRSUs + $newRSUs
[pscustomobject]@{
    NovemberBasicLegalEquivalents = $basicLegalEquivalents
    NovemberBasicExGovernment = $basicNoncontingentEquivalents
    UnvestedRestrictedSharesAlreadyInLegalClassA = $legacyRestrictedShares
    UnvestedUnissuedRSUs = $unissuedRSUs
    DilutedExGovernmentAndOptions = $basicNoncontingentEquivalents + $unissuedRSUs
    DilutedIncludingGovernmentExOptions = $basicLegalEquivalents + $unissuedRSUs
    GrossAllInSharesAssumingOptionsExercise = $basicLegalEquivalents + $unissuedRSUs + $options
    OptionStrikeUSD = $optionStrike
    GrossOptionExerciseCash = $options * $optionStrike / [decimal]1000
    TreasuryAverageBookCostPerShareUSD = $septemberTreasuryCost * [decimal]1000 / $septemberTreasuryShares
    IPOGrossProceeds = $initialPublicOfferShares * $initialPublicOfferPrice / [decimal]1000
    IPOCashProceedsAfterCashIssuanceCosts = $initialPublicOfferNetUnderwriting - $initialPublicOfferCashIssuanceCosts
    IPOCashAfterNineMonthAwardTaxWithholding = $initialPublicOfferNetUnderwriting - $initialPublicOfferCashIssuanceCosts - $nineMonthAwardTaxWithholding
    StandardLockup180DayDate = $ipoProspectusDate.AddDays($standardLockupDays).ToString('yyyy-MM-dd')
    CapturedIPOStockCompCatchUp = $transactionStockCompCatchUp
    TTMOperatingIncomeExSolelyIPOCatchUp = $ttm.OperatingIncome + $transactionStockCompCatchUp
    TTMStockCompExSolelyIPOCatchUp = $ttm.SBC - $transactionStockCompCatchUp
    LicensePayableCarryingValue = $licenseNonCurrent + $licenseCurrent
    LicensePayableIncludingAccruedInterest = $licenseNonCurrent + $licenseCurrent + $licenseAccruedInterest
    LicenseRemainingNominalPayments = $licenseRemainingPayments
    CashLessLicensePayable = $cashAtQuarterEnd - $licenseNonCurrent - $licenseCurrent
    CashLessLicensePayableAndAccruedInterest = $cashAtQuarterEnd - $licenseNonCurrent - $licenseCurrent - $licenseAccruedInterest
    OperatingLeasePresentValue = $operatingLeasePV
    FY2025LeaseRevenuePercent = [decimal]$periods.FY2025.Hardware / [decimal]$periods.FY2025.Revenue * [decimal]100
    FY2025LeaseAssetCarryingValueApproximate = $originalSalesTypeInvestment - [decimal]$periods.FY2025.Hardware
    RevenueGrowthFY2025Percent = ([decimal]$periods.FY2025.Revenue / [decimal]$periods.FY2024.Revenue - 1) * [decimal]100
    RevenueGrowth9MPercent = ([decimal]$periods.NineMonths2026.Revenue / [decimal]$periods.NineMonths2025.Revenue - 1) * [decimal]100
    ServiceGrowth9MPercent = ([decimal]$periods.NineMonths2026.Services / [decimal]$periods.NineMonths2025.Services - 1) * [decimal]100
    ServiceGrowthQ3Percent = ($q3Services / $priorQ3Services - 1) * [decimal]100
    RevenueGrowthQ3Percent = ($q3Revenue / $priorQ3Revenue - 1) * [decimal]100
    Q3GAAPGrossMarginPercent = $q3GrossProfit / $q3Revenue * [decimal]100
    Q3AdjustedGrossMarginPercent = $q3AdjustedGrossProfit / $q3Revenue * [decimal]100
    RpoNextTwelveMonths = $rpo * $rpoPercentages[0] / [decimal]100
    RpoCumulativeTwoYears = $rpo * $rpoPercentages[1] / [decimal]100
    RpoCumulativeThreeYears = $rpo * $rpoPercentages[2] / [decimal]100
    RpoCumulativeFourYears = $rpo * $rpoPercentages[3] / [decimal]100
    RpoIncreaseSinceJune = $rpo - $rpoJune
    ImpliedQ4ManagementGuideLow = $fy2026RevenueGuideLow - [decimal]$periods.NineMonths2026.Revenue
    ImpliedQ4ManagementGuideHigh = $fy2026RevenueGuideHigh - [decimal]$periods.NineMonths2026.Revenue
    GartnerImplied2025GlobalRevenue = $forecast2026GlobalRevenue / (1 + $forecast2026GlobalGrowthPercent / [decimal]100)
} | Format-List
