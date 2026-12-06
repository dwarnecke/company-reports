# Johnson & Johnson research-stage baseline calculations
# Monetary inputs are USD millions unless stated otherwise.

$ErrorActionPreference = 'Stop'

# Arithmetic sanity check required before the material calculations.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"

# TTM bridge inputs: FY 2025 + nine months 2026 - nine months 2025.
$fy2025 = [ordered]@{
    Revenue = [decimal]94193
    NetIncome = [decimal]26804
    DepreciationAmortization = [decimal]7503
    CapitalExpenditures = [decimal]4832
    TradeWorkingCapitalInvestment = [decimal]854
    ShareBasedCompensation = [decimal]1354
    NetBorrowing = [decimal]9637
    CashAcquisitions = [decimal]17541
    AcquiredIPRDPayments = [decimal]385
}
$ytd2026 = [ordered]@{
    Revenue = [decimal]74771
    NetIncome = [decimal]10979
    DepreciationAmortization = [decimal]6080
    CapitalExpenditures = [decimal]3732
    TradeWorkingCapitalInvestment = [decimal]1462
    ShareBasedCompensation = [decimal]1115
    NetBorrowing = [decimal]-2892
    CashAcquisitions = [decimal]352
    AcquiredIPRDPayments = [decimal]995
}
$ytd2025 = [ordered]@{
    Revenue = [decimal]69629
    NetIncome = [decimal]21688
    DepreciationAmortization = [decimal]5492
    CapitalExpenditures = [decimal]2995
    TradeWorkingCapitalInvestment = [decimal]2465
    ShareBasedCompensation = [decimal]1045
    NetBorrowing = [decimal]7532
    CashAcquisitions = [decimal]14459
    AcquiredIPRDPayments = [decimal]385
}

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}

Write-Output "`nTTM bridge (FY 2025 + 9M 2026 - 9M 2025):"
foreach ($line in $ttm.Keys) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line, $fy2025[$line], $ytd2026[$line], $ytd2025[$line], $ttm[$line])
}

# Owner-cash bridge before normalization. Net income already includes interest,
# minority claims, and SBC expense, so SBC is not added back.
$ownerCashBeforeOtherReinvestment = $ttm.NetIncome + $ttm.DepreciationAmortization - $ttm.CapitalExpenditures - $ttm.TradeWorkingCapitalInvestment + $ttm.NetBorrowing
$identifiedOtherReinvestment = $ttm.CashAcquisitions + $ttm.AcquiredIPRDPayments
Write-Output "`nUnnormalized owner-cash bridge:"
Write-Output ("{0} + {1} - {2} - ({3}) + ({4}) = {5}" -f $ttm.NetIncome, $ttm.DepreciationAmortization, $ttm.CapitalExpenditures, $ttm.TradeWorkingCapitalInvestment, $ttm.NetBorrowing, $ownerCashBeforeOtherReinvestment)
Write-Output ("Identified other reinvestment: cash acquisitions {0} + acquired IPR&D payments {1} = {2}" -f $ttm.CashAcquisitions, $ttm.AcquiredIPRDPayments, $identifiedOtherReinvestment)
Write-Output "Do not subtract the identified reinvestment from reported net income yet: acquired IPR&D expense is already in reported net income, so normalization and cash-reinvestment mapping must be completed together to avoid double counting."

# Five-year continuing-company history. 2021-2023 D&A and capex are assembled
# from the recast Innovative Medicine, MedTech, and corporate tables.
$history = @(
    [ordered]@{ Year=2021; Revenue=[decimal]78740; NetIncome=[decimal]17801; DA=[decimal]6651; Capex=[decimal]3338; TradeWC=[decimal]1213; SBC=[decimal]1135 },
    [ordered]@{ Year=2022; Revenue=[decimal]79990; NetIncome=[decimal]16370; DA=[decimal]6329; Capex=[decimal]3706; TradeWC=[decimal]2719; SBC=[decimal]1138 },
    [ordered]@{ Year=2023; Revenue=[decimal]85159; NetIncome=[decimal]13326; DA=[decimal]7103; Capex=[decimal]4381; TradeWC=[decimal]-399; SBC=[decimal]1162 },
    [ordered]@{ Year=2024; Revenue=[decimal]88821; NetIncome=[decimal]14066; DA=[decimal]7339; Capex=[decimal]4424; TradeWC=[decimal]-87; SBC=[decimal]1176 },
    [ordered]@{ Year=2025; Revenue=[decimal]94193; NetIncome=[decimal]26804; DA=[decimal]7503; Capex=[decimal]4832; TradeWC=[decimal]854; SBC=[decimal]1354 }
)
Write-Output "`nFive-year ratios (% of continuing-company revenue):"
foreach ($row in $history) {
    $netMargin = [decimal]100 * $row.NetIncome / $row.Revenue
    $daRatio = [decimal]100 * $row.DA / $row.Revenue
    $capexRatio = [decimal]100 * $row.Capex / $row.Revenue
    $wcRatio = [decimal]100 * $row.TradeWC / $row.Revenue
    $sbcRatio = [decimal]100 * $row.SBC / $row.Revenue
    Write-Output ("{0}: net margin {1:N3}%; D&A {2:N3}%; capex {3:N3}%; trade-WC investment {4:N3}%; SBC {5:N3}%" -f $row.Year, $netMargin, $daRatio, $capexRatio, $wcRatio, $sbcRatio)
}

# 2025 segment economics.
$imSales = [decimal]60401
$imCostProducts = [decimal]15646
$imPbt = [decimal]22266
$imAssets2025 = [decimal]78057
$imAssets2024 = [decimal]57070
$mtSales = [decimal]33792
$mtCostProducts = [decimal]14549
$mtPbt = [decimal]4113
$mtAssets2025 = [decimal]86482
$mtAssets2024 = [decimal]84322
$imGrossMargin = [decimal]100 * ($imSales - $imCostProducts) / $imSales
$imPbtMargin = [decimal]100 * $imPbt / $imSales
$imPbtOnAvgAssets = [decimal]100 * $imPbt / (($imAssets2025 + $imAssets2024) / [decimal]2)
$mtGrossMargin = [decimal]100 * ($mtSales - $mtCostProducts) / $mtSales
$mtPbtMargin = [decimal]100 * $mtPbt / $mtSales
$mtPbtOnAvgAssets = [decimal]100 * $mtPbt / (($mtAssets2025 + $mtAssets2024) / [decimal]2)
Write-Output "`n2025 segment economics:"
Write-Output ("Innovative Medicine: gross margin {0:N3}%; PBT margin {1:N3}%; PBT/average identifiable assets {2:N3}%" -f $imGrossMargin, $imPbtMargin, $imPbtOnAvgAssets)
Write-Output ("MedTech: gross margin {0:N3}%; PBT margin {1:N3}%; PBT/average identifiable assets {2:N3}%" -f $mtGrossMargin, $mtPbtMargin, $mtPbtOnAvgAssets)

# Point-in-time liquidity and shares.
$cashAndCurrentMarketableSecurities = [decimal]17228
$quotedNonCurrentEquityInvestments = [decimal]824
$minimumOperatingLiquidityJudgment = [decimal]12000
$excessLiquidAssets = $cashAndCurrentMarketableSecurities - $minimumOperatingLiquidityJudgment
$totalExcessFinancialAssets = $excessLiquidAssets + $quotedNonCurrentEquityInvestments
$currentDebt = [decimal]8852
$longTermDebt = [decimal]35799
$totalDebt = $currentDebt + $longTermDebt
$coverShares = [decimal]2407.310266
$optionShares = [decimal]95.1
$optionRepurchaseEquivalent = [decimal]56.1
$incrementalOptions = $optionShares - $optionRepurchaseEquivalent
$pointDilutedShareProxy = $coverShares + $incrementalOptions
Write-Output "`nBalance sheet and shares:"
Write-Output ("Cash/current marketable securities {0} - operating-liquidity judgment {1} = excess liquid assets {2}" -f $cashAndCurrentMarketableSecurities, $minimumOperatingLiquidityJudgment, $excessLiquidAssets)
Write-Output ("Excess liquid assets {0} + quoted non-current equity investments {1} = total excess financial assets {2}" -f $excessLiquidAssets, $quotedNonCurrentEquityInvestments, $totalExcessFinancialAssets)
Write-Output ("Current debt {0} + long-term debt {1} = total debt {2}" -f $currentDebt, $longTermDebt, $totalDebt)
Write-Output ("Debt net of excess financial assets: {0} - {1} = {2}" -f $totalDebt, $totalExcessFinancialAssets, ($totalDebt - $totalExcessFinancialAssets))
Write-Output ("Cover shares {0:N6} + treasury-method incremental options ({1} - {2}) = point diluted-share proxy {3:N6}" -f $coverShares, $optionShares, $optionRepurchaseEquivalent, $pointDilutedShareProxy)

# Five-year cash allocation totals.
$dividends = @([decimal]11032, [decimal]11682, [decimal]11770, [decimal]11823, [decimal]12381)
$repurchases = @([decimal]3456, [decimal]6035, [decimal]5054, [decimal]2432, [decimal]5953)
$cashAcquisitions = @([decimal]60, [decimal]17652, [decimal]0, [decimal]15146, [decimal]17541)
$dividendTotal = [decimal]0
$repurchaseTotal = [decimal]0
$acquisitionTotal = [decimal]0
foreach ($value in $dividends) { $dividendTotal += $value }
foreach ($value in $repurchases) { $repurchaseTotal += $value }
foreach ($value in $cashAcquisitions) { $acquisitionTotal += $value }
Write-Output "`n2021-2025 cash allocation totals:"
Write-Output ("Dividends {0}; share repurchases {1}; cash acquisitions {2}" -f $dividendTotal, $repurchaseTotal, $acquisitionTotal)
