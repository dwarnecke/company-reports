# Adobe research size arithmetic. Financial and market amounts are USD billions.
[decimal]$revenue26 = 26.642
[decimal]$revenue25 = 23.769
[decimal]$revenue24 = 21.505
[decimal]$revenue23 = 19.409
[decimal]$revenue21 = 15.785
[decimal]$revenue20 = 12.868
[decimal]$revenue17 = 7.302
[decimal]$revenue13 = 4.0552
[decimal]$revenue12 = 4.4037
[decimal]$autodesk26 = 7.206
[decimal]$autodesk17 = 2.031
[decimal]$currentCreativity = 11.89
[decimal]$currentCxo = 6.39
[decimal]$contentMarket26 = 41.1
[decimal]$cxMarket26 = 16.56
[decimal]$netLegacyAdjacentMarket26 = 7.34
[decimal]$censusSoftware08 = 144.248
[decimal]$censusSoftware09 = 142.237
[decimal]$adobe08 = 3.580
[decimal]$adobe09 = 2.946

$outcomes = @(
    @{ID='A'; Probability=[decimal]'0.50'; P5=[decimal[]](14,11,9.5,.5); P10=[decimal[]](18,15,12.5,.5); Market10=[decimal[]](80,45,10)},
    @{ID='B'; Probability=[decimal]'0.20'; P5=[decimal[]](17,12,14,1); P10=[decimal[]](25,17,25,1); Market10=[decimal[]](105,55,15)},
    @{ID='C'; Probability=[decimal]'0.30'; P5=[decimal[]](8.5,8.5,7.5,.5); P10=[decimal[]](6.5,10,10,.5); Market10=[decimal[]](65,42,8)}
)

function Get-AnnualGrowth {
    param([decimal]$Start, [decimal]$End, [int]$Years)

    [decimal]$target = $End / $Start
    [decimal]$lower = 0
    [decimal]$upper = 1 + $target
    if ($Years -eq 1) { return $target - 1 }

    for ($step = 0; $step -lt 50; $step++) {
        [decimal]$midpoint = ($lower + $upper) / 2
        [decimal]$product = 1
        for ($period = 0; $period -lt $Years; $period++) { $product *= $midpoint }
        if ($product -gt $target) { $upper = $midpoint }
        else { $lower = $midpoint }
    }
    return ($lower + $upper) / 2 - 1
}

function Sum-Decimal {
    param([decimal[]]$Amounts)
    [decimal]$total = 0
    foreach ($amount in $Amounts) { $total += $amount }
    return $total
}

function Format-Percent {
    param([decimal]$Rate)
    return [decimal]::Round($Rate * 100, 2)
}

if ((Format-Percent (Get-AnnualGrowth 100 121 2)) -ne 10) { throw 'CAGR arithmetic check failed.' }
$probabilitySum = Sum-Decimal -Amounts ($outcomes | ForEach-Object { $_["Probability"] })
if ($probabilitySum -ne 1) { throw "Probabilities must sum to one. Actual: $probabilitySum" }

$market26 = $contentMarket26 + $cxMarket26 + $netLegacyAdjacentMarket26
$currentShare = ($currentCreativity + $currentCxo) / $market26

$history = [ordered]@{
    CheckCagrPct = Format-Percent (Get-AnnualGrowth 100 121 2)
    ProbabilitySum = $probabilitySum
    AdobeFY26GrowthPct = Format-Percent (Get-AnnualGrowth $revenue25 $revenue26 1)
    AdobeFY25GrowthPct = Format-Percent (Get-AnnualGrowth $revenue24 $revenue25 1)
    AdobeFY24GrowthPct = Format-Percent (Get-AnnualGrowth $revenue23 $revenue24 1)
    AdobeFY23toFY26CagrPct = Format-Percent (Get-AnnualGrowth $revenue23 $revenue26 3)
    AdobeFY21toFY26CagrPct = Format-Percent (Get-AnnualGrowth $revenue21 $revenue26 5)
    AdobeFY12toFY17CagrPct = Format-Percent (Get-AnnualGrowth $revenue12 $revenue17 5)
    AdobeFY13toFY17CagrPct = Format-Percent (Get-AnnualGrowth $revenue13 $revenue17 4)
    AdobeFY17toFY26CagrPct = Format-Percent (Get-AnnualGrowth $revenue17 $revenue26 9)
    AdobeFY08toFY09GrowthPct = Format-Percent (Get-AnnualGrowth $adobe08 $adobe09 1)
    CensusSoftwareFY08to09GrowthPct = Format-Percent (Get-AnnualGrowth $censusSoftware08 $censusSoftware09 1)
    AdobeFY20Revenue = $revenue20
    AutodeskFY17toFY26CagrPct = Format-Percent (Get-AnnualGrowth $autodesk17 $autodesk26 9)
    Market26 = $market26
    AdobeShare26Pct = Format-Percent $currentShare
}
$history.GetEnumerator() | Format-Table -AutoSize

foreach ($case in $outcomes) {
    $year5Revenue = Sum-Decimal $case.P5
    $year10Revenue = Sum-Decimal $case.P10
    $year10Market = Sum-Decimal $case.Market10
    [pscustomobject]@{
        ID = $case.ID
        Probability = $case.Probability
        Period5Revenue = $year5Revenue
        Period10Revenue = $year10Revenue
        Cagr0To5Pct = Format-Percent (Get-AnnualGrowth $revenue26 $year5Revenue 5)
        Cagr0To10Pct = Format-Percent (Get-AnnualGrowth $revenue26 $year10Revenue 10)
        Cagr5To10Pct = Format-Percent (Get-AnnualGrowth $year5Revenue $year10Revenue 5)
        Market10 = $year10Market
        MarketCagrPct = Format-Percent (Get-AnnualGrowth $market26 $year10Market 10)
        Share10Pct = Format-Percent (($case.P10[0] + $case.P10[2]) / $year10Market)
    } | Format-List
}


