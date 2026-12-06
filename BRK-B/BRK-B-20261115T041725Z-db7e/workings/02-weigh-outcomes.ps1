# Berkshire Hathaway weigh-stage calculations
# Units are USD millions unless otherwise stated.
# All inputs are sourced facts or carried-forward derived amounts from 01-research-baseline.ps1.
# Sources:
# - Berkshire Hathaway 2025 Form 10-K, MD&A earnings summary, p. K-34;
#   consolidated cash flows, p. K-70; Notes 10 and 22, pp. K-85 and K-102.
# - Berkshire Hathaway 2026 Q3 Form 10-Q, MD&A earnings summary, p. 33;
#   consolidated cash flows, p. 7; Note 18, p. 22; MD&A financial condition, p. 48.
# - Occidental 2025 Form 10-K, discontinued operations, pp. 41 and 83.
# - Taylor Morrison 2025 Form 10-K, MD&A and financial statements, pp. 41-45 and 56.
# - STB 2025 revenue-adequacy determination, Docket EP 552 (Sub-No. 30).

$ErrorActionPreference = 'Stop'

function Percent([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

# Required arithmetic sanity check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
"Known decimal test: 2 + 3 = $known"

# TTM normalized net-income proxy.
# Management's after-tax earnings summary excludes investment marks and separately identifies
# the Kraft Heinz / Occidental impairments. TTM = FY2025 + 9M2026 - 9M2025.
$ttmRevenue = [decimal]395362
$ttmReportedNetIncome = [decimal]77084
$fy2025AfterTaxInvestmentGains = [decimal]30737
$nineMonth2026AfterTaxInvestmentGains = [decimal]20851
$nineMonth2025AfterTaxInvestmentGains = [decimal]17243
$ttmAfterTaxInvestmentGains = $fy2025AfterTaxInvestmentGains + $nineMonth2026AfterTaxInvestmentGains - $nineMonth2025AfterTaxInvestmentGains
$fy2025AfterTaxImpairments = [decimal]8255
$nineMonth2026AfterTaxImpairments = [decimal]0
$nineMonth2025AfterTaxImpairments = [decimal]3760
$ttmAfterTaxImpairments = $fy2025AfterTaxImpairments + $nineMonth2026AfterTaxImpairments - $nineMonth2025AfterTaxImpairments
$ttmNormalizedNetIncome = $ttmReportedNetIncome - $ttmAfterTaxInvestmentGains + $ttmAfterTaxImpairments

# Policy owner-cash bridge. SBC remains expensed in net income and is not added back.
$ttmDA = [decimal]14242
$ttmCapex = [decimal]22339
$ttmWorkingCapitalInvestment = [decimal]-2657 # negative investment is a cash source
$ttmOtherReinvestmentAcquisitions = [decimal]16361
$ttmNetBorrowing = [decimal]2478
$ownerCashBeforeAcquisitions = $ttmNormalizedNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment + $ttmNetBorrowing
$ownerCashAfterAcquisitions = $ownerCashBeforeAcquisitions - $ttmOtherReinvestmentAcquisitions

"`nNormalized TTM owner-cash bridge"
"Reported net income: $ttmReportedNetIncome"
"Less after-tax investment gains: $ttmAfterTaxInvestmentGains"
"Add after-tax impairments: $ttmAfterTaxImpairments"
"Normalized net-income proxy: $ttmNormalizedNetIncome"
"D&A: $ttmDA"
"Capex: $ttmCapex"
"Working-capital investment: $ttmWorkingCapitalInvestment"
"Net borrowing: $ttmNetBorrowing"
"Owner cash before business acquisitions: $ownerCashBeforeAcquisitions"
"Owner-cash margin before business acquisitions: $([math]::Round((Percent $ownerCashBeforeAcquisitions $ttmRevenue), 6))%"
"Business acquisitions, net of cash acquired: $ttmOtherReinvestmentAcquisitions"
"Owner cash after business acquisitions: $ownerCashAfterAcquisitions"
"Owner-cash margin after business acquisitions: $([math]::Round((Percent $ownerCashAfterAcquisitions $ttmRevenue), 6))%"

# 9M2026 capital deployment. Equity purchases are net of equity sales; buybacks use the
# economic amount acquired including September purchases settled in October.
$equityPurchases = [decimal]41771
$equitySales = [decimal]30572
$netEquityPurchases = $equityPurchases - $equitySales
$businessAcquisitions9M = [decimal]16205
$shareRepurchasesEconomic = [decimal]14400
$nonCapexDeployment = $netEquityPurchases + $businessAcquisitions9M + $shareRepurchasesEconomic
$netCashAndTreasuryBills = [decimal]352280

"`nNine-month 2026 deployment"
"Net equity purchases: $netEquityPurchases"
"Business acquisitions: $businessAcquisitions9M"
"Share repurchases: $shareRepurchasesEconomic"
"Total non-capex deployment: $nonCapexDeployment"
"Deployment / September 30 net cash and T-bills: $([math]::Round((Percent $nonCapexDeployment $netCashAndTreasuryBills), 6))%"

# Per-share effect of 2026 repurchases using point-in-time equivalent shares.
$aEquivalentShares2025 = [decimal]1438223
$classA2026 = [decimal]480476
$classB2026 = [decimal]1403805594
$aEquivalentShares2026 = $classA2026 + ($classB2026 / [decimal]1500)
$shareReduction = $aEquivalentShares2025 - $aEquivalentShares2026
"`nShare-count change"
"A-equivalent shares at 2025-12-31: $aEquivalentShares2025"
"A-equivalent shares at 2026-10-28: $aEquivalentShares2026"
"Reduction: $shareReduction"
"Reduction percentage: $([math]::Round((Percent $shareReduction $aEquivalentShares2025), 6))%"

# Sensitivities that size the capital-drag and risk-control mechanisms without forecasting them.
$onePercent = [decimal]0.01
$fivePercent = [decimal]0.05
$insuranceLossReserves = [decimal]152300
$cashYield100bpPretax = $netCashAndTreasuryBills * $onePercent
$reserveStrengthening5PctPretax = $insuranceLossReserves * $fivePercent
"`nMechanism sensitivities"
"100 bp pretax earnings on September cash/T-bills: $cashYield100bpPretax"
"100 bp pretax cash-yield sensitivity / TTM revenue: $([math]::Round((Percent $cashYield100bpPretax $ttmRevenue), 6))%"
"5% strengthening of insurance loss reserves: $reserveStrengthening5PctPretax"
"5% reserve strengthening / TTM revenue: $([math]::Round((Percent $reserveStrengthening5PctPretax $ttmRevenue), 6))% pretax"

# Acquisition and infrastructure observations.
$oxyChemRevenue2026NineMonths = [decimal]3900
$oxyChemPretax2026NineMonths = [decimal]192
$oxyChemRevenue2025 = [decimal]4368
$oxyChemPretax2025 = [decimal]495
$oxyChemRevenue2023 = [decimal]5101
$oxyChemPretax2023 = [decimal]1767
$tmhcPurchaseEquityValue = [decimal]6800
$tmhcNetIncomeAttributable2025 = [decimal]782.588
$bnsfRevenue2026NineMonths = [decimal]19391
$bnsfExpense2026NineMonths = [decimal]12591
$bnsfRevenue2025NineMonths = [decimal]17390
$bnsfExpense2025NineMonths = [decimal]11409
$bnsfRegulatoryReturn2025 = [decimal]10.91
$railCostOfCapital2025 = [decimal]9.79

"`nSelected operating observations"
"OxyChem 9M2026 pretax margin: $([math]::Round((Percent $oxyChemPretax2026NineMonths $oxyChemRevenue2026NineMonths), 6))%"
"OxyChem 2025 pretax margin: $([math]::Round((Percent $oxyChemPretax2025 $oxyChemRevenue2025), 6))%"
"OxyChem 2023 pretax margin: $([math]::Round((Percent $oxyChemPretax2023 $oxyChemRevenue2023), 6))%"
"TMHC purchase equity value / 2025 net income attributable: $([math]::Round(($tmhcPurchaseEquityValue / $tmhcNetIncomeAttributable2025), 6))x"
"BNSF 9M2026 operating ratio: $([math]::Round((Percent $bnsfExpense2026NineMonths $bnsfRevenue2026NineMonths), 6))%"
"BNSF 9M2025 operating ratio: $([math]::Round((Percent $bnsfExpense2025NineMonths $bnsfRevenue2025NineMonths), 6))%"
"BNSF 2025 regulatory-return spread over rail cost of capital: $([math]::Round(($bnsfRegulatoryReturn2025 - $railCostOfCapital2025), 6)) percentage points"

# Subjective probability judgments selected from primary evidence, not empirical frequencies.
$outcomes = @(
    [pscustomobject]@{ID='W1'; Name='Deployment engine'; Probability=[decimal]0.25},
    [pscustomobject]@{ID='W2'; Name='Disciplined continuity'; Probability=[decimal]0.50},
    [pscustomobject]@{ID='W3'; Name='Capital drag'; Probability=[decimal]0.18},
    [pscustomobject]@{ID='W4'; Name='Liability fracture'; Probability=[decimal]0.07}
)
$probabilitySum = [decimal]0
$outcomes | ForEach-Object { $probabilitySum += $_.Probability }
"`nOutcome probabilities"
$outcomes | Format-Table -AutoSize
"Probability sum: $probabilitySum"
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

"`nAll cross-checks passed."
