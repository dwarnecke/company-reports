$ErrorActionPreference = 'Stop'

# Financial inputs in USD millions except home counts. Operating
# flows retain their filing signs. Capex and acquisition inputs are outflows.
# Sources: 2025 and 2022 Forms 10-K, September 2026 Form 10-Q.
$columns = @(
    'Revenue', 'GrossProfit', 'OperatingIncome', 'NetIncome', 'CashFlowDA',
    'StockCompensation', 'MarketAwardExpense', 'CapitalizedSoftwareSBC',
    'Capex', 'CashAcquisitions', 'StandaloneIntangiblePurchases', 'PrivateEquityPurchases',
    'EscrowCashFlow', 'InventoryCashFlow', 'OtherAssetsCashFlow', 'PayablesCashFlow',
    'InterestPayableCashFlow', 'LeaseLiabilitiesCashFlow', 'OperatingCashFlow',
    'InventoryWriteDown', 'DebtExtinguishmentIncome', 'Restructuring', 'CeoMakeWhole',
    'HomesSold', 'HomesPurchased', 'CohortGrossProfit', 'DirectSellingCosts',
    'CohortHoldingCosts', 'ContributionProfit', 'PropertyFinancingInterest',
    'AdjustedEbitda', 'AdjustedNetIncome'
)
$inputs = [ordered]@{
    'FY 2025' = @(4371,350,-287,-1300,44,159,103,4,12,0,0,6,2,1172,-9,-7,-2,-1,1049,57,-924,10,5,11791,8241,344,123,71,150,102,-83,-195)
    'FY 2024' = @(5153,433,-320,-392,48,114,0,15,25,0,0,0,3,-449,-10,31,2,-6,-595,57,-2,17,0,13593,14684,432,132,58,242,116,-142,-258)
    'FY 2023' = @(6946,487,-386,-275,65,126,0,23,37,0,0,0,21,2613,-19,-38,-10,-10,2344,65,216,14,0,18708,11246,55,197,116,-258,174,-627,-778)
    '9M 2026' = @(2625,196,-490,-553,24,347,301,6,13,10,0,5,-10,-1703,38,-26,5,-1,-1796,76,-1,3,9,6988,11717,238,87,34,117,77,-66,-145)
    '9M 2025' = @(3635,293,-137,-204,33,54,14,3,9,0,0,6,-3,1054,-15,4,6,-1,979,48,9,10,0,9813,6535,299,100,56,143,81,-40,-133)
    'FY 2022' = @(15567,667,-931,-1353,83,171,$null,16,37,10,0,25,54,896,37,-25,2,-8,730,737,-25,17,0,39183)
    'FY 2021' = @(8021,730,-568,-662,47,536,$null,12,33,33,1,15,-83,-5656,-52,76,4,-13,-5794,56,0,0,0,21725)
}
# Revenue, gross profit, homes sold, homes bought, adjusted gross profit,
# direct selling, holding, contribution profit, property financing interest.
$quarterInputs = [ordered]@{
    'Q3 2026' = @(1022,38,2728,4865,80,35,11,34,34)
    'Q3 2025' = @(915,66,2568,1169,64,28,16,20,23)
}
$quarterColumns = @(
    'Revenue', 'GrossProfit', 'HomesSold', 'HomesPurchased', 'CohortGrossProfit',
    'DirectSellingCosts', 'CohortHoldingCosts', 'ContributionProfit', 'PropertyFinancingInterest'
)
$octoberCommon = [decimal]930238919
$septemberCommon = [decimal]929213532
$ordinaryRsus = [decimal]27591000
$marketRsus = [decimal]107602000
$prospectusRsus = [decimal]110943804
$postQuarterGrants = [decimal]26132159
$options = [decimal]2822681
$noteReserve = [decimal]177126957
$septemberPublicWarrants = [decimal]99287030
$valuationDatePublicWarrants = [decimal]0 # OCC memo 60275 confirms expiry on November 20.
$vestedZillowWarrants = [decimal]300000
$atmGrossMillions = [decimal]300
$atmReferencePrice = [decimal]1.26
$drawnAssetBacked = [decimal]2367
$carryingAssetBacked = [decimal]2364
$convertibleFace = [decimal]712
$convertibleCarrying = [decimal]698
$cash = [decimal]910
$drawsDueIn2027 = @(625, 100, 432, 150)

$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if (([decimal]121 / $factor) -ne 100) { throw 'Decimal arithmetic check failed.' }
'Decimal arithmetic check passed (121 discounted twice at 10% equals 100).'

$periods = [ordered]@{}
foreach ($period in $inputs.Keys) {
    $data = [ordered]@{ Period = $period }
    $inputValues = $inputs[$period]
    for ($index = 0; $index -lt $inputValues.Count; $index++) {
        if ($null -ne $inputValues[$index]) {
            $data[$columns[$index]] = [decimal]$inputValues[$index]
        }
    }
    $periods[$period] = $data
}
$ttmPeriod = 'TTM to September 2026'
$trailing = [ordered]@{ Period = $ttmPeriod }
foreach ($line in $columns) {
    $trailing[$line] = $periods['FY 2025'][$line] + $periods['9M 2026'][$line] - $periods['9M 2025'][$line]
}
$periods.Insert(0, $ttmPeriod, $trailing)

foreach ($period in $periods.Keys) {
    $data = $periods[$period]
    $cashFlow = $data.EscrowCashFlow + $data.InventoryCashFlow + $data.OtherAssetsCashFlow + $data.PayablesCashFlow
    $data['OperatingWorkingCapitalInvestment'] = -$cashFlow
    $data['WorkingCapitalInvestmentWithInterestAndLeases'] = -($cashFlow + $data.InterestPayableCashFlow + $data.LeaseLiabilitiesCashFlow)
    $data['InventoryInvestment'] = -$data.InventoryCashFlow
    $data['OperatingCashFlowExInventory'] = $data.OperatingCashFlow - $data.InventoryCashFlow
    $data['NetIncomeExDebtExtinguishment'] = $data.NetIncome - $data.DebtExtinguishmentIncome
    $data['GrossMarginPct'] = [decimal]100 * $data.GrossProfit / $data.Revenue
    [pscustomobject]$data | Format-List
}

foreach ($period in $quarterInputs.Keys) {
    $data = [ordered]@{ Period = $period }
    for ($index = 0; $index -lt $quarterColumns.Count; $index++) {
        $data[$quarterColumns[$index]] = [decimal]$quarterInputs[$period][$index]
    }
    $periods[$period] = $data
}
foreach ($period in @('Q3 2026', 'Q3 2025', $ttmPeriod, 'FY 2025', 'FY 2024', 'FY 2023')) {
    $unit = $periods[$period]
    $perHome = [decimal]1000 / $unit.HomesSold
    [pscustomobject]@{
        Period = $period
        RevenuePerHomeThousands = $perHome * $unit.Revenue
        CohortCostOfRevenuePerHomeThousands = $perHome * ($unit.Revenue - $unit.CohortGrossProfit)
        DirectSellingPerHomeThousands = $perHome * $unit.DirectSellingCosts
        HoldingPerHomeThousands = $perHome * $unit.CohortHoldingCosts
        ContributionPerHomeThousands = $perHome * $unit.ContributionProfit
        ContributionMarginPct = [decimal]100 * $unit.ContributionProfit / $unit.Revenue
        ContributionLessPeriodPropertyInterestMillions = $unit.ContributionProfit - $unit.PropertyFinancingInterest
    } | Format-List
}

$dueIn2027 = [decimal]0
foreach ($draw in $drawsDueIn2027) { $dueIn2027 += [decimal]$draw }
[pscustomobject]@{
    October29FiledCommon = $octoberCommon
    OctoberCommonPlusSeptemberOrdinaryRsusIllustration = $octoberCommon + $ordinaryRsus
    September30TenQTotalRsus = $ordinaryRsus + $marketRsus
    September30ProspectusGrossShares = $septemberCommon + $prospectusRsus + $options + $noteReserve + $septemberPublicWarrants + $vestedZillowWarrants
    ValuationDatePublicWarrants = $valuationDatePublicWarrants
    PostQuarterGrantShares = $postQuarterGrants
    NewAtmFullUseShareIllustration = [decimal]1000000 * $atmGrossMillions / $atmReferencePrice
    September30GrossDrawnDebtMillions = $drawnAssetBacked + $convertibleFace
    September30CarryingDebtMillions = $carryingAssetBacked + $convertibleCarrying
    September30GrossDebtLessCashMillions = $drawnAssetBacked + $convertibleFace - $cash
    September30DrawnAssetBackedFacilitiesDue2027Millions = $dueIn2027
} | Format-List

