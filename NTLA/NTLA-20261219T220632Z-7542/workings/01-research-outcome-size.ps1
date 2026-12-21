$ErrorActionPreference = 'Stop'

# USD millions and annual treatments, as described in the research Size table.
$revenueBaseline = [decimal]'52.887'
$fy2023 = [decimal]'36.275'
$fy2024 = [decimal]'57.877'
$fy2025 = [decimal]'67.671'
# Bank of Japan December 18, 2026, 17:00 midpoint. Takeda filed JPY millions.
$yenPerDollar = [decimal]'161.14'
$takhzyroFy2026 = [decimal]223924
$takhzyroSep2026HalfYear = [decimal]115552
$takhzyroSep2025HalfYear = [decimal]113298
$marketVolumes = @(
    @{ Name = 'HAE'; Now = 10000; PriceNow = '0.29'; OtherNow = 600; Year10 = 13000; Price10 = '0.29'; Other10 = 730 },
    @{ Name = 'ATTR-CM'; Now = 60000; PriceNow = '0.155'; OtherNow = 200; Year10 = 100000; Price10 = '0.11'; Other10 = 500 },
    @{ Name = 'ATTRv-PN'; Now = 5000; PriceNow = '0.20'; OtherNow = 0; Year10 = 12000; Price10 = '0.15'; Other10 = 0 }
)
$products = @{
    HaeDirect = @{ Units5 = 900; Price5 = '0.90'; Units10 = 550; Price10 = '0.78'; Booked = '1.00'; MarketNow = 3500; Market10 = 4500 }
    HaeLicense = @{ Units5 = 350; Price5 = '0.75'; Units10 = 230; Price10 = '0.65'; Booked = '0.10'; MarketNow = 3500; Market10 = 4500 }
    Cm = @{ Units5 = 2500; Price5 = '0.30'; Units10 = 6000; Price10 = '0.24'; Booked = '1.00'; MarketNow = 9500; Market10 = 11500 }
    Pn = @{ Units5 = 600; Price5 = '0.55'; Units10 = 700; Price10 = '0.45'; Booked = '1.00'; MarketNow = 1000; Market10 = 1800 }
}
$outcomes = @(
    @{ ID = 'A'; Probability = '0.30'; Products = @('HaeDirect') },
    @{ ID = 'B'; Probability = '0.25'; Products = @('HaeDirect', 'Cm', 'Pn') },
    @{ ID = 'C'; Probability = '0.20'; Products = @('HaeDirect', 'Pn') },
    @{ ID = 'D'; Probability = '0.10'; Products = @('HaeLicense') },
    @{ ID = 'E'; Probability = '0.06'; Products = @('Cm', 'Pn') },
    @{ ID = 'F'; Probability = '0.04'; Products = @('Pn') },
    @{ ID = 'G'; Probability = '0.05'; Products = @() }
)

function Get-CompoundGrowthPercent([decimal]$from, [decimal]$to, [int]$years) {
    if ($from -le 0 -or $to -le 0) { throw 'CAGR requires positive endpoints.' }
    [decimal]$target = $to / $from
    [decimal]$low = 0
    [decimal]$high = $target + 1
    for ($step = 0; $step -lt 60; $step++) {
        [decimal]$mid = ($low + $high) / 2
        [decimal]$factor = 1
        for ($year = 0; $year -lt $years; $year++) { $factor *= $mid }
        if ($factor -lt $target) { $low = $mid } else { $high = $mid }
    }
    return [decimal]::Round((($low + $high) / 2 - 1) * 100, 2)
}

$check = Get-CompoundGrowthPercent -from 100 -to ([decimal]'121.00') -years 2
if ($check -ne 10) { throw 'CAGR self-check failed.' }
'Decimal CAGR test passed (100 to 121 over two years = 10.00%).'

[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) { $probabilitySum += [decimal]$outcome.Probability }
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to one.' }
"Probability sum: $probabilitySum"
"Signed revenue growth FY2024, FY2025: $(Get-CompoundGrowthPercent $fy2023 $fy2024 1)%, $(Get-CompoundGrowthPercent $fy2024 $fy2025 1)%"
"Revenue CAGR FY2023 to FY2025: $(Get-CompoundGrowthPercent $fy2023 $fy2025 2)%"
"Takeda Takhzyro FY ending March 2026 sales in USD millions: $([decimal]::Round($takhzyroFy2026 / $yenPerDollar, 2))"
"Takeda Takhzyro TTM September 2026 sales in USD millions: $([decimal]::Round(($takhzyroFy2026 + $takhzyroSep2026HalfYear - $takhzyroSep2025HalfYear) / $yenPerDollar, 2))"

$markets = foreach ($market in $marketVolumes) {
    [pscustomobject]@{
        Market = $market.Name
        Today = [decimal]$market.Now * [decimal]$market.PriceNow + [decimal]$market.OtherNow
        Period10 = [decimal]$market.Year10 * [decimal]$market.Price10 + [decimal]$market.Other10
    }
}
$markets | ConvertTo-Csv -NoTypeInformation

$lines = foreach ($productName in $products.Keys | Sort-Object) {
    $p = $products[$productName]
    [decimal]$sales5 = [decimal]$p.Units5 * [decimal]$p.Price5
    [decimal]$sales10 = [decimal]$p.Units10 * [decimal]$p.Price10
    [pscustomobject]@{
        Product = $productName
        Booked5 = $sales5 * [decimal]$p.Booked
        Booked10 = $sales10 * [decimal]$p.Booked
        MarketNow = $p.MarketNow
        Market10 = $p.Market10
        ProductMarketShare10Pct = [decimal]::Round($sales10 / [decimal]$p.Market10 * 100, 2)
    }
}
$lines | ConvertTo-Csv -NoTypeInformation

$totals = foreach ($outcome in $outcomes) {
    [decimal]$p5 = 0
    [decimal]$p10 = 0
    foreach ($productName in $outcome.Products) {
        $product = $lines | Where-Object Product -eq $productName
        $p5 += $product.Booked5
        $p10 += $product.Booked10
    }
    if ($outcome.Products.Count -eq 0) {
        [pscustomobject]@{ ID = $outcome.ID; Revenue5 = 'N/A'; Revenue10 = 'N/A'; CAGR0to5 = 'N/A'; CAGR0to10 = 'N/A'; CAGR5to10 = 'N/A' }
        continue
    }
    [pscustomobject]@{
        ID = $outcome.ID
        Revenue5 = $p5
        Revenue10 = $p10
        CAGR0to5 = Get-CompoundGrowthPercent $revenueBaseline $p5 5
        CAGR0to10 = Get-CompoundGrowthPercent $revenueBaseline $p10 10
        CAGR5to10 = Get-CompoundGrowthPercent $p5 $p10 5
    }
}
$totals | ConvertTo-Csv -NoTypeInformation
