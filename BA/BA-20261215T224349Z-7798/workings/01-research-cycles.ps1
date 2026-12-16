# Boeing BCA and Airbus commercial segment revenues (USD and EUR millions respectively).
# ECB 2026-12-15 USD per EUR. Fixed translation for comparisons.
[decimal]$fx = 1.0733
$cycles = @(
 # Year, BA commercial rev, Airbus commercial rev, BA deliveries, Airbus deliveries, BA consolidated rev/EBIT, BA BCA EBIT.
 ,@(2001,35056,20549,527,325,58198,3896,1911)
 ,@(2002,28387,19512,381,303,53831,3426,2017)
 ,@(2003,22408,19048,281,305,50256,398,707)
 ,@(2004,21037,20224,285,320,52457,2007,753)
 ,@(2006,28465,25190,398,434,61530,3014,2733)
 ,@(2007,33386,25216,441,453,66387,5830,3584)
 ,@(2008,28263,27453,375,483,60909,3950,1186)
 ,@(2009,34051,26370,481,498,68281,2096,-583)
 ,@(2010,31834,27673,462,510,64306,4971,3006)
 ,@(2018,57499,47970,806,800,101127,11987,7830)
 ,@(2019,32255,54775,380,863,76559,-1975,-6657)
 ,@(2020,16162,34250,157,566,58158,-12767,-13847)
 ,@(2023,33901,47763,528,735,77794,-773,-1635)
 ,@(2024,22861,50646,348,766,66517,-10707,-7969)
 ,@(2025,41494,52577,600,793,89463,4281,-7079)
 ,@(2026,43053,55356,635,833,94913,9735,-2214)
)
$cycleWindows = @(
 ,@(2001,2004,2004)
 ,@(2007,2008,2010)
 ,@(2009,2010,2010)
 ,@(2018,2020,2020)
 ,@(2023,2024,2024)
)
[decimal]$capexAirbus2019 = 2400
[decimal]$capexAirbus2020 = 1800
[decimal]$capexAirbus2023 = 3100
[decimal]$capexAirbus2024 = 3700
$lookup = @{}
$cycles | ForEach-Object {
 $year,$ba,$ab,$bUnits,$aUnits,$baSales,$baEbit,$bcaEbit = $_
 $revenue = [decimal]$ba + ([decimal]$ab * $fx)
 $units = $bUnits + $aUnits
 $row = [pscustomobject]@{
  Year=$year; RevenueUSDm=[decimal]::Round($revenue,1); Deliveries=$units
  BAEBITmargin=[decimal]::Round(100d*$baEbit/$baSales,2)
  BCAEBITmargin=[decimal]::Round(100d*$bcaEbit/$ba,2)
  RevenuePerDeliveryUSDm=[decimal]::Round($revenue/$units,2)
 }
 $lookup[$year]=$row
 $row
} | Format-Table | Out-String -Width 160
$cycleWindows | ForEach-Object {
 $peakYear,$troughYear,$averageEndYear = $_
 $peak = $lookup[$peakYear]
 $trough = $lookup[$troughYear]
 [decimal]$sum = 0
 [decimal]$bcaSum = 0
 $count = 0
 foreach ($year in $peakYear..$averageEndYear) {
  $sum += $lookup[$year].BAEBITmargin
  $bcaSum += $lookup[$year].BCAEBITmargin
  $count++
 }
 [pscustomobject]@{
  From=$peakYear; To=$troughYear
  SalesPct=[decimal]::Round(100d*($trough.RevenueUSDm/$peak.RevenueUSDm-1d),2)
  UnitsPct=[decimal]::Round(100d*([decimal]$trough.Deliveries/$peak.Deliveries-1d),2)
  MeanBAMargin=[decimal]::Round($sum/$count,2); MeanBCAMargin=[decimal]::Round($bcaSum/$count,2)
 }
} | Format-Table | Out-String -Width 160
"Airbus capex, USDm: 2019 $($capexAirbus2019*$fx), 2020 $($capexAirbus2020*$fx), 2023 $($capexAirbus2023*$fx), 2024 $($capexAirbus2024*$fx)"
