# NTLA research-stage baseline calculations.
# Units are USD millions except shares (millions), per-share amounts, and ratios.
# Sources: Intellia Forms 10-K for 2021-2025 and Form 10-Q for 2026-09-30.

$ErrorActionPreference = 'Stop'

function D([string]$n) { return [decimal]::Parse($n, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { return [math]::Round([double](($n / $d) * (D '100')), 2) }

# Known arithmetic test required before relying on the model.
$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw 'Decimal arithmetic test failed.' }

# TTM = FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue = @((D '67.671'), (D '29.870'), (D '44.654'))
    NetIncome = @((D '-412.694'), (D '-330.350'), (D '-316.908'))
    DepreciationAmortization = @((D '9.767'), (D '6.207'), (D '7.387'))
    Capex = @((D '1.129'), (D '2.776'), (D '1.003'))
    StockCompensation = @((D '80.219'), (D '45.950'), (D '63.480'))
}

# Working-capital cash-flow effects: A/R + current prepaid/other current assets
# + A/P + accrued expenses + deferred revenue. A negative total is investment.
# Operating-lease and noncurrent-other-asset movements are excluded.
$wcEffects = [ordered]@{
    FY2025 = @((D '-0.951'), (D '-26.352'), (D '5.987'), (D '-5.271'), (D '-28.111'))
    YTD2026 = @((D '1.969'), (D '-11.188'), (D '-9.167'), (D '-3.093'), (D '-7.290'))
    YTD2025 = @((D '-2.533'), (D '-17.662'), (D '-0.972'), (D '-14.298'), (D '-14.131'))
}

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
}
$wcInvestmentFY2025 = -($wcEffects.FY2025 | Measure-Object -Sum).Sum
$wcInvestmentYTD2026 = -($wcEffects.YTD2026 | Measure-Object -Sum).Sum
$wcInvestmentYTD2025 = -($wcEffects.YTD2025 | Measure-Object -Sum).Sum
$wcInvestmentTTM = $wcInvestmentFY2025 + $wcInvestmentYTD2026 - $wcInvestmentYTD2025

# Five-year history.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=(D '33.053'); OperatingIncome=(D '-267.850'); NetIncome=(D '-267.892'); DA=(D '6.891'); Capex=(D '12.756'); WCInvestment=(D '23.265'); SBC=(D '47.009') },
    [pscustomobject]@{ Year=2022; Revenue=(D '52.121'); OperatingIncome=(D '-458.164'); NetIncome=(D '-474.186'); DA=(D '7.572'); Capex=(D '13.558'); WCInvestment=(D '56.021'); SBC=(D '91.400') },
    [pscustomobject]@{ Year=2023; Revenue=(D '36.275'); OperatingIncome=(D '-515.291'); NetIncome=(D '-481.192'); DA=(D '8.976'); Capex=(D '13.985'); WCInvestment=(D '54.088'); SBC=(D '134.050') },
    [pscustomobject]@{ Year=2024; Revenue=(D '57.877'); OperatingIncome=(D '-534.263'); NetIncome=(D '-519.021'); DA=(D '10.285'); Capex=(D '5.778'); WCInvestment=(D '-7.464'); SBC=(D '154.273') },
    [pscustomobject]@{ Year=2025; Revenue=(D '67.671'); OperatingIncome=(D '-440.990'); NetIncome=(D '-412.694'); DA=(D '9.767'); Capex=(D '1.129'); WCInvestment=$wcInvestmentFY2025; SBC=(D '80.219') }
)

# Balance sheet and share inputs at 2026-09-30 unless otherwise noted.
$cash = D '156.098'
$marketableCurrent = D '318.012'
$marketableNoncurrent = D '140.697'
$restrictedCash = D '15.404'
$nonmarketEquityInvestments = D '11.497'
$minimumOperatingLiquidity = D '200.000' # Analyst judgment, not company guidance.
$liquidUnrestricted = $cash + $marketableCurrent + $marketableNoncurrent
$excessLiquid = $liquidUnrestricted - $minimumOperatingLiquidity
$excessAssetsIncludingNonmarket = $excessLiquid + $nonmarketEquityInvestments

$debtPrincipal = D '75.000'
$debtCarryingValue = D '73.731'
$latestCoverShares = D '140.358512' # 2026-10-30.
$unvestedRSUs = D '6.298156'
$options = D '5.700490'
$fullyDilutedConservative = $latestCoverShares + $unvestedRSUs + $options
$shares2021YearEnd = D '74.486'
$shareGrowth = (($latestCoverShares / $shares2021YearEnd) - (D '1')) * (D '100')

# Raw owner-cash bridge. SBC is already expensed in net income and is not added back.
$netBorrowingTTM = D '75.000'
$rawOwnerCashTTM = $ttm.NetIncome + $ttm.DepreciationAmortization - $ttm.Capex - $wcInvestmentTTM + $netBorrowingTTM
$debtLenderFeesPaidTTM = D '1.242' # $75.000m principal less $73.758m proceeds reported net of lender fees.
$debtIssuanceCostsPaidTTM = D '0.301'
$identifiedDebtFinancingCashTTM = $debtLenderFeesPaidTTM + $debtIssuanceCostsPaidTTM
$winterStreetExitPaymentTTM = D '14.000'
$brooklineLeaseAmendmentPaidTTM = D '1.950'
$identifiedFacilityExitCashTTM = $winterStreetExitPaymentTTM + $brooklineLeaseAmendmentPaidTTM
$identifiedOtherCashTTM = $identifiedDebtFinancingCashTTM + $identifiedFacilityExitCashTTM
$rawOwnerCashAfterIdentifiedOutflowTTM = $rawOwnerCashTTM - $identifiedOtherCashTTM
$ttmCFO = (D '-394.736') + (D '-285.889') - (D '-325.451')

"Known test: 2 + 3 = $known"
""
"TTM baseline (FY2025 + 9M2026 - 9M2025), USDm"
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    "{0}: {1} + {2} - {3} = {4}" -f $line,$v[0],$v[1],$v[2],$ttm[$line]
}
"WorkingCapitalInvestment: {0} + {1} - {2} = {3}" -f $wcInvestmentFY2025,$wcInvestmentYTD2026,$wcInvestmentYTD2025,$wcInvestmentTTM
"TTM CFO cross-check: -394.736 + -285.889 - (-325.451) = $ttmCFO"
"Mechanical owner cash before identified other outflow: {0} + {1} - {2} - {3} + {4} = {5}" -f $ttm.NetIncome,$ttm.DepreciationAmortization,$ttm.Capex,$wcInvestmentTTM,$netBorrowingTTM,$rawOwnerCashTTM
"Identified debt financing cash: $debtLenderFeesPaidTTM + $debtIssuanceCostsPaidTTM = $identifiedDebtFinancingCashTTM"
"Identified one-time facility exit cash: $winterStreetExitPaymentTTM + $brooklineLeaseAmendmentPaidTTM = $identifiedFacilityExitCashTTM"
"Total identified other cash outflow: $identifiedOtherCashTTM"
"Raw owner cash after identified other outflows: $rawOwnerCashAfterIdentifiedOutflowTTM"
""
"Five-year ratios"
"Year | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue"
foreach ($h in $history) {
    "{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}%" -f $h.Year,(Pct $h.OperatingIncome $h.Revenue),(Pct $h.NetIncome $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue)
}
""
"Liquidity and shares"
"Unrestricted cash + marketable securities: $liquidUnrestricted"
"Less minimum operating liquidity judgment: $minimumOperatingLiquidity"
"Excess liquid assets: $excessLiquid"
"Nonmarket equity investments at carrying value: $nonmarketEquityInvestments"
"Total excess assets incl. nonmarket investments: $excessAssetsIncludingNonmarket"
"Restricted cash excluded: $restrictedCash"
"Debt principal / carrying value: $debtPrincipal / $debtCarryingValue"
"Conservative diluted shares: $latestCoverShares + $unvestedRSUs + $options = $fullyDilutedConservative"
"Share-count growth since 2021 year-end: $([math]::Round([double]$shareGrowth,2))%"
