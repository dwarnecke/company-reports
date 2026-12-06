# Adobe research-stage baseline calculations.
# Units: USD millions, except per-share data and percentages.
# Sources (retrieved 2026-11-24): Adobe FY2025 Form 10-K and Q3 FY2026 Form 10-Q.

# Fiscal-year income-statement and cash-flow inputs.
$fy2025 = @{
    Revenue = [decimal]23769; OperatingIncome = [decimal]8706; NetIncome = [decimal]7130
    DandA = [decimal]818; Capex = [decimal]179; SBC = [decimal]1942; CFO = [decimal]10031
    RAndD = [decimal]4294
    Acquisitions = [decimal]17; OtherLongTermInvestment = [decimal]134
    ReceivablesCash = [decimal]-275; PrepaidsOtherAssetsCash = [decimal]-90
    PayablesCash = [decimal]64; AccruedOtherLiabilitiesCash = [decimal]180
    IncomeTaxesPayableCash = [decimal]-45; DeferredRevenueCash = [decimal]771
}
$fy2024 = @{
    Revenue = [decimal]21505; OperatingIncome = [decimal]6741; NetIncome = [decimal]5560
    DandA = [decimal]857; Capex = [decimal]183; SBC = [decimal]1833; CFO = [decimal]8056
    RAndD = [decimal]3944
    Acquisitions = [decimal]0; OtherLongTermInvestment = [decimal]108
    ReceivablesCash = [decimal]143; PrepaidsOtherAssetsCash = [decimal]-616
    PayablesCash = [decimal]44; AccruedOtherLiabilitiesCash = [decimal]196
    IncomeTaxesPayableCash = [decimal]68; DeferredRevenueCash = [decimal]309
}
$fy2023 = @{
    Revenue = [decimal]19409; OperatingIncome = [decimal]6650; NetIncome = [decimal]5428
    DandA = [decimal]872; Capex = [decimal]360; SBC = [decimal]1718; CFO = [decimal]7302
    RAndD = [decimal]3473
    Acquisitions = [decimal]0; OtherLongTermInvestment = [decimal]53
    ReceivablesCash = [decimal]-159; PrepaidsOtherAssetsCash = [decimal]-818
    PayablesCash = [decimal]-49; AccruedOtherLiabilitiesCash = [decimal]146
    IncomeTaxesPayableCash = [decimal]-11; DeferredRevenueCash = [decimal]536
}

# Nine-month inputs used to bridge FY2025 to TTM ended 2026-08-28.
$ytd2026 = @{
    Revenue = [decimal]19776; OperatingIncome = [decimal]7010; NetIncome = [decimal]5428
    DandA = [decimal]582; Capex = [decimal]180; SBC = [decimal]1584; CFO = [decimal]7646
    RAndD = [decimal]3596
    Acquisitions = [decimal]1560; OtherLongTermInvestment = [decimal]80
    ReceivablesCash = [decimal]278; PrepaidsOtherAssetsCash = [decimal]-497
    PayablesCash = [decimal]67; AccruedOtherLiabilitiesCash = [decimal]-196
    IncomeTaxesPayableCash = [decimal]3; DeferredRevenueCash = [decimal]71
}
$ytd2025 = @{
    Revenue = [decimal]17575; OperatingIncome = [decimal]6445; NetIncome = [decimal]5274
    DandA = [decimal]634; Capex = [decimal]145; SBC = [decimal]1453; CFO = [decimal]6871
    RAndD = [decimal]3196
    Acquisitions = [decimal]17; OtherLongTermInvestment = [decimal]216
    ReceivablesCash = [decimal]-25; PrepaidsOtherAssetsCash = [decimal]-157
    PayablesCash = [decimal]-23; AccruedOtherLiabilitiesCash = [decimal]-195
    IncomeTaxesPayableCash = [decimal]-11; DeferredRevenueCash = [decimal]275
}

# Additional TTM margin inputs.
$subscriptionRevenueFy2025 = [decimal]22904
$subscriptionRevenueYtd2026 = [decimal]19196
$subscriptionRevenueYtd2025 = [decimal]16915
$subscriptionCostFy2025 = [decimal]2027
$subscriptionCostYtd2026 = [decimal]1759
$subscriptionCostYtd2025 = [decimal]1505
$creativeMarketingSubscriptionFy2025 = [decimal]16303
$creativeMarketingSubscriptionYtd2026 = [decimal]13577
$creativeMarketingSubscriptionYtd2025 = [decimal]12058
$businessConsumerSubscriptionFy2025 = [decimal]6495
$businessConsumerSubscriptionYtd2026 = [decimal]5540
$businessConsumerSubscriptionYtd2025 = [decimal]4777
$cashAndShortTermInvestmentsAugust2026 = [decimal]5639
$seniorNotesParAugust2026 = [decimal]6150
$commercialPaperParAugust2026 = [decimal]250

function Get-Ttm([decimal]$fullYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fullYear + $currentYtd - $priorYtd
}

function Get-OperatingWorkingCapitalCashSource($period) {
    return [decimal]$period.ReceivablesCash + [decimal]$period.PrepaidsOtherAssetsCash +
        [decimal]$period.PayablesCash + [decimal]$period.AccruedOtherLiabilitiesCash +
        [decimal]$period.DeferredRevenueCash
}

function Get-WorkingCapitalCashSourceIncludingTax($period) {
    return (Get-OperatingWorkingCapitalCashSource $period) + [decimal]$period.IncomeTaxesPayableCash
}

# Sanity check on the bridge formula before applying it to filing data.
$known = Get-Ttm ([decimal]100) ([decimal]30) ([decimal]20)
if ($known -ne [decimal]110) { throw "TTM bridge sanity check failed" }
Write-Output "Sanity check: 100 + 30 - 20 = $known"

$metrics = 'Revenue','OperatingIncome','NetIncome','DandA','Capex','SBC','CFO','RAndD'
foreach ($metric in $metrics) {
    $ttm = Get-Ttm $fy2025[$metric] $ytd2026[$metric] $ytd2025[$metric]
    Write-Output ("{0}: TTM={1}; FY2025={2}; FY2024={3}; FY2023={4}" -f $metric,$ttm,$fy2025[$metric],$fy2024[$metric],$fy2023[$metric])
}

$periods = @{
    TTM = $null; FY2025 = $fy2025; FY2024 = $fy2024; FY2023 = $fy2023
}
$wcFy2025 = Get-OperatingWorkingCapitalCashSource $fy2025
$wcFy2024 = Get-OperatingWorkingCapitalCashSource $fy2024
$wcFy2023 = Get-OperatingWorkingCapitalCashSource $fy2023
$wcYtd2026 = Get-OperatingWorkingCapitalCashSource $ytd2026
$wcYtd2025 = Get-OperatingWorkingCapitalCashSource $ytd2025
$wcTtm = Get-Ttm $wcFy2025 $wcYtd2026 $wcYtd2025
Write-Output ("Operating working-capital investment (cash use positive): TTM={0}; FY2025={1}; FY2024={2}; FY2023={3}" -f (-$wcTtm),(-$wcFy2025),(-$wcFy2024),(-$wcFy2023))

$wcTaxFy2025 = Get-WorkingCapitalCashSourceIncludingTax $fy2025
$wcTaxFy2024 = Get-WorkingCapitalCashSourceIncludingTax $fy2024
$wcTaxFy2023 = Get-WorkingCapitalCashSourceIncludingTax $fy2023
$wcTaxTtm = Get-Ttm $wcTaxFy2025 (Get-WorkingCapitalCashSourceIncludingTax $ytd2026) (Get-WorkingCapitalCashSourceIncludingTax $ytd2025)
Write-Output ("Working-capital investment incl. income-tax payable (cash use positive): TTM={0}; FY2025={1}; FY2024={2}; FY2023={3}" -f (-$wcTaxTtm),(-$wcTaxFy2025),(-$wcTaxFy2024),(-$wcTaxFy2023))

$otherReinvestmentFy2025 = $fy2025.Acquisitions + $fy2025.OtherLongTermInvestment
$otherReinvestmentFy2024 = $fy2024.Acquisitions + $fy2024.OtherLongTermInvestment
$otherReinvestmentFy2023 = $fy2023.Acquisitions + $fy2023.OtherLongTermInvestment
$otherReinvestmentTtm = Get-Ttm $otherReinvestmentFy2025 ($ytd2026.Acquisitions + $ytd2026.OtherLongTermInvestment) ($ytd2025.Acquisitions + $ytd2025.OtherLongTermInvestment)
Write-Output ("Other cash reinvestment (acquisitions + long-term investments/intangibles/other assets): TTM={0}; FY2025={1}; FY2024={2}; FY2023={3}" -f $otherReinvestmentTtm,$otherReinvestmentFy2025,$otherReinvestmentFy2024,$otherReinvestmentFy2023)

$subRevenueTtm = Get-Ttm $subscriptionRevenueFy2025 $subscriptionRevenueYtd2026 $subscriptionRevenueYtd2025
$subCostTtm = Get-Ttm $subscriptionCostFy2025 $subscriptionCostYtd2026 $subscriptionCostYtd2025
$subGrossMarginTtm = (($subRevenueTtm - $subCostTtm) / $subRevenueTtm) * [decimal]100
Write-Output ("TTM subscription revenue={0}; subscription cost={1}; gross margin={2:N2}%" -f $subRevenueTtm,$subCostTtm,$subGrossMarginTtm)

$ttmRevenue = Get-Ttm $fy2025.Revenue $ytd2026.Revenue $ytd2025.Revenue
$ttmOperatingIncome = Get-Ttm $fy2025.OperatingIncome $ytd2026.OperatingIncome $ytd2025.OperatingIncome
$ttmOperatingMargin = ($ttmOperatingIncome / $ttmRevenue) * [decimal]100
Write-Output ("TTM GAAP operating margin={0:N2}%" -f $ttmOperatingMargin)
$ttmSbc = Get-Ttm $fy2025.SBC $ytd2026.SBC $ytd2025.SBC
Write-Output ("TTM SBC as percentage of revenue={0:N2}%" -f (($ttmSbc / $ttmRevenue) * [decimal]100))

$creativeMarketingSubscriptionTtm = Get-Ttm $creativeMarketingSubscriptionFy2025 $creativeMarketingSubscriptionYtd2026 $creativeMarketingSubscriptionYtd2025
$businessConsumerSubscriptionTtm = Get-Ttm $businessConsumerSubscriptionFy2025 $businessConsumerSubscriptionYtd2026 $businessConsumerSubscriptionYtd2025
Write-Output ("TTM customer-group subscription revenue: Creative & Marketing Professionals={0}; Business Professionals & Consumers={1}" -f $creativeMarketingSubscriptionTtm,$businessConsumerSubscriptionTtm)
Write-Output ("Net debt at 2026-08-28 using debt at par and cash plus short-term investments={0}" -f (($seniorNotesParAugust2026 + $commercialPaperParAugust2026) - $cashAndShortTermInvestmentsAugust2026))

$ttmCfo = Get-Ttm $fy2025.CFO $ytd2026.CFO $ytd2025.CFO
$ttmCapex = Get-Ttm $fy2025.Capex $ytd2026.Capex $ytd2025.Capex
Write-Output ("TTM free cash flow (CFO less capex)={0}" -f ($ttmCfo - $ttmCapex))
Write-Output ("TTM free cash flow less SBC (economic cross-check, not GAAP cash flow)={0}" -f ($ttmCfo - $ttmCapex - $ttmSbc))

# Illustrative normalization only; no tax adjustment is attempted.
$ttmIdentifiedOneOffs = [decimal]92 + [decimal]70 + [decimal]25
$ttmNormalizedOperatingIncome = $ttmOperatingIncome + $ttmIdentifiedOneOffs
$ttmNormalizedOperatingMargin = ($ttmNormalizedOperatingIncome / $ttmRevenue) * [decimal]100
$fy2024NormalizedOperatingIncome = $fy2024.OperatingIncome + [decimal]1000 + [decimal]78
$fy2024NormalizedOperatingMargin = ($fy2024NormalizedOperatingIncome / $fy2024.Revenue) * [decimal]100
Write-Output ("Illustrative TTM operating income excluding `$92 loss contingency, `$70 goodwill impairment and `$25 acquisition expense={0}; margin={1:N2}%" -f $ttmNormalizedOperatingIncome,$ttmNormalizedOperatingMargin)
Write-Output ("Illustrative FY2024 operating income excluding `$1,000 Figma termination fee and `$78 lease impairment={0}; margin={1:N2}%" -f $fy2024NormalizedOperatingIncome,$fy2024NormalizedOperatingMargin)
