# Tencent Music Entertainment Group (TME) research-stage derived checks
# Units: RMB millions except user counts, shares, and ratios.
# Sources and precise locators are documented in the research-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$known = ([decimal]12 * [decimal]3) / [decimal]4
if ($known -ne [decimal]9) { throw "Decimal arithmetic sanity check failed" }

function Pct([decimal]$n, [decimal]$d) {
    return [math]::Round([double](($n / $d) * [decimal]100), 2)
}

# Two-company online-music revenue proxy; not a total-market share.
[decimal]$tmeMusicRevenue2025 = 26726
[decimal]$neteaseMusicRevenue2025 = 5994.437
[decimal]$twoCompanyTotal = $tmeMusicRevenue2025 + $neteaseMusicRevenue2025

# Related-party concentration.
[decimal]$tmeRevenue2025 = 32902
[decimal]$tencentRelatedRevenue2025 = 324 + 501 + 75
[decimal]$tencentRelatedExpense2025 = 725 + 1399 + 1240 + 241
[decimal]$operatingCostBase2025 = (32902 - 14535) + 941 + 3916
[decimal]$tencentReceivable2025 = 2249
[decimal]$totalAccountsReceivable2025 = 3903

# June 30, 2026 balance-sheet checks.
[decimal]$liquidity = 23698 + 20401 + 123
[decimal]$minimumOperatingCashJudgment = 8000
[decimal]$upperBoundExcessLiquidity = $liquidity - $minimumOperatingCashJudgment
[decimal]$debt = 13139 + 3390
[decimal]$netCashBeforeOperatingMinimum = $liquidity - $debt
[decimal]$netExcessLiquidityAfterMinimumAndDebt = $liquidity - $minimumOperatingCashJudgment - $debt
[decimal]$nonCashInvestments = 19147 + 2691 + 1006

# Ximalaya purchase accounting and initial share issuance.
[decimal]$purchaseConsideration = 14000
[decimal]$goodwill = 9200
[decimal]$ximalayaSharesIssued = 153795303
[decimal]$preAcquisitionIssuedShares = 3147809000

"Known decimal test: 12 * 3 / 4 = $known"
"Two-company online-music revenue proxy"
"TME: $tmeMusicRevenue2025 / $twoCompanyTotal = $(Pct $tmeMusicRevenue2025 $twoCompanyTotal)%"
"NetEase Cloud Music: $neteaseMusicRevenue2025 / $twoCompanyTotal = $(Pct $neteaseMusicRevenue2025 $twoCompanyTotal)%"
""
"Related-party checks"
"Tencent-related revenue: $tencentRelatedRevenue2025 / $tmeRevenue2025 = $(Pct $tencentRelatedRevenue2025 $tmeRevenue2025)%"
"Tencent/associate expense: $tencentRelatedExpense2025 / $operatingCostBase2025 = $(Pct $tencentRelatedExpense2025 $operatingCostBase2025)%"
"Tencent receivable: $tencentReceivable2025 / $totalAccountsReceivable2025 = $(Pct $tencentReceivable2025 $totalAccountsReceivable2025)% (mainly user payments collected through Tencent channels)"
""
"June 30, 2026 balance-sheet checks"
"Liquidity: $liquidity"
"Upper-bound excess after RMB $minimumOperatingCashJudgment minimum: $upperBoundExcessLiquidity"
"Debt: $debt"
"Net cash before operating minimum: $netCashBeforeOperatingMinimum"
"Net excess after operating minimum and June debt: $netExcessLiquidityAfterMinimumAndDebt"
"Non-cash investments: $nonCashInvestments"
""
"Ximalaya checks"
"Goodwill / purchase consideration: $(Pct $goodwill $purchaseConsideration)%"
"Initial shares issued / pre-acquisition issued shares: $(Pct $ximalayaSharesIssued $preAcquisitionIssuedShares)%"
