Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, except shares in millions. Source: Uber FY2025 10-K and Q3 2026 10-Q.
# Each series is FY2023, FY2024, FY2025, 9M2025, 9M2026.
$periods = @('FY2023', 'FY2024', 'FY2025', '9M2025', '9M2026')
$inputs = [ordered]@{
    Revenue = @(37281, 43978, 52017, 37651, 42160)
    OperatingIncome = @(1110, 2799, 5565, 3791, 5260)
    ConsolidatedNetIncome = @(2156, 9845, 10093, 9776, 3267)
    ParentNetIncome = @(1887, 9856, 10053, 9757, 3169)
    CashFlowDA = @(823, 737, 747, 554, 604)
    IncomeStatementDA = @(823, 711, 719, 534, 584)
    Capex = @(223, 242, 336, 261, 239)
    ReceivablesCashEffect = @(-758, -142, -466, -357, -598)
    PrepaidAndOtherAssetsCashEffect = @(-1462, -694, -1028, -874, -1004)
    LeaseAssetCashEffect = @(191, 196, 177, 135, 165)
    PayablesCashEffect = @(64, 86, 126, 232, 390)
    InsuranceReserveCashEffect = @(2230, 2819, 2660, 2079, 1253)
    AccrualsAndOtherLiabilitiesCashEffect = @(80, 330, 967, 521, 786)
    LeaseLiabilityCashEffect = @(-180, -221, -209, -161, -151)
    StockCompExpense = @(1935, 1796, 1826, 1375, 1614)
    OperatingCashFlow = @(3585, 7137, 10099, 7216, 7852)
    CashAcquisitionsNet = @(0, 0, 815, 804, 1555)
    NonmarketableEquityPurchases = @(52, 289, 676, 286, 805)
    RAndDExpense = @(3164, 3109, 3402, 2517, 3267)
    FinanceLeasePrincipal = @(171, 172, 157, 112, 124)
    CashStockRepurchases = @(0, 1252, 6523, 4611, 4279)
    InterestExpense = @(633, 523, 440, 325, 387)
    CashIncomeTaxes = @(234, 324, 345, 274, 446)
    LegalTaxAndRegulatoryReserves = @(9, 1123, 564, 507, 496)
    DebtAndEquityGains = @(1610, 1832, -97, 1505, -338)
    WeightedAverageDilutedShares = @(2091.782d, 2150.508d, 2119.689d, 2124.293d, 2057.222d)
}
# FY2022 comparison, FY2023 10-K Statements of Operations and Cash Flows.
$fy2022Revenue = [decimal]31877
$fy2022EBIT = [decimal]-1832
$fy2022OperatingCashFlow = [decimal]642
$fy2022Capex = [decimal]252
$fy2022WorkingCapitalCashEffects = [decimal[]]@(-542, -196, 193, -133, 736, 492, -215)

# Known check: a $100 fiscal year less $60 for prior 9M plus $72 for current 9M = $112.
if (([decimal]100 - [decimal]60 + [decimal]72) -ne [decimal]112) { throw 'LTM check failed' }

$results = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $series = [decimal[]]$inputs[$line]
    $values = [ordered]@{ Line = $line }
    for ($i = 0; $i -lt $periods.Count; $i++) { $values[$periods[$i]] = $series[$i] }
    $values['LTM'] = $series[2] - $series[3] + $series[4]
    if ($line -eq 'WeightedAverageDilutedShares') {
        # Recombine period-average diluted counts using the number of days in each period.
        $values['LTM'] = ($series[2] * 365 - $series[3] * 273 + $series[4] * 273) / 365
    }
    $results[$line] = $values
}

$measureNames = @('WorkingCapitalInvestment', 'WorkingCapitalInvestmentExInsurance', 'CompanyFreeCashFlow', 'FCFLessSBCAndInsuranceReserveCashEffect', 'GAAPOperatingMarginPercent', 'GAAPInterestCoverage')
foreach ($line in $measureNames) { $results[$line] = [ordered]@{ Line = $line } }
foreach ($period in ($periods + 'LTM')) {
    $workingCapitalCash = $results.ReceivablesCashEffect[$period] + $results.PrepaidAndOtherAssetsCashEffect[$period] + $results.LeaseAssetCashEffect[$period] + $results.PayablesCashEffect[$period] + $results.InsuranceReserveCashEffect[$period] + $results.AccrualsAndOtherLiabilitiesCashEffect[$period] + $results.LeaseLiabilityCashEffect[$period]
    $results.WorkingCapitalInvestment[$period] = -$workingCapitalCash
    $results.WorkingCapitalInvestmentExInsurance[$period] = $results.InsuranceReserveCashEffect[$period] - $workingCapitalCash
    $results.CompanyFreeCashFlow[$period] = $results.OperatingCashFlow[$period] - $results.Capex[$period]
    $results.FCFLessSBCAndInsuranceReserveCashEffect[$period] = $results.CompanyFreeCashFlow[$period] - $results.StockCompExpense[$period] - $results.InsuranceReserveCashEffect[$period]
    $results.GAAPOperatingMarginPercent[$period] = [decimal]::Round($results.OperatingIncome[$period] / $results.Revenue[$period] * 100, 2)
    $results.GAAPInterestCoverage[$period] = [decimal]::Round($results.OperatingIncome[$period] / $results.InterestExpense[$period], 2)
}

$results.WeightedAverageDilutedShares.LTM = [decimal]::Round($results.WeightedAverageDilutedShares.LTM, 3)
$results.Values | ForEach-Object { [pscustomobject]$_ } | Format-Table -Property Line,LTM,FY2025,FY2024,FY2023,'9M2025','9M2026' -AutoSize | Out-String -Width 180

$fy2022WorkingCapitalInvestment = [decimal]0
foreach ($amount in $fy2022WorkingCapitalCashEffects) { $fy2022WorkingCapitalInvestment -= $amount }
[pscustomobject]@{
    FY2022OperatingMarginPercent = [decimal]::Round($fy2022EBIT / $fy2022Revenue * 100, 2)
    FY2022WorkingCapitalInvestment = $fy2022WorkingCapitalInvestment
    FY2022FreeCashFlow = $fy2022OperatingCashFlow - $fy2022Capex
} | Format-List
