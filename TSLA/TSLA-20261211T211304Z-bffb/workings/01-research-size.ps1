$ErrorActionPreference = 'Stop'

# USD billions except vehicle counts in millions, prices in thousands,
# battery volumes in GWh, and mobility as stated below. All forecast inputs are judgments.
$base = [decimal]'103.570'
$latestDeliveries = [decimal]'1.742908'
$currentWorldRoadVehicles = [decimal]'99.798406'
$futureWorldRoadVehicles = [decimal]110
$currentLtmStorageGWh = [decimal]'50.2'
$currentBroadAnnualStorageGW = [decimal]170
$futureBroadAnnualStorageGW = [decimal]390
$currentStorageHours = [decimal]4
$futureStorageHours = [decimal]4
$currentUrbanPersonMiles = [decimal]15000 # billions
$futureUrbanPersonMiles = [decimal]19000 # billions
$passengersPerPaidVehicleMile = [decimal]'1.2'
$currentEligibleWorkHours = [decimal]180 # billions
$futureEligibleWorkHours = [decimal]210 # billions
$futureActiveBotMillions = [decimal]9
$botProductiveHoursPerYear = [decimal]1500

$outcomes = [ordered]@{
    A = @{Probability='0.45'; P5=@('2.35','38','20','25','0','0'); P10=@('3.15','37','29','39','0','0')}
    B = @{Probability='0.10'; P5=@('2.15','37','20','46','0','0'); P10=@('2.35','36','26','94','0','0')}
    C = @{Probability='0.20'; P5=@('2.15','38','20','27','14.355','0'); P10=@('2.30','37','26','40','91','0')}
    D = @{Probability='0.08'; P5=@('2.30','37.5','20','26','4','14'); P10=@('2.60','36','26','36','30','114')}
    E = @{Probability='0.15'; P5=@('1.35','32','15','20','0','0'); P10=@('1.25','31','17','26','0','0')}
    F = @{Probability='0.02'}
}

function Get-Growth([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]'0.001'
    $upper = [decimal]5
    for ($j = 0; $j -lt 55; $j++) {
        $midpoint = ($lower + $upper) / 2
        $factor = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $factor *= $midpoint }
        if ($factor -lt $end/$start) { $lower = $midpoint } else { $upper = $midpoint }
    }
    ($lower+$upper)/2-1
}

function Get-Revenue($inputs) {
    $total = [decimal]$inputs[0]*[decimal]$inputs[1]
    for ($i = 2; $i -lt $inputs.Count; $i++) { $total += [decimal]$inputs[$i] }
    $total
}

$check = Get-Growth 100 121 2
if ([decimal]::Round($check, 10) -ne [decimal]'0.10') { throw 'Growth check failed' }
$totalProbability = [decimal]0
foreach ($id in $outcomes.Keys) {
    $path = $outcomes[$id]
    $totalProbability += [decimal]$path.Probability
    if ($path.ContainsKey('P5')) {
        $r5 = Get-Revenue $path.P5
        $r10 = Get-Revenue $path.P10
        '{0} | {1:P0} | P5 ${2:N2}bn | P10 ${3:N2}bn | CAGRs {4:P2} / {5:P2}, P5-10 {6:P2} | road units P10 share {7:P2}' -f $id,([decimal]$path.Probability),$r5,$r10,(Get-Growth $base $r5 5),(Get-Growth $base $r10 10),(Get-Growth $r5 $r10 5),([decimal]$path.P10[0]/$futureWorldRoadVehicles)
    }
}
if ($totalProbability -ne 1) { throw 'Probabilities must sum to one before rescaling' }
"Probability sum: $totalProbability"
'Historical reported sales CAGR 2020-25 {0:P2}, 2022-25 {1:P2}, 2023-25 {2:P2}; FY25-to-LTM change {3:P2}' -f (Get-Growth 31536 94827 5),(Get-Growth 81462 94827 3),(Get-Growth 96773 94827 2),($base/[decimal]'94.827'-1)
'Today road share {0:P2}; B broad storage share current and P10 {1:P2} / {2:P2}' -f ($latestDeliveries/$currentWorldRoadVehicles),($currentLtmStorageGWh/$currentStorageHours/$currentBroadAnnualStorageGW),([decimal]560/$futureStorageHours/$futureBroadAnnualStorageGW)
'C paid passenger miles P10 {0:N2}bn, share of global urban passenger-miles {1:P2}' -f ([decimal]'1.4'*52000*$passengersPerPaidVehicleMile/1000),([decimal]'1.4'*52000*$passengersPerPaidVehicleMile/(1000*$futureUrbanPersonMiles))
'D productive hours P10 {0:N2}bn, share of eligible work hours {1:P2}' -f ($futureActiveBotMillions*$botProductiveHoursPerYear/1000),($futureActiveBotMillions*$botProductiveHoursPerYear/(1000*$futureEligibleWorkHours))
