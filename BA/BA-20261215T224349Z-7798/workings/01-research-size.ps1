# Nominal USD millions, aircraft units, and scenario probabilities. Midpoints are judgments.
[decimal]$latestSales = 94913
[decimal]$sales2018 = 101127
[decimal]$sales2020 = 58158
[decimal]$sales2023 = 77794
[decimal]$sales2025 = 89463
[decimal]$boeingAircraftNow = 635
[decimal]$newAircraftMarketNow = 1490
[decimal]$fleetNow = 30046
[decimal]$boeingFleetNow = 13000 # Approximate, from BA's 2024 fleet disclosure.
[decimal]$fleetPeriod10 = 41135
$cases = @(
 # ID, chance, P5 narrow, $m each, wide, $m each, BDS, BGS, eliminations;
 # then corresponding P10 values, market deliveries, cumulative BA deliveries, BA retirements.
 ,@('A',0.65d,540,64,150,174,37000,26000,650,775,72,245,194,45000,34000,800,2200,8350,3550)
 ,@('B',0.20d,355,60,90,135,36000,26000,650,480,65,130,160,43000,31000,650,2050,5600,3900)
 ,@('C',0.10d,520,61,142,168,37000,26500,700,595,64,185,183,45000,32000,750,2300,7000,3700)
)
[decimal]$distressProbability = 0.05
# Timing illustration for the shared downturn. P2=2028, P4=2030.
$cycleIndex = [ordered]@{ P2=100d; P3=82d; P4=49d; P5=69d; P6=83d; P7=92d; P8=100d }

function Get-Cagr([decimal]$start,[decimal]$end,[int]$years) {
 [decimal]$low = 0.01
 [decimal]$high = 5
 for ($step = 0; $step -lt 90; $step++) {
  $mid = ($low + $high) / 2d
  [decimal]$growth = 1
  foreach ($year in 1..$years) { $growth *= $mid }
  if ($growth -lt $end/$start) { $low = $mid } else { $high = $mid }
 }
 [decimal]::Round(100d*($mid-1d), 2)
}

[decimal]$probSum = $distressProbability
$cases | ForEach-Object {
 $id,$p,$n5,$np5,$w5,$wp5,$d5,$s5,$e5,$n10,$np10,$w10,$wp10,$d10,$s10,$e10,$market10,$cumBA,$retireBA = $_
 $probSum += $p
 [decimal]$air5 = [decimal]$n5*$np5 + [decimal]$w5*$wp5
 [decimal]$air10 = [decimal]$n10*$np10 + [decimal]$w10*$wp10
 $sales5 = $air5+$d5+$s5-$e5
 $sales10 = $air10+$d10+$s10-$e10
 [pscustomobject]@{
  ID=$id; P5=$sales5; P10=$sales10; BCA5=$air5; BCA10=$air10
  CAGR5=(Get-Cagr $latestSales $sales5 5); CAGR10=(Get-Cagr $latestSales $sales10 10)
  CAGR5to10=(Get-Cagr $sales5 $sales10 5)
  DeliveryShare10=[decimal]::Round(100d*($n10+$w10)/$market10,1)
  Fleet10=$boeingFleetNow+$cumBA-$retireBA
  FleetShare10=[decimal]::Round(100d*($boeingFleetNow+$cumBA-$retireBA)/$fleetPeriod10,1)
 }
} | Format-Table -Property * | Out-String -Width 180
if ($probSum -ne 1d) { throw 'Probabilities must sum to one.' }
"Probabilities sum = $probSum"
"Recent new delivery share estimate: $([decimal]::Round(100d*$boeingAircraftNow/$newAircraftMarketNow,1))%"
"Approximate current fleet share: $([decimal]::Round(100d*$boeingFleetNow/$fleetNow,1))%"
"Reported sales CAGR 2018-2025 $(Get-Cagr $sales2018 $sales2025 7)%, 2020-2025 $(Get-Cagr $sales2020 $sales2025 5)%, 2023-2025 $(Get-Cagr $sales2023 $sales2025 2)%"
$cycleIndex.GetEnumerator() | Format-Table | Out-String -Width 140

