param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
# Scalar inputs in USD millions or millions of shares. Period order: FY26, FY25, FY24, 9M FY27, 9M FY26.
# CrowdStrike FY26 10-K Item 8 and Oct 2026 10-Q Item 1, except as annotated.
$filed = [ordered]@{
    Revenue = @(4812.005, 3953.624, 3055.555, 4439.945, 3506.630)
    Subscription = @(4564.683, 3761.480, 2870.557, 4224.070, 3322.418)
    Services = @(247.322, 192.144, 184.998, 215.875, 184.212)
    SubscriptionCost = @(1015.915, 834.578, 632.743, 913.081, 750.806)
    ServicesCost = @(203.014, 155.594, 126.186, 184.463, 152.210)
    OperatingExpenses = @(3886.368, 3079.852, 2315.767, 3406.989, 2890.006)
    EBIT = @(-293.292, -116.400, -19.141, -64.588, -286.392)
    NetIncome = @(-161.165, -12.566, 73.439, 75.705, -201.940)
    ParentNetIncome = @(-162.502, -15.241, 72.181, 57.936, -201.193)
    InterestExpense = @(28.021, 26.311, 25.756, 18.172, 20.469)
    InterestIncome = @(194.969, 196.174, 148.930, 133.133, 147.113)
    PPEAmortization = @(250.218, 187.952, 126.838, 240.097, 180.883)
    IntangibleAmortization = @(31.233, 26.004, 18.416, 45.533, 23.061)
    EquipmentCapex = @(302.108, 254.852, 176.529, 384.793, 199.643)
    SoftwareCash = @(68.751, 58.969, 49.457, 75.024, 51.496)
    SoftwareTotal = @(120.3, 91.9, 77.9, 125.4, 90.0)
    ArChange = @(-232.528, -274.219, -217.699, 298.686, 116.196)
    PrepaidsChange = @(-206.157, -190.232, -102.520, -102.344, -79.440)
    PayablesChange = @(-11.267, 84.939, -18.898, -49.718, -9.627)
    AccruedChange = @(22.587, 218.518, 14.586, 51.943, 19.853)
    PayrollChange = @(61.610, 85.873, 65.102, 105.754, 32.607)
    DeferredRevenueChange = @(1023.863, 669.264, 696.639, 340.943, 333.675)
    LeaseChange = @(-13.692, -15.657, -14.035, -12.376, -8.979)
    CommissionsCash = @(703.707, 584.484, 371.649, 525.462, 431.660)
    CommissionsAmortization = @(449.413, 318.837, 238.901, 320.308, 325.434)
    SBC = @(1096.679, 861.391, 648.665, 1024.712, 802.042)
    AcquisitionsCash = @(382.268, 310.257, 239.030, 881.376, 380.914)
    IntangibleCash = @(0, 0, 11.126, 125.927, 0)
    XMCyberStock = @(0, 0, 0, 444.827, 0)
    InvestmentGains = @(4.161, 6.321, 3.936, 35.427, 0)
    Incident = @(117.730, 60.062, 0, 14.872, 101.556)
    StrategicPlan = @(44.777, 0, 0, 0, 45.471)
    OperatingCash = @(1612.349, 1381.727, 1166.207, 1786.381, 1114.480)
}
$commissionEstimateBenefit = 76.2
$priorFYRevenue = 2241.236 # FY25 10-K statement of operations, FY23.
$priorParentEquity = 1463.641 # FY24 10-K opening FY24 equity.
$parentEquity = @(4428.390, 3279.494, 2303.950, 5912.138, 4016.497)
$yearEndShares = @(1013.453, 991.488, 967.460)
$todayBasic = 1030.596521
$options = 3.180
$optionStrike = 3.33
$vestExpected = 29.449
$cash = 5366.651
$debtFace = 750
$cashInterest = 22.5
$dreadnodeCash = 74.6
$zsRevenue = @(3352.523, 949.326, 788.112)
$zsEBIT = @(-133.267, -33.242, -36.362)
$zsCashAndInvestments = @(1195.326, 2695.915)
$zsDebtFace = 1725
$zsShares = 164.128710
$zsRestricted = 12.986
$zsOptionsExpected = 0.055
$exchange = 1.135
$zsVotingAgreementShares = @(340186, 26519261, 6666, 21433421, 2550210, 2550211, 2550210)
$repurchasesPaid = 175.622
$repurchasesShares = 1.920
$repurchaseAuthorization = 1500

function Get-Trailing($values) {
    $values[0] + $values[3] - $values[4]
}

function Get-TableRow($label, $values) {
    $cells = @((Get-Trailing $values), $values[0], $values[1], $values[2]) |
        ForEach-Object { '{0:N1}' -f $_ }
    '| ' + $label + ' | ' + ($cells -join ' | ') + ' |'
}

$da = @()
$workingCapital = @()
$netCommissions = @()
for ($p = 0; $p -lt 5; $p++) {
    $da += $filed.PPEAmortization[$p] + $filed.IntangibleAmortization[$p]
    $workingCapital += -($filed.ArChange[$p] + $filed.PrepaidsChange[$p] +
        $filed.PayablesChange[$p] + $filed.AccruedChange[$p] +
        $filed.PayrollChange[$p] + $filed.DeferredRevenueChange[$p])
    $netCommissions += $filed.CommissionsCash[$p] - $filed.CommissionsAmortization[$p]
}

$table = @(
    '| Line, USD millions | TTM Oct. 31, 2026 | FY26 | FY25 | FY24 |'
    '|---|---:|---:|---:|---:|'
    Get-TableRow 'Revenue' $filed.Revenue
    Get-TableRow 'GAAP operating income' $filed.EBIT
    Get-TableRow 'Consolidated net income' $filed.NetIncome
    Get-TableRow 'Net income attributable to CrowdStrike' $filed.ParentNetIncome
    Get-TableRow 'D&A, including acquired intangibles' $da
    Get-TableRow 'Cash equipment and other PP&E capex' $filed.EquipmentCapex
    Get-TableRow 'Cash internal-use software capex' $filed.SoftwareCash
    Get-TableRow 'Internal-use software capitalization, including noncash' $filed.SoftwareTotal
    Get-TableRow 'Working-capital investment before deferred commissions and leases' $workingCapital
    Get-TableRow 'Cash deferred commissions less commission amortization' $netCommissions
    Get-TableRow 'Expensed SBC' $filed.SBC
    Get-TableRow 'Acquisitions, net cash paid' $filed.AcquisitionsCash
    Get-TableRow 'Separately purchased intangibles, cash' $filed.IntangibleCash
    Get-TableRow 'XM Cyber share consideration' $filed.XMCyberStock
    Get-TableRow 'July 2024 outage costs, net of recognized insurance' $filed.Incident
    Get-TableRow 'Strategic Plan charges, net' $filed.StrategicPlan
    Get-TableRow 'Commission life change, reduction in reported expense' @(0, 0, 0, $commissionEstimateBenefit, 0)
    Get-TableRow 'Realized strategic investment gains, nonoperating' $filed.InvestmentGains
    Get-TableRow 'Operating cash flow' $filed.OperatingCash
)
$table
if ($WriteTable) {
    $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
}

$ttmRevenue = Get-Trailing $filed.Revenue
$ttmEBIT = Get-Trailing $filed.EBIT
$ttmInterest = Get-Trailing $filed.InterestExpense
$ttmOCF = Get-Trailing $filed.OperatingCash
$ttmCashCapex = (Get-Trailing $filed.EquipmentCapex) + (Get-Trailing $filed.SoftwareCash)
$ttmSBC = Get-Trailing $filed.SBC
$diluted = $todayBasic + $options + $vestExpected
$issued = $zsShares * $exchange
$acquiredAwardsProxy = ($zsRestricted + $zsOptionsExpected) * $exchange
$zsTTM = $zsRevenue[0] + $zsRevenue[1] - $zsRevenue[2]

[pscustomobject][ordered]@{
    SubscriptionTTM = Get-Trailing $filed.Subscription
    ServicesTTM = Get-Trailing $filed.Services
    SubscriptionFY26GrossProfit = $filed.Subscription[0] - $filed.SubscriptionCost[0]
    ServicesFY26GrossProfit = $filed.Services[0] - $filed.ServicesCost[0]
    SharedFY26OperatingExpenses = $filed.OperatingExpenses[0]
    GrowthFY24 = $filed.Revenue[2] / $priorFYRevenue - 1
    GrowthFY25 = $filed.Revenue[1] / $filed.Revenue[2] - 1
    GrowthFY26 = $filed.Revenue[0] / $filed.Revenue[1] - 1
    Growth9MFY27 = $filed.Revenue[3] / $filed.Revenue[4] - 1
    OperatingMarginTTM = $ttmEBIT / $ttmRevenue
    OperatingMarginsFY26_FY25_FY24 = ((0..2 | ForEach-Object { '{0:P2}' -f ($filed.EBIT[$_] / $filed.Revenue[$_]) }) -join ', ')
    ParentROETTM = (Get-Trailing $filed.ParentNetIncome) / (($parentEquity[3] + $parentEquity[4]) / 2)
    ParentROEFY26 = $filed.ParentNetIncome[0] / (($parentEquity[0] + $parentEquity[1]) / 2)
    ParentROEFY25 = $filed.ParentNetIncome[1] / (($parentEquity[1] + $parentEquity[2]) / 2)
    ParentROEFY24 = $filed.ParentNetIncome[2] / (($parentEquity[2] + $priorParentEquity) / 2)
    TTMInterestExpense = $ttmInterest
    TTMEBITInterestCoverage = $ttmEBIT / $ttmInterest
    TTMCashAfterCapex = $ttmOCF - $ttmCashCapex
    TTMCashAfterCapexAndSBC = $ttmOCF - $ttmCashCapex - $ttmSBC
    TTMCashCoverageAfterCapexAndSBCExcludingInterestIncome = ($ttmOCF - $ttmCashCapex - $ttmSBC + $cashInterest - (Get-Trailing $filed.InterestIncome)) / $cashInterest
    NetCashBeforeSubsequentEvents = $cash - $debtFace
    NetCashAfterKnownDreadnodeCash = $cash - $debtFace - $dreadnodeCash
    YearEndBasicMillions = $yearEndShares -join ', '
    BasicGrowthSinceFY26 = $todayBasic / $yearEndShares[0] - 1
    DilutedTodayMillions = $diluted
    GrossOptionExerciseProceeds = $options * $optionStrike
    RepurchasedSharesAndCash = "$repurchasesShares million shares for USD $repurchasesPaid million"
    BuybackAuthorizationRemaining = $repurchaseAuthorization - $repurchasesPaid
    ZscalerTTMRevenue = $zsTTM
    ZscalerTTMOperatingIncome = $zsEBIT[0] + $zsEBIT[1] - $zsEBIT[2]
    ZscalerNetCashBeforeClose = ($zsCashAndInvestments | Measure-Object -Sum).Sum - $zsDebtFace
    CombinedReferenceTTMRevenue = $ttmRevenue + $zsTTM
    BasicSharesIssuedToZscaler = $issued
    ZscalerReplacementAwardSharesProxy = $acquiredAwardsProxy
    CombinedBasicMillions = $todayBasic + $issued
    CombinedGrossDilutedMillionsProxy = $diluted + $issued + $acquiredAwardsProxy
    CombinedLegacyOwnershipBasicProxy = $todayBasic / ($todayBasic + $issued)
    ZscalerVotingAgreementShareOfBasic = ($zsVotingAgreementShares | Measure-Object -Sum).Sum / ($zsShares * 1000000)
} | Format-List
