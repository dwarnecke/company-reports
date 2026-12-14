$ErrorActionPreference = 'Stop'

# CAD millions unless the line specifies physical units or USD.
$CadPerUsd = [decimal]1.4371
$Fiscal = [ordered]@{
    Revenue              = @(3481.933d,3135.772d,2587.758d,2278.201d,2281.003d)
    OperatingIncome      = @(618.142d,510.114d,282.861d,314.937d,444.801d)
    NetIncome            = @(589.542d,171.842d,360.816d,198.670d,390.479d)
    Depreciation         = @(293.094d,280.702d,220.324d,203.436d,206.182d)
    CashCapex            = @(333.025d,211.635d,153.631d,321.505d,223.891d)
    WorkingCapitalInvest = @(-237.035d,11.566d,26.568d,274.500d,-46.137d)
    EquityPlanExpense    = @(15.268d,11.656d,8.152d,13.761d,11.099d)
    CashPlanExpense      = @(71.361d,37.201d,59.225d,53.248d,51.550d)
    ShareExpenseAddback  = @(9.656d,6.775d,3.692d,8.779d,6.897d)
    Acquisitions         = @(0d,0d,3028.977d,113.197d,0d)
    ReclamationCash      = @(27.583d,34.746d,38.982d,19.741d,20.943d)
    ExpensedRD           = @(38.467d,36.540d,21.036d,36.472d,23.556d)
    ExpensedExploration  = @(27.630d,19.419d,17.551d,27.953d,21.927d)
    OperatingCash        = @(1408.432d,905.288d,688.136d,112.044d,731.107d)
    InvesteeCash         = @(446.749d,185.447d,113.642d,246.059d,206.717d)
    TotalFinanceCost     = @(115.175d,147.171d,115.869d,88.857d,85.133d)
}
$AnnualInterestOnDebt = 55.061d
$NineMonthsInterestOnDebt = 37.678d
$PriorNineMonthsInterestOnDebt = 41.281d
$Segments = @(
    @{Name='Uranium'; R25=2873.950d; R24=2676.620d; EBIT=803.108d-27.630d+22.221d-2.292d},
    @{Name='Fuel services'; R25=562.421d; R24=459.152d; EBIT=173.808d+6.112d-0.825d},
    @{Name='Westinghouse (49%)'; R25=3457.633d; R24=2892.467d; EBIT=800.333d-416.007d},
    @{Name='Unallocated and other'; R25=45.562d; R24=0d; EBIT=-6.643d-311.250d-38.467d}
)
$Cash = 859.820d
$Debt = 996.952d
$Revolver = 1000d
$BasicShares = 435532978d
$Options = 39063d
$RequirementsTonnes = 68920d
$PoundsEquivalentPerTonne = 2599.8d
$CurrentDeliveries = 30d
$Sizes = @(
    @{ID='A'; P=0.35d; U5=32d; Quote5=78d; Other5=600d; U10=33d; Quote10=91d; Other10=700d; Market10=240d},
    @{ID='B'; P=0.25d; U5=35d; Quote5=85d; Other5=650d; U10=38d; Quote10=99d; Other10=800d; Market10=280d},
    @{ID='C'; P=0.08d; U5=33d; Quote5=80d; Other5=600d; U10=34d; Quote10=94d; Other10=720d; Market10=240d},
    @{ID='D'; P=0.20d; U5=28d; Quote5=62d; Other5=540d; U10=30d; Quote10=68d; Other10=610d; Market10=235d},
    @{ID='E'; P=0.05d; U5=32d; Quote5=78d; Other5=600d; U10=33d; Quote10=91d; Other10=700d; Market10=240d},
    @{ID='F'; P=0.05d; U5=23d; Quote5=78d; Other5=590d; U10=25d; Quote10=90d; Other10=680d; Market10=240d}
)
$DistressProbability = 0.02d
$OperatingHistory = @{
    2007=@(2309.741d,475.010d); 2008=@(2859.158d,524.170d)
    2009=@(2314.985d,803.771d)
    2010=@(2123.655d,499.356d); 2011=@(2384.404d,506.241d)
    2012=@(1890.660d,86.215d)
    2013=@(2438.723d,264.693d); 2014=@(2397.532d,38.332d)
    2015=@(2754.378d,245.575d); 2016=@(2431.404d,-141.785d)
    2017=@(2156.852d,-127.734d); 2018=@(2091.661d,70.237d)
    2019=@(1862.925d,92.411d); 2020=@(1800.073d,-78.726d)
}
# Historical cash-flow SBC is the noncash cash-flow addback.
# Columns after year: net earnings, D&A, cash PP&E, noncash SBC, cash acquisition, working capital invested.
$HistoricalCash = [ordered]@{
    '2012'=@(251.756d,217.381d,671.530d,17.550d,576.408d,-60.414d)
    '2013'=@(317.687d,282.756d,645.651d,19.008d,133.924d,162.986d)
    '2015'=@(63.362d,312.518d,358.562d,16.853d,0d,81.128d)
    '2016'=@(-59.879d,371.689d,216.908d,14.101d,0d,79.426d)
    '2017'=@(-204.718d,330.345d,114.028d,13.960d,0d,-76.114d)
    '2018'=@(166.235d,327.973d,55.362d,14.976d,0d,-209.719d)
    '2019'=@(73.941d,275.749d,75.211d,14.342d,0d,-122.011d)
    '2020'=@(-53.197d,208.662d,77.462d,6.564d,0d,200.676d)
}
$DeliveredMarket = @(
    @{Name='2008-2009'; P0=45.88d; Q0=53.4d; P1=45.86d; Q1=49.8d},
    @{Name='2012-2018'; P0=54.99d; Q0=57.5d; P1=38.81d; Q1=40.3d},
    @{Name='2024-2025'; P0=52.71d; Q0=55.921d; P1=58.46d; Q1=46.871d}
)

function Get-Power([decimal]$Base, [int]$Years) {
    [decimal]$result = 1
    for ($year = 0; $year -lt $Years; $year++) {
        $result *= $Base
    }
    return $result
}

if (100d * (Get-Power 0.9d 2) -ne 81d) {
    throw 'Decimal multiplication failed the known-value check.'
}
Write-Output 'Known-value check passed: 100 times 0.9 times 0.9 equals 81.'

function Get-Cagr([decimal]$Beginning, [decimal]$Ending, [int]$Years) {
    [decimal]$low = 0
    [decimal]$high = 2
    [decimal]$ratio = $Ending / $Beginning
    for ($step = 0; $step -lt 60; $step++) {
        $midpoint = ($low + $high) / 2d
        if ((Get-Power $midpoint $Years) -lt $ratio) {
            $low = $midpoint
        } else {
            $high = $midpoint
        }
    }
    return 100d * (($low + $high) / 2d - 1d)
}

Write-Output ('US dollars per CAD: {0:N8}' -f (1d/$CadPerUsd))
Write-Output 'Financials, USD millions | TTM | 2025 | 2024 | 2023'
foreach ($line in $Fiscal.GetEnumerator()) {
    $values = $line.Value
    $ttm = $values[0] + $values[3] - $values[4]
    Write-Output ('{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $line.Key,
        ($ttm/$CadPerUsd),($values[0]/$CadPerUsd),($values[1]/$CadPerUsd),($values[2]/$CadPerUsd))
}
Write-Output 'Segments, USD millions | 2025 sales | 2024 sales | 2025 operating earnings'
foreach ($segment in $Segments) {
    Write-Output ('{0} | {1:N2} | {2:N2} | {3:N2}' -f $segment.Name,
        ($segment.R25/$CadPerUsd),($segment.R24/$CadPerUsd),($segment.EBIT/$CadPerUsd))
}
$ttmRevenue = $Fiscal.Revenue[0] + $Fiscal.Revenue[3] - $Fiscal.Revenue[4]
$ttmEbit = $Fiscal.OperatingIncome[0] + $Fiscal.OperatingIncome[3] - $Fiscal.OperatingIncome[4]
$ttmInterest = $AnnualInterestOnDebt + $NineMonthsInterestOnDebt - $PriorNineMonthsInterestOnDebt
$ttmFinanceCost = $Fiscal.TotalFinanceCost[0] + $Fiscal.TotalFinanceCost[3] - $Fiscal.TotalFinanceCost[4]
$currentMarket = $RequirementsTonnes * $PoundsEquivalentPerTonne / 1000000d
Write-Output ('Coverage {0:N2}x debt interest and {1:N2}x all finance costs. TTM operating margin {2:N2}%.' -f ($ttmEbit/$ttmInterest),($ttmEbit/$ttmFinanceCost),(100d*$ttmEbit/$ttmRevenue))
Write-Output ('Cash {0:N2}, net debt {1:N2}, undrawn revolver {2:N2}, liquidity {3:N2}, USD millions.' -f ($Cash/$CadPerUsd),(($Debt-$Cash)/$CadPerUsd),($Revolver/$CadPerUsd),(($Cash+$Revolver)/$CadPerUsd))
Write-Output ('Point-in-time gross diluted share count: {0:N0}' -f ($BasicShares+$Options))
Write-Output ('FY23-FY25 annual growth: {0:N2}%. FY15-TTM annual growth (about eleven years): {1:N2}%.' -f (Get-Cagr $Fiscal.Revenue[2] $Fiscal.Revenue[0] 2),(Get-Cagr $OperatingHistory[2015][0] $ttmRevenue 11))
Write-Output ('Current global fuel need: {0:N1} Mlb equivalent. Implied sales share: {1:N1}%.' -f $currentMarket,(100d*$CurrentDeliveries/$currentMarket))
Write-Output 'ID | P5 USDm | CAGR | P10 USDm | CAGR | CAGR P5-P10 | P10 delivery share'
[decimal]$probability = $DistressProbability
foreach ($size in $Sizes) {
    $probability += $size.P
    $revenue5 = $size.U5*$size.Quote5+$size.Other5
    $revenue10 = $size.U10*$size.Quote10+$size.Other10
    $base = $ttmRevenue/$CadPerUsd
    Write-Output ('{0} | {1:N0} | {2:N1}% | {3:N0} | {4:N1}% | {5:N1}% | {6:N1}%' -f $size.ID,$revenue5,
        (Get-Cagr $base $revenue5 5),$revenue10,(Get-Cagr $base $revenue10 10),
        (Get-Cagr $revenue5 $revenue10 5),(100d*$size.U10/$size.Market10))
}
if ($probability -ne 1d) { throw "Outcome probabilities sum to $probability" }
Write-Output ('Probability total: {0:N2}' -f $probability)

foreach ($window in $DeliveredMarket) {
    $peak = $window.P0*$window.Q0
    $trough = $window.P1*$window.Q1
    Write-Output ('{0} US deliveries: {1:N0} to {2:N0} USDm ({3:N1}%).' -f $window.Name,$peak,$trough,(100d*($trough/$peak-1d)))
}
foreach ($year in ($OperatingHistory.Keys | Sort-Object)) {
    $inputPair = $OperatingHistory[$year]
    Write-Output ('{0} operating margin: {1:N2}%' -f $year,(100d*$inputPair[1]/$inputPair[0]))
}
Write-Output 'Historical selected accounts | revenue | op. income | net income | D&A | capex | noncash SBC | M&A | working capital invested, USDm'
foreach ($row in $HistoricalCash.GetEnumerator()) {
    $history = $OperatingHistory[[int]$row.Key]
    $items = @($history + $row.Value) | ForEach-Object { '{0:N1}' -f ($_/$CadPerUsd) }
    Write-Output ('{0} | {1}' -f $row.Key,($items -join ' | '))
}
foreach ($window in @(@(2008,2009),@(2012,2018))) {
    [decimal]$sum = 0
    foreach ($year in ($window[0]..$window[1])) {
        $pair = $OperatingHistory[$year]
        $sum += $pair[1]/$pair[0]
    }
    Write-Output ('Average operating margin {0}-{1}: {2:N1}%' -f $window[0],$window[1],(100d*$sum/($window[1]-$window[0]+1d)))
}
Write-Output ('FY25-2026TTM mean operating margin: {0:N1}%' -f (50d*($Fiscal.OperatingIncome[0]/$Fiscal.Revenue[0]+$ttmEbit/$ttmRevenue)))
Write-Output ('Westinghouse 49% share of net debt at September 2026: {0:N1} USDm' -f (0.49d*(49.236d+4819.102d-347.857d)/$CadPerUsd))
Write-Output ('FY25 Westinghouse total cash yield {0:N1}%, excluding Dukovany {1:N1}%' -f (100d*(49d+171.5d)/(3028.977d/$CadPerUsd)),(100d*49d/(3028.977d/$CadPerUsd)))
Write-Output ('2009 historic net, DDA and capex USDm: {0:N1}, {1:N1}, {2:N1}' -f (1099.422d/$CadPerUsd),(240.643d/$CadPerUsd),(392.719d/$CadPerUsd))
