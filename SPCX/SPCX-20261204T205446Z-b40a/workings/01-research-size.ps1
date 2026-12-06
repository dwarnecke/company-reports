$ErrorActionPreference = 'Stop'

$valuationDate = [datetime]'2026-12-04'
$fixedBroadbandMarketMillions = [decimal]2250
$marketElectricityTWh = [decimal]1320
$marketApplicableWorkloadShare = [decimal]'.65'
$facilityToITLoad = [decimal]'1.15'
$tWhPerGWYear = [decimal]'8.76'
$computeMarketEquivalentGW = [decimal]::Round($marketElectricityTWh * $marketApplicableWorkloadShare / $facilityToITLoad / $tWhPerGWYear, 0)
$vehicleMarketMillions = [decimal]100
$commercialLaunchTroughFactor = [decimal]'4.9' / [decimal]'6.2'

# Revenue in USD billions. Space launch inputs separate exposed mission sales from other customer programs.
# Starlink fixed lines and Tesla vehicles are in millions. Compute GW is equivalent billable load.
$cases = @(
    @{ Id = 'A'; Probability = [decimal]'.30'; Market = 'Compute'; P5 = @(5,2,32,58,9,4,10,9,0,0,0); P10 = @(7,3,50,55,19,7,10,16,0,0,0) }
    @{ Id = 'B'; Probability = [decimal]'.20'; Market = 'Broadband'; P5 = @(5,2,32,58,9,1,7,6,0,0,0); P10 = @(7,3,50,55,19,1,7,11,0,0,0) }
    @{ Id = 'C'; Probability = [decimal]'.10'; Market = 'Compute'; P5 = @(3,2,23,47,6,4,10,9,0,0,0); P10 = @(4,2,30,45,12,7,10,16,0,0,0) }
    @{ Id = 'D'; Probability = [decimal]'.10'; Market = 'Broadband'; P5 = @(3,2,23,47,6,1,7,6,0,0,0); P10 = @(4,2,30,45,12,1,7,11,0,0,0) }
    @{ Id = 'E'; Probability = [decimal]'.20'; Market = 'Vehicles'; P5 = @(5,2,32,58,9,2,10,10,[decimal]'2.65',[decimal]'41.5',30); P10 = @(7,3,50,55,19,[decimal]'3.6',10,14,[decimal]'3.6',42,44) }
    @{ Id = 'F'; Probability = [decimal]'.05'; Market = 'Vehicles'; P5 = @(3,2,23,47,6,2,10,10,[decimal]'2.65',[decimal]'41.5',30); P10 = @(4,2,30,45,12,[decimal]'3.6',10,14,[decimal]'3.6',42,44) }
    @{ Id = 'G'; Probability = [decimal]'.04'; Market = 'Compute'; P5 = @(5,2,32,58,9,3,9,7,0,0,0); P10 = @(8,3,52,55,21,12,10,15,0,0,0) }
    @{ Id = 'H'; Probability = [decimal]'.01'; Market = 'None' }
)

$probabilitySum = [decimal]0
foreach ($case in $cases) {
    $probabilitySum += $case.Probability
}
if ($probabilitySum -ne [decimal]1 -or ([decimal]'5' * [decimal]'0.8') -ne [decimal]4) {
    throw 'Research arithmetic check failed.'
}

"Period ends: $($valuationDate.AddYears(5).ToString('yyyy-MM-dd')), $($valuationDate.AddYears(10).ToString('yyyy-MM-dd'))"
"Total probability: $probabilitySum"
"Ericsson 2032 worldwide fixed broadband implied millions: $([decimal]350 / [decimal]'.17')"
"2036 applicable compute GW equivalents: $computeMarketEquivalentGW"
"SIA 2018-19 launch revenue change: $($commercialLaunchTroughFactor - [decimal]1)"
"SIA 2016-17 launch revenue change: $([decimal]'4.6' / [decimal]'5.5' - [decimal]1)"
"GAO 2002-04 launch revenue change: $([decimal]1025 / [decimal]1970 - [decimal]1)"
"Strong case service lines versus September 2026: $([decimal]50 / [decimal]'13.6')"
"Orbital GW example at 100 kW per tonne implies $([decimal]6 * [decimal]1000000 / [decimal]100) tonnes"
$results = foreach ($case in $cases) {
    if ($case.Market -eq 'None') { continue }
    foreach ($period in 'P5', 'P10') {
        $launch, $development, $lines, $monthlyARPU, $otherConnectivity, $computeGW, $pricePerGW,
        $softwareAndAdvertising, $vehicles, $pricePerVehicleThousands, $otherTesla = $case[$period]
        $launchFactor = [decimal]1
        if ($period -eq 'P5') { $launchFactor = $commercialLaunchTroughFactor }
        $space = [decimal]$launch * $launchFactor + [decimal]$development
        $connectivity = [decimal]$lines * [decimal]$monthlyARPU * [decimal]12 / [decimal]1000 + [decimal]$otherConnectivity
        $si = [decimal]$computeGW * [decimal]$pricePerGW + [decimal]$softwareAndAdvertising
        $tesla = [decimal]$vehicles * [decimal]$pricePerVehicleThousands + [decimal]$otherTesla
        $share = switch ($case.Market) {
            'Broadband' { [decimal]$lines / $fixedBroadbandMarketMillions }
            'Compute' { [decimal]$computeGW / $computeMarketEquivalentGW }
            'Vehicles' { [decimal]$vehicles / $vehicleMarketMillions }
        }
        [pscustomobject]@{
            Id = $case.Id
            Period = $period
            Space = [decimal]::Round($space, 2)
            Connectivity = $connectivity
            SI = $si
            TeslaNetIncrement = $tesla
            RoundedRevenue = [decimal]::Round($space + $connectivity + $si + $tesla, 0)
            P10MarketShare = if ($period -eq 'P10') { [decimal]::Round([decimal]100 * $share, 1) }
        }
    }
}
$results | Format-Table -AutoSize
