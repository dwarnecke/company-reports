# USD billions, except average selling price (USD) and garment volume (billions).
$trailingRevenue = [decimal]10.871429
$fy2018Revenue = [decimal]3.288319
$fy2021Revenue = [decimal]6.256617
$fy2023Revenue = [decimal]9.619278
$fy2024Revenue = [decimal]10.588126
$fy2025Revenue = [decimal]11.102600
$fy25ApparelRevenue = [decimal]6.995365 + [decimal]2.663986
$nineMonth26ApparelRevenue = [decimal]4.591558 + [decimal]1.766710
$nineMonth25ApparelRevenue = [decimal]4.727445 + [decimal]1.765627
$market2025 = [decimal]220.350
$marketFirstYearGrowth = [decimal]0.0542
$marketLaterGrowth = [decimal]0.05
$units2025 = [decimal]6.332
$unitFirstYearGrowth = [decimal]0.0275
$unitLaterGrowth = [decimal]0.025
$broadMarketToday = [decimal]1900
$broadMarketGrowth = [decimal]0.03
$todayPrice = @([decimal]70,[decimal]90)
$paths = @(
    [pscustomobject]@{Id='A'; P=[decimal]0.35; Five=@(8.2,3.5,2.6); Ten=@(10.2,5.6,4.7); ASP=@(75,95)}
    [pscustomobject]@{Id='B'; P=[decimal]0.40; Five=@(7.5,2.2,1.8); Ten=@(8.9,3.0,2.8); ASP=@(75,95)}
    [pscustomobject]@{Id='C'; P=[decimal]0.20; Five=@(5.6,1.75,1.45); Ten=@(5.7,2.1,1.8); ASP=@(55,75)}
    [pscustomobject]@{Id='D'; P=[decimal]0.04; Five=@(8.0,0.2,2.3); Ten=@(9.4,0.25,3.35); ASP=@(75,95)}
    [pscustomobject]@{Id='E'; P=[decimal]0.01; Five=@(); Ten=@(); ASP=@()}
)
function Get-FutureValue([decimal]$value, [decimal]$annualGrowth, [int]$years) {
    for ($i = 0; $i -lt $years; $i++) { $value *= 1 + $annualGrowth }
    $value
}
function Get-Cagr([decimal]$start, [decimal]$finish, [int]$years) {
    [decimal]$low = -1
    [decimal]$high = 2
    for ($i = 0; $i -lt 66; $i++) {
        $mid = ($low+$high)/2
        if ((Get-FutureValue $start $mid $years) -lt $finish) {
            $low = $mid
        } else {
            $high = $mid
        }
    }
    ($low+$high)/2
}
function Get-Total($numbers) {
    [decimal]$sum = 0
    foreach ($number in $numbers) { $sum += [decimal]$number }
    $sum
}
$testCagr = Get-Cagr 100 121 2
if ((Get-FutureValue 100 0.1 2) -ne 121 -or $testCagr -lt [decimal]0.099999 -or $testCagr -gt [decimal]0.100001) {
    throw 'Known 100 -> 121 arithmetic check failed'
}
if ((Get-Total $paths.P) -ne 1) { throw 'Probabilities must sum exactly to 1' }
$todayApparelRevenue = $fy25ApparelRevenue + $nineMonth26ApparelRevenue - $nineMonth25ApparelRevenue
$apparelFraction = $todayApparelRevenue / $trailingRevenue
$marketToday = Get-FutureValue $market2025 $marketFirstYearGrowth 1
$marketTen = Get-FutureValue $marketToday $marketLaterGrowth 10
$unitsToday = Get-FutureValue $units2025 $unitFirstYearGrowth 1
$unitsTen = Get-FutureValue $unitsToday $unitLaterGrowth 10
$broadMarketTen = Get-FutureValue $broadMarketToday $broadMarketGrowth 10
'Broad market: {0:N1} to {1:N1}; narrow market: {2:N1} to {3:N1}; units in billions {4:N2} to {5:N2}' -f $broadMarketToday,$broadMarketTen,$marketToday,$marketTen,$unitsToday,$unitsTen
$todayApparelRevenue = $trailingRevenue * $apparelFraction
'Today: apparel numerator share {0:P2}; apparel sales {1:N3}; dollar share broad {2:P2}, narrow {3:P2}; volume million {4:N0}-{5:N0}; share {6:P2}-{7:P2}' -f $apparelFraction,$todayApparelRevenue,($todayApparelRevenue/$broadMarketToday),($todayApparelRevenue/$marketToday),($todayApparelRevenue/$todayPrice[1]*1000),($todayApparelRevenue/$todayPrice[0]*1000),($todayApparelRevenue/$todayPrice[1]/$unitsToday),($todayApparelRevenue/$todayPrice[0]/$unitsToday)
'FY18-21 CAGR {0:P1}; FY21-25 CAGR {1:P1}; FY23-25 CAGR {2:P1}; FY24-25 growth {3:P1}; TTM vs FY25 level {4:P1}' -f (Get-Cagr $fy2018Revenue $fy2021Revenue 3),(Get-Cagr $fy2021Revenue $fy2025Revenue 4),(Get-Cagr $fy2023Revenue $fy2025Revenue 2),($fy2025Revenue/$fy2024Revenue-1),($trailingRevenue/$fy2025Revenue-1)
foreach ($path in $paths) {
    if ($path.Five.Count -eq 0) { continue }
    $five = Get-Total $path.Five
    $ten = Get-Total $path.Ten
    $tenApparelRevenue = $ten * $apparelFraction
    '{0} P5 {1:N1} P10 {2:N1}; CAGRs {3:P2}, {4:P2}, {5:P2}; P10 apparel sales {6:N2}; dollar share broad {7:P2}, narrow {8:P2}; volume million {9:N0}-{10:N0}; share {11:P2}-{12:P2}' -f $path.Id,$five,$ten,(Get-Cagr $trailingRevenue $five 5),(Get-Cagr $trailingRevenue $ten 10),(Get-Cagr $five $ten 5),$tenApparelRevenue,($tenApparelRevenue/$broadMarketTen),($tenApparelRevenue/$marketTen),($tenApparelRevenue/[decimal]$path.ASP[1]*1000),($tenApparelRevenue/[decimal]$path.ASP[0]*1000),($tenApparelRevenue/[decimal]$path.ASP[1]/$unitsTen),($tenApparelRevenue/[decimal]$path.ASP[0]/$unitsTen)
}


