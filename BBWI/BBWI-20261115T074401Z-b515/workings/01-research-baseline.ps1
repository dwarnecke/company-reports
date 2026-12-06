# BBWI research-stage calculations
# All currency inputs are USD millions unless stated otherwise.
# Sources are the FY2025 10-K (year ended 2026-01-31), Q2 FY2026 10-Q
# (26 weeks ended 2026-08-01), FY2023 10-K, and Q2 FY2026 earnings release.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function Ttm([decimal]$fiscalYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fiscalYear + $currentYtd - $priorYtd
}

# Required known-result test.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
"Known test: 2 + 3 = $known"

# TTM bridge inputs.
$fy = [ordered]@{
    Revenue = [decimal]7291
    NetIncome = [decimal]649
    Depreciation = [decimal]254
    Capex = [decimal]237
    AccountsReceivableCashEffect = [decimal]25
    InventoryCashEffect = [decimal]37
    PayablesAccruedCashEffect = [decimal]111
}
$cytd = [ordered]@{
    Revenue = [decimal]2892
    NetIncome = [decimal]301
    Depreciation = [decimal]120
    Capex = [decimal]98
    AccountsReceivableCashEffect = [decimal]26
    InventoryCashEffect = [decimal]-185
    PayablesAccruedCashEffect = [decimal]191
}
$pytd = [ordered]@{
    Revenue = [decimal]2974
    NetIncome = [decimal]169
    Depreciation = [decimal]128
    Capex = [decimal]93
    AccountsReceivableCashEffect = [decimal]75
    InventoryCashEffect = [decimal]-241
    PayablesAccruedCashEffect = [decimal]157
}

$fyWcCashEffect = $fy.AccountsReceivableCashEffect + $fy.InventoryCashEffect + $fy.PayablesAccruedCashEffect
$cytdWcCashEffect = $cytd.AccountsReceivableCashEffect + $cytd.InventoryCashEffect + $cytd.PayablesAccruedCashEffect
$pytdWcCashEffect = $pytd.AccountsReceivableCashEffect + $pytd.InventoryCashEffect + $pytd.PayablesAccruedCashEffect

$ttm = [ordered]@{
    Revenue = Ttm $fy.Revenue $cytd.Revenue $pytd.Revenue
    NetIncome = Ttm $fy.NetIncome $cytd.NetIncome $pytd.NetIncome
    Depreciation = Ttm $fy.Depreciation $cytd.Depreciation $pytd.Depreciation
    Capex = Ttm $fy.Capex $cytd.Capex $pytd.Capex
    # Working-capital investment is the negative of the cash-flow-statement cash effect.
    # It includes A/R, inventory and A/P/accrued; it excludes income taxes and other
    # assets/liabilities because those are tax-related or may be noncurrent.
    WorkingCapitalInvestment = -(Ttm $fyWcCashEffect $cytdWcCashEffect $pytdWcCashEffect)
}

"`nTTM bridge (USD mm)"
"Line | FY2025 | H1 FY2026 | H1 FY2025 | TTM"
"Revenue | $($fy.Revenue) | $($cytd.Revenue) | $($pytd.Revenue) | $($ttm.Revenue)"
"Net income | $($fy.NetIncome) | $($cytd.NetIncome) | $($pytd.NetIncome) | $($ttm.NetIncome)"
"D&A | $($fy.Depreciation) | $($cytd.Depreciation) | $($pytd.Depreciation) | $($ttm.Depreciation)"
"Capex | $($fy.Capex) | $($cytd.Capex) | $($pytd.Capex) | $($ttm.Capex)"
"Working-capital cash effect | $fyWcCashEffect | $cytdWcCashEffect | $pytdWcCashEffect | $(Ttm $fyWcCashEffect $cytdWcCashEffect $pytdWcCashEffect)"
"Working-capital investment | $(-$fyWcCashEffect) | $(-$cytdWcCashEffect) | $(-$pytdWcCashEffect) | $($ttm.WorkingCapitalInvestment)"
"TTM reported owner-cash bridge before other reinvestment and net borrowing = $($ttm.NetIncome + $ttm.Depreciation - $ttm.Capex - $ttm.WorkingCapitalInvestment)"

# The filing classifies supplier-finance obligations in accounts payable and the
# related cash flows in operating activities. Outstanding supplier-finance balances
# rose from $90mm on 2025-08-02 to $208mm on 2026-08-01. Removing that financing
# increase gives a useful operating-WC sensitivity; it is not a GAAP restatement.
$supplierFinancePriorYtd = [decimal]90
$supplierFinanceCurrentYtd = [decimal]208
$supplierFinanceIncreaseTtm = $supplierFinanceCurrentYtd - $supplierFinancePriorYtd
$coreWcInvestmentSensitivity = $ttm.WorkingCapitalInvestment + $supplierFinanceIncreaseTtm
$coreOwnerCashBridgeSensitivity = $ttm.NetIncome + $ttm.Depreciation - $ttm.Capex - $coreWcInvestmentSensitivity
$ttmNetBorrowing = [decimal]-289 # no issuance; H1 FY2026 repayment, none in FY2025 or H1 FY2025
"Supplier-finance balance increase embedded in TTM AP = $supplierFinanceIncreaseTtm"
"Core WC investment sensitivity excluding supplier-finance increase = $coreWcInvestmentSensitivity"
"TTM owner-cash bridge sensitivity excluding supplier-finance increase = $coreOwnerCashBridgeSensitivity"
"TTM net borrowing = $ttmNetBorrowing"
"Reported TTM bridge after net borrowing, before normalization/other reinvestment = $($ttm.NetIncome + $ttm.Depreciation - $ttm.Capex - $ttm.WorkingCapitalInvestment + $ttmNetBorrowing)"
"Core-WC TTM bridge after net borrowing, before normalization/other reinvestment = $($coreOwnerCashBridgeSensitivity + $ttmNetBorrowing)"

# Five-year history. FY2021 values are continuing operations after the VS spin-off.
# FY2021 working-capital detail is not comparable because the filed cash flow statement
# includes discontinued Victoria's Secret cash flows; it is deliberately left blank.
$history = @(
    [pscustomobject]@{ Year='2021'; Revenue=[decimal]7882; OperatingIncome=[decimal]2009; NetIncome=[decimal]1075; DandA=[decimal]205; Capex=[decimal]205; WcInvestment=$null; Sbc=[decimal]31 },
    [pscustomobject]@{ Year='2022'; Revenue=[decimal]7560; OperatingIncome=[decimal]1376; NetIncome=[decimal]794; DandA=[decimal]221; Capex=[decimal]328; WcInvestment=[decimal]-55; Sbc=[decimal]38 },
    [pscustomobject]@{ Year='2023'; Revenue=[decimal]7429; OperatingIncome=[decimal]1285; NetIncome=[decimal]878; DandA=[decimal]269; Capex=[decimal]298; WcInvestment=[decimal]109; Sbc=[decimal]43 },
    [pscustomobject]@{ Year='2024'; Revenue=[decimal]7307; OperatingIncome=[decimal]1266; NetIncome=[decimal]798; DandA=[decimal]282; Capex=[decimal]226; WcInvestment=[decimal]58; Sbc=[decimal]40 },
    [pscustomobject]@{ Year='2025'; Revenue=[decimal]7291; OperatingIncome=[decimal]1126; NetIncome=[decimal]649; DandA=[decimal]254; Capex=[decimal]237; WcInvestment=[decimal]-173; Sbc=[decimal]31 }
)

"`nFive-year history and ratios"
"FY | Revenue | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue"
foreach ($h in $history) {
    $wcRatio = if ($null -eq $h.WcInvestment) { 'n/a' } else { ('{0:N2}%' -f (Pct $h.WcInvestment $h.Revenue)) }
    "$($h.Year) | $($h.Revenue) | $('{0:N2}%' -f (Pct $h.OperatingIncome $h.Revenue)) | $('{0:N2}%' -f (Pct $h.NetIncome $h.Revenue)) | $('{0:N2}%' -f (Pct $h.DandA $h.Revenue)) | $('{0:N2}%' -f (Pct $h.Capex $h.Revenue)) | $wcRatio | $('{0:N2}%' -f (Pct $h.Sbc $h.Revenue))"
}

# FY2025 supplier-finance sensitivity: the program balance rose from $7mm at
# 2025-02-01 to $115mm at 2026-01-31, inside accounts payable/operating cash flow.
$fy2025SupplierFinanceIncrease = [decimal]115 - [decimal]7
$fy2025CoreWcInvestmentSensitivity = [decimal]-173 + $fy2025SupplierFinanceIncrease
"FY2025 supplier-finance balance increase = $fy2025SupplierFinanceIncrease"
"FY2025 WC investment sensitivity excluding that increase = $fy2025CoreWcInvestmentSensitivity"

# Store productivity: store-channel sales includes BOPIS and excludes direct and international.
$storeSales2025 = [decimal]5582
$avgStores2025 = ([decimal]1895 + [decimal]1927) / [decimal]2
$storeSales2024 = [decimal]5534
$avgStores2024 = ([decimal]1850 + [decimal]1895) / [decimal]2
$salesPerStore2025 = $storeSales2025 / $avgStores2025
$salesPerStore2024 = $storeSales2024 / $avgStores2024
"`nStore productivity"
"FY2025 average stores = $avgStores2025; store-channel sales per average store = $('{0:N3}' -f $salesPerStore2025) mm"
"FY2024 average stores = $avgStores2024; store-channel sales per average store = $('{0:N3}' -f $salesPerStore2024) mm"
"Year-over-year change = $('{0:N2}%' -f ([decimal]100 * ($salesPerStore2025 / $salesPerStore2024 - [decimal]1)))"

# Balance sheet, subsequent known cash uses, debt maturities and diluted shares.
$cashAtAug1 = [decimal]794
$postBalanceDebtRedemptionCash = [decimal]253
$postBalanceDividendCash = [decimal]40
$operatingCashMinimum = [decimal]350 # judgment
$proFormaCashBeforeInterveningOperations = $cashAtAug1 - $postBalanceDebtRedemptionCash - $postBalanceDividendCash
$excessCash = [math]::Max([double]0, [double]($proFormaCashBeforeInterveningOperations - $operatingCashMinimum))
$eastonHeldForSale = [decimal]81
$eastonLongTermInvestment = [decimal]34
$eastonAssets = $eastonHeldForSale + $eastonLongTermInvestment
$separatelyValuedAssets = [decimal]$excessCash + $eastonAssets

$debtPrincipal = [ordered]@{
    '2028' = [decimal]444
    '2029' = [decimal]232 # $482mm original principal less $250mm redeemed after 2026-08-01
    '2030' = [decimal]844
    '2033' = [decimal]284
    '2035' = [decimal]802
    '2036' = [decimal]575
    '2037' = [decimal]201
}
$totalDebtPrincipal = [decimal]0
foreach ($v in $debtPrincipal.Values) { $totalDebtPrincipal += $v }

$coverShares = [decimal]201.645313
$dilutiveAwards = [decimal]1.0
$dilutedPointCount = $coverShares + $dilutiveAwards

"`nBalance sheet and shares"
"Cash at 2026-08-01 = $cashAtAug1"
"Less known post-balance-sheet note redemption = $postBalanceDebtRedemptionCash"
"Less declared September dividend = $postBalanceDividendCash"
"Pro forma cash before intervening operations = $proFormaCashBeforeInterveningOperations"
"Minimum operating cash judgment = $operatingCashMinimum"
"Excess cash judgment = $excessCash"
"Easton assets held for sale/investment carrying amount = $eastonAssets"
"Excess cash plus separately valued Easton carrying amount = $separatelyValuedAssets"
"Debt principal after subsequent redemption = $totalDebtPrincipal"
$debtMaturityText = [string]::Join(', ', @($debtPrincipal.GetEnumerator() | ForEach-Object { $_.Key + '=' + $_.Value }))
"Debt principal by maturity: $debtMaturityText"
"Cover shares at 2026-08-21 = $coverShares mm; plus $dilutiveAwards mm recent dilutive awards = $dilutedPointCount mm diluted point count"

# Current guidance calculations.
$guidanceRevenueLow = [decimal]7291 * ([decimal]1 - [decimal]0.04)
$guidanceRevenueHigh = [decimal]7291 * ([decimal]1 - [decimal]0.025)
"`nFY2026 guidance"
"Revenue range implied by -4.0% to -2.5% = $('{0:N1}' -f $guidanceRevenueLow) to $('{0:N1}' -f $guidanceRevenueHigh)"
"GAAP EPS = 3.13 to 3.33; adjusted EPS = 2.60 to 2.80; FCF approximately 650; capex approximately 240"

# Capital allocation totals for fiscal 2021-2025 plus H1 FY2026 known debt payment.
$buybacks = [decimal]1964 + [decimal]1312 + [decimal]148 + [decimal]401 + [decimal]401
$dividends = [decimal]120 + [decimal]186 + [decimal]182 + [decimal]177 + [decimal]167
$debtPayments = [decimal]1716 + [decimal]0 + [decimal]447 + [decimal]522 + [decimal]0 + [decimal]289 + [decimal]253
"`nCapital allocation"
"FY2021-FY2025 buybacks = $buybacks"
"FY2021-FY2025 dividends = $dividends"
"FY2021 through post-Q2 FY2026 known debt payments/redemptions = $debtPayments"

# Directional competitor economics. These businesses are not pure-play comparables:
# Ulta is a retailer, Coty's Prestige unit is a brand portfolio, and Newell's segment
# combines Yankee Candle with unrelated home/commercial products.
$ultaSales = [decimal]12393
$ultaOperatingIncome = [decimal]1533
$cotyPrestigeSales = [decimal]3820
$cotyPrestigeOperatingIncome = [decimal]580.6
$newellHomeSales = [decimal]3772
$newellHomeOperatingIncome = [decimal]-138
"`nDirectional competitor economics"
"Ulta FY2025 operating margin = $('{0:N2}%' -f (Pct $ultaOperatingIncome $ultaSales))"
"Coty Prestige FY2025 segment margin = $('{0:N2}%' -f (Pct $cotyPrestigeOperatingIncome $cotyPrestigeSales))"
"Newell Home & Commercial Solutions FY2025 segment margin = $('{0:N2}%' -f (Pct $newellHomeOperatingIncome $newellHomeSales))"
