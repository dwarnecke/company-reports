$ErrorActionPreference = 'Stop'

# USD per pound. Volumes and revenues are expressed in millions of pounds or dollars.
$ttmRevenue = [decimal]37.250
$fy23Revenue = [decimal]164.389
$fy25Revenue = [decimal]66.837
$fy26Revenue = [decimal]37.250
$ttmDeliveries = [decimal]0.400
$ttmOwnProduction = [decimal]0.241081
$period5Price = [decimal]85
$period10Price = [decimal]90
$todayReactorRequirementsTu = [decimal]68920
$poundsOxidePerKgU = [decimal]2.5998
$period10GlobalMlb = [decimal]250
$period7BeforeCyclePrice = [decimal]90
$period7RealizedPriceFactor = [decimal]0.73
$period7DeliveryFactor = [decimal]0.35
$conversionFeePerKgU = [decimal]30
$period10ConversionMarketTonnes = [decimal]100000
$paths = @(
    @{ Id = 'A'; Prob = 0.45; P5Mlb = 1.20; P7UnderlyingMlb = 1.60; P10Mlb = 2.20; P10ConvertTu = 0 },
    @{ Id = 'B'; Prob = 0.20; P5Mlb = 0.25; P7UnderlyingMlb = 0.23; P10Mlb = 0.20; P10ConvertTu = 0 },
    @{ Id = 'C'; Prob = 0.15; P5Mlb = 2.20; P7UnderlyingMlb = 3.20; P10Mlb = 4.70; P10ConvertTu = 0 },
    @{ Id = 'D'; Prob = 0.10; P5Mlb = 1.40; P7UnderlyingMlb = 2.30; P10Mlb = 3.70; P10ConvertTu = 4000 },
    @{ Id = 'E'; Prob = 0.07; P5Mlb = 1.20; P7UnderlyingMlb = 1.60; P10Mlb = 5.70; P10ConvertTu = 0 }
)
$defaultProbability = [decimal]0.03

# Find the annual rate using decimal multiplication and bisection.
function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]0
    $upper = [decimal]10
    $ratio = $end / $start
    for ($step = 0; $step -lt 65; $step++) {
        $factor = ($lower + $upper) / 2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $compounded *= $factor }
        if ($compounded -lt $ratio) { $lower = $factor } else { $upper = $factor }
    }
    return ($lower + $upper) / 2 - 1
}

if ([Math]::Abs((Get-AnnualGrowth 100 121 2) - [decimal]0.10) -gt [decimal]0.00000001) {
    throw 'Known compound growth check failed.'
}
$todayGlobalMlb = $todayReactorRequirementsTu * $poundsOxidePerKgU / 1000
$probabilityTotal = $defaultProbability
foreach ($path in $paths) { $probabilityTotal += [decimal]$path.Prob }
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }

'Current market {0:N3} Mlb; sales share {1:P3}; own production share {2:P3}' -f $todayGlobalMlb, ($ttmDeliveries / $todayGlobalMlb), ($ttmOwnProduction / $todayGlobalMlb)
'FY23-to-FY26 CAGR {0:P1}; FY25-to-FY26 change {1:P1}; P7 uranium shock {2:P1}' -f (Get-AnnualGrowth $fy23Revenue $fy26Revenue 3), ($fy26Revenue / $fy25Revenue - 1), ($period7RealizedPriceFactor * $period7DeliveryFactor - 1)
'| ID | P5 revenue, USD m | P7 revenue, USD m | P10 revenue, USD m | P5 annual growth | P10 annual growth | P5-P10 annual growth | P10 ore share | P10 conversion share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($path in $paths) {
    $period5 = [decimal]$path.P5Mlb * $period5Price
    $period7 = [decimal]$path.P7UnderlyingMlb * $period7BeforeCyclePrice * $period7RealizedPriceFactor * $period7DeliveryFactor
    $period10 = [decimal]$path.P10Mlb * $period10Price + [decimal]$path.P10ConvertTu * $conversionFeePerKgU / 1000
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:P1} | {5:P1} | {6:P1} | {7:P2} | {8:P1} |' -f $path.Id, $period5, $period7, $period10, (Get-AnnualGrowth $ttmRevenue $period5 5), (Get-AnnualGrowth $ttmRevenue $period10 10), (Get-AnnualGrowth $period5 $period10 5), ([decimal]$path.P10Mlb / $period10GlobalMlb), ([decimal]$path.P10ConvertTu / $period10ConversionMarketTonnes)
}


