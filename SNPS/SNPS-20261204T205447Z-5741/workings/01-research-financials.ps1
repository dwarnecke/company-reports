# Source amounts in USD thousands. Annual columns are FY25/FY24/FY23.
$annual = [ordered]@{
    Revenue = 7054178, 6127436, 5318014
    OperatingIncome = 914927, 1355711, 1273239
    NetIncomeAttributable = 1332220, 2263380, 1229888
    ContinuingNetIncomeAttributable = 1336120, 1441710, 1227045
    DepreciationAndAmortization = 660430, 295065, 247120
    AcquiredIntangibleAmortization = 504383, 124234, 54576
    PropertyAndEquipment = 169454, 139500, 189618
    ResearchAndDevelopment = 2479338, 2082360, 1849935
    StockCompensationCashFlow = 893294, 692316, 563292
    StockCompensationContinuing = 893294, 657935, 513094
    AcquisitionsCash = 16681257, 156947, 297692
    BusinessSaleProceeds = 746550, 1446578, 0
    SoftwareCapitalization = 0, 0, 2204
    OperatingCashFlow = 1518608, 1407029, 1703274
    InterestExpense = 446729, 36829, 2703
    SegmentAdjustmentIncome = 2632851, 2362059, 1928027
    Restructuring = 0, 0, 53091
    DealCosts = 254755, 138733, 13831
}
# FY26 and FY25 nine-month amounts.
$interim = [ordered]@{
    Revenue = 7161605, 4799318
    OperatingIncome = 680963, 793534
    NetIncomeAttributable = 627863, 883524
    ContinuingNetIncomeAttributable = 627863, 887424
    DepreciationAndAmortization = 1362021, 211307
    AcquiredIntangibleAmortization = 1210292, 99193
    PropertyAndEquipment = 156089, 134908
    ResearchAndDevelopment = 2134849, 1732496
    StockCompensationCashFlow = 712631, 655909
    StockCompensationContinuing = 712631, 655909
    AcquisitionsCash = 0, 16681257
    BusinessSaleProceeds = 440022, 142546
    SoftwareCapitalization = 0, 0
    OperatingCashFlow = 2298603, 878870
    InterestExpense = 429313, 251977
    SegmentAdjustmentIncome = 2943788, 1810265
    Restructuring = 236340, 0
    DealCosts = 62091, 218680
}
# Cash effects from receivables, inventories, prepaids, accruals and deferred revenue.
$workingCapitalCash = @(
    @(-174140, -22517, 66918, -13487, 235261),
    @(-103460, -51449, -410432, 187564, 8641),
    @(-178432, -123752, -106396, 170496, -113435),
    @(165337, -133944, -70709, 90610, 116166),
    @(-27989, -34068, 120348, 31384, -19932)
)
$noncurrentAssetCash = -481376, -168255, -100618, -125304, -427793
$basicSharesMillions = [decimal]191.636646
$quarterDilutedMillions = [decimal]192.319
$quarterBasicMillions = [decimal]191.536
$asrInitialMillions = [decimal]1.735
$liquidityMillions = [decimal]3607.669
$asrCashMillions = [decimal]1000
$principalMillions = [decimal]10110.449

function Get-Bridge([decimal]$fiscalYear, [decimal]$current, [decimal]$comparable) {
    $fiscalYear + $current - $comparable
}

if ((Get-Bridge 100 80 60) -ne [decimal]120 -or
    ([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }

$workingCapitalInvestment = foreach ($period in $workingCapitalCash) {
    $investment = [decimal]0
    foreach ($cashEffect in $period) { $investment -= [decimal]$cashEffect }
    $investment
}
$annual.WorkingCapitalInvestment = $workingCapitalInvestment[0..2]
$interim.WorkingCapitalInvestment = $workingCapitalInvestment[3..4]
$annual.OtherNoncurrentAssetsInvestment = $noncurrentAssetCash[0..2] | ForEach-Object { -[decimal]$_ }
$interim.OtherNoncurrentAssetsInvestment = $noncurrentAssetCash[3..4] | ForEach-Object { -[decimal]$_ }

'Line | TTM July 2026 | FY25 | FY24 | FY23 (USD millions)'
$ttm = @{}
foreach ($line in $annual.Keys) {
    $annualAmounts = $annual[$line]
    $interimAmounts = $interim[$line]
    $ttm[$line] = Get-Bridge $annualAmounts[0] $interimAmounts[0] $interimAmounts[1]
    '{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $line, ($ttm[$line] / 1000),
        ([decimal]$annualAmounts[0] / 1000), ([decimal]$annualAmounts[1] / 1000),
        ([decimal]$annualAmounts[2] / 1000)
}
$unallocatedMillions = ([decimal]$annual.OperatingIncome[0] - $annual.SegmentAdjustmentIncome[0]) / 1000
$dilutedProxy = $basicSharesMillions - $asrInitialMillions + $quarterDilutedMillions - $quarterBasicMillions
$interestCoverage = $ttm.OperatingIncome / $ttm.InterestExpense
$ebitBeforeAcquiredAmortization = $ttm.OperatingIncome + $ttm.AcquiredIntangibleAmortization
'FY25 unallocated costs (signed) = {0:N3}m' -f $unallocatedMillions
'Diluted spot proxy = {0:N6}m' -f $dilutedProxy
'TTM GAAP and pre-acquired-amortization EBIT coverage = {0:N2}x and {1:N2}x' -f
    $interestCoverage, ($ebitBeforeAcquiredAmortization / $ttm.InterestExpense)
'July gross principal less liquidity plus October ASR (mechanical) = {0:N3}m' -f
    ($principalMillions - $liquidityMillions + $asrCashMillions)
'TTM adjusted operating income less continuing SBC = {0:N3}m' -f
    (($ttm.SegmentAdjustmentIncome - $ttm.StockCompensationContinuing) / 1000)
