# CoreWeave (CRWV) period-1 component bridge
# Units: USD millions except GW, USD millions per average active MW-year, and days.
# This decomposes the annual P1 revenue already used in 03-model-dcf.ps1 into
# the future portions of 4Q26 and 4Q27 plus full 1Q27-3Q27. Capacity ramps
# linearly from 1.70 GW at the valuation date to each outcome's P1 end value.

$ErrorActionPreference = 'Stop'

$startGW = [decimal]1.70
$daysInPeriod = [decimal]365
$components = @(
    [pscustomobject]@{ Name='4Q26 remaining (Nov 11-Dec 31)'; Days=[decimal]51 },
    [pscustomobject]@{ Name='1Q27'; Days=[decimal]90 },
    [pscustomobject]@{ Name='2Q27'; Days=[decimal]91 },
    [pscustomobject]@{ Name='3Q27'; Days=[decimal]92 },
    [pscustomobject]@{ Name='4Q27 through Nov 10'; Days=[decimal]41 }
)
$outcomes = @(
    [pscustomobject]@{ ID='O1'; EndGW=[decimal]2.50; Price=[decimal]10.10; PlatformShare=[decimal]0.04 },
    [pscustomobject]@{ ID='O2'; EndGW=[decimal]2.40; Price=[decimal]9.80; PlatformShare=[decimal]0.04 },
    [pscustomobject]@{ ID='O3'; EndGW=[decimal]2.60; Price=[decimal]9.60; PlatformShare=[decimal]0.04 },
    [pscustomobject]@{ ID='O4'; EndGW=[decimal]2.40; Price=[decimal]9.50; PlatformShare=[decimal]0.04 },
    [pscustomobject]@{ ID='O5'; EndGW=[decimal]2.20; Price=[decimal]8.50; PlatformShare=[decimal]0.04 }
)

$rows = @()
foreach ($o in $outcomes) {
    $elapsed = [decimal]0
    $total = [decimal]0
    foreach ($c in $components) {
        $startFraction = $elapsed / $daysInPeriod
        $endFraction = ($elapsed + $c.Days) / $daysInPeriod
        $componentStartGW = $startGW + (($o.EndGW - $startGW) * $startFraction)
        $componentEndGW = $startGW + (($o.EndGW - $startGW) * $endFraction)
        $averageGW = ($componentStartGW + $componentEndGW) / [decimal]2
        $infraRevenue = $averageGW * [decimal]1000 * $o.Price * ($c.Days / $daysInPeriod)
        $platformRevenue = $infraRevenue * $o.PlatformShare / ([decimal]1 - $o.PlatformShare)
        $revenue = $infraRevenue + $platformRevenue
        $total += $revenue
        $rows += [pscustomobject]@{
            ID=$o.ID; Component=$c.Name; Days=$c.Days; StartGW=$componentStartGW;
            EndGW=$componentEndGW; AverageGW=$averageGW; InfrastructureRevenue=$infraRevenue;
            PlatformRevenue=$platformRevenue; Revenue=$revenue
        }
        $elapsed += $c.Days
    }
    $annualCheck = (($startGW + $o.EndGW) / [decimal]2) * [decimal]1000 * $o.Price / ([decimal]1 - $o.PlatformShare)
    $difference = $total - $annualCheck
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt [decimal]0.000000001) {
        throw "$($o.ID) P1 component bridge does not reconcile."
    }
}

$rows | Export-Csv -LiteralPath '.\03-model-period1-components.csv' -NoTypeInformation
$rows | ForEach-Object {
    '{0} | {1} | {2} days | avg GW {3:N3} | infrastructure {4:N1} | platform {5:N1} | revenue {6:N1}' -f `
        $_.ID,$_.Component,$_.Days,$_.AverageGW,$_.InfrastructureRevenue,$_.PlatformRevenue,$_.Revenue
}
