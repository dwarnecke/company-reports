$ErrorActionPreference = 'Stop'

# USD millions. FY inputs: 2025 Form 10-K, consolidated operations and cash flows.
# Nine-month inputs: 2026 Q3 Form 10-Q, comparable 2026 and 2025 columns.
# Cash purchases and interest expense are entered as positive uses.
$fiscal2025 = [ordered]@{
    Revenue = [decimal]447567; Premiums = [decimal]352229; MedicalCosts = [decimal]313995
    OperatingIncome = [decimal]18964; InterestExpense = [decimal]4002
    NetEarnings = [decimal]12807; CommonNetEarnings = [decimal]12056
    DepreciationAmortization = [decimal]4361; ShareBasedCompensation = [decimal]971
    OperatingCashFlow = [decimal]19697; CapitalExpenditure = [decimal]3622
    AcquisitionCash = [decimal]4509; DispositionCash = [decimal]561
    LoanOriginationsPurchases = [decimal]4795; LoanRepaymentsMaturities = [decimal]1980
    CyberLoanAdvances = [decimal]0; CyberLoanRepayments = [decimal]1680
    ReceivablesChange = [decimal]-764; OtherAssetsChange = [decimal]-4606
    MedicalCostsPayableChange = [decimal]5824; PayablesOtherLiabilitiesChange = [decimal]1665
    UnearnedRevenuesChange = [decimal]163
}
$fiscal2024 = [ordered]@{
    Revenue = [decimal]400278; Premiums = [decimal]308810; MedicalCosts = [decimal]264185
    OperatingIncome = [decimal]32287; InterestExpense = [decimal]3906
    NetEarnings = [decimal]15242; CommonNetEarnings = [decimal]14405
    DepreciationAmortization = [decimal]4099; ShareBasedCompensation = [decimal]1018
    OperatingCashFlow = [decimal]24204; CapitalExpenditure = [decimal]3499
    AcquisitionCash = [decimal]13408; DispositionCash = [decimal]2041
    LoanOriginationsPurchases = [decimal]2477; LoanRepaymentsMaturities = [decimal]908
    CyberLoanAdvances = [decimal]9033; CyberLoanRepayments = [decimal]4514
    ReceivablesChange = [decimal]-1437; OtherAssetsChange = [decimal]-4140
    MedicalCostsPayableChange = [decimal]2503; PayablesOtherLiabilitiesChange = [decimal]2463
    UnearnedRevenuesChange = [decimal]-197
}
$fiscal2023 = [ordered]@{
    Revenue = [decimal]371622; Premiums = [decimal]290827; MedicalCosts = [decimal]241894
    OperatingIncome = [decimal]32358; InterestExpense = [decimal]3246
    NetEarnings = [decimal]23144; CommonNetEarnings = [decimal]22381
    DepreciationAmortization = [decimal]3972; ShareBasedCompensation = [decimal]1059
    OperatingCashFlow = [decimal]29068; CapitalExpenditure = [decimal]3386
    AcquisitionCash = [decimal]10136; DispositionCash = [decimal]685
    LoanOriginationsPurchases = [decimal]1664; LoanRepaymentsMaturities = [decimal]613
    CyberLoanAdvances = [decimal]0; CyberLoanRepayments = [decimal]0
    ReceivablesChange = [decimal]-3114; OtherAssetsChange = [decimal]-2444
    MedicalCostsPayableChange = [decimal]3482; PayablesOtherLiabilitiesChange = [decimal]3516
    UnearnedRevenuesChange = [decimal]203
}
$nineMonths2026 = [ordered]@{
    Revenue = [decimal]336447; Premiums = [decimal]261595; MedicalCosts = [decimal]225829
    OperatingIncome = [decimal]23544; InterestExpense = [decimal]2880
    NetEarnings = [decimal]16451; CommonNetEarnings = [decimal]15874
    DepreciationAmortization = [decimal]3142; ShareBasedCompensation = [decimal]843
    OperatingCashFlow = [decimal]25087; CapitalExpenditure = [decimal]2421
    AcquisitionCash = [decimal]1538; DispositionCash = [decimal]1113
    LoanOriginationsPurchases = [decimal]4533; LoanRepaymentsMaturities = [decimal]2301
    CyberLoanAdvances = [decimal]0; CyberLoanRepayments = [decimal]282
    ReceivablesChange = [decimal]2560; OtherAssetsChange = [decimal]1736
    MedicalCostsPayableChange = [decimal]-49; PayablesOtherLiabilitiesChange = [decimal]88
    UnearnedRevenuesChange = [decimal]-8
}
$nineMonths2025 = [ordered]@{
    Revenue = [decimal]334352; Premiums = [decimal]263418; MedicalCosts = [decimal]231954
    OperatingIncome = [decimal]18584; InterestExpense = [decimal]3028
    NetEarnings = [decimal]12589; CommonNetEarnings = [decimal]12046
    DepreciationAmortization = [decimal]3244; ShareBasedCompensation = [decimal]795
    OperatingCashFlow = [decimal]18589; CapitalExpenditure = [decimal]2674
    AcquisitionCash = [decimal]4436; DispositionCash = [decimal]214
    LoanOriginationsPurchases = [decimal]3282; LoanRepaymentsMaturities = [decimal]994
    CyberLoanAdvances = [decimal]0; CyberLoanRepayments = [decimal]1543
    ReceivablesChange = [decimal]65; OtherAssetsChange = [decimal]-3105
    MedicalCostsPayableChange = [decimal]6178; PayablesOtherLiabilitiesChange = [decimal]-417
    UnearnedRevenuesChange = [decimal]56
}
# Earlier comparison: FY 2024 Form 10-K, FY 2022 column of the same statements.
$fiscal2022 = [ordered]@{
    Revenue = [decimal]324162; Premiums = [decimal]257157; MedicalCosts = [decimal]210842
    OperatingIncome = [decimal]28435; NetEarnings = [decimal]20639; CommonNetEarnings = [decimal]20120
    DepreciationAmortization = [decimal]3400; ShareBasedCompensation = [decimal]925
    OperatingCashFlow = [decimal]26206; CapitalExpenditure = [decimal]2802; AcquisitionCash = [decimal]21458
    ReceivablesChange = [decimal]-2523; OtherAssetsChange = [decimal]-1374
    MedicalCostsPayableChange = [decimal]4053; PayablesOtherLiabilitiesChange = [decimal]1964
    UnearnedRevenuesChange = [decimal]126
}

$trailing = [ordered]@{}
foreach ($line in $fiscal2025.Keys) {
    $trailing[$line] = $fiscal2025[$line] + $nineMonths2026[$line] - $nineMonths2025[$line]
}

foreach ($period in @($trailing, $fiscal2025, $fiscal2024, $fiscal2023, $nineMonths2026, $nineMonths2025)) {
    $period['WorkingCapitalInvestment'] = -($period.ReceivablesChange +
        $period.OtherAssetsChange + $period.MedicalCostsPayableChange +
        $period.PayablesOtherLiabilitiesChange + $period.UnearnedRevenuesChange)
    $period['NetLoanInvestment'] = $period.LoanOriginationsPurchases - $period.LoanRepaymentsMaturities
    $period['NetCyberLoanInvestment'] = $period.CyberLoanAdvances - $period.CyberLoanRepayments
    $period['MedicalCareRatioPct'] = [decimal]100 * $period.MedicalCosts / $period.Premiums
    $period['OperatingMarginPct'] = [decimal]100 * $period.OperatingIncome / $period.Revenue
    $period['OperatingCashFlowLessCapex'] = $period.OperatingCashFlow - $period.CapitalExpenditure
}
$fiscal2022['WorkingCapitalInvestment'] = -($fiscal2022.ReceivablesChange +
    $fiscal2022.OtherAssetsChange + $fiscal2022.MedicalCostsPayableChange +
    $fiscal2022.PayablesOtherLiabilitiesChange + $fiscal2022.UnearnedRevenuesChange)
$fiscal2022['MedicalCareRatioPct'] = [decimal]100 * $fiscal2022.MedicalCosts / $fiscal2022.Premiums
$fiscal2022['OperatingMarginPct'] = [decimal]100 * $fiscal2022.OperatingIncome / $fiscal2022.Revenue
$fiscal2022['OperatingCashFlowLessCapex'] = $fiscal2022.OperatingCashFlow - $fiscal2022.CapitalExpenditure

foreach ($line in $trailing.Keys) {
    [pscustomobject]@{
        Line = $line; TTM = $trailing[$line]; FY2025 = $fiscal2025[$line]
        FY2024 = $fiscal2024[$line]; FY2023 = $fiscal2023[$line]; FY2022 = $fiscal2022[$line]
        NineMonths2026 = $nineMonths2026[$line]; NineMonths2025 = $nineMonths2025[$line]
    }
}
