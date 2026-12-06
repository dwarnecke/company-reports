$ErrorActionPreference = 'Stop'

# ServiceNow (NYSE: NOW) Stage 01 research calculations.
# All dollar inputs are USD millions; share inputs are millions of post-split shares.
# Primary-source inputs: 2025 Form 10-K, 2024 Form 10-K, 2022 Form 10-K,
# and Form 10-Q for the nine months ended September 30, 2026.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function Show-Pct([decimal]$Value) {
    return ('{0:N2}%' -f $Value)
}

# A small known-value decimal arithmetic test required by the analytical policy.
$decimalTest = [decimal]1 / [decimal]3
Write-Output ('Decimal test 1 / 3 = {0}' -f $decimalTest)

$history = @(
    [pscustomobject]@{ Year = 2021; Revenue = [decimal]5896; SubscriptionRevenue = [decimal]5573; SubscriptionCost = [decimal]1022; GrossProfit = [decimal]4543; OperatingIncome = [decimal]257; NetIncome = [decimal]230; DA = [decimal]472; DeferredCommissionAmortization = [decimal]294; Capex = [decimal]392; SBC = [decimal]1131; AR = [decimal]-401; DeferredCommissions = [decimal]-565; PrepaidsOtherAssets = [decimal]-93; AP = [decimal]55; DeferredRevenue = [decimal]960; AccruedLiabilities = [decimal]102 }
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]7245; SubscriptionRevenue = [decimal]6891; SubscriptionCost = [decimal]1187; GrossProfit = [decimal]5672; OperatingIncome = [decimal]355; NetIncome = [decimal]325; DA = [decimal]433; DeferredCommissionAmortization = [decimal]358; Capex = [decimal]550; SBC = [decimal]1401; AR = [decimal]-340; DeferredCommissions = [decimal]-566; PrepaidsOtherAssets = [decimal]-39; AP = [decimal]172; DeferredRevenue = [decimal]904; AccruedLiabilities = [decimal]43 }
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]8971; SubscriptionRevenue = [decimal]8680; SubscriptionCost = [decimal]1606; GrossProfit = [decimal]7050; OperatingIncome = [decimal]762; NetIncome = [decimal]1731; DA = [decimal]562; DeferredCommissionAmortization = [decimal]459; Capex = [decimal]694; SBC = [decimal]1604; AR = [decimal]-300; DeferredCommissions = [decimal]-717; PrepaidsOtherAssets = [decimal]-203; AP = [decimal]-142; DeferredRevenue = [decimal]1085; AccruedLiabilities = [decimal]176 }
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]10984; SubscriptionRevenue = [decimal]10646; SubscriptionCost = [decimal]1942; GrossProfit = [decimal]8697; OperatingIncome = [decimal]1364; NetIncome = [decimal]1425; DA = [decimal]564; DeferredCommissionAmortization = [decimal]550; Capex = [decimal]852; SBC = [decimal]1746; AR = [decimal]-254; DeferredCommissions = [decimal]-713; PrepaidsOtherAssets = [decimal]-332; AP = [decimal]-52; DeferredRevenue = [decimal]1179; AccruedLiabilities = [decimal]107 }
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]13278; SubscriptionRevenue = [decimal]12883; SubscriptionCost = [decimal]2569; GrossProfit = [decimal]10295; OperatingIncome = [decimal]1824; NetIncome = [decimal]1748; DA = [decimal]738; DeferredCommissionAmortization = [decimal]621; Capex = [decimal]868; SBC = [decimal]1955; AR = [decimal]-312; DeferredCommissions = [decimal]-758; PrepaidsOtherAssets = [decimal]-384; AP = [decimal]55; DeferredRevenue = [decimal]1179; AccruedLiabilities = [decimal]249 }
)

Write-Output "`nFive-year history and derived ratios"
foreach ($row in $history) {
    # The cash-flow statement separately adds back amortization of deferred commissions
    # and reports gross commission capitalization in the change line. Add the amortization
    # to obtain the net change in that working-capital asset and avoid double-counting the
    # commission expense already in net income.
    $workingCapitalCashEffect = $row.AR + $row.DeferredCommissions + $row.DeferredCommissionAmortization + $row.PrepaidsOtherAssets + $row.AP + $row.DeferredRevenue + $row.AccruedLiabilities
    $workingCapitalInvestment = -$workingCapitalCashEffect
    [pscustomobject]@{
        Year = $row.Year
        Revenue = $row.Revenue
        SubscriptionGrossMargin = Show-Pct (Pct ($row.SubscriptionRevenue - $row.SubscriptionCost) $row.SubscriptionRevenue)
        ConsolidatedGrossMargin = Show-Pct (Pct $row.GrossProfit $row.Revenue)
        OperatingMargin = Show-Pct (Pct $row.OperatingIncome $row.Revenue)
        NetMargin = Show-Pct (Pct $row.NetIncome $row.Revenue)
        DA_to_Revenue = Show-Pct (Pct $row.DA $row.Revenue)
        Capex_to_Revenue = Show-Pct (Pct $row.Capex $row.Revenue)
        WC_Investment = $workingCapitalInvestment
        WC_Investment_to_Revenue = Show-Pct (Pct $workingCapitalInvestment $row.Revenue)
        SBC_to_Revenue = Show-Pct (Pct $row.SBC $row.Revenue)
    } | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
}

# TTM = FY 2025 + nine months ended September 30, 2026 - nine months ended September 30, 2025.
$ttmLines = @(
    [pscustomobject]@{ Line = 'Revenue'; FY2025 = [decimal]13278; YTD2026 = [decimal]11863; YTD2025 = [decimal]9710 }
    [pscustomobject]@{ Line = 'Subscription revenue'; FY2025 = [decimal]12883; YTD2026 = [decimal]11536; YTD2025 = [decimal]9417 }
    [pscustomobject]@{ Line = 'Net income'; FY2025 = [decimal]1748; YTD2026 = [decimal]1044; YTD2025 = [decimal]1347 }
    [pscustomobject]@{ Line = 'D&A'; FY2025 = [decimal]738; YTD2026 = [decimal]1055; YTD2025 = [decimal]526 }
    [pscustomobject]@{ Line = 'Capital expenditures'; FY2025 = [decimal]868; YTD2026 = [decimal]346; YTD2025 = [decimal]630 }
    [pscustomobject]@{ Line = 'Stock-based compensation'; FY2025 = [decimal]1955; YTD2026 = [decimal]1846; YTD2025 = [decimal]1461 }
)

Write-Output "`nTTM bridge"
$ttm = @{}
foreach ($line in $ttmLines) {
    $value = $line.FY2025 + $line.YTD2026 - $line.YTD2025
    $ttm[$line.Line] = $value
    [pscustomobject]@{ Line = $line.Line; FY2025 = $line.FY2025; YTD2026 = $line.YTD2026; YTD2025 = $line.YTD2025; TTM = $value } |
        Format-Table -AutoSize | Out-String -Width 180 | Write-Output
}

$wcLines = @(
    [pscustomobject]@{ Line = 'Accounts receivable'; FY2025 = [decimal]-312; YTD2026 = [decimal]442; YTD2025 = [decimal]740 }
    [pscustomobject]@{ Line = 'Deferred commissions'; FY2025 = [decimal]-758; YTD2026 = [decimal]-589; YTD2025 = [decimal]-462 }
    [pscustomobject]@{ Line = 'Prepaids and other assets'; FY2025 = [decimal]-384; YTD2026 = [decimal]-221; YTD2025 = [decimal]-199 }
    [pscustomobject]@{ Line = 'Accounts payable'; FY2025 = [decimal]55; YTD2026 = [decimal]81; YTD2025 = [decimal]48 }
    [pscustomobject]@{ Line = 'Deferred revenue'; FY2025 = [decimal]1179; YTD2026 = [decimal]-845; YTD2025 = [decimal]-713 }
    [pscustomobject]@{ Line = 'Accrued expenses and other liabilities'; FY2025 = [decimal]249; YTD2026 = [decimal]-122; YTD2025 = [decimal]-211 }
)

$deferredCommissionAmortization = [pscustomobject]@{ Line = 'Add: amortization of deferred commissions'; FY2025 = [decimal]621; YTD2026 = [decimal]519; YTD2025 = [decimal]454 }

Write-Output "`nTTM working-capital bridge (positive is cash inflow; investment is the negative of the total)"
$ttmWcCashEffect = [decimal]0
foreach ($line in $wcLines) {
    $value = $line.FY2025 + $line.YTD2026 - $line.YTD2025
    $ttmWcCashEffect += $value
    [pscustomobject]@{ Line = $line.Line; FY2025 = $line.FY2025; YTD2026 = $line.YTD2026; YTD2025 = $line.YTD2025; TTM_CashEffect = $value } |
        Format-Table -AutoSize | Out-String -Width 180 | Write-Output
}
$ttmDeferredCommissionAmortization = $deferredCommissionAmortization.FY2025 + $deferredCommissionAmortization.YTD2026 - $deferredCommissionAmortization.YTD2025
$ttmWcCashEffect += $ttmDeferredCommissionAmortization
[pscustomobject]@{ Line = $deferredCommissionAmortization.Line; FY2025 = $deferredCommissionAmortization.FY2025; YTD2026 = $deferredCommissionAmortization.YTD2026; YTD2025 = $deferredCommissionAmortization.YTD2025; TTM_CashEffect = $ttmDeferredCommissionAmortization } |
    Format-Table -AutoSize | Out-String -Width 180 | Write-Output
$ttmWcInvestment = -$ttmWcCashEffect
Write-Output ("TTM working-capital cash effect = {0}; TTM working-capital investment = {1}" -f $ttmWcCashEffect, $ttmWcInvestment)

# Other reinvestment: cash acquisitions and purchases of strategic investments.
$ttmAcquisitions = [decimal]1084 + [decimal]9167 - [decimal]215
$ttmStrategicInvestmentPurchases = [decimal]1056 + [decimal]191 - [decimal]1020

# Net borrowing uses reported cash proceeds net of issuance costs and cash repayments.
$ttmNetBorrowing = [decimal]3943 + [decimal]3991 - [decimal]4000 + [decimal]4529 - [decimal]2484
$ownerCashFlowBeforeOtherReinvestmentAndBorrowing = $ttm['Net income'] + $ttm['D&A'] - $ttm['Capital expenditures'] - $ttmWcInvestment
$ownerCashFlowAllIn = $ownerCashFlowBeforeOtherReinvestmentAndBorrowing - $ttmAcquisitions - $ttmStrategicInvestmentPurchases + $ttmNetBorrowing

Write-Output "`nOwner cash flow bridge"
Write-Output ("Net income {0} + D&A {1} - capex {2} - working-capital investment {3} = {4} before other reinvestment and borrowing" -f $ttm['Net income'], $ttm['D&A'], $ttm['Capital expenditures'], $ttmWcInvestment, $ownerCashFlowBeforeOtherReinvestmentAndBorrowing)
Write-Output ("{0} - cash acquisitions {1} - strategic-investment purchases {2} + net borrowing {3} = all-in owner cash flow {4}" -f $ownerCashFlowBeforeOtherReinvestmentAndBorrowing, $ttmAcquisitions, $ttmStrategicInvestmentPurchases, $ttmNetBorrowing, $ownerCashFlowAllIn)
Write-Output ("TTM SBC / revenue = {0}; SBC is already expensed in net income and is not added back" -f (Show-Pct (Pct $ttm['Stock-based compensation'] $ttm['Revenue'])))

# Balance-sheet and share calculations at September 30, 2026.
$cash = [decimal]2393
$currentMarketable = [decimal]2214
$longTermMarketable = [decimal]2354
$strategicInvestments = [decimal]2050
$minimumOperatingCashJudgment = [decimal]1500
$excessCashAndMarketable = $cash + $currentMarketable + $longTermMarketable - $minimumOperatingCashJudgment
$separatelyIdentifiedExcessAssets = $excessCashAndMarketable + $strategicInvestments
$grossDebt = [decimal]2100 + [decimal]5500

$sharesOutstanding = [decimal]1037.917
$q3IncrementalDilution = [decimal]8.069
$valuationDilutedShares = $sharesOutstanding + $q3IncrementalDilution

Write-Output "`nBalance sheet and shares"
Write-Output ("Cash + marketable securities = {0}; less minimum operating cash judgment {1}; excess cash/marketable = {2}" -f ($cash + $currentMarketable + $longTermMarketable), $minimumOperatingCashJudgment, $excessCashAndMarketable)
Write-Output ("Add strategic investments {0}; separately identified excess assets = {1}; gross debt = {2}" -f $strategicInvestments, $separatelyIdentifiedExcessAssets, $grossDebt)
Write-Output ("Shares outstanding {0} + Q3 treasury-stock-method incremental dilution {1} = valuation-date diluted-share proxy {2}" -f $sharesOutstanding, $q3IncrementalDilution, $valuationDilutedShares)

# Unit-economics proxies from disclosed aggregate data.
$ttmSubscriptionCost = [decimal]2569 + [decimal]2904 - [decimal]1852
$ttmServicesRevenue = [decimal]395 + [decimal]327 - [decimal]293
$ttmServicesCost = [decimal]414 + [decimal]416 - [decimal]297
$ttmSalesMarketing = [decimal]4388 + [decimal]3859 - [decimal]3238
$ttmGrossProfit = [decimal]10295 + [decimal]8543 - [decimal]7561
$ttmOperatingIncome = [decimal]1824 + [decimal]1050 - [decimal]1381
$customers2025 = [decimal]8700
$largeCustomerCount = [decimal]680
$minimumLargeCustomerACV = $largeCustomerCount * [decimal]5

Write-Output "`nUnit-economics proxies"
Write-Output ("TTM subscription gross margin = {0}" -f (Show-Pct (Pct ($ttm['Subscription revenue'] - $ttmSubscriptionCost) $ttm['Subscription revenue'])))
Write-Output ("TTM professional-services gross profit = {0}; gross margin = {1}" -f ($ttmServicesRevenue - $ttmServicesCost), (Show-Pct (Pct ($ttmServicesRevenue - $ttmServicesCost) $ttmServicesRevenue)))
Write-Output ('2025 revenue / approximately 8,700 customers = ${0:N3} million (not cohort ARPU)' -f ([decimal]13278 / $customers2025))
Write-Output ('680 customers with >$5m ACV imply a strict lower bound of ${0}m ACV; lower bound / TTM subscription revenue = {1}' -f $minimumLargeCustomerACV, (Show-Pct (Pct $minimumLargeCustomerACV $ttm['Subscription revenue'])))
Write-Output ("TTM sales and marketing / revenue = {0}; capex / revenue = {1}; D&A / revenue = {2}" -f (Show-Pct (Pct $ttmSalesMarketing $ttm['Revenue'])), (Show-Pct (Pct $ttm['Capital expenditures'] $ttm['Revenue'])), (Show-Pct (Pct $ttm['D&A'] $ttm['Revenue'])))
Write-Output ("TTM consolidated gross margin = {0}; GAAP operating margin = {1}" -f (Show-Pct (Pct $ttmGrossProfit $ttm['Revenue'])), (Show-Pct (Pct $ttmOperatingIncome $ttm['Revenue'])))

# Selected capital-allocation totals.
$buybacks2023To2026YTD = [decimal]538 + [decimal]696 + [decimal]1840 + [decimal]2225
$acquisitions2023To2026YTD = [decimal]279 + [decimal]113 + [decimal]1084 + [decimal]9167
Write-Output "`nCapital allocation"
Write-Output ("Cash repurchases FY2023 through 9M2026 = {0}" -f $buybacks2023To2026YTD)
Write-Output ("Cash acquisitions FY2023 through 9M2026 = {0}" -f $acquisitions2023To2026YTD)

# Revenue CAGR is descriptive only. [math]::Pow is adequate for this non-discounting display.
$revenueCagr2021To2025 = [decimal]([math]::Pow([double]([decimal]13278 / [decimal]5896), [double]([decimal]1 / [decimal]4)) - [double]1)
Write-Output ("2021-2025 revenue CAGR = {0}" -f (Show-Pct ([decimal]100 * $revenueCagr2021To2025)))

# Industry and public-company competitor reference calculations. These are not
# valuation inputs; they make the disclosed economics and market structure comparable.
$gartnerItomMarket = [decimal]51.7
$gartnerTopFourRevenue = [decimal]13.9
$atlassianRevenue = [decimal]6572
$atlassianOperatingIncome = [decimal]10
$atlassianFreeCashFlow = [decimal]1319
$freshworksRevenue = [decimal]838.8
$freshworksGrossProfit = [decimal]712.7
$freshworksOperatingIncome = [decimal]13.2
$salesforceRevenue = [decimal]41525
$salesforceGrossProfit = [decimal]32255
$salesforceOperatingIncome = [decimal]8331
$adjustedDilutedShares2023 = [decimal]1027.953

Write-Output "`nIndustry and competitor reference calculations"
Write-Output ("Gartner 2024 ITOM top-four combined share is greater than {0}" -f (Show-Pct (Pct $gartnerTopFourRevenue $gartnerItomMarket)))
Write-Output ("Atlassian FY2026 GAAP operating margin = {0}; free-cash-flow margin = {1}" -f (Show-Pct (Pct $atlassianOperatingIncome $atlassianRevenue)), (Show-Pct (Pct $atlassianFreeCashFlow $atlassianRevenue)))
Write-Output ("Freshworks FY2025 gross margin = {0}; GAAP operating margin = {1}" -f (Show-Pct (Pct $freshworksGrossProfit $freshworksRevenue)), (Show-Pct (Pct $freshworksOperatingIncome $freshworksRevenue)))
Write-Output ("Salesforce FY2026 gross margin = {0}; GAAP operating margin = {1}" -f (Show-Pct (Pct $salesforceGrossProfit $salesforceRevenue)), (Show-Pct (Pct $salesforceOperatingIncome $salesforceRevenue)))
Write-Output ("Valuation diluted-share proxy growth from FY2023 diluted average = {0}" -f (Show-Pct (Pct ($valuationDilutedShares - $adjustedDilutedShares2023) $adjustedDilutedShares2023)))

# One-off and acquisition-accounting TTM bridges from FY2025 + 9M2026 - 9M2025.
$ttmBusinessCombinationCosts = [decimal]109 + [decimal]153 - [decimal]44
$ttmImpairment = [decimal]30 + [decimal]0 - [decimal]30
$ttmSeverance = [decimal]74 + [decimal]167 - [decimal]53
$ttmContractTermination = [decimal]37 + [decimal]0 - [decimal]0
$ttmPurchasedIntangibleAmortization = [decimal]120 + [decimal]494 - [decimal]79
$mechanical2023NetIncomeLessValuationAllowanceRelease = [decimal]1731 - [decimal]1050
Write-Output "`nOne-off reference calculations"
Write-Output ("TTM business-combination costs {0}; impairment {1}; severance {2}; contract termination {3}; purchased-intangible amortization {4}" -f $ttmBusinessCombinationCosts, $ttmImpairment, $ttmSeverance, $ttmContractTermination, $ttmPurchasedIntangibleAmortization)
Write-Output ("FY2023 reported net income 1731 less the 1050 valuation-allowance release = {0}, a mechanical pre-secondary-tax-effects reference only" -f $mechanical2023NetIncomeLessValuationAllowanceRelease)
