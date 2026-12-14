# USD millions. Raw figures from the FY2026 earnings release exhibit and FY2025/FY2022 Forms 10-K.
$years = 2020, 2021, 2022, 2023, 2024, 2025, 2026
$rev = [decimal[]]('3532.157','3620.684','3632.661','4386.549','4014.955','4769.507','6466.491')
$ebit = [decimal[]]('486.964','495.356','222.808','357.545','166.617','197.531','965.486')
$netIncome = [decimal[]]('361.291','500.196','152.902','254.827','83.956','123.338','848.611')
$depn = [decimal[]]('93.908','96.233','95.922','92.564','92.846','104.133','140.459')
$amort = [decimal[]]('38.619','36.033','44.281','49.616','40.624','36.205','50.186')
$sbc = [decimal[]]('67.758','84.336','105.131','130.455','156.404','184.525','226.948')
$capex = [decimal[]]('82.667','79.550','90.818','106.197','136.641','140.801','259.797')
$arCash = [decimal[]]('-17.299','-174.377','-47.069','-94.565','80.313','-98.743','-285.568')
$inventoryCash = [decimal[]]('-25.044','-47.567','-589.113','-132.497','153.021','-53.602','-197.037')
$prepaidCash = [decimal[]]('-38.998','-19.691','-58.996','-51.965','-198.910','86.204','-347.028')
$payableCash = [decimal[]]('-117.931','162.134','100.327','-138.469','64.255','226.486','247.570')
$deferredCash = [decimal[]]('2.519','16.822','26.380','27.412','9.884','63.760','-7.386')
$leaseAssetChange = [decimal[]]('16.787','16.632','16.453','14.190','11.837','11.613','10.730')
$leaseLiabilityChange = [decimal[]]('-19.896','-22.104','-20.096','-20.857','-17.640','-15.883','-14.035')
$acquisition = [decimal[]]('28.300','0','62.043','230.048','0','231.100','87.652')
$operatingCash = [decimal[]]('493.654','541.646','-167.756','168.332','514.532','806.093','943.882')
$rd = [decimal[]]('529.888','536.666','624.656','750.559','767.497','848.329','944.210')
$impairmentRestructuring = [decimal[]]('22.652','29.565','33.824','23.834','24.592','112.113','12.825')
$inventoryReserve = [decimal[]]('24.701','17.850','16.184','29.464','77.341','48.424','187.252')
$productRevenue26 = [decimal]'5382.943'
$productCost26 = [decimal]'3099.384'
$serviceRevenue26 = [decimal]'1083.548'
$serviceCost26 = [decimal]'563.278'
$inventoryMarginImpact26 = [decimal]'0.01'
$iprdAbandonment25 = [decimal]'89.1'
$concentratedCustomerShare26 = [decimal]'0.38'

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed' }
$rows = for ($i = 0; $i -lt $years.Count; $i++) {
    $wc = -($arCash[$i] + $inventoryCash[$i] + $prepaidCash[$i] + $payableCash[$i] + $deferredCash[$i])
    [pscustomobject]@{
        Year = $years[$i]; Revenue = $rev[$i]; EBIT = $ebit[$i]; NI = $netIncome[$i]
        MarginPct = [decimal]::Round(100 * $ebit[$i] / $rev[$i], 3)
        DA = $depn[$i] + $amort[$i]; Capex = $capex[$i]; SBC = $sbc[$i]
        WC = $wc; WCInclLease = $wc - $leaseAssetChange[$i] - $leaseLiabilityChange[$i]
        Acq = $acquisition[$i]; RD = $rd[$i]; CFO = $operatingCash[$i]
        FCF = $operatingCash[$i] - $capex[$i]; Restructuring = $impairmentRestructuring[$i]
        InventoryProvision = $inventoryReserve[$i]
    }
}
$rows | Format-Table -AutoSize | Out-String -Width 240
"2020-23 average annual margin: {0:N2}%" -f (($rows[0].MarginPct + $rows[1].MarginPct + $rows[2].MarginPct + $rows[3].MarginPct) / 4)
"2023-25 average annual margin: {0:N2}%" -f (($rows[3].MarginPct + $rows[4].MarginPct + $rows[5].MarginPct) / 3)
"FY2026 gross profit per dollar, product {0:P2}, services {1:P2}" -f (1 - $productCost26 / $productRevenue26),(1 - $serviceCost26 / $serviceRevenue26)
"FY2026 operating cash less capex and supplier advances: {0:N3}" -f ($rows[6].FCF - [decimal]'120')
"Illustrative FY26 EBIT and margin after incremental inventory charge: {0:N3}, {1:P2}" -f ($ebit[6] + $rev[6] * $inventoryMarginImpact26),(($ebit[6] + $rev[6] * $inventoryMarginImpact26) / $rev[6])
"FY25 EBIT and margin before specific IPRD abandonment: {0:N3}, {1:P2}" -f ($ebit[5] + $iprdAbandonment25),(($ebit[5] + $iprdAbandonment25) / $rev[5])
"FY26 approximate revenue from the two largest customers: {0:N3}" -f ($rev[6] * $concentratedCustomerShare26)
