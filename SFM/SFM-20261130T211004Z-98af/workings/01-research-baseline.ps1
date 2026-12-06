$ErrorActionPreference = 'Stop'

# Inputs are USD thousands, except store counts and explicitly named share counts.
# Sprouts FY2025 Form 10-K, pp. 39, 56, 58, 83; Q3 2026 Form 10-Q,
# cover and pp. 4-7, 16, 24 and 27; FY2022 Form 10-K, pp. 61 and 64.
# Positive capex, acquisitions, and repurchases represent cash uses.
$periods = [ordered]@{
    'FY2025' = @{
        Sales = 8806159; GrossProfit = 3416389; OperatingIncome = 686158
        PretaxIncome = 688784; Tax = 165114; NetIncome = 523670; DA = 157722
        CashCapex = 248267; SBC = 31103; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 715998; ClosureCosts = 5575; Repurchases = 471926
        FinancedProperty = 69839; OperatingLeaseAdditions = 332427
        LeaseAmortization = 146599; LeaseLiabilityChange = -166206
        WCChanges = @(27216, -83766, 36672, 11198, 25246, -1975)
        SeparatelyStatedAccruedIncomeTaxChange = 0
    }
    'FY2024' = @{
        Sales = 7719290; GrossProfit = 2941491; OperatingIncome = 504497
        PretaxIncome = 506698; Tax = 126097; NetIncome = 380601; DA = 140164
        CashCapex = 230375; SBC = 28417; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 645214; ClosureCosts = 12896; Repurchases = 228472
        FinancedProperty = 0; OperatingLeaseAdditions = 278230
        LeaseAmortization = 133923; LeaseLiabilityChange = -168538
        WCChanges = @(30007, -20131, 11903, 27986, 39305, 23240)
        SeparatelyStatedAccruedIncomeTaxChange = 0
    }
    'FY2023' = @{
        Sales = 6837384; GrossProfit = 2521841; OperatingIncome = 350231
        PretaxIncome = 343740; Tax = 84884; NetIncome = 258856; DA = 137811
        CashCapex = 225310; SBC = 18898; AcquisitionCash = 13032; AcquisitionShares = 18139
        OperatingCashFlow = 465068; ClosureCosts = 39280; Repurchases = 203496
        FinancedProperty = 0; OperatingLeaseAdditions = 364997
        LeaseAmortization = 127208; LeaseLiabilityChange = -138795
        WCChanges = @(3173, -10857, 2210, 12215, 11746, 12880)
        SeparatelyStatedAccruedIncomeTaxChange = 0
    }
    'FY2022' = @{
        Sales = 6404223; GrossProfit = 2348564; OperatingIncome = 358360
        PretaxIncome = 349313; Tax = 88149; NetIncome = 261164; DA = 127067
        CashCapex = 124010; SBC = 16603; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 371329; ClosureCosts = 11025; Repurchases = 199980
        WCChanges = @(13381, -45158, -18467, 13362, 5416, 2831)
        SeparatelyStatedAccruedIncomeTaxChange = 0
    }
    'FY2021' = @{
        Sales = 6099869; GrossProfit = 2209212; OperatingIncome = 334076
        PretaxIncome = 322392; Tax = 78235; NetIncome = 244157; DA = 125541
        CashCapex = 102378; SBC = 15883; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 364799; ClosureCosts = 4673; Repurchases = 188343
        WCChanges = @(16928, -11417, -5879, 4523, 610, -17951)
        SeparatelyStatedAccruedIncomeTaxChange = 0
    }
    'FY2020' = @{
        Sales = 6468759; GrossProfit = 2379289; OperatingIncome = 391665
        PretaxIncome = 376878; Tax = 89428; NetIncome = 287450; DA = 126507
        CashCapex = 121968; SBC = 14339; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 494035; ClosureCosts = -369; Repurchases = 0
        WCChanges = @(25977, 21754, -14970, 20184, 4296, 28116)
        SeparatelyStatedAccruedIncomeTaxChange = -2005
    }
    '39W2026' = @{
        Sales = 6959703; GrossProfit = 2698718; OperatingIncome = 542266
        PretaxIncome = 540908; Tax = 134568; NetIncome = 406340; DA = 137671
        CashCapex = 284210; SBC = 19465; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 555127; ClosureCosts = 1752; Repurchases = 299221
        FinancedProperty = 48209; OperatingLeaseAdditions = 332012
        LeaseAmortization = 121171; LeaseLiabilityChange = -102885
        WCChanges = @(8495, -13339, 25836, 4819, -34660, -30516)
        SeparatelyStatedAccruedIncomeTaxChange = 0
    }
    '39W2025' = @{
        Sales = 6657468; GrossProfit = 2600014; OperatingIncome = 563086
        PretaxIncome = 565131; Tax = 131286; NetIncome = 433845; DA = 116003
        CashCapex = 176081; SBC = 22045; AcquisitionCash = 0; AcquisitionShares = 0
        OperatingCashFlow = 577471; ClosureCosts = 4679; Repurchases = 341925
        FinancedProperty = 40978; OperatingLeaseAdditions = 237068
        LeaseAmortization = 107866; LeaseLiabilityChange = -123680
        WCChanges = @(24688, -56608, 5310, 23231, 23496, -8397)
        SeparatelyStatedAccruedIncomeTaxChange = 11522
    }
}
$annualUnitInputs = [ordered]@{
    'FY2025' = @{ StartStores = 440; EndStores = 477; DirectStoreCosts = 2210092; OtherSegmentCosts = 520139 }
    'FY2024' = @{ StartStores = 407; EndStores = 440; DirectStoreCosts = 1958392; OtherSegmentCosts = 478602 }
    'FY2023' = @{ StartStores = 386; EndStores = 407; DirectStoreCosts = 1723726; OtherSegmentCosts = 447884 }
}
$latestReportedBasicShares = [decimal]92232635
$quarterEndBasicShares = [decimal]92673774
$q3BasicShares = [decimal]93128000
$q3DilutedShares = [decimal]93666000
$ytd2026DilutedShares = [decimal]94556000
$ytd2025DilutedShares = [decimal]99086000
$fy2025DilutedShares = [decimal]98704000
$cash = [decimal]228664
$currentFinanceObligations = [decimal]3509
$longTermFinanceObligations = [decimal]129577
$currentOperatingLeases = [decimal]192553
$longTermOperatingLeases = [decimal]1909922
$revolverCommitment = [decimal]600000
$lettersOfCredit = [decimal]22000
$subsequentRepurchases = [decimal]30000 # Q3 2026 Note 7, through October 26, ex excise tax.
$specialItems2023 = [decimal]46034 # 2026 proxy Appendix A.
$censusGrocerySales2025 = [decimal]915354000 # Census February 10, 2026, Table 1, NAICS 4451.
$q3ComparableSalesChange = [decimal](-0.9)
$q3OutbreakComparableSalesEffect = [decimal](-0.6)

# Small arithmetic check, including construction of a discount factor.
$discountFactor = [decimal]1
foreach ($year in 1..2) {
    $discountFactor *= [decimal]1.10
}
if ([decimal]121 / $discountFactor -ne [decimal]100) {
    throw 'Expected 121 discounted for two years at 10% to equal 100.'
}

$lineNames = @(
    'Sales', 'GrossProfit', 'OperatingIncome', 'PretaxIncome', 'Tax', 'NetIncome',
    'DA', 'CashCapex', 'SBC', 'AcquisitionCash', 'AcquisitionShares',
    'OperatingCashFlow', 'ClosureCosts', 'Repurchases', 'FinancedProperty',
    'OperatingLeaseAdditions', 'LeaseAmortization', 'LeaseLiabilityChange',
    'WCInvestment', 'WCInvestmentIncludingStatedTax'
)
foreach ($period in $periods.Values) {
    # Receivables, inventory, prepaids, payables, accrued liabilities and payroll.
    $workingCapitalCashFlow = [decimal]0
    foreach ($amount in $period.WCChanges) {
        $workingCapitalCashFlow += [decimal]$amount
    }
    $period.WCInvestment = -$workingCapitalCashFlow
    $period.WCInvestmentIncludingStatedTax = $period.WCInvestment - [decimal]$period.SeparatelyStatedAccruedIncomeTaxChange
}

$ttm = @{}
foreach ($line in $lineNames) {
    $ttm[$line] = [decimal]$periods['FY2025'][$line] + [decimal]$periods['39W2026'][$line] - [decimal]$periods['39W2025'][$line]
}
$displayPeriods = [ordered]@{ 'TTM2026Q3' = $ttm }
foreach ($name in $periods.Keys) {
    $displayPeriods[$name] = $periods[$name]
}

'Amounts in USD thousands unless stated otherwise.'
$header = @('Line') + @($displayPeriods.Keys)
$header -join ' | '
foreach ($line in $lineNames) {
    $row = @($line)
    foreach ($period in $displayPeriods.Values) {
        if ($period.ContainsKey($line)) {
            $row += $period[$line]
        } else {
            $row += 'n/a'
        }
    }
    $row -join ' | '
}
foreach ($name in $displayPeriods.Keys) {
    $period = $displayPeriods[$name]
    $grossMargin = [decimal]100 * [decimal]$period.GrossProfit / [decimal]$period.Sales
    $operatingMargin = [decimal]100 * [decimal]$period.OperatingIncome / [decimal]$period.Sales
    $effectiveTaxRate = [decimal]100 * [decimal]$period.Tax / [decimal]$period.PretaxIncome
    $cashFlowAfterCashCapex = [decimal]$period.OperatingCashFlow - [decimal]$period.CashCapex
    '{0} gross margin {1:F3}%, operating margin {2:F3}%, effective tax {3:F3}%, operating cash flow less cash capex {4}' -f $name, $grossMargin, $operatingMargin, $effectiveTaxRate, $cashFlowAfterCashCapex
}

foreach ($name in $annualUnitInputs.Keys) {
    $unit = $annualUnitInputs[$name]
    $period = $periods[$name]
    $averageStores = ([decimal]$unit.StartStores + [decimal]$unit.EndStores) / [decimal]2
    $storeContribution = [decimal]$period.GrossProfit - [decimal]$unit.DirectStoreCosts
    $storeContributionMargin = [decimal]100 * $storeContribution / [decimal]$period.Sales
    '{0} average stores {1}, sales per store {2:F3}, COGS per store {3:F3}, direct expense per store {4:F3}, pre-overhead contribution per store {5:F3}, contribution margin {6:F3}%, corporate/other items {7}, total pre-overhead contribution {8}' -f $name, $averageStores, ([decimal]$period.Sales / $averageStores), (([decimal]$period.Sales - [decimal]$period.GrossProfit) / $averageStores), ([decimal]$unit.DirectStoreCosts / $averageStores), ($storeContribution / $averageStores), $storeContributionMargin, $unit.OtherSegmentCosts, $storeContribution
}

$q3IncrementalShares = $q3DilutedShares - $q3BasicShares
$estimatedDilutedShares = $latestReportedBasicShares + $q3IncrementalShares
$ttmWeightedDilutedShares = ($fy2025DilutedShares * [decimal]52 + ($ytd2026DilutedShares - $ytd2025DilutedShares) * [decimal]39) / [decimal]52
$netFinancialCash = $cash - $currentFinanceObligations - $longTermFinanceObligations
'Estimated current diluted shares (share units): {0}' -f $estimatedDilutedShares
'Estimated quarter-end diluted shares (share units): {0}' -f ($quarterEndBasicShares + $q3IncrementalShares)
'Estimated trailing weighted-average diluted shares (share units): {0}' -f $ttmWeightedDilutedShares
'Operating lease liabilities: {0}' -f ($currentOperatingLeases + $longTermOperatingLeases)
'Finance liabilities including current portion: {0}' -f ($currentFinanceObligations + $longTermFinanceObligations)
'Net financial cash before operating leases: {0}' -f $netFinancialCash
'Illustrative net financial cash after known subsequent repurchases only: {0}' -f ($netFinancialCash - $subsequentRepurchases)
'Undrawn revolver availability net of letters of credit: {0}' -f ($revolverCommitment - $lettersOfCredit)
'FY2023 management adjusted EBIT: {0}' -f ([decimal]$periods['FY2023'].OperatingIncome + $specialItems2023)
'FY2023 consideration (cash and shares): {0}' -f ([decimal]$periods['FY2023'].AcquisitionCash + [decimal]$periods['FY2023'].AcquisitionShares)
'FY2025 sales as a percentage of Census grocery-store sales (scale comparison): {0:F3}%' -f ([decimal]100 * [decimal]$periods['FY2025'].Sales / $censusGrocerySales2025)
'Implied Q3 comparable sales change excluding disclosed outage effect: {0:F1}%' -f ($q3ComparableSalesChange - $q3OutbreakComparableSalesEffect)
