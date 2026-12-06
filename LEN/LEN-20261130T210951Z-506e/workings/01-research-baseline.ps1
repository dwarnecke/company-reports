$ErrorActionPreference = 'Stop'

# Filing inputs in USD thousands, except home and share counts.
# Column order is FY25, FY24, FY23, 9M26, 9M25, FY22, FY21, FY20.
# Sources are Lennar's FY25 and FY22 10-Ks and its August 2026 10-Q.
$filingInputs = [ordered]@{
    Revenue                 = @(34186934, 35441452, 34233366, 22605467, 24819325, 33671010, 27130676, 22488854)
    TotalCosts              = @(31519110, 30671689, 28866807, 21531156, 22795426, 26949763, 22052243, 19373164)
    Pretax                  = @(2813863, 5184908, 5202304, 1102719, 2130822, 6014566, 5819058, 3123788)
    ConsolidatedEarnings    = @(2108300, 3967655, 3961291, 826977, 1610344, 4648501, 4456549, 2467553)
    LennarEarnings          = @(2078179, 3932533, 3938511, 818031, 1587942, 4614125, 4430111, 2465036)
    Depreciation            = @(134310, 115528, 110164, 104610, 99326, 87075, 85954, 94553)
    NetPropertyAdditions    = @(188629, 171503, 99799, 40829, 103424, 57214, 65172, 72752)
    StockCompensation       = @(163494, 176676, 160720, 117907, 138363, 184086, 134621, 107131)
    ReceivablesCash         = @(66764, -129212, -329191, 333172, -10286, -422398, -289776, 25868)
    InventoryCash           = @(-150921, -285095, 2274083, -1738751, -1314933, -2383821, -1960614, 781362)
    RealEstateDepositsCash  = @(-1549664, -1631783, -295761, -794939, -1248390, 0, 0, 0)
    OtherAssetsCash         = @(-186071, -113276, -85005, -103469, -209892, -13330, -121036, 90534)
    LoansHeldForSaleCash    = @(123733, -218393, -366728, 392267, 240394, -202920, -160785, 176617)
    PayablesLiabilitiesCash = @(-690751, 380380, -625862, -371236, -978048, 701113, 881309, 266488)
    OperatingCashFlow       = @(216812, 2403379, 5179738, -822184, -1542675, 3265668, 2532774, 4190819)
    AcquisitionsNetCash     = @(254492, 0, 0, 0, 254492, 0, 0, 0)
    UnconsolidatedFunding   = @(253713, 425562, 201042, 87871, 203010, 447401, 408183, 486217)
    CapitalDistributions    = @(281536, 231096, 99643, 182632, 235593, 398423, 362181, 220713)
    InvestmentPurchases     = @(3456, 4519, 8000, 6218, 3456, 93769, 128162, 45548)
    ValuationAndWriteoffs   = @(246220, 143265, 125338, 223922, 146893, 110693, 25696, 117825)
    TechnologyMarks         = @(130166, 25180, -50162, -61749, 7280, -655094, 510802, 0)
}
# For FY22–FY20 there is no stand-alone real estate deposit or acquisitions cash-flow line.
$unitInputs = [ordered]@{
    HomeRevenue             = @(32097245, 33778149, 32459129, 21601549, 23242401)
    HomeCost                = @(26423605, 26255353, 24900470, 18246493, 19070239)
    HomebuildingSga         = @(2678337, 2480309, 2231033, 2029930, 1981077)
    Deliveries              = @(82583, 80210, 73087, 58222, 59549)
    UnconsolidatedDelivery  = @(442, 383, 0, 208, 339) # FY23 unit amounts are not printed below.
    Orders                  = @(83978, 76951, 0, 61143, 63960) # FY23 orders are not printed below.
}
$classAShares = [decimal]207876222
$classBShares = [decimal]30024017
$homebuildingDebt = [decimal]4297251
$homebuildingCash = [decimal]1150115
$financialServicesDebt = [decimal]1584448
$calendar2025IndustrySales = [decimal]678000
$calendar2024IndustrySales = [decimal]686000
$fy2025FinancialServicesOp = [decimal]612466
$fy2025HomebuildingOp = [decimal]3015252
$fy2025MultifamilyOp = [decimal]-75455
$fy2025OtherOp = [decimal]-19099
$operatingSegments = [ordered]@{
    Homebuilding = @($fy2025HomebuildingOp, 0, 0, 1364361, 2297292)
    FinancialServices = @($fy2025FinancialServicesOp, 0, 0, 322732, 478635)
    Multifamily = @($fy2025MultifamilyOp, 0, 0, 33315, -31248)
    LennarOther = @($fy2025OtherOp, 0, 0, -127797, -79680)
    CorporateAndFoundation = @(-719301, 0, 0, -489892, -534177)
}
$mortgageDollars = @([decimal]19987000, [decimal]19845000, [decimal]13718000, [decimal]14492000)
$mortgageCount = @([decimal]55900, [decimal]54600, [decimal]39200, [decimal]40500)
$fy25MillroseExchangeLoss = [decimal]156076
$quarterlyFinancialServicesOneTimeBenefit = [decimal]39200
$quarterlyFinancialServicesNetOfMinority = [decimal]129500

function Get-TrailingValue([decimal[]]$values) {
    return $values[0] + $values[3] - $values[4]
}

if ((Get-TrailingValue @(100, 0, 0, 80, 70)) -ne [decimal]110) {
    throw 'Trailing-period arithmetic check failed.'
}

$periodNames = @('FY25', 'FY24', 'FY23', '9M26', '9M25', 'FY22', 'FY21', 'FY20')
$periods = @(
    for ($index = 0; $index -lt $periodNames.Count; $index++) {
        $row = [ordered]@{ Period = $periodNames[$index] }
        foreach ($line in $filingInputs.Keys) {
            $row[$line] = [decimal]$filingInputs[$line][$index]
        }
        $row.OperatingSubtotal = $row.Revenue - $row.TotalCosts
        $row.WorkingCapitalInvestment = -($row.ReceivablesCash + $row.InventoryCash + $row.RealEstateDepositsCash +
            $row.OtherAssetsCash + $row.LoansHeldForSaleCash + $row.PayablesLiabilitiesCash)
        $row.WorkingCapitalExcludingLoans = $row.WorkingCapitalInvestment + $row.LoansHeldForSaleCash
        [pscustomobject]$row
    }
)
$trailing = [ordered]@{ Period = 'TTM August 2026' }
foreach ($line in $periods[0].PSObject.Properties.Name | Where-Object { $_ -ne 'Period' }) {
    $trailing[$line] = Get-TrailingValue @($periods.$line)
}

'Baseline, USD thousands including both bridge periods'
foreach ($row in @([pscustomobject]$trailing) + $periods) {
    $row | Format-List | Out-String -Width 180 | Write-Output
}

'Homebuilding unit economics, USD thousands per home or percentage'
foreach ($index in @(0, 1, 3, 4)) {
    $units = [decimal]$unitInputs.Deliveries[$index] - [decimal]$unitInputs.UnconsolidatedDelivery[$index]
    $revenue = [decimal]$unitInputs.HomeRevenue[$index]
    $cost = [decimal]$unitInputs.HomeCost[$index]
    $sga = [decimal]$unitInputs.HomebuildingSga[$index]
    [pscustomobject]@{
        Period = $periodNames[$index]
        ConsolidatedHomes = $units
        RevenuePerHome = [decimal]::Round($revenue / $units, 2)
        CostPerHome = [decimal]::Round($cost / $units, 2)
        GrossProfitPerHome = [decimal]::Round(($revenue - $cost) / $units, 2)
        AfterSgaPerHome = [decimal]::Round(($revenue - $cost - $sga) / $units, 2)
        GrossMarginPct = [decimal]::Round(100 * ($revenue - $cost) / $revenue, 2)
    } | Format-List | Out-String -Width 140 | Write-Output
}

$ttmHomes = Get-TrailingValue $unitInputs.Deliveries
$ttmOrders = Get-TrailingValue $unitInputs.Orders
$ttmHomeRevenue = Get-TrailingValue $unitInputs.HomeRevenue
$ttmHomeCost = Get-TrailingValue $unitInputs.HomeCost
$fy23GrossMargin = 100 * ([decimal]$unitInputs.HomeRevenue[2] - [decimal]$unitInputs.HomeCost[2]) / [decimal]$unitInputs.HomeRevenue[2]
[pscustomobject]@{
    TtmHomes = $ttmHomes
    TtmOrders = $ttmOrders
    TtmHomeGrossMarginPct = [decimal]::Round(100 * ($ttmHomeRevenue - $ttmHomeCost) / $ttmHomeRevenue, 2)
    FY23HomeGrossMarginPct = [decimal]::Round($fy23GrossMargin, 2)
    CombinedCommonShares = $classAShares + $classBShares
    NetHomebuildingDebtThousands = $homebuildingDebt - $homebuildingCash
    ConsolidatedDebtThousands = $homebuildingDebt + $financialServicesDebt
    IndustryCalendar2025GrowthPct = [decimal]::Round(100 * ($calendar2025IndustrySales / $calendar2024IndustrySales - 1), 2)
} | Format-List

'Trailing segment earnings, USD thousands'
$segmentBridge = [ordered]@{}
foreach ($segment in $operatingSegments.Keys) {
    $segmentBridge[$segment] = Get-TrailingValue $operatingSegments[$segment]
}
$segmentTotal = [decimal]0
foreach ($segmentEarnings in $segmentBridge.Values) {
    $segmentTotal += $segmentEarnings
}
if ($segmentTotal -ne $trailing.Pretax) {
    throw 'Trailing segment earnings do not reconcile to trailing pretax earnings.'
}
[pscustomobject]$segmentBridge | Format-List

'Other calculations, USD thousands'
[pscustomobject]@{
    FinancialServicesQ3ExcludingSpecialBenefit = $quarterlyFinancialServicesNetOfMinority - $quarterlyFinancialServicesOneTimeBenefit
    TtmPretaxExcludingExchangeLossTechnologyMarksAndFinancialServicesBenefit = $trailing.Pretax +
        $fy25MillroseExchangeLoss - $trailing.TechnologyMarks - $quarterlyFinancialServicesOneTimeBenefit
    FY25AverageResidentialMortgage = [decimal]::Round($mortgageDollars[0] / $mortgageCount[0], 1)
    FY24AverageResidentialMortgage = [decimal]::Round($mortgageDollars[1] / $mortgageCount[1], 1)
    NineMonths2026AverageResidentialMortgage = [decimal]::Round($mortgageDollars[2] / $mortgageCount[2], 1)
    NineMonths2025AverageResidentialMortgage = [decimal]::Round($mortgageDollars[3] / $mortgageCount[3], 1)
} | Format-List
