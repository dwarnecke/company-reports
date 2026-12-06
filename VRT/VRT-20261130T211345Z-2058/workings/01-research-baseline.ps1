$ErrorActionPreference = 'Stop'

# USD millions, except share counts. Cash uses are entered as positive amounts.
# 2025 Form 10-K, 2026 Q3 Form 10-Q, and 2023 Form 10-K.
$series = @(
    [pscustomobject]@{ Period = 'FY2025'; Sales = 10229.9d; ProductSales = 8390.6d; ServiceSales = 1839.3d; ProductCost = 5447.2d; ServiceCost = 1067.5d; EBIT = 1829.7d; Pretax = 1741.9d; Tax = 409.1d; NetIncome = 1332.8d; Dep = 97.1d; Amort = 211.5d; IntangibleAmort = 200.4d; Capex = 220.0d; Software = 6.4d; WcCash = 339.3d; WcTaxCash = -67.4d; DeferredRevenueCash = 717.5d; SBC = 45.9d; Acquisitions = 1184.8d; Affiliates = 0d; EngineeringRD = 441.7d; CFO = 2113.8d; Restructuring = 54.5d },
    [pscustomobject]@{ Period = '9M2025'; Sales = 7349.9d; ProductSales = 6030.1d; ServiceSales = 1319.8d; ProductCost = 3980.8d; ServiceCost = 775.3d; EBIT = 1249.8d; Pretax = 1178.7d; Tax = 291.5d; NetIncome = 887.2d; Dep = 70.9d; Amort = 149.4d; IntangibleAmort = 141.1d; Capex = 126.7d; Software = 4.7d; WcCash = -166.7d; WcTaxCash = -73.8d; DeferredRevenueCash = 49.4d; SBC = 38.7d; Acquisitions = 195.7d; Affiliates = 0d; EngineeringRD = 320.0d; CFO = 1108.9d; Restructuring = 33.7d },
    [pscustomobject]@{ Period = '9M2026'; Sales = 10236.6d; ProductSales = 8419.6d; ServiceSales = 1817.0d; ProductCost = 5307.7d; ServiceCost = 1050.9d; EBIT = 2061.8d; Pretax = 2053.1d; Tax = 400.7d; NetIncome = 1652.4d; Dep = 106.7d; Amort = 224.7d; IntangibleAmort = 216.6d; Capex = 425.0d; Software = 5.3d; WcCash = 540.5d; WcTaxCash = 80.1d; DeferredRevenueCash = 2312.9d; SBC = 50.5d; Acquisitions = 278.1d; Affiliates = 29.0d; EngineeringRD = 416.6d; CFO = 2660.6d; Restructuring = -8.6d },
    [pscustomobject]@{ Period = 'FY2024'; Sales = 8011.8d; ProductSales = 6393.5d; ServiceSales = 1618.3d; ProductCost = 4099.4d; ServiceCost = 978.2d; EBIT = 1367.4d; Pretax = 765.4d; Tax = 269.6d; NetIncome = 495.8d; Dep = 81.6d; Amort = 195.4d; IntangibleAmort = 184.2d; Capex = 167.0d; Software = 17.1d; WcCash = 114.1d; WcTaxCash = 42.8d; DeferredRevenueCash = 434.5d; SBC = 34.6d; Acquisitions = 17.6d; Affiliates = 0d; EngineeringRD = 367.6d; CFO = 1319.3d; Restructuring = 5.3d },
    [pscustomobject]@{ Period = 'FY2023'; Sales = 6863.2d; ProductSales = 5406.1d; ServiceSales = 1457.1d; ProductCost = 3575.7d; ServiceCost = 887.0d; EBIT = 872.2d; Pretax = 533.7d; Tax = 73.5d; NetIncome = 460.2d; Dep = 74.3d; Amort = 196.7d; IntangibleAmort = 181.3d; Capex = 127.9d; Software = 6.7d; WcCash = 66.7d; WcTaxCash = 45.2d; DeferredRevenueCash = 274.2d; SBC = 25.0d; Acquisitions = 28.8d; Affiliates = 0d; EngineeringRD = 303.5d; CFO = 900.5d; Restructuring = 28.6d },
    [pscustomobject]@{ Period = 'FY2022'; Sales = 5691.5d; ProductSales = 4335.3d; ServiceSales = 1356.2d; EBIT = 223.4d; Pretax = 167.0d; Tax = 90.4d; NetIncome = 76.6d; Dep = 72.0d; Amort = 230.4d; IntangibleAmort = 215.8d; Capex = 100.0d; Software = 11.0d; WcCash = -449.2d; WcTaxCash = -11.6d; DeferredRevenueCash = 67.6d; SBC = 24.7d; Acquisitions = 5.0d; CFO = -152.8d; Restructuring = 0.7d },
    [pscustomobject]@{ Period = 'FY2021'; Sales = 4998.1d; ProductSales = 3694.6d; ServiceSales = 1303.5d; EBIT = 259.9d; Pretax = 166.2d; Tax = 46.6d; NetIncome = 119.6d; Dep = 69.1d; Amort = 157.9d; IntangibleAmort = 144.3d; Capex = 73.4d; Software = 11.2d; WcCash = -132.8d; WcTaxCash = -8.8d; DeferredRevenueCash = 55.3d; SBC = 23.2d; Acquisitions = 1163.7d; CFO = 210.9d; Restructuring = 1.4d }
)
$cash = 3512.9d
$shortTermInvestments = 198.8d
$debtPrincipal = @(850.0d, 600.0d, 500.0d, 500.0d, 500.0d, 5.2d)
$uigUpfront = 1450.0d
$uigQuotedMultiple = 13d
$basicShares = 385060421d
$quarterIncrementalShares = 7686353d
$declaredDividend = 0.10d
$warrantLoss2024 = 449.2d
$warrantLoss2023 = 157.9d
$segment2025 = @(1714.3d, 222.1d, 377.4d)
$corporate2025 = 271.7d
$fxCost2025 = 12.0d
$septemberEarnouts = @(239.6d, 29.1d)
$septemberLeases = @(88.7d, 339.7d)
$identifiedIntangibles2025 = @(445.2d, 107.6d)
$engineeringRD2022 = 282.0d
$engineeringRD2021 = 266.4d
$nineMonthNoncashEarnout = 96.1d
$nineMonthDealCosts = 6.9d
$nineMonthInvestmentMark = 18.1d

if ((100.1d + 50.2d - 40.3d) -ne 110.0d) {
    throw 'Decimal bridge failed the known-value check.'
}

$year, $priorNine, $currentNine = $series[0..2]
$trailing = [ordered]@{ Period = 'TTM Sep 2026' }
foreach ($property in $year.PSObject.Properties | Where-Object Name -ne 'Period') {
    $metric = $property.Name
    $trailing[$metric] = $year.$metric + $currentNine.$metric - $priorNine.$metric
}

foreach ($period in @([pscustomobject]$trailing) + $series) {
    $dAndA = $period.Dep + $period.Amort
    $wcInvestment = -$period.WcCash
    $wcInvestmentExTax = $period.WcTaxCash - $period.WcCash
    $wcInvestmentExTaxAndAdvances = $wcInvestmentExTax + $period.DeferredRevenueCash
    $cashAfterCapexAndSoftware = $period.CFO - $period.Capex - $period.Software
    $operatingMargin = 100d * $period.EBIT / $period.Sales
    $effectiveTaxRate = 100d * $period.Tax / $period.Pretax
    $serviceMix = 100d * $period.ServiceSales / $period.Sales
    Write-Output "`n$($period.Period)"
    $period | Format-List | Out-String | Write-Output
    'D&A {0:N1}; EBIT margin {1:N2}%; effective tax rate {2:N2}%; service sales mix {3:N2}%' -f $dAndA, $operatingMargin, $effectiveTaxRate, $serviceMix
    'WC investment {0:N1}; ex tax {1:N1}; ex tax and deferred revenue {2:N1}; CFO less capex and software {3:N1}' -f $wcInvestment, $wcInvestmentExTax, $wcInvestmentExTaxAndAdvances, $cashAfterCapexAndSoftware
    if ($null -ne $period.ProductCost) {
        'Gross margin product {0:N2}%; service {1:N2}%' -f (100d * ($period.ProductSales - $period.ProductCost) / $period.ProductSales), (100d * ($period.ServiceSales - $period.ServiceCost) / $period.ServiceSales)
    }
}

[decimal]$grossDebt = 0d
foreach ($principal in $debtPrincipal) { $grossDebt += $principal }
$liquidAssets = $cash + $shortTermInvestments
$netCash = $liquidAssets - $grossDebt
$netDebtAfterUig = $uigUpfront - $netCash
$unallocated = -($corporate2025 + $fxCost2025 + $year.IntangibleAmort)
if (($segment2025[0] + $segment2025[1] + $segment2025[2] + $unallocated) -ne $year.EBIT) {
    throw 'FY2025 segment operating profit does not reconcile.'
}
if (($trailing.Pretax - $trailing.Tax) -ne $trailing.NetIncome) {
    throw 'Trailing net income does not reconcile to pretax income less taxes.'
}
"`nBalance sheet and normalization bridges"
'Gross principal {0:N1}; liquid assets {1:N1}; Sep net cash {2:N1}; net debt after UIG upfront only {3:N1}' -f $grossDebt, $liquidAssets, $netCash, $netDebtAfterUig
'Sep pre-UIG recorded earnouts {0:N1}; after-UIG net debt plus pre-UIG earnouts {1:N1}; Sep current operating plus all long-term lease liabilities {2:N1}' -f ($septemberEarnouts[0] + $septemberEarnouts[1]), ($netDebtAfterUig + $septemberEarnouts[0] + $septemberEarnouts[1]), ($septemberLeases[0] + $septemberLeases[1])
'Approximate 2027 UIG EBITDA implied by announced multiple {0:N1}' -f ($uigUpfront / $uigQuotedMultiple)
'Point-in-time diluted share proxy {0:N0}; declared dividend estimate in USD millions {1:N1}' -f ($basicShares + $quarterIncrementalShares), ($basicShares * $declaredDividend / 1000000d)
'FY2025 unallocated EBIT bridge {0:N1}; warrant-only net income FY2024 {1:N1} and FY2023 {2:N1}' -f $unallocated, ($series[3].NetIncome + $warrantLoss2024), ($series[4].NetIncome + $warrantLoss2023)
'FY2025 identifiable intangibles from PurgeRite and Great Lakes {0:N1}; prior-cycle R&D FY2022 {1:N1} and FY2021 {2:N1}' -f ($identifiedIntangibles2025[0] + $identifiedIntangibles2025[1]), $engineeringRD2022, $engineeringRD2021
'Trailing EBIT excluding restructuring, the specified earnout remeasurement and nine-month deal fees {0:N1}; profit before tax less nine-month investment mark {1:N1}' -f ($trailing.EBIT + $trailing.Restructuring + $nineMonthNoncashEarnout + $nineMonthDealCosts), ($trailing.Pretax - $nineMonthInvestmentMark)
