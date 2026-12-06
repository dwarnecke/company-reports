$ErrorActionPreference = 'Stop'

# Dollar inputs in millions. Expense and investment rows use positive outlays.
# Shift4 FY2025 Form 10-K, consolidated statements and Note 4.
# Shift4 Q3 2026 Form 10-Q, consolidated statements, MD&A and Notes 5, 6, 13 and 14.
$annual = [ordered]@{
    GrossRevenue = 4180, 3331, 2565
    NetworkFees = 2199, 1976, 1624
    PaymentsRevenue = 3471, 2990, 2386
    TfsRevenue = 255, 0, 0
    SubscriptionOther = 454, 341, 179
    OperatingIncome = 351, 247, 115
    NetIncome = 147, 295, 123
    ParentIncome = 119, 230, 86
    InterestExpense = 190, 62, 32
    DepreciationAmortization = 432, 297, 215
    StockCompensation = 82, 65, 57
    PropertyEquipment = 10, 7, 14
    EquipmentForLease = 125, 101, 78
    Software = 99, 65, 44
    WorkingCapital = 0, 10, 36
    CustomerAcquisition = 61, 39, 34
    AcquisitionsNet = 2745, 555, 170
    StandaloneIntangibles = 0, 0, 2
    CommissionBuyouts = 27, 16, 9
    SponsorDeposits = 16, 73, 0
    OperatingCashFlow = 634, 500, 346
}
$interim = @{
    GrossRevenue = 3735, 2991
    NetworkFees = 1914, 1620
    PaymentsRevenue = 3063, 2552
    TfsRevenue = 358, 130
    SubscriptionOther = 314, 309
    OperatingIncome = 275, 223
    NetIncome = 76, 94
    ParentIncome = 75, 79
    InterestExpense = 208, 129
    DepreciationAmortization = 403, 298
    StockCompensation = 66, 57
    PropertyEquipment = 17, 9
    EquipmentForLease = 96, 89
    Software = 90, 68
    WorkingCapital = 40, 18
    CustomerAcquisition = 56, 41
    AcquisitionsNet = -42, 2568
    StandaloneIntangibles = 0, 0
    CommissionBuyouts = 4, 20
    SponsorDeposits = 13, 27
    OperatingCashFlow = 418, 410
}
$cash = [decimal]1242
$principal = [decimal]5539
$dec25Debt = [decimal]4546
$dec25Equity = [decimal]1957
$dec25Cash = [decimal]964
$dec24Debt = [decimal]2841
$dec24Equity = [decimal]1018
$dec24Cash = [decimal]1212
$tax = [decimal]0.25
$periodEndVolume2025 = [decimal]209
$periodEndVolume2024 = [decimal]165
$ytdVolume2026 = [decimal]178
$ytdVolume2025 = [decimal]150
$classA = [decimal]74943944
$q3IncrementalShares = [decimal]701159
$unvestedGrants = [decimal]2897424
$preferred = [decimal]10253296
$minimumConversion = [decimal]0.9780
$maximumConversion = [decimal]1.2224

if (([decimal]100 + [decimal]85 - [decimal]80) -ne [decimal]105 -or
    ([decimal]3 / [decimal]2) -ne [decimal]1.5) { throw 'Decimal arithmetic check failed.' }

$results = @{}
foreach ($name in $annual.Keys) {
    $values = $annual[$name]
    $nine = $interim[$name]
    $ttm = [decimal]$values[0] + [decimal]$nine[0] - [decimal]$nine[1]
    $results[$name] = @($ttm, $values[0], $values[1], $values[2])
    '{0,-28} {1,-6} {2,-6} {3,-6} {4,-6}' -f $name, $ttm, $values[0], $values[1], $values[2]
}
for ($i = 0; $i -lt 4; $i++) {
    $net = [decimal]$results.GrossRevenue[$i] - [decimal]$results.NetworkFees[$i]
    $hardCapex = [decimal]$results.PropertyEquipment[$i] + [decimal]$results.EquipmentForLease[$i]
    $allCapex = $hardCapex + [decimal]$results.Software[$i]
    'Column {0}: net revenue {1}, tangible capex {2}, inclusive capex {3}' -f $i, $net, $hardCapex, $allCapex
}
$ltmVolume = $periodEndVolume2025 + $ytdVolume2026 - $ytdVolume2025
'TTM volume $bn: {0}; EBIT / interest: {1:N2}x; debt less balance-sheet cash: ${2}m' -f $ltmVolume, ([decimal]$results.OperatingIncome[0] / [decimal]$results.InterestExpense[0]), ($principal - $cash)
foreach ($period in @(@('TTM', $results.PaymentsRevenue[0], $results.NetworkFees[0], $ltmVolume), @('FY25', $annual.PaymentsRevenue[0], $annual.NetworkFees[0], $periodEndVolume2025), @('FY24', $annual.PaymentsRevenue[1], $annual.NetworkFees[1], $periodEndVolume2024))) {
    '{0} payments spread proxy: {1:N1} bps' -f $period[0], (([decimal]$period[1] - [decimal]$period[2]) / [decimal]$period[3] * 10)
}
$priorCapital = $dec24Debt + $dec24Equity - $dec24Cash
$latestCapital = $dec25Debt + $dec25Equity - $dec25Cash
'FY25 reported EBIT after illustrative tax / avg invested capital: {0:P1}; change in NOPAT / change in ending capital: {1:P1}' -f (([decimal]351 * (1 - $tax)) / (($priorCapital + $latestCapital) / 2)), (([decimal]104 * (1 - $tax)) / ($latestCapital - $priorCapital))
'Current economic shares with proxy net RSUs: {0}; gross award count: {1}' -f ($classA + $q3IncrementalShares), ($classA + $unvestedGrants)
'Preferred conversion shares: {0:N0} to {1:N0}; pro forma with net RSUs: {2:N0} to {3:N0}' -f ($preferred * $minimumConversion), ($preferred * $maximumConversion), ($classA + $q3IncrementalShares + $preferred * $minimumConversion), ($classA + $q3IncrementalShares + $preferred * $maximumConversion)
