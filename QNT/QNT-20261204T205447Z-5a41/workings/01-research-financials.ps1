$ErrorActionPreference = 'Stop'

# U.S. dollars in thousands. Prospectus pp. F-7, F-9 to F-10 and Q3 Form 10-Q pp. 4, 6.
# Columns are FY25, FY24, 9M26, 9M25. Positive capex and licenses denote investment.
$inputs = [ordered]@{
    Revenue = @(30931, 22979, 22285, 23908)
    OperatingIncome = @(-199295, -152754, -764992, -133841)
    NetIncomeConsolidated = @(-192561, -144071, -850964, -139442)
    DepreciationAndAmortization = @(29775, 32225, 27868, 22442)
    Capex = @(65077, 13982, 64705, 61021)
    StockCompensation = @(0, 363, 484699, 0)
    LicensedTechnologyCash = @(10000, 0, 0, 0)
    LicensedTechnologyNoncash = @(59952, 0, 0, 0)
    NetResearchAndDevelopment = @(165421, 122242, 519433, 117822)
    OperatingCashFlow = @(-160273, -120910, -229912, -96859)
}
# Cash-flow changes for current operating balances only: A/R, related-party receivables,
# other current assets, A/P, related-party payables, related-party deferrals, accruals.
$workingCapitalInputs = @(
    @(-258, -98, -6762, -5431, 1155, 0, 11746),
    @(-3773, -469, -9306, -5140, -2, -86, 631),
    @(1804, 224, -20836, 4864, -1126, 0, 12481),
    @(1769, 424, -1064, 5718, 76, 0, 7052)
)
$leaseInvestmentChange = @(5773, 0, 4330, 4330)
$otherAssetChange = @(-1161, -399, -16100, 926)
$otherLiabilityChange = @(585, 0, -253, 84)
$ipoCatchUp = @(103800, 327900)
$nineMonthResearchSbc = [decimal]321902
$warrantLoss = @(2900, 700, 111815, 9900)
$septemberPerformanceObligations = [decimal]149400
$nextYearPerformanceObligationShare = [decimal]0.469
$initialNetLeaseInvestment = [decimal]21600
$leaseRevenue = [decimal]16526
$awsAnkaaPerShot = [decimal]0.0009
$awsCepheusPerShot = [decimal]0.000425

function Get-TrailingAmount($series) {
    return ([decimal]$series[0] + [decimal]$series[2] - [decimal]$series[3])
}

if ((Get-TrailingAmount @(100, 80, 65, 60)) -ne [decimal]105) {
    throw 'The trailing-period arithmetic check failed.'
}
'Known calculation: 100 + 65 - 60 = {0}' -f (Get-TrailingAmount @(100, 80, 65, 60))

$workingCapital = @()
$allOperatingChanges = @()
for ($period = 0; $period -lt $workingCapitalInputs.Count; $period++) {
    [decimal]$currentChange = 0
    foreach ($movement in $workingCapitalInputs[$period]) {
        $currentChange += [decimal]$movement
    }
    $workingCapital += -$currentChange
    $allOperatingChanges += -($currentChange + [decimal]$leaseInvestmentChange[$period] + [decimal]$otherAssetChange[$period] + [decimal]$otherLiabilityChange[$period])
}
$inputs['WorkingCapitalInvestment'] = $workingCapital
$inputs['AllOperatingBalanceInvestment'] = $allOperatingChanges

$inputs.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{
        Line = $_.Key
        TTM = (Get-TrailingAmount $_.Value)
        FY25 = $_.Value[0]
        FY24 = $_.Value[1]
        NineMonths26 = $_.Value[2]
        NineMonths25 = $_.Value[3]
    }
} | Format-Table -AutoSize

[pscustomobject]@{
    OperatingIncomeExcludingIpoCatchUp = (Get-TrailingAmount $inputs.OperatingIncome) + [decimal]$ipoCatchUp[0] + [decimal]$ipoCatchUp[1]
    RemainingRecognizedSbc = (Get-TrailingAmount $inputs.StockCompensation) - [decimal]$ipoCatchUp[0] - [decimal]$ipoCatchUp[1]
    TtmResearchExpenseExcludingSbc = (Get-TrailingAmount $inputs.NetResearchAndDevelopment) - $nineMonthResearchSbc
    TtmWarrantLoss = (Get-TrailingAmount $warrantLoss)
    NextYearRevenueFromContractedObligationsEstimate = $septemberPerformanceObligations * $nextYearPerformanceObligationShare
    ImpliedLeasedAssetCarryingAmount = $initialNetLeaseInvestment - $leaseRevenue
    AwsPostedPriceReductionPerShot = '{0:P1}' -f ([decimal]1 - $awsCepheusPerShot / $awsAnkaaPerShot)
} | Format-List
