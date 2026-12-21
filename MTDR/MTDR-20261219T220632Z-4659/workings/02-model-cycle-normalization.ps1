param()
$ErrorActionPreference = 'Stop'

# EIA annual WTI and Henry Hub spot prices, 2014 through 2025.
# These are used as shocks around each branch's structural price level.
$wti = [decimal[]]@(93.17,48.66,43.29,50.80,65.23,56.99,39.16,68.13,94.90,77.58,76.63,65.39)
$henry = [decimal[]]@(4.37,2.62,2.52,2.99,3.15,2.56,2.03,3.89,6.45,2.53,2.19,3.52)
$productionTax = [decimal]0.073
$serviceCostResponse = [decimal]0.18
$oilBasis = [decimal]2
$days = [decimal]366
$factor = [decimal]1
1..9 | ForEach-Object { $factor *= [decimal]1.02 }

[decimal]$wtiMean = 0
[decimal]$henryMean = 0
foreach ($price in $wti) { $wtiMean += $price/$wti.Count }
foreach ($price in $henry) { $henryMean += $price/$henry.Count }
if (($wti.Count -ne $henry.Count) -or ($wtiMean -le $wti[6])) { throw 'Check the annual source series.' }

$model = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Data -Final
foreach ($outcome in $model.Outcomes | Where-Object ID -Ne G) {
    $row = $outcome.Rows[9]
    [decimal]$sales = 0
    [decimal]$ebit = 0
    [decimal]$capex = 0
    for ($i = 0; $i -lt $wti.Count; $i++) {
        $wtiShock = $wti[$i]/$wtiMean - 1
        $gasShock = $henry[$i]/$henryMean - 1
        $oilRevenueChange = $row.Oil*$days/1000*($row.OilPrice+$oilBasis*$factor)*$wtiShock
        $gasRevenueChange = $row.ResidueSales*$gasShock + $row.NGLSales*$wtiShock
        $revenueChange = $oilRevenueChange + $gasRevenueChange
        $sales += $row.Sales + $revenueChange
        $ebit += $row.EBIT + $revenueChange*(1-$productionTax)
        $capex += $row.Capex*(1+$serviceCostResponse*$wtiShock)
    }
    $cycleMargin = $ebit/$sales
    $capexRatio = $capex/$sales
    if ([math]::Abs($cycleMargin-$row.EBIT/$row.Sales) -gt [decimal]0.000000001) {
        throw "Cycle normalization did not reconcile for $($row.ID)."
    }
    '{0} | P10 and cycle EBIT {1:P2} | P10 and cycle common capex/sales {2:P2}' -f
        $row.ID,$cycleMargin,$capexRatio
}
