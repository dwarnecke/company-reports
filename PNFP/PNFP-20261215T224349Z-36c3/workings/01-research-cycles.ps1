$ErrorActionPreference = 'Stop'

# FDIC QBP, annual industry series, USD millions, as shown in each edition.
$industry = @(
    @{ Name = 'Financial crisis'; Peak = @(352714,233098); Trough = @(357746,207493) }
    @{ Name = '2010-11 margin compression'; Peak = @(430027,235681); Trough = @(422531,230350) }
    @{ Name = '2012-14 fee and margin compression'; Peak = @(421283,248588); Trough = @(422650,246723) }
    @{ Name = 'Pandemic'; Peak = @(546669,264374); Trough = @(526645,280242) }
)

# Legacy Pinnacle, USD millions. Sources: 2011 10-K Item 6; 2016 Avenue
# S-4 selected financial data; 2021 10-K Item 8. Columns: NII, fees, PBT.
$groups = [ordered]@{
    '2007-2011' = @(
        @(2007,75.712,22.521,33.033), @(2008,114.215,34.718,43.241),
        @(2009,130.791,39.651,-64.893), @(2010,144.373,36.315,-19.890),
        @(2011,151.464,37.940,28.500)
    )
    '2012-2015' = @(
        @(2012,162.865,43.397,62.527), @(2013,175.899,47.104,85.884),
        @(2014,192.985,52.602,105.653), @(2015,236.632,86.530,143.098)
    )
    '2019-2021' = @(
        @(2019,766.142,263.826,497.537), @(2020,821.788,317.840,371.358),
        @(2021,932.401,395.734,651.905)
    )
}

if ([decimal]25 / ([decimal]25 + [decimal]75) -ne [decimal]0.25) {
    throw 'Margin arithmetic check failed'
}
foreach ($cycle in $industry) {
    $peak = [decimal]$cycle.Peak[0] + [decimal]$cycle.Peak[1]
    $trough = [decimal]$cycle.Trough[0] + [decimal]$cycle.Trough[1]
    '{0}: {1:N3}bn -> {2:N3}bn ({3:P3})' -f $cycle.Name,($peak/1000),($trough/1000),($trough/$peak-1)
}
foreach ($group in $groups.GetEnumerator()) {
    $totalRevenue = [decimal]0
    $totalPbt = [decimal]0
    foreach ($year in $group.Value) {
        $revenue = [decimal]$year[1] + [decimal]$year[2]
        $pbt = [decimal]$year[3]
        $totalRevenue += $revenue
        $totalPbt += $pbt
        '{0}: net revenue {1:N3}m, post-provision operating margin {2:P2}' -f $year[0],$revenue,($pbt/$revenue)
    }
    '{0} revenue-weighted average operating margin: {1:P2}' -f $group.Key,($totalPbt/$totalRevenue)
}
