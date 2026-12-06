$ErrorActionPreference = 'Stop'

# Filed amounts in USD thousands. Order: FY25, FY24, FY23, 9M26, 9M25.
# Sources: FY25 Form 10-K pp. 67, 70–71 and September 2026 Form 10-Q pp. 18, 22–23.
$filed = [ordered]@{
    Revenue = [decimal[]](16989479, 12385107, 10052848, 15469087, 12057009)
    AdvisoryRevenue = [decimal[]](8161238, 5461858, 4135681, 8120380, 5617482)
    CommissionRevenue = [decimal[]](4505072, 3305487, 2552623, 3674863, 3273299)
    ClientCashRevenue = [decimal[]](1657807, 1426528, 1509869, 1350297, 1217553)
    OtherAssetBasedRevenue = [decimal[]](1338126, 1071170, 867860, 1167736, 962315)
    ServiceAndFeeRevenue = [decimal[]](652395, 552020, 508437, 637918, 471753)
    TransactionRevenue = [decimal[]](270813, 236274, 199939, 242878, 195665)
    NetInterestIncome = [decimal[]](231616, 187606, 159415, 140406, 181651)
    OtherRevenue = [decimal[]](172412, 144164, 119024, 134609, 137291)
    PretaxIncome = [decimal[]](1149507, 1392892, 1444775, 1485214, 751946)
    BorrowingInterest = [decimal[]](403406, 274181, 186804, 307628, 297793)
    IncomeTax = [decimal[]](286483, 334276, 378525, 392988, 189641)
    NetIncome = [decimal[]](863024, 1058616, 1066250, 1092226, 562305)
    PropertyDepreciationAndAmortization = [decimal[]](393434, 308527, 246994, 332843, 288309)
    AcquiredIntangibleAmortization = [decimal[]](236578, 135234, 107211, 210960, 154330)
    ShareBasedCompensation = [decimal[]](79362, 91761, 68669, 68693, 58979)
    CapitalExpenditures = [decimal[]](570376, 562531, 403286, 594897, 398695)
    CapitalizedInterest = [decimal[]](6826, 9611, 0, 8369, 4509)
    CashAcquisitionsNetOfCashAcquired = [decimal[]](1787592, 1020221, 453475, 336295, 1730077)
    ContingentConsiderationFinancingCash = [decimal[]](47395, 50063, 0, 29438, 34895)
    OtherInvestmentsPurchased = [decimal[]](29070, 0, 4200, 20164, 0)
    OtherInvestmentSaleProceeds = [decimal[]](7271, 0, 0, 400, 0)
    LoanForgivenessAddBack = [decimal[]](430787, 292446, 223517, 435975, 295429)
    OperatingCashFlow = [decimal[]](-411404, 277589, 512611, 989498, -1196415)
}

# The operating asset/liability rows keep their filed cash-flow signs.
$operatingMovements = [ordered]@{
    ClientReceivables = [decimal[]](-175845, -45808, -28070, -316180, -144383)
    BrokerReceivables = [decimal[]](7487, -12742, 6207, -39818, -2881)
    AdvisorLoans = [decimal[]](-1751748, -1103933, -594438, -761403, -1565992)
    OtherReceivables = [decimal[]](-270373, -126829, -71328, -129082, -136921)
    TradingSecurities = [decimal[]](11640, 34183, -38956, -61709, -111473)
    OtherAssets = [decimal[]](-413296, -435255, -213043, -130288, -238013)
    ClientPayables = [decimal[]](409085, -367511, -428753, -51369, 97378)
    BrokerPayables = [decimal[]](21292, -34149, 15585, 66535, 66500)
    AdvisorAndCommissionPayables = [decimal[]](23187, 74699, 11421, 41418, 17028)
    AccountsPayableAndAccruedLiabilities = [decimal[]](161291, 36977, 31256, -59182, 110802)
    OtherLiabilities = [decimal[]](-617789, 336412, 117805, 238904, -688300)
    OperatingLeases = [decimal[]](-3019, -1942, -3112, -6824, -1007)
}

function Get-TrailingValue([decimal]$FiscalYear, [decimal]$CurrentNineMonths, [decimal]$PriorNineMonths) {
    $FiscalYear + $CurrentNineMonths - $PriorNineMonths
}

if ((Get-TrailingValue 100 80 75) -ne [decimal]105) {
    throw 'Known calculation failed: 100 + 80 - 75 should equal 105.'
}

$periods = 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025'
$results = foreach ($i in 0..4) {
    $row = [ordered]@{ Period = $periods[$i] }
    foreach ($line in $filed.Keys) { $row[$line] = $filed[$line][$i] }

    $row.OperatingIncomeProxy = $row.PretaxIncome + $row.BorrowingInterest
    $row.TotalDepreciationAndAmortization = $row.PropertyDepreciationAndAmortization + $row.AcquiredIntangibleAmortization
    [decimal]$operatingCashMovement = 0
    foreach ($line in $operatingMovements.Keys) { $operatingCashMovement += $operatingMovements[$line][$i] }
    $row.OperatingAssetLiabilityInvestment = -$operatingCashMovement
    $row.AdvisorLoanInvestment = -$operatingMovements.AdvisorLoans[$i]
    $row.OperatingAssetLiabilityInvestmentExLoans = $row.OperatingAssetLiabilityInvestment - $row.AdvisorLoanInvestment
    $row.AdvisorLoanInvestmentAfterForgiveness = $row.AdvisorLoanInvestment - $row.LoanForgivenessAddBack
    if ($row.PretaxIncome - $row.IncomeTax -ne $row.NetIncome) { throw "Income statement fails to tie for $($row.Period)." }
    $revenueSources = $row.AdvisoryRevenue + $row.CommissionRevenue + $row.ClientCashRevenue +
        $row.OtherAssetBasedRevenue + $row.ServiceAndFeeRevenue + $row.TransactionRevenue +
        $row.NetInterestIncome + $row.OtherRevenue
    if ($revenueSources -ne $row.Revenue) { throw "Revenue sources fail to tie for $($row.Period)." }
    $row
}

$baseline = foreach ($line in $results[0].Keys) {
    if ($line -eq 'Period') { continue }
    [pscustomobject]@{
        Line = $line
        TTM2026 = Get-TrailingValue $results[0][$line] $results[3][$line] $results[4][$line]
        FY2025 = $results[0][$line]
        FY2024 = $results[1][$line]
        FY2023 = $results[2][$line]
        '9M2026' = $results[3][$line]
        '9M2025' = $results[4][$line]
    }
}
'USD thousands. Positive investment figures denote cash use.'
$baseline | Format-Table -AutoSize
