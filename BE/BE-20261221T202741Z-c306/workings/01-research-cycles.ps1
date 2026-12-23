$ErrorActionPreference = 'Stop'

# Bloom forms 10-K. Dollar inputs are USD thousands. TTM inputs are reconstructed in 01-research-baseline.ps1.
$bloom = [ordered]@{
    '2018' = @(632648,-165009,-291276,53887,45205,105750)
    '2019' = @(785177,-232804,-323466,78584,51053,97587)
    '2020' = @(794247,-80785,-179087,52279,37913,165793)
    '2021' = @(972176,-114502,-193369,53400,49810,197581)
    '2022' = @(1199125,-260992,-315086,61600,116823,148288)
    '2023' = @(1333470,-208907,-307937,62609,83739,197794)
    '2024' = @(1473856,22909,-27203,53048,58852,404648)
    '2025' = @(2023994,72802,-87140,50566,56759,587400)
}
# FuelCell Energy forms 10-K. Fiscal years end Oct. 31, unlike Bloom.
$peer = [ordered]@{
    '2018' = @(89437,3093)
    '2019' = @(60752,-21269)
    '2023' = @(123394,-10535)
    '2024' = @(112132,-35918)
    '2025' = @(158162,-26408)
    '2026' = @(151812,-69639)
}
$productBillings2020 = 543868
$productBillings2019 = 681034
$acceptedUnits2020 = 1326
$acceptedUnits2019 = 1194
$unitCapacityKW = 100
$ppaIIIaImpairment = 44.8
$ppaIVImpairment = 64.0

foreach ($entry in $bloom.GetEnumerator()) {
    $value = $entry.Value
    '{0} | revenue {1:N1}m | EBIT {2:N1}m | net {3:N1}m | cash capex {4:N1}m | EBIT margin {5:P2} | gross margin {6:P2}' -f $entry.Key,($value[0]/1000),($value[1]/1000),($value[2]/1000),($value[4]/1000),($value[1]/$value[0]),($value[5]/$value[0])
}
foreach ($entry in $peer.GetEnumerator()) {
    '{0} FCEL | revenue {1:N1}m | gross margin {2:P2}' -f $entry.Key,($entry.Value[0]/1000),($entry.Value[1]/$entry.Value[0])
}

function Get-OperatingMargin([string]$year) {
    $bloom[$year][1] / $bloom[$year][0]
}

$earlyYears = @('2018','2019','2020')
$laterYears = @('2020','2021','2022','2023','2024')
$earlyAverage = ($earlyYears | ForEach-Object { Get-OperatingMargin $_ } | Measure-Object -Average).Average
$laterAverage = ($laterYears | ForEach-Object { Get-OperatingMargin $_ } | Measure-Object -Average).Average
'Cycle averages 2018..20 and 2020..24 {0:P2}, {1:P2}. EBIT margin drawdown in 2020..22 {2:P2}.' -f $earlyAverage,$laterAverage,((Get-OperatingMargin '2020')-(Get-OperatingMargin '2022'))
'Accepted MW 2019/2020 {0:N1} / {1:N1}; implied product billings per accepted kW {2:N0} / {3:N0} USD' -f (($acceptedUnits2019*$unitCapacityKW)/1000),(($acceptedUnits2020*$unitCapacityKW)/1000),(($productBillings2019*1000)/($acceptedUnits2019*$unitCapacityKW)),(($productBillings2020*1000)/($acceptedUnits2020*$unitCapacityKW))
'2022 impairments from the two portfolio repowerings {0:N1}m' -f ($ppaIIIaImpairment+$ppaIVImpairment)
