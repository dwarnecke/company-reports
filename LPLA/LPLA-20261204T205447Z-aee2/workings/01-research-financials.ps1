Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Source units are USD thousands except shares. Columns are FY25, FY24, FY23, 9M26, 9M25.
# The 2025 10-K, Item 8, and September 2026 10-Q, Part I Item 1, supply the cash-flow and income inputs.
$inputs = [ordered]@{
    Revenue = @(16989479,12385107,10052848,15469087,12057009)
    Advisory = @(8161238,5461858,4135681,8120380,5617482)
    Commission = @(4505072,3305487,2552623,3674863,3273299)
    Sweep = @(1657807,1426528,1509869,1350297,1217553)
    OtherAssetBased = @(1338126,1071170,867860,1167736,962315)
    AdvisorPayouts = @(11204046,7751006,5915807,10431105,7862364)
    Pretax = @(1149507,1392892,1444775,1485214,751946)
    CorporateInterest = @(403406,274181,186804,307628,297793)
    NetIncome = @(863024,1058616,1066250,1092226,562305)
    DepreciationAndAmortization = @(393434,308527,246994,332843,288309)
    IntangibleAmortization = @(236578,135234,107211,210960,154330)
    CapitalExpenditures = @(570376,562531,403286,594897,398695)
    CapitalizedInterest = @(6826,9611,0,8369,4509)
    ShareBasedCompensation = @(79362,91761,68669,68693,58979)
    AcquisitionsNetOfCash = @(1787592,1020221,453475,336295,1730077)
    OperatingCashFlow = @(-411404,277589,512611,989498,-1196415)
    LoanForgiveness = @(430787,292446,223517,435975,295429)
}
$workingCapitalMovements = [ordered]@{
    ClientReceivables = @(-175845,-45808,-28070,-316180,-144383)
    BrokerReceivables = @(7487,-12742,6207,-39818,-2881)
    AdvisorLoans = @(-1751748,-1103933,-594438,-761403,-1565992)
    OtherReceivables = @(-270373,-126829,-71328,-129082,-136921)
    TradingSecurities = @(11640,34183,-38956,-61709,-111473)
    OtherAssets = @(-413296,-435255,-213043,-130288,-238013)
    ClientPayables = @(409085,-367511,-428753,-51369,97378)
    BrokerPayables = @(21292,-34149,15585,66535,66500)
    AdvisorPayables = @(23187,74699,11421,41418,17028)
    AccruedLiabilities = @(161291,36977,31256,-59182,110802)
    OtherLiabilities = @(-617789,336412,117805,238904,-688300)
    OperatingLeaseAssets = @(-3019,-1942,-3112,-6824,-1007)
}
$latestBasicShares = [decimal]77868413
$quarterlyWeightedBasicShares = [decimal]78658000
$quarterlyWeightedDilutedShares = [decimal]78968000
$fy25AdvisorCounts = @(28888,32178)
$fy25GrossProfitThousands = [decimal]5597900
$commonwealthCashFundedThousands = [decimal]2753491
$commonwealthBaselineThousands = [decimal]90000
$commonwealthOctoberRunRateThousands = [decimal]415000
$previousYtdProFormaRevenueThousands = [decimal]13702158
$fy2025ReportedCorporateCashThousands = [decimal]469715
$q3CorporateCashThousands = [decimal]562759
$proFormaGrossDebtThousands = [decimal]8253400
$proFormaDrawMillions = [decimal]283.4
$parentRevolverCommitmentMillions = [decimal]2250
$maturitiesByYearMillions = [ordered]@{
    2027 = 900
    2028 = 2270
    2029 = (900 + 750 + $proFormaDrawMillions)
    2030 = 1250
    2031 = 400
    2034 = 500
    2035 = 1000
}

function Get-TrailingValue ($values) {
    return [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
}

if ((Get-TrailingValue @(100,0,0,75,65)) -ne [decimal]110) {
    throw 'The trailing-period arithmetic check failed.'
}

$inputs.OperatingIncome = @(for ($column = 0; $column -lt 5; $column++) {
    [decimal]$inputs.Pretax[$column] + [decimal]$inputs.CorporateInterest[$column]
})
$inputs.TotalOperatingDA = @(for ($column = 0; $column -lt 5; $column++) {
    [decimal]$inputs.DepreciationAndAmortization[$column] + [decimal]$inputs.IntangibleAmortization[$column]
})
$inputs.AdvisorLoanCashInvestment = @(foreach ($amount in $workingCapitalMovements.AdvisorLoans) {
    -[decimal]$amount
})
$inputs.WorkingCapitalCashInvestment = @(for ($column = 0; $column -lt 5; $column++) {
    $movement = [decimal]0
    foreach ($line in $workingCapitalMovements.Values) {
        $movement += [decimal]$line[$column]
    }
    -$movement
})
$inputs.WorkingCapitalExAdvisorLoans = @(for ($column = 0; $column -lt 5; $column++) {
    [decimal]$inputs.WorkingCapitalCashInvestment[$column] - [decimal]$inputs.AdvisorLoanCashInvestment[$column]
})

Write-Output '| Line, USD millions | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($entry in $inputs.GetEnumerator()) {
    $values = $entry.Value
    $inMillions = @((Get-TrailingValue $values), $values[0], $values[1], $values[2]) |
        ForEach-Object { '{0:N1}' -f ([decimal]$_ / 1000) }
    Write-Output ('| {0} | {1} |' -f $entry.Key, ($inMillions -join ' | '))
}

$interestCoverage = (Get-TrailingValue $inputs.OperatingIncome) / (Get-TrailingValue $inputs.CorporateInterest)
$dilutedProxy = $latestBasicShares + $quarterlyWeightedDilutedShares - $quarterlyWeightedBasicShares
$commonwealthYield = $commonwealthOctoberRunRateThousands / $commonwealthCashFundedThousands
$commonwealthBaselineYield = $commonwealthBaselineThousands / $commonwealthCashFundedThousands
$fy25AverageAdvisors = ([decimal]$fy25AdvisorCounts[0] + [decimal]$fy25AdvisorCounts[1]) / 2
$fy25UnitEconomics = @($inputs.Revenue[0],$inputs.AdvisorPayouts[0],$fy25GrossProfitThousands,$inputs.OperatingIncome[0])
$ytdReportedGrowth = [decimal]$inputs.Revenue[3] / [decimal]$inputs.Revenue[4] - 1
$ytdComparableGrowth = [decimal]$inputs.Revenue[3] / $previousYtdProFormaRevenueThousands - 1
$maturityTotal = [decimal]0
foreach ($maturity in $maturitiesByYearMillions.GetEnumerator()) {
    $maturityTotal += [decimal]$maturity.Value
    Write-Output ('Principal in {0}: {1:N1} USD m' -f $maturity.Key,$maturity.Value)
}
if ($maturityTotal * 1000 -ne $proFormaGrossDebtThousands) {
    throw 'The maturity schedule does not reconcile to the prospectus.'
}
Write-Output ('TTM EBIT/interest: {0:N2}x; estimated current diluted shares: {1:N0}' -f $interestCoverage,$dilutedProxy)
Write-Output ('Commonwealth EBITDA/total cash funded: {0:P1} acquired, {1:P1} annual target' -f $commonwealthBaselineYield,$commonwealthYield)
Write-Output ('9M26 reported growth: {0:P1}; 9M26 growth versus pro forma 9M25: {1:P1}' -f $ytdReportedGrowth,$ytdComparableGrowth)
Write-Output ('Mechanical pro forma revolver availability before letters of credit: {0:N1} USD m' -f ($parentRevolverCommitmentMillions - $proFormaDrawMillions))
Write-Output ('Pro forma gross debt less September Corporate Cash: {0:N1} USD m; September vs December 2025 Corporate Cash change: {1:N1} USD m' -f (($proFormaGrossDebtThousands - $q3CorporateCashThousands) / 1000), (($q3CorporateCashThousands - $fy2025ReportedCorporateCashThousands) / 1000))
Write-Output 'FY 2025 per average adviser, revenue/payout/gross profit/EBIT in USD thousands:'
$fy25UnitEconomics | ForEach-Object { '{0:N1}' -f ([decimal]$_ / $fy25AverageAdvisors) }
