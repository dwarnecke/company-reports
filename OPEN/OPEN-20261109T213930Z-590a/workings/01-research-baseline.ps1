# Opendoor Technologies Inc. (OPEN) research-stage calculations
# All monetary inputs are USD millions except per-home amounts and where noted.
# Primary inputs: FY2025 Form 10-K, FY2023 Form 10-K, and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic smoke test.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return ([decimal]100 * $Numerator / $Denominator)
}

function Fmt([decimal]$Value, [int]$Places = 1) {
    return $Value.ToString("N$Places")
}

# Baseline TTM inputs, FY2025 + 9M26 - 9M25.
$baseline = [ordered]@{
    Revenue = @([decimal]4371, [decimal]2625, [decimal]3635)
    NetIncome = @([decimal]-1300, [decimal]-553, [decimal]-204)
    DA = @([decimal]44, [decimal]24, [decimal]33)
    Capex = @([decimal]12, [decimal]13, [decimal]9)
    SBC = @([decimal]159, [decimal]347, [decimal]54)
}

# Working-capital cash contribution is the sum of cash-flow-statement changes in:
# mortgage loans held for sale (originations plus collections), escrow receivable,
# real estate inventory, other operating assets, accounts payable/accruals,
# interest payable, and lease liabilities. Investment is the negative of contribution.
$wcCashContributionFy25 = [decimal]0 + 2 + 1172 - 9 - 7 - 2 - 1
$wcCashContribution9m26 = [decimal]-24 + 23 - 10 - 1703 + 38 - 26 + 5 - 1
$wcCashContribution9m25 = [decimal]0 - 3 + 1054 - 15 + 4 + 6 - 1
$wcInvestmentFy25 = -$wcCashContributionFy25
$wcInvestment9m26 = -$wcCashContribution9m26
$wcInvestment9m25 = -$wcCashContribution9m25
$wcInvestmentTtm = Ttm $wcInvestmentFy25 $wcInvestment9m26 $wcInvestment9m25

# Net borrowing includes debt proceeds less principal repayments only.
$netBorrowingFy25 = [decimal]75 - 1176 + 684 - 1489
$netBorrowing9m26 = [decimal]650 - 135 + 1766 - 526
$netBorrowing9m25 = [decimal]75 + 684 - 1268
$netBorrowingTtm = Ttm $netBorrowingFy25 $netBorrowing9m26 $netBorrowing9m25

$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $values = $baseline[$line]
    $ttm[$line] = Ttm $values[0] $values[1] $values[2]
}

# Other identified reinvestment: cash paid for the Doma subsidiaries acquired in July 2026.
$otherReinvestmentTtm = [decimal]10
$ownerCashTtm = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $wcInvestmentTtm - $otherReinvestmentTtm + $netBorrowingTtm

# Five-year history. Working-capital investment uses the same cash-flow definition above.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]8021; GrossProfit=[decimal]730; NetIncome=[decimal]-662; DA=[decimal]47; Capex=[decimal]33; WCInvestment=[decimal]5723; SBC=[decimal]536; Contribution=[decimal]525; HomesSold=[decimal]21725; EndingInventory=[decimal]6096},
    [pscustomobject]@{Year=2022; Revenue=[decimal]15567; GrossProfit=[decimal]667; NetIncome=[decimal]-1353; DA=[decimal]83; Capex=[decimal]37; WCInvestment=[decimal]-966; SBC=[decimal]171; Contribution=[decimal]525; HomesSold=[decimal]39183; EndingInventory=[decimal]4460},
    [pscustomobject]@{Year=2023; Revenue=[decimal]6946; GrossProfit=[decimal]487; NetIncome=[decimal]-275; DA=[decimal]65; Capex=[decimal]37; WCInvestment=[decimal]-2558; SBC=[decimal]126; Contribution=[decimal]-258; HomesSold=[decimal]18708; EndingInventory=[decimal]1775},
    [pscustomobject]@{Year=2024; Revenue=[decimal]5153; GrossProfit=[decimal]433; NetIncome=[decimal]-392; DA=[decimal]48; Capex=[decimal]25; WCInvestment=[decimal]429; SBC=[decimal]114; Contribution=[decimal]242; HomesSold=[decimal]13593; EndingInventory=[decimal]2159},
    [pscustomobject]@{Year=2025; Revenue=[decimal]4371; GrossProfit=[decimal]350; NetIncome=[decimal]-1300; DA=[decimal]44; Capex=[decimal]12; WCInvestment=[decimal]-1155; SBC=[decimal]159; Contribution=[decimal]150; HomesSold=[decimal]11791; EndingInventory=[decimal]925}
)

# Unit-economics and balance-sheet inputs.
$q3Revenue = [decimal]1022
$q3GrossProfit = [decimal]38
$q3Contribution = [decimal]34
$q3HomesSold = [decimal]2728
$q3EndingInventory = [decimal]2568
$q3EndingHomes = [decimal]7596

$cash = [decimal]910
$minimumOperatingCash = [decimal]500 # Judgment; includes operating buffer and inventory-equity needs.
$excessCash = $cash - $minimumOperatingCash
$mainstayInvestment = [decimal]48
$excessAssets = $excessCash + $mainstayInvestment

$coverShares = [decimal]930.238919 # Millions, October 29, 2026.
$serviceRsus = [decimal]27.591
$options = [decimal]2.823
$espp = [decimal]1.124
$baseDilutedShares = $coverShares + $serviceRsus + $options + $espp
$marketRsus = [decimal]107.602
$warrants = [decimal]99.587
$convertibleShares = [decimal]163.324

# Cross-checks used in the research narrative.
$fiveYearCumulativeLoss = -($history | Measure-Object -Property NetIncome -Sum).Sum
$q4Revenue2025 = [decimal]736
$q4RevenueGrowthFloor = [decimal]0.40
$q4RevenueFloor = $q4Revenue2025 * ([decimal]1 + $q4RevenueGrowthFloor)
$openQ3Purchases = [decimal]4865
$offerpadQ3Purchases = [decimal]605
$purchaseScaleMultiple = $openQ3Purchases / $offerpadQ3Purchases

# TTM items whose normalization must be considered explicitly later.
$ttmDebtExtinguishmentLoss = [decimal]924 + 1 + 9 # prior 9M25 was a gain, so removing it adds to TTM loss.
$ttmInventoryValuationAdjustment = [decimal]57 + 76 - 48
$ttmRestructuring = [decimal]10 + 3 - 10
$ttmMarketRsuExpense = [decimal]103 + 301 - 14
$ttmCeoMakeWhole = [decimal]5 + 9

Write-Output 'DECIMAL TEST'
Write-Output "2 + 3 = $known"
Write-Output ''
Write-Output 'BASELINE TTM (USD millions)'
Write-Output 'Line | FY2025 | 9M26 | 9M25 | TTM'
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $line, $v[0], $v[1], $v[2], $ttm[$line])
}
Write-Output ("Working-capital investment | {0} | {1} | {2} | {3}" -f $wcInvestmentFy25, $wcInvestment9m26, $wcInvestment9m25, $wcInvestmentTtm)
Write-Output ("Net borrowing | {0} | {1} | {2} | {3}" -f $netBorrowingFy25, $netBorrowing9m26, $netBorrowing9m25, $netBorrowingTtm)
Write-Output ''
Write-Output 'OWNER CASH BRIDGE, UNNORMALIZED TTM (USD millions)'
Write-Output ("Net income {0} + D&A {1} - capex {2} - WC investment {3} - other reinvestment {4} + net borrowing {5} = {6}" -f $ttm.NetIncome, $ttm.DA, $ttm.Capex, $wcInvestmentTtm, $otherReinvestmentTtm, $netBorrowingTtm, $ownerCashTtm)
Write-Output ("SBC already expensed in net income and not added back: {0}" -f $ttm.SBC)
Write-Output ''
Write-Output 'FIVE-YEAR RATIOS'
Write-Output 'Year | Gross margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue | Contribution margin | Revenue/home ($000) | Contribution/home ($000)'
foreach ($h in $history) {
    $revenuePerHome = ([decimal]1000 * $h.Revenue / $h.HomesSold)
    $contributionPerHome = ([decimal]1000 * $h.Contribution / $h.HomesSold)
    Write-Output ("{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}% | {7}% | {8} | {9}" -f $h.Year, (Fmt (Pct $h.GrossProfit $h.Revenue)), (Fmt (Pct $h.NetIncome $h.Revenue)), (Fmt (Pct $h.DA $h.Revenue)), (Fmt (Pct $h.Capex $h.Revenue)), (Fmt (Pct $h.WCInvestment $h.Revenue)), (Fmt (Pct $h.SBC $h.Revenue)), (Fmt (Pct $h.Contribution $h.Revenue)), (Fmt $revenuePerHome), (Fmt $contributionPerHome))
}
Write-Output ''
Write-Output 'Q3 2026 UNIT ECONOMICS'
Write-Output ("Revenue/home sold = `${0}k" -f (Fmt ([decimal]1000 * $q3Revenue / $q3HomesSold)))
Write-Output ("Gross profit/home sold = `${0}k" -f (Fmt ([decimal]1000 * $q3GrossProfit / $q3HomesSold)))
Write-Output ("Contribution/home sold = `${0}k" -f (Fmt ([decimal]1000 * $q3Contribution / $q3HomesSold)))
Write-Output ("Ending inventory/home = `${0}k" -f (Fmt ([decimal]1000 * $q3EndingInventory / $q3EndingHomes)))
Write-Output ''
Write-Output 'BALANCE SHEET AND SHARES'
Write-Output ("Excess cash = cash {0} - minimum operating cash judgment {1} = {2}" -f $cash, $minimumOperatingCash, $excessCash)
Write-Output ("Potential excess assets = excess cash {0} + Mainstay retained interest {1} = {2}" -f $excessCash, $mainstayInvestment, $excessAssets)
Write-Output ("Base diluted shares = cover {0} + service RSUs {1} + options {2} + ESPP {3} = {4} million" -f $coverShares, $serviceRsus, $options, $espp, $baseDilutedShares)
Write-Output ("Outcome-specific potential shares excluded from base: market RSUs {0}; warrants {1}; convertible shares {2} million" -f $marketRsus, $warrants, $convertibleShares)
Write-Output ''
Write-Output 'RESEARCH CROSS-CHECKS'
Write-Output ("Five-year cumulative GAAP net loss (2021-2025) = {0}" -f $fiveYearCumulativeLoss)
Write-Output ("Q4 2026 revenue floor from 40% growth on Q4 2025 revenue {0} = {1}" -f $q4Revenue2025, $q4RevenueFloor)
Write-Output ("Q3 2026 purchases versus Offerpad = {0} / {1} = {2}x" -f $openQ3Purchases, $offerpadQ3Purchases, (Fmt $purchaseScaleMultiple 2))
Write-Output ''
Write-Output 'TTM NORMALIZATION FLAGS (USD millions)'
Write-Output ("Debt-extinguishment loss {0}; inventory valuation adjustment {1}; restructuring {2}; market-RSU SBC {3}; CEO make-whole {4}; Doma acquisition cash {5}" -f $ttmDebtExtinguishmentLoss, $ttmInventoryValuationAdjustment, $ttmRestructuring, $ttmMarketRsuExpense, $ttmCeoMakeWhole, $otherReinvestmentTtm)
