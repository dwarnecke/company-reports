$ErrorActionPreference = 'Stop'

# ServiceNow FY2025 10-K, Items 7 and 8. Dollar amounts in millions.
$fy = @{
    Revenue = @(13278, 10984, 8971); Subscription = @(12883, 10646, 8680)
    EBIT = @(1824, 1364, 762); NetIncome = @(1748, 1425, 1731)
    DA = @(738, 564, 562); Capex = @(868, 852, 694); SBC = @(1955, 1746, 1604)
    CashMA = @(1084, 113, 279); OtherIntangibles = @(43, 40, 3)
    StrategicPurchases = @(1056, 181, 75); CommissionAmortization = @(621, 550, 459)
    PurchasedDA = @(120, 94, 85); MAAssociated = @(109, 33, 38)
    Severance = @(74, 0, 0); Impairment = @(30, 0, 0)
    ContractExit = @(37, 0, 0); LegalSettlement = @(0, 17, 0)
    CFO = @(5444, 4267, 3398); Buybacks = @(1840, 696, 538)
    EquityIssuedForMA = @(1901, 0, 0)
    WA_Diluted = @(1046.691, 1042.113, 1027.953)
}
# Cash flow changes: receivables, capitalized commissions, prepayments, payables,
# deferred revenue, and accrued and other liabilities, net of acquisitions.
$fyWC = @(
    @(-312, -758, -384, 55, 1179, 249),
    @(-254, -713, -332, -52, 1179, 107),
    @(-300, -717, -203, -142, 1085, 176)
)
# Q3 2026 10-Q, Item 1 and MD&A; comparable nine-month periods.
$nine = @{
    Revenue = @(11863, 9710); Subscription = @(11536, 9417)
    EBIT = @(1050, 1381); NetIncome = @(1044, 1347)
    DA = @(1055, 526); Capex = @(346, 630); SBC = @(1846, 1461)
    CashMA = @(9167, 215); OtherIntangibles = @(0, 43)
    StrategicPurchases = @(191, 1020); CommissionAmortization = @(519, 454)
    PurchasedDA = @(494, 79); MAAssociated = @(153, 44)
    Severance = @(167, 53); Impairment = @(0, 30)
    ContractExit = @(0, 0); LegalSettlement = @(0, 0)
    CFO = @(3096, 3206); Buybacks = @(2225, 1243)
    EquityIssuedForMA = @(0, 434)
}
$nineWC = @(
    @(442, -589, -221, 81, -845, -122),
    @(740, -462, -199, 48, -713, -211)
)
$cash = 2393; $shortSecurities = 2214; $longSecurities = 2354
$commercialPaper = 2100; $commercialPaperRate = 0.0405; $revolver = 3000
$notePrincipal = @(750, 1500, 600, 650, 1250, 750)
$noteRates = @(0.0425, 0.014, 0.047, 0.0505, 0.054, 0.063)
$interestReported = @(23, 153, 18) # FY25, 9M26, 9M25
$outstanding = @(1037.917, 1047.278, 1032.437, 1023.620) # FY23 times 5
$q3Increment = 8.069
$totalEquity = @(5032, 7628, 9609, 12964) # FY22 through FY25
$annualDebt = @(1486, 1488, 1489, 1491) # carrying value, same periods
$normalizedTax = 0.25 # Historical comparison judgment
$historicRevenue = @(2608.816, 3460.437, 4519.484, 5896, 7245)
$historicEBIT = @(-42.426, 42.123, 198.863, 257, 355)
$fySubscriptionCost = @(2569, 1942)
$fyServicesCost = @(414, 345)
$fyOpEx = 8471

$keys = @('Revenue','Subscription','EBIT','NetIncome','DA','Capex','SBC','CashMA',
          'EquityIssuedForMA','OtherIntangibles','StrategicPurchases','CommissionAmortization',
          'PurchasedDA','MAAssociated','Severance','Impairment','ContractExit','LegalSettlement','CFO','Buybacks')
$ttm = @{}
$rows = foreach ($key in $keys) {
    $value = $fy[$key][0] + $nine[$key][0] - $nine[$key][1]
    $ttm[$key] = $value
    [pscustomobject]@{ Line = $key; TTM = $value; FY25 = $fy[$key][0]; FY24 = $fy[$key][1]; FY23 = $fy[$key][2] }
}
$wcFY = foreach ($components in $fyWC) { -($components | Measure-Object -Sum).Sum }
$wc9m = foreach ($components in $nineWC) { -($components | Measure-Object -Sum).Sum }
$wcTTM = $wcFY[0] + $wc9m[0] - $wc9m[1]
$rows += [pscustomobject]@{ Line = 'WC cash investment incl. commissions'; TTM = $wcTTM; FY25 = $wcFY[0]; FY24 = $wcFY[1]; FY23 = $wcFY[2] }
$cols = @($ttm.Revenue, $fy.Revenue[0], $fy.Revenue[1], $fy.Revenue[2])
$ops = @($ttm.EBIT, $fy.EBIT[0], $fy.EBIT[1], $fy.EBIT[2])
$rows += [pscustomobject]@{ Line = 'EBIT margin %'; TTM = 100*$ops[0]/$cols[0]; FY25 = 100*$ops[1]/$cols[1]; FY24 = 100*$ops[2]/$cols[2]; FY23 = 100*$ops[3]/$cols[3] }
$rows | Format-Table -AutoSize

$seniorTotal = ($notePrincipal | Measure-Object -Sum).Sum
$debtPrincipal = $seniorTotal + $commercialPaper
$liquid = $cash + $shortSecurities + $longSecurities
$interestTTM = $interestReported[0] + $interestReported[1] - $interestReported[2]
$interestCoupon = $commercialPaper * $commercialPaperRate
for ($i = 0; $i -lt $notePrincipal.Count; $i++) {
    $interestCoupon += $notePrincipal[$i] * $noteRates[$i]
}
[pscustomobject]@{
    LiquidAssets = $liquid
    DebtAtPar = $debtPrincipal
    NetDebtAtPar = $debtPrincipal - $liquid
    LiquidityWithRevolver = $liquid + $revolver
    CashAndShortSecuritiesAfterPaper = $cash + $shortSecurities - $commercialPaper
    GrossAnnualCoupon = $interestCoupon
    ReportedTTMInterest = $interestTTM
    ReportedInterestCover = $ttm.EBIT / $interestTTM
    CouponCover = $ttm.EBIT / $interestCoupon
    PointDilutedShares = $outstanding[0] + $q3Increment
    ChangeFY25BasicPercent = ( $outstanding[1] / $outstanding[2] - 1 ) * 100
    Change9M26BasicPercent = ( $outstanding[0] / $outstanding[1] - 1 ) * 100
    FY25SubscriptionGrossContribution = $fy.Subscription[0] - $fySubscriptionCost[0]
    FY25ServicesGrossContribution = $fy.Revenue[0] - $fy.Subscription[0] - $fyServicesCost[0]
    FY25OperatingCostsUnallocatedByRevenueType = $fyOpEx
    TTMGrowthVsFY25Percent = ($ttm.Revenue / $fy.Revenue[0] - 1) * 100
    YTDGrowthPercent = ($nine.Revenue[0] / $nine.Revenue[1] - 1) * 100
    FY23ToFY25RevenueCAGRPercent = ([math]::Pow($fy.Revenue[0] / $fy.Revenue[2],0.5)-1)*100
    FY20ToFY25RevenueCAGRPercent = ([math]::Pow($fy.Revenue[0] / $historicRevenue[2],0.2)-1)*100
} | Format-List
$returns = for ($i = 1; $i -lt $totalEquity.Count; $i++) {
    $averageCapital = ($totalEquity[$i] + $totalEquity[$i-1] + $annualDebt[$i] + $annualDebt[$i-1]) / 2
    [pscustomobject]@{ Year = 2022 + $i; AverageGrossBookCapital = $averageCapital; NormalizedReturnPercent = 100 * $fy.EBIT[3-$i] * (1-$normalizedTax) / $averageCapital }
}
$returns | Format-Table -AutoSize
$history = for ($i = 0; $i -lt $historicRevenue.Count; $i++) {
    [pscustomobject]@{ Year = 2018 + $i; Revenue = $historicRevenue[$i]; EBITMarginPercent = 100 * $historicEBIT[$i] / $historicRevenue[$i] }
}
$history | Format-Table -AutoSize
