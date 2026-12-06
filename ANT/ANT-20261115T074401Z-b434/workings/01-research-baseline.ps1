# Anthropic (proposed Nasdaq: ANT) research-stage baseline calculations
# All monetary inputs are USD millions unless otherwise stated.
# Source: Anthropic, PBC Form S-1/A No. 2 filed 2026-11-10,
# consolidated statements of operations and cash flows, pp. F-7 to F-14.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Test decimal arithmetic before the material calculations.
$test = [decimal]1 + ([decimal]2 / [decimal]4)
if ($test -ne [decimal]1.5) { throw "Decimal arithmetic test failed" }
Write-Output ("Decimal test: 1 + 2 / 4 = {0}" -f $test)

# Fiscal-year and nine-month bridge inputs.
$periods = [ordered]@{
    FY2023 = [ordered]@{ Revenue=41; CostOfRevenue=26; NetIncome=-1531; DA=3; Capex=2; SBC=29; OperatingIncome=-551; ComputeExpense=433; WC_CashEffect=-1173 }
    FY2024 = [ordered]@{ Revenue=386; CostOfRevenue=752; NetIncome=-8309; DA=21; Capex=15; SBC=192; OperatingIncome=-2980; ComputeExpense=2522; WC_CashEffect=-3037 }
    FY2025 = [ordered]@{ Revenue=4585; CostOfRevenue=2773; NetIncome=-41965; DA=40; Capex=131; SBC=1158; OperatingIncome=-8060; ComputeExpense=7326; WC_CashEffect=3270 }
    YTD2025 = [ordered]@{ Revenue=2545; CostOfRevenue=1796; NetIncome=-25107; DA=24; Capex=111; SBC=584; OperatingIncome=-5224; ComputeExpense=4381; WC_CashEffect=2364 }
    YTD2026 = [ordered]@{ Revenue=33242; CostOfRevenue=4812; NetIncome=-104039; DA=250; Capex=925; SBC=3255; OperatingIncome=-1260; ComputeExpense=18808; WC_CashEffect=427 }
}

# WC_CashEffect is the cash-flow statement sum of changes in A/R, prepaids and
# other operating assets, A/P and other operating liabilities, lease liabilities,
# and deferred revenue. Positive means a source of cash. WC investment is its negative.
$wcDetail = [ordered]@{
    FY2023 = [ordered]@{ AR=-10; Prepaids=-1253; AP_OtherLiabilities=84; LeaseLiabilities=-1; DeferredRevenue=7 }
    FY2024 = [ordered]@{ AR=-90; Prepaids=-3190; AP_OtherLiabilities=222; LeaseLiabilities=0; DeferredRevenue=21 }
    FY2025 = [ordered]@{ AR=-834; Prepaids=1771; AP_OtherLiabilities=2079; LeaseLiabilities=13; DeferredRevenue=241 }
    YTD2025 = [ordered]@{ AR=-500; Prepaids=779; AP_OtherLiabilities=1867; LeaseLiabilities=24; DeferredRevenue=194 }
    YTD2026 = [ordered]@{ AR=-7076; Prepaids=1435; AP_OtherLiabilities=4377; LeaseLiabilities=-11; DeferredRevenue=1702 }
}

foreach ($name in $wcDetail.Keys) {
    [decimal]$sum = 0
    foreach ($value in $wcDetail[$name].Values) { $sum += [decimal]$value }
    if ($sum -ne [decimal]$periods[$name].WC_CashEffect) {
        throw "Working-capital cash-effect check failed for $name"
    }
}

function TTM([string]$line) {
    return [decimal]$periods.FY2025[$line] + [decimal]$periods.YTD2026[$line] - [decimal]$periods.YTD2025[$line]
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','CostOfRevenue','NetIncome','DA','Capex','SBC','OperatingIncome','ComputeExpense','WC_CashEffect')) {
    $ttm[$line] = TTM $line
}
$ttm['WC_Investment'] = -$ttm.WC_CashEffect

Write-Output ""
Write-Output "TTM bridge (FY2025 + 9M2026 - 9M2025):"
foreach ($line in @('Revenue','CostOfRevenue','NetIncome','DA','Capex','OperatingIncome','ComputeExpense','SBC')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line,
        $periods.FY2025[$line], $periods.YTD2026[$line], $periods.YTD2025[$line], $ttm[$line])
}
Write-Output ("WC cash effect: {0} + {1} - {2} = {3}; therefore WC investment = {4}" -f
    $periods.FY2025.WC_CashEffect, $periods.YTD2026.WC_CashEffect,
    $periods.YTD2025.WC_CashEffect, $ttm.WC_CashEffect, $ttm.WC_Investment)

Write-Output ""
Write-Output "Historical ratios (% of revenue; derived):"
foreach ($name in @('FY2023','FY2024','FY2025')) {
    $p = $periods[$name]
    [decimal]$rev = $p.Revenue
    $grossMargin = [decimal]100 * ($rev - [decimal]$p.CostOfRevenue) / $rev
    $opMargin = [decimal]100 * [decimal]$p.OperatingIncome / $rev
    $netMargin = [decimal]100 * [decimal]$p.NetIncome / $rev
    $capexRatio = [decimal]100 * [decimal]$p.Capex / $rev
    $daRatio = [decimal]100 * [decimal]$p.DA / $rev
    $wcInvestmentRatio = [decimal]100 * -[decimal]$p.WC_CashEffect / $rev
    $sbcRatio = [decimal]100 * [decimal]$p.SBC / $rev
    Write-Output ("{0}: gross margin={1:N2}; op margin={2:N2}; net margin={3:N2}; capex={4:N2}; D&A={5:N2}; WC investment={6:N2}; SBC={7:N2}" -f
        $name,$grossMargin,$opMargin,$netMargin,$capexRatio,$daRatio,$wcInvestmentRatio,$sbcRatio)
}
[decimal]$ttmRevenue = $ttm.Revenue
Write-Output ("TTM: gross margin={0:N2}; op margin={1:N2}; net margin={2:N2}; capex={3:N2}; D&A={4:N2}; WC investment={5:N2}; SBC={6:N2}" -f
    ([decimal]100*($ttmRevenue-$ttm.CostOfRevenue)/$ttmRevenue),
    ([decimal]100*$ttm.OperatingIncome/$ttmRevenue),
    ([decimal]100*$ttm.NetIncome/$ttmRevenue),
    ([decimal]100*$ttm.Capex/$ttmRevenue),
    ([decimal]100*$ttm.DA/$ttmRevenue),
    ([decimal]100*$ttm.WC_Investment/$ttmRevenue),
    ([decimal]100*$ttm.SBC/$ttmRevenue))

# Other identified reinvestment: cash prepayments for leased assets/equipment.
[decimal]$prepayLeasedAssetsTTM = [decimal]54 + [decimal]1955 - [decimal]51
Write-Output ""
Write-Output ("Other reinvestment, TTM prepayments for leased assets/equipment: 54 + 1,955 - 51 = {0}" -f $prepayLeasedAssetsTTM)

# The cash-capex baseline above is purchases of PP&E. In 9M2026 Anthropic also
# obtained equipment through finance leases and accrued PP&E not yet paid.
# These are shown separately so a later owner-cash-flow model can pair the
# financed capex with the corresponding net borrowing and avoid double counting.
[decimal]$financeLeaseAssetsTTM = [decimal]0 + [decimal]1759 - [decimal]0
[decimal]$ppEAccrualIncreaseTTM = [decimal]10 + [decimal]345 - [decimal]2
[decimal]$expandedCapitalInvestmentTTM = $ttm.Capex + $financeLeaseAssetsTTM + $ppEAccrualIncreaseTTM
[decimal]$financeLeaseNetBorrowingTTM = [decimal]1759 - [decimal]88
Write-Output ("Expanded TTM capital investment: cash capex {0} + finance-lease assets {1} + increase in unpaid PP&E {2} = {3}" -f
    $ttm.Capex,$financeLeaseAssetsTTM,$ppEAccrualIncreaseTTM,$expandedCapitalInvestmentTTM)
Write-Output ("TTM finance-lease net borrowing: new finance-lease assets/liability 1,759 - principal payments 88 = {0}" -f $financeLeaseNetBorrowingTTM)

# Non-operating and unusual items in the TTM net-loss bridge.
[decimal]$fairValueExpenseTTM = [decimal]34308 + [decimal]94324 - [decimal]20107
[decimal]$partnerFinancingMarkTTM = [decimal]0 + [decimal]10277 - [decimal]0
[decimal]$bartzSettlementTTM = [decimal]1500 + [decimal]0 - [decimal]1500
[decimal]$donationsTTM = [decimal]541 + [decimal]2086 - [decimal]0
Write-Output ""
Write-Output ("TTM fair-value expense: 34,308 + 94,324 - 20,107 = {0}" -f $fairValueExpenseTTM)
Write-Output ("TTM partner-financing mark-to-market expense: 0 + 10,277 - 0 = {0}" -f $partnerFinancingMarkTTM)
Write-Output ("TTM Bartz settlement expense: 1,500 + 0 - 1,500 = {0}" -f $bartzSettlementTTM)
Write-Output ("TTM noncash charitable/donation-matching expense: 541 + 2,086 - 0 = {0}" -f $donationsTTM)

# Balance-sheet excess assets at 2026-09-30. Restricted cash is excluded.
[decimal]$cash = 95562
[decimal]$shortTermInvestments = 36283
[decimal]$minimumOperatingCash = 70700  # Research-stage judgment: next-12-month contractual obligations.
[decimal]$excessCashAndInvestments = $cash + $shortTermInvestments - $minimumOperatingCash
Write-Output ""
Write-Output ("Excess cash/investments judgment: {0} + {1} - {2} minimum = {3}" -f
    $cash,$shortTermInvestments,$minimumOperatingCash,$excessCashAndInvestments)

# Conditional post-offering diluted economic shares from the prospectus p. 24
# dilution schedule. Class T and Class F each have one share but no economic rights.
[decimal]$classA = 7430143944
[decimal]$classN = 7804580273
[decimal]$optionIncrement = 1704567865
[decimal]$rsus = 1073701297
[decimal]$dilutedEconomicShares = $classA + $classN + $optionIncrement + $rsus
Write-Output ("Conditional post-offering diluted economic shares: {0} + {1} + {2} + {3} = {4}" -f
    $classA,$classN,$optionIncrement,$rsus,$dilutedEconomicShares)

# Unit-economics indicators disclosed or derivable from the filing.
[decimal]$revenuePerComputeDollarTTM = $ttmRevenue / [decimal]$ttm.ComputeExpense
[decimal]$enterpriseCohortRevenue = 26100
[decimal]$enterpriseCohortCustomers = 11900
[decimal]$otherCustomerRevenue = $ttmRevenue - $enterpriseCohortRevenue
[decimal]$otherCustomers = 40000000
Write-Output ""
Write-Output ("TTM revenue / compute expense: {0} / {1} = {2:N3}x" -f $ttmRevenue,$ttm.ComputeExpense,$revenuePerComputeDollarTTM)
Write-Output ('>$100k cohort average TTM revenue: {0}m / {1} = ${2:N3}m per customer (skewed average)' -f
    $enterpriseCohortRevenue,$enterpriseCohortCustomers,($enterpriseCohortRevenue/$enterpriseCohortCustomers))
Write-Output ('Sub-$100k cohort average TTM revenue: ({0}m - {1}m) / {2} = ${3:N2} per customer' -f
    $ttmRevenue,$enterpriseCohortRevenue,$otherCustomers,([decimal]1000000*$otherCustomerRevenue/$otherCustomers))

# Competitor context: Alphabet's Google Cloud segment is broader than Gemini,
# so this is not model economics; it only shows the funding/economic scale of a rival.
[decimal]$googleCloud9MRevenue = 75505
[decimal]$googleCloud9MOperatingIncome = 26533
Write-Output ("Google Cloud 9M2026 operating margin: {0} / {1} = {2:N2}%" -f
    $googleCloud9MOperatingIncome,$googleCloud9MRevenue,([decimal]100*$googleCloud9MOperatingIncome/$googleCloud9MRevenue))
