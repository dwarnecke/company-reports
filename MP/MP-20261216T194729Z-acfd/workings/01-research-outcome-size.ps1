# Volumes in thousand metric tonnes, USD/kg prices and USD m revenue, all in 2026 dollars.
# Input triples: finished magnets and magnet ASP, external NdPr and NdPr ASP, other revenue.
$ttm = [decimal]399.479
$historical2020 = [decimal]134.310
$historical2022 = [decimal]527.510
$historical2023 = [decimal]253.445
$historical2025 = [decimal]224.441
$magnetMarketNow = [decimal]300
$oxideMarketNow = [decimal]100
$oxideSalesNow = [decimal]3.4
$commodityTroughFactor = [decimal]0.44
$downturnTradeValueFactor = [decimal]0.56
$outcomes = @(
    @{ID='A'; Probability=0.45; MagnetMarket=450; OxideMarket=145; P5=@(7.2,95,3.3,105,100); P10=@(8.5,100,3.5,105,135)}
    @{ID='B'; Probability=0.15; MagnetMarket=450; OxideMarket=145; P5=@(7.2,82,3.3,70,85); P10=@(8.5,85,3.5,70,105)}
    @{ID='C'; Probability=0.15; MagnetMarket=480; OxideMarket=155; P5=@(7.2,112,3.3,145,128); P10=@(8.5,120,3.5,145,170)}
    @{ID='D'; Probability=0.10; MagnetMarket=450; OxideMarket=145; P5=@(8,95,3,105,110); P10=@(15,100,3.4,105,165)}
    @{ID='E'; Probability=0.08; MagnetMarket=450; OxideMarket=145; P5=@(1.3,92,4,105,56); P10=@(2.2,95,4.8,105,65)}
    @{ID='F'; Probability=0.05; MagnetMarket=450; OxideMarket=145; P5=@(1.8,95,4.5,105,85); P10=@(3,95,5.1,105,100)}
    @{ID='G'; Probability=0.02}
)

function Get-CompoundFactor([decimal]$Base, [int]$Periods) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) { $factor *= $Base }
    $factor
}

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Periods) {
    $low = [decimal]0
    $high = [decimal]2
    $ratio = $End / $Start
    for ($i = 0; $i -lt 60; $i++) {
        $mid = ($low + $high) / [decimal]2
        if ((Get-CompoundFactor $mid $Periods) -lt $ratio) { $low = $mid }
        else { $high = $mid }
    }
    ($low + $high) / [decimal]2 - [decimal]1
}

function Get-Revenue([decimal[]]$Drivers) {
    $Drivers[0] * $Drivers[1] + $Drivers[2] * $Drivers[3] + $Drivers[4]
}

if ((Get-CompoundFactor 1.1 2) -ne [decimal]1.21) { throw 'Compound factor check failed' }
$knownGrowth = Get-AnnualGrowth 100 121 2
if ($knownGrowth -lt [decimal]0.0999999 -or $knownGrowth -gt [decimal]0.1000001) {
    throw 'Annual growth check failed'
}
"Historical growth: 2020-2025 $('{0:P1}' -f (Get-AnnualGrowth $historical2020 $historical2025 5)); 2022-2025 $('{0:P1}' -f (Get-AnnualGrowth $historical2022 $historical2025 3)); 2023-2025 $('{0:P1}' -f (Get-AnnualGrowth $historical2023 $historical2025 2))"
"Today's market denominators: magnets $magnetMarketNow kt equivalent; oxides $oxideMarketNow kt equivalent. Approximate MP external oxide-equivalent share: $('{0:P1}' -f ($oxideSalesNow / $oxideMarketNow))"
$sum = [decimal]0
foreach ($outcome in $outcomes) {
    $sum += [decimal]$outcome.Probability
    if (-not $outcome.P5) { continue }
    $r5 = Get-Revenue $outcome.P5
    $r10 = Get-Revenue $outcome.P10
    $growth5 = Get-AnnualGrowth $ttm $r5 5
    $growth10 = Get-AnnualGrowth $ttm $r10 10
    $growthAfter5 = Get-AnnualGrowth $r5 $r10 5
    $magnetShare = [decimal]$outcome.P10[0] / [decimal]$outcome.MagnetMarket
    $oxideShare = [decimal]$outcome.P10[2] / [decimal]$outcome.OxideMarket
    $troughPrice = [decimal]$outcome.P5[3] * $commodityTroughFactor
    '{0}: P5 {1:F1} ({2:P1}), P10 {3:F1} ({4:P1}), P5-P10 {5:P1}; magnet share {6:P2}; oxide share {7:P2}; trough NdPr ${8:F1}/kg; industry turnover index {9:P0}' -f $outcome.ID,$r5,$growth5,$r10,$growth10,$growthAfter5,$magnetShare,$oxideShare,$troughPrice,$downturnTradeValueFactor
}
if ($sum -ne [decimal]1) { throw "Probabilities sum to $sum" }
"Probability sum: $sum"
