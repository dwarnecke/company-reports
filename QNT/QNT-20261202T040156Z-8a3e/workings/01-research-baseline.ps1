$ErrorActionPreference = 'Stop'

# Consolidated source inputs in USD thousands, except shares and rates.
# Annual: 424B4, pp. F-7 and F-9 to F-11. Interim: September 2026 10-Q, pp. 4, 6 and 7.
$fy25 = [ordered]@{
    Revenue = 30931; CostOfRevenue = 4730; IntangibleAmortization = 11357
    OperatingIncome = -199295; NetIncome = -192561; DepreciationAmortization = 29775
    CapitalExpenditures = 65077; LicenseCashPayments = 10000; StockCompensation = 0
    ResearchDevelopment = 165421; OperatingCashFlow = -160273; NetInterestIncome = 12682
    WarrantLoss = 2900; SalesTypeLeaseRevenue = 16526; Cash = 762642; Goodwill = 784822
    CloudResearchSupport = 14780; PrioritizationPayment = -375; SubleaseRevenue = 0
    WorkingCapital = @(-258, -98, -6762, -5431, 1155, 0, 11746)
    OtherOperatingAssetsLiabilities = @(-1161, 585); SalesTypeLeaseCollections = 5773
}
$fy24 = [ordered]@{
    Revenue = 22979; CostOfRevenue = 10807; IntangibleAmortization = 11357
    OperatingIncome = -152754; NetIncome = -144071; DepreciationAmortization = 32225
    CapitalExpenditures = 13982; LicenseCashPayments = 0; StockCompensation = @(255, 108)
    ResearchDevelopment = 122242; OperatingCashFlow = -120910; NetInterestIncome = 10025
    WarrantLoss = 700; SalesTypeLeaseRevenue = 0; Cash = 172343; Goodwill = 730083
    CloudResearchSupport = 23256; PrioritizationPayment = -277; SubleaseRevenue = 0
    WorkingCapital = @(-3773, -469, -9306, -5140, -2, -86, 631)
    OtherOperatingAssetsLiabilities = @(-399, 0); SalesTypeLeaseCollections = 0
}
$nine25 = [ordered]@{
    Revenue = 23908; CostOfRevenue = 3728; IntangibleAmortization = 8517
    OperatingIncome = -133841; NetIncome = -139442; DepreciationAmortization = 22442
    CapitalExpenditures = 61021; LicenseCashPayments = 0; StockCompensation = 0
    ResearchDevelopment = 117822; OperatingCashFlow = -96859; NetInterestIncome = 5415
    WarrantLoss = 9900; SalesTypeLeaseRevenue = 16526; Cash = 617155
    CloudResearchSupport = 7712; PrioritizationPayment = -330; SubleaseRevenue = 0
    WorkingCapital = @(1769, 424, -1064, 5718, 76, 0, 7052)
    OtherOperatingAssetsLiabilities = @(926, 84); SalesTypeLeaseCollections = 4330
}
$nine26 = [ordered]@{
    Revenue = 22285; CostOfRevenue = 14618; IntangibleAmortization = 12554
    OperatingIncome = -764992; NetIncome = -850964; DepreciationAmortization = 27868
    CapitalExpenditures = 64705; LicenseCashPayments = 0; StockCompensation = 484699
    ResearchDevelopment = 519433; OperatingCashFlow = -229912; NetInterestIncome = 23807
    WarrantLoss = 111815; SalesTypeLeaseRevenue = 0; Cash = 1936114; Goodwill = 771506
    CloudResearchSupport = 22102; PrioritizationPayment = -65; SubleaseRevenue = 248
    WorkingCapital = @(1804, 224, -20836, 4864, -1126, 0, 12481)
    OtherOperatingAssetsLiabilities = @(-16100, -253); SalesTypeLeaseCollections = 4330
}
$ipoCompensation = [decimal]431651
# Gross profit uses only the share of acquired-intangible amortization allocated
# to cost of revenue in the November 5 release, Exhibit 99.1 gross-profit reconciliation.
$quarter3 = @{ Revenue = 9050; CostOfRevenue = 3194; DirectIntangibleAmortization = 2839; StockCompensation = 37239; OperatingLoss = -132815 }
$quarter3Prior = @{ Revenue = 2715; CostOfRevenue = 1058; DirectIntangibleAmortization = 2839 }
$ipoCashProceeds = [decimal]1628774
$ipoCashIssuanceCosts = [decimal]28844
$licenseNoncashAcquisition = [decimal]59952
$ipoPrice = [decimal]60
$ipoShares = [decimal]28500000
# 424B4 F-9 and Note 5, plus Honeywell 2025 10-K Notes 3 and 22.
$fy23Cash = [decimal]167269
$fy23Goodwill = [decimal]740981
$fy23HoneywellSalesProxy = [decimal]12000
$classANovember = [decimal]45555575
$unitsNovember = [decimal]220260482
$commerceShares = [decimal]2369528
$legacyRsus = [decimal]189452
$newPlanRsus = [decimal]5584728
$unvestedIssuedShares = [decimal]939755
$optionShares = [decimal]122791
$optionStrike = [decimal]60
$juneClassA = [decimal]36134196
$juneUnits = [decimal]226771877
$septemberClassA = [decimal]43313266
$septemberUnits = [decimal]222338654
$treasuryShares = [decimal]72863
$treasuryCost = [decimal]3803000
$licenseCurrent = [decimal]4607
$licenseLongTerm = [decimal]55345
$accruedInterest = [decimal]3974
$licenseAnnualPayment = [decimal]10000
$licenseContractYears = [decimal]10
$operatingLeaseMaturities = @([decimal]1180, [decimal]4652, [decimal]4311, [decimal]4105, [decimal]3686, [decimal]27784)
$operatingLeaseImputedInterest = [decimal]13723
$septemberSalesTypeLeaseReceivable = [decimal]11546
$cashTaxWithholding = [decimal]130780
$compensationAndEmployerTaxes = [decimal]501920
$nineMonthResearchCompensation = [decimal]321902
$commerceFunding = [decimal]100000
$fy25Rpo = [decimal]80700
$juneRpo = [decimal]74200
$septemberRpo = [decimal]149400
$rpoCumulativeRates = @([decimal]0.469, [decimal]0.826, [decimal]0.941, [decimal]0.992)
$knownCash = [decimal]100
$knownRate = [decimal]0.25

$discountFactor = [decimal]1
foreach ($period in 1..2) {
    $discountFactor *= [decimal]1 + $knownRate
}
$knownPresentValue = $knownCash / $discountFactor
if ($knownPresentValue -ne [decimal]64) {
    throw 'Decimal control failed. Expected a present value of 64.'
}
Write-Output "Decimal control present value: $knownPresentValue"

# Convert every input before doing arithmetic. The working-capital entries are
# the reported cash effects of AR, related receivables, other current assets,
# AP, related payables, separately shown related deferred revenue, and accruals.
foreach ($source in @($fy25, $fy24, $nine25, $nine26)) {
    foreach ($line in @($source.Keys)) {
        $total = [decimal]0
        foreach ($amount in $source[$line]) {
            $total += [decimal]$amount
        }
        $source[$line] = $total
    }
}

$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) {
    if ($line -in @('Cash', 'Goodwill')) {
        $ttm[$line] = $nine26[$line]
        continue
    }
    $ttm[$line] = $fy25[$line] + $nine26[$line] - $nine25[$line]
}

$periods = [ordered]@{ TTM = $ttm; FY2025 = $fy25; FY2024 = $fy24; NineMonths2026 = $nine26; NineMonths2025 = $nine25 }
foreach ($name in $periods.Keys) {
    $period = $periods[$name]
    Write-Output "`n$name (USD thousands)"
    foreach ($line in $period.Keys) {
        Write-Output "$line = $($period[$line])"
    }
    Write-Output "Narrow working capital investment = $(-$period.WorkingCapital)"
    $broadInvestment = -($period.WorkingCapital + $period.OtherOperatingAssetsLiabilities + $period.SalesTypeLeaseCollections)
    Write-Output "All reported operating asset/liability line investment = $broadInvestment"
    $cashAfterInvestment = $period.OperatingCashFlow - $period.CapitalExpenditures - $period.LicenseCashPayments
    Write-Output "Cash after capital expenditures and license payments = $cashAfterInvestment"
}
Write-Output "`nFY2023 (USD thousands)"
Write-Output "Cash = $fy23Cash"
Write-Output "Goodwill = $fy23Goodwill"
Write-Output "Honeywell sales proxy = $fy23HoneywellSalesProxy"

$settledBasicShares = $classANovember + $unitsNovember - $commerceShares
$dilutedBeforeOptions = $settledBasicShares + $legacyRsus + $newPlanRsus
$grossDiluted = $dilutedBeforeOptions + $optionShares
$grossDilutedWithCommerce = $grossDiluted + $commerceShares
Write-Output "`nFully distributed shares and share equivalents"
Write-Output "June 30 reported Class A plus units = $($juneClassA + $juneUnits)"
Write-Output "September 30 pre-Commerce Class A plus units = $($septemberClassA + $septemberUnits - $commerceShares)"
Write-Output "November 9 Class A plus units, including Commerce = $($classANovember + $unitsNovember)"
Write-Output "November 9 excluding Commerce = $settledBasicShares"
Write-Output "Before options, including outstanding RSUs = $dilutedBeforeOptions"
Write-Output "Gross fully diluted excluding Commerce = $grossDiluted"
Write-Output "Gross fully diluted including Commerce = $grossDilutedWithCommerce"
Write-Output "Aggregate option strike proceeds in USD if all options are exercised = $($optionShares * $optionStrike)"
Write-Output "Issued restricted shares included in Class A = $unvestedIssuedShares"
Write-Output "Treasury share carrying cost per share = $($treasuryCost / $treasuryShares)"

Write-Output "`nOperating bridges (USD thousands unless marked percent)"
Write-Output "TTM operating income excluding IPO compensation = $($ttm.OperatingIncome + $ipoCompensation)"
Write-Output "TTM stock compensation excluding IPO charge = $($ttm.StockCompensation - $ipoCompensation)"
Write-Output "TTM net income excluding IPO compensation and warrant loss, before tax effects = $($ttm.NetIncome + $ipoCompensation + $ttm.WarrantLoss)"
Write-Output "Q3 operating income excluding all stock compensation = $([decimal]$quarter3.OperatingLoss + [decimal]$quarter3.StockCompensation)"
Write-Output "TTM research and development expense excluding stock compensation = $($ttm.ResearchDevelopment - $nineMonthResearchCompensation)"
Write-Output "Nine-month employer payroll taxes on SBC vesting = $($compensationAndEmployerTaxes - $nine26.StockCompensation)"
Write-Output "TTM cash after investment and financing cash for employee tax withholding = $($ttm.OperatingCashFlow - $ttm.CapitalExpenditures - $ttm.LicenseCashPayments - $cashTaxWithholding)"
foreach ($quarter in @($quarter3, $quarter3Prior)) {
    $grossProfit = [decimal]$quarter.Revenue - [decimal]$quarter.CostOfRevenue - [decimal]$quarter.DirectIntangibleAmortization
    Write-Output "Q3 GAAP gross profit and margin percent = $grossProfit, $([decimal]100 * $grossProfit / [decimal]$quarter.Revenue)"
}
Write-Output "Nine-month cloud, research and support revenue growth percent = $([decimal]100 * ($nine26.CloudResearchSupport / $nine25.CloudResearchSupport - [decimal]1))"
Write-Output "FY2025 net revenue growth percent = $([decimal]100 * ($fy25.Revenue / $fy24.Revenue - [decimal]1))"
Write-Output "Gross IPO proceeds = $($ipoShares * $ipoPrice / [decimal]1000)"
Write-Output "IPO net cash proceeds after cash issuance costs = $($ipoCashProceeds - $ipoCashIssuanceCosts)"
Write-Output "FY2025 capitalized acquired license cost = $($fy25.LicenseCashPayments + $licenseNoncashAcquisition)"
Write-Output "License payable carrying amount = $($licenseCurrent + $licenseLongTerm)"
Write-Output "License payable plus separately reported accrued interest = $($licenseCurrent + $licenseLongTerm + $accruedInterest)"
Write-Output "Cash less license carrying amount = $($nine26.Cash - $licenseCurrent - $licenseLongTerm)"
Write-Output "Cash less license carrying amount and separately reported accrued interest = $($nine26.Cash - $licenseCurrent - $licenseLongTerm - $accruedInterest)"
Write-Output "Remaining September nominal license payments = $($licenseAnnualPayment * $licenseContractYears - $fy25.LicenseCashPayments - $nine26.LicenseCashPayments)"
$operatingLeaseTotal = [decimal]0
foreach ($payment in $operatingLeaseMaturities) {
    $operatingLeaseTotal += $payment
}
Write-Output "Operating lease payments and liability after imputed interest = $operatingLeaseTotal, $($operatingLeaseTotal - $operatingLeaseImputedInterest)"
# This financial statement bridge can differ by $1,000 across dates due to rounding.
$leaseCollections = $fy25.SalesTypeLeaseCollections + $nine26.SalesTypeLeaseCollections
$initialLeaseInvestment = $leaseCollections + $septemberSalesTypeLeaseReceivable
Write-Output "Sales-type lease collections through September 2026 = $leaseCollections"
Write-Output "Implied initial lease investment = $initialLeaseInvestment"
Write-Output "Implied sales-type lease asset carrying value at derecognition = $($initialLeaseInvestment - $fy25.SalesTypeLeaseRevenue)"
Write-Output "Commerce total funding per legally issued share in USD = $($commerceFunding * [decimal]1000 / $commerceShares)"
Write-Output "RPO increase since FY2025 = $($septemberRpo - $fy25Rpo)"
Write-Output "RPO increase since June = $($septemberRpo - $juneRpo)"
$lastRate = [decimal]0
foreach ($rate in $rpoCumulativeRates) {
    Write-Output "RPO at $rate cumulative = $($septemberRpo * $rate), incremental = $($septemberRpo * ($rate - $lastRate))"
    $lastRate = $rate
}
Write-Output "RPO beyond four years = $($septemberRpo * ([decimal]1 - $lastRate))"
