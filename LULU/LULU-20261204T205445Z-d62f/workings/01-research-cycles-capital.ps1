$ErrorActionPreference = 'Stop'

# U.S. Census AIES and MRTS, BEA PCE, Federal Reserve G.17, lululemon annual reports.
$storeSales = @(@(215.647d,199.441d,223.159d),@(257.062681d,188.844023d,272.856390d))
$storeGrossProfit = @(@(96.452d,84.840d),@(120.415909d,79.695531d))
$prices = @(@(96.283d,96.346d),@(98.822d,93.826d))
$quantity = @(@(83.556d,79.269d),@(419.079d,384.154d))
$inventories = @(@(45.946d,39.315d),@(50.042d,41.986d))
$capacity = @(@(81.4394d,68.0861d),@(71.4631d,50.7118d))
$historicRevenue = @(@(269.942d,353.488d,452.898d),@(3979.296d,4401.879d,6256.617d))
$historicEBIT = @(@(51.551d,56.564d,86.546d),@(889.110d,819.986d,1333.355d))
$historicNetIncome = @(@(30.843d,39.363d,58.281d),@(645.596d,588.913d,975.322d))
$historicCapex = @(@(29.126d,40.530d,15.497d),@(283.048d,229.226d,394.502d))
$historicDA2007To2009 = @(8.291d,15.823d,20.832d)
$historicSBC = @(@(5.947d,6.532d,5.616d),@(45.593d,50.797d,69.137d))
$historicWC2019To2021 = @(
    @(-117.591d,-53.754d,-14.810d,4.678d,25.326d,33.289d),
    @(-96.548d,-70.999d,82.663d,99.161d,-6.692d,47.962d),
    @(-323.609d,-82.404d,117.655d,103.878d,75.273d,71.441d)
)
$equity = @(4232.081d,4324.047d,4961.840d)
$cash = @(2243.971d,1984.336d,1807.202d)
$tax = @((761.461d / 2576.077d),(659.784d / 2238.967d))
$ebit = @(2505.697d,2210.615d)
$leaseCostFY25 = 606.225d
$daFY25 = 496.228d
$leaseLiabilities = @(366.649d,1774.478d)
$shares = @(126222000d,121282000d,116496000d,110710025d)
$buybackShares = @(1482000d,5147000d,4964000d,4918000d)
$buybackCash = @(558.652d,1636.879d,1178.349d,695.105d)

function Get-Change([decimal] $Peak, [decimal] $Trough) {
    return [decimal]::Round(100d * ($Trough / $Peak - 1d), 2)
}

if ((Get-Change 200d 150d) -ne -25d) { throw 'Known calculation failed.' }
Write-Output 'Known calculation passed: 200 to 150 is a 25% decline.'
for ($i = 0; $i -lt 2; $i++) {
    $margins = @(
        for ($j = 0; $j -lt 3; $j++) { 100d * $historicEBIT[$i][$j] / $historicRevenue[$i][$j] }
    )
    "Downturn $i. Sales change $(Get-Change $storeSales[$i][0] $storeSales[$i][1])%. Prices $(Get-Change $prices[$i][0] $prices[$i][1])%. Quantity $(Get-Change $quantity[$i][0] $quantity[$i][1])%. Inventory $(Get-Change $inventories[$i][0] $inventories[$i][1])%."
    $peakGrossMargin = 100d * $storeGrossProfit[$i][0] / $storeSales[$i][0]
    $troughGrossMargin = 100d * $storeGrossProfit[$i][1] / $storeSales[$i][1]
    "Gross margins at clothing stores $([decimal]::Round($peakGrossMargin,2))% and $([decimal]::Round($troughGrossMargin,2))%. Capacity change $($capacity[$i][1] - $capacity[$i][0]) pp."
    "Company margins: $([decimal]::Round($margins[0],2))%, $([decimal]::Round($margins[1],2))%, $([decimal]::Round($margins[2],2))%. Mean $([decimal]::Round(($margins[0] + $margins[1] + $margins[2])/3d,2))%."
}
for ($i = 0; $i -lt 2; $i++) {
    $averageCapital = ($equity[$i] - $cash[$i] + $equity[$i+1] - $cash[$i+1])/2d
    $nopat = $ebit[$i] * (1d - $tax[$i])
    "FY index $i post-rent return proxy: $([decimal]::Round(100d*$nopat/$averageCapital,1))%. Average capital $averageCapital, NOPAT $([decimal]::Round($nopat,3))."
}
"FY25 illustrative rent coverage: $([decimal]::Round(($ebit[1] + $daFY25 + $leaseCostFY25)/$leaseCostFY25,2))x."
"Latest operating lease liabilities: $($leaseLiabilities[0]+$leaseLiabilities[1]) million."
"Net decline in economic shares from FY23 close to August 28, 2026: $(Get-Change $shares[0] $shares[3])%."
foreach ($period in $historicWC2019To2021) {
    $change = 0d
    foreach ($amount in $period) { $change -= $amount }
    "Historical working-capital investment: $change million."
}
for ($i = 0; $i -lt $buybackShares.Length; $i++) {
    "Buyback all-in price for period ${i}: $([decimal]::Round($buybackCash[$i] * 1000000d / $buybackShares[$i], 2)) dollars."
}
