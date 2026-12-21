$ErrorActionPreference = 'Stop'

# Uranium volumes in million lb U3O8, conversion volumes in million kgU, US dollars in December 2026 purchasing power.
$currentRevenue = [decimal]37.25
$priceTroughFactor = [decimal]0.64
$deliveryTroughFactor = [decimal]0.77
$cases = @(
    @{ ID='A'; Probability=[decimal]0.35; Price=80; Pounds5=3; Pounds10=4.5; Market10=270; ConversionVolume10=0; ConversionPrice=0 }
    @{ ID='B'; Probability=[decimal]0.20; Price=55; Pounds5=1.6; Pounds10=2; Market10=220; ConversionVolume10=0; ConversionPrice=0 }
    @{ ID='C'; Probability=[decimal]0.15; Price=110; Pounds5=4; Pounds10=10; Market10=315; ConversionVolume10=0; ConversionPrice=0 }
    @{ ID='D'; Probability=[decimal]0.10; Price=80; Pounds5=0.6; Pounds10=0.9; Market10=270; ConversionVolume10=0; ConversionPrice=0 }
    @{ ID='E'; Probability=[decimal]0.10; Price=80; Pounds5=3; Pounds10=9.5; Market10=270; ConversionVolume10=0; ConversionPrice=0 }
    @{ ID='F'; Probability=[decimal]0.07; Price=80; Pounds5=3; Pounds10=4.5; Market10=270; ConversionVolume10=5; ConversionPrice=35 }
    @{ ID='G'; Probability=[decimal]0.03 }
)

# U.S. reactor-customer deliveries and realized prices, EIA 2025 UMAR Tables S1a and S1b.
$deliveryYears = @(
    @{ Year=2008; Volume=53.4; Price=45.88 }, @{ Year=2009; Volume=49.8; Price=45.86 },
    @{ Year=2010; Volume=46.6; Price=49.29 }, @{ Year=2011; Volume=54.8; Price=55.64 },
    @{ Year=2012; Volume=57.5; Price=54.99 }, @{ Year=2018; Volume=40.3; Price=38.81 },
    @{ Year=2020; Volume=48.9; Price=33.27 }, @{ Year=2024; Volume=55.9; Price=52.71 },
    @{ Year=2025; Volume=46.9; Price=58.46 }
)

function Get-AnnualGrowth([decimal]$StartingValue, [decimal]$EndingValue, [int]$Years) {
    $lower = [decimal]0
    $upper = [decimal]8
    $ratio = $EndingValue / $StartingValue
    for ($iteration = 0; $iteration -lt 90; $iteration++) {
        $middle = ($lower + $upper) / 2
        $power = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $power *= $middle }
        if ($power -gt $ratio) { $upper = $middle } else { $lower = $middle }
    }
    return ($lower + $upper) / 2 - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) { throw 'Decimal growth check failed' }
$sum = [decimal]0
foreach ($case in $cases) { $sum += $case.Probability }
if ($sum -ne [decimal]1) { throw 'Probabilities do not sum to one' }
'Probabilities sum to {0:N2}' -f $sum

$results = foreach ($case in $cases | Where-Object { $_.ID -ne 'G' }) {
    $revenue5 = [decimal]$case.Pounds5 * [decimal]$case.Price
    $revenue10 = [decimal]$case.Pounds10 * [decimal]$case.Price + [decimal]$case.ConversionVolume10 * [decimal]$case.ConversionPrice
    [pscustomobject]@{
        ID = $case.ID
        Revenue5 = $revenue5
        Revenue10 = $revenue10
        Growth0To5 = '{0:P1}' -f (Get-AnnualGrowth $currentRevenue $revenue5 5)
        Growth0To10 = '{0:P1}' -f (Get-AnnualGrowth $currentRevenue $revenue10 10)
        Growth5To10 = '{0:P1}' -f (Get-AnnualGrowth $revenue5 $revenue10 5)
        Market10Billions = [decimal]$case.Market10 * [decimal]$case.Price / 1000
        UraniumShare10 = '{0:P2}' -f ([decimal]$case.Pounds10 / [decimal]$case.Market10)
        TroughPrice = [decimal]$case.Price * $priceTroughFactor
        TroughRevenueIndex = 100 * $priceTroughFactor * $deliveryTroughFactor
    }
}
$results | Format-Table -AutoSize

$marketRevenue = @{}
foreach ($data in $deliveryYears) {
    $marketRevenue[$data.Year] = [decimal]$data.Volume * [decimal]$data.Price
    'U.S. delivered natural uranium {0}: US${1:N3}m' -f $data.Year, $marketRevenue[$data.Year]
}
'U.S. spending drawdowns 2008–09, 2012–18, 2024–25: {0:P1}, {1:P1}, {2:P1}' -f ($marketRevenue[2009]/$marketRevenue[2008]-1), ($marketRevenue[2018]/$marketRevenue[2012]-1), ($marketRevenue[2025]/$marketRevenue[2024]-1)
'UEC one-year FY26 sales growth: {0:P1}. FY23–FY26 annualized growth: {1:P1}. FY24–FY26 annualized growth: {2:P1}' -f ($currentRevenue/[decimal]66.837-1), (Get-AnnualGrowth 164.389 $currentRevenue 3), (Get-AnnualGrowth 0.224 $currentRevenue 2)
'Peak FY12 and sales-weighted FY12–FY18 operating margins: {0:P1}, {1:P1}' -f (([decimal]5645360-30251253)/13757400), (([decimal]5645360-30251253-21810629-22836594-20335842-14331743-15218433-16313981)/(13757400+[decimal]9026325+3080000))
'Sales-weighted FY24–FY26 operating margin: {0:P1}' -f ((-[decimal]56402-73321-133147)/(224+[decimal]66837+37250))
