$ErrorActionPreference = 'Stop'

# Reddit, Inc. research-stage calculations. Currency inputs are USD millions.
# Filing inputs: FY2025 Form 10-K and Q3 2026 Form 10-Q.

$annual = @(
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]666.701; CostRevenue = [decimal]104.799; OperatingIncome = [decimal]-172.162; NetIncome = [decimal]-158.550; DA = [decimal]8.000; Capex = [decimal]6.233; WorkingCapitalInvestment = [decimal]10.080; SBC = [decimal]55.310 },
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]804.029; CostRevenue = [decimal]111.011; OperatingIncome = [decimal]-140.161; NetIncome = [decimal]-90.824; DA = [decimal]13.702; Capex = [decimal]9.724; WorkingCapitalInvestment = [decimal]29.991; SBC = [decimal]47.598 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]1300.205; CostRevenue = [decimal]123.595; OperatingIncome = [decimal]-560.568; NetIncome = [decimal]-484.276; DA = [decimal]15.643; Capex = [decimal]6.248; WorkingCapitalInvestment = [decimal]67.468; SBC = [decimal]801.646 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]2202.506; CostRevenue = [decimal]194.216; OperatingIncome = [decimal]441.984; NetIncome = [decimal]529.721; DA = [decimal]15.948; Capex = [decimal]6.706; WorkingCapitalInvestment = [decimal]176.805; SBC = [decimal]343.180 }
)

$baseline = [ordered]@{
    Revenue = [pscustomobject]@{ FY2025 = [decimal]2202.506; YTD2026 = [decimal]2363.273; YTD2025 = [decimal]1476.899 }
    NetIncome = [pscustomobject]@{ FY2025 = [decimal]529.721; YTD2026 = [decimal]740.093; YTD2025 = [decimal]278.118 }
    DA = [pscustomobject]@{ FY2025 = [decimal]15.948; YTD2026 = [decimal]12.728; YTD2025 = [decimal]11.797 }
    Capex = [pscustomobject]@{ FY2025 = [decimal]6.706; YTD2026 = [decimal]3.453; YTD2025 = [decimal]3.542 }
    WorkingCapitalInvestment = [pscustomobject]@{ FY2025 = [decimal]176.805; YTD2026 = [decimal]110.111; YTD2025 = [decimal]106.682 }
    SBC = [pscustomobject]@{ FY2025 = [decimal]343.180; YTD2026 = [decimal]300.594; YTD2025 = [decimal]258.002 }
    OperatingIncome = [pscustomobject]@{ FY2025 = [decimal]441.984; YTD2026 = [decimal]676.214; YTD2025 = [decimal]210.156 }
}

# Cash-flow statement working-capital cash effects; investment is the negative sum.
$wcCashEffects = [ordered]@{
    FY2025 = @([decimal]-241.356, [decimal]-37.082, [decimal]-7.224, [decimal]18.166, [decimal]90.691)
    YTD2026 = @([decimal]-139.278, [decimal]-26.020, [decimal]-4.388, [decimal]44.964, [decimal]14.611)
    YTD2025 = @([decimal]-138.754, [decimal]-23.424, [decimal]-5.407, [decimal]26.940, [decimal]33.963)
}

$cashAndSecurities = [decimal]3033.432
$minimumOperatingLiquidity = [decimal]500.000 # Judgment, not a company disclosure.
$basicClassAAtOctober28 = [decimal]146.942127
$basicClassBAtSeptember30 = [decimal]46.151604
$optionsAtSeptember30 = [decimal]9.611808
$unvestedRSUsAndPRSUsAtSeptember30 = [decimal]3.564764
$netBorrowingTTM = [decimal]0
$otherIdentifiedReinvestmentTTM = [decimal]0

$revenueMix = [ordered]@{
    Advertising = [pscustomobject]@{ FY2025 = [decimal]2062.480; YTD2026 = [decimal]2233.291; YTD2025 = [decimal]1372.757 }
    Other = [pscustomobject]@{ FY2025 = [decimal]140.026; YTD2026 = [decimal]129.982; YTD2025 = [decimal]104.142 }
    UnitedStates = [pscustomobject]@{ FY2025 = [decimal]1785.554; YTD2026 = [decimal]1882.595; YTD2025 = [decimal]1202.270 }
    RestOfWorld = [pscustomobject]@{ FY2025 = [decimal]416.952; YTD2026 = [decimal]480.678; YTD2025 = [decimal]274.629 }
}

$ttmIncomeTax = [decimal]-1.031 + [decimal]11.519 - [decimal]-4.246
$ttmPretaxIncome = [decimal]528.690 + [decimal]751.612 - [decimal]273.872
$iab2025USInternetAdvertisingBillions = [decimal]294.6
$redditFY2025USRevenueBillions = [decimal]1.785554
$repurchaseSpendNineMonths = [decimal]339.959
$repurchasedSharesNineMonths = [decimal]2.193461
$ipoTriggeredSBC2024 = [decimal]534.700
$restructuring2023 = [decimal]8.098

$peerEconomics = @(
    [pscustomobject]@{ Company = 'Reddit'; Revenue = [decimal]2.202506; OperatingIncome = [decimal]0.441984 },
    [pscustomobject]@{ Company = 'Meta'; Revenue = [decimal]200.966; OperatingIncome = [decimal]83.276 },
    [pscustomobject]@{ Company = 'Alphabet'; Revenue = [decimal]402.836; OperatingIncome = [decimal]129.039 },
    [pscustomobject]@{ Company = 'Pinterest'; Revenue = [decimal]4.2218; OperatingIncome = [decimal]0.3199 },
    [pscustomobject]@{ Company = 'Snap'; Revenue = [decimal]5.931447; OperatingIncome = [decimal]-0.532167 }
)

# Net operating assets exclude cash and marketable securities and include all other
# reported assets less all reported liabilities because the company has no funded debt.
$operatingAssetsSep2026 = @([decimal]730.083, [decimal]93.009, [decimal]11.489, [decimal]28.030, [decimal]10.086, [decimal]42.174, [decimal]13.726)
$operatingLiabilitiesSep2026 = @([decimal]110.246, [decimal]8.364, [decimal]238.598, [decimal]23.045, [decimal]0.068)
$operatingAssetsDec2025 = @([decimal]590.162, [decimal]69.012, [decimal]12.710, [decimal]20.788, [decimal]15.521, [decimal]42.174, [decimal]11.995)
$operatingLiabilitiesDec2025 = @([decimal]62.929, [decimal]7.023, [decimal]201.331, [decimal]16.191, [decimal]22.661)

function Sum-Decimal([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Get-TTM($row) {
    return [decimal]$row.FY2025 + [decimal]$row.YTD2026 - [decimal]$row.YTD2025
}

function Format-Number([decimal]$value) { return $value.ToString('N3') }
function Format-Percent([decimal]$numerator, [decimal]$denominator) {
    return (($numerator / $denominator) * [decimal]100).ToString('N2') + '%'
}

# Required arithmetic sanity test.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity test failed.' }
Write-Output "Decimal test: 1 + 2 = $known (PASS)"

foreach ($period in $wcCashEffects.Keys) {
    $investment = -1 * (Sum-Decimal $wcCashEffects[$period])
    $expected = switch ($period) {
        'FY2025' { $baseline.WorkingCapitalInvestment.FY2025 }
        'YTD2026' { $baseline.WorkingCapitalInvestment.YTD2026 }
        'YTD2025' { $baseline.WorkingCapitalInvestment.YTD2025 }
    }
    if ($investment -ne $expected) { throw "Working-capital recheck failed for $period." }
    Write-Output ("Working-capital recheck {0}: {1} (PASS)" -f $period, (Format-Number $investment))
}

Write-Output ''
Write-Output 'Baseline bridge (USD millions)'
Write-Output 'Line | FY2025 | 9M2026 | 9M2025 | TTM'
$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $row = $baseline[$line]
    $ttm[$line] = Get-TTM $row
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $line, (Format-Number $row.FY2025), (Format-Number $row.YTD2026), (Format-Number $row.YTD2025), (Format-Number $ttm[$line]))
}

$ownerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment - $otherIdentifiedReinvestmentTTM + $netBorrowingTTM
$basicShares = $basicClassAAtOctober28 + $basicClassBAtSeptember30
$grossFullyDilutedShares = $basicShares + $optionsAtSeptember30 + $unvestedRSUsAndPRSUsAtSeptember30
$excessCashAndSecurities = $cashAndSecurities - $minimumOperatingLiquidity

Write-Output ''
Write-Output 'Owner cash flow bridge (USD millions)'
Write-Output ("Net income {0} + D&A {1} - capex {2} - working-capital investment {3} - other reinvestment {4} + net borrowing {5} = {6}" -f (Format-Number $ttm.NetIncome), (Format-Number $ttm.DA), (Format-Number $ttm.Capex), (Format-Number $ttm.WorkingCapitalInvestment), (Format-Number $otherIdentifiedReinvestmentTTM), (Format-Number $netBorrowingTTM), (Format-Number $ownerCashFlow))
Write-Output ("TTM owner cash flow / gross fully diluted share: {0}" -f (($ownerCashFlow / $grossFullyDilutedShares).ToString('N2')))
Write-Output ("Basic shares {0} + options {1} + RSUs/PRSUs {2} = gross fully diluted shares {3} million" -f (Format-Number $basicShares), (Format-Number $optionsAtSeptember30), (Format-Number $unvestedRSUsAndPRSUsAtSeptember30), (Format-Number $grossFullyDilutedShares))
Write-Output ("Cash and securities {0} - operating-liquidity judgment {1} = excess assets {2}" -f (Format-Number $cashAndSecurities), (Format-Number $minimumOperatingLiquidity), (Format-Number $excessCashAndSecurities))

Write-Output ''
Write-Output 'Revenue mix, taxes, and other checks'
foreach ($line in $revenueMix.Keys) {
    $value = Get-TTM $revenueMix[$line]
    Write-Output ("TTM {0}: {1} ({2} of revenue)" -f $line, (Format-Number $value), (Format-Percent $value $ttm.Revenue))
}
Write-Output ("TTM effective tax rate: {0} / {1} = {2}" -f (Format-Number $ttmIncomeTax), (Format-Number $ttmPretaxIncome), (Format-Percent $ttmIncomeTax $ttmPretaxIncome))
Write-Output ("FY2025 U.S. revenue / FY2025 U.S. internet advertising market = {0} / {1} = {2} (upper bound, not like-for-like share)" -f $redditFY2025USRevenueBillions, $iab2025USInternetAdvertisingBillions, (Format-Percent $redditFY2025USRevenueBillions $iab2025USInternetAdvertisingBillions))
Write-Output ("Nine-month repurchase average: {0} / {1} = {2} per share" -f (Format-Number $repurchaseSpendNineMonths), (Format-Number $repurchasedSharesNineMonths), (($repurchaseSpendNineMonths / $repurchasedSharesNineMonths).ToString('N2')))
Write-Output ("FY2024 net income plus IPO-triggered SBC, before tax effect: {0} + {1} = {2}" -f (Format-Number ([decimal]-484.276)), (Format-Number $ipoTriggeredSBC2024), (Format-Number ([decimal]-484.276 + $ipoTriggeredSBC2024)))
Write-Output ("FY2023 net income plus restructuring, before tax effect: {0} + {1} = {2}" -f (Format-Number ([decimal]-90.824)), (Format-Number $restructuring2023), (Format-Number ([decimal]-90.824 + $restructuring2023)))

Write-Output ''
Write-Output 'Fiscal-year history'
Write-Output 'Year | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue'
foreach ($row in $annual) {
    $grossProfit = $row.Revenue - $row.CostRevenue
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7}" -f $row.Year, (Format-Percent $grossProfit $row.Revenue), (Format-Percent $row.OperatingIncome $row.Revenue), (Format-Percent $row.NetIncome $row.Revenue), (Format-Percent $row.DA $row.Revenue), (Format-Percent $row.Capex $row.Revenue), (Format-Percent $row.WorkingCapitalInvestment $row.Revenue), (Format-Percent $row.SBC $row.Revenue))
}

$netOperatingAssetsSep2026 = (Sum-Decimal $operatingAssetsSep2026) - (Sum-Decimal $operatingLiabilitiesSep2026)
$netOperatingAssetsDec2025 = (Sum-Decimal $operatingAssetsDec2025) - (Sum-Decimal $operatingLiabilitiesDec2025)
$averageNetOperatingAssets = ($netOperatingAssetsSep2026 + $netOperatingAssetsDec2025) / [decimal]2
$pretaxOperatingReturnProxy = $ttm.OperatingIncome / $averageNetOperatingAssets

Write-Output ''
Write-Output 'Capital-intensity checks'
Write-Output ("TTM capex/revenue: {0}" -f (Format-Percent $ttm.Capex $ttm.Revenue))
Write-Output ("TTM D&A/revenue: {0}" -f (Format-Percent $ttm.DA $ttm.Revenue))
Write-Output ("Net operating assets: Dec-2025 {0}; Sep-2026 {1}; average {2}" -f (Format-Number $netOperatingAssetsDec2025), (Format-Number $netOperatingAssetsSep2026), (Format-Number $averageNetOperatingAssets))
Write-Output ("TTM operating income / average net operating assets (pre-tax proxy): {0}" -f (($pretaxOperatingReturnProxy * [decimal]100).ToString('N1') + '%'))
Write-Output 'Caution: this proxy is distorted by rapid growth, negative working-capital funding, leases, and an unnormalized tax rate.'

Write-Output ''
Write-Output 'FY2025 peer operating economics (USD billions; consolidated, not like-for-like market shares)'
Write-Output 'Company | Revenue | Operating income | Operating margin'
foreach ($peer in $peerEconomics) {
    Write-Output ("{0} | {1} | {2} | {3}" -f $peer.Company, (Format-Number $peer.Revenue), (Format-Number $peer.OperatingIncome), (Format-Percent $peer.OperatingIncome $peer.Revenue))
}
