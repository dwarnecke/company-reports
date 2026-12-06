$ErrorActionPreference = 'Stop'

# FICO research-stage calculations. All monetary inputs are USD millions.
# Sources: Fair Isaac FY2026 Form 10-K, pp. 57-60, 68-74, 84-86;
# Fair Isaac FY2024 Form 10-K, pp. 55-57, 68-71, 80-82.

$years = 2022..2026
$revenue = @{
    2022 = [decimal]1377.270; 2023 = [decimal]1513.557; 2024 = [decimal]1717.526
    2025 = [decimal]1990.869; 2026 = [decimal]2534.873
}
$operatingIncome = @{
    2022 = [decimal]542.414; 2023 = [decimal]642.830; 2024 = [decimal]733.629
    2025 = [decimal]924.850; 2026 = [decimal]1265.694
}
$netIncome = @{
    2022 = [decimal]373.541; 2023 = [decimal]429.375; 2024 = [decimal]512.811
    2025 = [decimal]651.946; 2026 = [decimal]834.967
}
$da = @{
    2022 = [decimal]20.465; 2023 = [decimal]14.638; 2024 = [decimal]13.827
    2025 = [decimal]14.952; 2026 = [decimal]16.718
}
$capex = @{
    2022 = [decimal]6.029; 2023 = [decimal]4.237; 2024 = [decimal]25.551
    2025 = [decimal]39.407; 2026 = [decimal]37.690
}
$workingCapitalCashEffect = @{
    2022 = [decimal]-35.911; 2023 = [decimal]-63.448; 2024 = [decimal]-20.485
    2025 = [decimal]-18.547; 2026 = [decimal]51.216
}
$sbc = @{
    2022 = [decimal]115.355; 2023 = [decimal]123.847; 2024 = [decimal]149.439
    2025 = [decimal]156.667; 2026 = [decimal]185.457
}

$scoreRevenue = @{
    2022 = [decimal]706.643; 2023 = [decimal]773.828; 2024 = [decimal]919.650
    2025 = [decimal]1168.575; 2026 = [decimal]1652.222
}
$scoreOperatingIncome = @{
    2022 = [decimal]619.355; 2023 = [decimal]681.071; 2024 = [decimal]813.354
    2025 = [decimal]1026.243; 2026 = [decimal]1489.862
}
$softwareRevenue = @{
    2022 = [decimal]670.627; 2023 = [decimal]739.729; 2024 = [decimal]797.876
    2025 = [decimal]822.294; 2026 = [decimal]882.651
}
$softwareOperatingIncome = @{
    2022 = [decimal]183.122; 2023 = [decimal]241.191; 2024 = [decimal]257.529
    2025 = [decimal]247.694; 2026 = [decimal]249.621
}

$wcComponents = @{
    2022 = @([decimal]-31.557,[decimal]7.368,[decimal]-2.802,[decimal]-3.637,[decimal]-28.830,[decimal]23.547)
    2023 = @([decimal]-70.117,[decimal]-11.904,[decimal]2.236,[decimal]4.631,[decimal]-7.057,[decimal]18.763)
    2024 = @([decimal]-34.144,[decimal]-14.034,[decimal]3.316,[decimal]3.195,[decimal]7.216,[decimal]13.966)
    2025 = @([decimal]-100.377,[decimal]0.610,[decimal]9.849,[decimal]10.065,[decimal]31.566,[decimal]29.740)
    2026 = @([decimal]-62.346,[decimal]-1.496,[decimal]2.365,[decimal]7.187,[decimal]72.896,[decimal]32.610)
}

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

Write-Output "Arithmetic control: 2 + 3 = $([decimal]2 + [decimal]3) (expected 5)"
Write-Output ''
Write-Output 'Five-year ratios (percent):'
Write-Output 'Year | Op margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue | Scores margin | Software margin'
foreach ($year in $years) {
    $wcInvestment = -$workingCapitalCashEffect[$year]
    $line = '{0} | {1:N2}% | {2:N2}% | {3:N2}% | {4:N2}% | {5:N2}% | {6:N2}% | {7:N2}% | {8:N2}%' -f `
        $year, (Pct $operatingIncome[$year] $revenue[$year]), (Pct $netIncome[$year] $revenue[$year]), `
        (Pct $da[$year] $revenue[$year]), (Pct $capex[$year] $revenue[$year]), `
        (Pct $wcInvestment $revenue[$year]), (Pct $sbc[$year] $revenue[$year]), `
        (Pct $scoreOperatingIncome[$year] $scoreRevenue[$year]), `
        (Pct $softwareOperatingIncome[$year] $softwareRevenue[$year])
    Write-Output $line
}

Write-Output ''
Write-Output 'Working-capital cash-effect reconciliation (AR + prepaids + AP + accrued comp + other liabilities + deferred revenue):'
foreach ($year in $years) {
    $sum = [decimal]0
    foreach ($component in $wcComponents[$year]) { $sum += $component }
    $difference = $sum - $workingCapitalCashEffect[$year]
    Write-Output ('{0}: computed {1:N3}; filed {2:N3}; difference {3:N3}' -f $year, $sum, $workingCapitalCashEffect[$year], $difference)
}

$incrementalScoreMargin2025 = ($scoreOperatingIncome[2025] - $scoreOperatingIncome[2024]) / ($scoreRevenue[2025] - $scoreRevenue[2024])
$incrementalScoreMargin2026 = ($scoreOperatingIncome[2026] - $scoreOperatingIncome[2025]) / ($scoreRevenue[2026] - $scoreRevenue[2025])
Write-Output ''
Write-Output ('Incremental Scores operating margin FY2025: {0:N2}%' -f ([decimal]100 * $incrementalScoreMargin2025))
Write-Output ('Incremental Scores operating margin FY2026: {0:N2}%' -f ([decimal]100 * $incrementalScoreMargin2026))

# Latest annual filing is later than the June 2026 interim filing, so TTM equals FY2026.
$ttmRevenue = $revenue[2026]
$ttmNetIncome = $netIncome[2026]
$ttmDA = $da[2026]
$ttmCapex = $capex[2026]
$ttmWCInvestment = -$workingCapitalCashEffect[2026]

# Owner cash flow follows the policy bridge. SBC is already an expense in net income and is not added back.
$newDebt = [decimal]3095.000 + [decimal]1000.000
$debtRepayments = [decimal]1485.000 + [decimal]400.000
$netBorrowing = $newDebt - $debtRepayments
$ownerCashFlow = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment + $netBorrowing
$ownerCashFlowBeforeNetBorrowing = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment
Write-Output ''
Write-Output 'TTM baseline (USD millions):'
Write-Output ('Revenue {0:N3}; Net income {1:N3}; D&A {2:N3}; Capex {3:N3}; WC investment {4:N3}' -f $ttmRevenue,$ttmNetIncome,$ttmDA,$ttmCapex,$ttmWCInvestment)
Write-Output ('New debt {0:N3}; repayments {1:N3}; net borrowing {2:N3}' -f $newDebt,$debtRepayments,$netBorrowing)
Write-Output ('Owner cash flow before net borrowing = {0:N3}' -f $ownerCashFlowBeforeNetBorrowing)
Write-Output ('Mechanical owner cash flow = NI + D&A - capex - WC investment + net borrowing = {0:N3}' -f $ownerCashFlow)

# Valuation-date dilution: actual shares on 2026-10-23 plus target outstanding awards.
$coverShares = [decimal]21.380929
$rsus = [decimal]0.212
$psusTarget = [decimal]0.042
$msusTarget = [decimal]0.039
$optionIntrinsicValue = [decimal]6.483
$sep30SharePrice = [decimal]592.47
$optionIncrementalShares = $optionIntrinsicValue / $sep30SharePrice
$targetDilutedShares = $coverShares + $rsus + $psusTarget + $msusTarget + $optionIncrementalShares
$weightedAverageAlternative = $coverShares + [decimal]0.125
Write-Output ''
Write-Output 'Share count (millions):'
Write-Output ('Cover shares {0:N6} + RSUs {1:N3} + PSU target {2:N3} + MSU target {3:N3} + treasury-stock option dilution {4:N6} = target diluted {5:N6}' -f $coverShares,$rsus,$psusTarget,$msusTarget,$optionIncrementalShares,$targetDilutedShares)
Write-Output ('Alternative using FY2026 diluted weighted-average increment: {0:N6}' -f $weightedAverageAlternative)

$cash = [decimal]217.599
$minimumOperatingCash = [decimal]150.000
$excessCash = $cash - $minimumOperatingCash
$faceDebt = [decimal]5285.000
$netDebtAfterExcessCash = $faceDebt - $excessCash
Write-Output ''
Write-Output 'Balance-sheet bridge (USD millions):'
Write-Output ('Cash {0:N3} - judged minimum operating cash {1:N3} = excess cash {2:N3}' -f $cash,$minimumOperatingCash,$excessCash)
Write-Output ('Face debt {0:N3} - excess cash {1:N3} = net debt after excess cash {2:N3}' -f $faceDebt,$excessCash,$netDebtAfterExcessCash)

$repurchasesFiveYear = [decimal]1104.180 + [decimal]405.526 + [decimal]821.702 + [decimal]1414.502 + [decimal]3045.991
$repurchasesThreeYear = [decimal]821.702 + [decimal]1414.502 + [decimal]3045.991
$sep2021Shares = [decimal]27.568
$shareReduction = $sep2021Shares - $coverShares
$shareReductionPct = [decimal]100 * $shareReduction / $sep2021Shares
$fy2026TreasuryCostIncrease = [decimal]3017.396
$fy2026RepurchasedShares = [decimal]2.514
$fy2026AverageTreasuryCost = $fy2026TreasuryCostIncrease / $fy2026RepurchasedShares
Write-Output ('FY2022-FY2026 cash repurchases, inclusive of excise tax where applicable: {0:N3}' -f $repurchasesFiveYear)
Write-Output ('FY2024-FY2026 cash repurchases, inclusive of excise tax: {0:N3}' -f $repurchasesThreeYear)
Write-Output ('Shares declined from {0:N3} at 2021-09-30 to {1:N6} at 2026-10-23: {2:N3} million, or {3:N2}%' -f $sep2021Shares,$coverShares,$shareReduction,$shareReductionPct)
Write-Output ('FY2026 treasury-stock cost increase {0:N3} / {1:N3} million shares acquired = {2:N2} per share' -f $fy2026TreasuryCostIncrease,$fy2026RepurchasedShares,$fy2026AverageTreasuryCost)
