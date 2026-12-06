# SAP research-stage baseline calculations
# All financial inputs are EUR millions unless stated otherwise.
# Sources: SAP 2025 Form 20-F; SAP Q3 2026 Quarterly Statement;
# SAP 2023 Form 20-F for retrospectively adjusted 2021-2022 comparatives.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value arithmetic test required by the analytical policy.
$test = [decimal]1 + [decimal]2 * [decimal]3
if ($test -ne [decimal]7) { throw "Decimal arithmetic test failed: $test" }

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function Fmt([decimal]$value, [int]$places = 2) {
    return $value.ToString("N$places")
}

# TTM = FY 2025 + Q1-Q3 2026 - Q1-Q3 2025.
$fy25 = [ordered]@{
    Revenue = [decimal]36800
    NetIncomeOwners = [decimal]7161
    DA = [decimal]1311
    Capex = [decimal]739
    ReceivablesCashFlow = [decimal]-388
    OtherAssetsCashFlow = [decimal]-1315
    PayablesProvisionsOtherLiabilitiesCashFlow = [decimal]-308
    ContractLiabilitiesCashFlow = [decimal]1336
    SBC = [decimal]1695
    BorrowingProceeds = [decimal]2
    BorrowingRepayments = [decimal]3191
    BusinessCombinations = [decimal]702
    CloudRevenue = [decimal]21023
    CloudCost = [decimal]5480
    LicenseSupportRevenue = [decimal]11515
    LicenseSupportCost = [decimal]1313
    ServicesRevenue = [decimal]4262
    ServicesCost = [decimal]3193
    GrossProfit = [decimal]26814
    OperatingProfit = [decimal]9617
    ProfitBeforeTax = [decimal]10270
    TaxExpense = [decimal]2944
}

$ytd26 = [ordered]@{
    Revenue = [decimal]29703
    NetIncomeOwners = [decimal]6360
    DA = [decimal]954
    Capex = [decimal]521
    ReceivablesCashFlow = [decimal]-142
    OtherAssetsCashFlow = [decimal]-55
    PayablesProvisionsOtherLiabilitiesCashFlow = [decimal]-564
    ContractLiabilitiesCashFlow = [decimal]1371
    SBC = [decimal]1227
    BorrowingProceeds = [decimal]4663
    BorrowingRepayments = [decimal]2278
    BusinessCombinations = [decimal]1829
    CloudRevenue = [decimal]18911
    CloudCost = [decimal]4867
    LicenseSupportRevenue = [decimal]7737
    LicenseSupportCost = [decimal]822
    ServicesRevenue = [decimal]3055
    ServicesCost = [decimal]2304
    GrossProfit = [decimal]21710
    OperatingProfit = [decimal]8313
    ProfitBeforeTax = [decimal]8755
    TaxExpense = [decimal]2331
}

$ytd25 = [ordered]@{
    Revenue = [decimal]27116
    NetIncomeOwners = [decimal]5481
    DA = [decimal]986
    Capex = [decimal]559
    ReceivablesCashFlow = [decimal]679
    OtherAssetsCashFlow = [decimal]-365
    PayablesProvisionsOtherLiabilitiesCashFlow = [decimal]-1676
    ContractLiabilitiesCashFlow = [decimal]1492
    SBC = [decimal]1379
    BorrowingProceeds = [decimal]2
    BorrowingRepayments = [decimal]2106
    BusinessCombinations = [decimal]700
    CloudRevenue = [decimal]15413
    CloudCost = [decimal]3912
    LicenseSupportRevenue = [decimal]8507
    LicenseSupportCost = [decimal]909
    ServicesRevenue = [decimal]3196
    ServicesCost = [decimal]2397
    GrossProfit = [decimal]19898
    OperatingProfit = [decimal]7276
    ProfitBeforeTax = [decimal]7715
    TaxExpense = [decimal]2119
}

function WorkingCapitalInvestment($period) {
    # Filing presents the cash effects. Investment is the negative of their sum:
    # positive output = owner cash invested; negative output = cash released.
    $cashEffect = $period.ReceivablesCashFlow + $period.OtherAssetsCashFlow +
        $period.PayablesProvisionsOtherLiabilitiesCashFlow + $period.ContractLiabilitiesCashFlow
    return -$cashEffect
}

$ttm = [ordered]@{}
foreach ($key in @('Revenue','NetIncomeOwners','DA','Capex','SBC','BorrowingProceeds','BorrowingRepayments',
                    'BusinessCombinations','CloudRevenue','CloudCost','LicenseSupportRevenue','LicenseSupportCost',
                    'ServicesRevenue','ServicesCost','GrossProfit','OperatingProfit','ProfitBeforeTax','TaxExpense')) {
    $ttm[$key] = [decimal]$fy25[$key] + [decimal]$ytd26[$key] - [decimal]$ytd25[$key]
}
$wc25 = WorkingCapitalInvestment $fy25
$wcYtd26 = WorkingCapitalInvestment $ytd26
$wcYtd25 = WorkingCapitalInvestment $ytd25
$ttm.WorkingCapitalInvestment = $wc25 + $wcYtd26 - $wcYtd25
$ttm.NetBorrowing = ($ttm.BorrowingProceeds - $ttm.BorrowingRepayments)
$ttm.OwnerCashFlowBeforeOtherReinvestment = $ttm.NetIncomeOwners + $ttm.DA - $ttm.Capex -
    $ttm.WorkingCapitalInvestment + $ttm.NetBorrowing
$ttm.OwnerCashFlowAfterBusinessCombinations = $ttm.OwnerCashFlowBeforeOtherReinvestment - $ttm.BusinessCombinations

# Latest balance-sheet inputs (September 30, 2026 unless noted).
$groupLiquidity = [decimal]10763
$financialDebtNominal = [decimal]8550
$minimumOperatingLiquidity = [decimal]4000  # judgment, not a company figure
$excessLiquidity = $groupLiquidity - $minimumOperatingLiquidity
$ttmOperatingCosts = $ttm.Revenue - $ttm.OperatingProfit
$nearTermDebt = [decimal]1500 # EUR500m commercial paper plus EUR1bn 2027 bond
$equitySecuritiesAudited2025 = [decimal]6574 # latest exact portfolio breakdown available
$totalEquity = [decimal]46461
$investedCapitalProxy = $totalEquity + $financialDebtNominal - $groupLiquidity
$ttmTaxRate = $ttm.TaxExpense / $ttm.ProfitBeforeTax
$ttmNopat = $ttm.OperatingProfit * ([decimal]1 - $ttmTaxRate)
$roicProxy = $ttmNopat / $investedCapitalProxy

# Items requiring an explicit normalization decision later. These are pretax and
# are not automatically added back here. TTM = FY25 + YTD26 - YTD25.
$oneOffs = [ordered]@{
    Restructuring = [ordered]@{FY25=[decimal]3; YTD26=[decimal]16; YTD25=[decimal]0}
    TeradataLitigation = [ordered]@{FY25=[decimal]387; YTD26=[decimal]29; YTD25=[decimal]0}
    AcquisitionRelatedCharges = [ordered]@{FY25=[decimal]411; YTD26=[decimal]281; YTD25=[decimal]313}
    NetEquityGains = [ordered]@{FY25=[decimal]764; YTD26=[decimal]680; YTD25=[decimal]555}
}

# Q1-Q3 2026 segment measures are SAP's non-IFRS management measures. They
# exclude specified corporate items and therefore do not reconcile to IFRS EBIT.
$atsSegmentRevenueYtd26 = [decimal]26819
$atsSegmentProfitYtd26 = [decimal]10942
$coreSegmentRevenueYtd26 = [decimal]2884
$coreSegmentProfitYtd26 = [decimal]315

# Capital-allocation and balance-sheet concentration checks.
$goodwillSep26 = [decimal]31216
$totalAssetsSep26 = [decimal]76336
$acquisitionCash2021to2025 = [decimal]1032 + [decimal]679 + [decimal]1168 + [decimal]1114 + [decimal]702
$repurchases2023to2025 = [decimal]949 + [decimal]2106 + [decimal]1937
$dividends2023to2025 = [decimal]2395 + [decimal]2565 + [decimal]2743
$q3DilutedShares = [decimal]1157
$issuedSharesJune26 = [decimal]1228.5
$treasurySharesJune26 = [decimal]74.3
$netSharesJune26 = $issuedSharesJune26 - $treasurySharesJune26

# Five-year history, using latest retrospectively adjusted continuing-operations data.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]26953; GrossProfit=[decimal]19734; OperatingProfit=[decimal]6308; NetIncomeOwners=[decimal]6429; DA=[decimal]1537; Capex=[decimal]701; WCInvestment=[decimal]-222; SBC=[decimal]1334; CloudRevenue=[decimal]8701; CloudGrossProfit=[decimal]5820},
    [pscustomobject]@{Year=2022; Revenue=[decimal]29520; GrossProfit=[decimal]21482; OperatingProfit=[decimal]5914; NetIncomeOwners=[decimal]3277; DA=[decimal]1569; Capex=[decimal]877; WCInvestment=[decimal]220; SBC=[decimal]1431; CloudRevenue=[decimal]11426; CloudGrossProfit=[decimal]7927},
    [pscustomobject]@{Year=2023; Revenue=[decimal]31207; GrossProfit=[decimal]22534; OperatingProfit=[decimal]5799; NetIncomeOwners=[decimal]3634; DA=[decimal]1373; Capex=[decimal]785; WCInvestment=[decimal]17; SBC=[decimal]2220; CloudRevenue=[decimal]13664; CloudGrossProfit=[decimal]9780},
    [pscustomobject]@{Year=2024; Revenue=[decimal]34176; GrossProfit=[decimal]24932; OperatingProfit=[decimal]4665; NetIncomeOwners=[decimal]3124; DA=[decimal]1280; Capex=[decimal]797; WCInvestment=[decimal]-593; SBC=[decimal]2385; CloudRevenue=[decimal]17141; CloudGrossProfit=[decimal]12481},
    [pscustomobject]@{Year=2025; Revenue=[decimal]36800; GrossProfit=[decimal]26814; OperatingProfit=[decimal]9617; NetIncomeOwners=[decimal]7161; DA=[decimal]1311; Capex=[decimal]739; WCInvestment=[decimal]675; SBC=[decimal]1695; CloudRevenue=[decimal]21023; CloudGrossProfit=[decimal]15543}
)

Write-Output "Decimal arithmetic test: $test"
Write-Output ""
Write-Output "TTM bridge (EURm)"
Write-Output ("Revenue: {0} + {1} - {2} = {3}" -f $fy25.Revenue,$ytd26.Revenue,$ytd25.Revenue,$ttm.Revenue)
Write-Output ("Net income attributable to owners: {0} + {1} - {2} = {3}" -f $fy25.NetIncomeOwners,$ytd26.NetIncomeOwners,$ytd25.NetIncomeOwners,$ttm.NetIncomeOwners)
Write-Output ("D&A: {0} + {1} - {2} = {3}" -f $fy25.DA,$ytd26.DA,$ytd25.DA,$ttm.DA)
Write-Output ("Capex: {0} + {1} - {2} = {3}" -f $fy25.Capex,$ytd26.Capex,$ytd25.Capex,$ttm.Capex)
Write-Output ("Working-capital investment: {0} + ({1}) - ({2}) = {3}" -f $wc25,$wcYtd26,$wcYtd25,$ttm.WorkingCapitalInvestment)
Write-Output ("SBC expense: {0} + {1} - {2} = {3}" -f $fy25.SBC,$ytd26.SBC,$ytd25.SBC,$ttm.SBC)
Write-Output ("Net borrowing: proceeds {0} - repayments {1} = {2}" -f $ttm.BorrowingProceeds,$ttm.BorrowingRepayments,$ttm.NetBorrowing)
Write-Output ("Cash business combinations: {0} + {1} - {2} = {3}" -f $fy25.BusinessCombinations,$ytd26.BusinessCombinations,$ytd25.BusinessCombinations,$ttm.BusinessCombinations)
Write-Output ("Owner cash flow before other reinvestment: {0} + {1} - {2} - {3} + {4} = {5}" -f $ttm.NetIncomeOwners,$ttm.DA,$ttm.Capex,$ttm.WorkingCapitalInvestment,$ttm.NetBorrowing,$ttm.OwnerCashFlowBeforeOtherReinvestment)
Write-Output ("Owner cash flow after cash business combinations: {0} - {1} = {2}" -f $ttm.OwnerCashFlowBeforeOtherReinvestment,$ttm.BusinessCombinations,$ttm.OwnerCashFlowAfterBusinessCombinations)

Write-Output ""
Write-Output "TTM margins and ratios"
Write-Output ("Gross margin: {0}%" -f (Fmt (Pct $ttm.GrossProfit $ttm.Revenue)))
Write-Output ("Operating margin: {0}%" -f (Fmt (Pct $ttm.OperatingProfit $ttm.Revenue)))
Write-Output ("Owners' net margin: {0}%" -f (Fmt (Pct $ttm.NetIncomeOwners $ttm.Revenue)))
Write-Output ("Cloud gross margin: {0}%" -f (Fmt (Pct ($ttm.CloudRevenue-$ttm.CloudCost) $ttm.CloudRevenue)))
Write-Output ("License/support gross margin: {0}%" -f (Fmt (Pct ($ttm.LicenseSupportRevenue-$ttm.LicenseSupportCost) $ttm.LicenseSupportRevenue)))
Write-Output ("Services gross margin: {0}%" -f (Fmt (Pct ($ttm.ServicesRevenue-$ttm.ServicesCost) $ttm.ServicesRevenue)))
Write-Output ("D&A/revenue: {0}%" -f (Fmt (Pct $ttm.DA $ttm.Revenue)))
Write-Output ("Capex/revenue: {0}%" -f (Fmt (Pct $ttm.Capex $ttm.Revenue)))
Write-Output ("WC investment/revenue: {0}%" -f (Fmt (Pct $ttm.WorkingCapitalInvestment $ttm.Revenue)))
Write-Output ("SBC/revenue: {0}%" -f (Fmt (Pct $ttm.SBC $ttm.Revenue)))

Write-Output ""
Write-Output "Five-year ratios"
Write-Output "Year | Gross margin | Operating margin | Owners net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue | Cloud gross margin"
foreach ($row in $history) {
    Write-Output ("{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}% | {7}% | {8}%" -f
        $row.Year,
        (Fmt (Pct $row.GrossProfit $row.Revenue)),
        (Fmt (Pct $row.OperatingProfit $row.Revenue)),
        (Fmt (Pct $row.NetIncomeOwners $row.Revenue)),
        (Fmt (Pct $row.DA $row.Revenue)),
        (Fmt (Pct $row.Capex $row.Revenue)),
        (Fmt (Pct $row.WCInvestment $row.Revenue)),
        (Fmt (Pct $row.SBC $row.Revenue)),
        (Fmt (Pct $row.CloudGrossProfit $row.CloudRevenue)))
}

Write-Output ""
Write-Output "Balance-sheet and return checks"
Write-Output ("Excess liquidity judgment: {0} group liquidity - {1} operating minimum = {2}" -f $groupLiquidity,$minimumOperatingLiquidity,$excessLiquidity)
Write-Output ("Operating-minimum support: {0}% of TTM revenue; {1} months of TTM operating costs; {2}x near-term debt" -f (Fmt (Pct $minimumOperatingLiquidity $ttm.Revenue)),(Fmt ([decimal]12*$minimumOperatingLiquidity/$ttmOperatingCosts)),(Fmt ($minimumOperatingLiquidity/$nearTermDebt)))
Write-Output ("Net liquidity: {0} - {1} = {2}" -f $groupLiquidity,$financialDebtNominal,($groupLiquidity-$financialDebtNominal))
Write-Output ("TTM effective tax rate: {0}%" -f (Fmt (Pct $ttm.TaxExpense $ttm.ProfitBeforeTax)))
Write-Output ("NOPAT proxy: TTM EBIT {0} x (1 - {1}%) = {2}" -f $ttm.OperatingProfit,(Fmt (Pct $ttm.TaxExpense $ttm.ProfitBeforeTax)),(Fmt $ttmNopat))
Write-Output ("Invested-capital proxy: equity {0} + debt {1} - group liquidity {2} = {3}" -f $totalEquity,$financialDebtNominal,$groupLiquidity,$investedCapitalProxy)
Write-Output ("End-period ROIC proxy: {0} / {1} = {2}%" -f (Fmt $ttmNopat),$investedCapitalProxy,(Fmt ([decimal]100*$roicProxy)))
Write-Output ("Separately valued equity securities (12/31/2025 exact disclosed amount): {0}" -f $equitySecuritiesAudited2025)

Write-Output ""
Write-Output "TTM items flagged for later normalization (pretax EURm; no adjustment made here)"
foreach ($name in $oneOffs.Keys) {
    $item = $oneOffs[$name]
    $amount = $item.FY25 + $item.YTD26 - $item.YTD25
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $name,$item.FY25,$item.YTD26,$item.YTD25,$amount)
}

Write-Output ""
Write-Output "Q1-Q3 2026 non-IFRS segment checks"
Write-Output ("Applications, Technology & Services: revenue {0}; segment profit {1}; segment margin {2}%" -f $atsSegmentRevenueYtd26,$atsSegmentProfitYtd26,(Fmt (Pct $atsSegmentProfitYtd26 $atsSegmentRevenueYtd26)))
Write-Output ("Core Services: revenue {0}; segment profit {1}; segment margin {2}%" -f $coreSegmentRevenueYtd26,$coreSegmentProfitYtd26,(Fmt (Pct $coreSegmentProfitYtd26 $coreSegmentRevenueYtd26)))

Write-Output ""
Write-Output "Capital-allocation and concentration checks"
Write-Output ("Cash business combinations 2021-2025: 1,032 + 679 + 1,168 + 1,114 + 702 = {0}" -f $acquisitionCash2021to2025)
Write-Output ("Treasury-share purchases 2023-2025: 949 + 2,106 + 1,937 = {0}" -f $repurchases2023to2025)
Write-Output ("Dividends paid 2023-2025: 2,395 + 2,565 + 2,743 = {0}" -f $dividends2023to2025)
Write-Output ("Goodwill/total assets at 9/30/2026: {0} / {1} = {2}%" -f $goodwillSep26,$totalAssetsSep26,(Fmt (Pct $goodwillSep26 $totalAssetsSep26)))
Write-Output ("Best-supported valuation-date diluted divisor: latest-quarter weighted-average diluted shares = {0} million" -f $q3DilutedShares)
Write-Output ("June 30 point-in-time issued less treasury shares: {0} - {1} = {2} million" -f $issuedSharesJune26,$treasurySharesJune26,$netSharesJune26)
