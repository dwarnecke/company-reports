$ErrorActionPreference = 'Stop'
$Years = @('2018','2019','2020','2021','2022','2023','2024','2025')
$Revenue = @('3374950','3589427','3128909','3327957','7320104','9617203','5377526','5142733')
$OperatingIncome = @('911540','666123','505812','798434','2470061','251881','-1776545','-367084')
$Capex = @('699991','851796','850477','953667','1261646','2154542','1680529','589801')
$WorkingCapitalCashFlow = @(
    ,@('-97448','-124067','-2181','73730','-1999')
    ,@('-18220','-46304','-32941','-12234','-4640')
    ,@('100118','51978','7902','-31519','-215011')
    ,@('-49295','-127401','17411','143939','127068')
    ,@('-786121','-1609642','-104655','1287072','-201356')
)
$Cycles = @(
    @{ Name = '2018–2020'; PeakPrice = [decimal]17000; TroughPrice = [decimal]8000; PeakLi = [decimal]95000; TroughLi = [decimal]82500; First = 0; Last = 2 }
    @{ Name = '2022–2025'; PeakPrice = [decimal]63700; TroughPrice = [decimal]9000; PeakLi = [decimal]146000; TroughLi = [decimal]290000; First = 4; Last = 7 }
)
$LithiumToLCE = [decimal]'5.323'
$Capacity2020 = [decimal]160000
$Capacity2020Growth = [decimal]'1.26'
$Output2019 = [decimal]84000
$Q3EnergySales = [decimal]1118795
$Q3EnergyCashCOGS = [decimal]794231
$Q3EnergyVolume = [decimal]56000
$Shares2020 = [decimal]106842000
$Shares2026 = [decimal]118009849
$PeakALBLithiumSales = [decimal]7078998
$TroughALBLithiumSales = [decimal]2710035
$TroughRealizedPriceFactor = [decimal]'0.35'
$TroughVolumeFactor = [decimal]'1.10'
$FY2025Segments = @(
    @{ Name = 'Energy Storage'; Sales = 2710035; COGS = 2084515; SGA = 185773; RD = 7785; DA = 497903 }
    @{ Name = 'Specialties'; Sales = 1366435; COGS = 948295; SGA = 87981; RD = 9002; DA = 105390 }
    @{ Name = 'Ketjen'; Sales = 1066263; COGS = 819323; SGA = 95809; RD = 26962; DA = 46504 }
)
foreach ($Cycle in $Cycles) {
    $Peak = $Cycle.PeakPrice * $Cycle.PeakLi * $LithiumToLCE
    $Trough = $Cycle.TroughPrice * $Cycle.TroughLi * $LithiumToLCE
    $MarginSum = [decimal]0
    $CapexPeak = [decimal]0
    foreach ($Index in ($Cycle.First..$Cycle.Last)) {
        $Margin = [decimal]$OperatingIncome[$Index] / [decimal]$Revenue[$Index]
        $MarginSum += $Margin
        if ([decimal]$Capex[$Index] -gt $CapexPeak) { $CapexPeak = [decimal]$Capex[$Index] }
        '{0} reported operating margin {1:P2}' -f $Years[$Index],$Margin
    }
    '{0} average margin {1:P2}, capex peak-to-trough {2:P1}' -f $Cycle.Name,($MarginSum / ($Cycle.Last - $Cycle.First + 1)),([decimal]$Capex[$Cycle.Last] / $CapexPeak - 1)
    '{0} lithium gross value proxy USD {1:N2}bn to {2:N2}bn ({3:P1}), price change {4:P1}, mine output change {5:P1}' -f $Cycle.Name,($Peak / 1000000000),($Trough / 1000000000),($Trough / $Peak - 1),($Cycle.TroughPrice / $Cycle.PeakPrice - 1),($Cycle.TroughLi / $Cycle.PeakLi - 1)
}
'2019 to 2020 utilization proxy {0:P1} to {1:P1}' -f ($Output2019 / ($Capacity2020 / $Capacity2020Growth)),($Cycles[0].TroughLi / $Capacity2020)
foreach ($Index in (0..4)) {
    $Total = [decimal]0
    foreach ($Amount in $WorkingCapitalCashFlow[$Index]) { $Total -= [decimal]$Amount }
    '{0} working-capital investment {1:N3}m' -f $Years[$Index], ($Total / 1000)
}
'Share growth since 2020 {0:P1}' -f ($Shares2026 / $Shares2020 - 1)
'Energy Storage revenue drawdown {0:P1}; modeled index drawdown {1:P1}' -f ($TroughALBLithiumSales / $PeakALBLithiumSales - 1),($TroughRealizedPriceFactor * $TroughVolumeFactor - 1)
$Residual = [decimal]$OperatingIncome[7]
foreach ($Segment in $FY2025Segments) {
    $Profit = [decimal]$Segment.Sales - $Segment.COGS - $Segment.SGA - $Segment.RD - $Segment.DA
    $Residual -= $Profit
    '{0} operating profit proxy {1:N3}m' -f $Segment.Name,($Profit / 1000)
}
'Unallocated operating residual {0:N3}m' -f ($Residual / 1000)





'Q3 Energy Storage realized revenue and adjusted COGS per LCE tonne, USD: {0:N0}, {1:N0}' -f ($Q3EnergySales * 1000 / $Q3EnergyVolume), ($Q3EnergyCashCOGS * 1000 / $Q3EnergyVolume)

