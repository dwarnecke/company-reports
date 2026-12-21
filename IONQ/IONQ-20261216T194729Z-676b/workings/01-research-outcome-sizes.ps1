# USD millions unless indicated. Filings and sizing inputs as of December 16, 2026.
$nineMonthProForma = [decimal]653.453
$reportedTtm = [decimal]380.439
$platformComputeToday = [decimal]200
$foundryToday = [decimal]500
$todayComputeMarket = [decimal]65000
$todayFoundryMarket = [decimal]75000
$fy2023Revenue = [decimal]22.042
$fy2024Revenue = [decimal]43.073
$fy2025Revenue = [decimal]130.016
$tsmcRevenue2018 = [decimal]34.20
$tsmcRevenue2019 = [decimal]34.63
$tsmcFoundryShare2018 = [decimal]0.51
$tsmcFoundryShare2019 = [decimal]0.52
$tsmcWafers2018 = [decimal]10.8
$tsmcWafers2019 = [decimal]10.1
$foundry2023Top10 = [decimal]111.54
$foundry2023Top10Decline = [decimal]0.136
$foundry2025Top10 = [decimal]169.5
$foundry2025Top10Growth = [decimal]0.263
$skyRevenue2022 = [decimal]212.941
$skyRevenue2023 = [decimal]286.682
$skyRevenue2024 = [decimal]342.269
$skyOperating2022 = [decimal]-29.767
$skyOperating2023 = [decimal]-14.788
$skyOperating2024 = [decimal]6.560
$foundryCycleFactor = [decimal]0.87
# Revenue vectors: compute, merchant foundry, security/networking/other.
$outcomes = @(
    @{ Id='A'; Probability=[decimal]0.20; P5=@(1450,650,400); P10=@(5700,1000,800); PrincipalLine=0; Market10=125000 },
    @{ Id='B'; Probability=[decimal]0.20; P5=@(850,600,300); P10=@(2050,850,700); PrincipalLine=0; Market10=110000 },
    @{ Id='C'; Probability=[decimal]0.30; P5=@(280,550,270); P10=@(400,800,350); PrincipalLine=1; Market10=115000 },
    @{ Id='D'; Probability=[decimal]0.25; P5=@(100,520,230); P10=@(80,700,420); PrincipalLine=1; Market10=110000 },
    @{ Id='E'; Probability=[decimal]0.05 }
)
function Get-CompoundRate([decimal]$Start,[decimal]$End,[int]$Years) {
    $lower = [decimal]0
    $upper = [decimal]2
    $target = $End / $Start
    while ($upper - $lower -gt [decimal]0.000000001) {
        $factor = ($lower + $upper) / [decimal]2
        $accumulated = [decimal]1
        for ($i = 0; $i -lt $Years; $i++) { $accumulated *= $factor }
        if ($accumulated -gt $target) { $upper = $factor } else { $lower = $factor }
    }
    (($lower + $upper) / [decimal]2) - [decimal]1
}
function Get-Total([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    $total
}
if ([decimal]::Round((Get-CompoundRate 100 161.051 5), 6) -ne [decimal]0.1) { throw 'Known CAGR check failed.' }
if ((Get-Total $outcomes.Probability) -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
$baseline = $nineMonthProForma * [decimal]4 / [decimal]3
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5) { 'E distribution waterfall; no going-concern revenue assumption.'; continue }
    $period5 = Get-Total $outcome.P5
    $period10 = Get-Total $outcome.P10
    $line = $outcome.PrincipalLine
    $marketToday = @($todayComputeMarket,$todayFoundryMarket)[$line]
    $salesToday = @($platformComputeToday,$foundryToday)[$line]
    $valuationShare = $salesToday / $marketToday
    $period10Share = [decimal]$outcome.P10[$line] / [decimal]$outcome.Market10
    '{0} {1:P0}: P5 {2:N0}m, P10 {3:N0}m; pro forma CAGR {4:P1}/{5:P1}; reported CAGR {6:P1}/{7:P1}; P5-P10 {8:P1}; same-scope shares {9:P2}/{10:P2}' -f $outcome.Id,$outcome.Probability,$period5,$period10,(Get-CompoundRate $baseline $period5 5),(Get-CompoundRate $baseline $period10 10),(Get-CompoundRate $reportedTtm $period5 5),(Get-CompoundRate $reportedTtm $period10 10),(Get-CompoundRate $period5 $period10 5),$valuationShare,$period10Share
}
'FY growth {0:P1}/{1:P1}, FY23-25 CAGR {2:P1}; exposed-wafer segment trough factor {3:P0}' -f ($fy2024Revenue/$fy2023Revenue-1),($fy2025Revenue/$fy2024Revenue-1),(Get-CompoundRate $fy2023Revenue $fy2025Revenue 2),$foundryCycleFactor
'2022 foundry top ten USD bn {0:N2}, 2024 top ten USD bn {1:N2}' -f ($foundry2023Top10 / (1-$foundry2023Top10Decline)),($foundry2025Top10 / (1+$foundry2025Top10Growth))
'2018 to 2019 foundry proxy USD bn {0:N2} to {1:N2}; TSMC quantity change {2:P1}, sales/wafer proxy {3:P1}' -f ($tsmcRevenue2018/$tsmcFoundryShare2018),($tsmcRevenue2019/$tsmcFoundryShare2019),($tsmcWafers2019/$tsmcWafers2018-1),(($tsmcRevenue2019/$tsmcWafers2019)/($tsmcRevenue2018/$tsmcWafers2018)-1)
'Legacy SkyWater 2022 and 2023 operating margins {0:P1} and {1:P1}; 2022-23 arithmetic average {2:P1}; 2022-24 average including recovery {3:P1}' -f ($skyOperating2022/$skyRevenue2022),($skyOperating2023/$skyRevenue2023),(($skyOperating2022/$skyRevenue2022+$skyOperating2023/$skyRevenue2023)/[decimal]2),(($skyOperating2022/$skyRevenue2022+$skyOperating2023/$skyRevenue2023+$skyOperating2024/$skyRevenue2024)/[decimal]3)
