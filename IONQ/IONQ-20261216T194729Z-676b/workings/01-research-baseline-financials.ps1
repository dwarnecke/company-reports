# IonQ filings: values in USD millions, positive capex and cash investment are uses.
# 2025 10-K, Item 8 and Note 2; September 2026 10-Q, Part I Item 1 and Note 2.
$rows = [ordered]@{
    'Revenue'                                      = @(130.016, 43.073, 22.042, 318.549, 68.126)
    'Operating income (loss)'                      = @(-633.715, -232.455, -157.754, -1041.825, -405.084)
    'Net income (loss), consolidated'              = @(-512.121, -331.647, -157.771, -500.876, -1265.394)
    'Net income (loss) attributable to IonQ'       = @(-510.378, -331.647, -157.771, -498.425, -1264.045)
    'R&D expense, included in operating income'    = @(305.705, 136.827, 92.321, 428.037, 209.610)
    'D&A'                                          = @(82.004, 18.654, 10.375, 216.858, 41.359)
    'Cash PP&E capex'                              = @(16.417, 17.992, 13.703, 34.924, 7.628)
    'SBC expensed, net of capitalized amounts'      = @(312.032, 106.878, 69.743, 417.268, 205.366)
    'Cash from (used in) operations'               = @(-283.187, -105.683, -78.811, -570.318, -208.677)
    'Net cash spent on business combinations'       = @(-0.523, 15.454, 0, 926.230, 13.100)
    'Cash purchases of private/strategic positions' = @(88.500, 0, 0, 150.500, 0)
    'Other investing cash outflow, net'            = @(4.224, 5.577, 5.846, 3.962, 8.267)
    'Materials and supplies transferred to PP&E'   = @(17.4, 7.2, 3.6, 28.4, 10.1)
    'Warrant fair-value gain (loss)'               = @(66.710, -117.107, -19.206, 304.669, -882.930)
    'Income tax benefit (expense)'                = @(44.572, -0.059, -0.048, 154.151, 19.695)
}
$workingCapitalCashEffects = @(
    @(-37.667, -72.171, -7.636, 7.382, 9.285, -8.474),
    @(1.609, -15.200, -0.601, -0.411, -1.752, 3.161),
    @(-8.175, -14.413, 2.188, 3.319, 2.604, 1.865),
    @(-18.469, -32.018, -141.537, 6.114, -47.398, 15.098, -7.801),
    @(-15.849, 0, -42.572, -17.413, 27.777, 0.268, -4.969)
)
$reportedLiquidity = [decimal]1662.4
$octoberNetProceeds = [decimal]1990.0
$debtPrincipal = [decimal]67.114
$basicOctober = [decimal]432462651
$basicSeptember = [decimal]408947279
$octoberNewCommon = [decimal]20500000
$elisityShares = [decimal]32233274
$prefundedWarrants = [decimal]29500000
$employeeOptions = [decimal]2783889
$rsus = [decimal]18515487
$expectedPsus = [decimal]8358879
$customerWarrants = [decimal]543152
$targetPsus = [decimal]3958189
$privateWarrantUnits = @([decimal]36042530, [decimal]43010800, [decimal]100000000)
$privateWarrantStrikes = @([decimal]99.88, [decimal]155, [decimal]69.46)
$interestExpense = [decimal]2.315
$debtMaturities = @([decimal]1.998, [decimal]8.557, [decimal]8.425, [decimal]8.563, [decimal]37.265, [decimal]2.306)
$purchase2026 = @([decimal]1944.4, [decimal]76.0, [decimal]191.9, [decimal]30.1)
$sepProFormaCurrent = [decimal]653.453
$sepProFormaPrior = [decimal]412.862

if (([decimal]1.25 * [decimal]1.25) -ne [decimal]1.5625) { throw 'Decimal multiplication check failed.' }
$rows['Operating working-capital investment before other lines'] = @(
    foreach ($period in $workingCapitalCashEffects) {
        $investment = [decimal]0
        for ($i = 0; $i -lt $period.Count - 1; $i++) { $investment -= [decimal]$period[$i] }
        $investment
    }
)
$rows['Operating working-capital and other investment'] = @(
    foreach ($period in $workingCapitalCashEffects) {
        $investment = [decimal]0
        foreach ($cashEffect in $period) { $investment -= [decimal]$cashEffect }
        $investment
    }
)
$table = @(
    '| Line, USD millions | TTM Sep. 2026 | FY 2025 | FY 2024 | FY 2023 |'
    '|---|---:|---:|---:|---:|'
    foreach ($line in $rows.Keys) {
        $result = $rows[$line]
        $ttm = [decimal]$result[0] + [decimal]$result[3] - [decimal]$result[4]
        '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $line,$ttm,$result[0],$result[1],$result[2]
    }
)
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding utf8
$table
$base = $sepProFormaCurrent * [decimal]4 / [decimal]3
$issued = $basicOctober + $elisityShares
$overlapBound = $basicOctober - $basicSeptember - $octoberNewCommon
$coreLower = $issued + $prefundedWarrants - $overlapBound
$coreUpper = $issued + $prefundedWarrants
$employee = $employeeOptions + $rsus + $expectedPsus + $customerWarrants
$warrantCash = [decimal]0
for ($i = 0; $i -lt $privateWarrantUnits.Count; $i++) {
    $warrantCash += $privateWarrantUnits[$i] * $privateWarrantStrikes[$i]
}
$maturityTotal = [decimal]0
foreach ($maturity in $debtMaturities) { $maturityTotal += $maturity }
if ($maturityTotal -ne $debtPrincipal) { throw 'Debt principal does not match the maturity schedule.' }
$purchaseTotal = [decimal]0
foreach ($purchase in $purchase2026) { $purchaseTotal += $purchase }
'Liquidity bridge USDm {0:N3}, less debt principal USDm {1:N3}' -f ($reportedLiquidity + $octoberNetProceeds),($reportedLiquidity + $octoberNetProceeds - $debtPrincipal)
'Issued bridge {0:N0}; prefunded overlap bound {1:N0}; core equivalents {2:N0} to {3:N0}' -f $issued,$overlapBound,$coreLower,$coreUpper
'Gross employee/customer-equivalent increment {0:N0}; gross diluted {1:N0} to {2:N0}; at accounting PSU target {3:N0} to {4:N0}' -f $employee,($coreLower+$employee),($coreUpper+$employee),($coreLower+$employee-$expectedPsus+$targetPsus),($coreUpper+$employee-$expectedPsus+$targetPsus)
'Full cash exercise across Series A/B/C USDm {0:N3}' -f ($warrantCash / [decimal]1000000)
'Nine-month reported interest coverage {0:N2}x' -f ([decimal]$rows['Operating income (loss)'][3] / $interestExpense)
'Named 2026 purchases through September gross USDm {0:N1}' -f $purchaseTotal
'Pro forma growth {0:P1}; annualized September YTD pro forma baseline USDm {1:N3}' -f ($sepProFormaCurrent / $sepProFormaPrior - 1),$base
