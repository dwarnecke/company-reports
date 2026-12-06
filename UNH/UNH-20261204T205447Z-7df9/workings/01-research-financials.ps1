$ErrorActionPreference = 'Stop'

# Inputs in USD millions, apart from common shares. FY25, FY24, FY23, 9M26, 9M25.
# UnitedHealth 2025 Form 10-K, audited statements, and September 2026 Form 10-Q, Part I.
$series = [ordered]@{
    Revenue = @(447567, 400278, 371622, 336447, 334352)
    OperatingIncome = @(18964, 32287, 32358, 23544, 18584)
    NetIncome = @(12807, 15242, 23144, 16451, 12589)
    NetIncomeCommon = @(12056, 14405, 22381, 15874, 12046)
    DepreciationAmortization = @(4361, 4099, 3972, 3142, 3244)
    CapexIncludingSoftware = @(3622, 3499, 3386, 2421, 2674)
    StockCompensation = @(971, 1018, 1059, 843, 795)
    AcquisitionCash = @(4509, 13408, 10136, 1538, 4436)
    DispositionCash = @(561, 2041, 685, 1113, 214)
    LoanOriginations = @(4795, 2477, 1664, 4533, 3282)
    LoanRepayments = @(1980, 908, 613, 2301, 994)
    CyberLoans = @(0, 9033, 0, 0, 0)
    CyberLoanRepayments = @(1680, 4514, 0, 282, 1543)
    CashFlowOperations = @(19697, 24204, 29068, 25087, 18589)
    InterestExpense = @(4002, 3906, 3246, 2880, 3028)
    InvestmentAndOtherIncome = @(3920, 5202, 4089, 3431, 3273)
}
$workingCapital = @(
    @(-764, -4606, 5824, 1665, 163),
    @(-1437, -4140, 2503, 2463, -197),
    @(-3114, -2444, 3482, 3516, 203),
    @(2560, 1736, -49, 88, -8),
    @(65, -3105, 6178, -417, 56)
)
$filedBasicShares = [decimal]896022611
$dilutiveEquivalentShares = [decimal]5000000

if (([decimal]100 + [decimal]30 - [decimal]20) -ne [decimal]110) {
    throw 'TTM roll-forward calculation failed.'
}

$series['WorkingCapitalInvestment'] = foreach ($period in $workingCapital) {
    [decimal]$cashFlow = 0
    foreach ($change in $period) { $cashFlow += [decimal]$change }
    -$cashFlow
}
$series['NetLoanInvestment'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$series.LoanOriginations[$i] - [decimal]$series.LoanRepayments[$i]
}
$series['NetCyberLoanInvestment'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$series.CyberLoans[$i] - [decimal]$series.CyberLoanRepayments[$i]
}

$results = foreach ($line in $series.GetEnumerator()) {
    $values = [decimal[]]$line.Value
    [pscustomobject]@{
        Line = $line.Key
        TTM = $values[0] + $values[3] - $values[4]
        FY25 = $values[0]
        FY24 = $values[1]
        FY23 = $values[2]
        NineMonths26 = $values[3]
        NineMonths25 = $values[4]
    }
}
$results | Format-Table -AutoSize
$ttmOperating = ($results | Where-Object Line -eq OperatingIncome).TTM
$ttmInterest = ($results | Where-Object Line -eq InterestExpense).TTM
'TTM operating earnings / interest: {0:N2}x' -f ($ttmOperating / $ttmInterest)
'Estimated current diluted common shares: {0:N0}' -f ($filedBasicShares + $dilutiveEquivalentShares)
